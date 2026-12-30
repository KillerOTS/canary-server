local threatLogin = CreatureEvent("ThreatLogin")

function threatLogin.onLogin(player)
	player:registerEvent("ThreatOpcode")
	Threat.sendState(player)
	local current = Threat.getCurrentLevel(player)
	if current > 0 or Threat.getUnlockedLevel(player) > 0 then
		player:sendTextMessage(MESSAGE_LOOK, string.format("Your Threat level: %s.", Threat.describe(current)))
	end
	return true
end

threatLogin:register()
