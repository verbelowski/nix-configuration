{ ... }: {
  # Zsh configuration.
  # Tailor the interactive shell.
  programs.zsh = {
    # Activation state.
    # Enable the Zsh shell.
    enable = true;

    # Directory navigation.
    # Change directories by entering their names.
    autocd = true;

    # Key bindings.
    # Select the Emacs-style keymap.
    defaultKeymap = "emacs";

    # Environment variables.
    # Set Neovim as the preferred text editor.
    envExtra = ''
      export EDITOR=nvim
      export VISUAL=nvim
    '';

    # Syntax highlighting.
    # Mark commands and their components as they are entered.
    fastSyntaxHighlighting.enable = true;

    # Command suggestions.
    # Display previous commands as you type.
    autosuggestion.enable = true;

    # History search.
    # Look up commands by any part of their text.
    historySubstringSearch.enable = true;

    # Command history.
    # Determine which commands are stored and filtered.
    history = {
      # Duplicate entries.
      # Remove older copies of commands from history.
      ignoreAllDups = true;

      # Leading space.
      # Omit commands that start with a space.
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
