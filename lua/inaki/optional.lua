local M = {}

function M.require(module)
    local path = module:gsub("%.", "/")
    local module_file = "lua/" .. path .. ".lua"
    local module_init = "lua/" .. path .. "/init.lua"

    if #vim.api.nvim_get_runtime_file(module_file, false) == 0
        and #vim.api.nvim_get_runtime_file(module_init, false) == 0 then
        return nil
    end

    return require(module)
end

return M
