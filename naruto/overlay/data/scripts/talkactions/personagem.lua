-- Naruto OT BLUE: selecao inicial de personagem classico.
-- Storage 45002: personagem escolhido. A interface grafica sera integrada depois.
local CHARACTER_STORAGE = 45002

local characters = {
    { id = 1, key = "naruto", name = "Naruto Uzumaki", role = "equilibrado" },
    { id = 2, key = "sasuke", name = "Sasuke Uchiha", role = "dano e Katon" },
    { id = 3, key = "sakura", name = "Sakura Haruno", role = "precisao e suporte" },
    { id = 4, key = "shikamaru", name = "Shikamaru Nara", role = "controle estrategico" },
    { id = 5, key = "ino", name = "Ino Yamanaka", role = "tecnicas mentais" },
    { id = 6, key = "choji", name = "Choji Akimichi", role = "forca e resistencia" },
    { id = 7, key = "hinata", name = "Hinata Hyuga", role = "Byakugan e Punho Gentil" },
    { id = 8, key = "kiba", name = "Kiba Inuzuka", role = "combate e rastreamento" },
    { id = 9, key = "shino", name = "Shino Aburame", role = "insetos e estrategia" },
    { id = 10, key = "rocklee", name = "Rock Lee", role = "taijutsu" },
    { id = 11, key = "neji", name = "Neji Hyuga", role = "Byakugan e defesa" }
}

local byKey = {}
for _, character in ipairs(characters) do
    byKey[character.key] = character
end

local function getSelectedCharacter(player)
    local storedId = player:getStorageValue(CHARACTER_STORAGE)
    for _, character in ipairs(characters) do
        if character.id == storedId then
            return character
        end
    end
    return nil
end

local characterTalk = TalkAction("!personagem", "/personagem")

function characterTalk.onSay(player, words, param)
    local selected = getSelectedCharacter(player)
    if selected then
        player:sendTextMessage(
            MESSAGE_EVENT_ADVANCE,
            string.format("Seu personagem classico e %s. Especialidade: %s.", selected.name, selected.role)
        )
        return false
    end

    local choice = string.lower((param or ""):match("^%s*(.-)%s*$"))
    if choice == "" or choice == "ajuda" or choice == "help" then
        local lines = {
            "NARUTO OT BLUE - ESCOLHA SEU PERSONAGEM",
            "Use !personagem nome (ex.: !personagem naruto).",
            "Ou use !personagem random para sortear.",
            "A escolha fica salva e nao pode ser trocada nesta versao.",
            "Personagens classicos:"
        }
        for _, character in ipairs(characters) do
            table.insert(lines, string.format("- %s: %s", character.name, character.role))
        end
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, table.concat(lines, "\n"))
        return false
    end

    local chosen
    if choice == "random" or choice == "aleatorio" or choice == "aleatório" then
        chosen = characters[math.random(#characters)]
    else
        chosen = byKey[choice]
    end

    if not chosen then
        player:sendTextMessage(
            MESSAGE_STATUS_CONSOLE_BLUE,
            "Personagem invalido. Digite !personagem para ver a lista."
        )
        return false
    end

    player:setStorageValue(CHARACTER_STORAGE, chosen.id)
    player:sendTextMessage(
        MESSAGE_EVENT_ADVANCE,
        string.format(
            "Personagem escolhido: %s! Especialidade: %s. A escolha fica salva neste personagem.",
            chosen.name,
            chosen.role
        )
    )
    return false
end

characterTalk:separator(" ")
characterTalk:register()
