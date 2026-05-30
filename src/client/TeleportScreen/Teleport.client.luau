local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local TeleportScreen = PlayerGui:WaitForChild("TeleportScreen")

local OpeningDialog = TeleportScreen:WaitForChild("OpeningDialog")
local TextButton = OpeningDialog:WaitForChild("TextButton")

OpeningDialog.Visible = false

local StartEvent = game.ReplicatedStorage:WaitForChild("StartEvent")
local TeleportEvent = game.ReplicatedStorage:WaitForChild("TeleportEvent")

StartEvent.OnClientEvent:Connect(function()
	task.wait(2)
	OpeningDialog.Visible = true
end)

TextButton.MouseButton1Click:Connect(function()
	OpeningDialog.Visible = false
	TeleportEvent:Fire()
end)