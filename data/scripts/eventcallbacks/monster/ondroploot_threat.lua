-- Threat system: extra loot rolls for the corpse owner's Threat level in effect.
-- Reward bosses get their Threat rolls in data/scripts/systems/reward_chest.lua.
local callback = EventCallback("MonsterOnDropLootThreat")

function callback.monsterOnDropLoot(monster, corpse)
	local player = Player(corpse:getCorpseOwner())
	if not player or not player:canReceiveLoot() then
		return
	end
	local mType = monster:getType()
	if not mType then
		return
	end

	local level = Threat.getEffectiveLevel(player)
	if level <= 0 then
		return
	end

	local extra = Threat.getExtraLootRolls(player)
	local rolls = math.floor(extra)
	if math.random() < extra - rolls then
		rolls = rolls + 1
	end

	local existingSuffix = corpse:getAttribute(ITEM_ATTRIBUTE_LOOTMESSAGE_SUFFIX) or ""
	local msgSuffix = string.format("Threat %d", level)
	corpse:setAttribute(ITEM_ATTRIBUTE_LOOTMESSAGE_SUFFIX, string.len(existingSuffix) > 0 and (existingSuffix .. ", " .. msgSuffix) or msgSuffix)

	if rolls <= 0 then
		return
	end

	local lootTable = {}
	for _ = 1, rolls do
		lootTable = mType:generateLootRoll({ factor = 1.0, gut = false }, lootTable, player)
	end
	corpse:addLoot(lootTable)
end

callback:register()
