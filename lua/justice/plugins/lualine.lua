return {
	"nvim-lualine/lualine.nvim",
	event = "VeryLazy",
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status") -- to configure lazy pending updates count

		local function flutter_tools_available()
			return require("flutter-tools.commands").is_running()
		end

		local colors = {
			blue = "#00AFFF",
			green = "#3EFFDC",
			violet = "#FF61EF",
			yellow = "#FFDA7B",
			red = "#FF4A4A",
			fg = "#c3ccdc",
			bg = "#112638",
			inactive_bg = "#2c3043",
			faded_fg = "#9aa5ce",
			semilightgray = "#6c7086",
		}
		local my_lualine_theme = {
			normal = {
				a = { bg = colors.blue, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg, fg = colors.fg },
				c = { bg = colors.bg, fg = colors.fg },
			},
			insert = {
				a = { bg = colors.green, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg, fg = colors.fg },
				c = { bg = colors.bg, fg = colors.fg },
			},
			visual = {
				a = { bg = colors.violet, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg, fg = colors.fg },
				c = { bg = colors.bg, fg = colors.fg },
			},
			command = {
				a = { bg = colors.yellow, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg, fg = colors.fg },
				c = { bg = colors.bg, fg = colors.fg },
			},
			replace = {
				a = { bg = colors.red, fg = colors.bg, gui = "bold" },
				b = { bg = colors.bg, fg = colors.fg },
				c = { bg = colors.bg, fg = colors.fg },
			},
			inactive = {
				a = { bg = colors.inactive_bg, fg = colors.semilightgray, gui = "bold" },
				b = { bg = colors.inactive_bg, fg = colors.semilightgray },
				c = { bg = colors.inactive_bg, fg = colors.semilightgray },
			},
		}

		lualine.setup({
			options = {
				theme = my_lualine_theme,
				disabled_filetypes = {
					statusline = {
						"snacks_picker_input",
						"snacks_picker_list",
						"snacks_picker_preview",
					},
					winbar = {
						"snacks_picker_input",
						"snacks_picker_list",
						"snacks_picker_preview",
					},
				},
			},
			sections = {
				lualine_c = {
					{ "filename", color = { fg = colors.faded_fg } },
				},
				lualine_x = {
					{
						function()
							if flutter_tools_available() then
								local device = vim.g.flutter_tools_decorations.device
								local device_name = device and (device.name or device.id) or ""
								if device_name ~= "" then
									return " " .. device_name
								end
							end
							return ""
						end,
						color = { fg = "#12b9fd" },
						cond = flutter_tools_available,
					},
					{ "kulala" },
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = "#ff9e64" },
					},
				},
			},
			tabline = {
				lualine_b = {
					{ "tabs", mode = 2, max_length = vim.o.columns },
					{
						function()
							vim.o.showtabline = 1
							return ""
							--HACK: lualine will set &showtabline to 2 if you have configured
							--lualine for displaying tabline. We want to restore the default
							--behavior here.
						end,
					},
				},
			},
			inactive_sections = {
				lualine_c = {
					"filename",
				},
			},
		})
	end,
}
