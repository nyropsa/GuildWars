--[[
    MODULE COMBAT - GUILD WARS CHEAT
    Fonctionnalités : KillAura, AutoAttack, AutoCollect, AutoLoot
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")
local mouse = player:GetMouse()

-- ===== VARIABLES =====
local killRange = 20
local attackCooldown = 0.5
local lastAttack = 0

-- ===== FONCTIONS =====
local function FindNearestEnemy()
    local nearestEnemy = nil
    local shortestDistance = math.huge

    for _, enemy in pairs(Players:GetPlayers()) do
        if enemy ~= player and enemy.Character then
            local enemyRoot = enemy.Character:FindFirstChild("HumanoidRootPart")
            if enemyRoot then
                local distance = (rootPart.Position - enemyRoot.Position).Magnitude
                if distance < shortestDistance and distance <= killRange then
                    shortestDistance = distance
                    nearestEnemy = enemy
                end
            end
        end
    end

    return nearestEnemy
end

local function AutoAttack()
    if not Modules["💀 Combat"]["AutoAttack"] then return end

    local nearestEnemy = FindNearestEnemy()
    if nearestEnemy and nearestEnemy.Character then
        local enemyRoot = nearestEnemy.Character:FindFirstChild("HumanoidRootPart")
        if enemyRoot then
            mouse.Target = enemyRoot
            fireclickdetector(Instance.new("ClickDetector", enemyRoot))
        end
    end
end

local function KillAura()
    if not Modules["💀 Combat"]["KillAura"] then return end

    for _, enemy in pairs(Players:GetPlayers()) do
        if enemy ~= player and enemy.Character then
            local enemyRoot = enemy.Character:FindFirstChild("HumanoidRootPart")
            if enemyRoot then
                local distance = (rootPart.Position - enemyRoot.Position).Magnitude
                if distance <= killRange then
                    fireclickdetector(Instance.new("ClickDetector", enemyRoot))
                end
            end
        end
    end
end

local function AutoCollect()
    if not Modules["💀 Combat"]["AutoCollect"] then return end

    for _, object in pairs(workspace:GetDescendants()) do
        if object:IsA("Tool") or object:IsA("ClickDetector") then
            local distance = (rootPart.Position - object.Parent.Position).Magnitude
            if distance <= 5 then
                fireclickdetector(Instance.new("ClickDetector", object.Parent))
            end
        end
    end
end

-- ===== CONNEXIONS =====
RunService.Heartbeat:Connect(function()
    if Modules["💀 Combat"]["AutoAttack"] then
        AutoAttack()
    end
    if Modules["💀 Combat"]["KillAura"] then
        KillAura()
    end
    if Modules["💀 Combat"]["AutoCollect"] then
        AutoCollect()
    end
end)

-- ===== EXPORT =====
return function()
    print("💀 Module COMBAT chargé avec succès!")
end