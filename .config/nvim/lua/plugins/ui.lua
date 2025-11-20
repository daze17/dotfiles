-- UI and theme plugins

return {
  -- { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },
  {
    "folke/snacks.nvim",
    ---@type snacks.Config
    opts = {
      animate = {
        -- ---@class snacks.animate.Config
        -- ---@field easing? snacks.animate.easing|snacks.animate.easing.Fn
        -- {
        --   ---@type snacks.animate.Duration|number
        --   duration = 20, -- ms per step
        --   easing = "linear",
        --   fps = 60, -- frames per second. Global setting for all animations
        -- },
      },
      indent = {
        -- your indent configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
      },
    },
  },
  -- {
  --   "akinsho/bufferline.nvim",
  --   version = "*",
  --   event = "ColorScheme",
  --   dependencies = "nvim-tree/nvim-web-devicons",
  --   opts = {
  --     options = {
  --       mode = "tabs",
  --       show_buffer_close_icons = false,
  --     },
  --   },
  --   -- config = function()
  --   --   local highlights = require("rose-pine.plugins.bufferline")
  --   --   require("bufferline").setup({
  --   --     -- mode = "tabs",
  --   --     -- show_buffer_close_icons = false,
  --   --     highlights = highlights,
  --   --   })
  --   -- end,
  -- },
  -- {
  --   "catppuccin/nvim",
  --   name = "catppuccin",
  --   priority = 1000,
  --   init = function()
  --     vim.cmd.colorscheme("catppuccin-mocha")
  --     vim.cmd.hi("Comment gui=none")
  --   end,
  -- },
  -- lua/plugins/rose-pine.lua
  --
  {
    "rose-pine/neovim",
    name = "rose-pine",
    config = function()
      require("rose-pine").setup({
        variant = "moon", -- auto, main, moon, or dawn
        dark_variant = "moon", -- main, moon, or dawn

        -- variant = "dawn", -- auto, main, moon, or dawn
        -- dark_variant = "dawn", -- main, moon, or dawn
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
      -- vim.cmd("colorscheme rose-pine-main")
      -- vim.cmd("colorscheme rose-pine")
      -- vim.cmd("colorscheme rose-pine-dawn")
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
