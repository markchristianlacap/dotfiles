require("vim._core.ui2").enable({})
require("core.options")
require("core.keymaps")
require("core.commands")
require("core.autocmds")
require("plugins")

require("kanagawa").setup({
  theme = "dragon",
  background = { dark = "dragon", light = "lotus" },
})
vim.cmd.colorscheme("kanagawa")
