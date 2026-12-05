local luckyStar = Isaac.GetItemIdByName("Lucky Star")

function mod:LuckyUpgrade(pickup, collider, _)
    local player = collider:ToPlayer()

    if player and player:HasCollectible(luckyStar) and pickup.Variant == PickupVariant.PICKUP_COIN then
        local rng = player:GetCollectibleRNG(luckyStar)
        local x = rng:RandomFloat()
        local chance = math.min(math.log(1 + (player.Luck / 10)) / 5, 0.5)

        if x < chance then
            if pickup.SubType == CoinSubType.COIN_PENNY then
                Game():Spawn(EntityType.ENTITY_PICKUP, PickupVariant.PICKUP_COIN, player.Position, RandomVector(), nil, CoinSubType.COIN_LUCKYPENNY, rng:GetSeed())
            elseif pickup.SubType == CoinSubType.COIN_DOUBLEPACK then
                Game():Spawn(EntityType.ENTITY_PICKUP, PickupVariant.PICKUP_COIN, player.Position, RandomVector(), nil, CoinSubType.COIN_LUCKYPENNY, rng:GetSeed())
                if x < chance^2 then
                    Game():Spawn(EntityType.ENTITY_PICKUP, PickupVariant.PICKUP_COIN, player.Position, RandomVector(), nil, CoinSubType.COIN_LUCKYPENNY, rng:GetSeed())
                end
            end
        end
    end
end

function mod:GiveInitialLuckyPenny(player)
    local queued = player.QueuedItem
    local data = player:GetData()
    if queued.Item and queued.Item:IsCollectible() and queued.Item.ID == luckyStar and not queued.Touched then
        data.NUM_LUCKY_STAR = player:GetCollectibleNum(luckyStar)
    end
    if data.NUM_LUCKY_STAR and data.NUM_LUCKY_STAR < player:GetCollectibleNum(luckyStar) then
        Game():Spawn(EntityType.ENTITY_PICKUP, PickupVariant.PICKUP_COIN, Game():GetRoom():FindFreePickupSpawnPosition(player.Position), Vector(0, 0), nil, CoinSubType.COIN_LUCKYPENNY, player:GetCollectibleRNG(luckyStar):GetSeed())
        data.NUM_LUCKY_STAR = nil
    end
end

mod:AddCallback(ModCallbacks.MC_PRE_PICKUP_COLLISION, mod.LuckyUpgrade)
mod:AddCallback(ModCallbacks.MC_POST_PEFFECT_UPDATE, mod.GiveInitialLuckyPenny)