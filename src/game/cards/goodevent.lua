local Card = require("src.game.cards.card")

local GoodEvent = {}
GoodEvent.__index = GoodEvent
setmetatable(GoodEvent, {__index = Card})

function GoodEvent.new(id, deckId, backsideImage, cardData)
    local self = Card.new(id, deckId, backsideImage, cardData)
    self.event = cardData.event
    self.resolution = self.event and self.event.resolution or cardData.resolution
    self.maxResolutions = self.event and self.event.maxResolutions or cardData.maxResolutions
    setmetatable(self, GoodEvent)
    return self
end

function GoodEvent:getEventOption()
    return self.event
end

function GoodEvent:triggerEvent(gameManager, deferMatchEffect)
    local event = self:getEventOption()
    if not event then
        error("Karte '" .. self.id .. "' enthält kein Event.", 2)
    end

    return gameManager:resolveEvent(event.eventId, deferMatchEffect)
end

return GoodEvent