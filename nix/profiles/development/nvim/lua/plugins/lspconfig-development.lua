return {
  "neovim/nvim-lspconfig",
  optional = true,
  opts = {
    servers = {
      clangd = { mason = false },
      pyright = { mason = false },
      ruff = { mason = false },
      taplo = { mason = false },
      wgsl_analyzer = {},
      yamlls = { mason = false },
    },
  },
}
