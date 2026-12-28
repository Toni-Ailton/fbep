local GameManager = require("src.game.gamemanager")
local Board = require("src.game.board.board")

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
    Board:draw()
end

return GameScene
