-- NARUTO OT BLUE: tecnica inicial de Kiba Inuzuka.
-- Storage 45002 identifica o personagem escolhido.
local CHARACTER_STORAGE = 45002
local KIBA_ID = 8

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.0, -18, -1.35, -30)

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(CHARACTER_STORAGE) ~= KIBA_ID then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end

spell:name("Gatsuga")
spell:words("gatsuga")
spell:group("attack")
spell:level(12)
spell:mana(18)
spell:cooldown(12000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
