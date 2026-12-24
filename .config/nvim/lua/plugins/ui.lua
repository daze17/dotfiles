-- UI and theme plugins

return {
  -- { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },
  {
    "folke/snacks.nvim",
    priority = 1000,
    -- NOTE: must stay eager. Adding `keys` below would otherwise make lazy.nvim
    -- defer the whole plugin, and bigfile/quickfile/indent/animate need to be
    -- set up at startup to do anything.
    lazy = false,
    ---@type snacks.Config
    opts = {
      animate = {},
      indent = {},
      -- Skip treesitter/LSP/syntax on very large files
      bigfile = { enabled = true },
      -- Render a file before plugins load when opening straight from the shell
      quickfile = { enabled = true },
      picker = {
        enabled = true,
        -- keep telescope-ui-select as the `vim.ui.select` handler
        ui_select = false,
      },
    },
    -- stylua: ignore
    keys = {
      { "<leader>uu", function() Snacks.picker.undo() end, desc = "Undo history" },
      { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Changed files (git status)" },
      { "<leader>gB", function() Snacks.gitbrowse({ what = "file" }) end, mode = { "n", "x" }, desc = "Git browse (open)" },
      { "<leader>gY", function()
        Snacks.gitbrowse({
          what = "permalink",
          notify = false,
          open = function(url) vim.fn.setreg("+", url) end,
        })
      end, mode = { "n", "x" }, desc = "Git browse (copy permalink)" },
    },
    init = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        group = vim.api.nvim_create_augroup("snacks-toggles", { clear = true }),
        callback = function()
          -- stylua: ignore start
          Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
          Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
          Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
          Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
          Snacks.toggle.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map("<leader>uc")
          Snacks.toggle.line_number():map("<leader>ul")
          Snacks.toggle.diagnostics():map("<leader>ud")
          Snacks.toggle.treesitter():map("<leader>uT")
          Snacks.toggle.inlay_hints():map("<leader>uh")
          Snacks.toggle.indent():map("<leader>ui")
          Snacks.toggle.animate():map("<leader>ua")
          -- stylua: ignore end

          Snacks.toggle({
            name = "Format on Save",
            get = function()
              return not vim.g.disable_autoformat
            end,
            set = function(state)
              vim.g.disable_autoformat = not state
            end,
          }):map("<leader>uf")

          -- Zed-style expanded hunks: deleted lines rendered inline as virtual
          -- lines above the replacement, changed lines tinted, and intra-line
          -- word differences picked out. Off by default -- collapsed hunks are
          -- just the gutter bars, same as Zed.
          --
          -- NOTE: this has to be switched on at runtime. Passing
          -- `show_deleted = true` to setup() is ignored with a "now deprecated"
          -- warning; `toggle_deleted()` sets the same flag and still renders.
          Snacks.toggle({
            name = "Inline Git Diff",
            get = function()
              return require("gitsigns.config").config.linehl
            end,
            set = function(state)
              local gs = require("gitsigns")
              gs.toggle_linehl(state)
              gs.toggle_word_diff(state)
              gs.toggle_deleted(state)
            end,
          }):map("<leader>uD")

          Snacks.toggle({
            name = "Git Blame Line",
            get = function()
              return require("gitsigns.config").config.current_line_blame
            end,
            set = function(state)
              require("gitsigns").toggle_current_line_blame(state)
            end,
          }):map("<leader>ug")
        end,
      })
    end,
  },
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons", "catppuccin" },
    opts = {
      options = {
        -- NOTE: leave this as the default "buffers". mode = "tabs" would show
        -- vim tab pages, which is the thing we're deliberately not using.
        show_buffer_close_icons = false,
        diagnostics = "nvim_lsp",
        -- Zed shows its tab bar even with one file open
        always_show_bufferline = true,
        -- Don't let the bar run underneath the Neo-tree sidebar
        offsets = {
          { filetype = "neo-tree", text = "Explorer", highlight = "Directory", text_align = "left" },
        },
      },
    },
    config = function(_, opts)
      -- Theme the tabs with catppuccin's own bufferline palette so they stop
      -- clashing with the colorscheme. `get_theme()` hands back a *function*,
      -- not a table -- bufferline re-invokes it on every ColorScheme, so the
      -- tabs follow latte/mocha on their own. (rose-pine's equivalent is a
      -- plain table baked at require time, which is why it used to freeze on
      -- mocha-dark tabs over a light editor.)
      opts.highlights = require("catppuccin.special.bufferline").get_theme()
      require("bufferline").setup(opts)
    end,
    -- stylua: ignore
    keys = {
      -- Close the current "tab". Snacks.bufdelete removes the buffer while
      -- keeping the window layout intact -- plain :bd closes the window too.
      { "<leader>bd", function() Snacks.bufdelete() end, desc = "Close buffer" },
      { "<leader>bo", function() Snacks.bufdelete.other() end, desc = "Close other buffers" },
      { "<leader>bp", "<Cmd>BufferLinePick<CR>", desc = "Pick buffer" },
      { "<leader>bP", "<Cmd>BufferLineTogglePin<CR>", desc = "Toggle pin" },
      -- <C-tab> needs kitty's keyboard protocol; [b / ]b always work.
      { "<C-tab>", "<Cmd>BufferLineCycleNext<CR>", desc = "Next buffer" },
      { "<C-S-tab>", "<Cmd>BufferLineCyclePrev<CR>", desc = "Prev buffer" },
      { "]b", "<Cmd>BufferLineCycleNext<CR>", desc = "Next buffer" },
      { "[b", "<Cmd>BufferLineCyclePrev<CR>", desc = "Prev buffer" },
      { "<leader>1", "<Cmd>BufferLineGoToBuffer 1<CR>", desc = "Buffer 1" },
      { "<leader>2", "<Cmd>BufferLineGoToBuffer 2<CR>", desc = "Buffer 2" },
      { "<leader>3", "<Cmd>BufferLineGoToBuffer 3<CR>", desc = "Buffer 3" },
      { "<leader>4", "<Cmd>BufferLineGoToBuffer 4<CR>", desc = "Buffer 4" },
      { "<leader>5", "<Cmd>BufferLineGoToBuffer 5<CR>", desc = "Buffer 5" },
      { "<leader>6", "<Cmd>BufferLineGoToBuffer 6<CR>", desc = "Buffer 6" },
      { "<leader>7", "<Cmd>BufferLineGoToBuffer 7<CR>", desc = "Buffer 7" },
      { "<leader>8", "<Cmd>BufferLineGoToBuffer 8<CR>", desc = "Buffer 8" },
      { "<leader>9", "<Cmd>BufferLineGoToBuffer 9<CR>", desc = "Buffer 9" },
    },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    lazy = false,
    opts = {
      term_colors = true,
      -- NOTE: opaque, so it paints over kitty's background image. Set both of
      -- these to true to let the image show through again -- at the cost of the
      -- flat `#eff1f5` / `#1e1e2e` ground the theme is designed around.
      transparent_background = false,
      float = { transparent = false },
      integrations = {
        neotree = true,
        gitsigns = true,
        treesitter = true,
        which_key = true,
        snacks = true,
        mason = true,
        noice = true,
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      -- Bare "catppuccin" (not "catppuccin-latte") picks the flavour from
      -- `background`: latte when the terminal reports light, mocha when dark.
      vim.cmd.colorscheme("catppuccin")
    end,
  },
  -- lua/plugins/rose-pine.lua
  --
  {
    "rose-pine/neovim",
    name = "rose-pine",
    -- Kept installed but inactive; catppuccin above is the active theme.
    enabled = false,
    config = function()
      require("rose-pine").setup({
        variant = "auto", -- auto will follow system preference
        dark_variant = "moon", -- main, moon, or dawn (used when system is in dark mode)

        dim_inactive_windows = false,
        extend_background_behind_borders = true,

        enable = {
          terminal = true,
          legacy_highlights = true, -- Improve compatibility for previous versions of Neovim
          migrations = true, -- Handle deprecated options automatically
        },

        styles = {
          bold = true,
          italic = true,
          transparency = true,
        },

        groups = {
          border = "muted",
          link = "iris",
          panel = "surface",

          error = "love",
          hint = "iris",
          info = "foam",
          note = "pine",
          todo = "rose",
          warn = "gold",

          git_add = "foam",
          git_change = "rose",
          git_delete = "love",
          git_dirty = "rose",
          git_ignore = "muted",
          git_merge = "iris",
          git_rename = "pine",
          git_stage = "iris",
          git_text = "rose",
          git_untracked = "subtle",

          h1 = "iris",
          h2 = "foam",
          h3 = "rose",
          h4 = "gold",
          h5 = "pine",
          h6 = "foam",
        },

        highlight_groups = {
          -- Comment = { fg = "foam" },
          -- VertSplit = { fg = "muted", bg = "muted" },
          NormalFloat = { bg = "none" },
        },
      })

      vim.cmd("colorscheme rose-pine")
    end,
  },

  -- {
  --   "sphamba/smear-cursor.nvim",
  --   opts = {
  --     -- Smear cursor when switching buffers or windows.
  --     smear_between_buffers = false,
  --
  --     -- Smear cursor when moving within line or to neighbor lines.
  --     -- Use `min_horizontal_distance_smear` and `min_vertical_distance_smear` for finer control
  --     smear_between_neighbor_lines = false,
  --
  --     -- Draw the smear in buffer space instead of screen space when scrolling
  --     scroll_buffer_space = true,
  --
  --     -- Set to `true` if your font supports legacy computing symbols (block unicode symbols).
  --     -- Smears will blend better on all backgrounds.
  --     legacy_computing_symbols_support = false,
  --
  --     -- Smear cursor in insert mode.
  --     -- See also `vertical_bar_cursor_insert_mode` and `distance_stop_animating_vertical_bar`.
  --     smear_insert_mode = true,
  --   },
  -- },
  -- zen mode?
  -- Zen mode dimming
  {
    "folke/twilight.nvim",
    opts = {},
  },

  -- Enhanced UI notifications
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      function(_, opts)
        table.insert(opts.routes, {
          filter = {
            event = "notify",
            find = "No information available",
          },
          opts = { skip = true },
        })
      end,
    },
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
  },
  {
    "folke/todo-comments.nvim",
    event = "VimEnter",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = { signs = false },
  },
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    theme = "doom",
    config = function()
      require("dashboard").setup({
        theme = "hyper",
        config = {
          -- week_header = {
          --   enable = true,
          -- },
          header = {
            "⣿⣿⡑⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿",
            "⣿⡧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣟",
            "⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸",
            "⣿⡇⠀⠀⠀⠀⠀⢀⠂⣸⡇⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣹",
            "⣿⣷⣧⡀⠀⢀⡀⠸⠆⣸⣗⡱⠀⡀⠀⠀⢀⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼",
            "⣿⣿⣿⡇⠀⢸⠈⠛⠖⢼⣧⣷⡇⣶⢛⠀⠺⢯⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⣹",
            "⣿⣿⣿⣷⣼⡀⣧⣤⣤⣼⣿⣿⣿⣿⣿⡀⠛⠶⢬⣄⠀⠀⠀⠀⠀⢌⠀⠀⢀⣿",
            "⣿⣿⣿⣿⣿⣷⠹⣿⣯⣿⡿⣿⣿⣿⣿⣷⣤⣀⣤⣾⣾⠀⠀⠀⠰⠂⠀⢠⣸⣿",
            "⣿⣿⣿⣿⣿⣿⣷⡙⢿⡿⣐⠛⣿⣿⣿⣿⣿⣿⣿⣿⡗⠀⠀⢀⣀⣀⣄⣾⣿⣿",
            "⣿⣿⣿⣿⣿⣿⣿⣿⡆⠻⢿⣿⣻⣿⢿⣿⣿⣿⡿⠟⡈⠀⠀⠀⢹⣿⣿⣿⣿⣿",
            "⣿⣿⣿⣿⣿⡿⠟⠉⠀⠀⣮⡛⠷⠻⠛⠛⡉⠠⣐⣼⡆⠀⠀⠀⠈⠻⣿⣿⣿⣿",
            "⣿⡿⠟⠋⠁⠀⠀⠀⠀⢰⡿⠙⠀⢡⣬⣴⣶⣿⣿⣿⡇⠀⠀⠀⠀⠀⠈⠻⣿⣿",
            "⠉⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠈⢿⣽⣻⣿⣿⡿⠁⠀⠀⠀⠀⠀⠀⠐⠘⢿",
            "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⡿⣿⠿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉",
            "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
          },
          -- header = { "   Lazy.nvim  ", "asdfjdaskl" },
          shortcut = {
            { desc = "󰊳 Update", group = "@property", action = "Lazy update", key = "u" },
            {
              icon = " ",
              icon_hl = "@variable",
              desc = "Files",
              group = "Label",
              action = "Telescope find_files",
              key = "f",
            },
            {
              desc = " Apps",
              group = "DiagnosticHint",
              action = "Telescope app",
              key = "a",
            },
            {
              desc = " dotfiles",
              group = "Number",
              action = "Telescope dotfiles",
              key = "d",
            },
          },
        },
      })
    end,
    dependencies = { { "nvim-tree/nvim-web-devicons" } },
  },
  -- {
  -- 	"nickkadutskyi/jb.nvim",
  -- 	lazy = false,
  -- 	priority = 1000,
  -- 	opts = {},
  -- 	config = function()
  -- 		-- require("jb").setup({transparent = true})
  -- 		vim.cmd("colorscheme jb")
  -- 	end,
  -- },
}
