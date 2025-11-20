--[[

  =====================================================================
  ==================== Neovim Configuration ===========================
  =====================================================================

  This is the main entry point for Neovim configuration.
  All settings are organized in the lua/ directory:

  - lua/core/         : Core settings (options, keymaps, autocmds)
  - lua/plugins/      : Plugin configurations
  - lua/plugins/lsp/  : LSP-specific configurations

--]]

-- Load core configuration
require("core.options") -- Vim options and settings
require("core.keymaps") -- Key mappings
require("core.autocmds") -- Autocommands
require("core.lazy") -- Plugin manager and plugin loading

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
