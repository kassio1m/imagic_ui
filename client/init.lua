local core = ImagicUI:new()ImagicUIInstance = core
local nui = ImagicNUI:new(core)
nui:register()

local modules = {
    notify = Notify:new(core),
    progress = Progress:new(core),
    alert = Alert:new(core),
    input = Input:new(core),
    context = Context:new(core),
    menu = Menu:new(core),
    radial = Radial:new(core),
    textui = TextUI:new(core),
    skillcheck = SkillCheck:new(core),
    dialog = Dialog:new(core)
}
for name, instance in pairs(modules) do core:register(name, instance) end

RegisterNUICallback('select', function(data, cb)
    local module = data.module
    local id = data.id
    local index = tonumber(data.index)
    local registered = modules[module] and modules[module].registered
    local definition = registered and registered[id]
    local option = definition and definition.options and definition.options[index]
    if option and option.event then
        TriggerEvent(option.event, option.args or {})
    end
    if option and option.serverEvent then
        TriggerServerEvent(option.serverEvent, option.args or {})
    end
    if option and type(option.onSelect) == 'function' then
        option.onSelect()
    end
    cb({ ok = true })
end)

exports('notify', function(data) modules.notify:send(data) end)
exports('progressCircle', function(data) return modules.progress:circle(data) end)
exports('progressBar', function(data) return modules.progress:bar(data) end)
exports('cancelProgress', function() modules.progress:cancel() end)
exports('alertDialog', function(data) return modules.alert:dialog(data) end)
exports('inputDialog', function(title, fields) return modules.input:show(title, fields) end)
exports('registerContext', function(data) modules.context:register(data) end)
exports('showContext', function(id) modules.context:show(id) end)
exports('hideContext', function() modules.context:hide() end)
exports('registerMenu', function(data) modules.menu:register(data) end)
exports('showMenu', function(id) modules.menu:show(id) end)
exports('registerRadial', function(data) modules.radial:register(data) end)
exports('showRadial', function(id) modules.radial:show(id) end)
exports('hideRadial', function() modules.radial:hide() end)
exports('showTextUI', function(text, options) modules.textui:show(text, options) end)
exports('hideTextUI', function() modules.textui:hide() end)
exports('skillCheck', function(difficulty, keys) return modules.skillcheck:run(difficulty, keys) end)
exports('openDialog', function(data) return modules.dialog:open(data) end)

RegisterCommand('imagicuitest', function()
    modules.notify:success('Biblioteca imagic_ui carregada!')
end, false)

core:debug('biblioteca inicializada')
exports('serverCallback', function(name, ...) return core:serverCallback(name, ...) end)