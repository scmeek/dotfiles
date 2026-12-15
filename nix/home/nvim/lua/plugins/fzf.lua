-- LazyVim's fzf extra is selected via vim.g.lazyvim_picker in config/options.lua.
-- Results are discovered in path order and ties keep that order (no frecency).
local rg_exclude = [[-g "!.git" -g "!.jj"]]

return {
  "ibhagwan/fzf-lua",
  keys = {
    {
      "<leader><space>",
      LazyVim.pick("files", { root = false }),
      desc = "Find Files (cwd)",
    },
    {
      "<leader>ff",
      LazyVim.pick("files", { root = false }),
      desc = "Find Files (cwd)",
    },
    {
      "<leader>/",
      LazyVim.pick("live_grep", { root = false }),
      desc = "Grep (cwd)",
    },
    {
      "<leader>//",
      LazyVim.pick("live_grep", { root = false }),
      desc = "Grep (cwd)",
    },
    {
      "<leader>sg",
      LazyVim.pick("live_grep", { root = false }),
      desc = "Grep (cwd)",
    },
    {
      "<leader>sw",
      LazyVim.pick("grep_cword", { root = false }),
      desc = "Word (cwd)",
    },
    {
      "<leader>sw",
      LazyVim.pick("grep_visual", { root = false }),
      mode = "x",
      desc = "Selection (cwd)",
    },
  },
  opts = {
    -- Alt+h toggles hidden files; Alt+i toggles ignored files.
    -- Key hints go in a short footer instead of the default header; the
    -- title flags (" h ", " i ") show the current toggle state.
    files = {
      cmd = "rg --files --hidden --sort=path --color=never " .. rg_exclude,
      headers = false,
      fzf_opts = {
        ["--tiebreak"] = "index",
        ["--footer"] = "alt-h hidden · alt-i ignored",
      },
    },
    grep = {
      rg_opts = "--column --line-number --no-heading --color=always --smart-case "
        .. "--max-columns=4096 --hidden --sort=path "
        .. rg_exclude
        .. " -e",
      headers = false,
      fzf_opts = {
        ["--tiebreak"] = "index",
        ["--footer"] = "alt-h hidden · alt-i ignored · ctrl-g fuzzy/regex",
      },
    },
  },
}
