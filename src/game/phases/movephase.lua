local MovePhase = {}
MovePhase.__index = MovePhase

local BoardData = require("src.game.board.boarddata")
local Dice = require("src.game.dice")

local rollForTesting = true
local drawGoodEventForTesting = true

function MovePhase.new(gameManager)
    local self = setmetatable({}, MovePhase)
    self.gameManager = gameManager
    self.dice = Dice.new()
    return self
end

function MovePhase:enter()
    print("Entering Move Phase")
    self.hasRolled = false
    self.hasMoved = false
    self.landingResolved = false
    self.phaseCompleted = false
    self.rollValue = nil
end

function MovePhase:roll()
    if self.hasRolled then
        error("Der Würfel wurde in dieser Move-Phase bereits geworfen.", 2)
    end

    self.rollValue = self.dice:roll()
    self.hasRolled = true
    return self.rollValue
end

function MovePhase:move()
    if not self.hasRolled then
        error("Der Würfel muss vor der Bewegung geworfen werden.", 2)
    end
    if self.hasMoved then
        error("Die Spielfigur wurde in dieser Move-Phase bereits bewegt.", 2)
    end

    local gameState = self.gameManager.state
    local currentClubIndex = gameState:getCurrentClub()
    local currentClub = gameState.clubs[currentClubIndex]
    if not currentClub then
        error("Es ist kein aktueller Club gesetzt.", 2)
    end

    local squareCount = #BoardData.squares
    currentClub.squarePosition = (currentClub.squarePosition - 1 + self.rollValue) % squareCount + 1
    self.hasMoved = true
    return currentClub.squarePosition
end

function MovePhase:resolveLanding()
    local gameState = self.gameManager.state
    local currentClubIndex = gameState:getCurrentClub()
    local currentClub = gameState.clubs[currentClubIndex]
    if not currentClub then
        error("Es ist kein aktueller Club gesetzt.", 2)
    end

    local square = BoardData.squares[currentClub.squarePosition]
    if drawGoodEventForTesting or square.type == "blueball" then
        local deckManager = self.gameManager.deckManager
        local card = deckManager:drawCard("goodEvent")

        if card.resolution == "immediate" then
            card:triggerEvent(self.gameManager)
            deckManager:returnCardToDeck(card.id)
        else
            if type(card.maxResolutions) ~= "number"
                or card.maxResolutions < 1
                or card.maxResolutions % 1 ~= 0 then
                error(
                    "Trigger-Karte '" .. card.id .. "' benötigt ein positives ganzzahliges maxResolutions.",
                    2
                )
            end

            table.insert(currentClub.cardHand, {
                cardId = card.id,
                remainingResolutions = card.maxResolutions
            })
        end
    end

    self.landingResolved = true
end

function MovePhase:update(dt)
    if rollForTesting and not self.hasRolled then
        self:roll()
        self:move()
    end

    if self.hasMoved and not self.landingResolved then
        self:resolveLanding()
    end

    if self.landingResolved and not self.phaseCompleted then
        self.phaseCompleted = true
        self.gameManager:completeCurrentPhase()
    end
end

function MovePhase:finish()
    print("Move Phase finished")
end

return MovePhase