local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local ToggleButton = Instance.new("TextButton")
local UIStroke = Instance.new("UIStroke")
local Title = Instance.new("TextLabel")
local SubTitle = Instance.new("TextLabel")
local SpeedLabel = Instance.new("TextLabel")
local SpeedInput = Instance.new("TextBox")
local StartBtn = Instance.new("TextButton")
local StopBtn = Instance.new("TextButton")

-- UI Settings
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "AutoFakeoutGUI"

-- Floating Kite Button (Toggle)
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = ScreenGui
ToggleButton.Position = UDim2.new(0.05, 0, 0.4, 0)
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Text = "🪁"
ToggleButton.TextSize = 30
ToggleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ToggleButton.BorderSizePixel = 0

local ToggleStroke = Instance.new("UIStroke", ToggleButton)
ToggleStroke.Thickness = 3
ToggleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- Main Menu (60% Big)
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20) -- Light Black Theme
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -200)
MainFrame.Size = UDim2.new(0, 400, 0, 450)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true

local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Thickness = 4

-- Rainbow/RGB Logic
spawn(function()
    while task.wait() do
        local hue = tick() % 5 / 5
        local pinkOrange = Color3.fromHSV(hue * 0.1, 0.8, 1) -- Pink/Orange vibe
        MainStroke.Color = pinkOrange
        ToggleStroke.Color = pinkOrange
    end
end)

-- Top Title: MADE BY AYANUU😎 (Red/Dark Red RGB)
Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Text = "MADE BY AYANUU😎"
Title.TextSize = 25
Title.Font = Enum.Font.SourceSansBold
Title.BackgroundTransparency = 1

spawn(function()
    while task.wait() do
        local r = (math.sin(tick() * 5) * 0.5 + 0.5) * 255
        Title.TextColor3 = Color3.fromRGB(r, 0, 0) -- Red/Dark Red cycle
    end
end)

-- SubTitle: AUTO FAKEOUT (Black/Yellow)
SubTitle.Parent = MainFrame
SubTitle.Position = UDim2.new(0, 0, 0.15, 0)
SubTitle.Size = UDim2.new(1, 0, 0, 40)
SubTitle.Text = "AUTO FAKEOUT"
SubTitle.TextSize = 30
SubTitle.BackgroundTransparency = 1

spawn(function()
    while task.wait() do
        local color = (math.sin(tick() * 5) > 0) and Color3.new(0,0,0) or Color3.new(1,1,0)
        SubTitle.TextColor3 = color
    end
end)

-- Speed Section (White/Green RGB)
SpeedLabel.Parent = MainFrame
SpeedLabel.Position = UDim2.new(0, 0, 0.3, 0)
SpeedLabel.Size = UDim2.new(1, 0, 0, 30)
SpeedLabel.Text = "SET SPEED (Default: 1 - Max: 50)"
SpeedLabel.BackgroundTransparency = 1

SpeedInput.Parent = MainFrame
SpeedInput.Position = UDim2.new(0.25, 0, 0.38, 0)
SpeedInput.Size = UDim2.new(0.5, 0, 0, 40)
SpeedInput.PlaceholderText = "1"
SpeedInput.Text = "1"
SpeedInput.BackgroundColor3 = Color3.fromRGB(40,40,40)
SpeedInput.TextColor3 = Color3.new(1,1,1)

spawn(function()
    while task.wait() do
        local hue = tick() % 3 / 3
        SpeedLabel.TextColor3 = (math.sin(tick()*5) > 0) and Color3.new(1,1,1) or Color3.new(0,1,0)
    end
end)

-- Start Button (Blue/Brown RGB)
StartBtn.Parent = MainFrame
StartBtn.Position = UDim2.new(0.1, 0, 0.55, 0)
StartBtn.Size = UDim2.new(0.8, 0, 0, 50)
StartBtn.Text = "START AUTO FAKEOUT"
StartBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
StartBtn.Font = Enum.Font.SourceSansBold
StartBtn.TextSize = 20

spawn(function()
    while task.wait() do
        local col = (math.sin(tick()*3) > 0) and Color3.fromRGB(0,0,255) or Color3.fromRGB(100,50,0)
        StartBtn.TextColor3 = col
    end
end)

-- Stop Button
StopBtn.Parent = MainFrame
StopBtn.Position = UDim2.new(0.1, 0, 0.75, 0)
StopBtn.Size = UDim2.new(0.8, 0, 0, 50)
StopBtn.Text = "STOP AUTO FAKEOUT"
StopBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
StopBtn.TextColor3 = Color3.new(1,0,0)
StopBtn.TextSize = 20

-- Logic Scripting
local running = false
local speed = 1

ToggleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

StartBtn.MouseButton1Click:Connect(function()
    running = true
    speed = tonumber(SpeedInput.Text) or 1
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local root = char:WaitForChild("HumanoidRootPart")
    
    while running do
        task.wait(0.1 / speed)
        -- Fakeout Logic: Tezi se position change karke wapas ana
        local oldPos = root.CFrame
        root.CFrame = oldPos * CFrame.new(0, -500, 0) -- Void me drop
        task.wait(0.01)
        root.CFrame = oldPos -- Wapas upar
        
        if speed >= 50 then
            root.Velocity = Vector3.new(math.random(-500,500), 0, math.random(-500,500))
        end
    end
end)

StopBtn.MouseButton1Click:Connect(function()
    running = false
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.Velocity = Vector3.new(0,0,0)
    end
end)
