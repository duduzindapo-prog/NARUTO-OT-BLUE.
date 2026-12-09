-- NARUTO OT BLUE - Katon: Gōkakyū no Jutsu (Naruto clássico)
-- Protótipo inicial: técnica de fogo contra um alvo.
local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_FIREDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_FIREAREA)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_FIRE)

local function onGetFormulaValues(player, level, magicLevel)
    local min = (level * 1.1) + (magicLevel * 2.0) + 25
    local max = (level * 1.5) + (magicLevel * 2.5) + 40
    return -min, -max
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

local spell = Spell(SPELL_INSTANT)
function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(45002) ~= 2 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Esta tecnica pertence a outro personagem.")
        return false
    end
    return combat:execute(creature, variant)
end

spell:name("Katon: Gōkakyū no Jutsu")
spell:words("gokakyu")
spell:group("attack")
spell:level(1)
spell:mana(16)
spell:cooldown(10000)
spell:needTarget(true)
spell:isAggressive(true)
spell:register()
