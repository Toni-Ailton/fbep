local GameManager = require("src.game.gamemanager")

local GameScene = {}

function GameScene:start(gameSetup)
    self.gameManager = GameManager.new(gameSetup)
end

function GameScene:update(dt)
    if self.gameManager then
        self.gameManager:update(dt)
    end
end

function GameScene:draw()
    love.graphics.print("Game Scene", 100, 100)
end

return GameScene
