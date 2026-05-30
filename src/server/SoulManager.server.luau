local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local allSoulsCollectedEvent = Instance.new("RemoteEvent")
allSoulsCollectedEvent.Name = "AllSoulsCollected"
allSoulsCollectedEvent.Parent = ReplicatedStorage


local soulFolder = Workspace:WaitForChild("Souls")
local totalSouls = #soulFolder:GetChildren()

Players.PlayerAdded:Connect(function(player)
	local stats = Instance.new("Folder")
	stats.Name = "stats"
	stats.Parent = player

	local SoulsCollected = Instance.new("IntValue")
	SoulsCollected.Name = "SoulsCollected"
	SoulsCollected.Value = 0
	SoulsCollected.Parent = stats

	local SoulsToCollect = Instance.new("IntValue")
	SoulsToCollect.Name = "SoulsToCollect"
	SoulsToCollect.Value = totalSouls
	SoulsToCollect.Parent = stats

	local function setupSoulCollection(soul)
		local collected = false

		local function onTouch(hit)
			if collected then return end

			local character = hit.Parent
			local touchedPlayer = Players:GetPlayerFromCharacter(character)
			if touchedPlayer ~= player then return end

			collected = true
			soul:Destroy()

			SoulsCollected.Value += 1

			if SoulsCollected.Value >= SoulsToCollect.Value then
				allSoulsCollectedEvent:FireClient(player)
			end
		end

		if soul:IsA("BasePart") then
			soul.Touched:Connect(onTouch)
		elseif soul:IsA("Model") then
			for _, part in ipairs(soul:GetDescendants()) do
				if part:IsA("BasePart") then
					part.Touched:Connect(onTouch)
				end
			end
		end
	end

	for _, soul in ipairs(soulFolder:GetChildren()) do
		setupSoulCollection(soul)
	end

	soulFolder.ChildAdded:Connect(setupSoulCollection)
end)
