-- src/game/cards/carddata.lua
return {
    badEvent = {
        backsideImage = "badEvent",
        cards = {
            {
                id = "bad_event_01",
                options = {
                    yellow = {
                        displayText = "Dummy Yellow Card",
                        eventId = "event_201",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Dummy Red Card",
                        eventId = "event_301",
                        resolution = "immediate",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_02",
                options = {
                    yellow = {
                        displayText = "Dummy Yellow Card",
                        eventId = "event_202",
                        resolution = "immediate",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Dummy Red Card",
                        eventId = "event_302",
                        resolution = "holdUntilTrigger",
                        trigger = "league_home",
                        maxResolutions = 1
                    }
                }
            }
        }
    },

    goodEvent = {
        backsideImage = "goodEvent",
        cards = {
            {
                id = "good_event_01",
                optional = false,
                event = {
                    displayText = "Dummy Good Event 1",
                    eventId = "event_001",
                    resolution = "immediate",
                }
            },
            {
                id = "good_event_02",
                optional = true,
                respondsToBadEvent = "yellow",
                maxResolutions = 1
            },
            {
                id = "good_event_03",
                optional = false,
                event = {
                    displayText = "Dummy Good Event 3",
                    eventId = "event_003",
                    resolution = "immediate",
                }
            },
            {
                id = "good_event_04",
                optional = false,
                event = {
                    displayText = "Dummy Good Event 4",
                    eventId = "event_006",
                    resolution = "holdUntilTrigger",
                    trigger = "euroCup",
                    maxResolutions = 1
                }
            }

        }
    },

    dfbCup = {
        backsideImage = "dfbCup",
        cards = {
            {
                id = "dfb_cup_01",
                matchId = "match_101"
            }
        }
    },

    euroCup = {
        backsideImage = "euroCup",
        cards = {
            {
                id = "euro_cup_01",
                matchIdChampion = "match_201",
                matchIdUefa = "match_301"
            }
        }
    }
}