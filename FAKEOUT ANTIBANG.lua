local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local LOAD_MESSAGE = "💀AYANUU HUB KA FAKEOUT LOAD KARLIYA BETA AB TERA BANG KAM NI KAREGYA🥱"

-- Send message to real chat on load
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

-- Clean up old GUI if re-executed
if game.CoreGui:FindFirstChild("AyanuuAntiBangV2") then
	game.CoreGui.AyanuuAntiBangV2:Destroy()
end

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AyanuuAntiBangV2"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

-- Helper for rounded corners & borders
local function addCorner(instance, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 10)
	c.Parent = instance
end

local function addStroke(instance, color, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color or Color3.fromRGB(70, 75, 95)
	s.Thickness = thickness or 1.5
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = instance
	return s
end

-- Floating Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "FloatingToggle"
ToggleBtn.Parent = ScreenGui
ToggleBtn.Size = UDim2.new(0, 52, 0, 52)
ToggleBtn.Position = UDim2.new(0.04, 0, 0.42, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(24, 27, 36)
ToggleBtn.Text = "⚡"
ToggleBtn.TextColor3 = Color3.fromRGB(120, 220, 255)
ToggleBtn.TextSize = 24
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.AutoButtonColor = true
addCorner(ToggleBtn, 26)
local toggleStroke = addStroke(ToggleBtn, Color3.fromRGB(90, 180, 255), 2)

-- Main Window
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainPanel"
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 340, 0, 355)
MainFrame.Position = UDim2.new(0.5, -170, 0.5, -177)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 20, 27)
MainFrame.Visible = false
MainFrame.Active = true
addCorner(MainFrame, 14)
local mainStroke = addStroke(MainFrame, Color3.fromRGB(55, 65, 88), 1.5)

-- Top Header
local Header = Instance.new("Frame")
Header.Parent = MainFrame
Header.Size = UDim2.new(1, 0, 0, 56)
Header.BackgroundColor3 = Color3.fromRGB(25, 28, 38)
Header.BorderSizePixel = 0
addCorner(Header, 14)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = Header
TitleLabel.Size = UDim2.new(1, -100, 0, 26)
TitleLabel.Position = UDim2.new(0, 16, 0, 6)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "AYANUU // ANTIBANG"
TitleLabel.TextColor3 = Color3.fromRGB(240, 245, 255)
TitleLabel.TextSize = 17
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

local SubLabel = Instance.new("TextLabel")
SubLabel.Parent = Header
SubLabel.Size = UDim2.new(1, -100, 0, 18)
SubLabel.Position = UDim2.new(0, 16, 0, 30)
SubLabel.BackgroundTransparency = 1
SubLabel.Text = "Fakeout & Instant Dodge"
SubLabel.TextColor3 = Color3.fromRGB(145, 155, 180)
SubLabel.TextSize = 12
SubLabel.Font = Enum.Font.Gotham
SubLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Status Pill
local StatusBadge = Instance.new("TextLabel")
StatusBadge.Parent = Header
StatusBadge.Size = UDim2.new(0, 76, 0, 26)
StatusBadge.Position = UDim2.new(1, -90, 0.5, -13)
StatusBadge.BackgroundColor3 = Color3.fromRGB(45, 25, 30)
StatusBadge.Text = "IDLE"
StatusBadge.TextColor3 = Color3.fromRGB(255, 110, 120)
StatusBadge.TextSize = 11
StatusBadge.Font = Enum.Font.GothamBold
addCorner(StatusBadge, 8)
addStroke(StatusBadge, Color3.fromRGB(120, 50, 60), 1)

-- Speed Card
local SpeedCard = Instance.new("Frame")
SpeedCard.Parent = MainFrame
SpeedCard.Size = UDim2.new(1, -28, 0, 86)
SpeedCard.Position = UDim2.new(0, 14, 0, 70)
SpeedCard.BackgroundColor3 = Color3.fromRGB(25, 28, 38)
addCorner(SpeedCard, 10)
addStroke(SpeedCard, Color3.fromRGB(45, 52, 70), 1)

local SpeedTitle = Instance.new("TextLabel")
SpeedTitle.Parent = SpeedCard
SpeedTitle.Size = UDim2.new(1, -24, 0, 22)
SpeedTitle.Position = UDim2.new(0, 12, 0, 10)
SpeedTitle.BackgroundTransparency = 1
SpeedTitle.Text = "LOOP SPEED (1 - 50)"
SpeedTitle.TextColor3 = Color3.fromRGB(185, 195, 220)
SpeedTitle.TextSize = 12
SpeedTitle.Font = Enum.Font.GothamBold
SpeedTitle.TextXAlignment = Enum.TextXAlignment.Left

local SpeedBox = Instance.new("TextBox")
SpeedBox.Parent = SpeedCard
SpeedBox.Size = UDim2.new(1, -24, 0, 36)
SpeedBox.Position = UDim2.new(0, 12, 0, 38)
SpeedBox.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
SpeedBox.Text = "1"
SpeedBox.PlaceholderText = "Enter 1 to 50"
SpeedBox.TextColor3 = Color3.fromRGB(120, 220, 255)
SpeedBox.TextSize = 15
SpeedBox.Font = Enum.Font.GothamBold
SpeedBox.ClearTextOnFocus = false
addCorner(SpeedBox, 8)
addStroke(SpeedBox, Color3.fromRGB(65, 80, 110), 1)

-- ONE-CLICK Option Button (Instant single fakeout pulse)
local OneClickBtn = Instance.new("TextButton")
OneClickBtn.Parent = MainFrame
OneClickBtn.Size = UDim2.new(1, -28, 0, 48)
OneClickBtn.Position = UDim2.new(0, 14, 0, 170)
OneClickBtn.BackgroundColor3 = Color3.fromRGB(36, 92, 168)
OneClickBtn.Text = "⚡ ONE-CLICK FAKEOUT PULSE"
OneClickBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OneClickBtn.TextSize = 14
OneClickBtn.Font = Enum.Font.GothamBold
addCorner(OneClickBtn, 10)
addStroke(OneClickBtn, Color3.fromRGB(110, 185, 255), 1.2)

-- Start & Stop Row
local StartBtn = Instance.new("TextButton")
StartBtn.Parent = MainFrame
StartBtn.Size = UDim2.new(0.5, -20, 0, 46)
StartBtn.Position = UDim2.new(0, 14, 0, 232)
StartBtn.BackgroundColor3 = Color3.fromRGB(28, 120, 82)
StartBtn.Text = "START LOOP"
StartBtn.TextColor3 = Color3.fromRGB(235, 255, 245)
StartBtn.TextSize = 13
StartBtn.Font = Enum.Font.GothamBold
addCorner(StartBtn, 10)

local StopBtn = Instance.new("TextButton")
StopBtn.Parent = MainFrame
StopBtn.Size = UDim2.new(0.5, -20, 0, 46)
StopBtn.Position = UDim2.new(0.5, 6, 0, 232)
StopBtn.BackgroundColor3 = Color3.fromRGB(135, 38, 52)
StopBtn.Text = "STOP LOOP"
StopBtn.TextColor3 = Color3.fromRGB(255, 235, 238)
StopBtn.TextSize = 13
StopBtn.Font = Enum.Font.GothamBold
addCorner(StopBtn, 10)

-- Footer Hint
local FooterLabel = Instance.new("TextLabel")
FooterLabel.Parent = MainFrame
FooterLabel.Size = UDim2.new(1, -28, 0, 46)
FooterLabel.Position = UDim2.new(0, 14, 0, 292)
FooterLabel.BackgroundColor3 = Color3.fromRGB(24, 27, 36)
FooterLabel.Text = "One-Click: 1 instant fakeout | Start/Stop: Continuous mode"
FooterLabel.TextColor3 = Color3.fromRGB(140, 150, 175)
FooterLabel.TextSize = 11
FooterLabel.Font = Enum.Font.Gotham
FooterLabel.TextWrapped = true
addCorner(FooterLabel, 8)

-- Smooth Dragging (works on mouse & touch)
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

-- State & Helpers
local running = false
local pulsing = false

local function setStatus(text, bgColor, textColor)
	StatusBadge.Text = text
	StatusBadge.BackgroundColor3 = bgColor
	StatusBadge.TextColor3 = textColor
end

local function getRoot()
	local char = LocalPlayer.Character
	return char and char:FindFirstChild("HumanoidRootPart")
end

local function doFakeoutStep(root, speed)
	local oldCFrame = root.CFrame
	root.CFrame = oldCFrame * CFrame.new(0, -500, 0)
	task.wait(0.01)
	if root and root.Parent then
		root.CFrame = oldCFrame
		if speed >= 50 then
			root.Velocity = Vector3.new(math.random(-500, 500), 0, math.random(-500, 500))
		end
	end
end

-- Toggle Main Window
ToggleBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

-- ONE-CLICK Option: Single fast fakeout pulse
OneClickBtn.MouseButton1Click:Connect(function()
	if pulsing then return end
	pulsing = true
	local root = getRoot()
	if root then
		local prevText = StatusBadge.Text
		setStatus("ONE-CLICK", Color3.fromRGB(28, 65, 110), Color3.fromRGB(130, 215, 255))
		doFakeoutStep(root, tonumber(SpeedBox.Text) or 1)
		task.wait(0.15)
		if running then
			setStatus("ACTIVE", Color3.fromRGB(24, 78, 56), Color3.fromRGB(120, 255, 190))
		else
			setStatus(prevText == "ONE-CLICK" and "IDLE" or prevText, Color3.fromRGB(45, 25, 30), Color3.fromRGB(255, 110, 120))
		end
	end
	pulsing = false
end)

-- Start Continuous Loop
StartBtn.MouseButton1Click:Connect(function()
	if running then return end
	running = true
	setStatus("ACTIVE", Color3.fromRGB(24, 78, 56), Color3.fromRGB(120, 255, 190))

	task.spawn(function()
		while running do
			local speed = tonumber(SpeedBox.Text) or 1
			speed = math.clamp(speed, 1, 50)
			local root = getRoot()
			if root then
				doFakeoutStep(root, speed)
			end
			task.wait(0.1 / speed)
		end
	end)
end)

-- Stop Continuous Loop
StopBtn.MouseButton1Click:Connect(function()
	running = false
	setStatus("IDLE", Color3.fromRGB(45, 25, 30), Color3.fromRGB(255, 110, 120))
	local root = getRoot()
	if root then
		root.Velocity = Vector3.new(0, 0, 0)
	end
end)
