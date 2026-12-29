# Installation

Installation of NixOS and this configuration on a fresh machine, including the steps automated by `install.sh`.

> [!NOTE]
> **Automated installation.** `install.sh` runs every step in [Installing NixOS](#installing-nixos) except the optional wipe. It asks you to choose the target disk.
>
> ```bash
> # Single download.
> # Fetches one file, since my repo is not on the ISO.
> curl -fLO https://raw.githubusercontent.com/verbelowski/nix-configuration/refs/heads/main/install.sh
>
> # Execute permission.
> # Lets the downloaded script run.
> chmod +x install.sh
>
> # Root privileges.
> # Grants access needed for partitioning disks.
> sudo ./install.sh
> ```
>
> Follow the manual steps below if you prefer full control or need to customize anything.

## Contents

- [Before you start](#before-you-start)
- [Installing NixOS](#installing-nixos)
- [Deploying the configuration](#deploying-the-configuration)
- [SSH keys](#ssh-keys)
- [Next steps](#next-steps)

## Before you start

Make sure the following are in place:

- **UEFI mode**: boot the installer in this mode.
- **Secure Boot**: disabled in the firmware settings.
- **Installer**: a NixOS 26.11 [ISO image](https://nixos.org/download/) written to a USB drive.
- **Network access**: an Ethernet or Wi-Fi connection.

> [!NOTE]
> **Virtual machines.** The installation also works in a virtual machine. `install.sh` falls back to `/dev/disk/by-path/` if needed.

Firmware shortcuts for the Lenovo IdeaCentre Gaming 5 desktop (other hardware may differ):

- **F1**: open BIOS/UEFI setup.
- **F5**: show hardware information.
- **F10**: run diagnostics.
- **F12**: open the boot menu.

## Installing NixOS

### 1. Become root

```bash
sudo -i
```

### 2. Connect to the internet

Skip the Wi-Fi commands if you use Ethernet. The `--ask` flag prompts for the password without adding it to shell history:

```bash
nmcli device wifi list
nmcli --ask device wifi connect "WIFI_NAME"
```

Verify connectivity:

```bash
ip a
ping -c 3 nixos.org
```

### 3. Select the target disk

Device names such as `/dev/sda` can change between boots, especially with USB drives attached. Use a stable disk identifier instead:

```bash
lsblk -o NAME,SIZE,MODEL,SERIAL,MOUNTPOINTS
ls -l /dev/disk/by-id/
disk=/dev/disk/by-id/<your-disk-id>
```

Use the whole-disk entry without `-partN`. The `disk` variable is reused later and must be defined again in a new shell.

> [!CAUTION]
> The following operations can permanently destroy data. Verify the selected disk with `readlink -f "$disk"` and `lsblk` before proceeding.

### 4. Wipe the disk (optional)

Skip this step if the disk does not need wiping. These commands erase data from the selected disk.

**SSD, quick wipe.** `blkdiscard` issues TRIM for the entire device. It is fast, but does not securely erase data, which may remain recoverable:

```bash
blkdiscard -v "$disk"
```

**NVMe, secure erase.** `nvme-cli` may not be preinstalled on the installer environment:

```bash
nix-shell -p nvme-cli --run "nvme format $disk --ses=1"
```

**SATA SSD, secure erase.** Uses ATA Secure Erase. The disk must not be *frozen*, and the command usually fails through USB adapters:

```bash
hdparm --user-master u --security-set-pass p "$disk"
hdparm --user-master u --security-erase p "$disk"
```

**HDD.** Overwrite the entire disk with zeros. The operation may take several hours, depending on its capacity:

```bash
dd if=/dev/zero of="$disk" bs=1M status=progress
```

### 5. Partition the disk

```bash
cfdisk "$disk"
```

- Select a **GPT** partition table.
- Create a new partition → `1G` → **EFI System**.
- Create a new partition → `4G` → **Linux swap**.
- Create a new partition → remaining space → **Linux filesystem**.
- Select **Write**, then **Quit**.

Make sure the partition links exist before continuing. Their order must be: 1 = EFI, 2 = swap, 3 = root.

```bash
udevadm settle
ls -l "${disk}"-part[0-9]*
```

### 6. Format the partitions

Formatting erases existing data on the selected partitions.

```bash
mkfs.ext4 -L nixos "${disk}-part3"
mkswap -L swap "${disk}-part2"
mkfs.fat -F 32 -n boot "${disk}-part1"
```

### 7. Mount the partitions

> [!NOTE]
> `umask=077` restricts the FAT32 boot partition to `root`, preventing `systemd-boot` warnings about public access to its random seed file.

```bash
mount "${disk}-part3" /mnt
mount -o umask=077 --mkdir "${disk}-part1" /mnt/boot
swapon "${disk}-part2"
mount -t efivarfs efivarfs /sys/firmware/efi/efivars
```

Skip the last command if `/sys/firmware/efi/efivars` is already mounted.

### 8. Write the bootstrap configuration

Generate the initial configuration and open it:

```bash
nixos-generate-config --root /mnt
vim /mnt/etc/nixos/configuration.nix
```

This configuration is only a bootstrap. The repository replaces it during [deployment](#deploying-the-configuration). Keep the generated `imports` and `system.stateVersion` entries unchanged. Replace everything else inside the outer braces with the following:

```nix
# UEFI loader.
# Helps my new install start by itself.
boot.loader = {
  systemd-boot.enable = true;
  efi.canTouchEfiVariables = true;
};

# Responsive kernel.
# Matches what runs after deployment.
boot.kernelPackages = pkgs.linuxPackages_zen;

# Network right away.
# Later cloning over Wi-Fi depends on this.
networking.networkmanager.enable = true;

# Everyday account.
# Grants sudo without direct root logins.
users.users.vertennn = {
  isNormalUser = true;
  extraGroups = [ "wheel" ];
};

# Cloning prerequisite.
# Installs Git, since deployment requires it.
environment.systemPackages = with pkgs; [ git ];
```

### 9. Install

`nixos-install` prompts for the root password. After installation, set the regular user's password:

```bash
nixos-install
nixos-enter --root /mnt -c 'passwd vertennn'
```

### 10. Reboot

```bash
reboot
```

Wi-Fi settings from the installer do not carry over. Reconnect after reboot using [step 2](#2-connect-to-the-internet) before deployment.

## Deploying the configuration

Clone the repository over HTTPS. SSH keys are configured in the next section:

```bash
git clone https://github.com/verbelowski/nix-configuration.git ~/nix-configuration
```

> [!IMPORTANT]
> `sys/hardware-configuration.nix` in this repository refers to filesystems by UUID, as is standard in NixOS. Formatting a partition assigns it a new UUID, so the repository version does not match a fresh installation. Regenerate the file before the first rebuild:
>
> ```bash
> sudo nixos-generate-config --show-hardware-config > ~/nix-configuration/sys/hardware-configuration.nix
> git -C ~/nix-configuration diff sys/hardware-configuration.nix
> ```
>
> The new file has no comments, so the diff also shows their removal. Add them back before committing.

Build and apply the configuration:

```bash
sudo nixos-rebuild switch --flake ~/nix-configuration#nixos
```

The configuration uses flakes and disables channels, so remove the root channel files left by the installation:

```bash
sudo rm -rf /root/.nix-defexpr/channels
sudo rm -rf /nix/var/nix/profiles/per-user/root/channels
```

## SSH keys

SSH keys are used for Git authentication and commit signing. Generate a separate key pair for each purpose.

> [!WARNING]
> Set a passphrase when prompted. Without one, the key remains unencrypted and the `-a 32` flag has no effect.

```bash
mkdir -p ~/.ssh && chmod 700 ~/.ssh
ssh-keygen -t ed25519 -a 32 -C "id_ed25519_sign" -f ~/.ssh/id_ed25519_sign
ssh-keygen -t ed25519 -a 32 -C "id_ed25519_auth" -f ~/.ssh/id_ed25519_auth
```

To verify signatures, add the generated signing key to `allowed_signers` using your own email address:

```bash
echo "<your-github-email> $(cut -d' ' -f1,2 ~/.ssh/id_ed25519_sign.pub)" >> ~/.ssh/allowed_signers
```

Restrict file permissions:

```bash
chmod 600 ~/.ssh/id_ed25519_{auth,sign}
chmod 644 ~/.ssh/*.pub ~/.ssh/allowed_signers
```

Add both public keys to GitHub, registering `id_ed25519_auth.pub` as an authentication key and `id_ed25519_sign.pub` as a signing key.

Commit and push the regenerated hardware configuration:

```bash
git -C ~/nix-configuration commit --allow-empty-message -m "" sys/hardware-configuration.nix
git -C ~/nix-configuration push
```

> [!IMPORTANT]
> `system.autoUpgrade` builds from GitHub, not from the local clone. Push this file before the first scheduled upgrade (Sunday at `06:00`), or the staged generation will use the UUIDs stored on GitHub, which do not match the new partitions.

## Next steps

For updates, garbage collection, rollbacks, and store optimization, see [MAINTENANCE.md](MAINTENANCE.md).
