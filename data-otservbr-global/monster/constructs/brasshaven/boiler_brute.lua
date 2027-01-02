local mType = Game.createMonsterType("Boiler Brute")
local monster = {}

monster.description = "a boiler brute"
monster.experience = 23300
monster.outfit = {
	lookType = 65532,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0,
}

monster.raceId = 9003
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

monster.health = 29300
monster.maxHealth = 29300
monster.race = "energy"
monster.corpse = 65531
monster.speed = 200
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
	{ text = "*hissss*", yell = false },
	{ text = "*clank* *clank*", yell = false },
	{ text = "Pressure... rising!", yell = false },
	{ text = "*slosh*", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 13000, maxCount = 1 }, -- crystal coin
	{ id = 21167, chance = 13500, maxCount = 1 }, -- heat core
	{ id = 21103, chance = 12000, maxCount = 2 }, -- glooth injection tube
	{ id = 3032, chance = 12500, maxCount = 3 }, -- small emerald
	{ id = 3038, chance = 7000, maxCount = 1 }, -- green gem
	{ id = 9058, chance = 6000, maxCount = 1 }, -- gold ingot
	{ id = 23373, chance = 10000, maxCount = 3 }, -- ultimate mana potion
	{ id = 21169, chance = 8000, maxCount = 1 }, -- metal spats
	{ id = 21178, chance = 5000, maxCount = 1 }, -- glooth club
	{ id = 3554, chance = 1800, maxCount = 1 }, -- steel boots
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -1050 },
	{ name = "combat", interval = 2000, chance = 20, type = COMBAT_FIREDAMAGE, minDamage = -1300, maxDamage = -1600, length = 8, spread = 3, effect = CONST_ME_HITBYFIRE, target = false },
	{ name = "combat", interval = 2000, chance = 20, type = COMBAT_FIREDAMAGE, minDamage = -1150, maxDamage = -1450, radius = 5, effect = CONST_ME_SMOKE, target = false },
	{ name = "extended fire chain", interval = 2000, chance = 12, minDamage = -800, maxDamage = -1200, target = true },
	{ name = "walker skill reducer", interval = 2000, chance = 8, target = false },
}

monster.defenses = {
	defense = 115,
	armor = 115,
	mitigation = 3.05,
	{ name = "combat", interval = 2000, chance = 12, type = COMBAT_HEALING, minDamage = 900, maxDamage = 1300, effect = CONST_ME_MAGIC_BLUE, target = false },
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
