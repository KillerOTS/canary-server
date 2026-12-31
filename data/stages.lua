-- Minlevel and multiplier are MANDATORY
-- Maxlevel is OPTIONAL, but is considered infinite by default
-- Create a stage with minlevel 1 and no maxlevel to disable stages
-- KillerOTS rates (used when rateUseStages = true in config.lua). Threat multiplies the experience on top of these.
experienceStages = {
	{
		minlevel = 1,
		maxlevel = 30,
		multiplier = 20,
	},
	{
		minlevel = 31,
		maxlevel = 50,
		multiplier = 15,
	},
	{
		minlevel = 51,
		maxlevel = 80,
		multiplier = 10,
	},
	{
		minlevel = 81,
		maxlevel = 130,
		multiplier = 8,
	},
	{
		minlevel = 131,
		maxlevel = 200,
		multiplier = 7,
	},
	{
		minlevel = 201,
		maxlevel = 251,
		multiplier = 6,
	},
	{
		minlevel = 252,
		maxlevel = 300,
		multiplier = 5,
	},
	{
		minlevel = 301,
		maxlevel = 451,
		multiplier = 4,
	},
	{
		minlevel = 452,
		multiplier = 3,
	},
}

skillsStages = {
	{
		minlevel = 10,
		multiplier = 10,
	},
}

magicLevelStages = {
	{
		minlevel = 0,
		multiplier = 7,
	},
}
