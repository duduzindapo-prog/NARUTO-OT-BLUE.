local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)
    npcHandler:onCreatureAppear(cid)
end

function onCreatureDisappear(cid)
    npcHandler:onCreatureDisappear(cid)
end

function onCreatureSay(cid, type, msg)
    npcHandler:onCreatureSay(cid, type, msg)
end

function onThink()
    npcHandler:onThink()
end

keywordHandler:addKeyword({"classe", "classes", "vocacao", "vocation"}, StdModule.say, {
    npcHandler = npcHandler,
    text = "Há quatro caminhos: Knight, resistente na linha de frente; Sorcerer, especialista em magia ofensiva; Paladin, combatente à distância; e Druid, voltado a cura e controle."
})

keywordHandler:addKeyword({"ajuda", "help"}, StdModule.say, {
    npcHandler = npcHandler,
    text = "Explore a vila em segurança. Siga pela estrada a leste para chegar ao Bosque dos Corvos. Lá você encontrará lobos, aranhas e morcegos."
})

keywordHandler:addKeyword({"caca", "caça", "hunt", "bosque"}, StdModule.say, {
    npcHandler = npcHandler,
    text = "O Bosque dos Corvos fica a leste da vila. Comece com cuidado, derrote criaturas e retorne à cidade para se recuperar."
})

keywordHandler:addKeyword({"missao", "quest", "lobos"}, StdModule.say, {
    npcHandler = npcHandler,
    text = "Tenho uma tarefa para voce: derrote tres lobos no Bosque dos Corvos. Use !wolfquest para iniciar, acompanhar e concluir a missao. A recompensa sera de 100 moedas de ouro."
})

keywordHandler:addKeyword({"cemiterio", "esqueletos", "segunda missao"}, StdModule.say, {
    npcHandler = npcHandler,
    text = "Depois de concluir a tarefa dos lobos, posso oferecer uma nova missao: derrote tres esqueletos no Cemiterio Velho. Use !cemeteryquest para iniciar, acompanhar e concluir. A recompensa e 250 moedas e duas pocoes de vida."
})

keywordHandler:addKeyword({"cripta", "vampiros", "senhor carmesim", "terceira missao"}, StdModule.say, {
    npcHandler = npcHandler,
    text = "A Cripta Carmesim guarda uma ameaca maior. Depois de concluir a missao do Cemiterio, use !cryptquest para iniciar. Derrote dois Vampiros Menores e depois enfrente o Senhor Carmesim. A recompensa final sera de 500 moedas e tres pocoes de vida."
})

npcHandler:addModule(FocusModule:new())
