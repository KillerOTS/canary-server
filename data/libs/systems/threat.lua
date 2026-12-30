-- Threat: a world difficulty level each player chooses for themselves.
-- Threat changes only monster HP, damage, experience and loot; see docs/systems/threat.md.
-- The chosen level and the multipliers live in C++ (Player::getThreatLevel, Player::getThreatMultiplier),
-- because combat reads them on every hit.

Threat = {
	MIN_LEVEL = 0,
	MAX_LEVEL = 10,
	CHANGE_COOLDOWN_SECONDS = 60,
	KV_SCOPE = "threat",
	-- OTClient extended opcode for the Threat button (modules/game_threat in the client).
	OPCODE = 110,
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
	return Game.getThreatMultiplier(clampLevel(level))
end

function Threat.getLootMultiplier(level)
	return Game.getThreatLootMultiplier(clampLevel(level))
end

-- Level the player chose.
function Threat.getCurrentLevel(player)
	return player:getThreatLevel() or 0
end

-- Level in effect: the highest chosen level in the player's party.
function Threat.getEffectiveLevel(player)
	return player:getEffectiveThreatLevel() or 0
end

function Threat.getUnlockedLevel(player)
	return clampLevel(player:kv():scoped(Threat.KV_SCOPE):get("unlocked") or 0)
end

function Threat.setCurrentLevel(player, level)
	player:setThreatLevel(clampLevel(level))
	Threat.sendState(player)
end

-- Sends "state;<current>;<unlocked>;<effective>;<max>;<inProtectionZone 0|1>;<multiplier 0>,<multiplier 1>,..."
-- to the client's Threat button.
function Threat.sendState(player)
	if not player or not player.sendExtendedOpcode then
		return
	end
	local multipliers = {}
	for level = Threat.MIN_LEVEL, Threat.MAX_LEVEL do
		multipliers[#multipliers + 1] = string.format("%.2f", Threat.getMultiplier(level))
	end
	local tile = Tile(player:getPosition())
	local inProtectionZone = tile and tile:hasFlag(TILESTATE_PROTECTIONZONE) and 1 or 0
	player:sendExtendedOpcode(
		Threat.OPCODE,
		string.format(
			"state;%d;%d;%d;%d;%d;%s",
			Threat.getCurrentLevel(player),
			Threat.getUnlockedLevel(player),
			Threat.getEffectiveLevel(player),
			Threat.MAX_LEVEL,
			inProtectionZone,
			table.concat(multipliers, ",")
		)
	)
end

-- Sets the highest unlocked level; lowers the current level if it is now above it.
function Threat.setUnlockedLevel(player, level)
	level = clampLevel(level)
	player:kv():scoped(Threat.KV_SCOPE):set("unlocked", level)
	if Threat.getCurrentLevel(player) > level then
		Threat.setCurrentLevel(player, level)
	else
		Threat.sendState(player)
	end
end

-- Extra loot rolls (fractional) for the player's Threat level in effect.
function Threat.getExtraLootRolls(player)
	if not player then
		return 0
	end
	return Threat.getLootMultiplier(Threat.getEffectiveLevel(player)) - 1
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
	local message = string.format("Your Threat level is now %s.", Threat.describe(level))
	local effective = Threat.getEffectiveLevel(player)
	if effective ~= level then
		message = message .. string.format(" Your party plays at %s, the highest Threat in the party.", Threat.describe(effective))
	end
	return true, message
end
