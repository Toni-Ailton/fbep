local ActionPhase = {}
ActionPhase.__index = ActionPhase

local continueForTesting = true

function ActionPhase.new(gameManager)
    local self = setmetatable({}, ActionPhase)
    self.gameManager = gameManager
    return self
end

function ActionPhase:enter()
    print("Entering Action Phase")
    self.hasContinued = false
end

function ActionPhase:buyPlayer(strength, priceMultiplier)
    return self.gameManager:buyPlayer(strength, priceMultiplier)
end

function ActionPhase:sellPlayer(strength)
    return self.gameManager:sellPlayer(strength)
end

function ActionPhase:continueTurn()
    if self.hasContinued then
        error("Der Zug wurde in dieser Action-Phase bereits beendet.", 2)
    end

    self.hasContinued = true
    self.gameManager:completeCurrentPhase()
end

function ActionPhase:update(dt)
    if continueForTesting and not self.hasContinued then
        self:continueTurn()
    end
end

function ActionPhase:finish()
    print("Action Phase finished")
end


return ActionPhase