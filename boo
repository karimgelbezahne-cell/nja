
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local ESPEnabled = true

local Connections = {}

local function removeESP(player)
    local character = player.Character
    if not character then return end

    local highlight = character:FindFirstChild("PlayerESP")

    if highlight then
        highlight:Destroy()
    end
end

local function createESP(player, character)
    if player == LocalPlayer then return end
    if not ESPEnabled then return end
    if not character or not character.Parent then return end

    removeESP(player)

    local highlight = Instance.new("Highlight")
    highlight.Name = "PlayerESP"
    highlight.Adornee = character
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 0)
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = character
end

local function setupPlayer(player)
    if player == LocalPlayer then return end
    if Connections[player] then return end

    Connections[player] = player.CharacterAdded:Connect(function(character)
        createESP(player, character)
    end)

    if player.Character then
        createESP(player, player.Character)
    end
end

local function removePlayer(player)
    removeESP(player)

    if Connections[player] then
        Connections[player]:Disconnect()
        Connections[player] = nil
    end
end

for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

Players.PlayerAdded:Connect(setupPlayer)
Players.PlayerRemoving:Connect(removePlayer)

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.F then
        ESPEnabled = not ESPEnabled

        for _, player in ipairs(Players:GetPlayers()) do
            if ESPEnabled then
                if player.Character then
                    createESP(player, player.Character)
                end
            else
                removeESP(player)
            end
        end
    end
end)
