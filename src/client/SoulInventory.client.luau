local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local stats = player:WaitForChild("stats")
local soulsCollected = stats:WaitForChild("SoulsCollected")
local soulsToCollect = stats:WaitForChild("SoulsToCollect")

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SoulInventory"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Soul counter (top center)
local counterFrame = Instance.new("Frame")
counterFrame.Size = UDim2.new(0, 220, 0, 55)
counterFrame.Position = UDim2.new(0.5, -110, 0, 16)
counterFrame.BackgroundColor3 = Color3.fromRGB(15, 10, 30)
counterFrame.BackgroundTransparency = 0.25
counterFrame.BorderSizePixel = 0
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

-- Notification (center screen, hidden by default)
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

local function updateCounter()
	counterLabel.Text = string.format("Soul: %d / %d", soulsCollected.Value, soulsToCollect.Value)
end

updateCounter()

soulsCollected.Changed:Connect(updateCounter)
soulsToCollect.Changed:Connect(updateCounter)

-- Listen for all souls collected
local allSoulsCollectedEvent = ReplicatedStorage:WaitForChild("AllSoulsCollected")
allSoulsCollectedEvent.OnClientEvent:Connect(function()
	notifFrame.Visible = true
	task.delay(5, function()
		notifFrame.Visible = false
	end)
end)
