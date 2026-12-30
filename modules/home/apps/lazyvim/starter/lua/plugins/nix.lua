-- Nix LSP comes from the system package `nixd` (modules/system/packages/dev.nix),
-- so Mason must not try to install its own copy.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- LazyVim's lang.nix extra enables nil_ls by default; disable it in
        -- favour of nixd.
        nil_ls = {
          enabled = false,
        },
        nixd = {
          mason = false,
          cmd = { "nixd" },
          settings = {
            nixd = {
              formatting = {
                command = { "nixfmt" },
              },
            },
          },
        },
      },
    },
  },
}
