-- Naruto OT BLUE: primeira versao do sistema de clãs.
-- Storage 45001: identificador permanente do clã do personagem.
-- O servidor valida e grava a escolha; o cliente nao pode definir o clã sozinho.

local CLAN_STORAGE = 45001

local clans = {
    { id = 1, key = "uzumaki", name = "Uzumaki", bonus = "vitalidade e reservas de chakra" },
    { id = 2, key = "uchiha", name = "Uchiha", bonus = "afinidade com Katon e evolucao do Sharingan" },
    { id = 3, key = "hyuga", name = "Hyuga", bonus = "percepcao e tecnicas do Byakugan" },
    { id = 4, key = "nara", name = "Nara", bonus = "controle e tecnicas de sombra" },
    { id = 5, key = "akimichi", name = "Akimichi", bonus = "forca e expansao corporal" },
    { id = 6, key = "yamanaka", name = "Yamanaka", bonus = "tecnicas mentais e suporte" },
    { id = 7, key = "inuzuka", name = "Inuzuka", bonus = "rastreamento e combate em dupla" },
    { id = 8, key = "aburame", name = "Aburame", bonus = "rastreamento e controle com insetos" },
    { id = 9, key = "sarutobi", name = "Sarutobi", bonus = "versatilidade em tecnicas ninja" }
}

local clansByKey = {}
for _, clan in ipairs(clans) do
    clansByKey[clan.key] = clan
end

local function showClanHelp(player)
    local lines = {
        "NARUTO OT BLUE - ESCOLHA DE CLA",
        "Use !clan random para sortear um cla.",
        "Ou use !clan nome (ex.: !clan uzumaki).",
        "Sua escolha fica salva e nao pode ser trocada nesta versao.",
        "Clas disponiveis:"
    }

    for _, clan in ipairs(clans) do
        table.insert(lines, string.format("- %s: %s", clan.name, clan.bonus))
    end

    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, table.concat(lines, "\n"))
end

local function findClan(player)
    local storedId = player:getStorageValue(CLAN_STORAGE)
    for _, clan in ipairs(clans) do
        if clan.id == storedId then
            return clan
        end
    end
    return nil
end

local clanTalk = TalkAction("!clan", "/clan")

function clanTalk.onSay(player, words, param)
    local currentClan = findClan(player)
    if currentClan then
        player:sendTextMessage(
            MESSAGE_EVENT_ADVANCE,
            string.format("Seu cla e %s. Especialidade: %s.", currentClan.name, currentClan.bonus)
        )
        return false
    end

    local choice = string.lower((param or ""):match("^%s*(.-)%s*$"))
    if choice == "" or choice == "ajuda" or choice == "help" then
        showClanHelp(player)
        return false
    end

    local selectedClan
    if choice == "random" or choice == "aleatorio" or choice == "aleatório" then
        selectedClan = clans[math.random(#clans)]
    else
        selectedClan = clansByKey[choice]
    end

    if not selectedClan then
        player:sendTextMessage(
            MESSAGE_STATUS_CONSOLE_BLUE,
            "Cla invalido. Digite !clan para ver a lista ou !clan random para sortear."
        )
        return false
    end

    player:setStorageValue(CLAN_STORAGE, selectedClan.id)
    player:sendTextMessage(
        MESSAGE_EVENT_ADVANCE,
        string.format(
            "Cla definido: %s! Sua especialidade: %s. Esta escolha fica salva no personagem.",
            selectedClan.name,
            selectedClan.bonus
        )
    )
    return false
end

clanTalk:separator(" ")
clanTalk:register()
