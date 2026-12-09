-- NARUTO OT BLUE - Byakugan (Hinata e Neji)
-- Primeira implementacao: estado temporario com bonus de combate.
-- A percepcao visual especial sera integrada ao cliente em uma fase posterior.
local CONDITION_DURATION = 30 * 1000
local BYAKUGAN_STORAGE = 45002

local condition = Condition(CONDITION_ATTRIBUTES)
condition:setParameter(CONDITION_PARAM_TICKS, CONDITION_DURATION)
condition:setParameter(CONDITION_PARAM_SKILL_FIST, 3)
condition:setParameter(CONDITION_PARAM_SKILL_DISTANCE, 2)

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)
combat:addCondition(condition)

local spell = Spell(SPELL_INSTANT)

function spell.onCastSpell(creature, variant)
    local characterId = creature:getStorageValue(BYAKUGAN_STORAGE)
    if characterId ~= 7 and characterId ~= 11 then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "O Byakugan so pode ser usado por Hinata ou Neji.")
        return false
    end

    return combat:execute(creature, variant)
end

spell:name("Byakugan")
spell:words("byakugan")
spell:group("support")
spell:level(1)
spell:mana(12)
spell:cooldown(30000)
spell:groupCooldown(30000)
spell:isSelfTarget(true)
spell:isAggressive(false)
spell:needLearn(false)
spell:register()
