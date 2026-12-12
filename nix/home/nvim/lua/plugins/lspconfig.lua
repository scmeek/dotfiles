return {
  "neovim/nvim-lspconfig",
  optional = true,
  opts = {
    diagnostics = {
      virtual_text = false,
      virtual_lines = { current_line = true },
    },
    servers = { lua_ls = { mason = false }, bashls = { mason = false } },
  },
}
