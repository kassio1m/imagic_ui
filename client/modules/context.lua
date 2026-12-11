Context = {}
Context.__index = Context
function Context:new(core) return setmetatable({ core = core, registered = {} }, self) end
function Context:register(data)
    assert(type(data) == 'table' and data.id, 'context precisa de id')
    self.registered[data.id] = data
    local payload = { id = data.id, title = data.title, options = {} }
    for _, option in ipairs(data.options or {}) do
        payload.options[#payload.options + 1] = {
            title = option.title, description = option.description,
            icon = option.icon, disabled = option.disabled
        }
    end
    self.core:send('registerContext', payload)
end
function Context:show(id)
    if not self.registered[id] then return false end
    self.core:send('showContext', { id = id })
    return true
end
function Context:hide() self.core:send('hideContext', {}) end
