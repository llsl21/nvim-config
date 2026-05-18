require("nvchad.configs.lspconfig").defaults()

vim.lsp.config("cssls", {
  settings = {
    css = {
      lint = {
        unknownAtRules = "ignore",
      },
    },
  },
})

local servers = { "html", "cssls", "emmet_language_server", "eslint", "vtsls", "tailwindcss", "glslls" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
