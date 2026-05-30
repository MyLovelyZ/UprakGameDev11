local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local stats = player:WaitForChild("stats")
local soulsCollected = stats:WaitForChild("SoulsCollected")
local soulsToCollect = stats:WaitForChild("SoulsToCollect")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SoulInventory"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- Soul counter (top center)
local counterFrame = Instance.new("Frame")
counterFrame.Size = UDim2.new(0, 220, 0, 55)
counterFrame.Position = UDim2.new(0.5, -110, 0, 16)
counterFrame.BackgroundColor3 = Color3.fromRGB(15, 10, 30)
counterFrame.BackgroundTransparency = 0.25
counterFrame.BorderSizePixel = 0
counterFrame.Visible = false
counterFrame.Parent = screenGui

local counterCorner = Instance.new("UICorner")
counterCorner.CornerRadius = UDim.new(0, 10)
counterCorner.Parent = counterFrame

local counterLabel = Instance.new("TextLabel")
counterLabel.Size = UDim2.new(1, 0, 1, 0)
counterLabel.BackgroundTransparency = 1
counterLabel.Font = Enum.Font.GothamBold
counterLabel.TextColor3 = Color3.fromRGB(200, 170, 255)
counterLabel.TextScaled = true
counterLabel.Parent = counterFrame

-- Countdown (below soul counter)
local countdownFrame = Instance.new("Frame")
countdownFrame.Size = UDim2.new(0, 160, 0, 40)
countdownFrame.Position = UDim2.new(0.5, -80, 0, 78)
countdownFrame.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
countdownFrame.BackgroundTransparency = 0.25
countdownFrame.BorderSizePixel = 0
countdownFrame.Visible = false
countdownFrame.Parent = screenGui

local countdownCorner = Instance.new("UICorner")
countdownCorner.CornerRadius = UDim.new(0, 8)
countdownCorner.Parent = countdownFrame

local countdownLabel = Instance.new("TextLabel")
countdownLabel.Size = UDim2.new(1, 0, 1, 0)
countdownLabel.BackgroundTransparency = 1
countdownLabel.Font = Enum.Font.GothamBold
countdownLabel.TextColor3 = Color3.fromRGB(255, 100, 80)
countdownLabel.TextScaled = true
countdownLabel.Parent = countdownFrame

-- Notification ketika semua soul terkumpul
local notifFrame = Instance.new("Frame")
notifFrame.Size = UDim2.new(0, 450, 0, 70)
notifFrame.Position = UDim2.new(0.5, -225, 0.5, -35)
notifFrame.BackgroundColor3 = Color3.fromRGB(20, 10, 40)
notifFrame.BackgroundTransparency = 0.15
notifFrame.BorderSizePixel = 0
notifFrame.Visible = false
notifFrame.Parent = screenGui

local notifCorner = Instance.new("UICorner")
notifCorner.CornerRadius = UDim.new(0, 10)
notifCorner.Parent = notifFrame

local notifLabel = Instance.new("TextLabel")
notifLabel.Size = UDim2.new(1, -20, 1, 0)
notifLabel.Position = UDim2.new(0, 10, 0, 0)
notifLabel.BackgroundTransparency = 1
notifLabel.Font = Enum.Font.GothamBold
notifLabel.TextColor3 = Color3.fromRGB(255, 210, 80)
notifLabel.TextScaled = true
notifLabel.Text = "Semua soul terkumpul! Sebuah pintu telah muncul!"
notifLabel.Parent = notifFrame

-- Game over overlay (layar hitam + teks)
local gameOverFrame = Instance.new("Frame")
gameOverFrame.Size = UDim2.new(1, 0, 1, 0)
gameOverFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
gameOverFrame.BackgroundTransparency = 1
gameOverFrame.BorderSizePixel = 0
gameOverFrame.ZIndex = 50
gameOverFrame.Visible = false
gameOverFrame.Parent = screenGui

local gameOverLabel = Instance.new("TextLabel")
gameOverLabel.Size = UDim2.new(0.8, 0, 0.3, 0)
gameOverLabel.Position = UDim2.new(0.1, 0, 0.35, 0)
gameOverLabel.BackgroundTransparency = 1
gameOverLabel.Font = Enum.Font.GothamBold
gameOverLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
gameOverLabel.TextTransparency = 1
gameOverLabel.TextScaled = true
gameOverLabel.TextWrapped = true
gameOverLabel.Text = "Kamu terjebak di dunia mimpi selamanya"
gameOverLabel.ZIndex = 51
gameOverLabel.Parent = gameOverFrame

local function updateCounter()
	counterLabel.Text = string.format("Soul: %d / %d", soulsCollected.Value, soulsToCollect.Value)
end

soulsCollected.Changed:Connect(updateCounter)
soulsToCollect.Changed:Connect(updateCounter)

local function startCountdown()
	local timeLeft = 20

	while timeLeft >= 0 do
		if soulsCollected.Value >= soulsToCollect.Value then
			countdownFrame.Visible = false
			return
		end

		local minutes = math.floor(timeLeft / 60)
		local seconds = timeLeft % 60
		countdownLabel.Text = string.format("%02d:%02d", minutes, seconds)

		task.wait(1)
		timeLeft -= 1
	end

	-- Waktu habis: fade layar ke hitam lalu kick
	gameOverFrame.Visible = true
	TweenService:Create(gameOverFrame, TweenInfo.new(2, Enum.EasingStyle.Quad), {
		BackgroundTransparency = 0,
	}):Play()
	TweenService:Create(gameOverLabel, TweenInfo.new(2, Enum.EasingStyle.Quad), {
		TextTransparency = 0,
	}):Play()

	task.wait(4)
	player:Kick("Kamu terjebak di dunia mimpi selamanya")
end

local teleportEvent = ReplicatedStorage:WaitForChild("TeleportEvent")
teleportEvent.Event:Connect(function()
	updateCounter()
	counterFrame.Visible = true
	countdownFrame.Visible = true
	task.spawn(startCountdown)
end)

local allSoulsCollectedEvent = ReplicatedStorage:WaitForChild("AllSoulsCollected")
allSoulsCollectedEvent.OnClientEvent:Connect(function()
	notifFrame.Visible = true
	task.delay(5, function()
		notifFrame.Visible = false
	end)
end)
