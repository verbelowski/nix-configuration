{ vars, ... }: {
  # Network configuration.
  # Provide host connectivity and name resolution.
  networking = {
    # Host identity.
    # Assign the system hostname.
    hostName = vars.hostname;

    # DNS servers.
    # Specify Quad9 resolver addresses.
    nameservers = [
      "9.9.9.9#dns.quad9.net"
      "149.112.112.112#dns.quad9.net"
      "2620:fe::fe#dns.quad9.net"
      "2620:fe::9#dns.quad9.net"
    ];

    # Connection management.
    # Configure wired and wireless interfaces.
    networkmanager = {
      # Activation state.
      # Enable NetworkManager at startup.
      enable = true;

      # DNS integration.
      # Route name resolution through systemd-resolved.
      dns = "systemd-resolved";

      # Wireless networking.
      # Set Wi-Fi adapter preferences.
      wifi = {
        # Power saving.
        # Keep the Wi-Fi radio fully awake.
        powersave = false;

        # Tracking protection.
        # Randomize the MAC address on every connection.
        macAddress = "random";
      };
    };
  };

  # DNS resolver.
  # Handle system-wide name lookups.
  services.resolved = {
    # Activation state.
    # Turn on systemd-resolved.
    enable = true;

    # Resolver settings.
    # Apply security options to DNS queries.
    settings.Resolve = {
      # DNSSEC validation.
      # Verify the authenticity of DNS responses.
      DNSSEC = "true";

      # Encrypted transport.
      # Require TLS for communication with DNS servers.
      DNSOverTLS = "true";
    };
  };
}
