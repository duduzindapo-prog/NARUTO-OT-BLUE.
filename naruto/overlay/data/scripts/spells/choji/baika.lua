-- Choji Akimichi: Baika no Jutsu (prototipo ofensivo).
local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_GROUNDSHAKER)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.2, -20, -1.6, -36)

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(45002) ~= 6 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end
spell:name("Baika no Jutsu")
spell:words("baika")
spell:group("attack")
spell:level(12)
spell:mana(28)
spell:cooldown(17000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
