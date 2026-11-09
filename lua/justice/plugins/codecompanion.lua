return {
	"olimorris/codecompanion.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"ravitemer/codecompanion-history.nvim",
		{
			"MeanderingProgrammer/render-markdown.nvim",
			ft = { "codecompanion", "markdown" },
		},
	},
	config = function()
		require("codecompanion").setup({
			display = {
				diff = { provider = "mini_diff" },
			},
			interactions = {
				chat = { adapter = "claude_code" },
			},
			adapters = {
				http = {
					opts = { show_defaults = false },
				},
				acp = {
					claude_code = function()
						return require("codecompanion.adapters").extend("claude_code", {
							env = {
								CLAUDE_CODE_OAUTH_TOKEN = "CLAUDE_CODE_OAUTH_TOKEN",
							},
							defaults = {
								session_config_options = {
									-- model = "sonnet",
								},
							},
						})
					end,
				},
			},
			opts = { log_level = "DEBUG" },
			extensions = {
				history = {
					enabled = true,
					opts = {
						auto_save = true,
						expiration_days = 180,
						auto_generate_title = false,
					},
				},
			},
		})

		vim.keymap.set("n", "<leader>ai", "<cmd>CodeCompanionChat Toggle<cr>", { desc = "Open CodeCompanion Chat" })
		vim.keymap.set("n", "<leader>aI", "<cmd>CodeCompanionChat<cr>", { desc = "New CodeCompanion Chat" })
		vim.keymap.set("n", "<leader>ah", "<cmd>CodeCompanionHistory<cr>", { desc = "Browse CodeCompanion History" })
	end,
}
