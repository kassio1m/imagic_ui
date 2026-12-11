TextUI = {}
TextUI.__index = TextUI
function TextUI:new(core) return setmetatable({ core = core, visible = false }, self) end
function TextUI:show(text, options)
    self.visible = true
    self.core:send('textui', { visible = true, text = text, options = options or {} })
end
function TextUI:hide()
    self.visible = false
    self.core:send('textui', { visible = false })
end
