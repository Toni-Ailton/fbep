return {

    event_000 = {
        type = "money",
        amount = 150000
    },
    event_001 = {
        displayText = "Trainingslager zur Saisonvorbereitung. Zahlen Sie 100.000 DM an die Bank.",
        type = "money",
        amount = -100000
    },
    event_002 = {
        displayText = "Vorbereitungsspiel gegen einen Amateurligisten. Einnahme: 40.000 DM",
        type = "money",
        amount = 40000
    },
    event_003 = {
        displayText = "Ablösespiel für einen Amateur. Keine Einnahme.",
        type = "empty"
    },
    event_004 = {
        displayText = "Privatspiel bei einem Zweitligisten. Einnahme: 60.000 DM",
        type = "money",
        amount = 60000
    },
    event_005 = {
        displayText = "Freundschaftsspiel gegen FC Liverpool. Einnahme: 100.000 DM",
        type = "money",
        amount = 100000
    },
    event_006 = {
        displayText = "Zahlen Sie Spielergehälter: 10.000 DM je Spieler an die Bank",
        type = "playerWages",
        amount = 10000
    },
    event_007 = {
        displayText = "Privatturnier in Las Palmas. Einnahme: 200.000 DM",
        type = "money",
        amount = 200000
    },
    event_008 = {
        displayText = "Zahlen Sie Siegprämie: 10.000 DM je Spieler",
        type = "playerWages",
        amount = 10000
    },
    event_009 = {
        displayText = "Spielausfall wegen Unbespielbarkeit des Platzes.",
        type = "empty"
    },
    event_010 = {
        displayText = "Zahlen Sie Spielergehälter: 50.000 DM je Spieler",
        type = "playerWages",
        amount = 50000
    },
    event_011 = {
        displayText = "Abschiedsspiel für einen Spitzenspieler. Geben Sie eine Spielerkarte mit vier Punkten zurück.",
        type = "removePlayer",
        strength = 4
    },
    event_012 = {
        displayText = "Ein Spitzenspieler fällt für drei Punktspiele aus. Geben Sie solange eine Spielerkarte mit fünf Punkten zurück.",
        type = "temporaryRemovePlayer",
        strength = 5,
        matches = 3
    },

    -- yellowcard events
    event_101 = {
        type = "money",
        amount = -50000
    },
    event_102 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -1
    },
    event_103 = {
        type = "money",
        amount = -60000
    },
    event_104 = {
        type = "money",
        amount = -50000
    },
    event_105 = {
        type = "money",
        amount = -10000
    },
    event_106 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -1
    },
    event_107 = {
        type = "money",
        amount = -200000
    },
    event_108 = {
        type = "money",
        amount = -100000,
        matchType = "league_home",
        applyWhen = "incomeEarned"
    },
    event_109 = {
        type = "strength",
        matchType = "league_away",
        strengthModifier = -2
    },
    event_110 = {
        type = "money",
        amount = -20000
    },
    event_111 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -3
    },
    event_112 = {
        type = "money",
        amount = -150000
    },
    event_113 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -2
    },
    event_114 = {
        type = "money",
        amount = -100000
    },
    event_115 = {
        type = "money",
        amount = -10000
    },
    event_116 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -1
    },
    event_117 = {
        type = "money",
        amount = -100000,
        matchType = "league_home",
        applyWhen = "incomeEarned"
    },
    event_118 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -1
    },

    -- redcard events
    event_201 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -4
    },
    event_202 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -5
    },
    event_203 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -5
    },
    event_204 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -4
    },
    event_205 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -5
    },
    event_206 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -3
    },
    event_207 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -2
    },
    event_208 = {
        type = "playerWages",
        amount = -20000
    },
    event_209 = {
        type = "strength",
        matchType = "league_home",
        strengthModifier = -100
    },
    event_210 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -2
    },
    event_211 = {
        type = "strength",
        matchType = "league_home",
        strengthModifier = -100
    },
    event_212 = {
        type = "money",
        amount = -200000
    },
    event_213 = {
        type = "strength",
        matchType = "league_away",
        strengthModifier = -100
    },
    event_214 = {
        type = "removePlayer",
        strength = 3
    },
    event_215 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -6
    },
    event_216 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -3
    },
    event_217 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -1
    },
    event_218 = {
        type = "strength",
        matchType = "league_any",
        strengthModifier = -3
    },
    -- blueball events
    event_301 = {
        type = "strength",
        matchType ="euroCup",
        strengthModifier = 6
    },
    event_302 = {
        type = "strength",
        matchType ="league_any",
        strengthModifier = 6
    },
    event_303 = {
        type = "strength",
        matchType ="league_any",
        strengthModifier = 4
    },
    event_304 = {
        type = "strength",
        matchType ="league_home",
        strengthModifier = 100
    },
    event_305 = {
        type = "money",
        amount = 600000
    },
    event_306 = {
        type = "money",
        amount = 80000
    },
    event_307 = {
        type = "money",
        amount = 100000
    },
    event_308 = {
        type = "strength",
        matchType ="league_any",
        strengthModifier = 4
    },
    event_309 = {
        type = "strength",
        matchType ="league_any",
        strengthModifier = 1
    },
    event_310 = {
        type = "addFreePlayer",
        strength = 1
    },
    event_311 = {
        type = "strength",
        matchType ="euroCup",
        strengthModifier = 100
    },
    event_312 = {
        type = "strength",
        matchType ="league_any",
        strengthModifier = 1
    },
    event_313 = {
        type = "addIncomeIfEuroCup",
        amount = 500000
    },
    event_314 = {
        type = "strength",
        matchType ="league_any",
        strengthModifier = 4
    },
    event_315 = {
        type = "strength",
        matchType ="euroCup",
        strengthModifier = 5
    },
    event_316 = {
        type = "buyPlayerOption",
        strength = 5,
        priceMultiplier = 0.5
    },

    event_999 = {
        type = "empty"
    }
}
