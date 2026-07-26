-- System clipboard
--
vim.opt.clipboard = "unnamedplus"
vim.g.mapleader = " "

-- Mongolian-Cyrillic keyboard layout support.
-- Each part is "from;to": the char the Mongolian layout emits, mapped to the
-- char that key would emit on US QWERTY. Applies to normal/visual/op-pending
-- modes only -- insert mode still types Cyrillic normally.
-- Uses vim.o (not vim.opt) so the escaped "\," is not mangled by list parsing.
vim.o.langmap = table.concat({
	"ЙМЁБУӨАХШРОЛТИҮЗФЖЫЭГСЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ",
	"ймёбуөахшролтиүзфжыэгсцчня;abcdefghijklmnopqrstuvwxyz",
	"дпьвю;\\;'\\,./", -- the ; ' , . / keys
	'ДПЬВЮ;:"<>?', -- ...shifted
	"къ;[]",
	"КЪ;{}",
}, ",")

-- Highlight on yank (built-in)
vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("highlight_yank", {}),
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
	end,
})

-- VSCode-specific keybindings
if vim.g.vscode then
	local vscode = require("vscode-neovim")

	-- Navigate changes
	vim.keymap.set("n", "]c", function()
		vscode.call("workbench.action.editor.nextChange")
	end)

	vim.keymap.set("n", "[c", function()
		vscode.call("workbench.action.editor.previousChange")
	end)

	-- Navigate diagnostics
	vim.keymap.set("n", "]d", function()
		vscode.call("editor.action.marker.next")
	end)

	vim.keymap.set("n", "[d", function()
		vscode.call("editor.action.marker.prev")
	end)
end

-- TEST
-- In your init.lua (inside the if vim.g.vscode block)

local vscode = require("vscode-neovim")

-- Quick file navigation
vim.keymap.set("n", "<leader>ff", function()
	vscode.call("workbench.action.quickOpen")
end, { desc = "Find files" })

vim.keymap.set("n", "<leader>fg", function()
	vscode.call("workbench.action.findInFiles")
end, { desc = "Find in files" })

vim.keymap.set("n", "<leader>fs", function()
	vscode.call("workbench.action.gotoSymbol")
end, { desc = "Find symbols" })

-- LSP actions
vim.keymap.set("n", "gd", function()
	vscode.call("editor.action.revealDefinition")
end, { desc = "Go to definition" })

vim.keymap.set("n", "gr", function()
	vscode.call("editor.action.goToReferences")
end, { desc = "Go to references" })

vim.keymap.set("n", "gi", function()
	vscode.call("editor.action.goToImplementation")
end, { desc = "Go to implementation" })

vim.keymap.set("n", "<leader>rn", function()
	vscode.call("editor.action.rename")
end, { desc = "Rename symbol" })

vim.keymap.set("n", "<leader>ca", function()
	vscode.call("editor.action.quickFix")
end, { desc = "Code actions" })

vim.keymap.set("n", "K", function()
	vscode.call("editor.action.showHover")
end, { desc = "Show hover" })

-- Git integration
vim.keymap.set("n", "<leader>gb", function()
	vscode.call("gitlens.toggleLineBlame")
end, { desc = "Toggle git blame" })

vim.keymap.set("n", "]h", function()
	vscode.call("workbench.action.editor.nextChange")
end, { desc = "Next hunk" })

vim.keymap.set("n", "[h", function()
	vscode.call("workbench.action.editor.previousChange")
end, { desc = "Previous hunk" })

-- Buffer/Tab management
vim.keymap.set("n", "<leader>bd", function()
	vscode.call("workbench.action.closeActiveEditor")
end, { desc = "Close buffer" })

-- vim.keymap.set("n", "<Tab>", function()
-- 	vscode.call("workbench.action.nextEditor")
-- end, { desc = "Next buffer" })

-- vim.keymap.set("n", "<S-Tab>", function()
-- 	vscode.call("workbench.action.previousEditor")
-- end, { desc = "Previous buffer" })

-- Split navigation (if you use splits)
vim.keymap.set("n", "<C-h>", function()
	vscode.call("workbench.action.navigateLeft")
end)

vim.keymap.set("n", "<C-l>", function()
	vscode.call("workbench.action.navigateRight")
end)

vim.keymap.set("n", "<C-j>", function()
	vscode.call("workbench.action.navigateDown")
end)

vim.keymap.set("n", "<C-k>", function()
	vscode.call("workbench.action.navigateUp")
end)

-- Toggle sidebar/terminal
vim.keymap.set("n", "<leader>e", function()
	vscode.call("workbench.action.toggleSidebarVisibility")
end, { desc = "Toggle explorer" })

vim.keymap.set("n", "<leader>t", function()
	vscode.call("workbench.action.terminal.toggleTerminal")
end, { desc = "Toggle terminal" })

-- Format document
vim.keymap.set("n", "<leader>f", function()
	vscode.call("editor.action.formatDocument")
end, { desc = "Format document" })

-- Comment toggle (works in visual mode too)
vim.keymap.set({ "n", "v" }, "gc", function()
	vscode.call("editor.action.commentLine")
end, { desc = "Toggle comment" })

-- Fold toggles
vim.keymap.set("n", "za", function()
	vscode.call("editor.toggleFold")
end)

vim.keymap.set("n", "zM", function()
	vscode.call("editor.foldAll")
end)

vim.keymap.set("n", "zR", function()
	vscode.call("editor.unfoldAll")
end)
