{ pkgs, ... }: {
  # Terminal editor.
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
    # Collects my preferences in one place.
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
      -- Makes wrapped text easy to read.
      vim.opt.linebreak = true
      vim.opt.breakindent = true

      -- Gentle movement.
      -- Steps through long paragraphs row by row.
      vim.opt.smoothscroll = true

      -- Open folds.
      -- Shows whole files right away.
      vim.opt.foldenable = false

      -- Row highlight.
      -- Easier spotting where I landed after scrolling.
      vim.opt.cursorline = true

      -- Thin marker.
      -- Stays narrow while I switch modes.
      vim.opt.guicursor = "n-v-c:ver25,i:ver25,r:ver25"

      -- Trailing spot.
      -- Allows my cursor to rest beyond final characters.
      vim.opt.virtualedit = "onemore"

      -- Window splits.
      -- Opens fresh panes in natural reading order.
      vim.opt.splitbelow = true
      vim.opt.splitright = true

      -- Floating windows.
      -- Outlines popups so they stand apart.
      vim.opt.winborder = "rounded"

      -- Lasting undo.
      -- History survives closing a file.
      vim.opt.undofile = true

      -- Unsaved changes.
      -- Asks before discarding work, instead of failing.
      vim.opt.confirm = true

      -- Forgiving search.
      -- Only a capital letter turns strictness on.
      vim.opt.ignorecase = true
      vim.opt.smartcase = true

      -- Live preview.
      -- Displays substitutions in a separate pane as I type.
      vim.opt.inccommand = "split"

      -- System paste.
      -- Carries yanks over to other applications.
      vim.opt.clipboard = "unnamedplus"

      -- True color.
      -- Lets my highlighter plugin render exact shades.
      vim.opt.termguicolors = true

      -- Wallpaper palette.
      -- Maps screen elements to my own colors.
      local highlights = {
        Normal = { fg = "#d1bfcf", bg = "NONE" },
        NormalNC = { fg = "#d1bfcf", bg = "NONE" },
        NormalFloat = { fg = "#d1bfcf", bg = "NONE" },
        FloatBorder = { fg = "#a2000b", bg = "NONE" },
        EndOfBuffer = { bg = "NONE" },
        WinSeparator = { fg = "#a2000b", bg = "NONE" },
        Comment = { fg = "#8e9093", italic = true },
        Statement = { fg = "#e0454f", bold = true },
        PreProc = { fg = "#e0454f" },
        Constant = { fg = "#d9894f" },
        String = { fg = "#7fa89f" },
        Function = { fg = "#d98a9a" },
        Type = { fg = "#9fc4bc" },
        Identifier = { fg = "#e0dde0" },
        ["@variable"] = { fg = "#d1bfcf" },
        Special = { fg = "#d98a9a" },
        Operator = { fg = "#afa2b0" },
        Delimiter = { fg = "#afa2b0" },
        Title = { fg = "#e0454f", bold = true },
        Directory = { fg = "#9fc4bc" },
        LineNr = { fg = "#777a7d" },
        CursorLine = { bg = "#3d1a20" },
        CursorLineNr = { fg = "#e0454f", bold = true },
        Visual = { bg = "#5c1420" },
        YankFlash = { fg = "#0a0808", bg = "#d9894f" },
        Search = { fg = "#e0dde0", bg = "#2c4e4d" },
        CurSearch = { fg = "#e0dde0", bg = "#c10019" },
        IncSearch = { fg = "#e0dde0", bg = "#c10019" },
        MatchParen = { fg = "#d9894f", bold = true, underline = true },
        Pmenu = { fg = "#d1bfcf", bg = "#101314" },
        PmenuSel = { fg = "#e0dde0", bg = "#5c0000" },
        StatusLine = { fg = "#e0dde0", bg = "#8d000b" },
        StatusLineNC = { fg = "#afa2b0", bg = "#410000" },
        MiniTablineCurrent = { fg = "#e0dde0", bg = "#8d000b", bold = true },
        MiniTablineVisible = { fg = "#d1bfcf", bg = "#410000" },
        MiniTablineHidden = { fg = "#a0a2a5", bg = "NONE" },
        MiniTablineModifiedCurrent = { fg = "#ffb8b0", bg = "#8d000b", bold = true },
        MiniTablineModifiedVisible = { fg = "#ffb8b0", bg = "#410000" },
        MiniTablineModifiedHidden = { fg = "#d98a9a", bg = "NONE" },
        TablineFill = { bg = "NONE" },
      }

      -- Actual painting.
      -- Hands each pair over to Neovim.
      for group, style in pairs(highlights) do
        vim.api.nvim_set_hl(0, group, style)
      end

      -- Copy feedback.
      -- Briefly lights up whatever I just yanked.
      vim.api.nvim_create_autocmd("TextYankPost", {
        callback = function()
          vim.hl.on_yank({ higroup = "YankFlash", timeout = 250 })
        end,
      })

      -- Syntax trees.
      -- Lights up nested Lua when I open Nix.
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "nix",
        callback = function()
          vim.treesitter.start()
        end,
      })
    '';

    # Small helpers.
    # Adds comforts that Neovim lacks by default.
    plugins = with pkgs.vimPlugins; [
      # Embedded code.
      # Paints Lua snippets found within Nix strings.
      (nvim-treesitter.withPlugins (parsers: [
        parsers.nix
        parsers.bash
      ]))

      # Paired brackets.
      # Types each closing half for me.
      {
        plugin = nvim-autopairs;
        config = ''require("nvim-autopairs").setup()'';
      }

      # Color previews.
      # Reveals every written value as its real shade.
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
                -- Draws one square beside code, leaving it untouched.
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

      # Buffer tabs.
      # Gathers open files above my code.
      {
        plugin = mini-tabline;
        config = ''
          require("mini.tabline").setup({
            -- Plain labels.
            -- Spares me from installing another library.
            show_icons = false,

            -- Extra indicator.
            -- Reserves that line purely for open files.
            tabpage_section = "none",
          })
        '';
      }
    ];
  };

  # Automatic coloring.
  # Recognizes embedded Lua without any markers.
  xdg.configFile."nvim/after/queries/nix/injections.scm".text = ''
    ;; extends

    ((binding
      attrpath: (attrpath) @_name
      expression: (indented_string_expression
        (string_fragment) @injection.content))
      (#eq? @_name "initLua")
      (#set! injection.language "lua"))

    ((binding_set
      (binding
        attrpath: (attrpath) @_plugin)
      (binding
        attrpath: (attrpath) @_config
        expression: (indented_string_expression
          (string_fragment) @injection.content)))
      (#eq? @_plugin "plugin")
      (#eq? @_config "config")
      (#set! injection.language "lua"))
  '';
}
