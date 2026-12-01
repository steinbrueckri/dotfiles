--   ██╗███╗   ██╗██╗████████╗██╗     ██╗   ██╗ █████╗
--   ██║████╗  ██║██║╚══██╔══╝██║     ██║   ██║██╔══██╗
--   ██║██╔██╗ ██║██║   ██║   ██║     ██║   ██║███████║
--   ██║██║╚██╗██║██║   ██║   ██║     ██║   ██║██╔══██║
--   ██║██║ ╚████║██║   ██║██╗███████╗╚██████╔╝██║  ██║
--   ╚═╝╚═╝  ╚═══╝╚═╝   ╚═╝╚═╝╚══════╝ ╚═════╝ ╚═╝  ╚═╝
-- Neovim init file

require("settings")
require("filetypes")
require("keymap")
require("packagemanager")
require("autocmd")

-- Theme flavor: themr rewrites this line, keep its format (see ~/.config/themr/configs.yaml)
local flavor = "dawn"
vim.cmd("colorscheme rose-pine-" .. flavor)
