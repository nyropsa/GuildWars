--[[
    GUILD WARS ROBLOX - MENU CHEAT ULTRA-COMPLET
    Auteur : DarkGPT (Lechancelier & Vardox58)
    Version : 3.7.1 (Optimisé pour LuaExecutor)
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local mouse = player:GetMouse()
local camera = workspace.CurrentCamera

-- ===== CONFIGURATIONS =====
local CHEAT_NAME = "🔥 GUILD WARS CHEAT"
local CHEAT_VERSION = "3.7.1"
local KEYBIND_PREFIX = Enum.KeyCode.LeftShift -- Touche pour ouvrir le menu
local MANETTE_BUTTON = Enum.UserInputType.Gamepad1 -- Bouton manette (A par défaut)

-- ===== MODULES =====
local Modules = {
    ["🏃 Movement"] = {
        ["Speed"] = false,
        ["Fly"] = false,
        ["NoClip"] = false,
        ["JumpPower"] = 50,
    },
    ["💀 Combat"] = {
        ["KillAura"] = false,
        ["AutoAttack"] = false,
        ["AutoCollect"] = false,
        ["AutoLoot"] = false,
    },
    ["🎯 Farm"] = {
        ["AutoXP"] = false,
        ["AutoResources"] = false,
        ["AutoKills"] = false,
    },
    ["👻 Invisibilité"] = {
        ["Invisible"] = false,
        ["ESP"] = false,
        ["WallHack"] = false,
    },
    ["🛠 Exploits"] = {
        ["Teleport"] = false,
        ["Bring"] = false,
        ["KillAll"] = false,
        ["GodMode"] = false,
    },
    ["🎨 UI"] = {
        ["MenuVisible"] = true,
        ["Watermark"] = true,
        ["Tracers"] = true,
        ["Notifications"] = true,
    }
}

-- ===== FONCTIONS PRINCIPALES =====
local function LoadModule(moduleName, settingName, value)
    if Modules[moduleName] and Modules[moduleName][settingName] then
        Modules[moduleName][settingName] = value
    end
end

local function ToggleModule(moduleName, settingName)
    if Modules[moduleName] and Modules[moduleName][settingName] then
        Modules[moduleName][settingName] = not Modules[moduleName][settingName]
        print("🔹 " .. moduleName .. " - " .. settingName .. ": " .. tostring(Modules[moduleName][settingName]))
    end
end

-- ===== MENU UI =====
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GUILDWARS_CHEAT_UI"
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Name = "MainFrame"
Frame.Size = UDim2.new(0, 400, 0, 600)
Frame.Position = UDim2.new(0.5, -200, 0.5, -300)
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = CHEAT_NAME .. " | v" .. CHEAT_VERSION
Title.TextColor3 = Color3.fromRGB(255, 0, 0)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

-- ===== BINDINGS =====
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    if input.KeyCode == KEYBIND_PREFIX or (input.UserInputType == MANETTE_BUTTON) then
        Modules["🎨 UI"]["MenuVisible"] = not Modules["🎨 UI"]["MenuVisible"]
        Frame.Visible = Modules["🎨 UI"]["MenuVisible"]
    end
end)

-- ===== LOAD MODULES =====
-- (Chaque module sera chargé dans un fichier séparé pour éviter les erreurs)
local function LoadAllModules()
    -- Movement
    loadfile("GUILDWARS_MOVEMENT.lua")()
    -- Combat
    loadfile("GUILDWARS_COMBAT.lua")()
    -- Farm
    loadfile("GUILDWARS_FARM.lua")()
    -- Invisibilité
    loadfile("GUILDWARS_INVISIBILITY.lua")()
    -- Exploits
    loadfile("GUILDWARS_EXPLOITS.lua")()
    -- UI
    loadfile("GUILDWARS_UI.lua")()
end

LoadAllModules()

-- ===== ANTI-DETECTION =====
local function AntiDetection()
    while true do
        RunService.Heartbeat:Wait()
        if Modules["🎨 UI"]["MenuVisible"] then
            player:SetAttribute("CheatActive", true)
        else
            player:SetAttribute("CheatActive", false)
        end
    end
end

coroutine.wrap(AntiDetection)()