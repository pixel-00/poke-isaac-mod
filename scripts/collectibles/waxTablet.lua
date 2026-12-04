local waxTablet = Isaac.GetItemIdByName("Wax Tablet")

local waxTabletItemPool = false

function mod:UseItem(item, rng, player, useFlags, activeSlot, varData)
    local roomType = Game():GetLevel():GetCurrentRoom():GetType()
    waxTabletItemPool = Game():GetItemPool():GetPoolForRoom(roomType, Game():GetSeeds():GetStartSeed())
    SFXManager():Play(SoundEffect.SOUND_SUPERHOLY)

    return {
        Remove = true,
        ShowAnim = true
    }
end

function mod:EnsureWaxTabletPool(itemPool, decrease, seed)
    if waxTabletItemPool and itemPool ~= waxTabletItemPool then
        return Game():GetItemPool():GetCollectible(waxTabletItemPool, decrease, seed, CollectibleType.COLLECTIBLE_NULL, waxTabletItemPool)
    end
end

function mod:SaveWaxTablet(shouldSave)
    if shouldSave then
        local saveData = mod:GetSaveData()

        local function f(player)
            mod:AddPlayerData(player, "Wax Tablet", waxTabletItemPool, saveData)
        end

        mod:DoForAllPlayers(f) -- although the pool is fixed for all players, it is easier to use the existing framework
        mod:EncodeAndSaveData(saveData)
    end
end

function mod:LoadWaxTablet(continued)
    if continued then
        local function f(player)
            local data = mod:LoadPlayerData(player, "Wax Tablet")

            if not data then
                data = false
            end

            waxTabletItemPool = data
        end

        mod:DoForAllPlayers(f)
    else
        waxTabletItemPool = false
    end
end

mod:AddCallback(ModCallbacks.MC_USE_ITEM, mod.UseItem, waxTablet)
mod:AddCallback(ModCallbacks.MC_PRE_GET_COLLECTIBLE, mod.EnsureWaxTabletPool)
mod:AddCallback(ModCallbacks.MC_PRE_GAME_EXIT, mod.SaveWaxTablet)
mod:AddCallback(ModCallbacks.MC_POST_GAME_STARTED, mod.LoadWaxTablet)