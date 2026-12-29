{
  # Shell basics.
  # Comfort features I missed in Bash.
  programs.zsh = {
    # Generated dotfile.
    # Without it, none of the options below reach .zshrc.
    enable = true;

    # Quick jumps.
    # Enters any folder by its path.
    autocd = true;

    # Familiar shortcuts.
    # Prevents accidental modal keys from my EDITOR.
    defaultKeymap = "emacs";

    # Color feedback.
    # Typos stand out before I press Enter.
    fastSyntaxHighlighting.enable = true;

    # Inline hints.
    # Past commands get suggested while typing.
    autosuggestion.enable = true;

    # Partial search.
    # Finds entries matching whatever I typed.
    historySubstringSearch.enable = true;

    # Command log.
    # How past input gets stored.
    history = {
      # Unique lines.
      # Repeats push older copies out, keeping lookups short.
      ignoreAllDups = true;

      # Private commands.
      # Drops sensitive input after leading spaces.
      ignoreSpace = true;

      # Time records.
      # Handy for working out when something broke.
      extended = true;
    };

    # Short forms.
    # No broadcast message, since nobody else is logged in.
    shellAliases = {
      reboot = "sudo reboot --no-wall";
      shutdown = "sudo shutdown --no-wall now";
    };
  };
}
