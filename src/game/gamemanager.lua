local GameManager = {}
GameManager.__index = GameManager

local GameState = require("src.game.gamestate")
local DeckManager = require("src.game.deckmanager")
local EventData = require("src.game.events.eventdata")
local MatchData = require("src.game.matches.matchdata")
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
    local outcome = "draw"
    if clubStrength > match.strength then
        outcome = "win"
    elseif clubStrength < match.strength then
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

    club.points = club.points + pointsDelta
    club.money = club.money + incomeDelta

    return {
        matchGroup = matchGroup,
        matchId = matchId,
        clubStrength = clubStrength,
        opponentStrength = match.strength,
        outcome = outcome,
        pointsDelta = pointsDelta,
        incomeDelta = incomeDelta,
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