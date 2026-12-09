-- DARKBLOOD: first repeat-safe starter quest.
local talk = TalkAction("!wolfquest")

local STORAGE_STATE = 91001
local STORAGE_WOLF_KILLS = 91002
local QUEST_ACTIVE = 1
local QUEST_COMPLETE = 2
local REQUIRED_KILLS = 3
local REWARD_GOLD = 100

function talk.onSay(player, words, param)
    local state = player:getStorageValue(STORAGE_STATE)
    local kills = math.max(0, player:getStorageValue(STORAGE_WOLF_KILLS))

    if state < QUEST_ACTIVE then
        player:setStorageValue(STORAGE_STATE, QUEST_ACTIVE)
        player:setStorageValue(STORAGE_WOLF_KILLS, 0)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "Missao iniciada: derrote 3 lobos no Bosque dos Corvos e depois use !wolfquest novamente.")
        return false
    end

    if state == QUEST_COMPLETE then
        player:sendTextMessage(MESSAGE_STATUS_DEFAULT,
            "Voce ja concluiu a primeira missao de DARKBLOOD. Novas aventuras chegarao em breve.")
        return false
    end

    if kills < REQUIRED_KILLS then
        player:sendTextMessage(MESSAGE_STATUS_DEFAULT,
            "Progresso da missao: " .. kills .. "/" .. REQUIRED_KILLS .. " lobos. Continue no Bosque dos Corvos.")
        return false
    end

    player:addItem(2148, REWARD_GOLD)
    player:setStorageValue(STORAGE_STATE, QUEST_COMPLETE)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
        "Missao concluida! Voce recebeu " .. REWARD_GOLD .. " moedas de ouro.")
    return false
end

talk:register()
