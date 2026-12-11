Progress = {}
Progress.__index = Progress
function Progress:new(core) return setmetatable({ core = core, active = false }, self) end

function Progress:run(data)
    if self.active then return false end
    data = data or {}
    self.active = true
    local duration = math.max(1, tonumber(data.duration) or 1000)
    local result = self.core:request('progress', {
        duration = duration, label = data.label or 'Aguarde...',
        position = data.position or ImagicConfig.progressPosition,
        style = data.style or 'circle', canCancel = data.canCancel ~= false
    }, duration + 30000)
    self.active = false
    return result == true
end

function Progress:circle(data)
    data = data or {}; data.style = 'circle'
    return self:run(data)
end
function Progress:bar(data)
    data = data or {}; data.style = 'bar'
    return self:run(data)
end
function Progress:cancel()
    self.core:send('progressCancel', {})
end
