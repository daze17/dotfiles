-- { -- You can easily change to a different colorscheme.
--   -- Change the name of the colorscheme plugin below, and then
--   -- change the command in the config to whatever the name of that colorscheme is.
--   --
--   -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
--   'folke/tokyonight.nvim',
--   priority = 1000, -- Make sure to load this before all the other start plugins.
--   init = function()
--     -- Load the colorscheme here.
--     -- Like many other themes, this one has different styles, and you could load
--     -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
--     -- vim.cmd.colorscheme 'tokyonight-night'
--     vim.cmd.colorscheme 'tokyonight-night'
--
--     -- You can configure highlights by doing something like:
--     vim.cmd.hi 'Comment gui=none'
--   end,
-- },
--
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
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "ColorScheme",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {
      options = {
        mode = "tabs",
        show_buffer_close_icons = false,
      },
    },
    -- config = function()
    -- 	local highlights = require("rose-pine.plugins.bufferline")
    -- 	require("bufferline").setup({ highlights = highlights })
    -- end,
  },
  -- {
  -- 	"catppuccin/nvim",
  -- 	name = "catppuccin",
  -- 	priority = 1000,
  -- 	init = function()
  -- 		vim.cmd.colorscheme("catppuccin-mocha")
  -- 		vim.cmd.hi("Comment gui=none")
  -- 	end,
  -- },
  -- lua/plugins/rose-pine.lua
  --
  {
    "rose-pine/neovim",
    name = "rose-pine",
    opts = {
      options = {
        variant = "auto", -- auto, main, moon, or dawn
        dark_variant = "main", -- main, moon, or dawn
      },
    },
    config = function()
      print(vim.o.background)
      vim.cmd("colorscheme rose-pine")
    end,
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
