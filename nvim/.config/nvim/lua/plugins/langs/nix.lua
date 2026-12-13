local flake = vim.fn.expand "~/.nix-flake/nixos"

return lang {
  servers = {
    nixd = {
      settings = {
        nixd = {
          nixpkgs = {
            expr = ('import (builtins.getFlake "%s").inputs.nixpkgs { }'):format(flake),
          },
          options = {
            nixos = {
              expr = ('(builtins.getFlake "%s").nixosConfigurations.desktop.options'):format(
                flake
              ),
            },
          },
          formatting = { command = { "nixfmt" } },
        },
      },
    },
  },

  formatters_by_ft = {
    nix = { "nixfmt" },
  },

  tools = { "nixfmt" },

  treesitter = { "nix" },
}
