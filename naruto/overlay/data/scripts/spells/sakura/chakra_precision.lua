-- Sakura Haruno: Controle de Chakra / golpe preciso (prototipo).
local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.0, -12, -1.4, -24)

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(45002) ~= 3 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end
spell:name("Golpe de Chakra")
spell:words("golpe chakra")
spell:group("attack")
spell:level(1)
spell:mana(12)
spell:cooldown(9000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
