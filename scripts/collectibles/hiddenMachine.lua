local hiddenMachine = Isaac.GetItemIdByName("Hidden Machine")

function mod:EvaluateCache(player, cacheFlags)
    if (cacheFlags & CacheFlag.CACHE_FLYING) == CacheFlag.CACHE_FLYING then
        if player:HasCollectible(hiddenMachine) then
            player.CanFly = true
        end
    end
end

function mod:UseItem(item, rng, player, useFlags, activeSlot, varData)
    player:GetEffects():AddCollectibleEffect(CollectibleType.COLLECTIBLE_LEO, false, 1)
    Game():GetLevel():RemoveCurses(LevelCurse.CURSE_OF_DARKNESS)
    SFXManager():Play(SoundEffect.SOUND_POWERUP1)

    if (useFlags & UseFlag.USE_CARBATTERY) == UseFlag.USE_CARBATTERY then
        Game():GetLevel():RemoveCurses(LevelCurse.CURSE_OF_THE_LOST | LevelCurse.CURSE_OF_THE_UNKNOWN | LevelCurse.CURSE_OF_MAZE | LevelCurse.CURSE_OF_BLIND)
    end

    return {ShowAnim = true}
end

mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, mod.EvaluateCache)
mod:AddCallback(ModCallbacks.MC_USE_ITEM, mod.UseItem, hiddenMachine)