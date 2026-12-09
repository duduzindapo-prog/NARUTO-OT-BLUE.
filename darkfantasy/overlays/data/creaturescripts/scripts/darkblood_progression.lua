-- DARKBLOOD: announce vocation spell unlock milestones on level advancement.
local event = CreatureEvent("DarkbloodProgression")

local unlocks = {
    Knight = {
        [8] = "Guarda de Ferro",
        [14] = "Golpe Pesado",
        [22] = "Brado de Guerra",
        [30] = "Muralha de Ferro"
    },
    Sorcerer = {
        [8] = "Projetil de Brasa",
        [14] = "Pulso Sombrio",
        [22] = "Onda Flamejante",
        [30] = "Tempestade do Vazio"
    },
    Paladin = {
        [8] = "Disparo Preciso",
        [14] = "Leque de Flechas",
        [22] = "Marca Prateada",
        [30] = "Chuva de Flechas"
    },
    Druid = {
        [8] = "Toque Restaurador",
        [14] = "Estilhaco de Gelo",
        [22] = "Raizes Espinhosas",
        [30] = "Recuperacao Maior"
    }
}

function event.onAdvance(player, skill, oldLevel, newLevel)
    if skill ~= SKILL_LEVEL or newLevel <= oldLevel then
        return true
    end

    local vocationName = player:getVocation():getName()
    local vocationUnlocks = unlocks[vocationName]
    if not vocationUnlocks then
        return true
    end

    for level = oldLevel + 1, newLevel do
        local spellName = vocationUnlocks[level]
        if spellName then
            player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
                "DARKBLOOD: nova habilidade desbloqueada: " .. spellName .. "!")
        end
    end
    return true
end

event:register()
