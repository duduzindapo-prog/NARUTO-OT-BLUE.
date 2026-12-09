-- NARUTO OT BLUE - Rasengan (Naruto clássico)
-- Protótipo inicial: dano de alvo único; valores serão balanceados em testes.
local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_ENERGYAREA)

local function onGetFormulaValues(player, level, magicLevel)
    local min = (level * 1.4) + (magicLevel * 2.2) + 35
    local max = (level * 1.8) + (magicLevel * 2.8) + 55
    return -min, -max
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(45002) ~= 1 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end

spell:name("Rasengan")
spell:words("rasengan")
spell:group("attack")
spell:level(25)
spell:mana(45)
spell:cooldown(28000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
