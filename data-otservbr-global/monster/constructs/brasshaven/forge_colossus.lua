local mType = Game.createMonsterType("Forge Colossus")
local monster = {}

monster.description = "a forge colossus"
monster.experience = 24600
monster.outfit = {
	lookType = 65530,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0,
}

monster.raceId = 9005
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

monster.health = 32700
monster.maxHealth = 32700
monster.race = "energy"
monster.corpse = 65529
monster.speed = 190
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
	{ text = "THE FORGE BURNS!", yell = false },
	{ text = "*CLANG*", yell = false },
	{ text = "You will be reforged.", yell = false },
	{ text = "*rumble*", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 14000, maxCount = 1 }, -- crystal coin
	{ id = 21167, chance = 12500, maxCount = 1 }, -- heat core
	{ id = 5892, chance = 11000, maxCount = 2 }, -- huge chunk of crude iron
	{ id = 3030, chance = 12000, maxCount = 3 }, -- small ruby
	{ id = 3039, chance = 8500, maxCount = 1 }, -- red gem
	{ id = 9058, chance = 7000, maxCount = 1 }, -- gold ingot
	{ id = 7643, chance = 10000, maxCount = 3 }, -- ultimate health potion
	{ id = 8895, chance = 8000, maxCount = 1 }, -- rusted armor
	{ id = 7422, chance = 4500, maxCount = 1 }, -- jade hammer
	{ id = 3554, chance = 2500, maxCount = 1 }, -- steel boots
	{ id = 3364, chance = 900, maxCount = 1 }, -- golden legs
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -1350 },
	{ name = "combat", interval = 2000, chance = 18, type = COMBAT_PHYSICALDAMAGE, minDamage = -1350, maxDamage = -1650, radius = 5, effect = CONST_ME_GROUNDSHAKER, target = false },
	{ name = "combat", interval = 2000, chance = 18, type = COMBAT_FIREDAMAGE, minDamage = -1250, maxDamage = -1550, range = 7, radius = 3, shootEffect = CONST_ANI_FIRE, effect = CONST_ME_FIREAREA, target = true },
	{ name = "largefirering", interval = 2800, chance = 15, minDamage = -1100, maxDamage = -1400, target = false },
	{ name = "war golem skill reducer", interval = 2000, chance = 8, target = false },
}

monster.defenses = {
	defense = 118,
	armor = 118,
	mitigation = 3.15,
	{ name = "combat", interval = 2000, chance = 12, type = COMBAT_HEALING, minDamage = 1100, maxDamage = 1500, effect = CONST_ME_MAGIC_BLUE, target = false },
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
