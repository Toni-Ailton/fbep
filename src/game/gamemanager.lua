local GameManager = {}
GameManager.__index = GameManager

local GameState = require("src.game.gamestate")
local DeckManager = require("src.game.deckmanager")
local EventData = require("src.game.events.eventdata")
local MovePhase = require("src.game.phases.movephase")
local ActionPhase = require("src.game.phases.actionphase")

function GameManager.new(gameSetup)
    gameSetup = gameSetup or {}

    local self = setmetatable({}, GameManager)
    self.setup = gameSetup
    self.state = GameState.new(gameSetup.clubs)
    self.deckManager = DeckManager.new(self.state)
    self.deckManager:initialize()

    self.phases = {
        move = MovePhase.new(self),
        action = ActionPhase.new(self)
    }
   
    self.currentPhase = nil
    self.currentPhaseName = nil
    self:changePhase("move")

    return self
end


function GameManager:update(dt)
    if self.currentPhase then
        self.currentPhase:update(dt)
    end
end

function GameManager:resolveEvent(eventId)
    local event = EventData[eventId]
    if not event then
        error("Unbekannte Event-ID '" .. tostring(eventId) .. "'.", 2)
    end

    if event.type ~= "money" then
        error("Nicht unterstützter Eventtyp '" .. tostring(event.type) .. "'.", 2)
    end

    local currentClubIndex = self.state:getCurrentClub()
    local currentClub = self.state.clubs[currentClubIndex]
    if not currentClub then
        error("Es ist kein aktueller Club gesetzt.", 2)
    end
    if type(event.amount) ~= "number" then
        error("Geld-Event '" .. tostring(eventId) .. "' benötigt einen numerischen amount-Wert.", 2)
    end

    currentClub.money = currentClub.money + event.amount
end

function GameManager:completeCurrentPhase()
    local nextPhaseName
    local advanceClub = false

    if self.currentPhaseName == "move" then
        nextPhaseName = "action"
    elseif self.currentPhaseName == "action" then
        nextPhaseName = "move"
        advanceClub = true
    else
        error("Keine aktive Phase zum Abschließen.", 2)
    end

    self:changePhase(nextPhaseName, advanceClub)
end

function GameManager:changePhase(phaseName, advanceClub)
    local phase = self.phases[phaseName]
    if not phase then
        error("Unbekannte Phase '" .. tostring(phaseName) .. "'.", 2)
    end

    if self.currentPhase then
        self.currentPhase:finish()
    end
    if advanceClub then
        self.state:nextClub()
    end

    self.currentPhase = phase
    self.currentPhaseName = phaseName
    self.currentPhase:enter()
end

return GameManager