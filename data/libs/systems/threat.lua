-- Threat: a world difficulty level each player chooses for themselves.
-- Threat changes only monster HP, damage, experience and loot; see docs/systems/threat.md.

Threat = {
	MIN_LEVEL = 0,
	MAX_LEVEL = 10,
	CHANGE_COOLDOWN_SECONDS = 60,
	KV_SCOPE = "threat",

	-- One multiplier per level, shared by HP, damage, experience and loot for now.
	-- Split into separate tables here if balancing needs different curves.
	multipliers = {
		[0] = 1.00,
		[1] = 1.10,
		[2] = 1.20,
		[3] = 1.35,
		[4] = 1.50,
		[5] = 1.75,
		[6] = 2.00,
		[7] = 2.40,
		[8] = 2.90,
		[9] = 3.50,
		[10] = 4.25,
	},
}

local function clampLevel(level)
	level = math.floor(tonumber(level) or 0)
	return math.max(Threat.MIN_LEVEL, math.min(Threat.MAX_LEVEL, level))
end

function Threat.isValidLevel(level)
	local number = tonumber(level)
	return number ~= nil and number == math.floor(number) and number >= Threat.MIN_LEVEL and number <= Threat.MAX_LEVEL
end

function Threat.getMultiplier(level)
	return Threat.multipliers[clampLevel(level)] or 1.0
end

function Threat.getCurrentLevel(player)
	return clampLevel(player:kv():scoped(Threat.KV_SCOPE):get("current") or 0)
end

function Threat.getUnlockedLevel(player)
	return clampLevel(player:kv():scoped(Threat.KV_SCOPE):get("unlocked") or 0)
end

function Threat.setCurrentLevel(player, level)
	player:kv():scoped(Threat.KV_SCOPE):set("current", clampLevel(level))
end

-- Sets the highest unlocked level; lowers the current level if it is now above it.
function Threat.setUnlockedLevel(player, level)
	level = clampLevel(level)
	player:kv():scoped(Threat.KV_SCOPE):set("unlocked", level)
	if Threat.getCurrentLevel(player) > level then
		Threat.setCurrentLevel(player, level)
	end
end

function Threat.describe(level)
	return string.format("Threat %d (x%.2f)", clampLevel(level), Threat.getMultiplier(level))
end

-- Returns true, or false and the reason the player cannot change Threat right now.
function Threat.canChangeLevel(player)
	local tile = Tile(player:getPosition())
	if not tile or not tile:hasFlag(TILESTATE_PROTECTIONZONE) then
		return false, "You can only change your Threat level in a protection zone."
	end
	if player:getCondition(CONDITION_INFIGHT, CONDITIONID_DEFAULT) then
		return false, "You cannot change your Threat level while in combat."
	end
	local cooldown = player:getExhaustion("threat-change")
	if cooldown > 0 then
		return false, string.format("You can change your Threat level again in %d seconds.", cooldown)
	end
	return true
end

-- Changes the player's current level after all checks; returns true or false and a message.
function Threat.changeLevel(player, level)
	if not Threat.isValidLevel(level) then
		return false, string.format("Threat level must be a whole number from %d to %d.", Threat.MIN_LEVEL, Threat.MAX_LEVEL)
	end
	level = clampLevel(level)
	local unlocked = Threat.getUnlockedLevel(player)
	if level > unlocked then
		return false, string.format("You have not unlocked Threat %d yet. Your highest unlocked level is %d.", level, unlocked)
	end
	if level == Threat.getCurrentLevel(player) then
		return false, string.format("Your Threat level is already %d.", level)
	end
	local allowed, reason = Threat.canChangeLevel(player)
	if not allowed then
		return false, reason
	end
	Threat.setCurrentLevel(player, level)
	player:setExhaustion("threat-change", Threat.CHANGE_COOLDOWN_SECONDS)
	return true, string.format("Your Threat level is now %s.", Threat.describe(level))
end
