

-- MICRO VECTOR
-- Roblox Studio - LocalScript

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "MicroVector"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 390)
main.Position = UDim2.new(0.5, -160, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = Color3.fromRGB(105, 50, 190)
title.Text = "MICRO VECTOR"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.Parent = main

local function createButton(name, position)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 270, 0, 42)
    button.Position = UDim2.new(0, 25, 0, position)
    button.BackgroundColor3 = Color3.fromRGB(35, 30, 48)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.Gotham
    button.TextSize = 14
    button.Text = name .. ": OFF"
    button.Parent = main

    local round = Instance.new("UICorner")
    round.CornerRadius = UDim.new(0, 8)
    round.Parent = button

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled

        button.Text = name .. (enabled and ": ON" or ": OFF")
        button.BackgroundColor3 = enabled
            and Color3.fromRGB(105, 50, 190)
            or Color3.fromRGB(35, 30, 48)
    end)
end

createButton("ESP", 75)
createButton("NAMES", 125)
createButton("HEALTH", 175)
createButton("DISTANCE", 225)
createButton("FOV", 275)
createButton("AIM ASSIST", 325)

print("MICRO VECTOR gestartet!")
