-- KillerOTS forge options sent by the client's Exaltation Forge window (extended opcode 111):
--   "request"            -> reply with the current options
--   "backpack;<0|1>"     -> put forge results straight in the backpack (1) or in an exaltation chest (0)
-- Server reply: "state;<backpack 0|1>". Player::unpackForgeResultChest reads the same KV key.
local FORGE_OPTIONS_OPCODE = 111

local function sendForgeOptions(player)
	local value = player:kv():scoped("forge"):get("result-to-backpack") or 0
	player:sendExtendedOpcode(FORGE_OPTIONS_OPCODE, string.format("state;%d", value ~= 0 and 1 or 0))
end

local forgeOptions = CreatureEvent("ForgeOptionsOpcode")

function forgeOptions.onExtendedOpcode(player, opcode, buffer)
	if opcode ~= FORGE_OPTIONS_OPCODE then
		return
	end

	local backpack = buffer:match("^backpack;([01])$")
	if backpack then
		player:kv():scoped("forge"):set("result-to-backpack", tonumber(backpack))
	end
	sendForgeOptions(player)
end

forgeOptions:register()

local forgeOptionsLogin = CreatureEvent("ForgeOptionsLogin")

function forgeOptionsLogin.onLogin(player)
	player:registerEvent("ForgeOptionsOpcode")
	sendForgeOptions(player)
	return true
end

forgeOptionsLogin:register()
