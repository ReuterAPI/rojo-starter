--!strict
-- Server entry point.
--
-- The pattern: one script that wires services together, nothing else. Every system
-- lives in its own module and is required here, in dependency order, so the boot
-- order is readable in one screen.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

print(("[boot] %s starting, %d shop items"):format(script.Name, #Config.shop))

Players.PlayerAdded:Connect(function(player: Player)
	print(("[boot] %s joined (%d)"):format(player.Name, player.UserId))
end)
