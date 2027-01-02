local mType = Game.createMonsterType("Rust Hound")
local monster = {}

monster.description = "a rust hound"
monster.experience = 21900
monster.outfit = {
	lookType = 65533,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0,
}

monster.raceId = 9002
monster.Bestiary = {
	class = "Construct",
	race = BESTY_RACE_CONSTRUCT,
	toKill = 2500,
	FirstUnlock = 100,
	SecondUnlock = 1000,
	CharmsPoints = 50,
	Stars = 4,
	Occurrence = 0,
	Locations = "Brasshaven, the foundry hunting ground.",
}

monster.health = 25900
monster.maxHealth = 25900
monster.race = "energy"
monster.corpse = 65532
monster.speed = 240
monster.manaCost = 0

monster.changeTarget = {
	interval = 4000,
	chance = 10,
}

monster.strategiesTarget = {
	nearest = 70,
	health = 10,
	damage = 10,
	random = 10,
}

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	convinceable = false,
	pushable = false,
	rewardBoss = false,
	illusionable = false,
	canPushItems = true,
	canPushCreatures = true,
	staticAttackChance = 90,
	targetDistance = 1,
	runHealth = 0,
	healthHidden = false,
	isBlockable = false,
	canWalkOnEnergy = true,
	canWalkOnFire = true,
	canWalkOnPoison = true,
}

monster.light = {
	level = 3,
	color = 180,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "*grrrind*", yell = false },
	{ text = "*screech*", yell = false },
	{ text = "Krrr-krrr!", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 12500, maxCount = 1 }, -- crystal coin
	{ id = 21193, chance = 14500, maxCount = 1 }, -- metal jaw
	{ id = 21755, chance = 12000, maxCount = 2 }, -- bronze gear wheel
	{ id = 3030, chance = 12500, maxCount = 3 }, -- small ruby
	{ id = 3039, chance = 8000, maxCount = 1 }, -- red gem
	{ id = 5892, chance = 9000, maxCount = 1 }, -- huge chunk of crude iron
	{ id = 7643, chance = 9500, maxCount = 3 }, -- ultimate health potion
	{ id = 21168, chance = 6500, maxCount = 1 }, -- alloy legs
	{ id = 21180, chance = 5000, maxCount = 1 }, -- glooth axe
	{ id = 3048, chance = 5500, maxCount = 1 }, -- might ring
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -1150 },
	{ name = "condition", type = CONDITION_BLEEDING, interval = 2000, chance = 15, minDamage = -700, maxDamage = -1000, range = 1, effect = CONST_ME_DRAWBLOOD, target = true },
	{ name = "combat", interval = 2000, chance = 18, type = COMBAT_FIREDAMAGE, minDamage = -1250, maxDamage = -1550, length = 7, spread = 3, effect = CONST_ME_HITBYFIRE, target = false },
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_PHYSICALDAMAGE, minDamage = -1100, maxDamage = -1400, radius = 4, effect = CONST_ME_EXPLOSIONAREA, target = false },
	{ name = "speed", interval = 2000, chance = 15, speedChange = 450, effect = CONST_ME_MAGIC_RED, target = false, duration = 4000 },
}

monster.defenses = {
	defense = 112,
	armor = 112,
	mitigation = 3,
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 10 },
	{ type = COMBAT_ENERGYDAMAGE, percent = -5 },
	{ type = COMBAT_EARTHDAMAGE, percent = -5 },
	{ type = COMBAT_FIREDAMAGE, percent = 10 },
	{ type = COMBAT_LIFEDRAIN, percent = 0 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 10 },
	{ type = COMBAT_HOLYDAMAGE, percent = 0 },
	{ type = COMBAT_DEATHDAMAGE, percent = 10 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = false },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = true },
}

mType:register(monster)
