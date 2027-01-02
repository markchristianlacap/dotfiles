require("core.options")
require("core.keymaps")
require("core.commands")
require("core.autocmds")
require("plugins")

require("kanagawa").setup({
  theme = "dragon",
  background = { dark = "dragon", light = "lotus" },
  transparent = true,
})
vim.cmd.colorscheme("kanagawa")
