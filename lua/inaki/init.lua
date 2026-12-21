require("inaki.remap")
require("inaki.set")

local optional = require("inaki.optional")
if optional.require("packer") then
    require("inaki.packer")
else
    vim.notify("packer.nvim is not installed; see the README setup instructions.", vim.log.levels.WARN)
end
