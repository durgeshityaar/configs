require "nvchad.options"

-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!

-- Give all floating windows (hover, diagnostics, signature help, completion docs)
-- a visible border so they're distinguishable from the code behind them.
vim.o.winborder = "rounded"

-- base46 themes don't reliably set NormalFloat/FloatBorder with an opaque
-- background, so floating windows can render see-through and blend into the
-- code behind them. Link to Pmenu instead, which every theme does set with
-- a solid bg (needed for the completion menu) -- re-applied on every theme
-- switch via NvThemeReload since base46 wipes custom highlights on reload.
local function fix_float_highlights()
  vim.api.nvim_set_hl(0, "NormalFloat", { link = "Pmenu" })
  vim.api.nvim_set_hl(0, "FloatBorder", { link = "Pmenu" })
end

fix_float_highlights()
vim.api.nvim_create_autocmd("User", {
  pattern = "NvThemeReload",
  callback = fix_float_highlights,
})
