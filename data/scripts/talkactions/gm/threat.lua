-- /threat <player>, <unlocked level>: sets the highest Threat level a player may choose (for testing until Threat Trials exist).
local threatUnlock = TalkAction("/threat")

function threatUnlock.onSay(player, words, param)
	logCommand(player, words, param)

	local params = param:split(",")
	local targetName = params[1] and params[1]:trim() or ""
	local level = params[2] and tonumber(params[2]:trim())
	if targetName == "" or not Threat.isValidLevel(level) then
		player:sendCancelMessage(string.format("Usage: /threat <player>, <level %d-%d>", Threat.MIN_LEVEL, Threat.MAX_LEVEL))
		return true
	end

	local target = Player(targetName)
	if not target then
		player:sendCancelMessage("A player with that name is not online.")
		return true
	end

	Threat.setUnlockedLevel(target, level)
	player:sendTextMessage(MESSAGE_LOOK, string.format("%s can now choose Threat up to %d (current: %s).", target:getName(), level, Threat.describe(Threat.getCurrentLevel(target))))
	if target ~= player then
		target:sendTextMessage(MESSAGE_LOOK, string.format("You can now choose Threat up to level %d. Use !threat <level> in a protection zone.", level))
	end
	return true
end

threatUnlock:separator(" ")
threatUnlock:groupType("gamemaster")
threatUnlock:register()
