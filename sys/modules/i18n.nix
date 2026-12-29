{
  # Language choices.
  # Separates interface text from number formats.
  i18n = {
    # System messages.
    # Errors in English are far easier to search online.
    defaultLocale = "en_US.UTF-8";

    # Local conventions.
    # Follows how people write things in Poland.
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

  # Clock zone.
  # Follows Warsaw, including daylight saving.
  time.timeZone = "Europe/Warsaw";
}
