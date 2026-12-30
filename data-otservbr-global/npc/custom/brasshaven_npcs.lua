-- Brasshaven: every NPC of the steampunk town (map: world/custom/killerots-brasshaven.otbm)

local HOUSE_LEVEL = 100
local HOUSES = {
	["piston row 1"] = 5001,
	["piston row 2"] = 5002,
	["gearwheel cottage"] = 5003,
	["copperpipe lodge"] = 5004,
	["steamwhistle nook"] = 5005,
	["clockmaker residence"] = 5006,
}
-- 1000 gold for every square metre; build.py prints a problem when these differ from the map
local HOUSE_PRICES = { [5001] = 49000, [5002] = 64000, [5003] = 80000, [5004] = 64000, [5005] = 72000, [5006] = 49000 }
local HOUSE_LIST = "{Piston Row 1}, {Piston Row 2}, {Gearwheel Cottage}, {Copperpipe Lodge}, {Steamwhistle Nook} and {Clockmaker Residence}"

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

-- Temple: healing
createNpc("Archon Vapora", {
	outfit = engineer(0, 79, 97, 116, true),
	profession = "normal",
	voice = "The Great Engine breathes for all of us.",
	greet = "Welcome to Brasshaven, |PLAYERNAME|. I can {heal} the wounded. The blue forcefield behind me leads back to {Thais}.",
	talk = {
		["thais"] = "Step into the forcefield at the north end of the cathedral and you will stand in the temple of Thais.",
		["brasshaven"] = "A town built on glooth, brass and stubbornness. Ask Professor Quillcog in the powerhouse about its history.",
		["job"] = "I keep the pressure of the Great Engine steady, and the people alive.",
	},
	onMessage = function(npc, player, message, npcHandler)
		if not MsgContains(message, "heal") then
			return true
		end
		if player:getHealth() >= player:getMaxHealth() * 0.4 then
			npcHandler:say("You are running just fine. Come back when something is really broken.", npc, player)
			return true
		end
		player:addHealth(math.floor(player:getMaxHealth() * 0.4) - player:getHealth())
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
		npcHandler:say("There. A few new valves and you are as good as new.", npc, player)
		return true
	end,
})

-- Weapons, armour and tools
createNpc("Barnaby Cogwright", {
	outfit = engineer(115, 114, 95, 114),
	bubble = SPEECHBUBBLE_TRADE,
	voice = "Fresh from the forge! Mind the sparks!",
	greet = "Mind the sparks, |PLAYERNAME|! Ask me for a {trade} if you need weapons, armour or tools.",
	talk = { ["job"] = "I hammer things until they are weapons." },
	shop = {
		{ itemName = "axe", clientId = 3274, buy = 20, sell = 7 },
		{ itemName = "battle axe", clientId = 3266, buy = 235, sell = 80 },
		{ itemName = "sword", clientId = 3264, buy = 85, sell = 25 },
		{ itemName = "spike sword", clientId = 3271, buy = 8000, sell = 240 },
		{ itemName = "two handed sword", clientId = 3265, buy = 950, sell = 450 },
		{ itemName = "brass helmet", clientId = 3354, buy = 120, sell = 30 },
		{ itemName = "steel helmet", clientId = 3351, buy = 580, sell = 293 },
		{ itemName = "plate armor", clientId = 3357, buy = 1200, sell = 400 },
		{ itemName = "brass shield", clientId = 3411, buy = 65, sell = 25 },
		{ itemName = "steel shield", clientId = 3409, buy = 240, sell = 80 },
		{ itemName = "dwarven shield", clientId = 3425, buy = 500, sell = 100 },
		{ itemName = "rope", clientId = 3003, buy = 50, sell = 15 },
		{ itemName = "shovel", clientId = 3457, buy = 50, sell = 8 },
		{ itemName = "pick", clientId = 3456, buy = 50, sell = 15 },
		{ itemName = "machete", clientId = 3308, buy = 35, sell = 6 },
		{ itemName = "torch", clientId = 2920, buy = 2 },
		{ itemName = "backpack", clientId = 2854, buy = 20 },
		{ itemName = "arrow", clientId = 3447, buy = 3 },
		{ itemName = "bolt", clientId = 3446, buy = 4 },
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

-- Loot buyer (same price list as The Lootmonger)
createNpc("Silas Rivet", {
	outfit = engineer(95, 121, 120, 115),
	bubble = SPEECHBUBBLE_TRADE,
	voice = "Scrap is just treasure nobody has bolted together yet!",
	greet = "Got salvage, |PLAYERNAME|? Say {trade} and dump it on the counter.",
	talk = { ["job"] = "I buy whatever you pull out of the yards, gears and golems included." },
	shop = LootShopConfig,
})

-- Food and drink
createNpc("Greta Boiler", {
	outfit = engineer(78, 94, 58, 115, true),
	bubble = SPEECHBUBBLE_TRADE,
	voice = "Glooth steak! Still glowing!",
	greet = "Sit down before you fall down, |PLAYERNAME|. Ask me for a {trade} if you are hungry.",
	talk = {
		["job"] = "I run the Leaky Boiler. The name is a warning.",
		["yards"] = "Damaged golems wander just outside the gate. Cross the canal and they are not damaged any more.",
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

-- Houses. The client's house auction only knows official towns, so Brasshaven sells its own.
local chosenHouse = {}
createNpc("Cornelius Deeds", {
	outfit = engineer(19, 86, 87, 95),
	voice = "Six fine homes, one careful previous owner. Well, five careful ones.",
	greet = "Good day, |PLAYERNAME|. Are you looking for a {house}?",
	talk = { ["job"] = "I sell {house}s. Discreetly, legally and with working plumbing." },
	onMessage = function(npc, player, message, npcHandler)
		local playerId = player:getId()
		local text = message:lower()

		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:setTopic(playerId, 0)
			local house = House(chosenHouse[playerId] or 0)
			local price = HOUSE_PRICES[chosenHouse[playerId]]
			chosenHouse[playerId] = nil
			if not MsgContains(text, "yes") or not house then
				npcHandler:say("Another time, then.", npc, player)
			elseif house:getOwnerGuid() > 0 then
				npcHandler:say("I am afraid somebody else has just signed for that one.", npc, player)
			elseif player:getHouse() then
				npcHandler:say("You already own a house. One per customer, please.", npc, player)
			elseif not player:removeMoneyBank(price) then
				npcHandler:say("You do not have enough gold for that, neither with you nor in the bank.", npc, player)
			else
				house:setHouseOwner(player:getGuid())
				npcHandler:say("Congratulations! The deed is yours, and so is the door on the south side.", npc, player)
			end
			return true
		end

		for name, houseId in pairs(HOUSES) do
			if text:find(name, 1, true) then
				local house = House(houseId)
				-- Without house data (exit position 0) guests could not be kicked, so do not sell yet.
				-- See brasshaven/README.md, "Houses need a one-line engine fix".
				if not house or house:getExitPosition().x == 0 then
					npcHandler:say("That one is still under construction. The paperwork should be ready soon.", npc, player)
				elseif house:getOwnerGuid() > 0 then
					npcHandler:say("That one is already taken.", npc, player)
				elseif player:getLevel() < HOUSE_LEVEL then
					npcHandler:say("I only sell to citizens of level " .. HOUSE_LEVEL .. " or higher.", npc, player)
				else
					chosenHouse[playerId] = houseId
					npcHandler:setTopic(playerId, 1)
					npcHandler:say("An excellent choice. That will be " .. HOUSE_PRICES[houseId] .. " gold, with no rent. Do we have a deal, {yes} or no?", npc, player)
				end
				return true
			end
		end

		if MsgContains(text, "house") then
			npcHandler:say("All six stand in the southern quarter: " .. HOUSE_LIST .. ". They cost between 49000 and 80000 gold, depending on the size. Which one would you like?", npc, player)
		end
		return true
	end,
})

-- Guide and lore
createNpc("Professor Quillcog", {
	outfit = engineer(0, 113, 114, 95),
	profession = "normal",
	voice = "Pressure nominal. Mostly.",
	greet = "Ah, |PLAYERNAME|! Careful, that lever is live. Ask me about the {town}, the {yards}, the {foundry} or the {underworks}.",
	talk = {
		["town"] = "Depot in the west, cathedral in the north, shops and bank in the north-east, pub in the south-west, houses all over the south. Follow the crooked tramway and it takes you out of the east gate.",
		["yards"] = "The Rusted Yards begin at the gate. Damaged golems roam this side of the canal, working ones and rustheaps the far side.",
		["foundry"] = "Follow the rails east. Glooth golems, metal gargoyles and walkers still run the night shift there. They have run it for forty years.",
		["underworks"] = "Two stairways inside the foundry lead down. My war golems are there. I would like to say I left them there on purpose.",
		["golem"] = "They were built to serve. Then somebody replaced the oil with glooth.",
	},
})
