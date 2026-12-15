local data_dir = vim.fn.stdpath("data")

-- Remove the suppression `I` flag so that the neovim welcome screen is shown
vim.opt.shortmess:remove("I")

if vim.fn.has("wsl") == 1 then
  vim.g.clipboard = "xclip"
end

vim.g.root_spec = { "cwd" }
vim.g.lazyvim_picker = "fzf"
-- Directories open in the snacks explorer, not Neovim's builtin dir.lua.
vim.g.loaded_nvim_dir_plugin = 1

local options = {
  backup = true,
  backupdir = data_dir .. "/backup",
  breakindent = true,
  clipboard = "unnamedplus",
  colorcolumn = "80",
  completeopt = { "menuone", "noinsert", "noselect" },
  conceallevel = 1,
  confirm = true,
  copyindent = true,
  exrc = true,
  foldlevelstart = 99, -- Start unfolded
  grepprg = "rg --vimgrep --no-heading --smart-case --hidden",
  grepformat = "%f:%l:%c:%m",
  guicursor = "n-v-c-sm:block-blinkwait500-blinkon500-blinkoff500,i-ci-ve:ver25,r-cr-o:hor20",
  hlsearch = false,
  inccommand = "split", -- Live substitution
  laststatus = 3,
  linebreak = true,
  list = true,
  listchars = { tab = "┊ ", trail = "·", extends = ">" },
  preserveindent = true,
  pumheight = 15, -- Completion
  relativenumber = false,
  scrolloff = 25,
  scrolloffpad = 1, -- Keep the cursor centered at the end of the file
  sidescrolloff = 8,
  showbreak = "↪",
  showmatch = true,
  spell = true,
  splitkeep = "screen",
  swapfile = false,
  undodir = data_dir .. "/undo-history",
  wildmode = { "longest", "list", "full" },
  wildoptions = "pum",
  wrap = true,
}

-- Ensure the backup and undo directories exist.
vim.fs.mkdir(options.backupdir, { parents = true })
vim.fs.mkdir(options.undodir, { parents = true })

for name, value in pairs(options) do
  vim.o[name] = value
end

-- Native message/cmdline UI (replaces noice.nvim). Experimental, so don't let
-- a future rename of the private module break startup.
pcall(function()
  require("vim._core.ui2").enable({})
end)
