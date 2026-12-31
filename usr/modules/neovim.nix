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

      -- Copy feedback.
      -- Briefly lights up whatever I just yanked.
      vim.api.nvim_create_autocmd("TextYankPost", {
        callback = function()
          vim.hl.on_yank()
        end
      })

      -- Console fallback.
      -- Skips virtual terminals, which lack rich shades.
      if vim.env.TERM -= "linux" then
        -- Wallpaper palette.
        -- Names tones picked from my desktop picture.
        local colors = {
          surface = "#0f1111",
          wine = "#330104",
          deep = "#780103",
          dark = "#980107",
          red = "#ef1026",
          text = "#cdb6c5",
          bright = "#e9dae5",
          muted = "#968f9a",
          dim = "#507f71",
          faint = "#2e524c",
          leaf = "#4c8275",
          leafDark = "#182a29",
          teal = "#77a697",
          sand = "#a47844",
          olive = "#c69d71",
          rose = "#cdafc1",
          slate = "#9dc5b9",
          changeLine = "#2a1e11",
          changeText = "#46321c"
        }

        -- Highlight rules.
        -- Assigns styles to each screen element.
        local groups = {
          Normal = { fg = colors.text, bg = "NONE" },
          NormalNC = { fg = colors.text, bg = "NONE" },
          NormalFloat = { fg = colors.text, bg = colors.surface },
          FloatBorder = { fg = colors.dark, bg = colors.surface },
          SignColumn = { bg = "NONE" },
          LineNr = { fg = colors.faint },
          CursorLine = { bg = colors.surface },
          CursorLineNr = { fg = colors.red, bold = true },
          Visual = { bg = colors.wine },
          Search = { fg = colors.bright, bg = colors.wine },
          CurSearch = { fg = colors.bright, bg = colors.deep, bold = true },
          IncSearch = { fg = colors.bright, bg = colors.deep },
          MatchParen = { fg = colors.bright, bg = colors.wine, bold = true },
          StatusLine = { fg = colors.text, bg = colors.wine },
          StatusLineNC = { fg = colors.dim, bg = colors.surface },
          WinSeparator = { fg = colors.leafDark },
          TabLine = { fg = colors.muted, bg = colors.surface },
          TabLineSel = { fg = colors.bright, bg = colors.deep },
          TabLineFill = { bg = "NONE" },
          Pmenu = { fg = colors.text, bg = colors.surface },
          PmenuSel = { fg = colors.bright, bg = colors.deep },
          PmenuThumb = { bg = colors.dark },
          Folded = { fg = colors.muted, bg = colors.surface },
          NonText = { fg = colors.faint },
          Comment = { fg = colors.dim, italic = true },
          Constant = { fg = colors.sand },
          String = { fg = colors.teal },
          Identifier = { fg = colors.rose },
          ["@variable"] = { fg = colors.text },
          Function = { fg = colors.slate },
          Statement = { fg = colors.red, bold = true },
          Operator = { fg = colors.muted },
          Delimiter = { fg = colors.muted },
          PreProc = { fg = colors.rose },
          Type = { fg = colors.olive },
          Special = { fg = colors.rose },
          Title = { fg = colors.red, bold = true },
          Directory = { fg = colors.red },
          Question = { fg = colors.rose },
          MoreMsg = { fg = colors.rose },
          ModeMsg = { fg = colors.muted },
          ErrorMsg = { fg = colors.red, bold = true },
          WarningMsg = { fg = colors.sand },
          DiagnosticError = { fg = colors.red },
          DiagnosticWarn = { fg = colors.sand },
          DiagnosticInfo = { fg = colors.muted },
          DiagnosticHint = { fg = colors.teal },
          DiagnosticOk = { fg = colors.leaf },
          Added = { fg = colors.leaf },
          Changed = { fg = colors.sand },
          Removed = { fg = colors.red },
          DiffAdd = { bg = colors.leafDark },
          DiffChange = { bg = colors.changeLine },
          DiffDelete = { fg = colors.red, bg = colors.wine },
          DiffText = { bg = colors.changeText }
        }

        -- Actual painting.
        -- Hands each pair over to Neovim.
        for name, value in pairs(groups) do
          vim.api.nvim_set_hl(0, name, value)
        end
      end
    '';

    # Small helpers.
    # Adds comforts that Neovim lacks by default.
    plugins = with pkgs.vimPlugins; [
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
        config = ''require("colorizer").setup()'';
      }
    ];
  };
}
