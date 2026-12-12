-- Keep rust-analyzer's inactive-code diagnostics, but dim the code (keeping
-- syntax colors) instead of underlining it.
local function set_inactive_hl()
  vim.api.nvim_set_hl(0, "RustInactiveCode", { dim = true, default = true })
end
set_inactive_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_inactive_hl })

local inactive_namespaces = {}
local function inactive_namespace(namespace)
  inactive_namespaces[namespace] = inactive_namespaces[namespace]
    or vim.api.nvim_create_namespace("rust_inactive_code_" .. namespace)
  return inactive_namespaces[namespace]
end

local underline = vim.diagnostic.handlers.underline
vim.diagnostic.handlers.underline = {
  show = function(namespace, bufnr, diagnostics, opts)
    local ns = inactive_namespace(namespace)
    vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)
    local active = {}
    for _, diagnostic in ipairs(diagnostics) do
      if diagnostic.code == "inactive_code" or diagnostic.code == "inactive-code" then
        vim.api.nvim_buf_set_extmark(
          bufnr,
          ns,
          diagnostic.lnum,
          diagnostic.col,
          {
            end_row = diagnostic.end_lnum,
            end_col = diagnostic.end_col,
            hl_group = "RustInactiveCode",
            priority = 200,
            strict = false,
          }
        )
      else
        table.insert(active, diagnostic)
      end
    end
    underline.show(namespace, bufnr, active, opts)
  end,
  hide = function(namespace, bufnr)
    if vim.api.nvim_buf_is_valid(bufnr) then
      vim.api.nvim_buf_clear_namespace(
        bufnr,
        inactive_namespace(namespace),
        0,
        -1
      )
    end
    underline.hide(namespace, bufnr)
  end,
}

vim.g.rustaceanvim = {
  server = {
    -- Root detection is asynchronous: the current buffer may belong to another
    -- project by the time this runs. Resolve rustup from the LSP's project root.
    cmd = function()
      return function(dispatchers, config)
        local analyzer = vim.fs.joinpath(
          vim.fs.dirname(vim.fn.exepath("rustup")),
          "rust-analyzer"
        )
        return vim.lsp.rpc.start({ analyzer }, dispatchers, {
          cwd = config.root_dir,
          env = config.cmd_env,
          detached = config.detached,
        })
      end
    end,
    default_settings = {
      ["rust-analyzer"] = {
        cachePriming = {
          -- Skip startup cache priming; may make the first requests slower
          enable = false,
        },
        cargo = {
          features = {},
          buildScripts = {
            -- Keep build-script support for crates that require it
            enable = true,
          },
          -- Separate RA build artifacts from regular cargo builds
          targetDir = true,
        },
        check = {
          command = "clippy",
          extraArgs = { "--no-deps" },
        },
        checkOnSave = true,
        diagnostics = {
          enable = true,
        },
        procMacro = {
          enable = true,
        },
      },
    },
  },
}

return {
  "mrcjkb/rustaceanvim",
  version = "^6",
  lazy = false, -- The plugin lazy-loads itself.
}
