-- Ino Yamanaka: Shintenshin (prototipo de energia; controle mental real nao implementado).
local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -0.9, -14, -1.3, -25)

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(45002) ~= 5 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end
spell:name("Shintenshin")
spell:words("shintenshin")
spell:group("attack")
spell:level(12)
spell:mana(25)
spell:cooldown(18000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
