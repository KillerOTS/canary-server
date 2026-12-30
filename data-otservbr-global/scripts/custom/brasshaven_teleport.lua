-- Teleport from the Thais temple to Brasshaven, plus the steam above the town's chimneys.
-- The way back is part of the Brasshaven map (cathedral, north end).

local THAIS_TELEPORT = Position(32371, 32234, 7)
local BRASSHAVEN = Position(30840, 31614, 7)

local CHIMNEYS = {
	Position(30811, 31619, 6),
	Position(30814, 31619, 6),
	Position(30817, 31645, 6),
	Position(30821, 31660, 6),
	Position(30833, 31646, 6),
	Position(30834, 31658, 6),
	Position(30837, 31612, 6),
	Position(30837, 31613, 6),
	Position(30838, 31612, 6),
	Position(30842, 31648, 6),
	Position(30847, 31659, 6),
	Position(30852, 31644, 6),
	Position(30854, 31644, 6),
	Position(30855, 31624, 6),
	Position(30856, 31611, 6),
	Position(30857, 31624, 6),
	Position(30858, 31611, 6),
	Position(30860, 31661, 6),
	Position(30861, 31658, 6),
	Position(30861, 31659, 6),
	Position(30862, 31658, 6),
	Position(30869, 31657, 6),
}

local brasshavenTeleport = GlobalEvent("BrasshavenTeleport")

function brasshavenTeleport.onStartup()
	if not Tile(BRASSHAVEN) then
		logger.warn("[Brasshaven] Map killerots-brasshaven is not loaded, the Thais teleport was not created.")
		return true
	end

	local tile = Tile(THAIS_TELEPORT)
	if not tile or tile:getItemById(1949) then
		return true
	end

	local teleport = Game.createItem(1949, 1, THAIS_TELEPORT)
	if teleport then
		teleport:setDestination(BRASSHAVEN)
		teleport:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, "It smells of hot brass and leads to the steam town of Brasshaven.")
	end
	return true
end

brasshavenTeleport:register()

local brasshavenSteam = GlobalEvent("BrasshavenSteam")

function brasshavenSteam.onThink(interval)
	for _, position in ipairs(CHIMNEYS) do
		position:sendMagicEffect(CONST_ME_POFF)
	end
	return true
end

brasshavenSteam:interval(4000)
brasshavenSteam:register()
