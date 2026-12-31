{ pkgs, ... }: {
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
    vimdiffAlias = true;

    # Lua settings.
    # Keeps my preferences in one place.
    initLua = ''
      -- Line markers.
      -- Error messages from Nix cite them.
      vim.opt.number = true

      -- Cleaner margin.
      -- Hides tildes below the last row.
      vim.opt.fillchars = { eob = " " }

      -- Slim edge.
      -- Leaves more room for code on screen.
      vim.opt.signcolumn = "no"

      -- Two spaces.
      -- Follows what .editorconfig says.
      vim.opt.tabstop = 2
      vim.opt.shiftwidth = 2
      vim.opt.expandtab = true

      -- Long paragraphs.
      -- Keeps wrapped text readable while scrolling.
      vim.opt.linebreak = true
      vim.opt.breakindent = true
      vim.opt.smoothscroll = true

      -- Open folds.
      -- Shows whole files right away.
      vim.opt.foldenable = false

      -- Row highlight.
      -- Easier spotting where I landed after scrolling.
      vim.opt.cursorline = true

      -- Thin marker.
      -- Keeps one narrow shape while I switch modes.
      vim.opt.guicursor = "n-v-c:ver25,i:ver25,r:ver25"

      -- Window splits.
      -- Opens fresh panes in natural reading order.
      vim.opt.splitbelow = true
      vim.opt.splitright = true

      -- Floating windows.
      -- Outlines popups so they stand apart.
      vim.opt.winborder = "rounded"

      -- True color.
      -- Lets my highlighter plugin render exact shades.
      vim.opt.termguicolors = true

      -- Lasting undo.
      -- History survives closing a file.
      vim.opt.undofile = true

      -- Forgiving search.
      -- Only a capital letter turns strictness on.
      vim.opt.ignorecase = true
      vim.opt.smartcase = true

      -- Live preview.
      -- Displays substitutions in a separate pane as I type.
      vim.opt.inccommand = "split"

      -- System paste.
      -- Lets yanks reach other applications directly.
      vim.opt.clipboard = "unnamedplus"

      -- Copy feedback.
      -- Briefly lights up whatever I just yanked.
      vim.api.nvim_create_autocmd("TextYankPost", {
        callback = function()
          vim.hl.on_yank()
        end,
      })

      -- Syntax trees.
      -- Parses files deeply, revealing nested languages.
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "nix",

        callback = function()
          vim.treesitter.start()
        end,
      })
    '';

    # Wayland bridge.
    # Gives Neovim tools for reaching the desktop clipboard.
    extraPackages = with pkgs; [ wl-clipboard ];

    # Small helpers.
    # Adds comforts that Neovim lacks by default.
    plugins = with pkgs.vimPlugins; [
      # Embedded code.
      # Paints Lua snippets found within Nix strings.
      (nvim-treesitter.withPlugins (parsers: [
        parsers.nix
        parsers.lua
      ]))

      # Paired brackets.
      # Types each closing half for me.
      {
        plugin = nvim-autopairs;
        config = ''require("nvim-autopairs").setup()'';
      }

      # Color previews.
      # Reveals each hex code as its real shade.
      {
        plugin = nvim-colorizer-lua;
        config = ''
          require("colorizer").setup({
            -- Personal choices.
            -- Overrides stock values I disagree with.
            options = {
              -- Detection rules.
              -- Chooses which notations get recognized.
              parsers = {
                -- Plain words.
                -- Stops ordinary text like Red from lighting up.
                names = {
                  enable = false,
                },

                -- Alpha channel.
                -- Reads eight digit codes, including transparency.
                hex = {
                  rrggbbaa = true,
                },

                -- CSS functions.
                -- Handles notations common in web styling.
                rgb = { enable = true },
                hsl = { enable = true },
                oklch = { enable = true },
              },

              -- Preview style.
              -- Controls how matches look on screen.
              display = {
                -- Separate marker.
                -- Leaves code untouched and draws a square beside it.
                mode = "virtualtext",

                -- Leading square.
                -- Puts it ahead of each value.
                virtualtext = {
                  position = "before",
                },
              },
            },
          })
        '';
      }
    ];
  };
}
