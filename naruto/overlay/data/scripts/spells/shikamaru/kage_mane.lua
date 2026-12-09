-- Shikamaru Nara: Kage Mane (prototipo de dano; imobilizacao sera integrada depois).
local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_ENERGYAREA)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.0, -15, -1.5, -28)

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(45002) ~= 4 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end
spell:name("Kage Mane")
spell:words("kage mane")
spell:group("attack")
spell:level(10)
spell:mana(22)
spell:cooldown(16000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
