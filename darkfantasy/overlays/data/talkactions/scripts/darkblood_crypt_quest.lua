-- DARKBLOOD: crypt quest command and one-time completion reward.
local talk = TalkAction("!cryptquest")

local STORAGE_CEMETERY_QUEST = 91003
local STORAGE_CRYPT_STAGE = 91005
local STORAGE_VAMPIRE_KILLS = 91006

local STAGE_HUNT = 1
local STAGE_BOSS = 2
local STAGE_REWARD = 3
local STAGE_COMPLETE = 4

function talk.onSay(player, words, param)
    if player:getStorageValue(STORAGE_CEMETERY_QUEST) ~= 2 then
        player:sendTextMessage(MESSAGE_STATUS_DEFAULT,
            "Conclua primeiro a missao do Cemiterio Velho.")
        return false
    end

    local stage = player:getStorageValue(STORAGE_CRYPT_STAGE)
    if stage < STAGE_HUNT then
        player:setStorageValue(STORAGE_CRYPT_STAGE, STAGE_HUNT)
        player:setStorageValue(STORAGE_VAMPIRE_KILLS, 0)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "Nova missao: derrote 2 Vampiros Menores na Cripta Carmesim.")
        return false
    end

    if stage == STAGE_HUNT then
        local kills = math.max(0, player:getStorageValue(STORAGE_VAMPIRE_KILLS))
        player:sendTextMessage(MESSAGE_STATUS_DEFAULT,
            "Progresso: " .. kills .. "/2 Vampiros Menores. Depois, enfrente o Senhor Carmesim.")
        return false
    end

    if stage == STAGE_BOSS then
        player:sendTextMessage(MESSAGE_STATUS_DEFAULT,
            "Os vampiros menores foram derrotados. Seu objetivo agora e vencer o Senhor Carmesim.")
        return false
    end

    if stage == STAGE_COMPLETE then
        player:sendTextMessage(MESSAGE_STATUS_DEFAULT,
            "Voce ja concluiu a historia inicial da Cripta Carmesim.")
        return false
    end

    -- Mark completion before granting rewards so a full inventory cannot duplicate rewards.
    player:setStorageValue(STORAGE_CRYPT_STAGE, STAGE_COMPLETE)
    local gold = player:addItem(2148, 500)
    local potions = player:addItem(7618, 3)
    if not gold or not potions then
        player:sendTextMessage(MESSAGE_STATUS_WARNING,
            "Missao concluida! Parte da recompensa pode nao ter cabido na mochila; procure o administrador.")
    else
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "Cripta Carmesim concluida! Recompensa: 500 moedas e 3 pocoes de vida.")
    end
    return false
end

talk:register()
