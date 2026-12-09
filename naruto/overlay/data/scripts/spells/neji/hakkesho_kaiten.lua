-- Neji Hyuga: Hakkesho Kaiten (prototipo ofensivo; defesa em area sera integrada depois).
local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_GROUNDSHAKER)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.1, -18, -1.5, -32)

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(45002) ~= 11 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end
spell:name("Hakkesho Kaiten")
spell:words("hakkesho kaiten")
spell:group("attack")
spell:level(18)
spell:mana(32)
spell:cooldown(20000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
