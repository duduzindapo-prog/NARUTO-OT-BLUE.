-- NARUTO OT BLUE - Kage Bunshin (primeiro prototipo funcional)
-- Cria ate dois clones temporarios que pertencem ao Naruto.
local CHARACTER_STORAGE = 45002
local NARUTO_ID = 1
local CLONE_NAME = "Clone das Sombras"
local CLONE_LIFETIME = 30000
local MAX_CLONES = 2

local spell = Spell(SPELL_INSTANT)

function spell.onCastSpell(player, variant)
    if player:getStorageValue(CHARACTER_STORAGE) ~= NARUTO_ID then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "A tecnica Kage Bunshin pertence ao Naruto.")
        return false
    end

    local summons = player:getSummons()
    local activeClones = 0
    for _, summon in ipairs(summons) do
        if summon:getName() == CLONE_NAME then
            activeClones = activeClones + 1
        end
    end

    if activeClones >= MAX_CLONES then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Voce ja possui o limite de clones ativos.")
        return false
    end

    local clone = Game.createMonster(CLONE_NAME, player:getPosition(), true, true)
    if not clone then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Nao foi possivel criar o clone neste local.")
        return false
    end

    clone:setDropLoot(false)
    clone:setSkillLoss(false)
    if not clone:setMaster(player) then
        clone:remove()
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Nao foi possivel vincular o clone ao Naruto.")
        return false
    end

    clone:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Kage Bunshin! Seu clone permanecera por 30 segundos.")
    addEvent(function(cloneId)
        local summonedClone = Creature(cloneId)
        if summonedClone then
            summonedClone:getPosition():sendMagicEffect(CONST_ME_POFF)
            summonedClone:remove()
        end
    end, CLONE_LIFETIME, clone:getId())

    return true
end

spell:name("Kage Bunshin")
spell:words("kage bunshin")
spell:group("support")
spell:level(5)
spell:mana(25)
spell:cooldown(20000)
spell:isAggressive(false)
spell:needTarget(false)
spell:register()
