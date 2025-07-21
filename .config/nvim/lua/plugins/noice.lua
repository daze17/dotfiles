-- lazy.nvim
return {
	"folke/noice.nvim",
	event = "VeryLazy",
	-- TODO: not working it seems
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
		-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
		"MunifTanjim/nui.nvim",
		-- OPTIONAL:
		--   `nvim-notify` is only needed, if you want to use the notification view.
		--   If not available, we use `mini` as the fallback
		-- {
		-- 	"rcarriga/nvim-notify",
		-- 	version = "v3.12.1", -- replace with a valid tag from the repo
		-- },
	},
}
