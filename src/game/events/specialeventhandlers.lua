local SpecialEventHandlers = {
    addIncomeIfEuroCup = function(gameManager, club, event)
        if club.euroCup then
            club.money = club.money + event.amount
        end
    end
}

return SpecialEventHandlers
