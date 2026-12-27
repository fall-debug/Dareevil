--[[
    DAREDEVIL: BORN AGAIN HUB (v1.0)
    Theme: Dark Crimson / Radar Sense
    Author: fall-debug
    Optimized for Mobile & PC Executors (R6 & R15 Compatible)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local ParentGui = (gethui and gethui()) or game:GetService("CoreGui") or LocalPlayer:WaitForChild("PlayerGui")
if ParentGui:FindFirstChild("DaredevilHubUI") then
    ParentGui.DaredevilHubUI:Destroy()
end

local State = {
    RadarSense = false,
    Parkour = false,
    BillyClub = false,
    AutoDodge = false,
    MeleeCombo = false
}

local Connections = {}
local Highlights = {}
local OriginalLighting = {
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Brightness = Lighting.Brightness,
    FogColor = Lighting.FogColor,
    FogEnd = Lighting.FogEnd,
    FogStart = Lighting.FogStart
}

local Colors = {
    BgDark = Color3.fromRGB(12, 8, 10),
    Panel = Color3.fromRGB(22, 12, 15),
    Crimson = Color3.fromRGB(210, 20, 45),
    CrimsonGlow = Color3.fromRGB(255, 45, 70),
    TextMain = Color3.fromRGB(245, 235, 238),
    TextDim = Color3.fromRGB(165, 130, 138),
    OffBtn = Color3.fromRGB(35, 20, 24)
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DaredevilHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = ParentGui

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "DD_Toggle"
ToggleBtn.Size = UDim2.new(0, 48, 0, 48)
ToggleBtn.Position = UDim2.new(0.04, 0, 0.25, 0)
ToggleBtn.BackgroundColor3 = Colors.BgDark
ToggleBtn.Text = "DD"
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.TextSize = 18
ToggleBtn.TextColor3 = Colors.CrimsonGlow
ToggleBtn.AutoButtonColor = true
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Colors.Crimson
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleBtn

local function MakeDraggable(guiObject)
    local dragging, dragInput, dragStart, startPos
    guiObject.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = guiObject.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    guiObject.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            guiObject.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

MakeDraggable(ToggleBtn)

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 290, 0, 345)
MainFrame.Position = UDim2.new(0.5, -145, 0.5, -172)
MainFrame.BackgroundColor3 = Colors.BgDark
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Colors.Crimson
MainStroke.Thickness = 1.8
MainStroke.Parent = MainFrame

MakeDraggable(MainFrame)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 42)
Header.BackgroundColor3 = Colors.Panel
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 10)
HeaderCorner.Parent = Header

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -50, 1, 0)
TitleLabel.Position = UDim2.new(0, 12, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "DAREDEVIL // MAN WITHOUT FEAR"
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.TextSize = 13
TitleLabel.TextColor3 = Colors.CrimsonGlow
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -35, 0.5, -14)
CloseBtn.BackgroundColor3 = Colors.OffBtn
CloseBtn.Text = "X"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 13
CloseBtn.TextColor3 = Colors.TextMain
CloseBtn.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -20, 1, -54)
Content.Position = UDim2.new(0, 10, 0, 48)
Content.BackgroundTransparency = 1
Content.ScrollBarThickness = 3
Content.ScrollBarImageColor3 = Colors.Crimson
Content.CanvasSize = UDim2.new(0, 0, 0, 310)
Content.Parent = MainFrame

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 8)
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Parent = Content

local ActionFrame = Instance.new("Frame")
ActionFrame.Name = "ActionOverlay"
ActionFrame.Size = UDim2.new(0, 150, 0, 56)
ActionFrame.Position = UDim2.new(0.72, 0, 0.62, 0)
ActionFrame.BackgroundTransparency = 1
ActionFrame.Parent = ScreenGui
MakeDraggable(ActionFrame)

local function CreateActionPill(name, text, posX)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(0, 68, 0, 48)
    btn.Position = UDim2.new(0, posX, 0, 4)
    btn.BackgroundColor3 = Colors.BgDark
    btn.Text = text
    btn.Font = Enum.Font.GothamBlack
    btn.TextSize = 11
    btn.TextColor3 = Colors.CrimsonGlow
    btn.Visible = false
    btn.Parent = ActionFrame

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 10)
    c.Parent = btn

    local s = Instance.new("UIStroke")
    s.Color = Colors.Crimson
    s.Thickness = 2
    s.Parent = btn

    return btn
end

local GrappleActionBtn = CreateActionPill("GrappleBtn", "GRAPPLE", 0)
local ComboActionBtn = CreateActionPill("ComboBtn", "COMBO", 76)

local function CreateFeatureToggle(title, subtitle, stateKey, callback)
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(1, -4, 0, 52)
    Card.BackgroundColor3 = Colors.Panel
    Card.BorderSizePixel = 0
    Card.Parent = Content

    local CardCorner = Instance.new("UICorner")
    CardCorner.CornerRadius = UDim.new(0, 8)
    CardCorner.Parent = Card

    local CardStroke = Instance.new("UIStroke")
    CardStroke.Color = Color3.fromRGB(50, 22, 28)
    CardStroke.Thickness = 1
    CardStroke.Parent = Card

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -70, 0, 22)
    Title.Position = UDim2.new(0, 10, 0, 6)
    Title.BackgroundTransparency = 1
    Title.Text = title
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 13
    Title.TextColor3 = Colors.TextMain
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Card

    local Sub = Instance.new("TextLabel")
    Sub.Size = UDim2.new(1, -70, 0, 18)
    Sub.Position = UDim2.new(0, 10, 0, 27)
    Sub.BackgroundTransparency = 1
    Sub.Text = subtitle
    Sub.Font = Enum.Font.Gotham
    Sub.TextSize = 10
    Sub.TextColor3 = Colors.TextDim
    Sub.TextXAlignment = Enum.TextXAlignment.Left
    Sub.Parent = Card

    local Toggle = Instance.new("TextButton")
    Toggle.Size = UDim2.new(0, 48, 0, 26)
    Toggle.Position = UDim2.new(1, -58, 0.5, -13)
    Toggle.BackgroundColor3 = Colors.OffBtn
    Toggle.Text = "OFF"
    Toggle.Font = Enum.Font.GothamBold
    Toggle.TextSize = 11
    Toggle.TextColor3 = Colors.TextDim
    Toggle.Parent = Card

    local TCorner = Instance.new("UICorner")
    TCorner.CornerRadius = UDim.new(0, 6)
    TCorner.Parent = Toggle

    Toggle.MouseButton1Click:Connect(function()
        State[stateKey] = not State[stateKey]
        local active = State[stateKey]
        Toggle.Text = active and "ON" or "OFF"
        Toggle.BackgroundColor3 = active and Colors.Crimson or Colors.OffBtn
        Toggle.TextColor3 = active and Colors.TextMain or Colors.TextDim
        CardStroke.Color = active and Colors.Crimson or Color3.fromRGB(50, 22, 28)
        callback(active)
    end)
end

-- 1. RADAR SENSE (ESP & DARK RED VISION)
local RadarOverlay = Instance.new("ColorCorrectionEffect")
RadarOverlay.Name = "DD_RadarColor"
RadarOverlay.TintColor = Color3.fromRGB(255, 85, 95)
RadarOverlay.Contrast = 0.35
RadarOverlay.Saturation = -0.4
RadarOverlay.Enabled = false
RadarOverlay.Parent = Lighting

local function SpawnSonarRing(pos)
    local ring = Instance.new("Part")
    ring.Anchored = true
    ring.CanCollide = false
    ring.Material = Enum.Material.Neon
    ring.Color = Colors.CrimsonGlow
    ring.Shape = Enum.PartType.Cylinder
    ring.Size = Vector3.new(0.15, 1, 1)
    ring.CFrame = CFrame.new(pos) * CFrame.Angles(0, 0, math.rad(90))
    ring.Transparency = 0.3
    ring.Parent = Workspace

    local tween = TweenService:Create(ring, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = Vector3.new(0.05, 14, 14),
        Transparency = 1
    })
    tween:Play()
    tween.Completed:Connect(function()
        ring:Destroy()
    end)
end

local function ClearRadar()
    RadarOverlay.Enabled = false
    Lighting.Ambient = OriginalLighting.Ambient
    Lighting.OutdoorAmbient = OriginalLighting.OutdoorAmbient
    Lighting.Brightness = OriginalLighting.Brightness
    Lighting.FogColor = OriginalLighting.FogColor
    Lighting.FogEnd = OriginalLighting.FogEnd
    Lighting.FogStart = OriginalLighting.FogStart

    for _, hl in pairs(Highlights) do
        if hl then hl:Destroy() end
    end
    Highlights = {}
end

local lastPulse = 0
local function ToggleRadarSense(enabled)
    if Connections.Radar then Connections.Radar:Disconnect() end
    if not enabled then
        ClearRadar()
        return
    end

    RadarOverlay.Enabled = true
    Lighting.Ambient = Color3.fromRGB(45, 5, 10)
    Lighting.OutdoorAmbient = Color3.fromRGB(35, 5, 10)
    Lighting.Brightness = 0.6
    Lighting.FogColor = Color3.fromRGB(25, 3, 6)
    Lighting.FogStart = 15
    Lighting.FogEnd = 160

    Connections.Radar = RunService.Heartbeat:Connect(function()
        if not State.RadarSense then return end
        local now = tick()
        local doPulse = (now - lastPulse) >= 1.1
        if doPulse then lastPulse = now end

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local char = plr.Character
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local hl = char:FindFirstChild("DD_RadarHighlight")
                    if not hl then
                        hl = Instance.new("Highlight")
                        hl.Name = "DD_RadarHighlight"
                        hl.FillColor = Colors.Crimson
                        hl.OutlineColor = Colors.CrimsonGlow
                        hl.FillTransparency = 0.65
                        hl.OutlineTransparency = 0
                        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        hl.Parent = char
                        table.insert(Highlights, hl)
                    end

                    if doPulse and hrp.AssemblyLinearVelocity.Magnitude > 4 then
                        SpawnSonarRing(hrp.Position - Vector3.new(0, 2.8, 0))
                    end
                end
            end
        end
    end)
end

-- 2. PARKOUR & ACROBATICS (DOUBLE JUMP + SPEED)
local jumpCount = 0
local function ToggleParkour(enabled)
    if Connections.ParkourJump then Connections.ParkourJump:Disconnect() end
    if Connections.ParkourLoop then Connections.ParkourLoop:Disconnect() end

    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if not enabled then
        if hum then
            hum.WalkSpeed = 16
            hum.JumpPower = 50
        end
        return
    end

    Connections.ParkourLoop = RunService.Heartbeat:Connect(function()
        local c = LocalPlayer.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if h and State.Parkour then
            if h.WalkSpeed < 26 then
                h.WalkSpeed = 26
            end
            if h:GetState() == Enum.HumanoidStateType.Landed then
                jumpCount = 0
            end
        end
    end)

    Connections.ParkourJump = UserInputService.JumpRequest:Connect(function()
        if not State.Parkour then return end
        local c = LocalPlayer.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if h and hrp then
            local st = h:GetState()
            if st == Enum.HumanoidStateType.Freefall and jumpCount < 1 then
                jumpCount = jumpCount + 1
                h:ChangeState(Enum.HumanoidStateType.Jumping)
                hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X * 1.15, 58, hrp.AssemblyLinearVelocity.Z * 1.15)
                SpawnSonarRing(hrp.Position - Vector3.new(0, 2.5, 0))
            end
        end
    end)
end

-- 3. BILLY CLUB GRAPPLE
local function FireBillyClub()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    local rayOrigin = Camera.CFrame.Position
    local rayDirection = Camera.CFrame.LookVector * 140
    local params = RaycastParams.new()
    params.FilterDescendantsInstances = {char}
    params.FilterType = Enum.RaycastFilterType.Exclude

    local result = Workspace:Raycast(rayOrigin, rayDirection, params)
    local targetPos = result and result.Position or (hrp.Position + Camera.CFrame.LookVector * 85 + Vector3.new(0, 20, 0))

    local dist = (targetPos - hrp.Position).Magnitude
    local cable = Instance.new("Part")
    cable.Anchored = true
    cable.CanCollide = false
    cable.Material = Enum.Material.Neon
    cable.Color = Colors.CrimsonGlow
    cable.Size = Vector3.new(0.18, 0.18, dist)
    cable.CFrame = CFrame.lookAt(hrp.Position, targetPos) * CFrame.new(0, 0, -dist / 2)
    cable.Parent = Workspace

    local dir = (targetPos - hrp.Position).Unit
    hum:ChangeState(Enum.HumanoidStateType.Jumping)
    hrp.AssemblyLinearVelocity = dir * 95 + Vector3.new(0, 22, 0)

    task.delay(0.28, function()
        if cable then cable:Destroy() end
    end)
end

GrappleActionBtn.MouseButton1Click:Connect(FireBillyClub)

local function ToggleBillyClub(enabled)
    GrappleActionBtn.Visible = enabled
end

-- 4. AUTO-DODGE REFLEX
local lastDodge = 0
local function ToggleAutoDodge(enabled)
    if Connections.Dodge then Connections.Dodge:Disconnect() end
    if not enabled then return end

    Connections.Dodge = RunService.Heartbeat:Connect(function()
        if not State.AutoDodge then return end
        if (tick() - lastDodge) < 1.2 then return end

        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local eHrp = plr.Character:FindFirstChild("HumanoidRootPart")
                if eHrp then
                    local dist = (eHrp.Position - hrp.Position).Magnitude
                    local speed = eHrp.AssemblyLinearVelocity.Magnitude
                    if dist <= 11 and speed > 18 then
                        lastDodge = tick()
                        local sideDir = (math.random(1, 2) == 1) and hrp.CFrame.RightVector or -hrp.CFrame.RightVector
                        hrp.AssemblyLinearVelocity = (sideDir * 55) + Vector3.new(0, 18, 0)
                        SpawnSonarRing(hrp.Position)
                        break
                    end
                end
            end
        end
    end)
end

-- 5. VIGILANTE MELEE COMBO
local comboStep = 1
local PunchAnimsR6 = {"rbxassetid://180435571", "rbxassetid://204062532"}
local PunchAnimsR15 = {"rbxassetid://522635514", "rbxassetid://522638767"}

local function TriggerMeleeCombo()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    local anim = Instance.new("Animation")
    local animList = (hum.RigType == Enum.HumanoidRigType.R6) and PunchAnimsR6 or PunchAnimsR15
    anim.AnimationId = animList[comboStep]
    comboStep = (comboStep % #animList) + 1

    local ok, track = pcall(function()
        return hum:LoadAnimation(anim)
    end)
    if ok and track then
        track:Play()
    end

    hrp.AssemblyLinearVelocity = hrp.CFrame.LookVector * 32 + Vector3.new(0, 6, 0)

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local eHrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if eHrp and (eHrp.Position - hrp.Position).Magnitude <= 9 then
                SpawnSonarRing(eHrp.Position)
                pcall(function()
                    eHrp.AssemblyLinearVelocity = (hrp.CFrame.LookVector * 65) + Vector3.new(0, 28, 0)
                end)
            end
        end
    end
end

ComboActionBtn.MouseButton1Click:Connect(TriggerMeleeCombo)

local function ToggleMeleeCombo(enabled)
    ComboActionBtn.Visible = enabled
end

CreateFeatureToggle("Radar Sense", "Dark red vision + ESP & sound rings", "RadarSense", ToggleRadarSense)
CreateFeatureToggle("Acrobatic Parkour", "Fast sprint + mid-air double jump", "Parkour", ToggleParkour)
CreateFeatureToggle("Billy Club Grapple", "Show GRAPPLE button to swing/launch", "BillyClub", ToggleBillyClub)
CreateFeatureToggle("Radar Auto-Dodge", "Auto side-dash when enemies rush", "AutoDodge", ToggleAutoDodge)
CreateFeatureToggle("Vigilante Melee", "Show COMBO button for rapid strikes", "MeleeCombo", ToggleMeleeCombo)

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.RightControl then
        MainFrame.Visible = not MainFrame.Visible
    elseif input.KeyCode == Enum.KeyCode.E and State.BillyClub then
        FireBillyClub()
    elseif input.KeyCode == Enum.KeyCode.F and State.MeleeCombo then
        TriggerMeleeCombo()
    end
end)
