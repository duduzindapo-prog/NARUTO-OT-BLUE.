-- NARUTO OT BLUE - Sharingan (Sasuke / cla Uchiha)
-- Primeira implementacao: bonus temporario de combate.
-- A leitura visual de movimentos e efeitos especiais dependem do cliente.
local DURATION = 25 * 1000
local CHARACTER_STORAGE = 45002
local CLAN_STORAGE = 45001
local SASUKE_ID = 2
local UCHIHA_ID = 2

local condition = Condition(CONDITION_ATTRIBUTES)
condition:setParameter(CONDITION_PARAM_TICKS, DURATION)
condition:setParameter(CONDITION_PARAM_SKILL_FIST, 2)
condition:setParameter(CONDITION_PARAM_SKILL_DISTANCE, 3)

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_RED)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)
combat:addCondition(condition)

local spell = Spell(SPELL_INSTANT)

function spell.onCastSpell(creature, variant)
    if creature:getStorageValue(CHARACTER_STORAGE) ~= SASUKE_ID then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Nesta versao, o Sharingan esta disponivel para Sasuke.")
        return false
    end

    if creature:getStorageValue(CLAN_STORAGE) ~= UCHIHA_ID then
        creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "O Sharingan exige pertencer ao cla Uchiha.")
        return false
    end

    return combat:execute(creature, variant)
end

spell:name("Sharingan")
spell:words("sharingan")
spell:group("support")
spell:level(1)
spell:mana(15)
spell:cooldown(35000)
spell:groupCooldown(35000)
spell:isSelfTarget(true)
spell:isAggressive(false)
spell:needLearn(false)
spell:register()
