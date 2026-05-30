local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TransitionGui"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 100
screenGui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.new(1, 0, 1, 0)
panel.Position = UDim2.new(-1, 0, 0, 0) -- off-screen left
panel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
panel.BorderSizePixel = 0
panel.Parent = screenGui

local tweenIn  = TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local tweenOut = TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.In)

local function playTransition()
	panel.Position = UDim2.new(-1, 0, 0, 0)

	-- Slide in dari kiri sampai menutupi seluruh layar
	TweenService:Create(panel, tweenIn, { Position = UDim2.new(0, 0, 0, 0) }):Play()
	task.wait(0.6)

	-- Berhenti 3 detik
	task.wait(3)

	-- Slide keluar ke kanan
	local outTween = TweenService:Create(panel, tweenOut, { Position = UDim2.new(1, 0, 0, 0) })
	outTween:Play()
	outTween.Completed:Wait()

	panel.Position = UDim2.new(-1, 0, 0, 0)
end

local teleportEvent = ReplicatedStorage:WaitForChild("TeleportEvent")
teleportEvent.Event:Connect(playTransition)
