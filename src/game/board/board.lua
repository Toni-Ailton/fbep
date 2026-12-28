local Colors = require("src.config.colors")
local Layout = require("src.config.layout")
local Viewport = require("src.engine.viewport")
local Assets = require("src.engine.assets")
local Coroutines = require("src.engine.coroutines")
local BoardData = require("src.game.board.boarddata")

local Board = {
    squares = BoardData.squares
}

function Board:load()
    -- re-Initialisierung, anderernfalls würden bei Neustart weitere Elemente per insert an die Tabellen angehängt werden!
end

--=====================
-- Load-Funktionen
--=====================


--=====================
-- Update / Draw
--=====================

function Board:update(dt)

end

function Board:draw()
    love.graphics.push("all")
        love.graphics.setColor(1, 1, 1, 1)

        local board_y = (Layout.base_height - Assets.boardImage:getHeight()) / 2
        love.graphics.draw(Assets.boardImage, 0, board_y)
    love.graphics.pop()
end


--=====================
-- Update-Funktionen
--=====================


--=====================
-- Draw-Funktionen
--=====================


--=====================
-- Button-Funktionen
--=====================


return Board