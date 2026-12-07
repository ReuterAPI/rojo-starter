--!strict
-- Config: one place for the numbers a game actually tunes.
-- Everything here is read-only at runtime; change it and restart, or swap it for a
-- ConfigService later without touching call sites.

local Config = {
	-- networking
	remotePrefix = "rf_",
	rateLimitPerSecond = 20,

	-- economy
	startingCoins = 250,
	dailyRewardBase = 100,
	dailyRewardStreakBonus = 25,
	dailyRewardMaxStreak = 7,

	-- shop
	shop = {
		{ id = "trail_blue", price = 150, kind = "cosmetic" },
		{ id = "trail_red", price = 150, kind = "cosmetic" },
		{ id = "speed_boost", price = 400, kind = "consumable" },
		{ id = "double_coins", price = 900, kind = "pass" },
	},

	-- persistence
	datastoreName = "PlayerData_v1",
	schemaVersion = 1,
	autosaveSeconds = 120,
}

table.freeze(Config.shop)
return table.freeze(Config)
