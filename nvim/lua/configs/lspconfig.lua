require("nvchad.configs.lspconfig").defaults()

-- Go
vim.lsp.config("gopls", {
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
      },
      staticcheck = true,
      usePlaceholders = true,
      completeUnimported = true, -- auto-import
      gofumpt = true,
    },
  },
})

-- TypeScript / JavaScript / React
vim.lsp.config("ts_ls", {})

-- IaC / config languages used in the Because repos
vim.lsp.config("dockerls", {})
vim.lsp.config("helm_ls", {})
vim.lsp.config("terraformls", {})
vim.lsp.config("jsonls", {})
vim.lsp.config("yamlls", {})

local servers = {
  "html",
  "cssls",
  "gopls",
  "ts_ls",
  "dockerls",
  "helm_ls",
  "terraformls",
  "jsonls",
  "yamlls",
}
vim.lsp.enable(servers)

-- Hover docs (VS Code-style popup with signature/params/docs) on K
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = args.buf, desc = "LSP Hover docs" })
  end,
})

-- read :h vim.lsp.config for changing options of lsp servers
