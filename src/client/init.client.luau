--!strict
-- Client entry point.
--
-- Keep this thin. If a client script grows past ~100 lines it wants to be a module
-- under src/client with its own state, not more lines here.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local player = Players.LocalPlayer

print(("[client] ready for %s, starting coins %d"):format(player.Name, Config.startingCoins))
