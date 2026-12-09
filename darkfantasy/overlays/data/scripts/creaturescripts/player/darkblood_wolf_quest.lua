-- DARKBLOOD: count only normal Wolf kills for the first hunting quest.
local quest = CreatureEvent("DarkbloodWolfQuest")

local STORAGE_STATE = 91001
local STORAGE_WOLF_KILLS = 91002
local QUEST_ACTIVE = 1
local REQUIRED_KILLS = 3

function quest.onKill(player, target)
    local monster = target:getMonster()
    if not monster or monster:getName():lower() ~= "wolf" then
        return true
    end

    if player:getStorageValue(STORAGE_STATE) ~= QUEST_ACTIVE then
        return true
    end

    local kills = math.max(0, player:getStorageValue(STORAGE_WOLF_KILLS)) + 1
    player:setStorageValue(STORAGE_WOLF_KILLS, kills)

    if kills < REQUIRED_KILLS then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "Missao: " .. kills .. "/" .. REQUIRED_KILLS .. " lobos derrotados.")
    else
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "Voce derrotou os tres lobos. Volte ao Guia e use !wolfquest para receber sua recompensa.")
    end
    return true
end

quest:register()
