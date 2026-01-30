local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local HitboxEnabled = false
local PlayerHitboxSize = 10
local NPCHitboxSize = 10
local IsMinimized = false

local npcFolder = workspace:WaitForChild("Bots") -- Carpeta de NPCs

-- GUI
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local MainFrameCorner = Instance.new("UICorner")
local PlayerSizeInput = Instance.new("TextBox")
local PlayerSizeInputCorner = Instance.new("UICorner")
local NPCSizeInput = Instance.new("TextBox")
local NPCSizeInputCorner = Instance.new("UICorner")
local EnableButton = Instance.new("TextButton")
local EnableButtonCorner = Instance.new("UICorner")
local MinimizeButton = Instance.new("TextButton")
local MinimizeButtonCorner = Instance.new("UICorner")

ScreenGui.Parent = game.CoreGui

MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 180, 0, 150)
MainFrame.Position = UDim2.new(0.5, -90, 0.5, -75)
MainFrame.BackgroundColor3 = Color3.fromRGB(50,50,50)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.BackgroundTransparency = 0.2
MainFrameCorner.Parent = MainFrame
MainFrameCorner.CornerRadius = UDim.new(0,10)

-- Minimize Button
MinimizeButton.Parent = MainFrame
MinimizeButton.Size = UDim2.new(0,180,0,20)
MinimizeButton.Position = UDim2.new(0,0,0,0)
MinimizeButton.Text = "CERRAR"
MinimizeButton.BackgroundColor3 = Color3.fromRGB(80,80,80)
MinimizeButton.TextColor3 = Color3.fromRGB(255,255,255)
MinimizeButtonCorner.Parent = MinimizeButton
MinimizeButtonCorner.CornerRadius = UDim.new(0,10)

-- Player Hitbox Size
PlayerSizeInput.Parent = MainFrame
PlayerSizeInput.Size = UDim2.new(0,160,0,25)
PlayerSizeInput.Position = UDim2.new(0,10,0,25)
PlayerSizeInput.Text = tostring(PlayerHitboxSize)
PlayerSizeInput.BackgroundColor3 = Color3.fromRGB(70,70,70)
PlayerSizeInput.TextColor3 = Color3.fromRGB(255,255,255)
PlayerSizeInputCorner.Parent = PlayerSizeInput
PlayerSizeInputCorner.CornerRadius = UDim.new(0,10)
PlayerSizeInput.PlaceholderText = "Player Hitbox"

-- NPC Hitbox Size
NPCSizeInput.Parent = MainFrame
NPCSizeInput.Size = UDim2.new(0,160,0,25)
NPCSizeInput.Position = UDim2.new(0,10,0,55)
NPCSizeInput.Text = tostring(NPCHitboxSize)
NPCSizeInput.BackgroundColor3 = Color3.fromRGB(70,70,70)
NPCSizeInput.TextColor3 = Color3.fromRGB(255,255,255)
NPCSizeInputCorner.Parent = NPCSizeInput
NPCSizeInputCorner.CornerRadius = UDim.new(0,10)
NPCSizeInput.PlaceholderText = "NPC Hitbox"

-- Enable Button
EnableButton.Parent = MainFrame
EnableButton.Size = UDim2.new(0,160,0,25)
EnableButton.Position = UDim2.new(0,10,0,85)
EnableButton.Text = "Enable Hitbox"
EnableButton.BackgroundColor3 = Color3.fromRGB(90,90,90)
EnableButton.TextColor3 = Color3.fromRGB(255,255,255)
EnableButtonCorner.Parent = EnableButton
EnableButtonCorner.CornerRadius = UDim.new(0,10)

-- Cambiar tamaño
PlayerSizeInput.FocusLost:Connect(function()
    local val = tonumber(PlayerSizeInput.Text)
    if val and val>0 then PlayerHitboxSize = val else PlayerSizeInput.Text = tostring(PlayerHitboxSize) end
end)

NPCSizeInput.FocusLost:Connect(function()
    local val = tonumber(NPCSizeInput.Text)
    if val and val>0 then NPCHitboxSize = val else NPCSizeInput.Text = tostring(NPCHitboxSize) end
end)

-- Activar / desactivar
EnableButton.MouseButton1Click:Connect(function()
    HitboxEnabled = not HitboxEnabled
    EnableButton.Text = HitboxEnabled and "Disable Hitbox" or "Enable Hitbox"
    EnableButton.BackgroundColor3 = HitboxEnabled and Color3.fromRGB(0,150,0) or Color3.fromRGB(90,90,90)
end)

-- Minimizar GUI
MinimizeButton.MouseButton1Click:Connect(function()
    IsMinimized = not IsMinimized
    local TargetSize = IsMinimized and UDim2.new(0,180,0,20) or UDim2.new(0,180,0,150)
    TweenService:Create(MainFrame, TweenInfo.new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out), {Size=TargetSize}):Play()
    MinimizeButton.Text = IsMinimized and "ABRIR" or "CERRAR"
end)

-- Aplicar hitbox invisible
RunService.RenderStepped:Connect(function()
    if not HitboxEnabled then return end

    -- Jugadores (excepto tú)
    for _, Player in ipairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer and Player.Character then
            local Root = Player.Character:FindFirstChild("HumanoidRootPart")
            if Root then
                Root.Size = Vector3.new(PlayerHitboxSize, PlayerHitboxSize, PlayerHitboxSize)
                Root.Transparency = 1 -- invisible
                Root.CanCollide = false
            end
        end
    end

    -- NPCs
    for _, npc in ipairs(npcFolder:GetChildren()) do
        local Root = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Head")
        if Root then
            Root.Size = Vector3.new(NPCHitboxSize, NPCHitboxSize, NPCHitboxSize)
            Root.Transparency = 1 -- invisible
            Root.CanCollide = false
        end
    end
end)
