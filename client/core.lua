ImagicUI = {}
ImagicUI.__index = ImagicUI

function ImagicUI:new()
    local self = setmetatable({}, ImagicUI)
    self.modules = {}
    self.ready = false
    self.sequence = 0
    self.pending = {}
    return self
end

function ImagicUI:register(name, instance)
    self.modules[name] = instance
    if ImagicConfig.debug then
        print(('[imagic_ui] módulo registrado: %s'):format(name))
    end
end

function ImagicUI:get(name)
    return self.modules[name]
end

function ImagicUI:send(action, data)
    SendNUIMessage({ resource = 'imagic_ui', action = action, data = data or {} })
end

function ImagicUI:request(action, data, timeout)
    self.sequence = self.sequence + 1
    local id = ('imagic_%s'):format(self.sequence)
    local p = promise.new()
    self.pending[id] = p
    self:send(action, { id = id, payload = data or {} })
    SetTimeout(timeout or 60000, function()
        if self.pending[id] then
            self.pending[id] = nil
            p:resolve(nil)
        end
    end)
    return Citizen.Await(p)
end

function ImagicUI:resolve(id, result)
    local p = self.pending[id]
    if not p then return end
    self.pending[id] = nil
    p:resolve(result)
end

function ImagicUI:debug(message)
    if ImagicConfig.debug then
        print(('[imagic_ui] %s'):format(message))
    end
end

-- Cliente -> servidor: callback nomeado, sem expor funções Lua à NUI.
RegisterNetEvent('imagic_ui:serverCallbackResult', function(requestId, result)
    if ImagicUIInstance then ImagicUIInstance:resolve(requestId, result) end
end)

function ImagicUI:serverCallback(name, ...)
    self.sequence = self.sequence + 1
    local id = ('imagic_server_%s'):format(self.sequence)
    local p = promise.new()
    self.pending[id] = p
    TriggerServerEvent('imagic_ui:serverCallback', id, name, ...)
    SetTimeout(15000, function()
        if self.pending[id] then
            self.pending[id] = nil
            p:resolve(nil)
        end
    end)
    return Citizen.Await(p)
end
