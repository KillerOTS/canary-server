local mType = Game.createMonsterType("Galvanic Sentinel")
local monster = {}

monster.description = "a galvanic sentinel"
monster.experience = 21700
monster.outfit = {
	lookType = 65531,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0,
}

monster.raceId = 9004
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

monster.health = 25100
monster.maxHealth = 25100
monster.race = "energy"
monster.corpse = 65530
monster.speed = 205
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
	targetDistance = 4,
	runHealth = 0,
	healthHidden = false,
	isBlockable = false,
	canWalkOnEnergy = true,
	canWalkOnFire = true,
	canWalkOnPoison = true,
}

monster.light = {
	level = 3,
	color = 35,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "Bzzzt!", yell = false },
	{ text = "*hummm*", yell = false },
	{ text = "INTRUDER DETECTED.", yell = false },
	{ text = "*crackle*", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 12500, maxCount = 1 }, -- crystal coin
	{ id = 21755, chance = 13000, maxCount = 2 }, -- bronze gear wheel
	{ id = 9057, chance = 12500, maxCount = 3 }, -- small topaz
	{ id = 3041, chance = 7500, maxCount = 1 }, -- blue gem
	{ id = 32769, chance = 6500, maxCount = 1 }, -- white gem
	{ id = 23373, chance = 10000, maxCount = 3 }, -- ultimate mana potion
	{ id = 3051, chance = 9000, maxCount = 1 }, -- energy ring
	{ id = 21183, chance = 6000, maxCount = 1 }, -- glooth amulet
	{ id = 21168, chance = 6000, maxCount = 1 }, -- alloy legs
	{ id = 21158, chance = 5000, maxCount = 1 }, -- glooth spear
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -750 },
	{ name = "combat", interval = 2000, chance = 22, type = COMBAT_ENERGYDAMAGE, minDamage = -1200, maxDamage = -1550, range = 7, shootEffect = CONST_ANI_ENERGY, effect = CONST_ME_ENERGYHIT, target = true },
	{ name = "extended energy chain", interval = 2000, chance = 15, minDamage = -850, maxDamage = -1200, target = true },
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_ENERGYDAMAGE, minDamage = -1250, maxDamage = -1600, range = 7, radius = 4, shootEffect = CONST_ANI_ENERGYBALL, effect = CONST_ME_PURPLEENERGY, target = true },
	{ name = "combat", interval = 2000, chance = 12, type = COMBAT_ENERGYDAMAGE, minDamage = -1400, maxDamage = -1700, length = 8, spread = 0, effect = CONST_ME_ELECTRICALSPARK, target = false },
}

monster.defenses = {
	defense = 108,
	armor = 108,
	mitigation = 2.95,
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
