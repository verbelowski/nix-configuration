{ pkgs, ... }: {
  # Boot configuration.
  # Define kernel, module, and loader settings.
  boot = {
    # Kernel selection.
    # Use the Zen package set.
    kernelPackages = pkgs.linuxPackages_zen;

    # Kernel parameters.
    # Pass low-level options at startup.
    kernelParams = [
      # Boot output.
      # Suppress most kernel messages.
      "quiet"

      # Service status.
      # Hide systemd startup progress.
      "systemd.show_status=false"
      "rd.systemd.show_status=false"

      # Device manager.
      # Limit udev output to errors.
      "udev.log_level=3"

      # Cursor visibility.
      # Keep it hidden on the console.
      "vt.global_cursor_default=0"

      # Processor features.
      # Disable Intel Software Guard Extensions.
      "nosgx"

      # Boot diagnostics.
      # Skip logging of pre-boot machine checks.
      "mce=nobootlog"

      # Storage diagnostics.
      # Avoid DMA for ATA log reads.
      "libata.force=1.00:nodmalog"

      # Memory hardening.
      # Prevent slab cache merging.
      "slab_nomerge"

      # Memory initialization.
      # Zero new allocations before use.
      "init_on_alloc=1"

      # Page allocation.
      # Shuffle the order of free pages.
      "page_alloc.shuffle=1"

      # Syscall hardening.
      # Randomize the kernel stack offset on system calls.
      "randomize_kstack_offset=on"

      # Diagnostic interface.
      # Turn off debugfs entirely.
      "debugfs=off"
    ];

    # Module blocklist.
    # Prevent selected modules from loading automatically.
    blacklistedKernelModules = [
      # Hardware watchdogs.
      # Keep the Intel motherboard timers inactive.
      "iTCO_wdt"
      "intel_oc_wdt"

      # PC speaker.
      # Silence the built-in buzzer.
      "pcspkr"

      # Transport protocols.
      # Exclude DCCP and SCTP from the network stack.
      "dccp"
      "sctp"

      # Cluster communication.
      # Disable the RDS and TIPC protocols.
      "rds"
      "tipc"

      # Frame encapsulation.
      # Block the HDLC line discipline.
      "n-hdlc"

      # Legacy networking.
      # Blacklist the X.25 protocol.
      "x25"

      # Specialized networking.
      # Exclude IEEE 802.15.4, CAN, and ATM support.
      "af_802154"
      "can"
      "atm"

      # Subnetwork access.
      # Disable the SNAP packet layer.
      "psnap"

      # Embedded filesystems.
      # Disallow the CRAMFS and JFFS2 drivers.
      "cramfs"
      "jffs2"

      # Niche filesystems.
      # Block the FreeVxFS and GFS2 filesystems.
      "freevxfs"
      "gfs2"

      # Apple volumes.
      # Prevent HFS and HFS+ filesystem support.
      "hfs"
      "hfsplus"

      # File sharing.
      # Deactivate the in-kernel SMB server.
      "ksmbd"

      # FireWire ports.
      # Restrict the IEEE 1394 stack.
      "firewire-core"
      "firewire-ohci"
      "firewire-sbp2"
      "firewire-net"

      # Thunderbolt ports.
      # Stop the controller driver.
      "thunderbolt"

      # Virtual devices.
      # Suppress the video capture driver.
      "vivid"
    ];

    # Runtime parameters.
    # Change system-wide kernel behavior.
    kernel.sysctl = {
      # Inotify capacity.
      # Raise per-user watch and instance limits.
      "fs.inotify.max_user_watches" = 524288;
      "fs.inotify.max_user_instances" = 256;

      # Sticky directories.
      # Protect FIFOs and regular files owned by other users.
      "fs.protected_fifos" = 2;
      "fs.protected_regular" = 2;

      # Crash handling.
      # Discard memory images of failed processes.
      "kernel.core_pattern" = "|${pkgs.coreutils}/bin/false"; # NOTE: `systemd.coredump.enable = false` complements this setting.

      # System information.
      # Restrict access to kernel addresses and logs.
      "kernel.kptr_restrict" = 2;
      "kernel.dmesg_restrict" = 1;

      # Privilege control.
      # Revoke BPF access for non-privileged users.
      "kernel.unprivileged_bpf_disabled" = 2;

      # Code generation.
      # Harden the BPF JIT compiler.
      "net.core.bpf_jit_harden" = 2;

      # SYN flood protection.
      # Enable cookies instead of queuing half-open connections.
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
      # Block incoming and outgoing ICMP redirects.
      "net.ipv4.conf.all.accept_redirects" = 0;
      "net.ipv4.conf.default.accept_redirects" = 0;
      "net.ipv6.conf.all.accept_redirects" = 0;
      "net.ipv6.conf.default.accept_redirects" = 0;
      "net.ipv4.conf.all.send_redirects" = 0;
      "net.ipv4.conf.default.send_redirects" = 0;

      # Swap preference.
      # Reclaim file cache before swapping.
      "vm.swappiness" = 10;

      # Terminal interfaces.
      # Disallow automatic loading of line discipline modules.
      "dev.tty.ldisc_autoload" = 0;
    };

    # Console verbosity.
    # Show only emergency messages.
    consoleLogLevel = 0;

    # Temporary storage.
    # Clear its contents during boot.
    tmp.cleanOnBoot = true;

    # Swap compression.
    # Compress pages in RAM.
    zswap.enable = true;

    # Boot specification.
    # Validate metadata during each build.
    bootspec.enableValidation = true;

    # Loader settings.
    # Configure UEFI startup with systemd-boot.
    loader = {
      # Boot manager.
      # Set up the systemd-boot menu.
      systemd-boot = {
        # Activation state.
        # Enable the boot manager.
        enable = true;

        # Boot entry editor.
        # Disallow interactive kernel argument changes.
        editor = false;

        # Display mode.
        # Select the firmware console resolution automatically.
        consoleMode = "auto";

        # Generation limit.
        # Preserve up to ten boot entries.
        configurationLimit = 10;

        # Boot assessment.
        # Track startup attempts and skip failed generations.
        bootCounting.enable = true;
      };

      # UEFI variables.
      # Allow modification of firmware boot entries.
      efi.canTouchEfiVariables = true;

      # Menu timeout.
      # Set the countdown before the default entry boots.
      timeout = 3;
    };
  };
}
