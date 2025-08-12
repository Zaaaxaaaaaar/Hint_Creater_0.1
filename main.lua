local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- DO NOT DELETE! 
-- creating screengui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MyGui"
screenGui.Parent = playerGui

-- DO NOT DELETE! 
-- creating textlabel
local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(0, 300, 0, 50)
textLabel.Position = UDim2.new(0.5, -150, 0.1, 0)
textLabel.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
textLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
textLabel.Text = "Hint Creater"
textLabel.Parent = screenGui

-- creating progress
local progressBarBackground = Instance.new("Frame")
progressBarBackground.Size = UDim2.new(0, 300, 0, 20)
progressBarBackground.Position = UDim2.new(0.5, -150, 0.2, 0)
progressBarBackground.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
progressBarBackground.Parent = screenGui

local progressBarFill = Instance.new("Frame")
progressBarFill.Size = UDim2.new(0.5, 0, 1, 0)
progressBarFill.Position = UDim2.new(0, 0, 0, 0)
progressBarFill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
progressBarFill.Parent = progressBarBackground

-- Создаем TextBox
local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(0, 200, 0, 50)
textBox.Position = UDim2.new(0.5, -100, 0.4, 0)
textBox.PlaceholderText = "Please enter text."
textBox.Text = ""
textBox.Parent = screenGui
-- creating hint
local hint = Instance.new("Hint")
hint.Parent = workspace
hint.Text = ""
-- changing text
textBox:GetPropertyChangedSignal("Text"):Connect(function()
    local currentText = textBox.Text
    hint.Text = currentText 
end)
