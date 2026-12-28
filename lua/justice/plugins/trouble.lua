return {
	"folke/trouble.nvim",
	dependencies = { "folke/todo-comments.nvim" },
	event = "VeryLazy",
	cmd = "Trouble",
	opts = {
		auto_close = true,
	},
	keys = {
		{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Toggle trouble list" },
		{
			"<leader>xX",
			"<cmd>Trouble diagnostics filter.severity=vim.diagnostic.severity.ERROR<cr>",
			desc = "Toggle trouble list ()",
		},
		{
			"<leader>xb",
			"<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
			desc = "Toggle buffer trouble list",
		},
		{
			"]x",
			function()
				require("trouble").next({ skip_groups = true, jump = true, focus = false })
			end,
			desc = "Go to next item on trouble list",
		},
		{
			"[x",
			function()
				require("trouble").prev({ skip_groups = true, jump = true, focus = false })
			end,
			desc = "Go to prev item on trouble list",
		},
	},
}
