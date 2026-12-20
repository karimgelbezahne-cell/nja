

-- NOVA ESP | Roblox LocalScript
-- Einfügen in StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "NovaESP"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local enabled = false
local showNames = true
local showDistance = true
local showHealth = true
local showBoxes = true
local showTracers = false
local throughWalls = true
local teamColors = true
local maxDistance = 1000
local espColor = Color3.fromRGB(180, 90, 255)

-- Hauptfenster
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310, 440)
main.Position = UDim2.new(0, 30, 0.3, 0)
main.BackgroundColor3 = Color3.fromRGB(18, 16, 26)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = espColor
stroke.Thickness = 1.5
stroke.Parent = main

-- Titel
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 45)
title.Position = UDim2.fromOffset(10, 4)
title.BackgroundTransparency = 1
title.Text = "NOVA ESP"
title.TextColor3 = espColor
title.Font = Enum.Font.GothamBold
title.TextSize = 23
title.Parent = main

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -20, 0, 20)
subtitle.Position = UDim2.fromOffset(10, 43)
subtitle.BackgroundTransparency = 1
subtitle.Text = "PLAYER VISUALS"
subtitle.TextColor3 = Color3.fromRGB(150, 145, 165)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.Parent = main

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(12, 72)
content.Size = UDim2.new(1, -24, 1, -84)
content.BackgroundTransparency = 1
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = content

local function addButton(text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 32)
    button.BackgroundColor3 = Color3.fromRGB(35, 29, 48)
    button.TextColor3 = Color3.fromRGB(235, 230, 245)
    button.Font = Enum.Font.GothamMedium
    button.TextSize = 12
    button.Text = text
    button.Parent = content

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = button

    button.MouseButton1Click:Connect(callback)
    return button
end

local function addToggle(label, initial, callback)
    local state = initial
    local button

    local function refresh()
        button.Text = label .. "  [" .. (state and "ON" or "OFF") .. "]"
        button.TextColor3 = state and espColor
            or Color3.fromRGB(160, 155, 170)
    end

    button = addButton("", function()
        state = not state
        refresh()
        callback(state)
    end)

    refresh()
    return button
end

local espObjects = {}

local function removeESP(target)
    local data = espObjects[target]
    if data then
        for _, object in ipairs(data) do
            object:Destroy()
        end
        espObjects[target] = nil
    end
end

local function createESP(target)
    if target == player or espObjects[target] then return end

    local character = target.Character
    if not character then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "NovaHighlight"
    highlight.Adornee = character
    highlight.FillColor = espColor
    highlight.OutlineColor = Color3.new(1, 1, 1)
    highlight.FillTransparency = 0.65
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Enabled = enabled and throughWalls
    highlight.Parent = character

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "NovaInfo"
    billboard.Adornee = character:FindFirstChild("Head")
    billboard.Size = UDim2.fromOffset(180, 55)
    billboard.StudsOffset = Vector3.new(0, 2.8, 0)
    billboard.AlwaysOnTop = true
    billboard.Enabled = enabled
    billboard.Parent = character

    local info = Instance.new("TextLabel")
    info.Size = UDim2.fromScale(1, 1)
    info.BackgroundTransparency = 1
    info.TextColor3 = espColor
    info.TextStrokeTransparency = 0.2
    info.Font = Enum.Font.GothamBold
    info.TextSize = 13
    info.Parent = billboard

    espObjects[target] = {highlight, billboard}
end

local function refreshPlayers()
    for _, target in ipairs(Players:GetPlayers()) do
        if target ~= player then
            if enabled then
                if not espObjects[target] then
                    createESP(target)
                end
            else
                removeESP(target)
            end
        end
    end
end

addToggle("ESP aktivieren", false, function(value)
    enabled = value
    refreshPlayers()
end)

addToggle("Namen anzeigen", true, function(value)
    showNames = value
end)

addToggle("Entfernung anzeigen", true, function(value)
    showDistance = value
end)

addToggle("Healthbar anzeigen", true, function(value)
    showHealth = value
end)

addToggle("Box-ESP", true, function(value)
    showBoxes = value
end)

addToggle("Tracer", false, function(value)
    showTracers = value
end)

addToggle("Durch Wände", true, function(value)
    throughWalls = value
    refreshPlayers()
end)

addToggle("Teamfarben", true, function(value)
    teamColors = value
end)

addButton("Reichweite: 1000 Studs", function()
    maxDistance = maxDistance == 1000 and 300
        or maxDistance == 300 and 100
        or 1000
end)

-- Spieler- und Charakterverwaltung
local function watchPlayer(target)
    if target == player then return end

    target.CharacterAdded:Connect(function()
        task.wait(0.5)
        if enabled then createESP(target) end
    end)
end

for _, target in ipairs(Players:GetPlayers()) do
    watchPlayer(target)
end

Players.PlayerAdded:Connect(watchPlayer)
Players.PlayerRemoving:Connect(removeESP)

RunService.RenderStepped:Connect(function()
    if not enabled then return end

    local myCharacter = player.Character
    local myRoot = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end

    for target, objects in pairs(espObjects) do
        local character = target.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local head = character and character:FindFirstChild("Head")

        if root and humanoid and head then
            local distance = (root.Position - myRoot.Position).Magnitude
            local visible = distance <= maxDistance
            local highlight = objects[1]
            local billboard = objects[2]

            local color = espColor
            if teamColors and target.Team and target.TeamColor then
                color = target.TeamColor.Color
            end

            highlight.Enabled = visible and throughWalls
            highlight.FillColor = color
            billboard.Enabled = visible

            local parts = {}
            if showNames then
                table.insert(parts, target.DisplayName)
            end
            if showDistance then
                table.insert(parts, math.floor(distance) .. " studs")
            end
            if showHealth then
                table.insert(parts, "HP: " .. math.floor(humanoid.Health))
            end

            local label = billboard:FindFirstChildOfClass("TextLabel")
            if label then
                label.Text = table.concat(parts, "\n")
                label.TextColor3 = color
            end
        else
            removeESP(target)
        end
    end
end)

-- Fenster verschieben
local dragging = false
local dragStart, startPosition

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("NOVA ESP geladen")

