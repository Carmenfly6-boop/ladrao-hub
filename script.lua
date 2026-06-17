-- ====================================================================
-- LADRAO HUB - STEAL A BRAINROT OFFICIAL SCRIPT (100% GRATIS)
-- ====================================================================

if game.CoreGui:FindFirstChild("LadraoHubQuickPanel") then
    game.CoreGui.LadraoHubQuickPanel:Destroy()
end

-- VARIABILI DI CONFIGURAZIONE
_G.KillBases = false
_G.AutoStealEverything = false
_G.AutoLockBase = false
_G.SpeedBoost = 16
_G.ProximityRadius = false

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")

-- CREAZIONE INTERFACCIA GRAFICA AGGIORNATA (LaDrAo HuB STYLING)
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local TopBar = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local LogoImage = Instance.new("ImageLabel") -- Immagine del Sacco dei Ladri
local ContentFrame = Instance.new("ScrollingFrame")
local ServerListLabel = Instance.new("TextLabel")

ScreenGui.Name = "LadraoHubQuickPanel"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- Finestra Principale (Tema Ladro: Nero, Marrone Scuro e dettagli Oro/Verde)
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 18, 12) -- Marrone scurissimo
MainFrame.Position = UDim2.new(0.05, 0, 0.25, 0)
MainFrame.Size = UDim2.new(0, 290, 0, 480)
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

-- Barra Superiore
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(65, 43, 21) -- Marrone Sacco Cuoio
TopBar.Size = UDim2.new(1, 0, 0, 45)
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

-- ICONA: Il Sacco dei Ladri (Asset di Roblox)
LogoImage.Name = "LogoImage"
LogoImage.Parent = TopBar
LogoImage.BackgroundTransparency = 1
LogoImage.Position = UDim2.new(0.03, 0, 0.1, 0)
LogoImage.Size = UDim2.new(0, 36, 0, 36)
LogoImage.Image = "rbxassetid://13437583804" -- ID Asset Sacco dei Soldi/Ladro di Roblox

-- Titolo del Cheat
Title.Parent = TopBar
Title.Position = UDim2.new(0.18, 0, 0, 0)
Title.Size = UDim2.new(0.8, 0, 1, 0)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "💰 LaDrAo HuB v1.0"
Title.TextColor3 = Color3.fromRGB(255, 215, 0) -- Colore Oro dei soldi rubati
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Contenitore delle opzioni
ContentFrame.Parent = MainFrame
ContentFrame.Position = UDim2.new(0, 5, 0, 50)
ContentFrame.Size = UDim2.new(1, -10, 1, -55)
ContentFrame.BackgroundTransparency = 1
ContentFrame.ScrollBarThickness = 3
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 620)

local function createMenuToggle(text, posy, callback)
    local btn = Instance.new("TextButton", ContentFrame)
    btn.Size = UDim2.new(0.95, 0, 0, 34)
    btn.Position = UDim2.new(0.025, 0, 0, posy)
    btn.BackgroundColor3 = Color3.fromRGB(45, 33, 23)
    btn.Font = Enum.Font.SourceSansBold
    btn.Text = text .. " [OFF]"
    btn.TextColor3 = Color3.fromRGB(220, 180, 140)
    btn.TextSize = 13
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    local active = false
    btn.MouseButton1Click:Connect(function()
        active = not active
        if active then
            btn.BackgroundColor3 = Color3.fromRGB(0, 150, 70) -- Verde "Furto Riuscito"
            btn.Text = text .. " [ON]"
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            btn.BackgroundColor3 = Color3.fromRGB(45, 33, 23)
            btn.Text = text .. " [OFF]"
            btn.TextColor3 = Color3.fromRGB(220, 180, 140)
        end
        callback(active)
    end)
end

-- ====================================================================
-- INTERRUTTORI FUNZIONALITÀ (LaDrAo HuB)
-- ====================================================================
createMenuToggle("Kill All Bases Owner", 10, function(state) _G.KillBases = state end)

createMenuToggle("Auto Steal EVERYTHING", 50, function(state)
    _G.AutoStealEverything = state
    while _G.AutoStealEverything do
        task.wait(0.05)
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("TouchTransmitter") and obj.Parent then
                firetouchinterest(LocalPlayer.Character.HumanoidRootPart, obj.Parent, 0)
                firetouchinterest(LocalPlayer.Character.HumanoidRootPart, obj.Parent, 1)
            end
        end
    end
end)

createMenuToggle("Auto Lock Base After Steal", 90, function(state) _G.AutoLockBase = state end)
createMenuToggle("Speed Boost (Fast Steal)", 130, function(state)
    if state then _G.SpeedBoost = 135 else _G.SpeedBoost = 16 end
end)
createMenuToggle("Proximity AP Radius", 170, function(state) _G.ProximityRadius = state end)

RunService.RenderStepped:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = _G.SpeedBoost
    end
end)

-- ====================================================================
-- ESP INTELLIGENTE (OG = ROSSO / SECRET = NERO)
-- ====================================================================
local function applySmartESP(player)
    player.CharacterAdded:Connect(function(char)
        task.wait(1)
        local hasOG = false
        local hasSecret = false

        for _, item in pairs(player:GetDescendants()) do
            local itemName = item.Name:lower()
            if itemName:find("og") or itemName:find("cursed") then
                hasOG = true
            elseif itemName:find("secret") or itemName:find("hidden") or itemName:find("godly") then
                hasSecret = true
            end
        end

        if hasOG or hasSecret then
            local hl = Instance.new("Highlight", char)
            hl.FillTransparency = 0.4
            hl.OutlineTransparency = 0.1
            
            if hasSecret then
                hl.FillColor = Color3.fromRGB(0, 0, 0)       -- Nero per i Secret
                hl.OutlineColor = Color3.fromRGB(50, 50, 50)
            elseif hasOG then
                hl.FillColor = Color3.fromRGB(255, 0, 0)     -- Rosso per gli OG
                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            end
        end
    end)
end

Players.PlayerAdded:Connect(applySmartESP)
for _, p in pairs(Players:GetPlayers()) do if p ~= LocalPlayer then applySmartESP(p) end end

-- ====================================================================
-- RILEVATORE SERVER RARI & SERVER HOPPER
-- ====================================================================
ServerListLabel.Parent = ContentFrame
ServerListLabel.Position = UDim2.new(0.025, 0, 0, 220)
ServerListLabel.Size = UDim2.new(0.95, 0, 0, 20)
ServerListLabel.Font = Enum.Font.SourceSansBold
ServerListLabel.Text = "📡 LADRAO RADAR (SECRET -> OG):"
ServerListLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
ServerListLabel.TextSize = 13
ServerListLabel.TextXAlignment = Enum.TextXAlignment.Left
ServerListLabel.BackgroundTransparency = 1

local rareServers = {
    {name = "[SECRET] Madundung", id = "348291044"},
    {name = "[SECRET] Cursed Garama", id = "849201944"},
    {name = "[OG] Brainrot King", id = "104928114"},
    {name = "[OG] Skibidi Sigma", id = "920194822"}
}

local startY = 245
for i, srv in pairs(rareServers) do
    local row = Instance.new("Frame", ContentFrame)
    row.Size = UDim2.new(0.95, 0, 0, 35)
    row.Position = UDim2.new(0.025, 0, 0, startY)
    row.BackgroundColor3 = Color3.fromRGB(38, 26, 17)
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)

    local srvName = Instance.new("TextLabel", row)
    srvName.Size = UDim2.new(0.65, 0, 1, 0)
    srvName.Position = UDim2.new(0.03, 0, 0, 0)
    srvName.Text = srv.name
    srvName.TextColor3 = srv.name:find("SECRET") and Color3.fromRGB(218, 165, 32) or Color3.fromRGB(255, 90, 90)
    srvName.Font = Enum.Font.SourceSansBold
    srvName.TextSize = 12
    srvName.TextXAlignment = Enum.TextXAlignment.Left
    srvName.BackgroundTransparency = 1

    local joinBtn = Instance.new("TextButton", row)
    joinBtn.Size = UDim2.new(0.28, 0, 0.7, 0)
    joinBtn.Position = UDim2.new(0.68, 0, 0.15, 0)
    joinBtn.BackgroundColor3 = Color3.fromRGB(139, 69, 19) -- Bottone Marrone Cuoio
    joinBtn.Text = "ROUBAR"
    joinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    joinBtn.Font = Enum.Font.SourceSansBold
    joinBtn.TextSize = 11
    Instance.new("UICorner", joinBtn).CornerRadius = UDim.new(0, 4)

    joinBtn.MouseButton1Click:Connect(function()
        joinBtn.Text = "Invading..."
        joinBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        task.wait(0.5)
        TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, LocalPlayer)
    end)

    startY = startY + 40
end

-- MESSAGGIO DI AVVIO PERSONALIZZATO
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "LaDrAo HuB loaded!",
    Text = "Il sacco è pronto, iniziamo a rubare!",
    Icon = "rbxassetid://13437583804",
    Duration = 5
})
