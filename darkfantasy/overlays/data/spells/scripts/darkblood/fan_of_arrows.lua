local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ARROW)

function onGetFormulaValues(player, level, magicLevel)
    local skill = math.max(player:getSkillLevel(SKILL_DISTANCE), 1)
    local min = (level / 5) + (skill * 0.9) + 8
    local max = (level / 5) + (skill * 1.4) + 14
    return -min, -max
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

function onCastSpell(creature, variant)
    return combat:execute(creature, variant)
end
