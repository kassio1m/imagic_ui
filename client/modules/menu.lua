Menu = {}
Menu.__index = Menu
function Menu:new(core) return setmetatable({ core = core, registered = {} }, self) end
function Menu:register(data)
    assert(type(data) == 'table' and data.id, 'menu precisa de id')
    self.registered[data.id] = data
    local payload = { id = data.id, title = data.title, options = {} }
    for _, option in ipairs(data.options or {}) do
        payload.options[#payload.options + 1] = {
            title = option.title, description = option.description,
            icon = option.icon, disabled = option.disabled
        }
    end
    self.core:send('registerMenu', payload)
end
function Menu:show(id)
    if not self.registered[id] then return false end
    self.core:send('showMenu', { id = id })
    return true
end
function Menu:close() self.core:send('hideContext', {}) end
