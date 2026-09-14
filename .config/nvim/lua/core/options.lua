-- [[ Setting options ]]
-- See `:help vim.opt` and `:help option-list`

-- Set <space> as the leader key
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- Make line numbers default
vim.opt.number = true
-- Relative numbers, matching the Zed config (relative_line_numbers: true).
-- Paired with `number` above this gives a hybrid ruler: absolute on the cursor
-- line, relative everywhere else. <leader>uL toggles it at runtime.
vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = "a"

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Sync clipboard between OS and Neovim.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.opt.clipboard = "unnamedplus"

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Don't let the main splits jump when a sidebar opens
vim.opt.splitkeep = "screen"

-- Allow going past end-of-line in visual block mode
vim.opt.virtualedit = "block"

-- Use git instead of swap/backup files. Also stops the stale-swapfile
-- "found a swap file" prompts after a crash.
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'` and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.opt.inccommand = "split"

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 9

-- Set highlight on search, but clear on pressing <Esc> in normal mode
vim.opt.hlsearch = true

-- Set fold level start (for nvim-ufo)
vim.opt.foldlevelstart = 99

-- ornicar runs snacks with animations off
vim.g.snacks_animate = false

-- vim: ts=2 sts=2 sw=2 et
