-- DARKBLOOD: second quest, unlocked after the wolf hunt.
local quest = CreatureEvent("DarkbloodCemeteryQuest")
local STORAGE_FIRST_QUEST = 91001
local STORAGE_STATE = 91003
local STORAGE_SKELETON_KILLS = 91004
local QUEST_ACTIVE = 1
local REQUIRED_KILLS = 3

function quest.onKill(player, target)
    local monster = target:getMonster()
    if not monster or monster:getName():lower() ~= "skeleton" then
        return true
    end
    if player:getStorageValue(STORAGE_FIRST_QUEST) ~= 2 or player:getStorageValue(STORAGE_STATE) ~= QUEST_ACTIVE then
        return true
    end

    local kills = math.max(0, player:getStorageValue(STORAGE_SKELETON_KILLS)) + 1
    player:setStorageValue(STORAGE_SKELETON_KILLS, kills)
    if kills < REQUIRED_KILLS then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Missao do cemiterio: " .. kills .. "/" .. REQUIRED_KILLS .. " esqueletos derrotados.")
    else
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Os tres esqueletos foram derrotados. Volte ao Guia e use !cemeteryquest para receber a recompensa.")
    end
    return true
end

quest:register()
