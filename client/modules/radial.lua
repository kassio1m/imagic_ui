Radial = {}
Radial.__index = Radial
function Radial:new(core) return setmetatable({ core = core, registered = {} }, self) end
function Radial:register(data)
    assert(type(data) == 'table' and data.id, 'radial precisa de id')
    self.registered[data.id] = data
    local payload = { id = data.id, title = data.title, options = {} }
    for _, option in ipairs(data.options or {}) do
        payload.options[#payload.options + 1] = {
            title = option.title, description = option.description,
            icon = option.icon, disabled = option.disabled
        }
    end
    self.core:send('registerRadial', payload)
end
function Radial:show(id) self.core:send('showRadial', { id = id }) end
function Radial:hide() self.core:send('hideRadial', {}) end
