Input = {}
Input.__index = Input
function Input:new(core) return setmetatable({ core = core }, self) end
function Input:show(title, fields)
    return self.core:request('input', {
        title = title or 'Formulário',
        fields = fields or {},
        maxLength = ImagicConfig.maxInputLength
    }, 120000)
end
