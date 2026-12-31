-- Brasshaven: every NPC of the steampunk town (map: world/custom/killerots-brasshaven.otbm)

local function createNpc(name, options)
	local npcType = Game.createNpcType(name)
	local keywordHandler = KeywordHandler:new()
	local npcHandler = NpcHandler:new(keywordHandler)
	local npcConfig = {
		name = name,
		description = name,
		health = 100,
		maxHealth = 100,
		walkInterval = 2000,
		walkRadius = 1,
		outfit = options.outfit,
		flags = { floorchange = false, profession = options.profession or "trader" },
		speechBubble = options.bubble or SPEECHBUBBLE_NORMAL,
		voices = { interval = 15000, chance = 40, { text = options.voice } },
		shop = options.shop,
	}

	npcType.onThink = function(npc, interval)
		npcHandler:onThink(npc, interval)
	end
	npcType.onAppear = function(npc, creature)
		npcHandler:onAppear(npc, creature)
	end
	npcType.onDisappear = function(npc, creature)
		npcHandler:onDisappear(npc, creature)
	end
	npcType.onMove = function(npc, creature, fromPosition, toPosition)
		npcHandler:onMove(npc, creature, fromPosition, toPosition)
	end
	npcType.onSay = function(npc, creature, type, message)
		npcHandler:onSay(npc, creature, type, message)
	end
	npcType.onCloseChannel = function(npc, creature)
		npcHandler:onCloseChannel(npc, creature)
	end

	if options.shop then
		npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
			npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
		end
		npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, itemName, totalCost)
			player:sendTextMessage(MESSAGE_TRADE, string.format("Sold %ix %s for %i gold.", amount, itemName, totalCost))
		end
		npcType.onCheckItem = function(npc, player, clientId, subType) end
	end

	for keyword, answer in pairs(options.talk or {}) do
		keywordHandler:addKeyword({ keyword }, StdModule.say, { npcHandler = npcHandler, text = answer })
	end
	if options.onMessage then
		npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, function(npc, creature, type, message)
			local player = Player(creature)
			if not player or not npcHandler:checkInteraction(npc, creature) then
				return false
			end
			return options.onMessage(npc, player, message, npcHandler)
		end)
	end
	if options.greetCallback then
		npcHandler:setCallback(CALLBACK_GREET, options.greetCallback)
	end

	npcHandler:setMessage(MESSAGE_GREET, options.greet)
	npcHandler:setMessage(MESSAGE_FAREWELL, "May your gears never grind, |PLAYERNAME|.")
	npcHandler:setMessage(MESSAGE_WALKAWAY, "Mind the steam on your way out.")
	npcHandler:setMessage(MESSAGE_SENDTRADE, "Have a good look around.")
	npcHandler:addModule(FocusModule:new(), name, true, true, true)
	npcType:register(npcConfig)
end

local function engineer(head, body, legs, feet, female)
	return { lookType = female and 618 or 610, lookHead = head, lookBody = body, lookLegs = legs, lookFeet = feet, lookAddons = 3 }
end

-- Arrows, bolts and quivers (same prices as the archery shop)
createNpc("Barnaby Cogwright", {
	outfit = engineer(115, 114, 95, 114),
	bubble = SPEECHBUBBLE_TRADE,
	voice = "Arrows, bolts, quivers! Straight as a piston rod!",
	greet = "Welcome, |PLAYERNAME|! Ask me for a {trade} if your quiver is getting light.",
	talk = { ["job"] = "I make things that fly in a straight line. Mostly." },
	shop = {
		{ itemName = "arrow", clientId = 3447, buy = 3 },
		{ itemName = "shatterstorm arrow", clientId = 53168, buy = 45 },
		{ itemName = "firestorm arrow", clientId = 53169, buy = 75 },
		{ itemName = "terrastorm arrow", clientId = 53170, buy = 75 },
		{ itemName = "froststorm arrow", clientId = 53171, buy = 75 },
		{ itemName = "thunderstorm arrow", clientId = 53172, buy = 75 },
		{ itemName = "assassin star", clientId = 7368, buy = 100 },
		{ itemName = "blue quiver", clientId = 35848, buy = 400 },
		{ itemName = "bolt", clientId = 3446, buy = 4 },
		{ itemName = "bow", clientId = 3350, buy = 400 },
		{ itemName = "burst arrow", clientId = 3449, buy = 15 },
		{ itemName = "crossbow", clientId = 3349, buy = 500 },
		{ itemName = "crystalline arrow", clientId = 15793, buy = 20 },
		{ itemName = "diamond arrow", clientId = 35901, buy = 130 },
		{ itemName = "drill bolt", clientId = 16142, buy = 12 },
		{ itemName = "earth arrow", clientId = 774, buy = 5 },
		{ itemName = "envenomed arrow", clientId = 16143, buy = 12 },
		{ itemName = "flaming arrow", clientId = 763, buy = 5 },
		{ itemName = "flash arrow", clientId = 761, buy = 5 },
		{ itemName = "infernal bolt", clientId = 6528, buy = 13 },
		{ itemName = "onyx arrow", clientId = 7365, buy = 7 },
		{ itemName = "piercing bolt", clientId = 7363, buy = 5 },
		{ itemName = "power bolt", clientId = 3450, buy = 7 },
		{ itemName = "prismatic bolt", clientId = 16141, buy = 20 },
		{ itemName = "quiver", clientId = 35562, buy = 400 },
		{ itemName = "red quiver", clientId = 35849, buy = 400 },
		{ itemName = "royal spear", clientId = 7378, buy = 15 },
		{ itemName = "shiver arrow", clientId = 762, buy = 5 },
		{ itemName = "sniper arrow", clientId = 7364, buy = 5 },
		{ itemName = "spear", clientId = 3277, buy = 9 },
		{ itemName = "spectral bolt", clientId = 35902, buy = 70 },
		{ itemName = "tarsal arrow", clientId = 14251, buy = 6 },
		{ itemName = "throwing star", clientId = 3287, buy = 42 },
		{ itemName = "vortex bolt", clientId = 14252, buy = 6 },
	},
})

-- Potions, runes, wands and rods
createNpc("Madame Glimmer", {
	outfit = engineer(77, 90, 94, 90, true),
	bubble = SPEECHBUBBLE_TRADE,
	voice = "Bottled lightning, freshly pressurised!",
	greet = "Do not touch the bubbling ones, |PLAYERNAME|. Ask me for a {trade} to see potions, runes, wands and rods.",
	talk = { ["job"] = "Alchemy, with considerably more pressure than usual." },
	shop = {
		{ itemName = "health potion", clientId = 266, buy = 50 },
		{ itemName = "mana potion", clientId = 268, buy = 56 },
		{ itemName = "strong health potion", clientId = 236, buy = 115 },
		{ itemName = "strong mana potion", clientId = 237, buy = 108 },
		{ itemName = "great health potion", clientId = 239, buy = 225 },
		{ itemName = "great mana potion", clientId = 238, buy = 158 },
		{ itemName = "great spirit potion", clientId = 7642, buy = 254 },
		{ itemName = "ultimate health potion", clientId = 7643, buy = 379 },
		{ itemName = "ultimate mana potion", clientId = 23373, buy = 488 },
		{ itemName = "ultimate spirit potion", clientId = 23374, buy = 488 },
		{ itemName = "supreme health potion", clientId = 23375, buy = 650 },
		{ itemName = "avalanche rune", clientId = 3161, buy = 64 },
		{ itemName = "great fireball rune", clientId = 3191, buy = 64 },
		{ itemName = "explosion rune", clientId = 3200, buy = 31 },
		{ itemName = "heavy magic missile rune", clientId = 3198, buy = 12 },
		{ itemName = "destroy field rune", clientId = 3148, buy = 15 },
		{ itemName = "wand of vortex", clientId = 3074, buy = 500 },
		{ itemName = "snakebite rod", clientId = 3066, buy = 500 },
		{ itemName = "empty potion flask", clientId = 283, sell = 5 },
		{ itemName = "empty potion flask", clientId = 284, sell = 5 },
		{ itemName = "empty potion flask", clientId = 285, sell = 5 },
	},
})

-- Food and drink
createNpc("Greta Boiler", {
	outfit = engineer(78, 94, 58, 115, true),
	bubble = SPEECHBUBBLE_TRADE,
	voice = "Glooth steak! Still glowing!",
	greet = "Eat something before you fall down, |PLAYERNAME|. Ask me for a {trade} if you are hungry.",
	talk = {
		["job"] = "I feed people before they go out of the gate. Some even come back for seconds.",
	},
	shop = {
		{ itemName = "meat", clientId = 3577, buy = 5 },
		{ itemName = "ham", clientId = 3582, buy = 8 },
		{ itemName = "bread", clientId = 3600, buy = 4 },
		{ itemName = "cheese", clientId = 3607, buy = 6 },
		{ itemName = "brown mushroom", clientId = 3725, buy = 10 },
	},
})

-- Bank
createNpc("Otto Ledger", {
	outfit = engineer(114, 0, 114, 114),
	profession = "banker",
	bubble = SPEECHBUBBLE_BANKER,
	voice = "Every coin counted twice, by hand and by machine.",
	greet = "Welcome to the First Brass Bank, |PLAYERNAME|! What can I do for you?",
	greetCallback = NpcBankGreetCallback,
	onMessage = function(npc, player, message, npcHandler)
		npc:parseBank(message, npc, player, npcHandler)
		npc:parseGuildBank(message, npc, player, player:getId(), npcHandler)
		npc:parseBankMessages(message, npc, player, npcHandler)
		return true
	end,
})

-- Post
createNpc("Percy Postlewick", {
	outfit = engineer(58, 87, 86, 114),
	bubble = SPEECHBUBBLE_TRADE,
	voice = "Letters and parcels! Now with less steam damage!",
	greet = "Welcome to the post office, |PLAYERNAME|. Ask me for a {trade} if you want to send something. I can also explain the {mail}.",
	talk = {
		["job"] = "I run the post office. The blue mailbox next to the counter is mine, too.",
		["mail"] = "Write the name of the receiver in the first line of a letter, or on a label that you put into a parcel. Then drop it into the blue mailbox next to me.",
	},
	shop = {
		{ itemName = "label", clientId = 3507, buy = 1 },
		{ itemName = "letter", clientId = 3505, buy = 8 },
		{ itemName = "parcel", clientId = 3503, buy = 15 },
	},
})
