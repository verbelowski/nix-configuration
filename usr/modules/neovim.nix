{
  # Main editor.
  # Light enough for quick edits from a tty.
  programs.neovim = {
    # Basic installation.
    # Comes with its generated init file.
    enable = true;

    # Default choice.
    # Gets picked up by tools reading environment variables.
    defaultEditor = true;

    # Old habits.
    # My fingers still reach for classic names.
    viAlias = true;
    vimAlias = true;

    # Lua settings.
    # Only basics, no plugins yet.
    initLua = ''
      -- Line markers.
      -- Error messages from Nix cite them.
      vim.opt.number = true

      -- Cleaner margin.
      -- Hides tildes below the last row.
      vim.opt.fillchars = { eob = " " }

      -- Two spaces.
      -- Follows what .editorconfig says.
      vim.opt.tabstop = 2
      vim.opt.shiftwidth = 2
      vim.opt.expandtab = true

      -- Row highlight.
      -- Easier spotting where I landed after scrolling.
      vim.opt.cursorline = true

      -- Lasting undo.
      -- History survives closing a file.
      vim.opt.undofile = true

      -- Forgiving search.
      -- Only a capital letter turns strictness on.
      vim.opt.ignorecase = true
      vim.opt.smartcase = true
    '';
  };
}
