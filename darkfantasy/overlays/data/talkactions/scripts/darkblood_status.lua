-- DARKBLOOD: show level, experience progress and basic character status.
local talk = TalkAction("!status")

local nextUnlocks = {
    Knight = {
        [8] = "Guarda de Ferro", [14] = "Golpe Pesado",
        [22] = "Brado de Guerra", [30] = "Muralha de Ferro"
    },
    Sorcerer = {
        [8] = "Projetil de Brasa", [14] = "Pulso Sombrio",
        [22] = "Onda Flamejante", [30] = "Tempestade do Vazio"
    },
    Paladin = {
        [8] = "Disparo Preciso", [14] = "Leque de Flechas",
        [22] = "Marca Prateada", [30] = "Chuva de Flechas"
    },
    Druid = {
        [8] = "Toque Restaurador", [14] = "Estilhaco de Gelo",
        [22] = "Raizes Espinhosas", [30] = "Recuperacao Maior"
    }
}

function talk.onSay(player, words, param)
    local level = player:getLevel()
    local experience = player:getExperience()
    local currentLevelExp = Game.getExperienceForLevel(level)
    local nextLevelExp = Game.getExperienceForLevel(level + 1)
    local needed = math.max(1, nextLevelExp - currentLevelExp)
    local progress = math.max(0, experience - currentLevelExp)
    local percent = math.min(100, math.floor((progress / needed) * 100))
    local vocationName = player:getVocation():getName()

    local message = "DARKBLOOD | " .. player:getName() .. "\n"
    message = message .. "Vocacao: " .. vocationName .. " | Nivel: " .. level .. "\n"
    message = message .. "Experiencia: " .. progress .. "/" .. needed .. " (" .. percent .. "%) para o proximo nivel.\n"
    message = message .. "Vida: " .. player:getHealth() .. "/" .. player:getMaxHealth()
    message = message .. " | Mana: " .. player:getMana() .. "/" .. player:getMaxMana()

    local vocationUnlocks = nextUnlocks[vocationName]
    if vocationUnlocks then
        local nextLevel, nextSpell
        for unlockLevel, spellName in pairs(vocationUnlocks) do
            if unlockLevel > level and (not nextLevel or unlockLevel < nextLevel) then
                nextLevel = unlockLevel
                nextSpell = spellName
            end
        end
        if nextSpell then
            message = message .. "\nProxima habilidade: " .. nextSpell .. " no nivel " .. nextLevel .. "."
        else
            message = message .. "\nVoce alcancou todos os marcos iniciais de habilidades."
        end
    end

    player:sendTextMessage(MESSAGE_STATUS_DEFAULT, message)
    return false
end

talk:register()
