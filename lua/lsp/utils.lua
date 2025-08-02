local M = {}

function M.setup()
	vim.lsp.enable("eslint") -- enable eslint language server if installed
	vim.lsp.enable("biome")
	vim.lsp.enable("vtsls")
	vim.lsp.enable("luals")
	vim.lsp.enable("rust_analyzer")
	vim.lsp.enable("gopls")
	vim.lsp.enable("clangd")
end

return M
