local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    javascript = { "prettierd", "prettier", stop_after_first = true },
    typescript = { "prettierd" },
    typescriptreact = { "prettierd" },
    javascriptreact = { "prettierd" },
    go = { "gofmt", "goimports" },
    rust = { "rustfmt", lsp_format = "fallback" },
    c = { "clang_format" },
    markdown = { "prettierd" },
    lua = { "stylua" },
    python = { "isort", "black" },
  },
  format_on_save = {
    enabled = true,
  },
})

vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

