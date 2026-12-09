-- DARKBLOOD: basic consumables shop, using the standard TFS 1.6 ShopModule.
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

local shopModule = ShopModule:new()
npcHandler:addModule(shopModule)

keywordHandler:addKeyword({"wares", "ofertas", "pocoes"}, StdModule.say, {
    npcHandler = npcHandler,
    text = "Vendo poção pequena de vida por 20 moedas, poção de vida por 45 e poção de mana por 50. Diga trade para abrir a loja."
})

shopModule:addBuyableItem({"small health potion", "pocao pequena de vida"}, 8704, 20, 1, "small health potion")
shopModule:addBuyableItem({"health potion", "pocao de vida"}, 7618, 45, 1, "health potion")
shopModule:addBuyableItem({"mana potion", "pocao de mana"}, 7620, 50, 1, "mana potion")

npcHandler:addModule(FocusModule:new())
