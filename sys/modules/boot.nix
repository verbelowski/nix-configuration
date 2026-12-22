{ pkgs, ... }: {
  # Boot configuration.
  # Define NixOS startup and runtime settings.
  boot = {
    # Kernel selection.
    # Use the Zen package set.
    kernelPackages = pkgs.linuxPackages_zen;

    # Kernel parameters.
    # Pass arguments that configure the system at boot.
    kernelParams = [
      # Quiet startup.
      # Reduce boot messages and console output.
      "quiet"
      "systemd.show_status=false"
      "rd.systemd.show_status=false"
      "udev.log_level=3"
      "vt.global_cursor_default=0"

      # Machine-specific parameters.
      # Limit hardware features and error logging.
      "nosgx"
      "mce=nobootlog"
      "libata.force=1.00:nodmalog"

      # Security hardening.
      # Protect memory and restrict debugging access.
      "slab_nomerge"
      "init_on_alloc=1"
      "page_alloc.shuffle=1"
      "randomize_kstack_offset=on"
      "debugfs=off"
    ];

    # Console verbosity.
    # Show only emergency messages.
    consoleLogLevel = 0;

    # Module blacklist.
    # Prevent automatic loading of listed entries.
    blacklistedKernelModules = [
      # Hardware exclusions.
      # Disable drivers for unused devices.
      "iTCO_wdt"
      "intel_oc_wdt"
      "pcspkr"
      "firewire-core"
      "firewire-ohci"
      "firewire-sbp2"
      "firewire-net"
      "thunderbolt"
      "vivid"

      # Network exclusions.
      # Block less common protocols and unnecessary services.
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

      # Legacy exclusions.
      # Skip drivers for older filesystem formats.
      "cramfs"
      "jffs2"
      "freevxfs"
      "gfs2"
      "hfs"
      "hfsplus"
    ];

    # Runtime parameters.
    # Change the kernel configuration at runtime.
    kernel.sysctl = {
      # Sticky directories.
      # Restrict FIFOs and regular files owned by other users.
      "fs.protected_fifos" = 2;
      "fs.protected_regular" = 2;

      # Crash policy.
      # Discard core dumps from failed processes.
      "kernel.core_pattern" = "|${pkgs.coreutils}/bin/false"; # NOTE: This complements `systemd.coredump.enable = false`.

      # System information.
      # Hide kernel addresses and restrict access to logs.
      "kernel.kptr_restrict" = 2;
      "kernel.dmesg_restrict" = 1;

      # Privilege control.
      # Require elevated permissions for Berkeley Packet Filters.
      "kernel.unprivileged_bpf_disabled" = 2;

      # Code generation.
      # Harden the BPF JIT compiler.
      "net.core.bpf_jit_harden" = 2;

      # Terminal security.
      # Stop automatic loading of additional line disciplines.
      "dev.tty.ldisc_autoload" = 0;

      # Connection flood protection.
      # Enable SYN cookies to handle half-open connections.
      "net.ipv4.tcp_syncookies" = 1;

      # Socket teardown.
      # Guard against TIME_WAIT assassination.
      "net.ipv4.tcp_rfc1337" = 1;

      # Source validation.
      # Enforce strict reverse path filtering.
      "net.ipv4.conf.all.rp_filter" = 1;
      "net.ipv4.conf.default.rp_filter" = 1;

      # ICMP protection.
      # Drop broadcast echo requests and bogus error responses.
      "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
      "net.ipv4.icmp_ignore_bogus_error_responses" = 1;

      # Redirect handling.
      # Ignore incoming and outgoing ICMP redirects.
      "net.ipv4.conf.all.accept_redirects" = 0;
      "net.ipv4.conf.default.accept_redirects" = 0;
      "net.ipv6.conf.all.accept_redirects" = 0;
      "net.ipv6.conf.default.accept_redirects" = 0;
      "net.ipv4.conf.all.send_redirects" = 0;
      "net.ipv4.conf.default.send_redirects" = 0;

      # Swap preference.
      # Prioritize reclaiming file-backed pages.
      "vm.swappiness" = 10;
    };

    # Temporary storage.
    # Clear its contents during boot.
    tmp.cleanOnBoot = true;

    # Swap compression.
    # Cache swapped pages in RAM in compressed form.
    zswap.enable = true;

    # Boot specification.
    # Check its metadata during each build.
    bootspec.enableValidation = true;

    # Loader settings.
    # Configure UEFI startup with systemd-boot.
    loader = {
      # Boot manager.
      # Set up the systemd-boot menu.
      systemd-boot = {
        # Activation state.
        # Start the boot manager.
        enable = true;

        # Boot entry editor.
        # Lock kernel arguments against interactive changes.
        editor = false;

        # Display mode.
        # Let systemd-boot pick a suitable resolution.
        consoleMode = "auto";

        # Generation limit.
        # Keep up to ten boot entries.
        configurationLimit = 10;

        # Boot counting.
        # Track startup attempts and skip failed generations.
        bootCounting.enable = true;
      };

      # UEFI variables.
      # Permit modification of firmware boot entries.
      efi.canTouchEfiVariables = true;

      # Menu timeout.
      # Set the countdown before the default entry boots.
      timeout = 3;
    };
  };
}
