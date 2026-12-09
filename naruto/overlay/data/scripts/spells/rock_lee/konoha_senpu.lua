-- Rock Lee: Konoha Senpu (prototipo de taijutsu).
local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.0, -17, -1.4, -31)

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(45002) ~= 10 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end
spell:name("Konoha Senpu")
spell:words("konoha senpu")
spell:group("attack")
spell:level(1)
spell:mana(0)
spell:cooldown(8000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
