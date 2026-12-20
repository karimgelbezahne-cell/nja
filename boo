
-- ROBLOX ESP V2
-- Eigenes Roblox-Spiel

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ESP_V2"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(260, 160)
Main.Position = UDim2.new(0.5, -130, 0.5, -80)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

-- Titel
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Text = "PLAYER ESP V2"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 21
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- Status
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -20, 0, 25)
Status.Position = UDim2.fromOffset(10, 48)
Status.BackgroundTransparency = 1
Status.Text = "Status: AUS"
Status.TextColor3 = Color3.fromRGB(255, 80, 80)
Status.TextSize = 15
Status.Font = Enum.Font.Gotham
Status.Parent = Main

-- Button
local Button = Instance.new("TextButton")
Button.Size = UDim2.new(1, -30, 0, 48)
Button.Position = UDim2.fromOffset(15, 90)
Button.BackgroundColor3 = Color3.fromRGB(170, 45, 45)
Button.Text = "ESP AKTIVIEREN"
Button.TextColor3 = Color3.new(1, 1, 1)
Button.TextSize = 16
Button.Font = Enum.Font.GothamBold
Button.Parent = Main

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = Button

-- ESP
local Enabled = false
local Highlights = {}

local function removeHighlight(player)
    local highlight = Highlights[player]

    if highlight then
        highlight:Destroy()
        Highlights[player] = nil
    end
end

local function updatePlayer(player)
    if player == LocalPlayer then return end

    removeHighlight(player)

    if not Enabled then return end

    local character = player.Character
    if not character then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "MyPlayerESP"
    highlight.Adornee = character
    highlight.FillColor = Color3.fromRGB(255, 40, 40)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 0)
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = character

    Highlights[player] = highlight
end

local function refresh()
    for _, player in ipairs(Players:GetPlayers()) do
        updatePlayer(player)
    end
end

Button.MouseButton1Click:Connect(function()
    Enabled = not Enabled

    if Enabled then
        Status.Text = "Status: AN"
        Status.TextColor3 = Color3.fromRGB(70, 220, 100)
        Button.Text = "ESP DEAKTIVIEREN"
        Button.BackgroundColor3 = Color3.fromRGB(35, 145, 75)
    else
        Status.Text = "Status: AUS"
        Status.TextColor3 = Color3.fromRGB(255, 80, 80)
        Button.Text = "ESP AKTIVIEREN"
        Button.BackgroundColor3 = Color3.fromRGB(170, 45, 45)
    end

    refresh()
end)

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        task.wait(1)
        updatePlayer(player)
    end)
end)

Players.PlayerRemoving:Connect(removeHighlight)

print("ESP V2 erfolgreich geladen!")
