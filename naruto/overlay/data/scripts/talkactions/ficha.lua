-- NARUTO OT BLUE: ficha resumida do ninja.
-- Consulta as escolhas gravadas pelo servidor; nao altera personagem ou clã.
local CHARACTER_STORAGE = 45002
local CLAN_STORAGE = 45001

local characters = {
    [1] = "Naruto Uzumaki",
    [2] = "Sasuke Uchiha",
    [3] = "Sakura Haruno",
    [4] = "Shikamaru Nara",
    [5] = "Ino Yamanaka",
    [6] = "Choji Akimichi",
    [7] = "Hinata Hyuga",
    [8] = "Kiba Inuzuka",
    [9] = "Shino Aburame",
    [10] = "Rock Lee",
    [11] = "Neji Hyuga"
}

local clans = {
    [1] = "Uzumaki",
    [2] = "Uchiha",
    [3] = "Hyuga",
    [4] = "Nara",
    [5] = "Akimichi",
    [6] = "Yamanaka",
    [7] = "Inuzuka",
    [8] = "Aburame",
    [9] = "Sarutobi"
}

local talk = TalkAction("!ficha", "/ficha")

function talk.onSay(player, words, param)
    local characterId = player:getStorageValue(CHARACTER_STORAGE)
    local clanId = player:getStorageValue(CLAN_STORAGE)
    local characterName = characters[characterId] or "Nao escolhido"
    local clanName = clans[clanId] or "Nao escolhido"

    local lines = {
        "NARUTO OT BLUE - FICHA DO NINJA",
        "Personagem: " .. characterName,
        "Cla: " .. clanName,
        "Nivel: " .. player:getLevel(),
        "Vida: " .. player:getHealth() .. "/" .. player:getMaxHealth(),
        "Chakra (mana provisoria): " .. player:getMana() .. "/" .. player:getMaxMana()
    }

    if not characters[characterId] then
        table.insert(lines, "Escolha: !personagem")
    end
    if not clans[clanId] then
        table.insert(lines, "Escolha seu cla: !clan")
    end

    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, table.concat(lines, "\n"))
    return false
end

talk:separator(" ")
talk:register()
