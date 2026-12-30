-- Requests from the client's Threat button (modules/game_threat):
--   "request"       -> reply with the current state
--   "set;<level>"   -> change the Threat level with the same rules as !threat
local threatOpcode = CreatureEvent("ThreatOpcode")

function threatOpcode.onExtendedOpcode(player, opcode, buffer)
	if opcode ~= Threat.OPCODE then
		return
	end

	if buffer == "request" then
		Threat.sendState(player)
		return
	end

	local level = buffer:match("^set;(%-?%d+)$")
	if not level then
		return
	end

	local changed, message = Threat.changeLevel(player, tonumber(level))
	if changed then
		player:sendTextMessage(MESSAGE_LOOK, message)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
	else
		player:sendCancelMessage(message)
		Threat.sendState(player)
	end
end

threatOpcode:register()