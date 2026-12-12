return {
  "neovim/nvim-lspconfig",
  optional = true,
  opts = {
    diagnostics = {
      virtual_text = false,
      virtual_lines = {
        current_line = true,
        -- Virtual lines never wrap, so split the message to fit the window.
        format = function(d)
          local width = vim.api.nvim_win_get_width(0)
            - vim.fn.getwininfo(vim.api.nvim_get_current_win())[1].textoff
            - d.col
            - 7
          local col = 0
          return (
            d.message:gsub("(%s*)(%S+)", function(space, word)
              col = space:find("\n") and #word or col + #space + #word
              if col > width then
                col = #word
                return "\n" .. word
              end
            end)
          )
        end,
      },
    },
    servers = { lua_ls = { mason = false }, bashls = { mason = false } },
  },
}
