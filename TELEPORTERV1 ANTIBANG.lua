local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local LOAD_MESSAGE = "💀AYANUU HUB KA TELEPORTERV1 LOAD KARLIYA BETA AB TERA BANG KAM NI KAREGYA🥱"

-- Real Chat Message on Load
task.spawn(function()
	task.wait(1)
	pcall(function()
		if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
			local channel = TextChatService:FindFirstChild("TextChannels")
				and (TextChatService.TextChannels:FindFirstChild("RBXGeneral")
					or TextChatService.TextChannels:GetChildren()[1])
			if channel and channel.SendAsync then
				channel:SendAsync(LOAD_MESSAGE)
				return
			end
		end

		local chatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
		local sayMessage = chatEvents and chatEvents:FindFirstChild("SayMessageRequest")
		if sayMessage then
			sayMessage:FireServer(LOAD_MESSAGE, "All")
		end
	end)
end)

-- Cleanup old GUI if re-executed
if game.CoreGui:FindFirstChild("AyanuuGroundTPGui") then
	game.CoreGui.AyanuuGroundTPGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AyanuuGroundTPGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

local function addCorner(inst, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 10)
	c.Parent = inst
end

local function addStroke(inst, color, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color or Color3.fromRGB(65, 72, 92)
	s.Thickness = thickness or 1.4
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = inst
	return s
end

-- Compact Floating Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "TP_Toggle"
ToggleBtn.Parent = ScreenGui
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0.04, 0, 0.52, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(22, 25, 34)
ToggleBtn.Text = "📍"
ToggleBtn.TextSize = 24
ToggleBtn.Font = Enum.Font.GothamBold
addCorner(ToggleBtn, 25)
addStroke(ToggleBtn, Color3.fromRGB(80, 210, 150), 2)

-- Main Teleporter Window
local MainFrame = Instance.new("Frame")
MainFrame.Name = "TP_MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 340, 0, 315)
MainFrame.Position = UDim2.new(0.5, -170, 0.5, -157)
MainFrame.BackgroundColor3 = Color3.fromRGB(16, 19, 26)
MainFrame.Visible = false
MainFrame.Active = true
addCorner(MainFrame, 14)
addStroke(MainFrame, Color3.fromRGB(52, 62, 84), 1.5)

-- Header
local Header = Instance.new("Frame")
Header.Parent = MainFrame
Header.Size = UDim2.new(1, 0, 0, 52)
Header.BackgroundColor3 = Color3.fromRGB(23, 27, 37)
Header.BorderSizePixel = 0
addCorner(Header, 14)

local Title = Instance.new("TextLabel")
Title.Parent = Header
Title.Size = UDim2.new(1, -24, 0, 24)
Title.Position = UDim2.new(0, 14, 0, 6)
Title.BackgroundTransparency = 1
Title.Text = "AYANUU // RANDOM GROUND TP"
Title.TextColor3 = Color3.fromRGB(235, 245, 255)
Title.TextSize = 15
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left

local Subtitle = Instance.new("TextLabel")
Subtitle.Parent = Header
Subtitle.Size = UDim2.new(1, -24, 0, 16)
Subtitle.Position = UDim2.new(0, 14, 0, 29)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "Fast Loop • Separate Distance • Multi-Direction"
Subtitle.TextColor3 = Color3.fromRGB(130, 215, 175)
Subtitle.TextSize = 11
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextXAlignment = Enum.TextXAlignment.Left

-- Separate Distance & Speed Card
local InputsFrame = Instance.new("Frame")
InputsFrame.Parent = MainFrame
InputsFrame.Size = UDim2.new(1, -24, 0, 82)
InputsFrame.Position = UDim2.new(0, 12, 0, 62)
InputsFrame.BackgroundColor3 = Color3.fromRGB(23, 27, 37)
addCorner(InputsFrame, 10)
addStroke(InputsFrame, Color3.fromRGB(42, 50, 68), 1)

-- Distance Box (Left)
local DistLbl = Instance.new("TextLabel")
DistLbl.Parent = InputsFrame
DistLbl.Size = UDim2.new(0.5, -14, 0, 18)
DistLbl.Position = UDim2.new(0, 10, 0, 8)
DistLbl.BackgroundTransparency = 1
DistLbl.Text = "DISTANCE (1 - 250)"
DistLbl.TextColor3 = Color3.fromRGB(185, 196, 220)
DistLbl.TextSize = 11
DistLbl.Font = Enum.Font.GothamBold
DistLbl.TextXAlignment = Enum.TextXAlignment.Left

local DistanceInput = Instance.new("TextBox")
DistanceInput.Parent = InputsFrame
DistanceInput.Size = UDim2.new(0.5, -14, 0, 36)
DistanceInput.Position = UDim2.new(0, 10, 0, 32)
DistanceInput.BackgroundColor3 = Color3.fromRGB(14, 17, 23)
DistanceInput.Text = "35"
DistanceInput.PlaceholderText = "Dist"
DistanceInput.TextColor3 = Color3.fromRGB(115, 235, 180)
DistanceInput.TextSize = 14
DistanceInput.Font = Enum.Font.GothamBold
DistanceInput.ClearTextOnFocus = false
addCorner(DistanceInput, 8)
addStroke(DistanceInput, Color3.fromRGB(60, 85, 78), 1)

-- Speed Box (Right)
local SpeedLbl = Instance.new("TextLabel")
SpeedLbl.Parent = InputsFrame
SpeedLbl.Size = UDim2.new(0.5, -14, 0, 18)
SpeedLbl.Position = UDim2.new(0.5, 4, 0, 8)
SpeedLbl.BackgroundTransparency = 1
SpeedLbl.Text = "SPEED (1 - 100)"
SpeedLbl.TextColor3 = Color3.fromRGB(185, 196, 220)
SpeedLbl.TextSize = 11
SpeedLbl.Font = Enum.Font.GothamBold
SpeedLbl.TextXAlignment = Enum.TextXAlignment.Left

local SpeedInput = Instance.new("TextBox")
SpeedInput.Parent = InputsFrame
SpeedInput.Size = UDim2.new(0.5, -14, 0, 36)
SpeedInput.Position = UDim2.new(0.5, 4, 0, 32)
SpeedInput.BackgroundColor3 = Color3.fromRGB(14, 17, 23)
SpeedInput.Text = "40"
SpeedInput.PlaceholderText = "Speed"
SpeedInput.TextColor3 = Color3.fromRGB(120, 200, 255)
SpeedInput.TextSize = 14
SpeedInput.Font = Enum.Font.GothamBold
SpeedInput.ClearTextOnFocus = false
addCorner(SpeedInput, 8)
addStroke(SpeedInput, Color3.fromRGB(58, 82, 112), 1)

-- One-Click Random Ground TP Button
local OneClickTPBtn = Instance.new("TextButton")
OneClickTPBtn.Parent = MainFrame
OneClickTPBtn.Size = UDim2.new(1, -24, 0, 48)
OneClickTPBtn.Position = UDim2.new(0, 12, 0, 156)
OneClickTPBtn.BackgroundColor3 = Color3.fromRGB(36, 92, 168)
OneClickTPBtn.Text = "⚡ ONE-CLICK RANDOM ZAMEEN TP"
OneClickTPBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OneClickTPBtn.TextSize = 13
OneClickTPBtn.Font = Enum.Font.GothamBold
addCorner(OneClickTPBtn, 10)
addStroke(OneClickTPBtn, Color3.fromRGB(110, 185, 255), 1.2)

-- Fast Auto Random Ground TP Toggle
local AutoTPBtn = Instance.new("TextButton")
AutoTPBtn.Parent = MainFrame
AutoTPBtn.Size = UDim2.new(1, -24, 0, 48)
AutoTPBtn.Position = UDim2.new(0, 12, 0, 214)
AutoTPBtn.BackgroundColor3 = Color3.fromRGB(28, 128, 86)
AutoTPBtn.Text = "AUTO FAST ZAMEEN TP: OFF"
AutoTPBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoTPBtn.TextSize = 13
AutoTPBtn.Font = Enum.Font.GothamBold
addCorner(AutoTPBtn, 10)
addStroke(AutoTPBtn, Color3.fromRGB(105, 235, 175), 1.2)

-- Info Footer
local InfoBox = Instance.new("TextLabel")
InfoBox.Parent = MainFrame
InfoBox.Size = UDim2.new(1, -24, 0, 32)
InfoBox.Position = UDim2.new(0, 12, 0, 272)
InfoBox.BackgroundColor3 = Color3.fromRGB(21, 24, 33)
InfoBox.Text = "Random 360° directions par zameen TP | High Speed = Fast TP"
InfoBox.TextColor3 = Color3.fromRGB(145, 155, 180)
InfoBox.TextSize = 11
InfoBox.Font = Enum.Font.Gotham
InfoBox.TextWrapped = true
addCorner(InfoBox, 8)

-- Smooth Drag (Mouse + Touch)
local function makeDraggable(frame)
	local dragging, dragInput, dragStart, startPos
	frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

makeDraggable(MainFrame)
makeDraggable(ToggleBtn)

local function getDistanceValue()
	return math.clamp(tonumber(DistanceInput.Text) or 35, 1, 250)
end

local function getSpeedValue()
	return math.clamp(tonumber(SpeedInput.Text) or 40, 1, 100)
end

-- Snap target X/Z onto ground surface
local function snapToGround(targetXZ, char)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = char and { char } or {}

	local origin = Vector3.new(targetXZ.X, targetXZ.Y + 140, targetXZ.Z)
	local direction = Vector3.new(0, -350, 0)
	local result = Workspace:Raycast(origin, direction, params)

	if result then
		return result.Position + Vector3.new(0, 3.2, 0)
	end
	return Vector3.new(targetXZ.X, targetXZ.Y + 3.2, targetXZ.Z)
end

local function teleportToGround(worldPos)
	local char = LocalPlayer.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	local groundPos = snapToGround(worldPos, char)
	local lookDir = root.CFrame.LookVector
	local flatLook = Vector3.new(lookDir.X, 0, lookDir.Z)
	if flatLook.Magnitude < 0.01 then
		flatLook = Vector3.new(0, 0, -1)
	else
		flatLook = flatLook.Unit
	end

	root.AssemblyLinearVelocity = Vector3.zero
	root.CFrame = CFrame.lookAt(groundPos, groundPos + flatLook)
end

-- Pick a random 360-degree direction (not straight line) within Distance
local function teleportRandomDirection(dist)
	local char = LocalPlayer.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	local angle = math.rad(math.random(0, 359))
	local radius = math.random() * dist
	local offset = Vector3.new(math.cos(angle) * radius, 0, math.sin(angle) * radius)
	teleportToGround(root.Position + offset)
end

local autoEnabled = false

ToggleBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

-- One-Click Random Ground Teleport
OneClickTPBtn.MouseButton1Click:Connect(function()
	teleportRandomDirection(getDistanceValue())
end)

-- Fast Auto Random Ground Teleport Loop
AutoTPBtn.MouseButton1Click:Connect(function()
	autoEnabled = not autoEnabled
	if autoEnabled then
		AutoTPBtn.Text = "AUTO FAST ZAMEEN TP: ON"
		AutoTPBtn.BackgroundColor3 = Color3.fromRGB(165, 42, 62)

		task.spawn(function()
			local elapsed = 0
			while autoEnabled do
				local dt = RunService.Heartbeat:Wait()
				elapsed += dt
				local spd = getSpeedValue()
				local delayTime = math.max(0.01, 0.25 / (spd * 0.25))
				if elapsed >= delayTime then
					elapsed = 0
					teleportRandomDirection(getDistanceValue())
				end
			end
		end)
	else
		AutoTPBtn.Text = "AUTO FAST ZAMEEN TP: OFF"
		AutoTPBtn.BackgroundColor3 = Color3.fromRGB(28, 128, 86)
	end
end)
