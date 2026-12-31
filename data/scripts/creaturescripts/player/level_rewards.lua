-- KillerOTS level rewards: given once per character when it first reaches the level.
-- Gold goes to the bank, Tibia Coins (not transferable) to the store balance; items go to the backpack, or wait for the next login when there is no room.
local GREATER_GEM_BY_BASE_VOCATION = {
	[VOCATION.BASE_ID.SORCERER] = 44610, -- greater sage gem
	[VOCATION.BASE_ID.DRUID] = 44613, -- greater mystic gem
	[VOCATION.BASE_ID.PALADIN] = 44607, -- greater marksman gem
	[VOCATION.BASE_ID.KNIGHT] = 44604, -- greater guardian gem
	[VOCATION.BASE_ID.MONK] = 49373, -- greater spiritualist gem
}

local REWARDS = {
	{ level = 12, gold = 20 * 100, text = "20 platinum coins" },
	{ level = 20, gold = 2 * 10000, text = "2 crystal coins" },
	{ level = 50, gold = 4 * 10000, text = "4 crystal coins" },
	{ level = 70, gold = 5 * 10000, text = "5 crystal coins" },
	{ level = 100, gold = 10 * 10000, text = "10 crystal coins" },
	{ level = 200, gold = 20 * 10000, text = "20 crystal coins" },
	{ level = 300, tibiaCoins = 50, text = "50 Tibia Coins" },
	{ level = 350, tibiaCoins = 100, text = "100 Tibia Coins" },
	{ level = 450, gem = 5, text = "5 greater gems of your vocation" },
	{ level = 600, tibiaCoins = 250, text = "250 Tibia Coins" },
	{ level = 999, tibiaCoins = 500, text = "500 Tibia Coins" },
}

local function rewardKv(player)
	return player:kv():scoped("level-rewards")
end

local function deliverItems(player, reward)
	if not reward.gem then
		return true
	end
	local gemId = GREATER_GEM_BY_BASE_VOCATION[player:getVocation():getBaseId()]
	if not gemId then
		return true
	end
	local backpack = player:getSlotItem(CONST_SLOT_BACKPACK)
	if not backpack or backpack:getEmptySlots(false) < 1 or player:getFreeCapacity() < ItemType(gemId):getWeight(reward.gem) then
		return false
	end
	return player:addItem(gemId, reward.gem) ~= nil
end

local function grant(player, reward)
	local kv = rewardKv(player)
	local key = "level-" .. reward.level
	local state = kv:get(key)
	if state == "done" then
		return
	end
	if state ~= "pending" and reward.gold then
		player:setBankBalance(player:getBankBalance() + reward.gold)
	end
	if state ~= "pending" and reward.tibiaCoins then
		player:addCoinsBalance(reward.tibiaCoins, true)
	end
	if not deliverItems(player, reward) then
		kv:set(key, "pending")
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("Level %d reward: %s. Make room in your backpack and log in again to receive it.", reward.level, reward.text))
		return
	end
	kv:set(key, "done")
	local where = reward.gold and "deposited in your bank account" or (reward.tibiaCoins and "added to your store balance" or "added to your backpack")
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("Level %d reward: %s %s.", reward.level, reward.text, where))
end

local levelRewards = CreatureEvent("KillerOtsLevelRewards")

function levelRewards.onAdvance(player, skill, oldLevel, newLevel)
	if skill ~= SKILL_LEVEL or newLevel <= oldLevel then
		return true
	end
	for _, reward in ipairs(REWARDS) do
		if oldLevel < reward.level and newLevel >= reward.level then
			grant(player, reward)
		end
	end
	return true
end

levelRewards:register()

local levelRewardsLogin = CreatureEvent("KillerOtsLevelRewardsLogin")

function levelRewardsLogin.onLogin(player)
	player:registerEvent("KillerOtsLevelRewards")
	local kv = rewardKv(player)
	for _, reward in ipairs(REWARDS) do
		if kv:get("level-" .. reward.level) == "pending" then
			grant(player, reward)
		end
	end
	return true
end

levelRewardsLogin:register()
