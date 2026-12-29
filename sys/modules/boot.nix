{ pkgs, ... }: {
  # Machine startup.
  # Covers early stages of getting this computer up.
  boot = {
    # Desktop build.
    # Favors responsiveness, which suits gaming.
    kernelPackages = pkgs.linuxPackages_zen;

    # Command line.
    # Options Linux reads before anything else.
    kernelParams = [
      # Clean startup.
      # Hides text noise before my session appears.
      "quiet"
      "systemd.show_status=false"
      "rd.systemd.show_status=false"
      "udev.log_level=3"
      "vt.global_cursor_default=0"

      # Hardware quirks.
      # Reduces noise specific to my computer.
      "nosgx"
      "mce=nobootlog"
      "libata.force=1.00:nodmalog"

      # Exploit barriers.
      # Complicates memory attacks.
      "slab_nomerge"
      "init_on_alloc=1"
      "page_alloc.shuffle=1"
      "randomize_kstack_offset=on"
      "debugfs=off"
    ];

    # Screen messages.
    # Only emergencies may interrupt the blank display.
    consoleLogLevel = 0;

    # Unwanted drivers.
    # Code that never loads cannot be exploited.
    blacklistedKernelModules = [
      # Idle hardware.
      # Removes targets belonging to unused devices.
      "iTCO_wdt"
      "intel_oc_wdt"
      "pcspkr"
      "firewire-core"
      "firewire-ohci"
      "firewire-sbp2"
      "firewire-net"
      "thunderbolt"
      "vivid"

      # Rare protocols.
      # Blocks network code with many old bugs.
      "sctp"
      "rds"
      "tipc"
      "n-hdlc"
      "x25"
      "af_802154"
      "can"
      "atm"
      "psnap"
      "ksmbd"

      # Legacy filesystems.
      # Prevents random USB drives from loading then.
      "cramfs"
      "jffs2"
      "freevxfs"
      "gfs2"
      "hfs"
      "hfsplus"
    ];

    # Runtime switches.
    # Applies stricter values, mostly for security.
    kernel.sysctl = {
      # Shared folder traps.
      # Guards writes against files planted by others.
      "fs.protected_fifos" = 2;
      "fs.protected_regular" = 2;

      # Crash dumps.
      # Prevents core files that would otherwise pile up.
      "kernel.core_pattern" = "|${pkgs.coreutils}/bin/false";

      # Hidden addresses.
      # Leaked kernel details help attackers.
      "kernel.kptr_restrict" = 2;
      "kernel.dmesg_restrict" = 1;

      # Restricted BPF.
      # Denies ordinary accounts, reversible by root.
      "kernel.unprivileged_bpf_disabled" = 2;

      # JIT protection.
      # Shields compiled filters, even from root.
      "net.core.bpf_jit_harden" = 2;

      # Line disciplines.
      # Stops ordinary users pulling in old modules.
      "dev.tty.ldisc_autoload" = 0;

      # Flood protection.
      # Keeps serving real clients during attacks.
      "net.ipv4.tcp_syncookies" = 1;

      # Closing sockets.
      # Ignores fake resets against waiting connections.
      "net.ipv4.tcp_rfc1337" = 1;

      # Fake sources.
      # Rejects packets arriving from impossible places.
      "net.ipv4.conf.all.rp_filter" = 1;
      "net.ipv4.conf.default.rp_filter" = 1;

      # Ping noise.
      # Filters out abusive ICMP traffic.
      "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
      "net.ipv4.icmp_ignore_bogus_error_responses" = 1;

      # Route changes.
      # Keeps others from rerouting my traffic.
      "net.ipv4.conf.all.accept_redirects" = 0;
      "net.ipv4.conf.default.accept_redirects" = 0;
      "net.ipv6.conf.all.accept_redirects" = 0;
      "net.ipv6.conf.default.accept_redirects" = 0;
      "net.ipv4.conf.all.send_redirects" = 0;
      "net.ipv4.conf.default.send_redirects" = 0;

      # Swap reluctance.
      # Open apps ought to stay in memory on 16 GB.
      "vm.swappiness" = 10;
    };

    # Fresh temporary files.
    # Leftovers from previous sessions disappear at startup.
    tmp.cleanOnBoot = true;

    # Compressed memory.
    # Spares that little disk partition.
    zswap.enable = true;

    # Metadata check.
    # Fails builds early on broken descriptions.
    bootspec.enableValidation = true;

    # Startup menu.
    # How the firmware hands off to NixOS.
    loader = {
      # Simple loader.
      # Avoids heavy GRUB, since UEFI is enough.
      systemd-boot = {
        # Chosen bootloader.
        # Lists one entry per generation.
        enable = true;

        # Locked entries.
        # Stops whoever sits here from gaining root.
        editor = false;

        # Menu resolution.
        # Picks sensible text modes for any screen.
        consoleMode = "auto";

        # Partition space.
        # Old kernels would otherwise fill a 1 GiB ESP.
        configurationLimit = 10;

        # Automatic fallback.
        # Earlier generations take over after failures.
        bootCounting.enable = true;
      };

      # Boot record.
      # Adds NixOS to NVRAM.
      efi.canTouchEfiVariables = true;

      # Instant start.
      # No countdown, holding Space brings up choices.
      timeout = 0;
    };
  };
}
