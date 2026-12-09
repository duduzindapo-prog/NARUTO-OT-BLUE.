-- Hinata Hyuga: Punho Gentil (prototipo de dano fisico).
local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.0, -16, -1.4, -30)

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(45002) ~= 7 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end
spell:name("Punho Gentil")
spell:words("punho gentil")
spell:group("attack")
spell:level(10)
spell:mana(20)
spell:cooldown(14000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
