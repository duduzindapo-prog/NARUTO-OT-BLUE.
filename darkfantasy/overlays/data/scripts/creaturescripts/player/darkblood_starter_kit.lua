-- DARKBLOOD: one-time starter equipment based on the player's vocation.
local event = CreatureEvent("DarkbloodStarterKit")
local STORAGE_STARTER_KIT = 91010

local kits = {
    [4] = { -- Knight
        {2382, 1}, -- club
        {2512, 1}, -- wooden shield
        {2467, 1}, -- leather armor
        {2649, 1}, -- leather legs
        {2461, 1}  -- leather helmet
    },
    [1] = { -- Sorcerer
        {2190, 1}, -- wand of vortex
        {2175, 1}, -- spellbook
        {2467, 1},
        {2649, 1},
        {2461, 1}
    },
    [3] = { -- Paladin
        {2456, 1}, -- bow
        {2544, 50}, -- arrows
        {2467, 1},
        {2649, 1},
        {2461, 1}
    },
    [2] = { -- Druid
        {2182, 1}, -- snakebite rod
        {2175, 1}, -- spellbook
        {2467, 1},
        {2649, 1},
        {2461, 1}
    }
}

function event.onLogin(player)
    if player:getStorageValue(STORAGE_STARTER_KIT) == 1 then
        return true
    end

    local vocationId = player:getVocation():getId()
    local kit = kits[vocationId]
    if not kit then
        return true
    end

    for _, entry in ipairs(kit) do
        player:addItem(entry[1], entry[2])
    end

    player:setStorageValue(STORAGE_STARTER_KIT, 1)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
        "Seu equipamento inicial de vocacao foi entregue. Use !darkblood para consultar seu caminho.")
    return true
end

event:register()
