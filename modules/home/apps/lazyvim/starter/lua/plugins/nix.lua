-- Nix LSP comes from the system package `nil` (modules/system/packages/dev.nix),
-- so Mason must not try to install its own copy of nil_ls.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nil_ls = {
          mason = false,
          cmd = { "nil" },
          settings = {
            -- Avoid the "Some flake inputs are not available" prompt.
            ["nil"] = {
              nix = {
                flake = {
                  autoArchive = true,
                },
              },
            },
          },
        },
      },
    },
  },
}
