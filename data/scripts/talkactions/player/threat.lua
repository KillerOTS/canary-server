local threat = TalkAction("!threat")

function threat.onSay(player, words, param)
	param = param:trim()
	if param == "" then
		local current = Threat.getCurrentLevel(player)
		local unlocked = Threat.getUnlockedLevel(player)
		local message = string.format("Your Threat level: %s. Highest unlocked: %d.", Threat.describe(current), unlocked)
		local effective = Threat.getEffectiveLevel(player)
		if effective ~= current then
			message = message .. string.format(" Your party plays at %s, the highest Threat in the party.", Threat.describe(effective))
		end
		player:sendTextMessage(MESSAGE_LOOK, message .. " Use !threat <level> in a protection zone to change it.")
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
