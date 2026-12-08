local technicalRecord = Isaac.GetItemIdByName("Technical Record")
local bubbleBeam = Isaac.GetItemIdByName("Bubble Beam")
local looseFeathers = Isaac.GetItemIdByName("Loose Feathers")

local TR_POOL = {
    CollectibleType.COLLECTIBLE_SPOON_BENDER,
    CollectibleType.COLLECTIBLE_FIRE_MIND,
    CollectibleType.COLLECTIBLE_APPLE,
    CollectibleType.COLLECTIBLE_JACOBS_LADDER,
    CollectibleType.COLLECTIBLE_URANUS,
    CollectibleType.COLLECTIBLE_TERRA,
    CollectibleType.COLLECTIBLE_PARASITOID,
    CollectibleType.COLLECTIBLE_HOLY_LIGHT,
    CollectibleType.COLLECTIBLE_KNOCKOUT_DROPS,
    CollectibleType.COLLECTIBLE_DARK_MATTER,
    CollectibleType.COLLECTIBLE_DEATHS_TOUCH,--
    CollectibleType.COLLECTIBLE_SCORPIO,
    CollectibleType.COLLECTIBLE_8_INCH_NAILS,
    CollectibleType.COLLECTIBLE_POLYPHEMUS,
    CollectibleType.COLLECTIBLE_COMPOUND_FRACTURE,--
    CollectibleType.COLLECTIBLE_BRIMSTONE,
    bubbleBeam,
    looseFeathers,
}

local STACKABLE_POOL = {
    CollectibleType.COLLECTIBLE_DARK_MATTER,
    CollectibleType.COLLECTIBLE_DEATHS_TOUCH,
    CollectibleType.COLLECTIBLE_8_INCH_NAILS,
    CollectibleType.COLLECTIBLE_POLYPHEMUS,
    CollectibleType.COLLECTIBLE_COMPOUND_FRACTURE,
    CollectibleType.COLLECTIBLE_BRIMSTONE,
    bubbleBeam,
    looseFeathers,
}

local function TRPool(player)
    local trPool = {}

    for _, collectible in ipairs(TR_POOL) do
        if not player:HasCollectible(collectible) and Isaac.GetItemConfig():GetCollectible(collectible):IsAvailable() then
            table.insert(trPool, collectible)
        end
    end

    if #trPool == 0 then
        for _, collectible in ipairs(STACKABLE_POOL) do
            if Isaac.GetItemConfig():GetCollectible(collectible):IsAvailable() then
                table.insert(trPool, collectible)
            end
        end
    end

    return trPool
end

function mod:UseTechnicalRecord(item, rng, player, useFlags, activeSlot, varData)
    if (useFlags & UseFlag.USE_CARBATTERY) == UseFlag.USE_CARBATTERY then
        return false
    end

    local hud = Game():GetHUD()
    local trPool = TRPool(player)
    local collectible = trPool[rng:RandomInt(#trPool) + 1]

    player:AddCollectible(collectible, 0, true, 0, nil, ItemPoolType.POOL_NULL)
    hud:ShowItemText(player, Isaac.GetItemConfig():GetCollectible(collectible), true)
    SFXManager():Play(SoundEffect.SOUND_POWERUP1)

    return {
        Remove = true,
        ShowAnim = true
    }
end

mod:AddCallback(ModCallbacks.MC_USE_ITEM, mod.UseTechnicalRecord, technicalRecord)