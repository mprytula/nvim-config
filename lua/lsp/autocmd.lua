vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf
		local opts = { noremap = true, silent = true, buffer = bufnr }

		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- rename symbol
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts) -- code action
		vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, opts) -- references
		vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, opts) -- implementation
		vim.keymap.set("n", "<leader>gs", vim.lsp.buf.document_symbol, opts) -- document symbols
		vim.keymap.set("i", "<C-s>", vim.lsp.buf.signature_help, opts) -- signature help
	end,
})
