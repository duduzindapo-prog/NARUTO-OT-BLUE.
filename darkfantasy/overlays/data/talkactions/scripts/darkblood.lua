-- Player command: !darkblood
function onSay(player, words, param)
    local vocation = player:getVocation():getName()
    local message = "DARKBLOOD | Um mundo onde a noite nunca termina.\n"
    message = message .. "Sua vocacao: " .. vocation .. ".\n"
    message = message .. "Knight: combate corpo a corpo e defesa.\n"
    message = message .. "Sorcerer: magia ofensiva.\n"
    message = message .. "Paladin: combate a distancia.\n"
    message = message .. "Druid: suporte e controle.\n"
    message = message .. "Use !status para consultar nivel, experiencia, vida, mana e proxima habilidade.\\n"
    message = message .. "Primeira missao: fale com o Guia e use !wolfquest para cacar tres lobos."
    player:sendTextMessage(MESSAGE_STATUS_DEFAULT, message)
    return true
end
