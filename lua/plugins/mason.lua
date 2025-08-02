return {
	{
		"mason-org/mason.nvim",
		opts = {},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {},
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"neovim/nvim-lspconfig",
		},
	},
	{
		"williamboman/mason-nvim-dap.nvim",
		opts = {},
		dependencies = {
			"mason-org/mason.nvim",
			"mfussenegger/nvim-dap",
		},
	},
}
