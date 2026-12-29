{ vars, ... }: {
  # Network basics.
  # Connects this machine while guarding privacy.
  networking = {
    # Machine name.
    # Helps me spot this computer nearby.
    hostName = vars.hostname;

    # Quad9 resolvers.
    # Blocks known malicious domains.
    nameservers = [
      "9.9.9.9#dns.quad9.net"
      "149.112.112.112#dns.quad9.net"
      "2620:fe::fe#dns.quad9.net"
      "2620:fe::9#dns.quad9.net"
    ];

    # Connection manager.
    # Spares me from writing profiles by hand.
    networkmanager = {
      # Easy roaming.
      # Joins new access points with one command.
      enable = true;

      # Shared resolver.
      # Otherwise, both daemons would compete over resolv.conf.
      dns = "systemd-resolved";

      # Radio preferences.
      # No effect while an Ethernet cable is plugged in.
      wifi = {
        # Active radio.
        # Lag spikes are too high a price on this desktop.
        powersave = false;

        # Tracking defense.
        # Access points see a fresh hardware address every time.
        macAddress = "random";
      };
    };
  };

  # Name lookups.
  # Controls where my queries go, and how safely.
  services.resolved = {
    # Local stub.
    # Caches answers, then encrypts upstream traffic.
    enable = true;

    # Lookup policy.
    # Refuses shortcuts that might weaken privacy.
    settings.Resolve = {
      # Global route.
      # Stops DHCP servers from winning some queries.
      Domains = [ "~." ];

      # Signed answers.
      # Rejects fake records, despite occasional breakage.
      DNSSEC = "true";

      # Encrypted transport.
      # Stops my provider from reading queries.
      DNSOverTLS = "true";

      # Neighbor spoofing.
      # Multicast questions are easy to answer falsely.
      LLMNR = "false";

      # No backup list.
      # Removes every built in provider.
      FallbackDNS = [ ];
    };
  };
}
