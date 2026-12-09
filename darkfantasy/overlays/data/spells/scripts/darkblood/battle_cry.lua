local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
combat:setArea(createCombatArea(AREA_CIRCLE2X2))

function onGetFormulaValues(player, level, magicLevel)
    local skill = math.max(player:getSkillLevel(SKILL_SWORD), player:getSkillLevel(SKILL_AXE), player:getSkillLevel(SKILL_CLUB))
    local min = (level / 5) + (skill * 1.1) + 12
    local max = (level / 5) + (skill * 1.6) + 20
    return -min, -max
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

function onCastSpell(creature, variant)
    return combat:execute(creature, variant)
end
