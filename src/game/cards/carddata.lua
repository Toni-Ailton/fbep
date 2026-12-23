local function createDfbCupCards()
    local cards = {}

    for index = 1, 18 do
        cards[index] = {
            id = string.format("dfb_cup_%02d", index),
            matchId = string.format("match_%03d", 100 + index)
        }
    end

    return cards
end

local function createEuroCupCards()
    local cards = {}

    for index = 1, 18 do
        cards[index] = {
            id = string.format("euro_cup_%02d", index),
            matchIdChampion = string.format("match_%03d", 200 + index),
            matchIdUefa = string.format("match_%03d", 300 + index)
        }
    end

    return cards
end

return {
    badEvent = {
        backsideImage = "badEvent",
        cards = {
            {
                id = "bad_event_01",
                options = {
                    yellow = {
                        displayText = "Kosten für die Amateurabteilung in Höhe von 50.000 DM zahlen Sie an die Bank.",
                        eventId = "event_101",
                        resolution = "immediate"
                    },
                    red = {
                        displayText = "Mehrere Spieler erkranken im Trainingslager an Grippe. Die Mannschaftsstärke ist dadurch im nächsten Spiel um vier Punkte geringer.",
                        eventId = "event_201",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_02",
                options = {
                    yellow = {
                        displayText = "Ein klarer Strafstoß wird Ihnen nicht gegeben. Verringern Sie Ihre Mannschaftsstärke daher im nächsten Spiel um einen Punkt.",
                        eventId = "event_102",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Ihre Mannschaft erwischt einen rabenschwarzen Tag. Verringern Sie Ihre Mannschaftsstärke im nächsten Spiel um 5 Punkte.",
                        eventId = "event_202",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_03",
                options = {
                    yellow = {
                        displayText = "Ausgaben für Ihre Amateurmannschaft. 60.000 DM sind an die Bank zu zahlen.",
                        eventId = "event_103",
                        resolution = "immediate"
                    },
                    red = {
                        displayText = "Schlechte Platzverhältnisse wegen Regens. Der Gegner spielt in Rucanor-Schuhen und hat einen besseren Stand. Seine Mannschaftsstärke erhöht sich im nächsten Spiel um 5 Punkte.",
                        eventId = "event_203",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_04",
                options = {
                    yellow = {
                        displayText = "Betrunkene Fans demolieren auf den Rängen. Die Instandsetzung kostet 50.000 DM, die sofort an die Bank zu zahlen sind.",
                        eventId = "event_104",
                        resolution = "immediate"
                    },
                    red = {
                        displayText = "Ihr Libero zieht sich im Training eine Zerrung zu und kann im nächsten Spiel nicht eingesetzt werden. Verringern Sie Ihre Mannschaftsstärke um vier Punkte in diesem Spiel.",
                        eventId = "event_204",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_05",
                options = {
                    yellow = {
                        displayText = "Ihr Busunternehmen berechnet für geleistete Fahrten 10.000 DM. Zahlen Sie diesen Betrag an die Bank.",
                        eventId = "event_105",
                        resolution = "immediate"
                    },
                    red = {
                        displayText = "Ihr Spielmacher kann wegen der dritten gelben Karten im nächsten Spiel nicht eingesetzt werden. Die Mannschatfsstärke verringert sich daher um fünf Punkte.",
                        eventId = "event_205",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_06",
                options = {
                    yellow = {
                        displayText = "Falsche Auswechslung. Dadurch verringert sich Ihre Spielstärke im nächsten Spiel um einen Punkt.",
                        eventId = "event_106",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Unstimmigkeiten zwischen Trainer und Mannschaft wirken sich auf das nächste Spiel aus. Ihre Mannschaftsstärke verringert sich in diesem Spiel um drei Punkte.",
                        eventId = "event_206",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_07",
                options = {
                    yellow = {
                        displayText = "Sie feuern Ihren Trainer. Da er noch einen Vertrag hat, entstehen Ihrem Club Kosten von 200.000 DM, die sofort an die Bank zu zahlen sind.",
                        eventId = "event_107",
                        resolution = "immediate"
                    },
                    red = {
                        displayText = "Ihr Mittelstürmer wird wegen Meckerns vom Platz gestellt und erhält eine zweiwöchige Sperre. Verringern Sie Ihre Mannschaftsstärkein den nächsten zwei Spielen um je zwei Punkte.",
                        eventId = "event_207",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 2
                    }
                }
            },
            {
                id = "bad_event_08",
                options = {
                    yellow = {
                        displayText = "Wegen schlechten Wetters kommen im nächsten Heimspiel weniger Zuschauer. Sie nehmen 100.000 DM weniger ein.",
                        eventId = "event_108",
                        resolution = "holdUntilTrigger",
                        trigger = "league_home",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Zahlen Sie pro Spieler eine Treueprämie in Höhe von 20.000 DM an die Bank.",
                        eventId = "event_208",
                        resolution = "immediate"
                    }
                }
            },
            {
                id = "bad_event_09",
                options = {
                    yellow = {
                        displayText = "Ihr nächster Gegner ist sehr heimstark. Erhöhen Sie dessen Mannschaftsstärke in Ihrem nächsten Auswärtsspiel um zwei Punkte.",
                        eventId = "event_109",
                        resolution = "holdUntilTrigger",
                        trigger = "league_away",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Sie spielen zu offensiv. Der Gegner kontert Ihre Mannschaft geschickt aus. Dadurch verlieren Sie ihr nächstes Heimspiel.",
                        eventId = "event_209",
                        resolution = "holdUntilTrigger",
                        trigger = "league_home",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_10",
                options = {
                    yellow = {
                        displayText = "Zahlen Sie die Stadionmiete in Höhe von 20.000 DM an die Bank.",
                        eventId = "event_110",
                        resolution = "immediate"
                    },
                    red = {
                        displayText = "Zwei Spieler waren in der Nationalmannschaft eingesetzt, daher haben sie im nächsten Spiel eine schlechtere Kondition. Die Mannschaftsstärke verringert sich im nächsten Spiel um zwei Punkte.",
                        eventId = "event_210",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_11",
                options = {
                    yellow = {
                        displayText = "Ihre Mannschaft lässt viele klare Torchancen aus. Verringern Sie daher Ihre Mannschaftsstärke im nächsten Spiel um drei Punkte.",
                        eventId = "event_111",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Ihre Mannschaft kann den gegnerischen Abwehrriegel nicht knacken. Daher verlieren Sie ihr nächstes Heimspiel.",
                        eventId = "event_211",
                        resolution = "holdUntilTrigger",
                        trigger = "league_home",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_12",
                options = {
                    yellow = {
                        displayText = "Zahlen Sie 150.000 DM Strafe wegen Ausschreitungen Ihrer Fans beim letzten Europapokal-Auswärtsspiel.",
                        eventId = "event_112",
                        resolution = "immediate"
                    },
                    red = {
                        displayText = "Zahlen Sie die Versicherungsprämie für Ihre Spieler in Höhe von 200.000 DM an die Bank",
                        eventId = "event_212",
                        resolution = "immediate"
                    }
                }
            },
            {
                id = "bad_event_13",
                options = {
                    yellow = {
                        displayText = "Die Nervosität Ihres Ersatztorwarts überträgt sich auf Ihre Hintermannschaft. Die Mannschaftsstärkeverringert sich daher im nächsten Spiel um zwei Punkte",
                        eventId = "event_113",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Sie spielen im nächsten Auswärtsspiel zu defensiv und verlieren.",
                        eventId = "event_213",
                        resolution = "holdUntilTrigger",
                        trigger = "league_away",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_14",
                options = {
                    yellow = {
                        displayText = "Zahlen Sie einen Kredit an die Bank in Höhe von 100.000 DM zurück.",
                        eventId = "event_114",
                        resolution = "immediate"
                    },
                    red = {
                        displayText = "Ein Spieler beendet seine Laufbahn als Profi. Geben Sie eine Spielerkarte mit drei Punkten zurück.",
                        eventId = "event_214",
                        resolution = "immediate"
                    }
                }
            },
            {
                id = "bad_event_15",
                options = {
                    yellow = {
                        displayText = "Zahlen Sie 10.000 DM für Übernachtungskosten an die Bank.",
                        eventId = "event_115",
                        resolution = "immediate"
                    },
                    red = {
                        displayText = "Unstimmigkeiten in der Mannschaft stören den Spielfluss. Ihre Mannschaftsstärke verrigert sich daher im nächsten Spiel um sechs Punkte.",
                        eventId = "event_215",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_16",
                options = {
                    yellow = {
                        displayText = "Ein frühes Gegentor hemmt Ihren Spielfluss. Verringern Sie Ihre Mannschaftsstärke daher im nächsten Spiel um einen Punkt.",
                        eventId = "event_116",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Ihr Außenverteidiger scheidet frühzeitig durch Verletzung aus. Verringern Sie im nächsten Spiel Ihre Mannschaftsstärke daher um drei Punkte.",
                        eventId = "event_216",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_17",
                options = {
                    yellow = {
                        displayText = "Wegen Regens kommen zum nächsten Heimspiel weniger Zuschauer. Sie haben einen Einnahmeverlust in Höhe von 100.000 DM.",
                        eventId = "event_117",
                        resolution = "holdUntilTrigger",
                        trigger = "league_home",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Der Gegner geht durch ein Abseitstor in Führung. Verringern Sie Ihre Mannschaftsstärke im nächsten Spiel um einen Punkt.",
                        eventId = "event_217",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },
            {
                id = "bad_event_18",
                options = {
                    yellow = {
                        displayText = "Der gegnerische Mittelstürmer macht eine Schwalbe. Der Schiedsrichter fällt darauf herein und gibt Strafstoß. Verringern Sie Ihre Mannschaftsstärke im nächsten Spiel um einen Punkt.",
                        eventId = "event_118",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    },
                    red = {
                        displayText = "Ihre Spieler laufen immer wieder in die Abseitsfalle des Gegners. Verringern Sie Ihre Mannschaftsstärke daher im nächsten Spiel um drei Punkte",
                        eventId = "event_218",
                        resolution = "holdUntilTrigger",
                        trigger = "league_any",
                        maxResolutions = 1
                    }
                }
            },

        }
    },

    goodEvent = {
        backsideImage = "goodEvent",
        cards = {
            {
                id = "good_event_01",
                optional = false,
                event = {
                    displayText = "Ein frühes Führungstor beflügelt Ihre gesamte Mannschaft. Ihre Mannschaftsstärke erhöht sich im nächsten Europapokalspiel um sechs Punkte.",
                    eventId = "event_301",
                    resolution = "holdUntilTrigger",
                    trigger = "euroCup",
                    maxResolutions = 1
                }
            },
            {
                id = "good_event_02",
                optional = false,
                event = {
                    displayText = "Der gegnerische Mittelfeldspieler wird vom Platz gestellt. Dadurch erhöht sich Ihre Mannschaftsstärke im nächsten Spiel um fünf Punkte.",
                    eventId = "event_302",
                    resolution = "holdUntilTrigger",
                    trigger = "league_any",
                    maxResolutions = 1
                }
            },
            {
                id = "good_event_03",
                optional = false,
                event = {
                    displayText = "Der Gegner läuft immer wieder in Ihre Abseitsfalle. Dadurch vermindert sich dessen Spielstärke um vier Punkte.",
                    eventId = "event_303",
                    resolution = "holdUntilTrigger",
                    trigger = "league_any",
                    maxResolutions = 1
                }
            },
            {
                id = "good_event_04",
                optional = false,
                event = {
                    displayText = "Unterstützt durch Ihre zahlreichen Zuschauer ziehen Ihre Spieler ein wahres Power-Play auf. Sie gewinnen Ihr nächstes Heimspiel.",
                    eventId = "event_304",
                    resolution = "holdUntilTrigger",
                    trigger = "league_home",
                    maxResolutions = 1
                }
            },
            {
                id = "good_event_05",
                optional = false,
                event = {
                    displayText = "Es wird ein Vertrag mit der Firma Rucanor über Trikotwerbung abgeschlossen. Die Vereinskasse erhält 600.000 DM von der Bank.",
                    eventId = "event_305",
                    resolution = "immediate"
                }
            },
            {
                id = "good_event_06",
                optional = false,
                event = {
                    displayText = "Aus Ihrer Amateurmannschaft wird ein Spieler an einen Zweitligaverein verkauft. Dadurch entstehen Einnahmen in Höhe von 80.000 DM. Entnehmen Sie den Betrag aus der Kasse.",
                    eventId = "event_306",
                    resolution = "immediate"
                }
            },
            {
                id = "good_event_07",
                optional = false,
                event = {
                    displayText = "Der Startrat beschließt, auf die Einnahmen aus der Stadionwerbung zu verzichten. Dadurch hat die Vereinskasse in der laufenden Saison Mehreinnahmen in Höhe von 100.000 DM. Entnehmen Sie den Betrag aus der Bank.",
                    eventId = "event_307",
                    resolution = "immediate"
                }
            },
            {
                id = "good_event_08",
                optional = false,
                event = {
                    displayText = "Der nächste Gegner findet nicht zu seinem gewohnten Spielrhythmus. Seine Mannschaftsstärke verringert sich um vier Punkte.",
                    eventId = "event_308",
                    resolution = "holdUntilTrigger",
                    trigger = "league_any",
                    maxResolutions = 1
                }
            },
            {
                id = "good_event_09",
                optional = false,
                event = {
                    displayText = "Sie gehen durch ein Abseitstor in Führung. Ihre Spielstärke erhöht sich daher um einen Punkt.",
                    eventId = "event_309",
                    resolution = "holdUntilTrigger",
                    trigger = "league_any",
                    maxResolutions = 1
                }
            },
            {
                id = "good_event_10",
                optional = false,
                event = {
                    displayText = "Hart trainiert in Rucanor-Sportbekleidung. Ein Nachwuchsspieler wird in die Stammelf aufgenommen. Entnehmen Sie kostenlos eine Spielerkarte mit einem Punkt aus der Kasse.",
                    eventId = "event_310",
                    resolution = "immediate"
                }
            },
            {
                id = "good_event_11",
                optional = false,
                event = {
                    displayText = "Ihr nächster Gegner im Europapokal kann Ihre vom Libero gut organisierte Abwehr und Ihren hervorragenden Torwart nicht überwinden. Sie gewinnen und kommen weiter.",
                    eventId = "event_311",
                    resolution = "holdUntilTrigger",
                    trigger = "euroCup",
                    maxResolutions = 1
                }
            },
            {
                id = "good_event_12",
                optional = false,
                event = {
                    displayText = "Der Torwart hält einen gegnerischen Strafstoß. Dadurch erhöht sich Ihre Mannschaftsstärke im nächsten Spiel um einen Punkt.",
                    eventId = "event_312",
                    resolution = "holdUntilTrigger",
                    trigger = "league_any",
                    maxResolutions = 1
                }
            },
            {
                id = "good_event_13",
                optional = false,
                event = {
                    displayText = "Einnahmen in Höhe von 500.000 DM für die Live-Übertragung des nächsten Europacup-Heimspiels. Entnehmen Sie den Betrag aus der Kasse, falls Sie noch im Europapokal sind.",
                    eventId = "event_313",
                    resolution = "immediate"
                }
            },
            {
                id = "good_event_14",
                optional = false,
                event = {
                    displayText = "Der nächste Gegner spielt zu offensiv. Durch gute Kontermöglichkeiten erhöht sich die eigene Mannschaftsstärke um vier Punkte.",
                    eventId = "event_314",
                    resolution = "holdUntilTrigger",
                    trigger = "league_any",
                    maxResolutions = 1
                }
            },
            {
                id = "good_event_15",
                optional = false,
                event = {
                    displayText = "Im nächste Europapokalspiel haben Ihre Mittelfeldspieler einen großen Tag. Dadurch erhöht sich für dieses Spiel Ihre Mannschaftsstärke um fünf Punkte.",
                    eventId = "event_315",
                    resolution = "holdUntilTrigger",
                    trigger = "euroCup",
                    maxResolutions = 1
                }
            },
            {
                id = "good_event_16",
                optional = true,
                event = {
                    displayText = "Ein Vereinsgönner erklärt sich bereit, beim Kauf eines Spitzenspielers den Verein zu unterstützen. Entnehmen Sie eine Spielerkarte mit fünf Punkten und zahlen Sie nur die Hälfte.",
                    eventId = "event_316",
                    resolution = "immediate"
                }
            },
            {
                id = "good_event_17", -- "Mit dieser Karte können Sie eine gelbe Karte Ihrer Wahl ausgleichen."
                optional = true,
                respondsToBadEvent = "yellow",
                maxResolutions = 1
            },
            {
                id = "good_event_18", -- "Mit dieser Karte können Sie eine rote Karte Ihrer Wahl ausgleichen."
                optional = true,
                respondsToBadEvent = "red",
                maxResolutions = 1
            }
        }
    },

    dfbCup = {
        backsideImage = "dfbCup",
        cards = createDfbCupCards()
    },

    euroCup = {
        backsideImage = "euroCup",
        cards = createEuroCupCards()
    }
}