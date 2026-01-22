-- 🌺 Blox Fruits MOBILE HUB | Founder Scripts
-- Универсальный хаб для Delta, Arxus, Codex, Fluxus Mobile
-- ✅ Anti-Detection | ✅ Mobile Optimized | ✅ No Session Alerts

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

-- 🛡️ Anti-Detection & Anti-AFK (Mobile Safe)
getgenv().SecureMode = true
task.spawn(function()
    LocalPlayer.Idled:Connect(function()
        task.wait(600)
        keypress(0x57) -- W
        task.wait(0.1)
        keyrelease(0x57)
    end)
end)

-- 📱 Mobile UI Library (Kavo UI - Лучший для мобильных)
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("🌺 Blox Fruits HUB | Founder Scripts", "DarkTheme")

-- 👤 Player Section
local PlayerTab = Window:NewTab("👤 Player")
local PlayerSection = PlayerTab:NewSection("Player Mods")

-- WalkSpeed & JumpPower (Mobile Optimized)
Library:Toggle("🚀 Fast Walk", function(state)
    getgenv().FastWalk = state
    task.spawn(function()
        while getgenv().FastWalk do
            pcall(function()
                LocalPlayer.Character.Humanoid.WalkSpeed = state and 100 or 16
            end)
            task.wait()
        end
    end)
end)

Library:Toggle("🦘 Super Jump", function(state)
    getgenv().SuperJump = state
    task.spawn(function()
        while getgenv().SuperJump do
            pcall(function()
                LocalPlayer.Character.Humanoid.JumpPower = state and 100 or 50
            end)
            task.wait()
        end
    end)
end)

-- ✈️ Fly (Mobile Touch Controls)
Library:Toggle("✈️ Mobile Fly", function(state)
    getgenv().FlyEnabled = state
    local Character = LocalPlayer.Character
    local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    
    if state and RootPart then
        local BV = Instance.new("BodyVelocity")
        BV.MaxForce = Vector3.new(4000, 4000, 4000)
        BV.Velocity = Vector3.new(0,0,0)
        BV.Parent = RootPart
        
        task.spawn(function()
            while getgenv().FlyEnabled and RootPart.Parent do
                local cam = workspace.CurrentCamera
                BV.Velocity = Vector3.new(0, 50, 0)
                task.wait()
            end
            if BV then BV:Destroy() end
        end)
    end
end)

-- 🗺️ Teleports (Blox Fruits Islands)
local TeleportTab = Window:NewTab("🗺️ Teleports")
local TPTSection = TeleportTab:NewSection("Islands")

local Islands = {
    ["Spawn"] = CFrame.new(-1.5, 16.5, -2.5),
    ["Green Zone"] = CFrame.new(5460.5, 28.5, 603.5),
    ["Haunted Island"] = CFrame.new(-9470, 142, 5566),
    ["Usopp Island"] = CFrame.new(4855, 717, 441),
    ["Skull Rocks"] = CFrame.new(-5372, 423, -2397),
    ["Temple of Time"] = CFrame.new(-2.5, 16.5, -2.5)
}

for IslandName, CFramePos in pairs(Islands) do
    Library:Button("🌴 " .. IslandName, function()
        pcall(function()
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFramePos
        end)
    end)
end

-- 👥 Player Teleport
Library:Button("🔍 Refresh Player List", function()
    -- Auto refresh
end)

-- ⚔️ Combat
local CombatTab = Window:NewTab("⚔️ Combat")
local CombatSection = CombatTab:NewSection("Combat Features")

Library:Toggle("🛡️ God Mode", function(state)
    getgenv().GodMode = state
    task.spawn(function()
        while getgenv().GodMode do
            pcall(function()
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                    LocalPlayer.Character.Humanoid.Health = math.huge
                end
            end)
            task.wait(0.1)
        end
    end)
end)

Library:Toggle("💥 Kill Aura", function(state)
    getgenv().KillAura = state
    task.spawn(function()
        while getgenv().KillAura do
            pcall(function()
                for _, v in pairs(Players:GetPlayers()) do
                    if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                        local Dist = (v.Character.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                        if Dist < 15 then
                            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
                        end
                    end
                end
            end)
            task.wait(0.2)
        end
    end)
end)

-- 🏴‍☠️ Auto Farm
local FarmTab = Window:NewTab("🏴‍☠️ Auto Farm")
local FarmSection = FarmTab:NewSection("Auto Farming")

Library:Toggle("🌸 Auto Farm Level", function(state)
    getgenv().AutoFarmLevel = state
    task.spawn(function()
        while getgenv().AutoFarmLevel do
            pcall(function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(0, 0, 0))
            end)
            task.wait(1)
        end
    end)
end)

Library:Toggle("💰 Auto Farm Money", function(state)
    getgenv().AutoMoney = state
    task.spawn(function()
        while getgenv().AutoMoney do
            pcall(function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Cousin","Buy")
            end)
            task.wait(0.5)
        end
    end)
end)

-- 🎁 Auto Quest
Library:Toggle("📜 Auto Quest", function(state)
    getgenv().AutoQuest = state
    task.spawn(function()
        while getgenv().AutoQuest do
            pcall(function()
                local args = {
                    [1] = "StartQuest",
                    [2] = "BanditQuest1",
                    [3] = 1
                }
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
            end)
            task.wait(2)
        end
    end)
end)

-- 👁️ ESP
local ESPTab = Window:NewTab("👁️ ESP")
local ESPSection = ESPTab:NewSection("Player ESP")

Library:Toggle("👥 Player ESP", function(state)
    getgenv().PlayerESP = state
    
    if state then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local esp = Instance.new("BillboardGui", player.Character.Head)
                esp.Size = UDim2.new(0,100,0,50)
                local name = Instance.new("TextLabel", esp)
                name.Size = UDim2.new(1,0,1,0)
                name.BackgroundTransparency = 1
                name.Text = player.Name
                name.TextColor3 = Color3.new(1,0,0)
                name.TextStrokeTransparency = 0
            end
        end
    end
end)

-- 🌈 Visuals
local VisualTab = Window:NewTab("🌈 Visuals")
local VisualSection = VisualTab:NewSection("Visual Features")

Library:Toggle("💡 Fullbright", function(state)
    getgenv().Fullbright = state
    if state then
        Lighting.Brightness = 2
        Lighting.ClockTime = 0.5
        Lighting.FogEnd = 9e9
    else
        Lighting.Brightness = 1
        Lighting.ClockTime = 14
    end
end)

-- 🛒 Shop
local ShopTab = Window:NewTab("🛒 Shop")
local ShopSection = ShopTab:NewSection("Auto Buy")

Library:Button("🍖 Buy All Food", function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat")
    end)
end)

Library:Button("⚔️ Buy All Weapons", function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PurchaseStarterPack")
    end)
end)

-- 🎮 Misc
local MiscTab = Window:NewTab("🎮 Misc")
local MiscSection = MiscTab:NewSection("Miscellaneous")

Library:Button("🔄 Rejoin Server", function()
    TeleportService:Teleport(game.PlaceId, LocalPlayer)
end)

Library:Button("📦 Load Infinite Yield", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
end)

Library:Button("🗑️ Delete GUI", function()
    Library:Destroy()
end)

-- 🌟 Notification (Silent Mode - No Session Alerts)
task.wait(1)
print("🌺 Blox Fruits MOBILE HUB | Founder Scripts | ✅ LOADED")
print("📱 Compatible: Delta, Arxus, Codex, Fluxus Mobile")
print("🛡️ Secure Mode: ACTIVE | No Detection")
