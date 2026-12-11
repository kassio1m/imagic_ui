ImagicServerCallbacks = {}
ImagicServerCallbacks.__index = ImagicServerCallbacks

function ImagicServerCallbacks:new()
    return setmetatable({ handlers = {} }, self)
end

function ImagicServerCallbacks:register(name, handler)
    assert(type(name) == 'string' and type(handler) == 'function', 'callback inválido')
    self.handlers[name] = handler
end

local callbacks = ImagicServerCallbacks:new()

RegisterNetEvent('imagic_ui:serverCallback', function(requestId, name, ...)
    local src = source
    local handler = callbacks.handlers[name]
    if not handler then
        TriggerClientEvent('imagic_ui:serverCallbackResult', src, requestId, nil)
        return
    end
    local ok, result = pcall(handler, src, ...)
    if not ok then
        print(('[imagic_ui] erro no callback %s: %s'):format(name, result))
        result = nil
    end
    TriggerClientEvent('imagic_ui:serverCallbackResult', src, requestId, result)
end)

exports('registerServerCallback', function(name, handler)
    callbacks:register(name, handler)
end)
