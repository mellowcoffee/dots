vim.loader.enable()

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
require("config.theme")

require("config.statusline").setup()
