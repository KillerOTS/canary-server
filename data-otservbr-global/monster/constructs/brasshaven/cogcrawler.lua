local mType = Game.createMonsterType("Cogcrawler")
local monster = {}

monster.description = "a cogcrawler"
monster.experience = 20800
monster.outfit = {
	lookType = 3001,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0,
}

monster.health = 23400
monster.maxHealth = 23400
monster.race = "energy"
monster.corpse = 60001
monster.speed = 210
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
	canPushCreatures = false,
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
	level = 0,
	color = 0,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "*tick tick tick*", yell = false },
	{ text = "*click-clack*", yell = false },
	{ text = "*whirrr*", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 11500, maxCount = 1 }, -- crystal coin
	{ id = 21755, chance = 14000, maxCount = 2 }, -- bronze gear wheel
	{ id = 21170, chance = 12000, maxCount = 1 }, -- gearwheel chain
	{ id = 9057, chance = 12500, maxCount = 3 }, -- small topaz
	{ id = 3028, chance = 9000, maxCount = 3 }, -- small diamond
	{ id = 3037, chance = 7500, maxCount = 1 }, -- yellow gem
	{ id = 23373, chance = 9500, maxCount = 3 }, -- ultimate mana potion
	{ id = 21165, chance = 8000, maxCount = 1 }, -- rubber cap
	{ id = 3051, chance = 6500, maxCount = 1 }, -- energy ring
	{ id = 21179, chance = 4000, maxCount = 1 }, -- glooth blade
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -950 },
	{ name = "combat", interval = 2000, chance = 18, type = COMBAT_PHYSICALDAMAGE, minDamage = -900, maxDamage = -1250, range = 6, shootEffect = CONST_ANI_LARGEROCK, effect = CONST_ME_GROUNDSHAKER, target = true },
	{ name = "combat", interval = 2000, chance = 18, type = COMBAT_ENERGYDAMAGE, minDamage = -1100, maxDamage = -1450, radius = 4, effect = CONST_ME_ENERGYHIT, target = false },
	{ name = "extended energy chain", interval = 2000, chance = 14, minDamage = -800, maxDamage = -1150, target = true },
	{ name = "speed", interval = 2000, chance = 12, speedChange = 300, effect = CONST_ME_MAGIC_RED, target = false, duration = 3000 },
}

monster.defenses = {
	defense = 110,
	armor = 110,
	mitigation = 2.9,
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 5 },
	{ type = COMBAT_ENERGYDAMAGE, percent = -15 },
	{ type = COMBAT_EARTHDAMAGE, percent = 40 },
	{ type = COMBAT_FIREDAMAGE, percent = 10 },
	{ type = COMBAT_LIFEDRAIN, percent = 0 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 5 },
	{ type = COMBAT_HOLYDAMAGE, percent = 25 },
	{ type = COMBAT_DEATHDAMAGE, percent = 10 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = false },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = true },
}

mType:register(monster)
