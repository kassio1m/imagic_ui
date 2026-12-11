SkillCheck = {}
SkillCheck.__index = SkillCheck
function SkillCheck:new(core) return setmetatable({ core = core }, self) end
function SkillCheck:run(difficulty, keys)
    local result = self.core:request('skillcheck', {
        difficulty = difficulty or { 'easy' },
        keys = keys or { 'w', 'a', 's', 'd' }
    }, 60000)
    return result == true
end
