local VIM = game:GetService("VirtualInputManager")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- 1. Create the UI Container
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutoTimerGui"
screenGui.ResetOnSpawn = false 
screenGui.Parent = player:WaitForChild("PlayerGui")

-- 2. Timer Label (The Top Box)
local timerLabel = Instance.new("TextLabel")
timerLabel.Size = UDim2.new(0, 180, 0, 35)
timerLabel.Position = UDim2.new(1, -190, 0.5, -20) -- Pinned to right side
timerLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
timerLabel.BackgroundTransparency = 0.5
timerLabel.TextColor3 = Color3.new(1, 1, 1)
timerLabel.Font = Enum.Font.RobotoMono
timerLabel.TextScaled = true
timerLabel.Parent = screenGui

local timerStroke = Instance.new("UIStroke")
timerStroke.Thickness = 2
timerStroke.Parent = timerLabel

-- 3. Credit Label (The Bottom Box)
local creditLabel = Instance.new("TextLabel")
creditLabel.Size = UDim2.new(0, 180, 0, 25)
creditLabel.Position = UDim2.new(1, -190, 0.5, 20) -- Positioned right below timer
creditLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
creditLabel.BackgroundTransparency = 0.7
creditLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
creditLabel.Font = Enum.Font.SourceSansItalic
creditLabel.Text = " aljhur gwapo:D"
creditLabel.TextScaled = true
creditLabel.Parent = screenGui

-- Function to press "1"
local function autoClickOne()
    VIM:SendKeyEvent(true, Enum.KeyCode.One, false, game)
    task.wait(0.1)
    VIM:SendKeyEvent(false, Enum.KeyCode.One, false, game)
end

-- Main Loop
while true do
    autoClickOne()
    
    -- 5 Minute Countdown
    for i = 300, 0, -1 do
        local minutes = math.floor(i / 60)
        local seconds = i % 60
        timerLabel.Text = string.format("Anti-Bug: %02d:%02d", minutes, seconds)
        task.wait(1)
    end
end
