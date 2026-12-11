local spec = require("config.conform-development")
local profile_opts = spec.opts

-- Format Python with black; ruff still lints and sorts imports.
spec.opts = function(plugin, opts)
  profile_opts(plugin, opts)
  opts.formatters_by_ft.python =
    { "ruff_organize_imports", "black", lsp_format = "never" }
  opts.formatters.black = vim.tbl_deep_extend(
    "force",
    opts.formatters.black or {},
    { command = require("config.black") }
  )
end

return {
  spec,
  {
    "neovim/nvim-lspconfig",
    optional = true,
    opts = function(_, opts)
      opts.setup = opts.setup or {}
      local ruff_setup = opts.setup.ruff
      opts.setup.ruff = function(...)
        Snacks.util.lsp.on({ name = "ruff" }, function(_, client)
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end)
        if ruff_setup then
          return ruff_setup(...)
        end
      end
    end,
  },
}
