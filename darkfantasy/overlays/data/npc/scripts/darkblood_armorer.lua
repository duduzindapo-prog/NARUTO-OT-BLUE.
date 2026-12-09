-- DARKBLOOD: starter equipment shop, using the standard TFS 1.6 ShopModule.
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

keywordHandler:addKeyword({"wares", "ofertas"}, StdModule.say, {
    npcHandler = npcHandler,
    text = "Tenho armas simples, escudos, armaduras e botas. Diga trade para abrir a loja."
})

shopModule:addBuyableItem({"club"}, 2382, 15, "club")
shopModule:addBuyableItem({"short sword", "espada curta"}, 2406, 35, "short sword")
shopModule:addBuyableItem({"axe", "machado"}, 2386, 40, "axe")
shopModule:addBuyableItem({"wooden shield", "escudo de madeira"}, 2512, 25, "wooden shield")
shopModule:addBuyableItem({"leather armor", "armadura de couro"}, 2467, 50, "leather armor")
shopModule:addBuyableItem({"leather helmet", "capacete de couro"}, 2461, 25, "leather helmet")
shopModule:addBuyableItem({"leather legs", "calcas de couro"}, 2649, 35, "leather legs")
shopModule:addBuyableItem({"leather boots", "botas de couro"}, 2643, 20, "leather boots")
shopModule:addBuyableItem({"bow", "arco"}, 2456, 70, "bow")
shopModule:addBuyableItem({"arrow", "flecha"}, 2544, 2, "arrow")
shopModule:addBuyableItem({"wand of vortex", "wand", "varinha"}, 2190, 80, "wand of vortex")
shopModule:addBuyableItem({"snakebite rod", "rod", "bastao"}, 2182, 80, "snakebite rod")

shopModule:addSellableItem({"meat", "carne"}, 2666, 2, "meat")
shopModule:addSellableItem({"wolf paw", "pata de lobo"}, 5897, 12, "wolf paw")

npcHandler:addModule(FocusModule:new())
