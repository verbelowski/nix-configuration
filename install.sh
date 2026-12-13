#!/usr/bin/env bash
# shellcheck disable=SC2154
#
# NixOS installation script. It automates steps 1-3 and 5-10 described in
# `INSTALLATION.md`. The optional disk wipe (step 4) is intentionally omitted,
# because it is irreversible and depends on the type of disk being used.
#
# Boot the NixOS installer in UEFI mode before running this script. The partition
# layout includes an EFI System Partition, and the bootstrap configuration uses
# `systemd-boot`, both of which require UEFI.
#
# Usage: `sudo ./install.sh` (after `chmod +x install.sh`). Root privileges are
# required to partition disks, create filesystems, and mount the target partitions.
#
# SC2154 is disabled because `disk` and `wifi_name` are assigned indirectly through
# `safe_read`, which ShellCheck cannot track.
#

#
# Stop the script when a command fails (`-e`), treat unset variables as errors (`-u`),
# and make a pipeline fail if any of its commands return a non-zero status (`pipefail`).
#
set -euo pipefail

#
# Use colors only when standard output is connected to a terminal. This keeps
# redirected or piped output, such as a saved log, free of ANSI escape codes.
# Each colored label is followed by a reset code, leaving the message text in
# the terminal's default color.
#
if [[ -t 1 ]]; then
  C_BLUE=$'\033[34m'
  C_YELLOW=$'\033[33m'
  C_RED=$'\033[31m'
  C_RESET=$'\033[0m'
else
  C_BLUE="" C_YELLOW="" C_RED="" C_RESET=""
fi

#
# Remember whether the most recent output ended with a blank line (`1`) or any
# other content (`0`). The `step` and `run_spaced` helpers use this state to avoid
# printing consecutive blank lines.
#
_SPACED_END=0

#
# Print a message with a colored label. Arguments are the color, label, and
# message text. Reset the spacing state because the output ends with a message
# rather than a blank line.
#
_emit() {
  local color="$1"
  local label="$2"
  local message="$3"

  _SPACED_END=0
  printf '%s%s%s %s\n' "$color" "$label" "$C_RESET" "$message"
}

#
# Print messages with labels indicating their severity. All three helpers use
# `_emit`, keeping their output format consistent.
# - log: informational messages and installation progress (blue).
# - warn: recoverable problems that do not stop the script (yellow).
# - die: fatal errors written to standard error before exiting with status `1` (red).
#
log()  { _emit "$C_BLUE" "==>" "$1"; }
warn() { _emit "$C_YELLOW" "[WARNING]" "$1"; }
die()  { _emit "$C_RED" "[ERROR]" "$1" >&2; exit 1; }

#
# Print a stage heading after a blank line, unless the previous output already
# ended with one. This keeps separate stages visually distinct without adding
# unnecessary whitespace. The heading uses the same format as `log`.
#
step() {
  if [[ $_SPACED_END -ne 1 ]]; then
    printf '\n'
  fi

  log "$1"
}

#
# Print an indented detail beneath the current stage heading. Unlike `step`,
# this helper does not add a blank line, keeping related messages together.
#
substep() {
  _emit "$C_BLUE" "  ->" "$1"
}

#
# Run a command with a blank line before and after its output. Preserve its
# exit status for callers and store it explicitly so the closing blank line
# is printed even when `set -e` is active.
#
run_spaced() {
  local status=0
  [[ $_SPACED_END -eq 1 ]] || printf '\n'
  "$@" || status=$?
  printf '\n'
  _SPACED_END=1
  return "$status"
}

#
# Wrap `read -r` while accepting the same arguments, such as `-p` followed by
# a prompt and a variable name. If standard input is closed or cannot provide a
# response, stop with a clear message instead of relying on a generic command
# failure. Reset the spacing state because the prompt is regular output.
#
safe_read() {
  _SPACED_END=0

  if ! read -r "$@"; then
    die "No input available. Run the script from an interactive terminal."
  fi
}

#
# Ask a yes/no question and return `0` for `yes` or `1` for `no`. If no default is
# specified, `y` is used. Pressing Enter selects the default, indicated by `[Y/n]`
# or `[y/N]`. Answers are case-insensitive. Both `y|yes` and `n|no` are accepted.
# Invalid responses are rejected and the question is repeated.
#
confirm() {
  local prompt="$1"
  local default="${2:-y}"
  local hint reply

  case "${default,,}" in
    y|yes) hint="[Y/n]" ;;
    n|no)  hint="[y/N]" ;;
    *)     die "confirm(): invalid default '$default' (expected 'y|yes' or 'n|no')." ;;
  esac

  while true; do
    safe_read -p "$prompt $hint: " reply

    reply="${reply,,}"
    [[ -z "$reply" ]] && reply="${default,,}"

    case "$reply" in
      y|yes) return 0 ;;
      n|no)  return 1 ;;
      *)     warn "Invalid response. Please answer with 'y|yes' or 'n|no'." ;;
    esac
  done
}

#
# Call `confirm` and stop the script on a negative response. This guards
# every action that cannot be undone, so declining prevents it from running.
#
confirm_or_die() {
  confirm "$@" || die "Installation canceled by the user."
}

#
# Check that a partition has the expected GPT type name, such as `EFI System`
# or `Linux swap`, before proceeding with the installation. Read the type name
# with `lsblk` and stop if it does not match. This catches an incorrect partition
# layout before any filesystems are created. Arguments are the partition path
# and the expected type name.
#
require_part_type() {
  local part="$1"
  local expected="$2"
  local actual

  actual="$(lsblk -dno PARTTYPENAME "$part")"
  [[ "$actual" == "$expected" ]] || die "Partition '$part' has type '${actual:-unknown}', but '$expected' is required."
}

#
# Check whether at least one whole disk in `/dev/disk/by-id/` has no reported
# mountpoints. Partition entries and devices with mounted filesystems are skipped.
# If no suitable device is found, the script falls back to `/dev/disk/by-path/`,
# which is useful on virtual machines without by-id links.
#
has_available_disk() {
  local link

  for link in /dev/disk/by-id/*; do
    [[ -b "$link" ]] || continue
    [[ "$(lsblk -dno TYPE "$link")" == "disk" ]] || continue
    [[ -z "$(lsblk -nro MOUNTPOINTS "$link")" ]] || continue

    return 0
  done

  return 1
}

#
# Report the line number of a command failure before the script exits. The `ERR`
# trap is not inherited by shell functions without `errtrace`, so failures inside
# functions are not necessarily reported through this handler. The `set -e` option
# still applies according to Bash's error-handling rules.
#
trap 'die "Command failed at line $LINENO."' ERR

#
# Require root privileges before accessing system devices, creating filesystems,
# mounting partitions, or installing NixOS. Checking this first gives the user
# a clear explanation instead of allowing permission errors later in the script.
#
if [[ $EUID -ne 0 ]]; then
  die "This script requires root privileges. Use 'sudo ./install.sh' to start it."
fi

#
# Require the installer to be booted in UEFI mode rather than Legacy BIOS.
# The partition layout created below includes an EFI System Partition, and the
# bootstrap configuration uses `systemd-boot`. The `/sys/firmware/efi` directory
# is present when the system has been booted through UEFI.
#
if [[ ! -d /sys/firmware/efi ]]; then
  die "The system was booted in Legacy BIOS mode. Reboot the installer in UEFI mode and run this script again."
fi

#
# Warn the user before making any changes. The script partitions and formats
# a disk before installing NixOS, so selecting the wrong device can result in
# permanent data loss. Nothing is changed until the user confirms the start.
#
log "NixOS installation script."
log "This script partitions, formats, and installs. Disk operations are IRREVERSIBLE."

confirm_or_die "Start the installation?"

#
# Make sure the system has internet access, since `nixos-install` downloads
# packages. If a Wi-Fi adapter is detected, the user can connect to a network
# through NetworkManager. The `--ask` option prompts for the password interactively.
# Ethernet requires no additional configuration here. Connectivity is checked at the
# end by pinging `nixos.org`.
#
step "Configuring the network connection..."

if ! nmcli -g TYPE device | grep -x wifi >/dev/null; then
  substep "No Wi-Fi adapter detected. Skipping the Wi-Fi configuration..."
elif confirm "Connect to Wi-Fi? (answer 'n|no' if using Ethernet)" n; then
  run_spaced nmcli device wifi list || warn "Failed to list Wi-Fi networks. Ensure your Wi-Fi adapter is active."

  while true; do
    safe_read -p "Enter the Wi-Fi name ('q|quit' to skip): " wifi_name

    case "${wifi_name,,}" in
      q|quit)
        warn "Wi-Fi configuration skipped by the user."
        break
        ;;
      "")
        warn "The Wi-Fi name cannot be empty. Please try again."
        continue
        ;;
    esac

    if nmcli --ask device wifi connect "$wifi_name"; then
      log "Successfully connected to the Wi-Fi network '$wifi_name'."
      break
    fi

    warn "Connection attempt failed. Please check the Wi-Fi name and password."
  done
fi

run_spaced ip a
run_spaced ping -c 3 nixos.org || die "No internet connection. Check your Ethernet or Wi-Fi connection before running this script again."

#
# Ask for the whole-disk path of the installation target. List the available
# devices first, preferring persistent identifiers from `/dev/disk/by-id/`
# over names such as `/dev/sda`, which can change between boots. The selected
# path must identify a block device representing an entire disk, with no
# reported mountpoints. A final confirmation is required before formatting.
#
step "Selecting the target disk..."

disk_dir="/dev/disk/by-id/"

if ! has_available_disk; then
  substep "No available disks found in '$disk_dir'. Listing '/dev/disk/by-path/' instead..."
  disk_dir="/dev/disk/by-path/"
fi

run_spaced lsblk -o NAME,SIZE,MODEL,SERIAL,MOUNTPOINTS
run_spaced ls -l "$disk_dir"

while true; do
  safe_read -p "Enter the whole-disk path (${disk_dir}<your-disk-id>): " disk

  if [[ "$disk" != /dev/disk/by-id/* && "$disk" != /dev/disk/by-path/* ]]; then
    warn "The path must start with '/dev/disk/by-id/' or '/dev/disk/by-path/'. Please try again."
    continue
  fi

  if [[ ! -b "$disk" ]]; then
    warn "Disk '$disk' does not exist. Please try again."
    continue
  fi

  if [[ "$(lsblk -dno TYPE "$disk")" != "disk" ]]; then
    warn "Disk '$disk' is not a whole device (use the entry without '-partN'). Please try again."
    continue
  fi

  if [[ -n "$(lsblk -nro MOUNTPOINTS "$disk")" ]]; then
    warn "Disk '$disk' is currently in use (it may be the installer USB drive). Please try again."
    continue
  fi

  break
done

log "Selected disk: '$disk' -> '$(readlink -f "$disk")'"
run_spaced lsblk -o NAME,SIZE,MODEL,SERIAL,MOUNTPOINTS "$disk"

warn "The following operations are destructive: ALL DATA on '$disk' will be ERASED."
confirm_or_die "Is '$disk' the correct disk?" n

#
# Show the required partition layout before launching `cfdisk`. The disk must use a
# GPT partition table with a 1 GiB EFI System Partition, a 4 GiB Linux swap partition,
# and a Linux filesystem occupying the remaining space. Keep the partitions in this
# order, since subsequent commands refer to them by their partition numbers.
#
step "Partitioning '$disk'..."

run_spaced cat <<'EOF'
Create the following layout in 'cfdisk':
  * Select a GPT partition table.
  * Create a new partition -> 1G -> EFI System
  * Create a new partition -> 4G -> Linux swap
  * Create a new partition -> remaining space -> Linux filesystem
  * Select 'Write', then 'Quit'.
EOF

safe_read -p "Press Enter to launch 'cfdisk'..." _
cfdisk "$disk"

#
# Wait for udev to process the updated partition table before checking the
# resulting devices. All three expected partitions must exist and have
# the correct GPT types. This catches a missing write operation in `cfdisk`
# or an incorrect partition order before any data is erased.
#
udevadm settle

part_efi="${disk}-part1"
part_swap="${disk}-part2"
part_root="${disk}-part3"

for part in "$part_efi" "$part_swap" "$part_root"; do
  [[ -b "$part" ]] || die "Partition '$part' does not exist. Make sure you selected 'Write' in 'cfdisk'."
done

require_part_type "$part_efi"  "EFI System"
require_part_type "$part_swap" "Linux swap"
require_part_type "$part_root" "Linux filesystem"

run_spaced ls -l "${disk}"-part[0-9]*
run_spaced lsblk -o NAME,SIZE,MODEL,SERIAL "$disk"

confirm_or_die "Format the partitions on '$disk' (1 = EFI, 2 = swap, 3 = root)?" n

#
# Format the three partitions for the new system. The root filesystem uses ext4
# with the label `nixos`, the swap area receives the label `swap`, and the EFI
# System Partition is formatted as FAT32 with the label `boot`. The filesystem
# commands are kept quiet where supported to avoid cluttering the progress output.
#
step "Formatting the partitions..."

substep "Root partition (ext4)..."
mkfs.ext4 -q -F -L nixos "$part_root" >/dev/null

substep "Swap partition..."
mkswap -q -L swap "$part_swap"

substep "EFI partition (FAT32)..."
mkfs.fat -F 32 -n boot "$part_efi" >/dev/null

#
# Turn off swap and recursively unmount filesystems beneath `/mnt` when the
# script exits. This handler also runs after a failure, helping to release
# resources acquired during the installation. Cleanup errors are ignored, since
# some filesystems or swap areas may not have been activated yet.
#
_cleanup() {
  swapoff "$part_swap" &>/dev/null || true
  umount -R /mnt &>/dev/null || true
}

trap _cleanup EXIT

#
# Mount the new filesystems and enable swap. The root partition is mounted at
# `/mnt`, with the EFI System Partition at `/mnt/boot`, matching the layout
# expected by `nixos-install`. The restrictive `umask=077` mount option limits
# access to the boot partition. If `efivarfs` is not already mounted, attach it
# so the installer can access UEFI firmware variables.
#
step "Mounting the partitions..."

substep "Root partition ('/mnt')..."
mount "$part_root" /mnt

substep "EFI partition ('/mnt/boot')..."
mount -o umask=077 --mkdir "$part_efi" /mnt/boot

substep "Swap partition..."
swapon "$part_swap"

if ! mountpoint -q /sys/firmware/efi/efivars; then
  substep "EFI variables filesystem..."
  mount -t efivarfs efivarfs /sys/firmware/efi/efivars
fi

#
# Generate the initial hardware configuration and a default `configuration.nix`
# for the target system. The default configuration is then replaced with a minimal
# bootstrap definition containing systemd-boot, the Zen kernel, NetworkManager,
# an administrative user, and Git. The generated `hardware-configuration.nix` is
# retained and imported by the new file.
#
# Preserve the generated `system.stateVersion` value, since it records the release
# against which the system was originally installed. This setting should not be
# changed during subsequent upgrades.
#
step "Generating the bootstrap configuration..."

nixos-generate-config --root /mnt

config_file="/mnt/etc/nixos/configuration.nix"
state_version="$(grep -m1 -oE 'system\.stateVersion[[:space:]]*=[[:space:]]*"[^"]*";' "$config_file")" \
  || die "'system.stateVersion' was not found in the generated configuration."

cat > "$config_file" <<NIXCONF
{ pkgs, ... }: {
  # Hardware import.
  # Load the generated device definitions.
  imports = [ ./hardware-configuration.nix ];

  # Boot settings.
  # Use systemd-boot with UEFI support.
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  # Kernel selection.
  # Choose the Zen Linux package set.
  boot.kernelPackages = pkgs.linuxPackages_zen;

  # Network service.
  # Enable NetworkManager for wired or wireless access.
  networking.networkmanager.enable = true;

  # User identity.
  # Create a regular account with administrative privileges.
  users.users.vertennn = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  # System packages.
  # Make Git available to every user.
  environment.systemPackages = with pkgs; [ git ];

  # State version.
  # Preserve the value from the generated file.
  ${state_version}
}
NIXCONF

step "Configuration file '$config_file' is ready."

if confirm "Review or edit '$config_file' in vim before installing?" n; then
  vim "$config_file" || warn "Editor exited with a non-zero status. Continuing anyway."
fi

#
# Install NixOS using the bootstrap configuration. The `nixos-install` command
# prompts for the root password during installation. Once it finishes, set
# the regular user's password from within the target system using `nixos-enter`.
# Repeat the prompt until the password command succeeds.
#
step "Installing NixOS..."

substep "'nixos-install' will ask you to set the root password."
confirm_or_die "Proceed with the installation ('nixos-install')?"

nixos-install

step "Setting the password for the user 'vertennn'..."

until nixos-enter --root /mnt -c 'passwd vertennn'; do
  warn "The password was not set. Please try again."
done

#
# Remove both traps after the installation has completed successfully.
# Leaving the EXIT handler active would unmount `/mnt` when the script
# exits, including when the user declines the immediate reboot.
#
trap - ERR EXIT

#
# Report that the scripted installation has finished. The remaining
# deployment steps must be performed from the newly installed system,
# so direct the user to the corresponding section of `INSTALLATION.md`.
#
step "Installation completed successfully."
log "After rebooting, reconnect to Wi-Fi (if used) and continue with 'Deploying the configuration' in INSTALLATION.md."

#
# Offer to reboot into the newly installed system. If the user declines,
# leave the installer environment running and provide the command needed
# to restart the machine manually.
#
if confirm "Reboot the system now?"; then
  reboot
else
  log "Reboot manually ('reboot') when ready to boot into the new system."
fi
