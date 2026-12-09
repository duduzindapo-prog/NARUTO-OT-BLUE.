-- DARKBLOOD: crypt quest. Two lesser vampires, then the Crimson Lord.
local event = CreatureEvent("DarkbloodCryptQuest")

local STORAGE_CEMETERY_QUEST = 91003
local STORAGE_CRYPT_STAGE = 91005
local STORAGE_VAMPIRE_KILLS = 91006

local STAGE_HUNT = 1
local STAGE_BOSS = 2
local STAGE_REWARD = 3
local REQUIRED_VAMPIRES = 2

function event.onKill(player, target)
    local monster = target:getMonster()
    if not monster then
        return true
    end

    local stage = player:getStorageValue(STORAGE_CRYPT_STAGE)
    local name = monster:getName():lower()

    if stage == STAGE_HUNT and name == "vampiro menor" then
        local kills = math.max(0, player:getStorageValue(STORAGE_VAMPIRE_KILLS)) + 1
        player:setStorageValue(STORAGE_VAMPIRE_KILLS, kills)
        if kills < REQUIRED_VAMPIRES then
            player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
                "Cripta Carmesim: " .. kills .. "/" .. REQUIRED_VAMPIRES .. " vampiros menores derrotados.")
        else
            player:setStorageValue(STORAGE_CRYPT_STAGE, STAGE_BOSS)
            player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
                "Os vampiros menores cairam. Agora enfrente o Senhor Carmesim e volte ao Guia.")
        end
    elseif stage == STAGE_BOSS and name == "senhor carmesim" then
        player:setStorageValue(STORAGE_CRYPT_STAGE, STAGE_REWARD)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
            "O Senhor Carmesim foi derrotado! Volte ao Guia e use !cryptquest para receber sua recompensa.")
    end

    return true
end

event:register()
