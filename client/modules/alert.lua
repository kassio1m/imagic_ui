Alert = {}
Alert.__index = Alert
function Alert:new(core) return setmetatable({ core = core }, self) end
function Alert:dialog(data)
    data = data or {}
    return self.core:request('alert', {
        title = data.title or 'Confirmação',
        description = data.description or '',
        cancel = data.cancel ~= false,
        labels = data.labels or {}
    }, data.timeout or 120000)
end
