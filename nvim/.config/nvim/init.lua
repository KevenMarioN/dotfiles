if vim.loader then
	vim.loader.enable()
end

-- _G.dd = function(...)
--     require("util.debug").dump(...)
-- end
-- vim.print = _G.dd

_G.Kevenmario = require("kevenmario.utils")
require("kevenmario.config.options")
require("kevenmario.config.keymaps")
require("kevenmario.config.autocmds")
require("kevenmario.config.commands")
require("kevenmario.config.workarounds")
require("kevenmario.plugins")
