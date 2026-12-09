local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)

function onGetFormulaValues(player, level, magicLevel)
    local min = (level / 5) + (player:getSkillLevel(SKILL_SWORD) * 1.1) + 8
    local max = (level / 5) + (player:getSkillLevel(SKILL_SWORD) * 1.7) + 14
    return -min, -max
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

function onCastSpell(creature, variant)
    return combat:execute(creature, variant)
end
