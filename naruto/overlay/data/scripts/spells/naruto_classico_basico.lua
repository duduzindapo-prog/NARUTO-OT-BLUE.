-- NARUTO OT BLUE - tecnicas iniciais do Naruto clássico
-- Protótipos de combate. O acesso por personagem/clã será integrado depois.

local function registerPhysicalTechnique(config)
    local combat = Combat()
    combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
    combat:setParameter(COMBAT_PARAM_EFFECT, config.effect)

    local function onGetFormulaValues(player, level, magicLevel)
        local min = (level * config.levelMin) + config.baseMin
        local max = (level * config.levelMax) + config.baseMax
        return -min, -max
    end

    combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

    local spell = Spell(SPELL_INSTANT)
    function spell.onCastSpell(creature, variant)
        return combat:execute(creature, variant)
    end

    spell:name(config.name)
    spell:words(config.words)
    spell:group("attack")
    spell:level(config.level)
    spell:mana(config.mana)
    spell:cooldown(config.cooldown)
    spell:needTarget(true)
    spell:isAggressive(true)
    spell:register()
end

registerPhysicalTechnique({
    name = "Gatsuga",
    words = "gatsuga",
    effect = CONST_ME_HITAREA,
    level = 8,
    mana = 18,
    cooldown = 12000,
    levelMin = 1.0,
    levelMax = 1.35,
    baseMin = 18,
    baseMax = 30
})

registerPhysicalTechnique({
    name = "Baika no Jutsu",
    words = "baika",
    effect = CONST_ME_GROUNDSHAKER,
    level = 6,
    mana = 16,
    cooldown = 14000,
    levelMin = 0.9,
    levelMax = 1.25,
    baseMin = 16,
    baseMax = 27
})

registerPhysicalTechnique({
    name = "Konoha Senpu",
    words = "konoha senpu",
    effect = CONST_ME_HITAREA,
    level = 4,
    mana = 10,
    cooldown = 8000,
    levelMin = 0.8,
    levelMax = 1.1,
    baseMin = 12,
    baseMax = 22
})
