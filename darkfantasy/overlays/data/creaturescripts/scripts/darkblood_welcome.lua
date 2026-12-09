-- DARKBLOOD: welcome message for the first playable test.
function onLogin(player)
    player:registerEvent("DarkbloodWolfQuest")
    player:registerEvent("DarkbloodCemeteryQuest")
    player:registerEvent("DarkbloodCryptQuest")
    player:registerEvent("DarkbloodStarterKit")
    player:registerEvent("DarkbloodProgression")
    player:sendTextMessage(MESSAGE_STATUS_DEFAULT,
        "DARKBLOOD - Um mundo onde a noite nunca termina. Use !darkblood para conhecer as vocacoes.")
    return true
end
