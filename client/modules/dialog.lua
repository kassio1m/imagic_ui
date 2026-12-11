Dialog = {}
Dialog.__index = Dialog
function Dialog:new(core) return setmetatable({ core = core }, self) end
function Dialog:open(data)
    return self.core:request('dialog', data or {}, 120000)
end
