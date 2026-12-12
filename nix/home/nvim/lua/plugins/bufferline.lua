return {
  "akinsho/bufferline.nvim",
  opts = function(_, opts)
    opts.options.style_preset = require("bufferline").style_preset.no_italic
  end,
}
