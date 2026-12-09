-- Shino Aburame: Enxame Kikaichu (prototipo de dano de energia).
local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_EARTHDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_SMALLPLANTS)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -0.9, -15, -1.3, -27)

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(45002) ~= 9 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end
spell:name("Enxame Kikaichu")
spell:words("kikaichu")
spell:group("attack")
spell:level(1)
spell:mana(18)
spell:cooldown(13000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
