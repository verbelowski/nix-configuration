{ ... }: {
  # Locale settings.
  # Set language and regional preferences.
  i18n = {
    # Default locale.
    # Use US English as the system language.
    defaultLocale = "en_US.UTF-8";

    # Regional formats.
    # Apply Polish conventions except for messages and sorting.
    extraLocaleSettings = {
      LC_ADDRESS = "pl_PL.UTF-8";
      LC_IDENTIFICATION = "pl_PL.UTF-8";
      LC_MEASUREMENT = "pl_PL.UTF-8";
      LC_MONETARY = "pl_PL.UTF-8";
      LC_NAME = "pl_PL.UTF-8";
      LC_NUMERIC = "pl_PL.UTF-8";
      LC_PAPER = "pl_PL.UTF-8";
      LC_TELEPHONE = "pl_PL.UTF-8";
      LC_TIME = "pl_PL.UTF-8";
    };
  };

  # Geographic region.
  # Select the Warsaw time zone.
  time.timeZone = "Europe/Warsaw";
}
