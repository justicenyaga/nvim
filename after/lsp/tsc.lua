return {
	settings = {
		["js/ts"] = {
			referencesCodeLens = { enabled = false },
			implementationsCodeLens = { enabled = false },
		},
	},
	on_attach = function(client, bufnr)
		-- Only ask tsc, so another attached server can't turn the action into a picker.
		local function source_action(kind)
			return function()
				vim.lsp.buf.code_action({
					context = { only = { kind }, diagnostics = {} },
					filter = function(_, client_id)
						return client_id == client.id
					end,
					apply = true,
				})
			end
		end

		local function map(lhs, kind, desc)
			vim.keymap.set({ "n", "v" }, lhs, source_action(kind), { desc = desc, silent = true, buffer = bufnr })
		end

		map("<leader>io", "source.organizeImports.ts", "Organize Imports (Sort and Remove Unused Imports)")
		map("<leader>is", "source.sortImports.ts", "Imports Sort")
		map("<leader>ir", "source.removeUnusedImports.ts", "Remove Unused Imports")
		map("<leader>ia", "source.fixAll.ts", "Fix All (incl. Add Missing Imports)")
	end,
}
