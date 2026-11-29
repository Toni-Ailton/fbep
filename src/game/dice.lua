local Dice = {}
Dice.__index = Dice

function Dice.new()
    local self = setmetatable({}, Dice)
    self.value = 1
    return self
end

function Dice:roll()
    self.value = math.random(6)
    return self.value
end

return Dice
