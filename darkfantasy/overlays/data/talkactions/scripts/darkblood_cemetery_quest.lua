-- DARKBLOOD: repeat-safe cemetery quest.
local talk = TalkAction("!cemeteryquest")
local STORAGE_FIRST_QUEST = 91001
local STORAGE_STATE = 91003
local STORAGE_SKELETON_KILLS = 91004
local QUEST_ACTIVE = 1
local QUEST_COMPLETE = 2
local REQUIRED_KILLS = 3
local REWARD_GOLD = 250
local REWARD_POTIONS = 2

function talk.onSay(player, words, param)
    if player:getStorageValue(STORAGE_FIRST_QUEST) ~= 2 then
        player:sendTextMessage(MESSAGE_STATUS_DEFAULT, "Conclua primeiro a missao dos lobos no Bosque dos Corvos.")
        return false
    end

    local state = player:getStorageValue(STORAGE_STATE)
    local kills = math.max(0, player:getStorageValue(STORAGE_SKELETON_KILLS))
    if state < QUEST_ACTIVE then
        player:setStorageValue(STORAGE_STATE, QUEST_ACTIVE)
        player:setStorageValue(STORAGE_SKELETON_KILLS, 0)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Nova missao: derrote 3 esqueletos no Cemiterio Velho e volte aqui.")
        return false
    end
    if state == QUEST_COMPLETE then
        player:sendTextMessage(MESSAGE_STATUS_DEFAULT, "Voce ja concluiu a missao do Cemiterio Velho.")
        return false
    end
    if kills < REQUIRED_KILLS then
        player:sendTextMessage(MESSAGE_STATUS_DEFAULT, "Progresso: " .. kills .. "/" .. REQUIRED_KILLS .. " esqueletos derrotados.")
        return false
    end

    if not player:addItem(2148, REWARD_GOLD) then
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Libere espaco no inventario para receber a recompensa.")
        return false
    end
    if not player:addItem(7618, REWARD_POTIONS) then
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "A recompensa em ouro foi entregue. Libere espaco para receber as pocaoes.")
        return false
    end
    player:setStorageValue(STORAGE_STATE, QUEST_COMPLETE)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Missao concluida! Recompensa: 250 moedas e 2 pocoes de vida.")
    return false
end

talk:register()
