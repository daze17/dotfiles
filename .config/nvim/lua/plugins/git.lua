-- Git integration plugins

local function git_root()
  local dir = vim.fn.expand("%:p:h")
  if dir == "" then
    dir = vim.uv.cwd()
  end
  return vim.fs.root(dir, ".git")
end

-- Every file git reports as changed (tracked + untracked), absolute and sorted.
local function changed_files()
  local root = git_root()
  if not root then
    return {}
  end

  local res = vim.system(
    { "git", "-C", root, "status", "--porcelain=v1", "-uall", "-z" },
    { text = true }
  ):wait()
  if res.code ~= 0 then
    return {}
  end

  local fields = vim.split(res.stdout or "", "\0", { plain = true })
  local files = {}
  local i = 1
  while i <= #fields do
    local entry = fields[i]
    i = i + 1
    if entry ~= "" then
      local status, path = entry:sub(1, 2), entry:sub(4)
      -- Renames/copies emit the origin path as an extra field; skip it.
      if status:match("[RC]") then
        i = i + 1
      end
      local abs = root .. "/" .. path
      -- Deleted files have nothing to jump into.
      if vim.uv.fs_stat(abs) then
        files[#files + 1] = abs
      end
    end
  end

  table.sort(files)
  return files
end

-- Is there another hunk in this buffer in `direction`? Returns nil when
-- gitsigns has not attached yet, which is not the same as "no hunks left".
local function has_hunk(direction)
  local hunks = require("gitsigns").get_hunks(vim.api.nvim_get_current_buf())
  if not hunks then
    return nil
  end
  local line = vim.api.nvim_win_get_cursor(0)[1]
  for _, hunk in ipairs(hunks) do
    local start = hunk.added.start
    if direction == "next" and start > line then
      return true
    elseif direction == "prev" and start < line then
      return true
    end
  end
  return false
end

-- gitsigns attaches asynchronously, so wait for hunks before jumping.
local function goto_edge_hunk(direction, tries)
  tries = tries or 0
  local gs = require("gitsigns")
  local hunks = gs.get_hunks(vim.api.nvim_get_current_buf())
  if hunks and #hunks > 0 then
    gs.nav_hunk(direction == "next" and "first" or "last")
  elseif tries < 40 then
    vim.defer_fn(function()
      goto_edge_hunk(direction, tries + 1)
    end, 25)
  end
end

-- Open the next/previous changed file. Returns false if there is nowhere else
-- to go (no repo, or the current file is the only changed one).
local function goto_changed_file(direction)
  local files = changed_files()
  if #files == 0 then
    return false
  end

  local current = vim.fn.expand("%:p")
  local index
  for i, file in ipairs(files) do
    if file == current then
      index = i
      break
    end
  end

  local target
  if index then
    target = direction == "next" and files[index % #files + 1] or files[(index - 2) % #files + 1]
  else
    target = direction == "next" and files[1] or files[#files]
  end

  if target == current then
    return false
  end

  -- An unrelated autocmd erroring out (a missing linter, say) must not abort
  -- navigation: the buffer is still open by then.
  pcall(vim.cmd.edit, vim.fn.fnameescape(target))
  if vim.fn.expand("%:p") ~= target then
    return false
  end
  goto_edge_hunk(direction)
  return true
end

local function nav_change(direction)
  return function()
    -- In a real diff split, defer to Vim's built-in diff navigation.
    if vim.wo.diff then
      vim.cmd("normal! " .. (direction == "next" and "]c" or "[c"))
      return
    end

    local more = has_hunk(direction)
    if more then
      require("gitsigns").nav_hunk(direction, { wrap = false })
    elseif more == nil or not goto_changed_file(direction) then
      -- Not attached yet, or this is the only changed file: stay put / wrap.
      require("gitsigns").nav_hunk(direction)
    end
  end
end

return {
  -- Lazygit integration
  {
    "kdheepak/lazygit.nvim",
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    keys = {
      { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
    },
  },

  -- Git signs and hunk operations
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "" },
        topdelete = { text = "" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
      },
      current_line_blame = true,
      -- Off by default upstream; needed so untracked files show signs and
      -- take part in `]c` / `[c` navigation.
      attach_to_untracked = true,
      on_attach = function(buffer)
        local gs = package.loaded.gitsigns

        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc })
        end

        -- stylua: ignore start
        map("n", "]c", nav_change("next"), "Next Change (across files)")
        map("n", "[c", nav_change("prev"), "Prev Change (across files)")
        map("n", "]C", function() gs.nav_hunk("last") end, "Last Hunk In File")
        map("n", "[C", function() gs.nav_hunk("first") end, "First Hunk In File")
        map({ "n", "v" }, "<leader>ghs", ":Gitsigns stage_hunk<CR>", "Stage Hunk")
        map({ "n", "v" }, "<leader>ghr", ":Gitsigns reset_hunk<CR>", "Reset Hunk")
        map("n", "<leader>ghS", gs.stage_buffer, "Stage Buffer")
        map("n", "<leader>ghu", gs.undo_stage_hunk, "Undo Stage Hunk")
        map("n", "<leader>ghR", gs.reset_buffer, "Reset Buffer")
        map("n", "<leader>ghp", gs.preview_hunk_inline, "Preview Hunk Inline")
        map("n", "<leader>ghb", function() gs.blame_line({ full = true }) end, "Blame Line")
        map("n", "<leader>ghd", gs.diffthis, "Diff This")
        map("n", "<leader>ghD", function() gs.diffthis("~") end, "Diff This ~")
        map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "GitSigns Select Hunk")
      end,
    },
  },
}
