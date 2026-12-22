{
  # Zsh configuration.
  # Tailor the interactive shell.
  programs.zsh = {
    # Program activation.
    # Enable the Zsh command interpreter.
    enable = true;

    # Directory navigation.
    # Move by entering folder names.
    autocd = true;

    # Key bindings.
    # Select the Emacs-style keymap.
    defaultKeymap = "emacs";

    # Syntax highlighting.
    # Mark commands and their components as they are entered.
    fastSyntaxHighlighting.enable = true;

    # Command suggestions.
    # Display previous entries as you type.
    autosuggestion.enable = true;

    # History search.
    # Look up commands by any part of their text.
    historySubstringSearch.enable = true;

    # History settings.
    # Determine which commands are stored and filtered.
    history = {
      # Duplicate entries.
      # Remove older copies of commands from history.
      ignoreAllDups = true;

      # Leading whitespace.
      # Omit commands that begin with a space.
      ignoreSpace = true;

      # Extended format.
      # Record the start time and duration of each command.
      extended = true;
    };

    # Command aliases.
    # Run power commands through sudo without wall messages.
    shellAliases = {
      reboot = "sudo reboot --no-wall";
      shutdown = "sudo shutdown --no-wall now";
    };
  };
}
