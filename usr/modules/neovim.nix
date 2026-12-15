{ ... }: {
  # Neovim configuration.
  # Customize the editor and its preferences.
  programs.neovim = {
    # Activation state.
    # Enable the Neovim editor.
    enable = true;

    # Default editor.
    # Assign Neovim to the `EDITOR` variable.
    defaultEditor = true;

    # Command aliases.
    # Provide `vi` and `vim` commands.
    viAlias = true;
    vimAlias = true;

    # Editor preferences.
    # Set Neovim options using Lua.
    initLua = ''
      -- Line numbering.
      -- Show absolute line numbers.
      vim.opt.number = true

      -- End-of-buffer markers.
      -- Hide the tilde characters below the last line.
      vim.opt.fillchars = { eob = " " }

      -- Indentation style.
      -- Use two spaces instead of tab characters.
      vim.opt.tabstop = 2
      vim.opt.shiftwidth = 2
      vim.opt.expandtab = true

      -- Line highlighting.
      -- Mark the row under the cursor.
      vim.opt.cursorline = true

      -- Persistent undo.
      -- Store changes on disk to revert them after a restart.
      vim.opt.undofile = true

      -- Search behavior.
      -- Ignore case unless uppercase letters are used.
      vim.opt.ignorecase = true
      vim.opt.smartcase = true
    '';
  };
}
