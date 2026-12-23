local MovePhase = {}
MovePhase.__index = MovePhase

local BoardData = require("src.game.board.boarddata")
local Dice = require("src.game.dice")

local rollForTesting = true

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
    self.passedMatchesResolved = false
    self.landingResolved = false
    self.phaseCompleted = false
    self.rollValue = nil
    self.startPosition = nil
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
    self.startPosition = currentClub.squarePosition
    currentClub.squarePosition = (currentClub.squarePosition - 1 + self.rollValue) % squareCount + 1
    self.hasMoved = true
    return currentClub.squarePosition
end

function MovePhase:resolvePassedMatches()
    local squareCount = #BoardData.squares
    for step = 1, self.rollValue - 1 do
        local position = (self.startPosition - 1 + step) % squareCount + 1
        local square = BoardData.squares[position]
        if square.type == "match" then
            self.gameManager:resolveMatch("league", square.matchId, "away")
        elseif square.type == "start" then -- eigentlich nicht sauber, da kein Match-Feld
            self.gameManager:resolveEvent(square.eventId)
        end
    end

    self.passedMatchesResolved = true
end

function MovePhase:resolveDrawnEventCard(card, club, eventOption, acceptOptional)
    if not card then
        error("Der gezogene Event-Kartenstapel ist leer.", 2)
    end

    local option
    if eventOption then
        option = card:getEventOption(eventOption)
    else
        option = card:getEventOption()
    end

    local resolution = option and option.resolution
    if eventOption and self:resolveBadEventResponse(club, eventOption) then
        self.gameManager.deckManager:returnCardToDeck(card.id)
        return
    end

    if resolution == "immediate" then
        if card.optional and not acceptOptional then
            self.gameManager.deckManager:returnCardToDeck(card.id)
            return
        end

        card:triggerEvent(self.gameManager, eventOption)
        self.gameManager.deckManager:returnCardToDeck(card.id)
        return
    end

    local isBadEventResponse = card.respondsToBadEvent ~= nil
    if resolution ~= "holdUntilTrigger" and not isBadEventResponse then
        error(
            "Unbekannte oder fehlende Auflösungsart für Event-Karte '" .. card.id .. "'.",
            2
        )
    end

    local maxResolutions = (option and option.maxResolutions) or card.maxResolutions
    if type(maxResolutions) ~= "number"
        or maxResolutions < 1
        or maxResolutions % 1 ~= 0 then
        error(
            "Trigger-Karte '" .. card.id .. "' benötigt ein positives ganzzahliges maxResolutions.",
            2
        )
    end

    local handCard = {
        cardId = card.id,
        remainingResolutions = maxResolutions
    }
    if eventOption then
        handCard.eventOption = eventOption
    end
    table.insert(club.cardHand, handCard)
end

function MovePhase:resolveBadEventResponse(club, eventOption)
    local remainingHand = {}
    local responseResolved = false

    for _, handCard in ipairs(club.cardHand) do
        local card = self.gameManager.deckManager.cardsById[handCard.cardId]
        if not responseResolved
            and card.respondsToBadEvent == eventOption then
            handCard.remainingResolutions = handCard.remainingResolutions - 1
            responseResolved = true

            if handCard.remainingResolutions > 0 then
                table.insert(remainingHand, handCard)
            else
                self.gameManager.deckManager:returnCardToDeck(card.id)
            end
        else
            table.insert(remainingHand, handCard)
        end
    end

    club.cardHand = remainingHand
    return responseResolved
end

function MovePhase:resolveLanding()
    local gameState = self.gameManager.state
    local currentClubIndex = gameState:getCurrentClub()
    local currentClub = gameState.clubs[currentClubIndex]
    if not currentClub then
        error("Es ist kein aktueller Club gesetzt.", 2)
    end

    local square = BoardData.squares[currentClub.squarePosition]
    local deckId
    local eventOption
    if square.type == "match" then
        self.gameManager:resolveMatch("league", square.matchId, "home")
    elseif square.type == "dfbcup" and currentClub.dfbCup then
        local card = self.gameManager.deckManager:drawCard("dfbCup")
        if not card then
            error("Der Kartenstapel 'dfbCup' ist leer.", 2)
        end

        local result = self.gameManager:resolveMatch("dfbCup", card.matchId)
        if not result.qualified then
            self.gameManager.deckManager:returnCardToDeck(card.id)
        end
    elseif square.type == "eurocup" and currentClub.euroCup then
        local card = self.gameManager.deckManager:drawCard("euroCup")
        if not card then
            error("Der Kartenstapel 'euroCup' ist leer.", 2)
        end

        local anotherClubHasMorePoints = false
        for clubIndex, club in ipairs(gameState.clubs) do
            if clubIndex ~= currentClubIndex and club.points > currentClub.points then
                anotherClubHasMorePoints = true
                break
            end
        end

        local matchId
        if anotherClubHasMorePoints then
            matchId = card.matchIdUefa
        else
            matchId = card.matchIdChampion
        end

        local result = self.gameManager:resolveMatch("euroCup", matchId)
        if not result.qualified then
            self.gameManager.deckManager:returnCardToDeck(card.id)
        end
    elseif square.type == "event" or square.type == "start" then
        self.gameManager:resolveEvent(square.eventId)
    elseif square.type == "blueball" then
        deckId = "goodEvent"
    elseif square.type == "yellowcard" then
        deckId = "badEvent"
        eventOption = "yellow"
    elseif square.type == "redcard" then
        deckId = "badEvent"
        eventOption = "red"
    end

    if deckId then
        local card = self.gameManager.deckManager:drawCard(deckId)
        self:resolveDrawnEventCard(card, currentClub, eventOption)
    end

    self.landingResolved = true
end

function MovePhase:update(dt)
    if rollForTesting and not self.hasRolled then
        self:roll()
        self:move()
    end

    if self.hasMoved and not self.landingResolved then
        if not self.passedMatchesResolved then
            self:resolvePassedMatches()
        end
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