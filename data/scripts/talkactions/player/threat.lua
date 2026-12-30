local threat = TalkAction("!threat")

function threat.onSay(player, words, param)
	param = param:trim()
	if param == "" then
		local current = Threat.getCurrentLevel(player)
		local unlocked = Threat.getUnlockedLevel(player)
		player:sendTextMessage(MESSAGE_LOOK, string.format("Your Threat level: %s. Highest unlocked: %d. Use !threat <level> in a protection zone to change it.", Threat.describe(current), unlocked))
		return true
	end

	local changed, message = Threat.changeLevel(player, tonumber(param))
	if changed then
		player:sendTextMessage(MESSAGE_LOOK, message)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
	else
		player:sendCancelMessage(message)
	end
	return true
end

threat:separator(" ")
threat:groupType("normal")
threat:register()
