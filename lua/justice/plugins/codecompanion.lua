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
				gemini = function()
					return require("codecompanion.adapters").extend("gemini", {
						env = { api_key = "GEMINI_API_KEY" },
					})
				end,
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
			opts = { log_level = "DEBUG" },
			extensions = {
				history = {
					enabled = true,
					opts = {
						auto_save = true,
						expiration_days = 180,
						picker_keymaps = {
							rename = { n = "r", i = "<M-r>" },
							delete = { n = "d", i = "<M-d>" },
							duplicate = { n = "<M-y>", i = "<M-y>" },
							toggle_scope = { n = "p", i = "<M-p>" },
						},
						title_generation_opts = {
							adapter = "gemini",
							model = "gemini-3.5-flash-lite",
							refresh_every_n_prompts = 3,
							max_refreshes = 3,
						},
					},
				},
			},
		})

		vim.keymap.set("n", "<leader>ai", "<cmd>CodeCompanionChat Toggle<cr>", { desc = "Open CodeCompanion Chat" })
		vim.keymap.set("n", "<leader>aI", "<cmd>CodeCompanionChat<cr>", { desc = "New CodeCompanion Chat" })
		vim.keymap.set("n", "<leader>ah", "<cmd>CodeCompanionHistory<cr>", { desc = "Browse CodeCompanion History" })
	end,
}
