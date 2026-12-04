local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local LOAD_MESSAGE = "💀AYANUU HUB KA AIR ANTIBANG LOAD KARLIYA BETA AB TERA BANG KAM NI KAREGYA🥱"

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
if game.CoreGui:FindFirstChild("AyanuuAirTPGui") then
	game.CoreGui.AyanuuAirTPGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AyanuuAirTPGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

local function addCorner(inst, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 10)
	c.Parent = inst
end

local function addStroke(inst, color, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color or Color3.fromRGB(65, 75, 100)
	s.Thickness = thickness or 1.4
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = inst
	return s
end

-- Compact Floating Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "AirTP_Toggle"
ToggleBtn.Parent = ScreenGui
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0.04, 0, 0.62, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 26, 38)
ToggleBtn.Text = "🕊️"
ToggleBtn.TextSize = 24
ToggleBtn.Font = Enum.Font.GothamBold
addCorner(ToggleBtn, 25)
addStroke(ToggleBtn, Color3.fromRGB(95, 195, 255), 2)

-- Main Air Teleporter Window
local MainFrame = Instance.new("Frame")
MainFrame.Name = "AirTP_MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 340, 0, 355)
MainFrame.Position = UDim2.new(0.5, -170, 0.5, -177)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 19, 28)
MainFrame.Visible = false
MainFrame.Active = true
addCorner(MainFrame, 14)
addStroke(MainFrame, Color3.fromRGB(58, 76, 108), 1.5)

-- Header
local Header = Instance.new("Frame")
Header.Parent = MainFrame
Header.Size = UDim2.new(1, 0, 0, 52)
Header.BackgroundColor3 = Color3.fromRGB(22, 28, 40)
Header.BorderSizePixel = 0
addCorner(Header, 14)

local Title = Instance.new("TextLabel")
Title.Parent = Header
Title.Size = UDim2.new(1, -24, 0, 24)
Title.Position = UDim2.new(0, 14, 0, 6)
Title.BackgroundTransparency = 1
Title.Text = "AYANUU // AIR TP"
Title.TextColor3 = Color3.fromRGB(235, 246, 255)
Title.TextSize = 15
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left

local Subtitle = Instance.new("TextLabel")
Subtitle.Parent = Header
Subtitle.Size = UDim2.new(1, -24, 0, 16)
Subtitle.Position = UDim2.new(0, 14, 0, 29)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "Sky / Mid-Air Random TP • Height • Speed"
Subtitle.TextColor3 = Color3.fromRGB(125, 205, 255)
Subtitle.TextSize = 11
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextXAlignment = Enum.TextXAlignment.Left

-- Distance & Speed Card
local Row1 = Instance.new("Frame")
Row1.Parent = MainFrame
Row1.Size = UDim2.new(1, -24, 0, 76)
Row1.Position = UDim2.new(0, 12, 0, 62)
Row1.BackgroundColor3 = Color3.fromRGB(22, 28, 40)
addCorner(Row1, 10)
addStroke(Row1, Color3.fromRGB(44, 56, 78), 1)

local DistLbl = Instance.new("TextLabel")
DistLbl.Parent = Row1
DistLbl.Size = UDim2.new(0.5, -14, 0, 18)
DistLbl.Position = UDim2.new(0, 10, 0, 7)
DistLbl.BackgroundTransparency = 1
DistLbl.Text = "DISTANCE (1 - 250)"
DistLbl.TextColor3 = Color3.fromRGB(185, 200, 225)
DistLbl.TextSize = 11
DistLbl.Font = Enum.Font.GothamBold
DistLbl.TextXAlignment = Enum.TextXAlignment.Left

local DistanceInput = Instance.new("TextBox")
DistanceInput.Parent = Row1
DistanceInput.Size = UDim2.new(0.5, -14, 0, 34)
DistanceInput.Position = UDim2.new(0, 10, 0, 30)
DistanceInput.BackgroundColor3 = Color3.fromRGB(13, 17, 25)
DistanceInput.Text = "40"
DistanceInput.PlaceholderText = "Dist"
DistanceInput.TextColor3 = Color3.fromRGB(125, 215, 255)
DistanceInput.TextSize = 14
DistanceInput.Font = Enum.Font.GothamBold
DistanceInput.ClearTextOnFocus = false
addCorner(DistanceInput, 8)
addStroke(DistanceInput, Color3.fromRGB(60, 88, 122), 1)

local SpeedLbl = Instance.new("TextLabel")
SpeedLbl.Parent = Row1
SpeedLbl.Size = UDim2.new(0.5, -14, 0, 18)
SpeedLbl.Position = UDim2.new(0.5, 4, 0, 7)
SpeedLbl.BackgroundTransparency = 1
SpeedLbl.Text = "SPEED (1 - 100)"
SpeedLbl.TextColor3 = Color3.fromRGB(185, 200, 225)
SpeedLbl.TextSize = 11
SpeedLbl.Font = Enum.Font.GothamBold
SpeedLbl.TextXAlignment = Enum.TextXAlignment.Left

local SpeedInput = Instance.new("TextBox")
SpeedInput.Parent = Row1
SpeedInput.Size = UDim2.new(0.5, -14, 0, 34)
SpeedInput.Position = UDim2.new(0.5, 4, 0, 30)
SpeedInput.BackgroundColor3 = Color3.fromRGB(13, 17, 25)
SpeedInput.Text = "45"
SpeedInput.PlaceholderText = "Speed"
SpeedInput.TextColor3 = Color3.fromRGB(165, 235, 255)
SpeedInput.TextSize = 14
SpeedInput.Font = Enum.Font.GothamBold
SpeedInput.ClearTextOnFocus = false
addCorner(SpeedInput, 8)
addStroke(SpeedInput, Color3.fromRGB(60, 88, 122), 1)

-- Air Height Card
local HeightCard = Instance.new("Frame")
HeightCard.Parent = MainFrame
HeightCard.Size = UDim2.new(1, -24, 0, 44)
HeightCard.Position = UDim2.new(0, 12, 0, 146)
HeightCard.BackgroundColor3 = Color3.fromRGB(22, 28, 40)
addCorner(HeightCard, 10)
addStroke(HeightCard, Color3.fromRGB(44, 56, 78), 1)

local HeightLbl = Instance.new("TextLabel")
HeightLbl.Parent = HeightCard
HeightLbl.Size = UDim2.new(0.58, -10, 1, 0)
HeightLbl.Position = UDim2.new(0, 10, 0, 0)
HeightLbl.BackgroundTransparency = 1
HeightLbl.Text = "AIR HEIGHT (1 - 200)"
HeightLbl.TextColor3 = Color3.fromRGB(185, 200, 225)
HeightLbl.TextSize = 11
HeightLbl.Font = Enum.Font.GothamBold
HeightLbl.TextXAlignment = Enum.TextXAlignment.Left

local HeightInput = Instance.new("TextBox")
HeightInput.Parent = HeightCard
HeightInput.Size = UDim2.new(0.4, -8, 0, 30)
HeightInput.Position = UDim2.new(0.6, 0, 0.5, -15)
HeightInput.BackgroundColor3 = Color3.fromRGB(13, 17, 25)
HeightInput.Text = "25"
HeightInput.PlaceholderText = "Height"
HeightInput.TextColor3 = Color3.fromRGB(130, 225, 255)
HeightInput.TextSize = 13
HeightInput.Font = Enum.Font.GothamBold
HeightInput.ClearTextOnFocus = false
addCorner(HeightInput, 7)
addStroke(HeightInput, Color3.fromRGB(60, 88, 122), 1)

-- One-Click Air TP Button
local OneClickAirBtn = Instance.new("TextButton")
OneClickAirBtn.Parent = MainFrame
OneClickAirBtn.Size = UDim2.new(1, -24, 0, 46)
OneClickAirBtn.Position = UDim2.new(0, 12, 0, 200)
OneClickAirBtn.BackgroundColor3 = Color3.fromRGB(34, 104, 184)
OneClickAirBtn.Text = "⚡ ONE-CLICK AIR TP"
OneClickAirBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OneClickAirBtn.TextSize = 13
OneClickAirBtn.Font = Enum.Font.GothamBold
addCorner(OneClickAirBtn, 10)
addStroke(OneClickAirBtn, Color3.fromRGB(120, 200, 255), 1.2)

-- Auto Fast Air TP Toggle
local AutoAirBtn = Instance.new("TextButton")
AutoAirBtn.Parent = MainFrame
AutoAirBtn.Size = UDim2.new(1, -24, 0, 46)
AutoAirBtn.Position = UDim2.new(0, 12, 0, 254)
AutoAirBtn.BackgroundColor3 = Color3.fromRGB(26, 122, 148)
AutoAirBtn.Text = "AUTO FAST AIR TP: OFF"
AutoAirBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoAirBtn.TextSize = 13
AutoAirBtn.Font = Enum.Font.GothamBold
addCorner(AutoAirBtn, 10)
addStroke(AutoAirBtn, Color3.fromRGB(115, 225, 255), 1.2)

-- Footer Note
local InfoBox = Instance.new("TextLabel")
InfoBox.Parent = MainFrame
InfoBox.Size = UDim2.new(1, -24, 0, 34)
InfoBox.Position = UDim2.new(0, 12, 0, 308)
InfoBox.BackgroundColor3 = Color3.fromRGB(20, 25, 36)
InfoBox.Text = "Hawa mein 360° random positions par TP | Air Float hold keeps you up"
InfoBox.TextColor3 = Color3.fromRGB(145, 165, 195)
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
	return math.clamp(tonumber(DistanceInput.Text) or 40, 1, 250)
end

local function getSpeedValue()
	return math.clamp(tonumber(SpeedInput.Text) or 45, 1, 100)
end

local function getHeightValue()
	return math.clamp(tonumber(HeightInput.Text) or 25, 1, 200)
end

-- Teleport to a random air spot in 360 degrees
local function teleportRandomAir(dist, height)
	local char = LocalPlayer.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	local angle = math.rad(math.random(0, 359))
	local radius = math.random() * dist
	local yOffset = math.random(-math.floor(height * 0.4), height)

	local targetPos = root.Position + Vector3.new(
		math.cos(angle) * radius,
		yOffset,
		math.sin(angle) * radius
	)

	local lookDir = root.CFrame.LookVector
	local flatLook = Vector3.new(lookDir.X, 0, lookDir.Z)
	if flatLook.Magnitude < 0.01 then
		flatLook = Vector3.new(0, 0, -1)
	else
		flatLook = flatLook.Unit
	end

	root.AssemblyLinearVelocity = Vector3.zero
	root.CFrame = CFrame.lookAt(targetPos, targetPos + flatLook)
end

local autoAirEnabled = false

ToggleBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

-- One-Click Air Teleport
OneClickAirBtn.MouseButton1Click:Connect(function()
	teleportRandomAir(getDistanceValue(), getHeightValue())
end)

-- Fast Auto Air Teleport Loop
AutoAirBtn.MouseButton1Click:Connect(function()
	autoAirEnabled = not autoAirEnabled
	if autoAirEnabled then
		AutoAirBtn.Text = "AUTO FAST AIR TP: ON"
		AutoAirBtn.BackgroundColor3 = Color3.fromRGB(165, 42, 62)

		task.spawn(function()
			local elapsed = 0
			while autoAirEnabled do
				local dt = RunService.Heartbeat:Wait()
				elapsed += dt
				local spd = getSpeedValue()
				local delayTime = math.max(0.01, 0.25 / (spd * 0.25))
				if elapsed >= delayTime then
					elapsed = 0
					teleportRandomAir(getDistanceValue(), getHeightValue())
				end
			end
		end)
	else
		AutoAirBtn.Text = "AUTO FAST AIR TP: OFF"
		AutoAirBtn.BackgroundColor3 = Color3.fromRGB(26, 122, 148)
	end
end)
