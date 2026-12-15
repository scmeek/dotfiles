return {
  "snacks.nvim",
  opts = {
    terminal = {
      win = {
        position = "float",
        width = 0.95,
        height = 0.95,
        border = "rounded",
      },
    },
    picker = {
      -- fzf-lua owns vim.ui.select; snacks' picker only backs the explorer.
      ui_select = false,
      sources = {
        -- Alt+h toggles hidden files; Alt+i toggles ignored files.
        explorer = {
          hidden = true,
          ignored = false,
          layout = { layout = { position = "right", width = 50 } },
        },
      },
    },
    dashboard = {
      enabled = false,
      preset = {
        header = "Neovim",
      },
    },
  },
}
