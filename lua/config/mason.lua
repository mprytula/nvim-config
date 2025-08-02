require("mason").setup()

require("mason-lspconfig").setup({
	ensure_installed = {
		"lua_ls",
		"vtsls",
		"pyright",
	},
	automatic_installation = true,
	automatic_enable = false,
})

require("mason-nvim-dap").setup({
	ensure_installed = { "codelldb" },
})
