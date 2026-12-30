-- Silence LSP progress notifications ("✓ pyright", etc.) that noice.nvim
-- shows in the corner on every edit.
return {
  {
    "folke/noice.nvim",
    opts = {
      lsp = {
        progress = {
          enabled = false,
        },
      },
    },
  },
}
