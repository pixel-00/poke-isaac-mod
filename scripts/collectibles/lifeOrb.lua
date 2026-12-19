local lifeOrb = Isaac.GetItemIdByName("Life Orb")

local lifeOrbMultiplier = 1.3
local DAMAGE_CHANCE = 0.05

function mod:EvaluateCache(player, cacheFlags)
    if (cacheFlags & CacheFlag.CACHE_DAMAGE) == CacheFlag.CACHE_DAMAGE then
        local itemCount = player:GetCollectibleNum(lifeOrb)
        local multiplierToAdd = lifeOrbMultiplier^itemCount

        player.Damage = player.Damage * (multiplierToAdd)
    end
end

function mod:TakeDamage(rng, spawnPosition)
    local function f(player)
        local playerType = player:GetPlayerType()
        local itemCount = player:GetCollectibleNum(lifeOrb)

        if itemCount > 0 and (playerType ~= PlayerType.PLAYER_THELOST and playerType ~= PlayerType.PLAYER_THELOST_B) then
            local collectibleRNG = player:GetCollectibleRNG(lifeOrb)

            for _ = 1, itemCount do
                local x = collectibleRNG:RandomFloat()

                if x < DAMAGE_CHANCE then
                    player:TakeDamage(1, DamageFlag.DAMAGE_NO_PENALTIES | DamageFlag.DAMAGE_RED_HEARTS | DamageFlag.DAMAGE_INVINCIBLE, EntityRef(player), 0)
                end
            end
        end
    end

    mod:DoForAllPlayers(f)
end

mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, mod.EvaluateCache)
mod:AddCallback(ModCallbacks.MC_POST_UPDATE, mod.PostUpdate)
mod:AddCallback(ModCallbacks.MC_PRE_SPAWN_CLEAN_AWARD, mod.TakeDamage)