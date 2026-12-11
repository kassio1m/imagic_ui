ImagicNUI = {}
ImagicNUI.__index = ImagicNUI

function ImagicNUI:new(core)
    return setmetatable({ core = core }, self)
end

function ImagicNUI:register()
    RegisterNUICallback('resolve', function(data, cb)
        self.core:resolve(data.id, data.result)
        cb({ ok = true })
    end)

    RegisterNUICallback('close', function(data, cb)
        SetNuiFocus(false, false)
        self.core:resolve(data.id, data.result or false)
        cb({ ok = true })
    end)

    RegisterNUICallback('focus', function(data, cb)
        SetNuiFocus(data.enabled == true, data.enabled == true)
        cb({ ok = true })
    end)
end
