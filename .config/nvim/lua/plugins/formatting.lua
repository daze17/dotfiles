-- Code formatting with conform.nvim

-- Everything prettier handles in this stack. `prettierd` is the daemon (fast,
-- installed via mason); `prettier` is the fallback when it isn't around.
local prettier = { "prettierd", "prettier" }

return {
  "stevearc/conform.nvim",
  lazy = false,
  keys = {
    {
      "<leader>f",
      function()
        require("conform").format({ async = true })
      end,
      mode = "",
      desc = "[F]ormat buffer",
    },
  },
  opts = {
    notify_on_error = false,
    -- Applies to <leader>f and to format-on-save alike.
    --   stop_after_first: run the first *available* formatter in a list, not all
    --     of them. This replaces the old nested `{ { "a", "b" } }` syntax, which
    --     conform now hard-errors on ("The nested {} syntax ... has been
    --     replaced by the stop_after_first option").
    --   lsp_format: the successor to the deprecated `lsp_fallback = true`.
    default_format_opts = {
      stop_after_first = true,
      lsp_format = "fallback",
    },
    format_on_save = function(bufnr)
      -- Toggled at runtime with <leader>uf (see the snacks.nvim spec in ui.lua)
      if vim.g.disable_autoformat then
        return
      end
      -- Languages without a well standardized coding style: format only if a
      -- real formatter is configured, never via the LSP.
      local no_lsp_format = { c = true, cpp = true }
      return {
        timeout_ms = 500,
        lsp_format = no_lsp_format[vim.bo[bufnr].filetype] and "never" or "fallback",
      }
    end,
    formatters_by_ft = {
      lua = { "stylua" },
      typescript = prettier,
      typescriptreact = prettier,
      javascript = prettier,
      javascriptreact = prettier,
      json = prettier,
      jsonc = prettier,
      yaml = prettier,
      markdown = prettier,
      html = prettier,
      css = prettier,
      scss = prettier,
      less = prettier,
      graphql = prettier,
    },
  },
}
