local GameManager = {}
GameManager.__index = GameManager

local GameState = require("src.game.gamestate")
local DeckManager = require("src.game.deckmanager")
local EventData = require("src.game.events.eventdata")
local MatchData = require("src.game.matches.matchdata")
local PlayerData = require("src.game.playerdata")
local MovePhase = require("src.game.phases.movephase")
local ActionPhase = require("src.game.phases.actionphase")

local function getClubStrength(club)
    local strength = 0
    for playerStrength, count in pairs(club.playersByStrength) do
        if type(count) ~= "number" or count < 0 or count % 1 ~= 0 then
            error("Die Spieleranzahl für Stärke " .. playerStrength .. " muss eine nicht-negative Ganzzahl sein.", 3)
        end

        strength = strength + playerStrength * count
    end
    return strength
end

local function matchesTrigger(trigger, matchGroup, leagueVenue)
    if matchGroup == "league" then
        return trigger == "league_any" or trigger == "league_" .. leagueVenue
    end

    return trigger == matchGroup
end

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

function GameManager:buyPlayer(strength, priceMultiplier)
    local currentClubIndex = self.state:getCurrentClub()
    local currentClub = self.state.clubs[currentClubIndex]
    if not currentClub then
        error("Es ist kein aktueller Club gesetzt.", 2)
    end

    local playerData = PlayerData[strength]
    local price = playerData.buyValue * (priceMultiplier or 1)
    if currentClub.money < price then
        return false
    end

    currentClub.money = currentClub.money - price
    currentClub.playersByStrength[strength] =
        (currentClub.playersByStrength[strength] or 0) + 1
    return true
end

function GameManager:sellPlayer(strength)
    local currentClubIndex = self.state:getCurrentClub()
    local currentClub = self.state.clubs[currentClubIndex]
    if not currentClub then
        error("Es ist kein aktueller Club gesetzt.", 2)
    end

    local playerData = PlayerData[strength]
    local playerCount = currentClub.playersByStrength[strength]
    local totalPlayerCount = 0
    for _, count in pairs(currentClub.playersByStrength) do
        totalPlayerCount = totalPlayerCount + count
    end

    if not playerCount or playerCount < 1 or totalPlayerCount <= 11 then
        return false
    end

    currentClub.playersByStrength[strength] = playerCount - 1
    currentClub.money = currentClub.money + playerData.sellValue
    return true
end

function GameManager:resolveEvent(eventId, deferMatchEffect)
    local event = EventData[eventId]
    if not event then
        error("Unbekannte Event-ID '" .. tostring(eventId) .. "'.", 2)
    end

    local currentClubIndex = self.state:getCurrentClub()
    local currentClub = self.state.clubs[currentClubIndex]
    if not currentClub then
        error("Es ist kein aktueller Club gesetzt.", 2)
    end

    if event.type == "money" then
        if type(event.amount) ~= "number" then
            error("Geld-Event '" .. tostring(eventId) .. "' benötigt einen numerischen amount-Wert.", 2)
        end

        if deferMatchEffect then
            return {
                type = "money",
                amount = event.amount,
                applyWhen = event.applyWhen
            }
        end

        currentClub.money = currentClub.money + event.amount
        return
    elseif event.type == "playerWages" then
        local playerCount = 0
        for _, count in pairs(currentClub.playersByStrength) do
            playerCount = playerCount + count
        end

        currentClub.money = currentClub.money + event.amount * playerCount
        return
    elseif event.type == "removePlayer" then
        currentClub.playersByStrength[event.strength] =
            math.max(
                0,
                (currentClub.playersByStrength[event.strength] or 0) - 1
            )
        return
    elseif event.type == "temporaryRemovePlayer" then
        table.insert(currentClub.temporaryPlayerLosses, {
            strength = event.strength,
            remainingMatches = event.matches
        })
        return
    elseif event.type == "strength" then
        return event.strengthModifier
    elseif event.type == "buyPlayerOption" then
        return self:buyPlayer(event.strength, event.priceMultiplier)
    elseif event.type == "addFreePlayer" then
        currentClub.playersByStrength[event.strength] =
            (currentClub.playersByStrength[event.strength] or 0) + 1
        return
    elseif event.type == "addIncomeIfEuroCup" then
        if currentClub.euroCup then
            currentClub.money = currentClub.money + event.amount
        end
        return
    elseif event.type == "empty" then
        return
    end

    error("Nicht unterstützter Eventtyp '" .. tostring(event.type) .. "'.", 2)
end

function GameManager:resolveTriggeredHandCards(club, matchGroup, leagueVenue)
    local strengthModifier = 0
    local matchEffects = {}
    local remainingHand = {}

    for _, handCard in ipairs(club.cardHand) do
        local card = self.deckManager.cardsById[handCard.cardId]
        if card.respondsToBadEvent then
            table.insert(remainingHand, handCard)
        else
            local option = card:getEventOption(handCard.eventOption)
            local event = EventData[option.eventId]
            if option.resolution == "holdUntilTrigger"
                and matchesTrigger(option.trigger, matchGroup, leagueVenue)
                and (not event.matchType or matchesTrigger(event.matchType, matchGroup, leagueVenue)) then
                local appliedEffect = card:triggerEvent(self, handCard.eventOption, true)
                if type(appliedEffect) == "number" then
                    strengthModifier = strengthModifier + appliedEffect
                elseif type(appliedEffect) == "table" then
                    table.insert(matchEffects, appliedEffect)
                end

                handCard.remainingResolutions = handCard.remainingResolutions - 1
                if handCard.remainingResolutions == 0 then
                    self.deckManager:returnCardToDeck(card.id)
                else
                    table.insert(remainingHand, handCard)
                end
            else
                table.insert(remainingHand, handCard)
            end
        end
    end

    club.cardHand = remainingHand
    return strengthModifier, matchEffects
end

function GameManager:resolveTemporaryPlayerLosses(club, matchGroup)
    if matchGroup ~= "league" then
        return 0
    end

    local strengthLoss = 0
    local remainingLosses = {}
    for _, loss in ipairs(club.temporaryPlayerLosses) do
        strengthLoss = strengthLoss + loss.strength
        loss.remainingMatches = loss.remainingMatches - 1
        if loss.remainingMatches > 0 then
            table.insert(remainingLosses, loss)
        end
    end

    club.temporaryPlayerLosses = remainingLosses
    return strengthLoss
end

function GameManager:resolveMatch(matchGroup, matchId, leagueVenue)
    local matches = MatchData[matchGroup]
    if not matches then
        error("Unbekannte Match-Gruppe '" .. tostring(matchGroup) .. "'.", 2)
    end

    if matchGroup == "league" then
        if leagueVenue == nil then
            leagueVenue = "home"
        end
        if leagueVenue ~= "home" and leagueVenue ~= "away" then
            error("Unbekannter Liga-Spielort '" .. tostring(leagueVenue) .. "'.", 2)
        end
    end

    local match = matches[matchId]

    local currentClubIndex = self.state:getCurrentClub()
    local club = self.state.clubs[currentClubIndex]
    if not club then
        error("Es ist kein aktueller Club gesetzt.", 2)
    end

    local clubStrength = getClubStrength(club)
    local strengthModifier, matchEffects =
        self:resolveTriggeredHandCards(club, matchGroup, leagueVenue)
    local temporaryPlayerLoss = self:resolveTemporaryPlayerLosses(club, matchGroup)
    local effectiveClubStrength =
        clubStrength + strengthModifier - temporaryPlayerLoss
    local outcome = "draw"
    if effectiveClubStrength > match.strength then
        outcome = "win"
    elseif effectiveClubStrength < match.strength then
        outcome = "loss"
    end

    local pointsDelta = 0
    local incomeDelta = 0
    local qualified
    if matchGroup == "league" then
        if outcome == "win" then
            pointsDelta = 2
        elseif outcome == "draw" then
            pointsDelta = 1
        end

        if leagueVenue == "home" then
            if outcome == "win" then
                incomeDelta = match.income
            elseif outcome == "draw" then
                incomeDelta = match.income / 2
            end
        end
    elseif matchGroup == "dfbCup" then
        qualified = outcome == "win"
            or (outcome == "draw" and match.homeaway == "home")
        if qualified then
            incomeDelta = match.income
        else
            club.dfbCup = false
        end
    elseif matchGroup == "euroCup" then
        qualified = outcome ~= "loss"
        if qualified then
            incomeDelta = match.income
        else
            club.euroCup = false
        end
    else
        error("Nicht unterstützte Match-Gruppe '" .. tostring(matchGroup) .. "'.", 2)
    end

    local matchMoneyModifier = 0
    for _, effect in ipairs(matchEffects) do
        if effect.type == "money" and (
            effect.applyWhen == nil
            or (effect.applyWhen == "incomeEarned" and incomeDelta > 0)
        ) then
            matchMoneyModifier = matchMoneyModifier + effect.amount
        end
    end

    club.points = club.points + pointsDelta
    club.money = club.money + incomeDelta + matchMoneyModifier

    return {
        matchGroup = matchGroup,
        matchId = matchId,
        clubStrength = clubStrength,
        strengthModifier = strengthModifier,
        temporaryPlayerLoss = temporaryPlayerLoss,
        effectiveClubStrength = effectiveClubStrength,
        opponentStrength = match.strength,
        outcome = outcome,
        pointsDelta = pointsDelta,
        incomeDelta = incomeDelta,
        matchMoneyModifier = matchMoneyModifier,
        qualified = qualified
    }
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