Notify = {}
Notify.__index = Notify
function Notify:new(core) return setmetatable({ core = core }, self) end
function Notify:send(data)
    data = data or {}
    data.type = data.type or 'inform'
    data.title = data.title or ''
    data.description = data.description or ''
    data.duration = tonumber(data.duration) or ImagicConfig.notifyDuration
    data.position = data.position or ImagicConfig.defaultPosition
    self.core:send('notify', data)
end
function Notify:success(description, duration, title)
    self:send({ type='success', title=title or 'Sucesso', description=description, duration=duration })
end
function Notify:error(description, duration, title)
    self:send({ type='error', title=title or 'Erro', description=description, duration=duration })
end
function Notify:inform(description, duration, title)
    self:send({ type='inform', title=title or 'Informação', description=description, duration=duration })
end
function Notify:warning(description, duration, title)
    self:send({ type='warning', title=title or 'Atenção', description=description, duration=duration })
end
