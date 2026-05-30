local kasur = workspace:WaitForChild("RuangKamar"):WaitForChild("kasur")
local prompt = kasur:WaitForChild("Part"):WaitForChild("ProximityPrompt")

local destination = workspace:WaitForChild("SpawnDream")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local teleportEvent = ReplicatedStorage:WaitForChild("StartEvent")

prompt.Triggered:Connect(function(player)
	local character = player.Character
	if not character then return end

	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart then return end
	
	teleportEvent:FireClient(player)
	
	task.wait(1)

	humanoidRootPart.CFrame = destination.CFrame + Vector3.new(0, 3, 0)
end)