--[[
    MODULE MOUVEMENT - GUILD WARS CHEAT
    Fonctionnalités : Speed, Fly, NoClip, Jump Power
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- ===== VARIABLES =====
local speedValue = 16
local flySpeed = 1
local flyToggled = false
local noclipActive = false
local jumpPower = 50

-- ===== FONCTIONS =====
local function UpdateSpeed()
    if Modules["🏃 Movement"]["Speed"] then
        humanoid.WalkSpeed = speedValue
    else
        humanoid.WalkSpeed = 16
    end
end

local function Fly()
    if not Modules["🏃 Movement"]["Fly"] then return end

    flyToggled = not flyToggled

    if flyToggled then
        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bodyVelocity.Parent = rootPart

        local bodyGyro = Instance.new("BodyGyro")
        bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        bodyGyro.CFrame = CFrame.new(rootPart.Position, rootPart.Position + Vector3.new(0, 1, 0))
        bodyGyro.Parent = rootPart

        local flyConnection
        flyConnection = RunService.Heartbeat:Connect(function()
            if not Modules["🏃 Movement"]["Fly"] then
                flyConnection:Disconnect()
                bodyVelocity:Destroy()
                bodyGyro:Destroy()
                return
            end

            local moveDirection = Vector3.new()
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                moveDirection = moveDirection + rootPart.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                moveDirection = moveDirection - rootPart.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                moveDirection = moveDirection - rootPart.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                moveDirection = moveDirection + rootPart.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                moveDirection = moveDirection + Vector3.new(0, 1, 0)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                moveDirection = moveDirection - Vector3.new(0, 1, 0)
            end

            bodyVelocity.Velocity = moveDirection * flySpeed
            bodyGyro.CFrame = CFrame.new(rootPart.Position, rootPart.Position + moveDirection)
        end)
    else
        if flyConnection then flyConnection:Disconnect() end
        if rootPart:FindFirstChildOfClass("BodyVelocity") then
            rootPart:FindFirstChildOfClass("BodyVelocity"):Destroy()
        end
        if rootPart:FindFirstChildOfClass("BodyGyro") then
            rootPart:FindFirstChildOfClass("BodyGyro"):Destroy()
        end
    end
end

local function NoClip()
    if not Modules["🏃 Movement"]["NoClip"] then return end

    noclipActive = not noclipActive

    if noclipActive then
        local function noClip()
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide then
                    part.CanCollide = false
                end
            end
        end

        noClip()
        RunService.Stepped:Connect(noClip)
    else
        RunService.Stepped:Disconnect()
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end

local function JumpPower()
    humanoid.JumpPower = Modules["🏃 Movement"]["JumpPower"] or 50
end

-- ===== CONNEXIONS =====
RunService.Heartbeat:Connect(function()
    if Modules["🏃 Movement"]["Speed"] then
        UpdateSpeed()
    end
    if Modules["🏃 Movement"]["Fly"] then
        Fly()
    end
    if Modules["🏃 Movement"]["NoClip"] then
        NoClip()
    end
    JumpPower()
end)

-- ===== EXPORT =====
return function()
    print("🚀 Module MOUVEMENT chargé avec succès!")
end