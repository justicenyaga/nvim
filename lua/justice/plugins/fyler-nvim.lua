return {
	"FylerOrg/fyler.nvim",
	dependencies = { "echasnovski/mini.icons", "folke/snacks.nvim" },
	lazy = false,
	opts = {
		hooks = {
			on_rename = function(src_path, dest_path)
				Snacks.rename.on_rename_file(src_path, dest_path)
			end,
		},
		win_opts = {
			foldenable = false,
		},
		kind = "split_left_most",
		kind_presets = {
			split_left_most = {
				width = "25%",
				win_opts = {
					winfixwidth = true,
				},
				mappings = {
					n = {
						["<CR>"] = {
							action = "select",
							args = { close = true, pick = false },
							desc = "Open and close explorer",
						},
						["<2-LeftMouse>"] = {
							action = "select",
							args = { close = true, pick = false },
							desc = "Open and close explorer",
						},
					},
				},
			},
		},
		ui = {
			indent_guides = true,
		},
	},
	keys = {
		{
			"<leader>ee",
			"<cmd>Fyler toggle<cr>",
			desc = "Toggle file explorer",
		},
	},
}
