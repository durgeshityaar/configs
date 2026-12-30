local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    go = { "gofumpt", "goimports" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    json = { "prettier" },
    yaml = { "yamlfmt" }, -- K8s-friendly formatter (matches because-iac Helm values)
  },

  formatters = {
    yamlfmt = {
      command = "yamlfmt",
      args = { "-formatter", "basic", "-indentless_arrays=true" },
    },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options
