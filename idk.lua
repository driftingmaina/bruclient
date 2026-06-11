local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")
local Camera = Workspace.CurrentCamera

-- ── NOTIFICATION SYSTEM ──────────────────────────────────────
local NotifGui = Instance.new("ScreenGui")
NotifGui.Name = "Razor_Notifs"
NotifGui.ResetOnSpawn = false
NotifGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
NotifGui.DisplayOrder = 99999
NotifGui.IgnoreGuiInset = true
pcall(function() NotifGui.Parent = CoreGui end)
if not NotifGui.Parent then NotifGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local notifQueue   = {}
local notifRunning = false
local NOTIF_W = 260
local NOTIF_H = 58
local DEFAULT_COLOR = Color3.fromRGB(157, 78, 221)

local function GetNotifAccent()
    -- Config is defined later; fall back to default if not ready yet
    return (type(Config) == "table" and Config.ThemeColor) or DEFAULT_COLOR
end

local function SendNotification(title, text)
    table.insert(notifQueue, {title = tostring(title), text = tostring(text)})
    if notifRunning then return end
    notifRunning = true

    task.spawn(function()
        while #notifQueue > 0 do
            local data = table.remove(notifQueue, 1)
            local ok, err = pcall(function()
                -- Card
                local Card = Instance.new("Frame", NotifGui)
                Card.Name = "NotifCard"
                Card.Size = UDim2.new(0, NOTIF_W, 0, NOTIF_H)
                Card.Position = UDim2.new(0.5, -NOTIF_W/2, 0, -(NOTIF_H + 10))
                Card.BackgroundColor3 = Color3.fromRGB(20, 10, 32)
                Card.BackgroundTransparency = 0.15
                Card.BorderSizePixel = 0
                Card.ZIndex = 10
                Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 12)

                -- Glow
                local Glow = Instance.new("ImageLabel", Card)
                Glow.Size = UDim2.new(1, 0, 1, 0)
                Glow.BackgroundTransparency = 1
                Glow.Image = "rbxassetid://6758962034"
                Glow.ImageColor3 = GetNotifAccent()
                Glow.ImageTransparency = 0.5
                Glow.ZIndex = 10
                Instance.new("UICorner", Glow).CornerRadius = UDim.new(0, 12)

                -- Accent bar
                local Bar = Instance.new("Frame", Card)
                Bar.Size = UDim2.new(0, 3, 0, 38)
                Bar.Position = UDim2.new(0, 8, 0.5, -19)
                Bar.BackgroundColor3 = GetNotifAccent()
                Bar.BorderSizePixel = 0
                Bar.ZIndex = 11
                Instance.new("UICorner", Bar).CornerRadius = UDim.new(1, 0)

                -- Title
                local TitleLbl = Instance.new("TextLabel", Card)
                TitleLbl.Size = UDim2.new(1, -28, 0, 22)
                TitleLbl.Position = UDim2.new(0, 18, 0, 8)
                TitleLbl.BackgroundTransparency = 1
                TitleLbl.Text = data.title
                TitleLbl.TextColor3 = GetNotifAccent()
                TitleLbl.Font = Enum.Font.GothamBold
                TitleLbl.TextSize = 12
                TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
                TitleLbl.ZIndex = 12

                -- Body
                local BodyLbl = Instance.new("TextLabel", Card)
                BodyLbl.Size = UDim2.new(1, -28, 0, 18)
                BodyLbl.Position = UDim2.new(0, 18, 0, 30)
                BodyLbl.BackgroundTransparency = 1
                BodyLbl.Text = data.text
                BodyLbl.TextColor3 = Color3.fromRGB(220, 200, 240)
                BodyLbl.Font = Enum.Font.GothamSemibold
                BodyLbl.TextSize = 11
                BodyLbl.TextXAlignment = Enum.TextXAlignment.Left
                BodyLbl.ZIndex = 12

                -- Slide in
                local slideIn = TweenService:Create(Card,
                    TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    {Position = UDim2.new(0.5, -NOTIF_W/2, 0, 14)}
                )
                slideIn:Play()
                slideIn.Completed:Wait()

                task.wait(2.4)

                -- Slide out
                local slideOut = TweenService:Create(Card,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                    {Position = UDim2.new(0.5, -NOTIF_W/2, 0, -(NOTIF_H + 10))}
                )
                slideOut:Play()
                slideOut.Completed:Wait()

                Card:Destroy()
            end)

            if not ok then
                -- Clean up any stuck card
                for _, c in pairs(NotifGui:GetChildren()) do
                    if c.Name == "NotifCard" then pcall(function() c:Destroy() end) end
                end
            end

            task.wait(0.08)
        end
        notifRunning = false
    end)
end

-- ==========================================
-- 1. SPECIFIC ANIMATION SEQUENCE
-- ==========================================

if CoreGui:FindFirstChild("Razor_Loader") then
    CoreGui["Razor_Loader"]:Destroy()
end

local Main = Instance.new("ScreenGui")
local Loader = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local Blur = Instance.new("ImageLabel")
local UICorner_2 = Instance.new("UICorner")
local quotasloader = Instance.new("TextLabel")
local Bar = Instance.new("Frame")
local UICorner_3 = Instance.new("UICorner")
local Loaded = Instance.new("Frame")
local UICorner_4 = Instance.new("UICorner")

Main.Name = "Razor_Loader"
Main.Parent = CoreGui
Main.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Main.ResetOnSpawn = false
Main.DisplayOrder = 9999

Loader.Name = "Loader"
Loader.Parent = Main
Loader.BackgroundColor3 = Color3.fromRGB(20, 12, 28)
Loader.BackgroundTransparency = 0.200
Loader.BorderColor3 = Color3.fromRGB(0, 0, 0)
Loader.BorderSizePixel = 0
Loader.Position = UDim2.new(0.436969697, 0, 0.455082744, 0)
Loader.Size = UDim2.new(0, 0, 0, 76)
Loader.Active = true

UICorner.Parent = Loader

Blur.Name = "Blur"
Blur.Parent = Loader
Blur.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Blur.BackgroundTransparency = 1.000
Blur.BorderColor3 = Color3.fromRGB(0, 0, 0)
Blur.BorderSizePixel = 0
Blur.Position = UDim2.new(-0.00483091781, 0, 0, 0)
Blur.Size = UDim2.new(0, 0, 0, 76)
Blur.Image = "http://www.roblox.com/asset/?id=6758962034"
Blur.ImageColor3 = Color3.fromRGB(157, 78, 221)
Blur.ImageTransparency = 0.550

UICorner_2.Parent = Blur

quotasloader.Name = "quotasloader"
quotasloader.Parent = Loader
quotasloader.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
quotasloader.BackgroundTransparency = 1.000
quotasloader.BorderColor3 = Color3.fromRGB(0, 0, 0)
quotasloader.BorderSizePixel = 0
quotasloader.Position = UDim2.new(0.123442277, 0, 0.157894731, 0)
quotasloader.Size = UDim2.new(0, 154, 0, 39)
quotasloader.Font = Enum.Font.JosefinSans
quotasloader.Text = "\"RAZOR\""
quotasloader.TextColor3 = Color3.fromRGB(255, 255, 255)
quotasloader.TextSize = 20.000
quotasloader.TextWrapped = true
quotasloader.TextTransparency = 1

Bar.Name = "Bar"
Bar.Parent = Loader
Bar.BackgroundColor3 = Color3.fromRGB(60, 30, 90)
Bar.BorderColor3 = Color3.fromRGB(0, 0, 0)
Bar.BorderSizePixel = 0
Bar.Position = UDim2.new(0.128272906, 0, 0.75, 0)
Bar.Size = UDim2.new(0, 154, 0, 6)
Bar.Active = true
Bar.BackgroundTransparency = 1

UICorner_3.Parent = Bar

Loaded.Name = "Loaded"
Loaded.Parent = Loader
Loaded.BackgroundColor3 = Color3.fromRGB(186, 104, 255)
Loaded.BorderColor3 = Color3.fromRGB(0, 0, 0)
Loaded.BorderSizePixel = 0
Loaded.Position = UDim2.new(0.123441979, 0, 0.75, 0)
Loaded.Size = UDim2.new(0, 0, 0, 6)
Loaded.Active = true

UICorner_4.Parent = Loaded

local popup = TweenService:Create(Loader, TweenInfo.new(0.6), {Size = UDim2.new(0, 207, 0, 76)})
popup:Play()
local popup2 = TweenService:Create(Blur, TweenInfo.new(0.6), {Size = UDim2.new(0, 207, 0, 76)})
popup2:Play()

task.wait(0.5)

TweenService:Create(quotasloader, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
task.wait(0.3)
TweenService:Create(Bar, TweenInfo.new(0.3), {BackgroundTransparency = 0}):Play()

-- Fill bar in one clean sweep
local Loading = TweenService:Create(Loaded, TweenInfo.new(2.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 154, 0, 6)})
Loading:Play()
Loading.Completed:Wait()

task.wait(0.3)

TweenService:Create(Blur,   TweenInfo.new(0.5), {ImageTransparency = 1}):Play()
TweenService:Create(Loader, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
TweenService:Create(Bar,    TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
TweenService:Create(Loaded, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()

task.wait(0.2)

local trans = TweenService:Create(quotasloader, TweenInfo.new(0.5), {TextTransparency = 1})
trans:Play()
trans.Completed:Wait()
Main:Destroy()
SendNotification("Razor", "Loaded! Press INSERT to open.")


-- ==========================================
-- 2. MAIN CORE MASTER INTERFACE ENVIRONMENT
-- ==========================================

if CoreGui:FindFirstChild("Razor_Master") then
    CoreGui["Razor_Master"]:Destroy()
end

local SelectedPlayerName = ""
local UtilityConnection = nil

local Flags = {
    AutoEverything = false,   
    MegaSpeed = false,
    AutoRebirth = false,
    AutoClicker = false,
    KeyboardSpeed = false,
    EspActive = false,
    EspNames = false,
    EspTracers = false,
    EspHealth = false,
    EspInventory = false,
    EspMM2Roles = false,
    FullBright = false,
    NoFog = false,
    NoClipManual = false,
    InfiniteJump = false,
    FlyHack = false,
    StreamerMode = false,
    Watermark = false,
    ArsenalAimbot = false,
    ArsenalSilentAim = false,
    ArsenalNoRecoil = false,
    ArsenalInfAmmo = false,
    ArsenalFireRate = false,
    ArsenalTeamCheck = true,
    ArsenalDrawFov = false,
    PiggybackActive = false,
    AttachActive = false,
    MeatbeatActive = false,
    -- MM2
    MM2AutoKill = false,
    MM2Aimbot = false,
    MM2AutoShoot = false,
    MM2AutoPickupGun = false,
    MM2SheriffAutoShoot = false,
    MM2InnocentGodMode = false,
    MM2SpeedKill = false,
    BrokenArm = false
}

local Config = {
    SpeedValue = 200,
    JumpPowerValue = 50,
    FlySpeedValue = 50,
    -- ThemeColor drives ALL colors: ESP, accent, sliders, notifications, glow
    ThemeColor = Color3.fromRGB(157, 78, 221),
    EspColor = Color3.fromRGB(157, 78, 221),
    AccentPurple = Color3.fromRGB(123, 44, 191),
    BackgroundBlack = Color3.fromRGB(24, 12, 36),
    PanelBlack = Color3.fromRGB(32, 16, 48),
    ComponentBlack = Color3.fromRGB(44, 22, 64),
    KeyboardKey = "e",
    KeyboardDelay = 0.05,
    SimulationDelay = 0.4,
    ArsenalSensitivity = 0.03,
    ArsenalAimPart = "Head",
    ArsenalFovSize = 55
}

-- ── CLIENT MEMORY (saves theme color per executor/machine) ──
-- Uses writefile/readfile so color persists across sessions
local SAVE_PATH = "razor_config.json"
local function SaveConfig()
    pcall(function()
        if writefile then
            writefile(SAVE_PATH, string.format('{"r":%.3f,"g":%.3f,"b":%.3f}',
                Config.ThemeColor.R, Config.ThemeColor.G, Config.ThemeColor.B))
        end
    end)
end
local function LoadConfig()
    pcall(function()
        if readfile and isfile and isfile(SAVE_PATH) then
            local raw = readfile(SAVE_PATH)
            local r,g,b = raw:match('"r":([%d%.]+).*"g":([%d%.]+).*"b":([%d%.]+)')
            if r then
                local col = Color3.new(tonumber(r), tonumber(g), tonumber(b))
                Config.ThemeColor  = col
                Config.EspColor    = col
                Config.AccentPurple = col
            end
        end
    end)
end
LoadConfig() -- apply saved color immediately on load

-- Master function: applies ThemeColor to every UI element that was registered
local ThemeCallbacks = {}
local function RegisterTheme(fn) table.insert(ThemeCallbacks, fn) end

-- Derive dark tinted versions of the theme color for backgrounds
local function DeriveColors(col)
    local h, s, v = Color3.toHSV(col)
    return {
        bg    = Color3.fromHSV(h, math.min(s, 0.6), 0.09),   -- very dark tinted bg
        panel = Color3.fromHSV(h, math.min(s, 0.5), 0.13),   -- slightly lighter panel
        comp  = Color3.fromHSV(h, math.min(s, 0.4), 0.18),   -- component/input bg
    }
end

local function ApplyTheme(col)
    Config.ThemeColor   = col
    Config.EspColor     = col
    Config.AccentPurple = col
    local dc = DeriveColors(col)
    Config.BackgroundBlack = dc.bg
    Config.PanelBlack      = dc.panel
    Config.ComponentBlack  = dc.comp
    for _, fn in ipairs(ThemeCallbacks) do pcall(fn, col, dc) end
    SaveConfig()
end

local CachedPad = nil
local keySpamConn = nil
local CurrentGameMode = "Universal"
local HoldingAimKey = false

local function DetectGameContext()
    local GameMappings = {
        ClickerSims = {1537690962, 6299805723, 9132642273}, 
        Obbies = {275837563, 14238515053},
        Arsenal = {286090429},
        MM2 = {142823291}
    }
    for category, ids in pairs(GameMappings) do
        if table.find(ids, game.PlaceId) then
            CurrentGameMode = category
            return category
        end
    end
    if Workspace:FindFirstChild("Stages") or Workspace:FindFirstChild("Checkpoints") then
        CurrentGameMode = "ObbyDetected"
    elseif ReplicatedStorage:FindFirstChild("Remotes") and (ReplicatedStorage.Remotes:FindFirstChild("Click") or ReplicatedStorage.Remotes:FindFirstChild("Rebirth")) then
        CurrentGameMode = "SimulatorDetected"
    else
        CurrentGameMode = "Universal"
    end
    return CurrentGameMode
end
DetectGameContext()

-- Dynamic Role Detection for Murder Mystery 2
local function GetMM2Role(plr)
    if not plr or not plr.Character then return "Innocent", Color3.fromRGB(0, 255, 100) end
    
    -- Check inventory or active weapon character attachments
    local backpack = plr:FindFirstChildOfClass("Backpack")
    local character = plr.Character
    
    local hasKnife = (backpack and backpack:FindFirstChild("Knife")) or (character and character:FindFirstChild("Knife"))
    local hasGun = (backpack and backpack:FindFirstChild("Gun")) or (character and character:FindFirstChild("Gun"))
    
    if hasKnife then
        return "Murderer", Color3.fromRGB(255, 50, 50)
    elseif hasGun then
        return "Sheriff", Color3.fromRGB(50, 150, 255)
    end
    
    return "Innocent", Color3.fromRGB(0, 255, 100)
end

local function ScanForStages()
    local foundStages = {}
    local trackingMap = {}
    local function extractNumber(str)
        if not str then return nil end
        local num = str:match("%d+")
        return num and tonumber(num) or nil
    end
    local scanSource = Workspace
    if CurrentGameMode == "ObbyDetected" and Workspace:FindFirstChild("Stages") then
        scanSource = Workspace.Stages
    elseif CurrentGameMode == "ObbyDetected" and Workspace:FindFirstChild("Checkpoints") then
        scanSource = Workspace.Checkpoints
    end
    for _, obj in pairs(scanSource:GetDescendants()) do
        local detectedStageNum = nil
        local targetPart = nil
        if obj:IsA("BasePart") then
            local name = obj.Name:lower()
            local parent = obj.Parent
            local parentName = parent and parent.Name:lower() or ""
            if tonumber(obj.Name) then
                detectedStageNum = tonumber(obj.Name)
                targetPart = obj
            elseif name:find("level") or name:find("stage") or name:find("checkpoint") or name:find("zone") or name:find("pad") then
                detectedStageNum = extractNumber(obj.Name)
                targetPart = obj
            elseif parentName:find("level") or parentName:find("stage") or parentName:find("checkpoint") or tonumber(parent.Name) then
                detectedStageNum = extractNumber(parent.Name)
                targetPart = obj
            end
        end
        if detectedStageNum and targetPart and targetPart:IsA("BasePart") then
            if not trackingMap[detectedStageNum] then
                trackingMap[detectedStageNum] = true
                table.insert(foundStages, {
                    Name = "Level " .. tostring(detectedStageNum),
                    Position = targetPart.Position,
                    SortOrder = detectedStageNum
                })
            end
        end
    end
    table.sort(foundStages, function(a, b) return a.SortOrder < b.SortOrder end)
    if #foundStages == 0 then
        table.insert(foundStages, {Name = "Spawn Core Base", Position = Vector3.new(0, 5, 0), SortOrder = 1})
    end
    return foundStages
end

local function Get5KPad()
    if CachedPad and CachedPad.Parent then return CachedPad end
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and obj.CanTouch then
            local name = (obj.Name .. (obj.Parent and obj.Parent.Name or "")):lower()
            if name:find("win") or name:find("5k") or name:find("5000") or name:find("reward") or name:find("pad") then
                CachedPad = obj
                return obj
            end
        end
    end
    return nil
end

local function FireWinRemotes()
    for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
        if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
            local rName = remote.Name:lower()
            if rName:find("win") or rName:find("claim") or rName:find("reward") or rName:find("complete") or rName:find("addwin") then
                pcall(function()
                    if remote:IsA("RemoteEvent") then remote:FireServer() else remote:InvokeServer() end
                end)
            end
        end
    end
end

local function TeleportToLocation(targetVector3)
    pcall(function()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            hrp.CFrame = CFrame.new(targetVector3 + Vector3.new(0, 3, 0))
        end
    end)
end

local FovCircle = Drawing.new("Circle")
local function GetClosestPlayer()
    local Target = nil
    local MaxDistance = Config.ArsenalFovSize
    for _, v in next, Players:GetPlayers() do
        if v.Name ~= LocalPlayer.Name and v.Character and v.Character:FindFirstChild("HumanoidRootPart") and v.Character:FindFirstChild("Humanoid") then
            if v.Character.Humanoid.Health ~= 0 then
                if not Flags.ArsenalTeamCheck or (Flags.ArsenalTeamCheck and v.Team ~= LocalPlayer.Team) then
                    local ScreenPoint, OnScreen = Camera:WorldToScreenPoint(v.Character.HumanoidRootPart.Position)
                    if OnScreen then
                        local MouseLocation = UserInputService:GetMouseLocation()
                        local VectorDistance = (Vector2.new(MouseLocation.X, MouseLocation.Y) - Vector2.new(ScreenPoint.X, ScreenPoint.Y)).Magnitude
                        if VectorDistance < MaxDistance then
                            MaxDistance = VectorDistance
                            Target = v
                        end
                    end
                end
            end
        end
    end
    return Target
end

UserInputService.InputBegan:Connect(function(Input, Processed)
    if not Processed and Input.UserInputType == Enum.UserInputType.MouseButton2 then HoldingAimKey = true end
end)
UserInputService.InputEnded:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton2 then HoldingAimKey = false end
end)

task.spawn(function()
    while true do
        task.wait(1)
        if Flags.ArsenalNoRecoil then
            pcall(function()
                for _, v in pairs(ReplicatedStorage.Weapons:GetDescendants()) do
                    if v.Name == "RecoilControl" or v.Name == "MaxSpread" then v.Value = 0 end
                end
            end)
        end
        if Flags.ArsenalFireRate then
            pcall(function()
                for _, v in pairs(ReplicatedStorage.Weapons:GetDescendants()) do
                    if v.Name == "Auto" then v.Value = true end
                    if v.Name == "FireRate" then v.Value = 0.02 end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        if Flags.ArsenalInfAmmo then
            pcall(function()
                local clientVars = LocalPlayer.PlayerGui.GUI.Client.Variables
                clientVars.ammocount.Value = 999
                clientVars.ammocount2.Value = 999
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        if Flags.ArsenalSilentAim then
            pcall(function()
                for _, v in pairs(Players:GetPlayers()) do
                    if v.Name ~= LocalPlayer.Name and v.Character then
                        local parts = {"RightUpperLeg", "LeftUpperLeg", "HeadHB", "HumanoidRootPart"}
                        for _, pName in pairs(parts) do
                            local part = v.Character:FindFirstChild(pName)
                            if part then
                                part.CanCollide = false
                                part.Transparency = 10
                                part.Size = Vector3.new(13, 13, 13)
                            end
                        end
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        if Flags.AutoEverything then
            pcall(function()
                local stages = ScanForStages()
                for i = 1, #stages do
                    if not Flags.AutoEverything then break end
                    local targetStage = stages[i]
                    if targetStage then
                        TeleportToLocation(targetStage.Position)
                        task.wait(Config.SimulationDelay)
                    end
                end
                local pad = Get5KPad()
                if pad and Flags.AutoEverything then
                    TeleportToLocation(pad.Position)
                    task.wait(0.1)
                    VirtualUser:ClickButton1(Vector2.new(0,0))
                    FireWinRemotes()
                end
            end)
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if Flags.MegaSpeed and not Flags.AutoEverything then
        pcall(function()
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.MoveDirection.Magnitude > 0 then
                local velocity = hum.MoveDirection * Config.SpeedValue
                hrp.AssemblyLinearVelocity = Vector3.new(velocity.X, hrp.AssemblyLinearVelocity.Y, velocity.Z)
            end
        end)
    end
end)

RunService.Stepped:Connect(function()
    if Flags.AutoEverything or Flags.NoClipManual then
        pcall(function()
            local char = LocalPlayer.Character
            if char then
                for _, part in pairs(char:GetChildren()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.3)
        if Flags.AutoRebirth then
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") and (remote.Name:lower():find("rebirth") or remote.Name:lower():find("prestige") or remote.Name:lower():find("pass") or remote.Name:lower():find("super")) then
                    pcall(remote.FireServer, remote)
                end
            end
        end
        if Flags.AutoClicker then
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") and (remote.Name:lower():find("click") or remote.Name:lower():find("tap") or remote.Name:lower():find("punch") or remote.Name:lower():find("swing")) then
                    pcall(remote.FireServer, remote)
                end
            end
        end
    end
end)

local function startKeySpam()
    if keySpamConn then keySpamConn:Disconnect() end
    keySpamConn = RunService.Heartbeat:Connect(function()
        if not Flags.KeyboardSpeed then return end
        local keyChar = Config.KeyboardKey:lower():sub(1, 1)
        pcall(function()
            VirtualUser:KeyDown(keyChar)
            VirtualUser:KeyUp(keyChar)
        end)
    end)
end
startKeySpam() -- start loop immediately; flag check is inside

UserInputService.JumpRequest:Connect(function()
    if Flags.InfiniteJump then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

RunService.RenderStepped:Connect(function()
    if Flags.FlyHack then
        pcall(function()
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local dir = Vector3.new(0,0,0)
                local cam = Workspace.CurrentCamera
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
                if dir.Magnitude > 0 then dir = dir.Unit end
                hrp.AssemblyLinearVelocity = dir * Config.FlySpeedValue
            end
        end)
    end
end)

local EspFolder = Instance.new("Folder", Workspace)
local OriginalFogStart, OriginalFogEnd = Lighting.FogStart, Lighting.FogEnd
local OriginalBrightness = Lighting.Brightness

-- All ESP drawn via Drawing API each frame - works universally in every game
local EspDrawings = {}
local function ClearEspDrawings()
    for _, d in pairs(EspDrawings) do
        pcall(function() d:Remove() end)
    end
    EspDrawings = {}
end

local function D(class, props)
    if not Drawing then return nil end
    local ok, d = pcall(Drawing.new, class)
    if not ok or not d then return nil end
    pcall(function()
        for k, v in pairs(props) do d[k] = v end
        d.Visible = true
    end)
    table.insert(EspDrawings, d)
    return d
end

-- Fast universal bounds: samples the head top, foot bottom, and shoulder width
-- Works on R6, R15, and any custom rig in any game
local function GetBounds(char, hrp)
    local cam = Camera
    -- Find the highest and lowest Y points using character extents
    local rootPos = hrp.Position
    local hum = char:FindFirstChildOfClass("Humanoid")
    local hipHeight = hum and hum.HipHeight or 2
    local charHeight = hipHeight * 2 + 1.5
    local charWidth  = 2.2

    -- 6 sample points: top, bottom, and 4 sides at mid height
    local top    = rootPos + Vector3.new(0,  charHeight * 0.5 + 0.3, 0)
    local bottom = rootPos + Vector3.new(0, -charHeight * 0.5,       0)
    local left   = rootPos + Vector3.new(-charWidth, 0, 0)
    local right  = rootPos + Vector3.new( charWidth, 0, 0)

    local pts = {top, bottom, left, right,
        rootPos + Vector3.new(-charWidth,  charHeight*0.5, 0),
        rootPos + Vector3.new( charWidth,  charHeight*0.5, 0),
        rootPos + Vector3.new(-charWidth, -charHeight*0.5, 0),
        rootPos + Vector3.new( charWidth, -charHeight*0.5, 0),
    }

    local minX, minY = math.huge, math.huge
    local maxX, maxY = -math.huge, -math.huge
    local any = false
    for _, pt in ipairs(pts) do
        local sp, on = cam:WorldToViewportPoint(pt)
        if on then
            any = true
            if sp.X < minX then minX = sp.X end
            if sp.X > maxX then maxX = sp.X end
            if sp.Y < minY then minY = sp.Y end
            if sp.Y > maxY then maxY = sp.Y end
        end
    end
    if not any then return nil end
    return minX - 1, minY - 1, maxX + 1, maxY + 1
end

RunService.RenderStepped:Connect(function()
    ClearEspDrawings()

    FovCircle.Position = Vector2.new(UserInputService:GetMouseLocation().X, UserInputService:GetMouseLocation().Y)
    FovCircle.Radius = Config.ArsenalFovSize
    FovCircle.Color = Config.EspColor
    FovCircle.Visible = Flags.ArsenalDrawFov
    FovCircle.NumSides = 64
    FovCircle.Filled = false
    FovCircle.Transparency = Flags.ArsenalDrawFov and 0 or 1
    FovCircle.Thickness = 1

    if HoldingAimKey and Flags.ArsenalAimbot then
        local targetPlr = GetClosestPlayer()
        if targetPlr and targetPlr.Character and targetPlr.Character:FindFirstChild(Config.ArsenalAimPart) then
            TweenService:Create(Camera, TweenInfo.new(Config.ArsenalSensitivity, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                CFrame = CFrame.new(Camera.CFrame.Position, targetPlr.Character[Config.ArsenalAimPart].Position)
            }):Play()
        end
    end

    if Flags.FullBright then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
    else
        Lighting.Brightness = OriginalBrightness
    end
    if Flags.NoFog then Lighting.FogEnd = 999999 else Lighting.FogEnd = OriginalFogEnd end

    if not Flags.EspActive then return end

    for _, p in pairs(Players:GetPlayers()) do
        if p == LocalPlayer then continue end
        local char = p.Character
        if not char then continue end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then continue end

        local espColor = Config.EspColor
        local displayRoleName = ""
        if Flags.EspMM2Roles then
            local role, roleColor = GetMM2Role(p)
            espColor = roleColor
            displayRoleName = " [" .. role .. "]"
        end

        local hum = char:FindFirstChildOfClass("Humanoid")
        local healthPct = hum and math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1) or 1
        local hpR = math.floor(255 * (1 - healthPct))
        local hpG = math.floor(255 * healthPct)
        local healthColor = Color3.fromRGB(hpR, hpG, 50)

        local x1, y1, x2, y2 = GetBounds(char, hrp)
        if not x1 then continue end
        local bw = x2 - x1
        local bh = y2 - y1
        local cs = math.min(bw, bh) * 0.22

        -- Box outline
        local W = Color3.new(1,1,1)
        D("Line", {From=Vector2.new(x1,y1), To=Vector2.new(x2,y1), Color=espColor, Thickness=1.2, Transparency=1})
        D("Line", {From=Vector2.new(x1,y2), To=Vector2.new(x2,y2), Color=espColor, Thickness=1.2, Transparency=1})
        D("Line", {From=Vector2.new(x1,y1), To=Vector2.new(x1,y2), Color=espColor, Thickness=1.2, Transparency=1})
        D("Line", {From=Vector2.new(x2,y1), To=Vector2.new(x2,y2), Color=espColor, Thickness=1.2, Transparency=1})

        -- Corner ticks (white)
        D("Line", {From=Vector2.new(x1,y1),       To=Vector2.new(x1+cs,y1),    Color=W, Thickness=2, Transparency=1})
        D("Line", {From=Vector2.new(x1,y1),       To=Vector2.new(x1,y1+cs),    Color=W, Thickness=2, Transparency=1})
        D("Line", {From=Vector2.new(x2,y1),       To=Vector2.new(x2-cs,y1),    Color=W, Thickness=2, Transparency=1})
        D("Line", {From=Vector2.new(x2,y1),       To=Vector2.new(x2,y1+cs),    Color=W, Thickness=2, Transparency=1})
        D("Line", {From=Vector2.new(x1,y2),       To=Vector2.new(x1+cs,y2),    Color=W, Thickness=2, Transparency=1})
        D("Line", {From=Vector2.new(x1,y2),       To=Vector2.new(x1,y2-cs),    Color=W, Thickness=2, Transparency=1})
        D("Line", {From=Vector2.new(x2,y2),       To=Vector2.new(x2-cs,y2),    Color=W, Thickness=2, Transparency=1})
        D("Line", {From=Vector2.new(x2,y2),       To=Vector2.new(x2,y2-cs),    Color=W, Thickness=2, Transparency=1})

        -- Health bar (left side, vertical)
        local barH = bh * healthPct
        D("Line", {From=Vector2.new(x1-5,y1), To=Vector2.new(x1-5,y2),         Color=Color3.fromRGB(30,10,50), Thickness=3, Transparency=1})
        D("Line", {From=Vector2.new(x1-5,y2), To=Vector2.new(x1-5,y2-barH),    Color=healthColor, Thickness=3, Transparency=1})

        -- Text stack above box
        local cx = x1 + bw * 0.5
        local ty = y1 - 14

        if Flags.EspNames then
            local nameStr = (Flags.StreamerMode and "???" or p.DisplayName) .. displayRoleName
            D("Text", {Text=nameStr, Position=Vector2.new(cx+1,ty+1), Color=Color3.new(0,0,0), Size=13, Font=Drawing.Fonts.GothamBold, Center=true, Outline=false, Transparency=1})
            D("Text", {Text=nameStr, Position=Vector2.new(cx,ty),     Color=espColor,           Size=13, Font=Drawing.Fonts.GothamBold, Center=true, Outline=false, Transparency=1})
            ty -= 13
        end

        if Flags.EspHealth then
            local hpStr = hum and string.format("HP %d/%d", math.floor(hum.Health), math.floor(hum.MaxHealth)) or "HP ?"
            D("Text", {Text=hpStr, Position=Vector2.new(cx+1,ty+1), Color=Color3.new(0,0,0), Size=12, Font=Drawing.Fonts.Gotham, Center=true, Outline=false, Transparency=1})
            D("Text", {Text=hpStr, Position=Vector2.new(cx,ty),     Color=healthColor,         Size=12, Font=Drawing.Fonts.Gotham, Center=true, Outline=false, Transparency=1})
            ty -= 13
        end

        if Flags.EspInventory then
            local invItems = {}
            local bp = p:FindFirstChildOfClass("Backpack")
            if bp then
                for _, tool in pairs(bp:GetChildren()) do
                    if tool:IsA("Tool") then table.insert(invItems, tool.Name) end
                end
            end
            for _, tool in pairs(char:GetChildren()) do
                if tool:IsA("Tool") then table.insert(invItems, ">" .. tool.Name) end
            end
            local invStr = #invItems > 0 and table.concat(invItems, "  ") or "empty"
            D("Text", {Text=invStr, Position=Vector2.new(cx+1,ty+1), Color=Color3.new(0,0,0),        Size=11, Font=Drawing.Fonts.Gotham, Center=true, Outline=false, Transparency=1})
            D("Text", {Text=invStr, Position=Vector2.new(cx,ty),     Color=Color3.fromRGB(210,185,240), Size=11, Font=Drawing.Fonts.Gotham, Center=true, Outline=false, Transparency=1})
        end

        if Flags.EspTracers then
            local bot = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y)
            D("Line", {From=bot, To=Vector2.new(x1 + bw*0.5, y2), Color=espColor, Thickness=1, Transparency=1})
        end
    end
end)

local function GetTargetCharacter()
    if SelectedPlayerName == "" then return nil end
    local p = Players:FindFirstChild(SelectedPlayerName)
    return p and p.Character or nil
end

local function HandleUtilityLoops()
    if UtilityConnection then UtilityConnection:Disconnect(); UtilityConnection = nil end
    UtilityConnection = RunService.Heartbeat:Connect(function()
        local myChar = LocalPlayer.Character
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        local targetChar = GetTargetCharacter()
        local targetRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
        if not myRoot or not targetRoot then return end
        if Flags.PiggybackActive then
            myRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 3.5, 0.5)
            myRoot.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        elseif Flags.AttachActive then
            myRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, -2.5)
            myRoot.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        elseif Flags.MeatbeatActive then
            local t = tick()
            local speed   = 10
            local thrust  = 0.6  -- how far in/out each pump goes
            local sineVal = math.sin(t * speed) * thrust
            -- sit behind them, same facing direction, thrust toward/away on Z
            myRoot.CFrame = targetRoot.CFrame
                * CFrame.new(0, 0, 1.0 + sineVal)
            myRoot.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end
    end)
end

-- ============================================================
-- MM2 CHEAT ENGINE
-- ============================================================

local MM2AimbotConn = nil
local MM2AutoKillConn = nil
local MM2PickupConn = nil
local MM2SheriffConn = nil

-- Helper: find the murderer knife tool and its kill remote
local function MM2GetKnifeRemote()
    local function searchIn(parent)
        for _, tool in pairs(parent:GetChildren()) do
            if tool:IsA("Tool") then
                -- MM2 knife kill remotes are named "Killed", "Slash", "Stab", "RemoteEvent"
                for _, child in pairs(tool:GetChildren()) do
                    if child:IsA("RemoteEvent") then
                        return child, tool
                    end
                end
            end
        end
        return nil, nil
    end
    local r, t = searchIn(LocalPlayer.Character or {})
    if r then return r, t end
    return searchIn(LocalPlayer:FindFirstChildOfClass("Backpack") or {})
end

-- Helper: find a dropped gun in workspace
local function MM2FindGun()
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("Tool") then
            local n = obj.Name:lower()
            if n:find("gun") or n:find("revolver") or n:find("sheriff") or n:find("hero") then
                return obj
            end
        end
    end
    return nil
end

-- Helper: get closest non-local player's HRP
local function MM2GetClosestTarget(ignoreSelf)
    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myRoot then return nil end
    local closest, closestDist = nil, math.huge
    for _, p in pairs(Players:GetPlayers()) do
        if p == LocalPlayer then continue end
        if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local dist = (p.Character.HumanoidRootPart.Position - myRoot.Position).Magnitude
                if dist < closestDist then
                    closestDist = dist
                    closest = p
                end
            end
        end
    end
    return closest
end

-- MM2 Aimbot loop (locks camera to nearest player)
local function StartMM2Aimbot()
    if MM2AimbotConn then MM2AimbotConn:Disconnect() end
    MM2AimbotConn = RunService.RenderStepped:Connect(function()
        if not Flags.MM2Aimbot then return end
        local target = MM2GetClosestTarget()
        if target and target.Character then
            local head = target.Character:FindFirstChild("Head") or target.Character:FindFirstChild("HumanoidRootPart")
            if head then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, head.Position)
            end
        end
    end)
end

-- MM2 Auto Kill (murderer): equips knife and fires kill remote on nearest player
local function StartMM2AutoKill()
    if MM2AutoKillConn then MM2AutoKillConn:Disconnect() end
    MM2AutoKillConn = RunService.Heartbeat:Connect(function()
        if not Flags.MM2AutoKill then return end
        local myChar = LocalPlayer.Character
        if not myChar then return end
        local myRoot = myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end

        local hasKnife = false
        for _, t in pairs(myChar:GetChildren()) do
            if t:IsA("Tool") and t.Name == "Knife" then hasKnife = true; break end
        end
        if not hasKnife then
            local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
            if bp then
                local knife = bp:FindFirstChild("Knife")
                if knife then knife.Parent = myChar end
            end
        end

        local target = MM2GetClosestTarget()
        if not target or not target.Character then return end
        local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
        if not targetRoot then return end

        if Flags.MM2SpeedKill then
            pcall(function() myRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 1.8) end)
        end

        local remote, _ = MM2GetKnifeRemote()
        if remote then
            pcall(function() remote:FireServer(targetRoot.Position) end)
        end
    end)
end

-- MM2 Auto Shoot (murderer shoots gun if they have one)
local function StartMM2AutoShoot()
    task.spawn(function()
        while Flags.MM2AutoShoot do
            local myChar = LocalPlayer.Character
            if myChar then
                for _, tool in pairs(myChar:GetChildren()) do
                    if tool:IsA("Tool") then
                        local fireRemote = tool:FindFirstChild("Fire") or tool:FindFirstChild("Shoot") or tool:FindFirstChild("Use")
                        if fireRemote and fireRemote:IsA("RemoteEvent") then
                            local target = MM2GetClosestTarget()
                            if target and target.Character then
                                local head = target.Character:FindFirstChild("Head")
                                if head then
                                    pcall(function() fireRemote:FireServer(head.Position) end)
                                end
                            end
                        end
                    end
                end
            end
            task.wait(0.12)
        end
    end)
end

-- MM2 Auto Pickup Gun (innocent/sheriff): runs to nearest dropped gun and picks it up
local function StartMM2AutoPickup()
    task.spawn(function()
        while Flags.MM2AutoPickupGun do
            local myChar = LocalPlayer.Character
            local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
            if myRoot then
                local gun = MM2FindGun()
                if gun and gun.Parent == Workspace then
                    -- Teleport to gun and pick it up
                    local gHandle = gun:FindFirstChildOfClass("BasePart") or gun:FindFirstChild("Handle")
                    if gHandle then
                        myRoot.CFrame = CFrame.new(gHandle.Position)
                        task.wait(0.1)
                        gun.Parent = LocalPlayer.Character
                    end
                end
            end
            task.wait(0.5)
        end
    end)
end

-- MM2 Sheriff Auto Shoot (as sheriff: auto aims and fires at murderer)
local function StartMM2SheriffShoot()
    task.spawn(function()
        while Flags.MM2SheriffAutoShoot do
            local myChar = LocalPlayer.Character
            if myChar then
                for _, tool in pairs(myChar:GetChildren()) do
                    if tool:IsA("Tool") and (tool.Name:lower():find("gun") or tool.Name:lower():find("sheriff") or tool.Name:lower():find("revolver")) then
                        local fireRemote = tool:FindFirstChild("Fire") or tool:FindFirstChild("Shoot") or tool:FindFirstChild("FireBullet")
                        if fireRemote and fireRemote:IsA("RemoteEvent") then
                            local target = MM2GetClosestTarget()
                            if target and target.Character then
                                local head = target.Character:FindFirstChild("Head") or target.Character:FindFirstChild("HumanoidRootPart")
                                if head then
                                    -- Aim camera at target first
                                    Camera.CFrame = CFrame.new(Camera.CFrame.Position, head.Position)
                                    task.wait(0.05)
                                    pcall(function() fireRemote:FireServer(head.Position) end)
                                end
                            end
                        end
                    end
                end
            end
            task.wait(0.15)
        end
    end)
end

-- Innocent Godmode: keeps resetting health to max each frame via humanoid
RunService.Heartbeat:Connect(function()
    if not Flags.MM2InnocentGodMode then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.Health = hum.MaxHealth
    end
end)

-- Start persistent aimbot loop
StartMM2Aimbot()

-- ============================================================
-- WATERMARK — Razor Client branded HUD + active module list
-- ============================================================

local WatermarkGui = Instance.new("ScreenGui")
WatermarkGui.Name = "Razor_Watermark"
WatermarkGui.ResetOnSpawn = false
WatermarkGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
WatermarkGui.DisplayOrder = 99997
WatermarkGui.IgnoreGuiInset = true
pcall(function() WatermarkGui.Parent = CoreGui end)
if not WatermarkGui.Parent then WatermarkGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

-- Root container — top right, stacks downward
local WMRoot = Instance.new("Frame", WatermarkGui)
WMRoot.Name = "WMRoot"
WMRoot.BackgroundTransparency = 1
WMRoot.AnchorPoint = Vector2.new(1, 0)
WMRoot.Position = UDim2.new(1, -10, 0, 10)
WMRoot.Size = UDim2.new(0, 280, 1, 0)
WMRoot.ZIndex = 10
WMRoot.Visible = false

local WMRootLayout = Instance.new("UIListLayout", WMRoot)
WMRootLayout.SortOrder = Enum.SortOrder.LayoutOrder
WMRootLayout.Padding = UDim.new(0, 2)
WMRootLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
WMRootLayout.FillDirection = Enum.FillDirection.Vertical

-- ── LOGO HEADER ──────────────────────────────────────────────
local WMLogoFrame = Instance.new("ImageLabel", WMRoot)
WMLogoFrame.Size = UDim2.new(0, 280, 0, 100)
WMLogoFrame.BackgroundTransparency = 1
WMLogoFrame.Image = "rbxassetid://100271500553296"
WMLogoFrame.ScaleType = Enum.ScaleType.Fit
WMLogoFrame.LayoutOrder = 0
WMLogoFrame.ZIndex = 10

-- ── MODULE ARRAY ─────────────────────────────────────────────
local WM_MODULES = {
    {flag="EspActive",          label="ESP"},
    {flag="EspNames",           label="Names"},
    {flag="EspHealth",          label="Healthbar"},
    {flag="EspInventory",       label="Inventory"},
    {flag="EspTracers",         label="Tracers"},
    {flag="ArsenalAimbot",      label="Aimbot"},
    {flag="ArsenalSilentAim",   label="Silent Aim"},
    {flag="ArsenalDrawFov",     label="FOV Circle"},
    {flag="ArsenalNoRecoil",    label="No Recoil"},
    {flag="ArsenalInfAmmo",     label="Inf Ammo"},
    {flag="MegaSpeed",          label="Speed"},
    {flag="InfiniteJump",       label="Inf Jump"},
    {flag="FlyHack",            label="Fly"},
    {flag="NoClipManual",       label="NoClip"},
    {flag="GodMode",            label="God Mode"},
    {flag="FullBright",         label="Fullbright"},
    {flag="NoFog",              label="No Fog"},
    {flag="AutoEverything",     label="Auto Farm"},
    {flag="AutoRebirth",        label="Auto Rebirth"},
    {flag="AutoClicker",        label="Auto Click"},
    {flag="KeyboardSpeed",      label="Key Spam"},
    {flag="MM2AutoKill",        label="Auto Kill"},
    {flag="MM2Aimbot",          label="MM2 Aimbot"},
    {flag="MM2SpeedKill",       label="Speed Kill"},
    {flag="MM2SheriffAutoShoot",label="Sheriff Shoot"},
    {flag="MM2AutoPickupGun",   label="Auto Pickup"},
    {flag="PiggybackActive",    label="Piggyback"},
    {flag="MeatbeatActive",     label="Meatbeat"},
}

-- Pre-build one row per module
local WMRowPool = {}
for i, mod in ipairs(WM_MODULES) do
    local Row = Instance.new("Frame", WMRoot)
    Row.Size = UDim2.new(0, 280, 0, 18)
    Row.BackgroundColor3 = Color3.fromRGB(8, 4, 16)
    Row.BackgroundTransparency = 0.3
    Row.BorderSizePixel = 0
    Row.LayoutOrder = i
    Row.Visible = false
    Row.ZIndex = 10
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 4)

    -- Left color bar (theme)
    local Bar = Instance.new("Frame", Row)
    Bar.Size = UDim2.new(0, 2, 1, -4)
    Bar.Position = UDim2.new(0, 0, 0, 2)
    Bar.BackgroundColor3 = GetNotifAccent()
    Bar.BorderSizePixel = 0
    Bar.ZIndex = 11
    Instance.new("UICorner", Bar).CornerRadius = UDim.new(1, 0)
    RegisterTheme(function(col) Bar.BackgroundColor3 = col end)

    -- Module name
    local Lbl = Instance.new("TextLabel", Row)
    Lbl.Size = UDim2.new(1, -10, 1, 0)
    Lbl.Position = UDim2.new(0, 7, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = mod.label
    Lbl.TextColor3 = Color3.fromRGB(230, 225, 240)
    Lbl.Font = Enum.Font.GothamSemibold
    Lbl.TextSize = 10
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.ZIndex = 11

    WMRowPool[i] = {row = Row, flag = mod.flag}
end

-- Update visibility each heartbeat
RunService.Heartbeat:Connect(function()
    if not Flags.Watermark then
        WMRoot.Visible = false
        return
    end
    WMRoot.Visible = true
    for _, entry in ipairs(WMRowPool) do
        entry.row.Visible = Flags[entry.flag] == true
    end
end)

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "Razor_Master"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 620, 0, 440)
MainFrame.Position = UDim2.new(0.5, -310, 0.5, -220)
MainFrame.BackgroundColor3 = Config.BackgroundBlack
MainFrame.BackgroundTransparency = 0.250
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

local MenuBlurGlow = Instance.new("ImageLabel", MainFrame)
MenuBlurGlow.Name = "MenuBlurGlow"
MenuBlurGlow.Size = UDim2.new(1, 0, 1, 0)
MenuBlurGlow.Position = UDim2.new(0, 0, 0, 0)
MenuBlurGlow.BackgroundTransparency = 1.000
MenuBlurGlow.Image = "http://www.roblox.com/asset/?id=6758962034"
MenuBlurGlow.ImageColor3 = Config.AccentPurple 
MenuBlurGlow.ImageTransparency = 0.600
MenuBlurGlow.ZIndex = 0
Instance.new("UICorner", MenuBlurGlow).CornerRadius = UDim.new(0, 12)

local UIStroke = Instance.new("UIStroke", MainFrame)
UIStroke.Color = Config.AccentPurple
UIStroke.Thickness = 1.5
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- Register MainFrame and glow now; HeaderBar/SideNav registered after they're created
RegisterTheme(function(col, dc)
    MenuBlurGlow.ImageColor3    = col
    UIStroke.Color              = col
    MainFrame.BackgroundColor3  = dc and dc.bg or Config.BackgroundBlack
end)

local HeaderBar = Instance.new("Frame", MainFrame)
HeaderBar.Size = UDim2.new(1, 0, 0, 48)
HeaderBar.BackgroundColor3 = Config.PanelBlack
HeaderBar.BackgroundTransparency = 0.4
HeaderBar.BorderSizePixel = 0
HeaderBar.ZIndex = 2
Instance.new("UICorner", HeaderBar).CornerRadius = UDim.new(0, 12)
RegisterTheme(function(col, dc) HeaderBar.BackgroundColor3 = dc and dc.panel or Config.PanelBlack end)

local AvatarImage = Instance.new("ImageLabel", HeaderBar)
AvatarImage.Size = UDim2.new(0, 32, 0, 32)
AvatarImage.Position = UDim2.new(0, 12, 0.5, -16)
AvatarImage.BackgroundColor3 = Config.ComponentBlack
AvatarImage.BackgroundTransparency = 0.3
AvatarImage.BorderSizePixel = 0
AvatarImage.ZIndex = 2
Instance.new("UICorner", AvatarImage).CornerRadius = UDim.new(1, 0)

task.spawn(function()
    local success, content = pcall(function()
        return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
    end)
    if success then AvatarImage.Image = content end
end)

local TitleText = Instance.new("TextLabel", HeaderBar)
TitleText.Size = UDim2.new(0, 300, 1, 0)
TitleText.Position = UDim2.new(0, 52, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "RAZOR CLIENT"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.TextSize = 15
TitleText.Font = Enum.Font.GothamBold
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.ZIndex = 2

MainFrame.Visible = false

-- Removed Discord copy function - only toggles GUI now
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.Insert then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

local MinimizeBtn = Instance.new("TextButton", HeaderBar)
MinimizeBtn.Size = UDim2.new(0, 32, 0, 32)
MinimizeBtn.Position = UDim2.new(1, -78, 0.5, -16)
MinimizeBtn.BackgroundTransparency = 1
MinimizeBtn.Text = "—"
MinimizeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
MinimizeBtn.Font = Enum.Font.GothamMedium
MinimizeBtn.TextSize = 14
MinimizeBtn.ZIndex = 2
MinimizeBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)

local CloseBtn = Instance.new("TextButton", HeaderBar)
CloseBtn.Size = UDim2.new(0, 32, 0, 32)
CloseBtn.Position = UDim2.new(1, -42, 0.5, -16)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
CloseBtn.Font = Enum.Font.GothamMedium
CloseBtn.TextSize = 14
CloseBtn.ZIndex = 2
CloseBtn.MouseEnter:Connect(function() CloseBtn.TextColor3 = Color3.fromRGB(255, 100, 100) end)
CloseBtn.MouseLeave:Connect(function() CloseBtn.TextColor3 = Color3.fromRGB(200, 200, 200) end)
CloseBtn.MouseButton1Click:Connect(function() 
    if UtilityConnection then UtilityConnection:Disconnect() end
    if keySpamConn then keySpamConn:Disconnect() end
    ClearEspDrawings()
    ScreenGui:Destroy() 
    EspFolder:Destroy() 
    FovCircle:Destroy() 
end)

local SideNav = Instance.new("Frame", MainFrame)
SideNav.Size = UDim2.new(0, 140, 1, -48)
SideNav.Position = UDim2.new(0, 0, 0, 48)
SideNav.BackgroundColor3 = Config.PanelBlack
SideNav.BackgroundTransparency = 0.500
SideNav.BorderSizePixel = 0
SideNav.ZIndex = 2
RegisterTheme(function(col, dc) SideNav.BackgroundColor3 = dc and dc.panel or Config.PanelBlack end)
local NavList = Instance.new("UIListLayout", SideNav)
NavList.Padding = UDim.new(0, 2)

local ContentWindows = Instance.new("Frame", MainFrame)
ContentWindows.Size = UDim2.new(1, -155, 1, -60)
ContentWindows.Position = UDim2.new(0, 148, 0, 54)
ContentWindows.BackgroundTransparency = 1
ContentWindows.ZIndex = 2

local Tabs = {}
local function CreateTabSpace(tabName)
    local Space = Instance.new("Frame", ContentWindows)
    Space.Name = tabName .. "_Space"
    Space.Size = UDim2.new(1, 0, 1, 0)
    Space.BackgroundTransparency = 1
    Space.Visible = false
    Space.ZIndex = 2
    
    -- Fixed Left Pane Structuring
    local LeftPane = Instance.new("Frame", Space)
    LeftPane.Size = UDim2.new(0, 220, 1, 0)
    LeftPane.BackgroundTransparency = 1
    LeftPane.ZIndex = 2
    
    local lLayout = Instance.new("UIListLayout", LeftPane)
    lLayout.Padding = UDim.new(0, 6)
    lLayout.SortOrder = Enum.SortOrder.LayoutOrder
    
    -- Fixed Right Pane Structuring
    local RightPane = Instance.new("Frame", Space)
    RightPane.Size = UDim2.new(0, 220, 1, 0)
    RightPane.Position = UDim2.new(0, 230, 0, 0)
    RightPane.BackgroundTransparency = 1
    RightPane.ZIndex = 2
    
    local rLayout = Instance.new("UIListLayout", RightPane)
    rLayout.Padding = UDim.new(0, 6)
    rLayout.SortOrder = Enum.SortOrder.LayoutOrder
    
    Tabs[tabName] = {Space = Space, Left = LeftPane, Right = RightPane}
end

CreateTabSpace("Main")
CreateTabSpace("Players")
CreateTabSpace("Arsenal")
CreateTabSpace("Visuals")
CreateTabSpace("Player")
CreateTabSpace("Keyboard")
CreateTabSpace("UI")
CreateTabSpace("MM2")
-- Game-specific tab spaces
CreateTabSpace("BloxFruits")
CreateTabSpace("Jailbreak")
CreateTabSpace("PetSim")
CreateTabSpace("AdoptMe")
CreateTabSpace("BrookHaven")
CreateTabSpace("Bedwars")
CreateTabSpace("Doors")
CreateTabSpace("Funky Friday")
CreateTabSpace("Survive")
CreateTabSpace("Piggy")
CreateTabSpace("Flee")
CreateTabSpace("Tower")
CreateTabSpace("Obby Creator")
CreateTabSpace("Speed Run")
CreateTabSpace("ReAura")
CreateTabSpace("CandyKeyboard")
CreateTabSpace("Natural Dis")
CreateTabSpace("Work at Pizza")
CreateTabSpace("Theme Park")
CreateTabSpace("Lumber Tycoon")
CreateTabSpace("Mining Sim")
CreateTabSpace("Pet Legends")
CreateTabSpace("Anime Fighting")
CreateTabSpace("Shindo")
CreateTabSpace("Dragon Ball")
CreateTabSpace("King Legacy")
CreateTabSpace("Fruit Battlegrounds")
CreateTabSpace("Ro-Ghoul")
CreateTabSpace("Vesteria")
CreateTabSpace("Arcane Odyssey")
CreateTabSpace("Grand Piece")
CreateTabSpace("Da Hood")
CreateTabSpace("Southwest Florida")
CreateTabSpace("Gym League")
CreateTabSpace("Ninja Legends")
CreateTabSpace("Clicker Sim")
CreateTabSpace("Tapping Legends")
CreateTabSpace("Blade Ball")
CreateTabSpace("Rivals")
CreateTabSpace("BIG Games")
CreateTabSpace("Kaiju Universe")
CreateTabSpace("Bad Business")
CreateTabSpace("Phantom Forces")
CreateTabSpace("Counter Blox")
CreateTabSpace("Strucid")
CreateTabSpace("Islands")
CreateTabSpace("Skyblock")
CreateTabSpace("Restaurant")
CreateTabSpace("Car Dealership")
CreateTabSpace("Driving Empire")
CreateTabSpace("Vehicle Legends")
CreateTabSpace("Baseplate")
CreateTabSpace("Entry Point")
CreateTabSpace("Emergency Response")
CreateTabSpace("Livetopia")
CreateTabSpace("Anime Battlegrounds")
CreateTabSpace("Soul Eater")
CreateTabSpace("Demon Slayer")
CreateTabSpace("Project Slayers")
CreateTabSpace("Type Soul")
CreateTabSpace("Untitled Boxing")
CreateTabSpace("Boxing League")
CreateTabSpace("Super Golf")
CreateTabSpace("Mini Golf")
CreateTabSpace("Murder")
CreateTabSpace("Freeze Tag")
CreateTabSpace("Hide And Seek")
CreateTabSpace("Epic Minigames")
CreateTabSpace("Mega Fun Obby")
CreateTabSpace("Rainbow Friends")
CreateTabSpace("Poppy Playtime")
CreateTabSpace("Break In")
CreateTabSpace("Identity Fraud")
CreateTabSpace("Dead Silence")
CreateTabSpace("The Mimic")
CreateTabSpace("Apeirophobia")
CreateTabSpace("Pressure")
CreateTabSpace("Amanda")
CreateTabSpace("Backrooms")
CreateTabSpace("SCP")
CreateTabSpace("Military Tycoon")
CreateTabSpace("Prison Life")
CreateTabSpace("Cops vs Robbers")
CreateTabSpace("Spray Paint")
CreateTabSpace("Royale High")
CreateTabSpace("Dress To Impress")
CreateTabSpace("Fashion Famous")
CreateTabSpace("Star Struck")
CreateTabSpace("Horse Valley")
CreateTabSpace("My Restaurant")
CreateTabSpace("Roblox")

local function CreatePremiumToggle(parent, flagName, labelText, specialCallback)
    local Container = Instance.new("Frame", parent)
    Container.Size = UDim2.new(1, 0, 0, 32)
    Container.BackgroundTransparency = 1
    Container.ZIndex = 2
    
    local Label = Instance.new("TextLabel", Container)
    Label.Size = UDim2.new(1, -50, 1, 0)
    Label.BackgroundTransparency = 1
    Label.Text = labelText
    Label.TextColor3 = Color3.fromRGB(220, 220, 230)
    Label.Font = Enum.Font.GothamSemibold
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.ZIndex = 2
    
    local PillTrack = Instance.new("Frame", Container)
    PillTrack.Size = UDim2.new(0, 36, 0, 18)
    PillTrack.Position = UDim2.new(1, -38, 0.5, -9)
    PillTrack.BackgroundColor3 = Flags[flagName] and Config.AccentPurple or Config.ComponentBlack
    PillTrack.BackgroundTransparency = 0.2
    PillTrack.ZIndex = 2
    Instance.new("UICorner", PillTrack).CornerRadius = UDim.new(1, 0)
    RegisterTheme(function(col, dc)
        if Flags[flagName] then
            PillTrack.BackgroundColor3 = col
        else
            PillTrack.BackgroundColor3 = dc and dc.comp or Config.ComponentBlack
        end
    end)
    
    local Knob = Instance.new("Frame", PillTrack)
    Knob.Size = UDim2.new(0, 12, 0, 12)
    Knob.Position = Flags[flagName] and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.ZIndex = 2
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)
    
    local ActionButton = Instance.new("TextButton", PillTrack)
    ActionButton.Size = UDim2.new(1, 0, 1, 0)
    ActionButton.BackgroundTransparency = 1
    ActionButton.Text = ""
    ActionButton.ZIndex = 3
    
    ActionButton.MouseButton1Click:Connect(function()
        Flags[flagName] = not Flags[flagName]
        PillTrack.BackgroundColor3 = Flags[flagName] and Config.AccentPurple or Config.ComponentBlack
        local goalPos = Flags[flagName] and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
        TweenService:Create(Knob, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {Position = goalPos}):Play()
        SendNotification("Razor", labelText .. (Flags[flagName] and " Enabled" or " Disabled"))
        if specialCallback then specialCallback(Flags[flagName]) end
    end)
    -- Register so theme color updates this toggle's active state color
    RegisterTheme(function(col)
        if Flags[flagName] then PillTrack.BackgroundColor3 = col end
    end)
end

local function CreatePremiumSlider(parent, textLabel, min, max, default, callback)
    local Container = Instance.new("Frame", parent)
    Container.Size = UDim2.new(1, 0, 0, 48)
    Container.BackgroundTransparency = 1
    Container.ZIndex = 2
    
    local Label = Instance.new("TextLabel", Container)
    Label.Size = UDim2.new(1, -60, 0, 18)
    Label.BackgroundTransparency = 1
    Label.Text = textLabel
    Label.TextColor3 = Color3.fromRGB(190, 190, 200)
    Label.Font = Enum.Font.GothamSemibold
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.ZIndex = 2
    
    local ValueLabel = Instance.new("TextLabel", Container)
    ValueLabel.Size = UDim2.new(0, 60, 0, 18)
    ValueLabel.Position = UDim2.new(1, -60, 0, 0)
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.Text = tostring(default) .. "/" .. tostring(max)
    ValueLabel.TextColor3 = Config.EspColor
    ValueLabel.Font = Enum.Font.Code
    ValueLabel.TextSize = 11
    ValueLabel.ZIndex = 2

    local SliderTrack = Instance.new("Frame", Container)
    SliderTrack.Size = UDim2.new(1, 0, 0, 4)
    SliderTrack.Position = UDim2.new(0, 0, 0, 26)
    SliderTrack.BackgroundColor3 = Config.ComponentBlack
    SliderTrack.ZIndex = 2
    Instance.new("UICorner", SliderTrack).CornerRadius = UDim.new(1, 0)
    RegisterTheme(function(col, dc) SliderTrack.BackgroundColor3 = dc and dc.comp or Config.ComponentBlack end)
    
    local SliderFill = Instance.new("Frame", SliderTrack)
    SliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    SliderFill.BackgroundColor3 = Config.AccentPurple
    SliderFill.ZIndex = 2
    Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)
    RegisterTheme(function(col) SliderFill.BackgroundColor3 = col end)
    
    local SliderBtn = Instance.new("TextButton", SliderTrack)
    SliderBtn.Size = UDim2.new(1, 0, 1, 10)
    SliderBtn.Position = UDim2.new(0, 0, 0, -5)
    SliderBtn.BackgroundTransparency = 1
    SliderBtn.Text = ""
    SliderBtn.ZIndex = 3
    
    local dragging = false
    local function updateSlider(input)
        local mousePos = input.Position.X
        local trackPos = SliderTrack.AbsolutePosition.X
        local trackWidth = SliderTrack.AbsoluteSize.X
        local percentage = math.clamp((mousePos - trackPos) / trackWidth, 0, 1)
        SliderFill.Size = UDim2.new(percentage, 0, 1, 0)
        local calculatedVal = math.floor(min + percentage * (max - min))
        ValueLabel.Text = tostring(calculatedVal) .. "/" .. tostring(max)
        callback(calculatedVal)
    end
    
    SliderBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true; updateSlider(input) end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then updateSlider(input) end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
end

local function CreatePremiumColorPicker(parent, labelText, callback)
    local Container = Instance.new("Frame", parent)
    Container.Size = UDim2.new(1, 0, 0, 30)
    Container.BackgroundTransparency = 1
    Container.ZIndex = 2
    
    local Label = Instance.new("TextLabel", Container)
    Label.Size = UDim2.new(1, -60, 1, 0)
    Label.BackgroundTransparency = 1
    Label.Text = labelText
    Label.TextColor3 = Color3.fromRGB(200, 200, 210)
    Label.Font = Enum.Font.GothamSemibold
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.ZIndex = 2
    
    local ColorDisplay = Instance.new("Frame", Container)
    ColorDisplay.Size = UDim2.new(0, 20, 0, 20)
    ColorDisplay.Position = UDim2.new(1, -26, 0.5, -10)
    ColorDisplay.BackgroundColor3 = Config.EspColor
    ColorDisplay.ZIndex = 2
    Instance.new("UICorner", ColorDisplay).CornerRadius = UDim.new(0, 4)
    
    ColorDisplay.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            local presetColors = {Color3.new(1,0,0), Color3.new(0,1,0), Color3.new(0,0,1), Color3.new(1,1,0), Color3.new(1,0,1), Color3.fromRGB(157, 78, 221)}
            Config.EspColor = presetColors[math.random(1, #presetColors)]
            ColorDisplay.BackgroundColor3 = Config.EspColor
            callback(Config.EspColor)
        end
    end)
end

local function CreateDynamicTeleportDropdown(parent, placeholderText)
    local DropdownContainer = Instance.new("Frame", parent)
    DropdownContainer.Size = UDim2.new(1, 0, 0, 32)
    DropdownContainer.BackgroundColor3 = Config.PanelBlack
    DropdownContainer.BackgroundTransparency = 0.3
    DropdownContainer.BorderSizePixel = 0
    DropdownContainer.ZIndex = 5
    Instance.new("UICorner", DropdownContainer).CornerRadius = UDim.new(0, 6)
    
    local MainButton = Instance.new("TextButton", DropdownContainer)
    MainButton.Size = UDim2.new(1, 0, 1, 0)
    MainButton.BackgroundTransparency = 1
    MainButton.Text = "  " .. placeholderText
    MainButton.TextColor3 = Color3.fromRGB(200, 200, 210)
    MainButton.Font = Enum.Font.GothamSemibold
    MainButton.TextSize = 11
    MainButton.TextXAlignment = Enum.TextXAlignment.Left
    MainButton.ZIndex = 5
    
    local ArrowIcon = Instance.new("TextLabel", DropdownContainer)
    ArrowIcon.Size = UDim2.new(0, 30, 1, 0)
    ArrowIcon.Position = UDim2.new(1, -30, 0, 0)
    ArrowIcon.BackgroundTransparency = 1
    ArrowIcon.Text = "▼"
    ArrowIcon.TextColor3 = Config.EspColor
    ArrowIcon.Font = Enum.Font.GothamBold
    ArrowIcon.TextSize = 10
    ArrowIcon.ZIndex = 5

    local ScrollingList = Instance.new("ScrollingFrame", DropdownContainer)
    ScrollingList.Size = UDim2.new(1, 0, 0, 0)
    ScrollingList.Position = UDim2.new(0, 0, 1, 2)
    ScrollingList.BackgroundColor3 = Config.BackgroundBlack
    ScrollingList.BackgroundTransparency = 0.1
    ScrollingList.BorderSizePixel = 0
    ScrollingList.Visible = false
    ScrollingList.ZIndex = 10
    ScrollingList.ScrollBarThickness = 4
    Instance.new("UICorner", ScrollingList).CornerRadius = UDim.new(0, 6)
    
    local sLayout = Instance.new("UIListLayout", ScrollingList)
    local open = false
    MainButton.MouseButton1Click:Connect(function()
        open = not open
        if open then
            for _, child in pairs(ScrollingList:GetChildren()) do
                if child:IsA("TextButton") then child:Destroy() end
            end
            local optionsList = ScanForStages()
            ScrollingList.CanvasSize = UDim2.new(0, 0, 0, #optionsList * 26)
            for _, item in pairs(optionsList) do
                local ItemBtn = Instance.new("TextButton", ScrollingList)
                ItemBtn.Size = UDim2.new(1, 0, 0, 26)
                ItemBtn.BackgroundColor3 = Config.PanelBlack
                ItemBtn.BackgroundTransparency = 0.2
                ItemBtn.BorderSizePixel = 0
                ItemBtn.Text = "   " .. item.Name
                ItemBtn.TextColor3 = Color3.fromRGB(180, 180, 190)
                ItemBtn.Font = Enum.Font.GothamMedium
                ItemBtn.TextSize = 11
                ItemBtn.TextXAlignment = Enum.TextXAlignment.Left
                ItemBtn.ZIndex = 10
                ItemBtn.MouseButton1Click:Connect(function()
                    MainButton.Text = "  Selected: " .. item.Name
                    open = false
                    ScrollingList.Visible = false
                    ScrollingList.Size = UDim2.new(1, 0, 0, 0)
                    ArrowIcon.Text = "▼"
                    TeleportToLocation(item.Position)
                end)
            end
            ScrollingList.Size = UDim2.new(1, 0, 0, math.min(#optionsList * 26, 130))
            ScrollingList.Visible = true
            ArrowIcon.Text = "▲"
        else
            ScrollingList.Visible = false
            ScrollingList.Size = UDim2.new(1, 0, 0, 0)
            ArrowIcon.Text = "▼"
        end
    end)
end

local function CreateSystemDisplayBox(parent, headerTitle, dataString)
    local FrameBox = Instance.new("Frame", parent)
    FrameBox.Size = UDim2.new(1, 0, 0, 42)
    FrameBox.BackgroundColor3 = Config.ComponentBlack
    FrameBox.BackgroundTransparency = 0.3
    FrameBox.BorderSizePixel = 0
    FrameBox.ZIndex = 2
    Instance.new("UICorner", FrameBox).CornerRadius = UDim.new(0, 6)
    
    local Stroke = Instance.new("UIStroke", FrameBox)
    Stroke.Color = Color3.fromRGB(60, 35, 90)
    Stroke.Thickness = 1
    
    local TopTitle = Instance.new("TextLabel", FrameBox)
    TopTitle.Size = UDim2.new(1, -16, 0, 18)
    TopTitle.Position = UDim2.new(0, 8, 0, 3)
    TopTitle.BackgroundTransparency = 1
    TopTitle.Text = headerTitle:upper()
    TopTitle.TextColor3 = Color3.fromRGB(160, 140, 180)
    TopTitle.Font = Enum.Font.GothamBold
    TopTitle.TextSize = 9
    TopTitle.TextXAlignment = Enum.TextXAlignment.Left
    TopTitle.ZIndex = 2
    
    local MainContent = Instance.new("TextBox", FrameBox)
    MainContent.Size = UDim2.new(1, -16, 0, 18)
    MainContent.Position = UDim2.new(0, 8, 0, 20)
    MainContent.BackgroundTransparency = 1
    MainContent.Text = dataString
    MainContent.TextColor3 = Color3.fromRGB(230, 230, 245)
    MainContent.Font = Enum.Font.Code
    MainContent.TextSize = 11
    MainContent.TextXAlignment = Enum.TextXAlignment.Left
    MainContent.ClearTextOnFocus = false
    MainContent.TextEditable = false
    MainContent.ZIndex = 2
end

local NavButtonsCreated = {}
local ActiveNavName = "Main" -- track which tab is active
local function createNavButton(text, isDefault, gameOnly, displayText)
    local label = displayText or text
    local Btn = Instance.new("TextButton", SideNav)
    Btn.Size = UDim2.new(1, 0, 0, 38)
    Btn.BackgroundTransparency = 1
    Btn.Text = "   " .. label
    Btn.TextColor3 = isDefault and Config.EspColor or Color3.fromRGB(200, 180, 220)
    Btn.Font = Enum.Font.GothamSemibold
    Btn.TextSize = 12
    Btn.TextXAlignment = Enum.TextXAlignment.Left
    Btn.ZIndex = 2
    table.insert(NavButtonsCreated, {Object = Btn, Name = text, GameOnly = gameOnly})
    Btn.MouseButton1Click:Connect(function()
        ActiveNavName = text
        for _, navData in pairs(NavButtonsCreated) do
            navData.Object.TextColor3 = (navData.Name == text) and Config.EspColor or Color3.fromRGB(200, 180, 220)
        end
        for tabTitle, tabObj in pairs(Tabs) do tabObj.Space.Visible = (tabTitle == text) end
    end)
    -- Update active color when theme changes
    RegisterTheme(function(col)
        Btn.TextColor3 = (ActiveNavName == text) and col or Color3.fromRGB(200, 180, 220)
    end)
    return Btn
end

-- Universal tabs (always visible)
createNavButton("Main",     true,  nil)
createNavButton("Players",  false, nil)
createNavButton("Visuals",  false, nil)
createNavButton("Player",   false, nil)
createNavButton("Keyboard", false, nil)
createNavButton("UI",       false, nil)
-- Game-specific tabs (hidden unless detected)
createNavButton("Arsenal",  false, "Arsenal")
createNavButton("MM2",      false, "Murder Mystery 2")
createNavButton("BloxFruits", false, "Blox Fruits")
createNavButton("Jailbreak",  false, "Jailbreak")
createNavButton("PetSim",     false, "Pet Simulator X")
createNavButton("AdoptMe",    false, "Adopt Me!")
createNavButton("BrookHaven", false, "Brookhaven")
createNavButton("Bedwars",    false, "BedWars")
createNavButton("Doors",      false, "DOORS")
createNavButton("Funky Friday",false,"Funky Friday")
createNavButton("Survive",    false, "Survive The Killer!")
createNavButton("Piggy",      false, "Piggy")
createNavButton("Flee",       false, "Flee The Facility")
createNavButton("Tower",      false, "Tower of Hell")
createNavButton("Obby Creator",false,"Obby Creator")
createNavButton("Speed Run",  false, "Speed Run 4")
createNavButton("ReAura",      false, "Re:Aura",    "Re:Aura")
createNavButton("CandyKeyboard", false, "+1 Speed Keyboard Escape", "Candy KB")
createNavButton("Natural Dis",false, "Natural Disaster Survival")
createNavButton("Work at Pizza",false,"Work at a Pizza Place")
createNavButton("Theme Park",  false,"Theme Park Tycoon 2")
createNavButton("Lumber Tycoon",false,"Lumber Tycoon 2")
createNavButton("Mining Sim",  false,"Mining Simulator 2")
createNavButton("Pet Legends", false,"Pet Legends")
createNavButton("Anime Fighting",false,"Anime Fighting Simulator X")
createNavButton("Shindo",      false,"Shindo Life")
createNavButton("Dragon Ball",  false,"Dragon Ball Hyper Blood")
createNavButton("King Legacy",  false,"King Legacy")
createNavButton("Fruit Battlegrounds",false,"Fruit Battlegrounds")
createNavButton("Ro-Ghoul",    false,"Ro-Ghoul")
createNavButton("Vesteria",    false,"Vesteria")
createNavButton("Arcane Odyssey",false,"Arcane Odyssey")
createNavButton("Grand Piece", false,"Grand Piece Online")
createNavButton("Da Hood",     false,"Da Hood")
createNavButton("Southwest Florida",false,"Southwest Florida")
createNavButton("Gym League",  false,"Gym League")
createNavButton("Ninja Legends",false,"Ninja Legends")
createNavButton("Clicker Sim", false,"Clicker Simulator")
createNavButton("Tapping Legends",false,"Tapping Legends X")
createNavButton("Blade Ball",  false,"Blade Ball")
createNavButton("Rivals",      false,"Rivals")
createNavButton("BIG Games",   false,"BIG Games Pet Sim")
createNavButton("Kaiju Universe",false,"Kaiju Universe")
createNavButton("Bad Business", false,"Bad Business")
createNavButton("Phantom Forces",false,"Phantom Forces")
createNavButton("Counter Blox", false,"Counter Blox")
createNavButton("Strucid",      false,"Strucid")
createNavButton("Islands",      false,"Islands")
createNavButton("Skyblock",     false,"Roblox Skyblock")
createNavButton("Restaurant",   false,"Restaurant Tycoon 2")
createNavButton("Car Dealership",false,"Car Dealership Tycoon")
createNavButton("Driving Empire",false,"Driving Empire")
createNavButton("Vehicle Legends",false,"Vehicle Legends")
createNavButton("Baseplate",    false,"Base Plate")
createNavButton("Entry Point",  false,"Entry Point")
createNavButton("Emergency Response",false,"Emergency Response: Liberty County")
createNavButton("Livetopia",    false,"Livetopia")
createNavButton("Anime Battlegrounds",false,"Anime Battlegrounds X")
createNavButton("Soul Eater",   false,"Soul Eater Resonance")
createNavButton("Demon Slayer", false,"Demon Slayer RPG 2")
createNavButton("Project Slayers",false,"Project Slayers")
createNavButton("Type Soul",    false,"Type Soul")
createNavButton("Untitled Boxing",false,"Untitled Boxing Game")
createNavButton("Boxing League", false,"Boxing League")
createNavButton("Super Golf",   false,"Super Golf!")
createNavButton("Mini Golf",    false,"Mini Golf")
createNavButton("Murder",       false,"Murder")
createNavButton("Freeze Tag",   false,"Freeze Tag")
createNavButton("Hide And Seek", false,"Hide And Seek Extreme")
createNavButton("Epic Minigames",false,"Epic Minigames")
createNavButton("Mega Fun Obby",false,"Mega Fun Obby")
createNavButton("Rainbow Friends",false,"Rainbow Friends")
createNavButton("Poppy Playtime",false,"Poppy Playtime in Roblox")
createNavButton("Break In",     false,"Break In")
createNavButton("Identity Fraud",false,"Identity Fraud")
createNavButton("Dead Silence", false,"Dead Silence")
createNavButton("The Mimic",    false,"The Mimic")
createNavButton("Apeirophobia", false,"Apeirophobia")
createNavButton("Pressure",     false,"PRESSURE")
createNavButton("Amanda",       false,"Amanda the Adventurer")
createNavButton("Backrooms",    false,"The Backrooms")
createNavButton("SCP",          false,"SCP Roleplay")
createNavButton("Military Tycoon",false,"Military Tycoon")
createNavButton("Prison Life",  false,"Prison Life")
createNavButton("Cops vs Robbers",false,"Cops vs Robbers")
createNavButton("Spray Paint",  false,"Spray Paint")
createNavButton("Royale High",  false,"Royale High")
createNavButton("Dress To Impress",false,"Dress To Impress")
createNavButton("Fashion Famous",false,"Fashion Famous")
createNavButton("Star Struck",  false,"Star Struck")
createNavButton("Horse Valley", false,"Horse Valley")
createNavButton("My Restaurant", false,"My Restaurant")
createNavButton("Roblox",       false,"Classic: Crossroads")

-- ================================================================
-- GAME DETECTION SYSTEM
-- ================================================================

-- Maps PlaceId OR game name substring → tab key shown in NavButtonsCreated
-- PlaceId is the most reliable. Name fallback used when PlaceId unknown.
local GAME_TAB_MAP = {
    -- by PlaceId (number) → nav button Name
    [129687796]  = "Arsenal",
    [142823291]  = "Murder Mystery 2",
    [2753915549] = "Blox Fruits",
    [606849621]  = "Jailbreak",
    [6284583030] = "Pet Simulator X",
    [920587237]  = "Adopt Me!",
    [4924922222] = "Brookhaven",
    [6872265039] = "BedWars",
    [6516141723] = "DOORS",
    [4862741202] = "Funky Friday",
    [2804396065] = "Survive The Killer!",
    [7085699136] = "Piggy",
    [807212454]  = "Flee The Facility",
    [1343400383] = "Tower of Hell",
    [2677609345] = "Obby Creator",
    [96576822368326] = "Re:Aura",
    [95082159892680] = "+1 Speed Keyboard Escape",
    [508967 ]    = "Speed Run 4",
    [189929 ]    = "Natural Disaster Survival",
    [192800 ]    = "Work at a Pizza Place",
    [69184822]   = "Theme Park Tycoon 2",
    [13822889]   = "Lumber Tycoon 2",
    [8516827022] = "Mining Simulator 2",
    [8737602449] = "Pet Legends",
    [6768636298] = "Anime Fighting Simulator X",
    [6372028525] = "Shindo Life",
    [9908480690] = "Fruit Battlegrounds",
    [1359026]    = "Ro-Ghoul",
    [5723877439] = "Arcane Odyssey",
    [6425281085] = "Grand Piece Online",
    [2788229376] = "Da Hood",
    [6450109297] = "Southwest Florida",
    [5300867649] = "Gym League",
    [1814829738] = "Ninja Legends",
    [13772394625] = "Blade Ball",
    [17017769292]= "Rivals",
    [292439477]  = "Bad Business",
    [292439477]  = "Phantom Forces",
    [301549746]  = "Counter Blox",
    [3652655416] = "Strucid",
    [4812456870] = "Islands",
    [6233505 ]   = "Roblox Skyblock",
    [4495973120] = "Restaurant Tycoon 2",
    [1295379614] = "Car Dealership Tycoon",
    [1225819601] = "Driving Empire",
    [5765793534] = "Vehicle Legends",
    [2595654897] = "Entry Point",
    [2534724415] = "Emergency Response: Liberty County",
    [6234802860] = "Livetopia",
    [6243699076] = "Anime Battlegrounds X",
    [8773440907] = "Project Slayers",
    [15018472553]= "Type Soul",
    [16069059820]= "Untitled Boxing Game",
    [4924921776] = "Rainbow Friends",
    [8064816921] = "The Mimic",
    [6516141723] = "Apeirophobia",
    [17017538190]= "PRESSURE",
    [5790435922] = "The Backrooms",
    [4198130497] = "Prison Life",
    [6284842438] = "Royale High",
    [8784074244] = "Dress To Impress",
    [9551348327] = "Fashion Famous",
    [189707  ]   = "Classic: Crossroads",
    [5765793534] = "Horse Valley",
    [4872718760] = "My Restaurant",
    [15352576560]= "Demon Slayer RPG 2",
    [7414936460] = "King Legacy",
    [10449761463]= "Kaiju Universe",
    [8817089428] = "Anime Fighting Simulator X",
    [3738091713]  = "Boxing League",
    [8737602449] = "Pet Legends",
}

-- Fallback: name substrings (lower) → nav button Name (used when PlaceId not in map)
local GAME_NAME_MAP = {
    ["murder mystery"]      = "Murder Mystery 2",
    ["arsenal"]             = "Arsenal",
    ["blox fruit"]          = "Blox Fruits",
    ["jailbreak"]           = "Jailbreak",
    ["pet simulator"]       = "Pet Simulator X",
    ["adopt me"]            = "Adopt Me!",
    ["brookhaven"]          = "Brookhaven",
    ["bedwars"]             = "BedWars",
    ["doors"]               = "DOORS",
    ["funky friday"]        = "Funky Friday",
    ["survive the killer"]  = "Survive The Killer!",
    ["piggy"]               = "Piggy",
    ["flee the facility"]   = "Flee The Facility",
    ["tower of hell"]       = "Tower of Hell",
    ["obby creator"]        = "Obby Creator",
    ["re:aura"]            = "Re:Aura",
    ["reaura"]             = "Re:Aura",
    ["keyboard escape"]    = "+1 Speed Keyboard Escape",
    ["candy & chocolate"]  = "+1 Speed Keyboard Escape",
    ["speed keyboard"]     = "+1 Speed Keyboard Escape",
    ["speed run"]          = "Speed Run 4",
    ["natural disaster"]    = "Natural Disaster Survival",
    ["pizza place"]         = "Work at a Pizza Place",
    ["theme park"]          = "Theme Park Tycoon 2",
    ["lumber tycoon"]       = "Lumber Tycoon 2",
    ["mining sim"]          = "Mining Simulator 2",
    ["anime fighting"]      = "Anime Fighting Simulator X",
    ["shindo"]              = "Shindo Life",
    ["fruit battleground"]  = "Fruit Battlegrounds",
    ["ro-ghoul"]            = "Ro-Ghoul",
    ["arcane odyssey"]      = "Arcane Odyssey",
    ["grand piece"]         = "Grand Piece Online",
    ["da hood"]             = "Da Hood",
    ["southwest florida"]   = "Southwest Florida",
    ["gym league"]          = "Gym League",
    ["ninja legends"]       = "Ninja Legends",
    ["blade ball"]          = "Blade Ball",
    ["rivals"]              = "Rivals",
    ["bad business"]        = "Bad Business",
    ["phantom forces"]      = "Phantom Forces",
    ["counter blox"]        = "Counter Blox",
    ["strucid"]             = "Strucid",
    ["islands"]             = "Islands",
    ["skyblock"]            = "Roblox Skyblock",
    ["restaurant tycoon"]   = "Restaurant Tycoon 2",
    ["car dealership"]      = "Car Dealership Tycoon",
    ["driving empire"]      = "Driving Empire",
    ["vehicle legends"]     = "Vehicle Legends",
    ["entry point"]         = "Entry Point",
    ["emergency response"]  = "Emergency Response: Liberty County",
    ["livetopia"]           = "Livetopia",
    ["anime battleground"]  = "Anime Battlegrounds X",
    ["project slayers"]     = "Project Slayers",
    ["type soul"]           = "Type Soul",
    ["untitled boxing"]     = "Untitled Boxing Game",
    ["rainbow friends"]     = "Rainbow Friends",
    ["the mimic"]           = "The Mimic",
    ["apeirophobia"]        = "Apeirophobia",
    ["pressure"]            = "PRESSURE",
    ["backrooms"]           = "The Backrooms",
    ["prison life"]         = "Prison Life",
    ["royale high"]         = "Royale High",
    ["dress to impress"]    = "Dress To Impress",
    ["fashion famous"]      = "Fashion Famous",
    ["horse valley"]        = "Horse Valley",
    ["my restaurant"]       = "My Restaurant",
    ["demon slayer"]        = "Demon Slayer RPG 2",
    ["king legacy"]         = "King Legacy",
    ["kaiju"]               = "Kaiju Universe",
    ["boxing league"]       = "Boxing League",
    ["pet legends"]         = "Pet Legends",
    ["clicker sim"]         = "Clicker Simulator",
    ["tapping legends"]     = "Tapping Legends X",
    ["da hood"]             = "Da Hood",
    ["spray paint"]         = "Spray Paint",
    ["flee"]                = "Flee The Facility",
    ["hide and seek"]       = "Hide And Seek Extreme",
    ["epic minigames"]      = "Epic Minigames",
    ["mega fun obby"]       = "Mega Fun Obby",
    ["poppy playtime"]      = "Poppy Playtime in Roblox",
    ["break in"]            = "Break In",
    ["identity fraud"]      = "Identity Fraud",
    ["dead silence"]        = "Dead Silence",
    ["scp"]                 = "SCP Roleplay",
    ["military tycoon"]     = "Military Tycoon",
    ["cops vs robbers"]     = "Cops vs Robbers",
    ["freeze tag"]          = "Freeze Tag",
    ["murder"]              = "Murder",
    ["mini golf"]           = "Mini Golf",
    ["super golf"]          = "Super Golf!",
    ["vesteria"]            = "Vesteria",
    ["ro-ghoul"]            = "Ro-Ghoul",
    ["dragon ball"]         = "Dragon Ball Hyper Blood",
    ["soul eater"]          = "Soul Eater Resonance",
    ["star struck"]         = "Star Struck",
    ["base plate"]          = "Base Plate",
}

-- Universal tabs that are ALWAYS shown regardless of game
local UNIVERSAL_TABS = {
    ["Main"] = true,
    ["Players"] = true,
    ["Visuals"] = true,
    ["Player"] = true,
    ["Keyboard"] = true,
    ["UI"] = true,
}

local DetectedGameTab = nil  -- the game-specific tab name currently shown, if any
local GameNameLabel   = nil  -- label shown in header indicating current game

local function GetDetectedGame()
    local placeId = game.PlaceId

    -- PlaceId check first (no HTTP needed, most reliable)
    if GAME_TAB_MAP[placeId] then
        return GAME_TAB_MAP[placeId]
    end

    -- Name fallback: try MarketplaceService but don't crash if it fails
    local gameName = ""
    pcall(function()
        local info = game:GetService("MarketplaceService"):GetProductInfo(placeId)
        if info and info.Name then gameName = info.Name end
    end)

    if gameName ~= "" then
        local lower = gameName:lower()
        for substr, tabName in pairs(GAME_NAME_MAP) do
            if lower:find(substr, 1, true) then
                return tabName
            end
        end
    end

    return nil
end

local function ApplyGameDetection(detectedTab)
    DetectedGameTab = detectedTab

    if GameNameLabel then
        GameNameLabel.Text = detectedTab and ("Game: " .. tostring(detectedTab)) or "Game: Universal"
    end

    for _, navData in pairs(NavButtonsCreated) do
        if UNIVERSAL_TABS[navData.Name] then
            navData.Object.Visible = true
        elseif navData.GameOnly then
            navData.Object.Visible = (navData.GameOnly == detectedTab)
        else
            navData.Object.Visible = false
        end
    end

    if detectedTab then
        SendNotification("Razor", "Game Detected: " .. detectedTab)
    else
        SendNotification("Razor", "Universal Mode Active")
    end
end

task.spawn(function()
    task.wait(2)
    local ok, detectedTab = pcall(GetDetectedGame)
    local tab = ok and detectedTab or nil

    ApplyGameDetection(tab)

    -- Auto-navigate to game tab if detected
    if tab and Tabs[tab] then
        for _, navData in pairs(NavButtonsCreated) do
            navData.Object.TextColor3 = (navData.Name == tab) and Config.EspColor or Color3.fromRGB(200, 180, 220)
        end
        for tabTitle, tabObj in pairs(Tabs) do
            tabObj.Space.Visible = (tabTitle == tab)
        end
    end
end)


local function addSectionHeader(parent, title)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(1, 0, 0, 22)
    lbl.BackgroundTransparency = 1
    lbl.Text = "— " .. string.upper(title) .. " —"
    lbl.TextColor3 = Config.ThemeColor
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 10
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 2
    RegisterTheme(function(col) lbl.TextColor3 = col end)
end

-- ============================================================
-- MAIN TAB LOGIC
-- ============================================================

-- Anti-AFK
local AntiAFKConn = nil
local AntiAFKActive = false

-- FPS Boost
local FPSBoostActive = false

-- Fake Floor
local FakeFloorPart = nil
local FakeFloorConn = nil
local FakeFloorActive = false

-- Struct Cleanup
local StructCleanConn = nil
local StructCleanActive = false

-- Speed / Jump / Gravity live values (separate from MegaSpeed)
local PhysSpeedVal  = 16
local PhysJumpVal   = 50
local PhysGravVal   = Workspace.Gravity
local PhysSpeedConn = nil
local PhysJumpConn  = nil

local function StartPhysSpeed()
    if PhysSpeedConn then PhysSpeedConn:Disconnect() end
    PhysSpeedConn = RunService.RenderStepped:Connect(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = PhysSpeedVal end
    end)
end

local function StartPhysJump()
    if PhysJumpConn then PhysJumpConn:Disconnect() end
    PhysJumpConn = RunService.RenderStepped:Connect(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.UseJumpPower = true; hum.JumpPower = PhysJumpVal end
    end)
end

local function MakeAdjustRow(parent, label, getVal, onPlus, onMinus)
    -- value display
    local ValLabel = Instance.new("TextLabel", parent)
    ValLabel.Size = UDim2.new(1, 0, 0, 18)
    ValLabel.BackgroundColor3 = Color3.fromRGB(20, 10, 32)
    ValLabel.BackgroundTransparency = 0.3
    ValLabel.Text = label .. ": " .. tostring(getVal())
    ValLabel.TextColor3 = Color3.fromRGB(220, 200, 240)
    ValLabel.Font = Enum.Font.GothamSemibold
    ValLabel.TextSize = 11
    ValLabel.ZIndex = 2
    Instance.new("UICorner", ValLabel).CornerRadius = UDim.new(0, 4)

    local Row = Instance.new("Frame", parent)
    Row.Size = UDim2.new(1, 0, 0, 26)
    Row.BackgroundTransparency = 1

    local UIH = Instance.new("UIListLayout", Row)
    UIH.FillDirection = Enum.FillDirection.Horizontal
    UIH.Padding = UDim.new(0, 4)

    local function MakeBtn(txt, col, bg, cb)
        local B = Instance.new("TextButton", Row)
        B.Size = UDim2.new(0.5, -2, 1, 0)
        B.BackgroundColor3 = bg
        B.Text = txt
        B.TextColor3 = col
        B.Font = Enum.Font.GothamBold
        B.TextSize = 13
        B.ZIndex = 2
        Instance.new("UICorner", B).CornerRadius = UDim.new(0, 4)
        B.MouseButton1Click:Connect(function()
            cb()
            ValLabel.Text = label .. ": " .. tostring(getVal())
        end)
    end

    MakeBtn("─", Color3.fromRGB(255, 100, 100), Color3.fromRGB(35, 15, 15), onMinus)
    MakeBtn("+", Color3.fromRGB(100, 255, 130), Color3.fromRGB(15, 35, 18), onPlus)
end

local function MakeActionBtn(parent, text, callback)
    local Btn = Instance.new("TextButton", parent)
    Btn.Size = UDim2.new(1, 0, 0, 30)
    Btn.BackgroundColor3 = Config.PanelBlack
    Btn.BackgroundTransparency = 0.3
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(240, 230, 250)
    Btn.Font = Enum.Font.GothamSemibold
    Btn.TextSize = 11
    Btn.ZIndex = 2
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    local Stroke = Instance.new("UIStroke", Btn)
    Stroke.Color = Color3.fromRGB(60, 35, 90)
    Btn.MouseButton1Click:Connect(function() callback(Btn) end)
    return Btn
end

-- ============================================================
-- MAIN TAB UI
-- ============================================================

addSectionHeader(Tabs["Main"].Left, "Player")

-- Anti-AFK toggle
local AntiAFKBtn = MakeActionBtn(Tabs["Main"].Left, "Anti-AFK: OFF", function(btn)
    AntiAFKActive = not AntiAFKActive
    if AntiAFKActive then
        btn.Text = "Anti-AFK: ON"
        btn.TextColor3 = Config.EspColor
        AntiAFKConn = LocalPlayer.Idled:Connect(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
        SendNotification("Razor", "Anti-AFK Enabled")
    else
        btn.Text = "Anti-AFK: OFF"
        btn.TextColor3 = Color3.fromRGB(240, 230, 250)
        if AntiAFKConn then AntiAFKConn:Disconnect(); AntiAFKConn = nil end
        SendNotification("Razor", "Anti-AFK Disabled")
    end
end)

-- FPS Boost toggle
local FPSBtn = MakeActionBtn(Tabs["Main"].Left, "FPS Boost: OFF", function(btn)
    FPSBoostActive = not FPSBoostActive
    if FPSBoostActive then
        btn.Text = "FPS Boost: ON"
        btn.TextColor3 = Config.EspColor
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        local list = Workspace:GetDescendants()
        for _, v in ipairs(list) do
            pcall(function()
                if v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false
                elseif v:IsA("Decal") or v:IsA("Texture") then v.Transparency = 1 end
            end)
        end
        SendNotification("Razor", "FPS Boost Enabled")
    else
        btn.Text = "FPS Boost: OFF"
        btn.TextColor3 = Color3.fromRGB(240, 230, 250)
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end)
        Lighting.GlobalShadows = true
        SendNotification("Razor", "FPS Boost Disabled")
    end
end)

-- Reset Character
MakeActionBtn(Tabs["Main"].Left, "Reset Character", function()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.Health = 0 end
end)

addSectionHeader(Tabs["Main"].Left, "Physics")

-- Speed adjuster
MakeAdjustRow(Tabs["Main"].Left, "Speed", function() return PhysSpeedVal end,
    function()
        PhysSpeedVal = math.min(PhysSpeedVal + 10, 500)
        StartPhysSpeed()
    end,
    function()
        PhysSpeedVal = math.max(PhysSpeedVal - 10, 16)
        StartPhysSpeed()
    end
)

-- Jump adjuster
MakeAdjustRow(Tabs["Main"].Left, "Jump", function() return PhysJumpVal end,
    function()
        PhysJumpVal = math.min(PhysJumpVal + 10, 350)
        StartPhysJump()
    end,
    function()
        PhysJumpVal = math.max(PhysJumpVal - 10, 50)
        StartPhysJump()
    end
)

-- Gravity adjuster
MakeAdjustRow(Tabs["Main"].Left, "Gravity", function() return PhysGravVal end,
    function()
        PhysGravVal = math.min(PhysGravVal + 10, 196.2)
        Workspace.Gravity = PhysGravVal
    end,
    function()
        PhysGravVal = math.max(PhysGravVal - 10, 0)
        Workspace.Gravity = PhysGravVal
    end
)

addSectionHeader(Tabs["Main"].Right, "World")

-- Fake Floor toggle
local FakeFloorBtn = MakeActionBtn(Tabs["Main"].Right, "Fake Floor: OFF", function(btn)
    FakeFloorActive = not FakeFloorActive
    if FakeFloorActive then
        btn.Text = "Fake Floor: ON"
        btn.TextColor3 = Config.EspColor
        if FakeFloorConn then FakeFloorConn:Disconnect() end
        FakeFloorConn = RunService.RenderStepped:Connect(function()
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                if not FakeFloorPart or not FakeFloorPart.Parent then
                    FakeFloorPart = Instance.new("Part")
                    FakeFloorPart.Size = Vector3.new(14, 1, 14)
                    FakeFloorPart.Anchored = true
                    FakeFloorPart.Material = Enum.Material.Neon
                    FakeFloorPart.BrickColor = BrickColor.new("Institutional white")
                    FakeFloorPart.Transparency = 0.5
                    FakeFloorPart.CanCollide = true
                    FakeFloorPart.Parent = Workspace
                end
                FakeFloorPart.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - 3.5, hrp.Position.Z)
            end
        end)
        SendNotification("Razor", "Fake Floor Enabled")
    else
        btn.Text = "Fake Floor: OFF"
        btn.TextColor3 = Color3.fromRGB(240, 230, 250)
        if FakeFloorConn then FakeFloorConn:Disconnect(); FakeFloorConn = nil end
        if FakeFloorPart then FakeFloorPart:Destroy(); FakeFloorPart = nil end
        SendNotification("Razor", "Fake Floor Disabled")
    end
end)

-- Struct Cleanup toggle
local StructBtn = MakeActionBtn(Tabs["Main"].Right, "Struct Cleanup: OFF", function(btn)
    StructCleanActive = not StructCleanActive
    if StructCleanActive then
        btn.Text = "Struct Cleanup: ON"
        btn.TextColor3 = Config.EspColor
        if StructCleanConn then StructCleanConn:Disconnect() end
        StructCleanConn = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            local myPos = hrp.Position
            local children = Workspace:GetChildren()
            for _, obj in ipairs(children) do
                if obj and obj.Parent and obj:IsA("Model")
                   and not Players:GetPlayerFromCharacter(obj)
                   and obj.Name ~= "Terrain" then
                    local part = obj.PrimaryPart or obj:FindFirstChildOfClass("BasePart")
                    if part and (myPos - part.Position).Magnitude <= 15 then
                        pcall(function() obj:Destroy() end)
                    end
                end
            end
        end)
        SendNotification("Razor", "Struct Cleanup Enabled")
    else
        btn.Text = "Struct Cleanup: OFF"
        btn.TextColor3 = Color3.fromRGB(240, 230, 250)
        if StructCleanConn then StructCleanConn:Disconnect(); StructCleanConn = nil end
        SendNotification("Razor", "Struct Cleanup Disabled")
    end
end)

addSectionHeader(Tabs["Main"].Right, "Speed")
CreatePremiumToggle(Tabs["Main"].Right, "MegaSpeed", "Mega Speed")
CreatePremiumSlider(Tabs["Main"].Right, "Speed Value", 16, 500, 200, function(v) Config.SpeedValue = v end)
CreatePremiumToggle(Tabs["Main"].Right, "InfiniteJump", "Infinite Jump")
CreatePremiumSlider(Tabs["Main"].Right, "Jump Power", 50, 250, 50, function(v)
    pcall(function() if LocalPlayer.Character then LocalPlayer.Character:FindFirstChildOfClass("Humanoid").JumpPower = v end end)
end)


addSectionHeader(Tabs["Players"].Left, "Player Selection")
local TargetDisplayLabel = Instance.new("TextLabel", Tabs["Players"].Left)
TargetDisplayLabel.Size = UDim2.new(1, 0, 0, 20)
TargetDisplayLabel.BackgroundTransparency = 1
TargetDisplayLabel.Text = "Target: None Selected"
TargetDisplayLabel.TextColor3 = Color3.fromRGB(220, 200, 240)
TargetDisplayLabel.Font = Enum.Font.GothamSemibold
TargetDisplayLabel.TextSize = 11
TargetDisplayLabel.TextXAlignment = Enum.TextXAlignment.Left
TargetDisplayLabel.ZIndex = 2

local PlayerListContainer = Instance.new("Frame", Tabs["Players"].Left)
PlayerListContainer.Size = UDim2.new(1, 0, 0, 180)
PlayerListContainer.BackgroundColor3 = Config.PanelBlack
PlayerListContainer.BackgroundTransparency = 0.3
PlayerListContainer.ZIndex = 2
Instance.new("UICorner", PlayerListContainer).CornerRadius = UDim.new(0, 6)

local PlayerScroll = Instance.new("ScrollingFrame", PlayerListContainer)
PlayerScroll.Size = UDim2.new(1, -10, 1, -10)
PlayerScroll.Position = UDim2.new(0, 5, 0, 5)
PlayerScroll.BackgroundTransparency = 1
PlayerScroll.ScrollBarThickness = 2
PlayerScroll.ZIndex = 2
local ScrollLayout = Instance.new("UIListLayout", PlayerScroll)
ScrollLayout.Padding = UDim.new(0, 4)

local function UpdatePlayerScrollList()
    for _, child in pairs(PlayerScroll:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
    local plist = Players:GetPlayers()
    PlayerScroll.CanvasSize = UDim2.new(0, 0, 0, #plist * 28)
    for _, p in pairs(plist) do
        if p ~= LocalPlayer then
            local PBtn = Instance.new("TextButton", PlayerScroll)
            PBtn.Size = UDim2.new(1, 0, 0, 24)
            PBtn.BackgroundColor3 = Config.ComponentBlack
            PBtn.BackgroundTransparency = 0.3
            PBtn.Text = "  " .. p.DisplayName
            PBtn.TextColor3 = Color3.fromRGB(210, 190, 230)
            PBtn.Font = Enum.Font.GothamMedium
            PBtn.TextSize = 11
            PBtn.TextXAlignment = Enum.TextXAlignment.Left
            PBtn.ZIndex = 2
            Instance.new("UICorner", PBtn).CornerRadius = UDim.new(0, 4)
            PBtn.MouseButton1Click:Connect(function()
                SelectedPlayerName = p.Name
                TargetDisplayLabel.Text = "Target: " .. p.DisplayName
                Flags.PiggybackActive = false; Flags.AttachActive = false; Flags.MeatbeatActive = false
                if UtilityConnection then UtilityConnection:Disconnect() end
            end)
        end
    end
end
Players.PlayerAdded:Connect(UpdatePlayerScrollList)
Players.PlayerRemoving:Connect(UpdatePlayerScrollList)
UpdatePlayerScrollList()

addSectionHeader(Tabs["Players"].Right, "Target Actions")
local function CreateActionBtn(text, callback)
    local Btn = Instance.new("TextButton", Tabs["Players"].Right)
    Btn.Size = UDim2.new(1, 0, 0, 32)
    Btn.BackgroundColor3 = Config.PanelBlack
    Btn.BackgroundTransparency = 0.3
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(240, 230, 250)
    Btn.Font = Enum.Font.GothamSemibold
    Btn.TextSize = 11
    Btn.ZIndex = 2
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    local Stroke = Instance.new("UIStroke", Btn)
    Stroke.Color = Color3.fromRGB(60, 35, 90)
    Btn.MouseButton1Click:Connect(callback)
    return Btn
end

CreateActionBtn("Piggyback Player", function()
    if SelectedPlayerName == "" then return end
    Flags.AttachActive = false; Flags.MeatbeatActive = false
    Flags.PiggybackActive = not Flags.PiggybackActive
    HandleUtilityLoops()
end)
CreateActionBtn("Attach to Player", function()
    if SelectedPlayerName == "" then return end
    Flags.PiggybackActive = false; Flags.MeatbeatActive = false
    Flags.AttachActive = not Flags.AttachActive
    HandleUtilityLoops()
end)
CreateActionBtn("Meatbeat Player", function()
    if SelectedPlayerName == "" then return end
    Flags.PiggybackActive = false; Flags.AttachActive = false
    Flags.MeatbeatActive = not Flags.MeatbeatActive
    HandleUtilityLoops()
end)

local BackpackDisplayBox = Instance.new("TextBox", Tabs["Players"].Right)
BackpackDisplayBox.Size = UDim2.new(1, 0, 0, 40)
BackpackDisplayBox.BackgroundColor3 = Config.ComponentBlack
BackpackDisplayBox.BackgroundTransparency = 0.3
BackpackDisplayBox.Text = "Backpack Data Displayed Here"
BackpackDisplayBox.TextColor3 = Color3.fromRGB(190, 170, 210)
BackpackDisplayBox.Font = Enum.Font.SourceSans
BackpackDisplayBox.TextSize = 12
BackpackDisplayBox.ClearTextOnFocus = false
BackpackDisplayBox.TextEditable = false
BackpackDisplayBox.TextWrapped = true
BackpackDisplayBox.ZIndex = 2
Instance.new("UICorner", BackpackDisplayBox).CornerRadius = UDim.new(0, 6)

CreateActionBtn("Backpack Player", function()
    if SelectedPlayerName == "" then return end
    local p = Players:FindFirstChild(SelectedPlayerName)
    local bp = p and p:FindFirstChildOfClass("Backpack")
    if bp then
        local items = {}
        for _, tool in pairs(bp:GetChildren()) do if tool:IsA("Tool") then table.insert(items, tool.Name) end end
        if p.Character then
            for _, tool in pairs(p.Character:GetChildren()) do if tool:IsA("Tool") then table.insert(items, tool.Name .. "*") end end
        end
        BackpackDisplayBox.Text = (#items > 0) and table.concat(items, ", ") or "Backpack Empty"
    else
        BackpackDisplayBox.Text = "Container Fail"
    end
end)

addSectionHeader(Tabs["Arsenal"].Left, "Aim Assistance")
CreatePremiumToggle(Tabs["Arsenal"].Left, "ArsenalAimbot", "Aimbot")
CreatePremiumToggle(Tabs["Arsenal"].Left, "ArsenalSilentAim", "Silent Aim")
CreatePremiumToggle(Tabs["Arsenal"].Left, "ArsenalTeamCheck", "Team Check")
CreatePremiumToggle(Tabs["Arsenal"].Left, "ArsenalDrawFov", "Draw FOV")
CreatePremiumSlider(Tabs["Arsenal"].Left, "FOV Size", 10, 500, 55, function(v) Config.ArsenalFovSize = v end)
CreatePremiumSlider(Tabs["Arsenal"].Left, "Sensitivity", 0.01, 1.0, 0.03, function(v) Config.ArsenalSensitivity = v end)

addSectionHeader(Tabs["Arsenal"].Right, "Weapon Mods")
CreatePremiumToggle(Tabs["Arsenal"].Right, "ArsenalNoRecoil", "No Recoil")
CreatePremiumToggle(Tabs["Arsenal"].Right, "ArsenalInfAmmo", "Infinite Ammo")
CreatePremiumToggle(Tabs["Arsenal"].Right, "ArsenalFireRate", "FireRate Mod")

addSectionHeader(Tabs["Visuals"].Left, "ESP Features")
CreatePremiumToggle(Tabs["Visuals"].Left, "EspActive", "Enable ESP")
CreatePremiumToggle(Tabs["Visuals"].Left, "EspNames", "Names")
CreatePremiumToggle(Tabs["Visuals"].Left, "EspHealth", "Health Bar")
CreatePremiumToggle(Tabs["Visuals"].Left, "EspInventory", "Inventory / Tools")
CreatePremiumToggle(Tabs["Visuals"].Left, "EspTracers", "Tracers (Bottom Screen)")
CreatePremiumToggle(Tabs["Visuals"].Left, "EspMM2Roles", "MM2 Role Detector")
CreatePremiumColorPicker(Tabs["Visuals"].Left, "Default ESP Color", function(col) end)

addSectionHeader(Tabs["Visuals"].Right, "World")
CreatePremiumToggle(Tabs["Visuals"].Right, "FullBright", "FullBright")
CreatePremiumToggle(Tabs["Visuals"].Right, "NoFog", "Remove Fog")

addSectionHeader(Tabs["Player"].Left, "NoClip Physics")
CreatePremiumToggle(Tabs["Player"].Left, "NoClipManual", "NoClip")
CreatePremiumToggle(Tabs["Player"].Left, "FlyHack", "Fly Hack")
CreatePremiumSlider(Tabs["Player"].Left, "Fly Speed", 10, 500, 50, function(v) Config.FlySpeedValue = v end)

addSectionHeader(Tabs["Player"].Left, "Accessibility")
CreatePremiumToggle(Tabs["Player"].Left, "BrokenArm", "Broken Arm Mode", function(on)
    if on then
        SendNotification("Razor", "Broken Arm ON  |  Q = Left  E = Right")
    else
        SendNotification("Razor", "Broken Arm OFF")
    end
end)

-- Broken Arm: smooth camera controls + working VC mute
local baYaw   = 0  -- accumulated yaw angle
local baPitch = 0  -- accumulated pitch angle
local baDist  = 12 -- camera distance from character

-- Smooth VC mute
local vcMuted = false
local function ToggleVC()
    vcMuted = not vcMuted
    local done = false
    -- Method 1: VoiceChatInternal (works on most executors)
    pcall(function()
        local vci = game:GetService("VoiceChatInternal")
        if vci then
            vci:SetMuted(vcMuted)
            done = true
        end
    end)
    -- Method 2: click the mute button in the Roblox VC UI
    if not done then
        pcall(function()
            local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
            for _, v in pairs(pg:GetDescendants()) do
                if (v:IsA("ImageButton") or v:IsA("TextButton")) then
                    local n = v.Name:lower()
                    if n:find("mute") or n:find("voice") or n:find("mic") then
                        v:Activate()
                        done = true
                        break
                    end
                end
            end
        end)
    end
    SendNotification("Razor", "Mic: " .. (vcMuted and "Muted 🔇" or "Unmuted 🎤"))
end

UserInputService.InputBegan:Connect(function(input, processed)
    if not Flags.BrokenArm then return end
    if processed then return end
    if input.KeyCode == Enum.KeyCode.V then ToggleVC() end
end)

-- Initialize yaw/pitch from current camera when enabled
local baInitialized = false
RunService.RenderStepped:Connect(function()
    if not Flags.BrokenArm then
        Camera.CameraType = Enum.CameraType.Custom
        baInitialized = false
        return
    end

    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    -- Grab starting angles from real camera on first frame
    if not baInitialized then
        local _, y, _ = Camera.CFrame:ToEulerAnglesYXZ()
        local cf = Camera.CFrame
        local dir = (hrp.Position - cf.Position)
        local px, _, _ = CFrame.new(Vector3.zero, dir):ToEulerAnglesYXZ()
        baYaw   = math.deg(y)
        baPitch = math.deg(px)
        baDist  = (Camera.CFrame.Position - hrp.Position).Magnitude
        baInitialized = true
    end

    Camera.CameraType = Enum.CameraType.Scriptable

    local dt = RunService.RenderStepped:Wait() -- unused but keeps dt reference
    local TURN  = 2.2
    local PITCH = 1.8

    if UserInputService:IsKeyDown(Enum.KeyCode.Q) then baYaw   = baYaw   + TURN  end
    if UserInputService:IsKeyDown(Enum.KeyCode.E) then baYaw   = baYaw   - TURN  end
    if UserInputService:IsKeyDown(Enum.KeyCode.F) then baPitch = math.clamp(baPitch + PITCH, -80, 80) end
    if UserInputService:IsKeyDown(Enum.KeyCode.G) then baPitch = math.clamp(baPitch - PITCH, -80, 80) end

    -- Build target camera CFrame from yaw + pitch around the character
    local targetCF = CFrame.new(hrp.Position)
        * CFrame.Angles(0, math.rad(baYaw), 0)
        * CFrame.Angles(math.rad(baPitch), 0, 0)
        * CFrame.new(0, 0, baDist)

    -- Smooth lerp so movement feels fluid not snappy
    Camera.CFrame = Camera.CFrame:Lerp(targetCF, 0.18)
end)

addSectionHeader(Tabs["Player"].Right, "System Info")
CreateSystemDisplayBox(Tabs["Player"].Right, "Username", LocalPlayer.Name)
CreateSystemDisplayBox(Tabs["Player"].Right, "Executor", typeof(getexecutorname) == "function" and getexecutorname() or "Unknown")
CreateSystemDisplayBox(Tabs["Player"].Right, "HWID", typeof(gethwid) == "function" and gethwid() or "Unsupported")

addSectionHeader(Tabs["Keyboard"].Left, "Rapid Key Press")
CreatePremiumToggle(Tabs["Keyboard"].Left, "KeyboardSpeed", "Enable Keyboard Spam", function(state)
    if state then startKeySpam() elseif keySpamConn then keySpamConn:Disconnect() end
end)
CreatePremiumSlider(Tabs["Keyboard"].Left, "Key Delay", 0.01, 0.5, 0.05, function(v) Config.KeyboardDelay = v end)

local keyFrame = Instance.new("Frame", Tabs["Keyboard"].Left)
keyFrame.Size = UDim2.new(1, 0, 0, 30)
keyFrame.BackgroundTransparency = 1
keyFrame.ZIndex = 2
local keyLabel = Instance.new("TextLabel", keyFrame)
keyLabel.Size = UDim2.new(0.5, -5, 1, 0)
keyLabel.BackgroundTransparency = 1
keyLabel.Text = "Key to spam:"
keyLabel.TextColor3 = Color3.fromRGB(210,190,230)
keyLabel.TextSize = 11
keyLabel.TextXAlignment = Enum.TextXAlignment.Left
keyLabel.ZIndex = 2
local keyInput = Instance.new("TextBox", keyFrame)
keyInput.Size = UDim2.new(0.3, 0, 0.7, 0)
keyInput.Position = UDim2.new(0.55, 0, 0.15, 0)
keyInput.BackgroundColor3 = Config.ComponentBlack
keyInput.BackgroundTransparency = 0.3
keyInput.Text = Config.KeyboardKey
keyInput.TextColor3 = Color3.new(1,1,1)
keyInput.TextSize = 11
keyInput.PlaceholderText = "key"
keyInput.ClearTextOnFocus = false
keyInput.ZIndex = 2
Instance.new("UICorner", keyInput).CornerRadius = UDim.new(0, 4)
keyInput.FocusLost:Connect(function() if #keyInput.Text == 1 then Config.KeyboardKey = keyInput.Text:lower() end end)

addSectionHeader(Tabs["UI"].Left, "Appearance")
CreatePremiumToggle(Tabs["UI"].Left, "StreamerMode", "Streamer Mode")
CreatePremiumToggle(Tabs["UI"].Left, "Watermark", "Show Watermark")

-- ── COLOR WHEEL ──────────────────────────────────────────────
-- Hex input that applies to ALL colors via ApplyTheme
local CWLabel = Instance.new("TextLabel", Tabs["UI"].Left)
CWLabel.Size = UDim2.new(1, 0, 0, 16)
CWLabel.BackgroundTransparency = 1
CWLabel.Text = "Theme Color (Hex)"
CWLabel.TextColor3 = Color3.fromRGB(190, 170, 220)
CWLabel.Font = Enum.Font.GothamSemibold
CWLabel.TextSize = 11
CWLabel.TextXAlignment = Enum.TextXAlignment.Left
CWLabel.ZIndex = 2

local CWRow = Instance.new("Frame", Tabs["UI"].Left)
CWRow.Size = UDim2.new(1, 0, 0, 32)
CWRow.BackgroundTransparency = 1
CWRow.ZIndex = 2

-- Color preview swatch
local CWSwatch = Instance.new("Frame", CWRow)
CWSwatch.Size = UDim2.new(0, 28, 0, 28)
CWSwatch.Position = UDim2.new(0, 0, 0.5, -14)
CWSwatch.BackgroundColor3 = Config.ThemeColor
CWSwatch.BorderSizePixel = 0
CWSwatch.ZIndex = 3
Instance.new("UICorner", CWSwatch).CornerRadius = UDim.new(0, 6)
RegisterTheme(function(col) CWSwatch.BackgroundColor3 = col end)

local CWInput = Instance.new("TextBox", CWRow)
CWInput.Size = UDim2.new(1, -36, 0, 28)
CWInput.Position = UDim2.new(0, 34, 0.5, -14)
CWInput.BackgroundColor3 = Config.ComponentBlack
CWInput.BackgroundTransparency = 0.3
CWInput.Text = "#9D4EDD"
CWInput.TextColor3 = Color3.new(1,1,1)
CWInput.PlaceholderText = "e.g. #FF00FF"
CWInput.Font = Enum.Font.Code
CWInput.TextSize = 12
CWInput.ZIndex = 3
Instance.new("UICorner", CWInput).CornerRadius = UDim.new(0, 6)
RegisterTheme(function(col, dc) CWInput.BackgroundColor3 = dc and dc.comp or Config.ComponentBlack end)

CWInput.FocusLost:Connect(function(enter)
    if not enter then return end
    local hex = CWInput.Text:gsub("#",""):gsub("%s","")
    local ok, col = pcall(Color3.fromHex, hex)
    if ok and typeof(col) == "Color3" then
        ApplyTheme(col)
        CWInput.Text = "#" .. hex:upper()
        SendNotification("Razor", "Theme color updated!")
    else
        CWInput.Text = "Bad hex"
        task.wait(1.2)
        CWInput.Text = "#9D4EDD"
    end
end)

-- Quick preset color buttons
local PresetRow = Instance.new("Frame", Tabs["UI"].Left)
PresetRow.Size = UDim2.new(1, 0, 0, 24)
PresetRow.BackgroundTransparency = 1
PresetRow.ZIndex = 2
local PresetLayout = Instance.new("UIListLayout", PresetRow)
PresetLayout.FillDirection = Enum.FillDirection.Horizontal
PresetLayout.Padding = UDim.new(0, 4)

local presets = {
    {"#9D4EDD", Color3.fromRGB(157, 78, 221)},   -- default purple
    {"#FF4466", Color3.fromRGB(255, 68, 102)},    -- red/pink
    {"#00CFFF", Color3.fromRGB(0, 207, 255)},     -- cyan
    {"#00FF88", Color3.fromRGB(0, 255, 136)},     -- green
    {"#FF8800", Color3.fromRGB(255, 136, 0)},     -- orange
    {"#FFFFFF", Color3.fromRGB(255, 255, 255)},   -- white
}
for _, preset in ipairs(presets) do
    local hex, col = preset[1], preset[2]
    local Dot = Instance.new("TextButton", PresetRow)
    Dot.Size = UDim2.new(0, 24, 1, 0)
    Dot.BackgroundColor3 = col
    Dot.Text = ""
    Dot.ZIndex = 3
    Dot.BorderSizePixel = 0
    Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)
    Dot.MouseButton1Click:Connect(function()
        ApplyTheme(col)
        CWInput.Text = hex
        SendNotification("Razor", "Theme color updated!")
    end)
end

addSectionHeader(Tabs["UI"].Left, "Dpaste Loader")
-- Dpaste: paste a script URL and run it
local DpasteLabel = Instance.new("TextLabel", Tabs["UI"].Left)
DpasteLabel.Size = UDim2.new(1, 0, 0, 14)
DpasteLabel.BackgroundTransparency = 1
DpasteLabel.Text = "Paste dpaste.com URL or raw ID:"
DpasteLabel.TextColor3 = Color3.fromRGB(170, 150, 200)
DpasteLabel.Font = Enum.Font.Gotham
DpasteLabel.TextSize = 10
DpasteLabel.TextXAlignment = Enum.TextXAlignment.Left
DpasteLabel.ZIndex = 2

local DpasteInput = Instance.new("TextBox", Tabs["UI"].Left)
DpasteInput.Size = UDim2.new(1, 0, 0, 28)
DpasteInput.BackgroundColor3 = Config.ComponentBlack
DpasteInput.BackgroundTransparency = 0.3
DpasteInput.Text = ""
DpasteInput.PlaceholderText = "dpaste.com/XXXXXXX"
DpasteInput.TextColor3 = Color3.new(1,1,1)
DpasteInput.Font = Enum.Font.Code
DpasteInput.TextSize = 11
DpasteInput.ZIndex = 2
Instance.new("UICorner", DpasteInput).CornerRadius = UDim.new(0, 6)
RegisterTheme(function(col, dc) DpasteInput.BackgroundColor3 = dc and dc.comp or Config.ComponentBlack end)

local DpasteBtn = Instance.new("TextButton", Tabs["UI"].Left)
DpasteBtn.Size = UDim2.new(1, 0, 0, 28)
DpasteBtn.BackgroundColor3 = Config.AccentPurple
DpasteBtn.BackgroundTransparency = 0.2
DpasteBtn.Text = "Load & Execute"
DpasteBtn.TextColor3 = Color3.new(1,1,1)
DpasteBtn.Font = Enum.Font.GothamBold
DpasteBtn.TextSize = 11
DpasteBtn.ZIndex = 2
Instance.new("UICorner", DpasteBtn).CornerRadius = UDim.new(0, 6)
RegisterTheme(function(col) DpasteBtn.BackgroundColor3 = col end)

DpasteBtn.MouseButton1Click:Connect(function()
    task.spawn(function()
        pcall(function()
            local raw = DpasteInput.Text:gsub("%s","")
            if raw == "" then SendNotification("Razor", "Enter a dpaste URL first"); return end

            -- Accept formats: dpaste.com/XXXX or just XXXX
            local id = raw:match("dpaste%.com/([^/]+)") or raw:match("([A-Z0-9]+)$")
            if not id then SendNotification("Razor", "Invalid dpaste URL"); return end

            local url = "https://dpaste.com/" .. id .. ".txt"
            SendNotification("Razor", "Loading from dpaste...")

            local ok, result = pcall(function()
                return game:HttpGet(url)
            end)

            if not ok or not result or result == "" then
                SendNotification("Razor", "Failed to fetch script")
                return
            end

            local execOk, execErr = pcall(loadstring(result))
            if execOk then
                SendNotification("Razor", "Script executed!")
            else
                SendNotification("Razor", "Exec error: " .. tostring(execErr):sub(1,40))
            end
        end)
    end)
end)

addSectionHeader(Tabs["UI"].Right, "Credits")

-- Credits card
local CreditsCard = Instance.new("Frame", Tabs["UI"].Right)
CreditsCard.Size = UDim2.new(1, 0, 0, 160)
CreditsCard.BackgroundColor3 = Config.PanelBlack
CreditsCard.BackgroundTransparency = 0.3
CreditsCard.BorderSizePixel = 0
CreditsCard.ZIndex = 2
Instance.new("UICorner", CreditsCard).CornerRadius = UDim.new(0, 10)
RegisterTheme(function(col, dc) CreditsCard.BackgroundColor3 = dc and dc.panel or Config.PanelBlack end)
local CreditsStroke = Instance.new("UIStroke", CreditsCard)
CreditsStroke.Color = Config.AccentPurple
CreditsStroke.Thickness = 1
RegisterTheme(function(col) CreditsStroke.Color = col end)

local CreatorLbl = Instance.new("TextLabel", CreditsCard)
CreatorLbl.Size = UDim2.new(1, 0, 0, 28)
CreatorLbl.Position = UDim2.new(0, 0, 0, 8)
CreatorLbl.BackgroundTransparency = 1
CreatorLbl.Text = "RAZOR CLIENT"
CreatorLbl.TextColor3 = Config.ThemeColor
CreatorLbl.Font = Enum.Font.GothamBold
CreatorLbl.TextSize = 15
CreatorLbl.ZIndex = 3
RegisterTheme(function(col) CreatorLbl.TextColor3 = col end)

local socials = {
    {"Telegram",  "VXB_vxb"},
    {"Discord",   "vxb._."},
    {"TikTok",    "@vxbnplm"},
    {"Instagram", "vxb.society"},
}
for i, s in ipairs(socials) do
    local row = Instance.new("TextLabel", CreditsCard)
    row.Size = UDim2.new(1, -16, 0, 20)
    row.Position = UDim2.new(0, 8, 0, 30 + (i-1)*28)
    row.BackgroundTransparency = 1
    row.Text = s[1] .. ":  " .. s[2]
    row.TextColor3 = Color3.fromRGB(210, 190, 240)
    row.Font = Enum.Font.GothamSemibold
    row.TextSize = 11
    row.TextXAlignment = Enum.TextXAlignment.Left
    row.ZIndex = 3

    -- Click to copy
    local copyBtn = Instance.new("TextButton", CreditsCard)
    copyBtn.Size = UDim2.new(1, -16, 0, 20)
    copyBtn.Position = row.Position
    copyBtn.BackgroundTransparency = 1
    copyBtn.Text = ""
    copyBtn.ZIndex = 4
    copyBtn.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(s[2])
            SendNotification("Razor", s[1] .. " copied!")
        end
    end)
end

addSectionHeader(Tabs["UI"].Right, "Session")
local UnloadBtn = Instance.new("TextButton", Tabs["UI"].Right)
UnloadBtn.Size = UDim2.new(1, 0, 0, 32)
UnloadBtn.BackgroundColor3 = Color3.fromRGB(70, 20, 20)
UnloadBtn.BackgroundTransparency = 0.2
UnloadBtn.Text = "Unload Client"
UnloadBtn.TextColor3 = Color3.fromRGB(255, 120, 120)
UnloadBtn.Font = Enum.Font.GothamBold
UnloadBtn.TextSize = 11
UnloadBtn.ZIndex = 2
Instance.new("UICorner", UnloadBtn).CornerRadius = UDim.new(0, 6)
UnloadBtn.MouseButton1Click:Connect(function()
    if UtilityConnection then UtilityConnection:Disconnect() end
    if keySpamConn then keySpamConn:Disconnect() end
    ClearEspDrawings()
    ScreenGui:Destroy(); EspFolder:Destroy(); FovCircle:Destroy()
end)

-- ============================================================
-- MM2 TAB UI
-- ============================================================

addSectionHeader(Tabs["MM2"].Left, "[ Murderer ]")
CreatePremiumToggle(Tabs["MM2"].Left, "MM2AutoKill", "Auto Kill All", function(v)
    if v then StartMM2AutoKill() end
end)
CreatePremiumToggle(Tabs["MM2"].Left, "MM2SpeedKill", "Speed Kill (Teleport To Target)", function(v)
    if Flags.MM2AutoKill then StartMM2AutoKill() end
end)
CreatePremiumToggle(Tabs["MM2"].Left, "MM2Aimbot", "Aimbot (Lock On Nearest)")
CreatePremiumToggle(Tabs["MM2"].Left, "MM2AutoShoot", "Auto Shoot Gun", function(v)
    if v then StartMM2AutoShoot() end
end)

addSectionHeader(Tabs["MM2"].Left, "[ Sheriff ]")
CreatePremiumToggle(Tabs["MM2"].Left, "MM2SheriffAutoShoot", "Sheriff Auto Shoot", function(v)
    if v then StartMM2SheriffShoot() end
end)
CreatePremiumToggle(Tabs["MM2"].Left, "MM2AutoPickupGun", "Auto Pickup Gun", function(v)
    if v then StartMM2AutoPickup() end
end)

addSectionHeader(Tabs["MM2"].Right, "[ Innocent ]")
CreatePremiumToggle(Tabs["MM2"].Right, "MM2InnocentGodMode", "God Mode (Max HP)")

addSectionHeader(Tabs["MM2"].Right, "[ Info ]")
local mm2InfoLbl = Instance.new("TextLabel", Tabs["MM2"].Right)
mm2InfoLbl.Size = UDim2.new(1, 0, 0, 130)
mm2InfoLbl.BackgroundTransparency = 1
mm2InfoLbl.Text = "Auto Kill: equips Knife and fires\nkill remote on nearest player.\n\nSpeed Kill: teleports you onto\nthem before firing.\n\nSheriff Auto Shoot: fires your\ngun at nearest player.\n\nAuto Pickup: runs to any\ndropped gun and grabs it.\n\nGod Mode: keeps your HP\nat max every frame."
mm2InfoLbl.TextColor3 = Color3.fromRGB(160, 140, 180)
mm2InfoLbl.Font = Enum.Font.Gotham
mm2InfoLbl.TextSize = 10
mm2InfoLbl.TextWrapped = true
mm2InfoLbl.TextXAlignment = Enum.TextXAlignment.Left
mm2InfoLbl.ZIndex = 2

-- ============================================================
-- GAME-SPECIFIC TAB CONTENT
-- ============================================================

-- Helper used in game tabs
local function GameBtn(parent, text, cb)
    local B = Instance.new("TextButton", parent)
    B.Size = UDim2.new(1, 0, 0, 30)
    B.BackgroundColor3 = Config.PanelBlack
    B.BackgroundTransparency = 0.3
    B.Text = text; B.TextColor3 = Color3.fromRGB(240,230,250)
    B.Font = Enum.Font.GothamSemibold; B.TextSize = 11; B.ZIndex = 2
    Instance.new("UICorner", B).CornerRadius = UDim.new(0,6)
    Instance.new("UIStroke", B).Color = Color3.fromRGB(60,35,90)
    B.MouseButton1Click:Connect(function() pcall(cb, B) end)
    return B
end
local function GameToggle(parent, label, onFn, offFn)
    local active = false
    local B = GameBtn(parent, label .. ": OFF", function(b)
        active = not active
        b.Text = label .. (active and ": ON" or ": OFF")
        b.TextColor3 = active and Config.EspColor or Color3.fromRGB(240,230,250)
        if active then onFn() else pcall(offFn) end
        SendNotification("Razor", label .. (active and " Enabled" or " Disabled"))
    end)
    return B
end

-- ── BLOX FRUITS ──────────────────────────────────────────────
-- ── BLOX FRUITS ──────────────────────────────────────────────
addSectionHeader(Tabs["BloxFruits"].Left, "Blox Fruits")
RunService.Heartbeat:Connect(function()
    if getgenv().BFGod then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end
end)
GameToggle(Tabs["BloxFruits"].Left, "Auto Farm Mobs", function()
    getgenv().BFAutoFarm = true
    task.spawn(function()
        while getgenv().BFAutoFarm do
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local snap = Workspace:GetDescendants()
                for _, v in ipairs(snap) do
                    if not getgenv().BFAutoFarm then break end
                    if v:IsA("Model") and v.Parent and v:FindFirstChild("Humanoid") and not Players:GetPlayerFromCharacter(v) then
                        local vhrp = v:FindFirstChild("HumanoidRootPart")
                        local hum2 = v:FindFirstChildOfClass("Humanoid")
                        if vhrp and hum2 and hum2.Health > 0 then
                            hrp.CFrame = CFrame.new(vhrp.Position + Vector3.new(0,2,2))
                            task.wait(0.1)
                            local char = LocalPlayer.Character
                            if char then
                                for _, tool in pairs(char:GetChildren()) do
                                    if tool:IsA("Tool") then
                                        local rem = tool:FindFirstChildOfClass("RemoteEvent")
                                        if rem then pcall(function() rem:FireServer(vhrp.Position) end) end
                                    end
                                end
                            end
                        end
                    end
                end
            end)
            task.wait(0.3)
        end
    end)
end, function() getgenv().BFAutoFarm = false end)
GameToggle(Tabs["BloxFruits"].Left, "God Mode", function()
    getgenv().BFGod = true
end, function() getgenv().BFGod = false end)
GameBtn(Tabs["BloxFruits"].Left, "Collect Nearby Fruits", function()
    pcall(function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local snap = Workspace:GetDescendants()
        for _, v in ipairs(snap) do
            if v:IsA("BasePart") and v.Parent and v.Name:lower():find("fruit") and (v.Position - hrp.Position).Magnitude < 500 then
                hrp.CFrame = CFrame.new(v.Position + Vector3.new(0,3,0))
                task.wait(0.2)
            end
        end
    end)
end)
addSectionHeader(Tabs["BloxFruits"].Right, "Teleport")
GameBtn(Tabs["BloxFruits"].Right, "First Sea", function()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = CFrame.new(972, 9, 1450) end
end)
GameBtn(Tabs["BloxFruits"].Right, "Second Sea", function()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = CFrame.new(-268, 10, -1640) end
end)
GameBtn(Tabs["BloxFruits"].Right, "Third Sea", function()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = CFrame.new(-8055, 9, -3889) end
end)

-- ── JAILBREAK ─────────────────────────────────────────────────
addSectionHeader(Tabs["Jailbreak"].Left, "Jailbreak")
GameToggle(Tabs["Jailbreak"].Left, "Auto Rob", function()
    getgenv().JBAutoRob = true
    task.spawn(function()
        while getgenv().JBAutoRob do
            pcall(function()
                local snap = ReplicatedStorage:GetDescendants()
                for _, v in ipairs(snap) do
                    if v:IsA("RemoteEvent") then
                        local n = v.Name:lower()
                        if n:find("rob") or n:find("cashier") or n:find("bank") then
                            pcall(function() v:FireServer() end)
                        end
                    end
                end
            end)
            task.wait(3)
        end
    end)
end, function() getgenv().JBAutoRob = false end)
addSectionHeader(Tabs["Jailbreak"].Right, "Teleport")
GameBtn(Tabs["Jailbreak"].Right, "Jewelry Store", function()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = CFrame.new(247, 18, 37) end
end)
GameBtn(Tabs["Jailbreak"].Right, "Bank", function()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = CFrame.new(-170, 18, 805) end
end)
GameBtn(Tabs["Jailbreak"].Right, "Museum", function()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = CFrame.new(2290, 17, 570) end
end)
GameBtn(Tabs["Jailbreak"].Right, "Power Plant", function()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = CFrame.new(3100, 17, -95) end
end)

-- ── DA HOOD ───────────────────────────────────────────────────
addSectionHeader(Tabs["Da Hood"].Left, "Da Hood")
RunService.Heartbeat:Connect(function()
    if getgenv().DHGod then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end
end)
GameToggle(Tabs["Da Hood"].Left, "God Mode", function()
    getgenv().DHGod = true
end, function() getgenv().DHGod = false end)
GameToggle(Tabs["Da Hood"].Left, "Auto Rob ATM", function()
    getgenv().DHAutoRob = true
    task.spawn(function()
        while getgenv().DHAutoRob do
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local snap = Workspace:GetDescendants()
                for _, v in ipairs(snap) do
                    if v.Name:upper() == "ATM" or v.Name:lower():find("atm") then
                        local bp = (v:IsA("BasePart") and v) or v:FindFirstChildOfClass("BasePart")
                        if bp and (bp.Position - hrp.Position).Magnitude < 400 then
                            hrp.CFrame = CFrame.new(bp.Position + Vector3.new(0,3,2))
                            task.wait(0.5)
                            for _, rem in pairs(v:GetDescendants()) do
                                if rem:IsA("RemoteEvent") then pcall(function() rem:FireServer() end) end
                            end
                        end
                    end
                end
            end)
            task.wait(4)
        end
    end)
end, function() getgenv().DHAutoRob = false end)
addSectionHeader(Tabs["Da Hood"].Right, "Utility")
GameBtn(Tabs["Da Hood"].Right, "Grab All Guns", function()
    pcall(function()
        local snap = Workspace:GetDescendants()
        for _, v in ipairs(snap) do
            if v:IsA("Tool") and v.Parent then
                local n = v.Name:lower()
                if n:find("gun") or n:find("pistol") or n:find("rifle") or n:find("ak") or n:find("uzi") then
                    pcall(function() v.Parent = LocalPlayer.Backpack end)
                end
            end
        end
    end)
end)

-- ── PHANTOM FORCES ────────────────────────────────────────────
addSectionHeader(Tabs["Phantom Forces"].Left, "Phantom Forces")
RunService.RenderStepped:Connect(function()
    if getgenv().PFAimbot then
        local target = MM2GetClosestTarget()
        if target and target.Character then
            local head = target.Character:FindFirstChild("Head")
            if head then Camera.CFrame = CFrame.new(Camera.CFrame.Position, head.Position) end
        end
    end
    if getgenv().PFNoRecoil then
        pcall(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.CameraOffset = Vector3.new(0,0,0) end
        end)
    end
end)
GameToggle(Tabs["Phantom Forces"].Left, "Aimbot", function()
    getgenv().PFAimbot = true
end, function() getgenv().PFAimbot = false end)
GameToggle(Tabs["Phantom Forces"].Left, "No Recoil", function()
    getgenv().PFNoRecoil = true
end, function() getgenv().PFNoRecoil = false end)

-- ── BAD BUSINESS ──────────────────────────────────────────────
addSectionHeader(Tabs["Bad Business"].Left, "Bad Business")
RunService.RenderStepped:Connect(function()
    if getgenv().BBAimbot then
        local target = MM2GetClosestTarget()
        if target and target.Character then
            local head = target.Character:FindFirstChild("Head")
            if head then Camera.CFrame = CFrame.new(Camera.CFrame.Position, head.Position) end
        end
    end
end)
GameToggle(Tabs["Bad Business"].Left, "Aimbot", function()
    getgenv().BBAimbot = true
end, function() getgenv().BBAimbot = false end)

-- ── BLADE BALL ────────────────────────────────────────────────
addSectionHeader(Tabs["Blade Ball"].Left, "Blade Ball")
GameToggle(Tabs["Blade Ball"].Left, "Auto Parry", function()
    getgenv().BBallParry = true
    task.spawn(function()
        pcall(function()
            local Remotes = ReplicatedStorage:WaitForChild("Remotes", 10)
            local Balls   = Workspace:WaitForChild("Balls", 10)
            if not Remotes or not Balls then
                SendNotification("Razor", "Blade Ball: Remotes not found")
                return
            end
            local function Parry()
                pcall(function() Remotes:WaitForChild("ParryButtonPress"):FireServer() end)
            end
            local function TrackBall(ball)
                if not ball:IsA("BasePart") then return end
                local oldPos  = ball.Position
                local oldTick = tick()
                ball:GetPropertyChangedSignal("Position"):Connect(function()
                    if not getgenv().BBallParry then return end
                    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if not hrp then return end
                    local dist = (ball.Position - hrp.Position).Magnitude
                    local dt   = tick() - oldTick
                    if dt > 0 then
                        local vel = (oldPos - ball.Position).Magnitude / dt
                        oldPos  = ball.Position
                        oldTick = tick()
                        if vel > 0 and (dist / vel) <= 0.4 and dist < 40 then
                            Parry()
                        end
                    end
                end)
            end
            for _, ball in pairs(Balls:GetChildren()) do pcall(TrackBall, ball) end
            Balls.ChildAdded:Connect(function(ball)
                if not getgenv().BBallParry then return end
                task.wait(0.05)
                pcall(TrackBall, ball)
            end)
        end)
    end)
end, function() getgenv().BBallParry = false end)

GameToggle(Tabs["Blade Ball"].Left, "Auto Spam", function()
    getgenv().BBallSpam = true
    task.spawn(function()
        while getgenv().BBallSpam do
            pcall(function()
                local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
                if Remotes then
                    local parry = Remotes:FindFirstChild("ParryButtonPress")
                    if parry then parry:FireServer() end
                end
            end)
            task.wait(0.08)
        end
    end)
end, function() getgenv().BBallSpam = false end)

-- ── RIVALS ────────────────────────────────────────────────────
addSectionHeader(Tabs["Rivals"].Left, "Rivals")
RunService.RenderStepped:Connect(function()
    if getgenv().RivAimbot then
        local target = MM2GetClosestTarget()
        if target and target.Character then
            local head = target.Character:FindFirstChild("Head")
            if head then Camera.CFrame = CFrame.new(Camera.CFrame.Position, head.Position) end
        end
    end
end)
RunService.Heartbeat:Connect(function()
    if getgenv().RivGod then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end
end)
GameToggle(Tabs["Rivals"].Left, "Aimbot", function()
    getgenv().RivAimbot = true
end, function() getgenv().RivAimbot = false end)
GameToggle(Tabs["Rivals"].Left, "God Mode", function()
    getgenv().RivGod = true
end, function() getgenv().RivGod = false end)

-- ── TOWER OF HELL ─────────────────────────────────────────────
addSectionHeader(Tabs["Tower"].Left, "Tower of Hell")
RunService.Stepped:Connect(function()
    if getgenv().TOHNoclip then
        local char = LocalPlayer.Character
        if char then
            for _, p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end
end)
GameBtn(Tabs["Tower"].Left, "Skip to Top", function()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local highest = hrp.Position
    local snap = Workspace:GetDescendants()
    for _, v in ipairs(snap) do
        if v:IsA("BasePart") and v.Anchored and v.Position.Y > highest.Y then highest = v.Position end
    end
    hrp.CFrame = CFrame.new(highest + Vector3.new(0,5,0))
    SendNotification("Razor", "Teleported to top!")
end)
GameToggle(Tabs["Tower"].Left, "No Clip", function()
    getgenv().TOHNoclip = true
end, function() getgenv().TOHNoclip = false end)

-- ── DOORS ─────────────────────────────────────────────────────
addSectionHeader(Tabs["Doors"].Left, "DOORS")
RunService.Heartbeat:Connect(function()
    if getgenv().DoorsGod then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end
end)
GameToggle(Tabs["Doors"].Left, "God Mode", function()
    getgenv().DoorsGod = true
end, function() getgenv().DoorsGod = false end)
GameBtn(Tabs["Doors"].Left, "Skip to Next Room", function()
    pcall(function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local bestRoom, bestNum = nil, 0
        for _, v in pairs(Workspace:GetChildren()) do
            local num = tonumber(v.Name)
            if num and num > bestNum then bestNum = num; bestRoom = v end
        end
        if bestRoom then
            local bp = bestRoom:FindFirstChildOfClass("BasePart")
            if bp then hrp.CFrame = CFrame.new(bp.Position + Vector3.new(0,5,0)) end
        end
    end)
end)

-- ── PET SIMULATOR X ───────────────────────────────────────────
addSectionHeader(Tabs["PetSim"].Left, "Pet Simulator X")
GameToggle(Tabs["PetSim"].Left, "Auto Farm Coins", function()
    getgenv().PSXFarm = true
    task.spawn(function()
        while getgenv().PSXFarm do
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local snap = Workspace:GetDescendants()
                for _, v in ipairs(snap) do
                    if not getgenv().PSXFarm then break end
                    if v:IsA("BasePart") and v.Parent then
                        local n = v.Name:lower()
                        if n == "coin" or n == "gem" or n:find("coin") or n:find("gem") then
                            hrp.CFrame = CFrame.new(v.Position)
                            task.wait(0.05)
                        end
                    end
                end
            end)
            task.wait(0.5)
        end
    end)
end, function() getgenv().PSXFarm = false end)

-- ── PROJECT SLAYERS ───────────────────────────────────────────
addSectionHeader(Tabs["Project Slayers"].Left, "Project Slayers")
RunService.Heartbeat:Connect(function()
    if getgenv().PSGod then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end
end)
GameToggle(Tabs["Project Slayers"].Left, "God Mode", function()
    getgenv().PSGod = true
end, function() getgenv().PSGod = false end)
GameToggle(Tabs["Project Slayers"].Left, "Auto Farm", function()
    getgenv().PSAutoFarm = true
    task.spawn(function()
        while getgenv().PSAutoFarm do
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local snap = Workspace:GetDescendants()
                for _, v in ipairs(snap) do
                    if not getgenv().PSAutoFarm then break end
                    if v:IsA("Model") and v.Parent and v:FindFirstChild("Humanoid") and not Players:GetPlayerFromCharacter(v) then
                        local vhrp = v:FindFirstChild("HumanoidRootPart")
                        local hum2 = v:FindFirstChildOfClass("Humanoid")
                        if vhrp and hum2 and hum2.Health > 0 then
                            hrp.CFrame = CFrame.new(vhrp.Position + Vector3.new(0,2,2))
                            task.wait(0.15)
                        end
                    end
                end
            end)
            task.wait(0.3)
        end
    end)
end, function() getgenv().PSAutoFarm = false end)

-- ── TYPE SOUL ─────────────────────────────────────────────────
addSectionHeader(Tabs["Type Soul"].Left, "Type Soul")
RunService.Heartbeat:Connect(function()
    if getgenv().TSGod then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end
end)
GameToggle(Tabs["Type Soul"].Left, "God Mode", function()
    getgenv().TSGod = true
end, function() getgenv().TSGod = false end)
GameToggle(Tabs["Type Soul"].Left, "Auto Farm", function()
    getgenv().TSAutoFarm = true
    task.spawn(function()
        while getgenv().TSAutoFarm do
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local snap = Workspace:GetDescendants()
                for _, v in ipairs(snap) do
                    if not getgenv().TSAutoFarm then break end
                    if v:IsA("Model") and v.Parent and v:FindFirstChild("Humanoid") and not Players:GetPlayerFromCharacter(v) then
                        local vhrp = v:FindFirstChild("HumanoidRootPart")
                        local hum2 = v:FindFirstChildOfClass("Humanoid")
                        if vhrp and hum2 and hum2.Health > 0 then
                            hrp.CFrame = CFrame.new(vhrp.Position + Vector3.new(0,2,2))
                            task.wait(0.15)
                        end
                    end
                end
            end)
            task.wait(0.3)
        end
    end)
end, function() getgenv().TSAutoFarm = false end)

-- ── SHINDO LIFE ───────────────────────────────────────────────
addSectionHeader(Tabs["Shindo"].Left, "Shindo Life")
RunService.Heartbeat:Connect(function()
    if getgenv().SHGod then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end
end)
GameToggle(Tabs["Shindo"].Left, "God Mode", function()
    getgenv().SHGod = true
end, function() getgenv().SHGod = false end)
GameToggle(Tabs["Shindo"].Left, "Auto Farm", function()
    getgenv().SHFarm = true
    task.spawn(function()
        while getgenv().SHFarm do
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local snap = Workspace:GetDescendants()
                for _, v in ipairs(snap) do
                    if not getgenv().SHFarm then break end
                    if v:IsA("Model") and v.Parent and v:FindFirstChild("Humanoid") and not Players:GetPlayerFromCharacter(v) then
                        local vhrp = v:FindFirstChild("HumanoidRootPart")
                        local hum2 = v:FindFirstChildOfClass("Humanoid")
                        if vhrp and hum2 and hum2.Health > 0 then
                            hrp.CFrame = CFrame.new(vhrp.Position + Vector3.new(0,2,2))
                            task.wait(0.15)
                        end
                    end
                end
            end)
            task.wait(0.3)
        end
    end)
end, function() getgenv().SHFarm = false end)

-- ── GENERIC CONTENT FOR REMAINING GAME TABS ───────────────────
-- All remaining game tabs get a standard set of universal cheats
local genericGameTabs = {
    "Flee", "Survive", "Piggy", "Obby Creator", "Speed Run", "Natural Dis",
    "Work at Pizza", "Theme Park", "Lumber Tycoon", "Mining Sim", "Pet Legends",
    "Anime Fighting", "Dragon Ball", "King Legacy", "Fruit Battlegrounds",
    "Ro-Ghoul", "Vesteria", "Arcane Odyssey", "Grand Piece", "Southwest Florida",
    "Gym League", "Ninja Legends", "Clicker Sim", "Tapping Legends", "BIG Games",
    "Kaiju Universe", "Counter Blox", "Strucid", "Islands", "Skyblock",
    "Restaurant", "Car Dealership", "Driving Empire", "Vehicle Legends",
    "Baseplate", "Entry Point", "Emergency Response", "Livetopia",
    "Anime Battlegrounds", "Soul Eater", "Demon Slayer", "Untitled Boxing",
    "Boxing League", "Super Golf", "Mini Golf", "Murder", "Freeze Tag",
    "Hide And Seek", "Epic Minigames", "Mega Fun Obby", "Rainbow Friends",
    "Poppy Playtime", "Break In", "Identity Fraud", "Dead Silence", "The Mimic",
    "Apeirophobia", "Pressure", "Amanda", "Backrooms", "SCP", "Military Tycoon",
    "Prison Life", "Cops vs Robbers", "Spray Paint", "Royale High",
    "Dress To Impress", "Fashion Famous", "Star Struck", "Horse Valley",
    "My Restaurant", "Roblox", "BrookHaven", "AdoptMe", "Bedwars",
    "Funky Friday", "Tower", "Doors", "PetSim",
}

-- Single persistent connections for generic tab features (never reconnect)
RunService.Heartbeat:Connect(function()
    for _, tabKey in ipairs(genericGameTabs) do
        if getgenv()["_god_"..tabKey] then
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health = hum.MaxHealth end
        end
    end
end)

RunService.Stepped:Connect(function()
    for _, tabKey in ipairs(genericGameTabs) do
        if getgenv()["_noclip_"..tabKey] then
            local char = LocalPlayer.Character
            if char then
                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end
    end
end)

for _, tabKey in ipairs(genericGameTabs) do
    if Tabs[tabKey] then
        addSectionHeader(Tabs[tabKey].Left, "General Cheats")
        GameToggle(Tabs[tabKey].Left, "God Mode", function()
            getgenv()["_god_"..tabKey] = true
        end, function() getgenv()["_god_"..tabKey] = false end)

        GameToggle(Tabs[tabKey].Left, "No Clip", function()
            getgenv()["_noclip_"..tabKey] = true
        end, function() getgenv()["_noclip_"..tabKey] = false end)

        GameToggle(Tabs[tabKey].Left, "Auto Farm", function()
            getgenv()["_farm_"..tabKey] = true
            task.spawn(function()
                while getgenv()["_farm_"..tabKey] do
                    pcall(function()
                        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if not hrp then return end
                        -- snapshot descendants to avoid iteration-while-destroy crash
                        local list = Workspace:GetDescendants()
                        for _, v in ipairs(list) do
                            if not getgenv()["_farm_"..tabKey] then break end
                            if v:IsA("Model") and v.Parent and v:FindFirstChild("Humanoid") and not Players:GetPlayerFromCharacter(v) then
                                local vhrp = v:FindFirstChild("HumanoidRootPart")
                                if vhrp then
                                    hrp.CFrame = CFrame.new(vhrp.Position + Vector3.new(0,3,2))
                                    local hum = v:FindFirstChildOfClass("Humanoid")
                                    if hum then hum.Health = 0 end
                                end
                            end
                        end
                    end)
                    task.wait(0.3)
                end
            end)
        end, function() getgenv()["_farm_"..tabKey] = false end)

        addSectionHeader(Tabs[tabKey].Right, "Utility")
        GameBtn(Tabs[tabKey].Right, "Collect All Items", function()
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local list = Workspace:GetDescendants()
                for _, v in ipairs(list) do
                    if v:IsA("BasePart") and v.Parent then
                        local n = v.Name:lower()
                        if n:find("coin") or n:find("gem") or n:find("orb") or n:find("drop") then
                            hrp.CFrame = CFrame.new(v.Position)
                        end
                    end
                end
            end)
        end)

        GameBtn(Tabs[tabKey].Right, "Delete Nearby Parts", function()
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                -- snapshot first to avoid modifying while iterating
                local list = Workspace:GetChildren()
                for _, v in ipairs(list) do
                    if v and v.Parent and v:IsA("BasePart")
                       and not Players:GetPlayerFromCharacter(v.Parent)
                       and (v.Position - hrp.Position).Magnitude < 15 then
                        v:Destroy()
                    end
                end
            end)
        end)
    end
end

-- ── +1 SPEED KEYBOARD ESCAPE | CANDY & CHOCOLATE ─────────────
-- PlaceId: 95082159892680
-- Mechanic: every BasePart you step on = +1 speed stat.
-- Treadmills at each stage let you grind speed before the next stage.
-- ─────────────────────────────────────────────────────────────
addSectionHeader(Tabs["CandyKeyboard"].Left, "Speed Farm")

-- Auto Walk: teleports char across every key part in a radius to gain +1 per step
GameToggle(Tabs["CandyKeyboard"].Left, "Auto Walk (Farm Speed)", function()
    getgenv().CKAutoWalk = true
    task.spawn(function()
        while getgenv().CKAutoWalk do
            pcall(function()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                -- Snapshot descendants once per cycle to avoid mid-iteration changes
                local parts = Workspace:GetDescendants()
                for _, part in ipairs(parts) do
                    if not getgenv().CKAutoWalk then break end
                    if part:IsA("BasePart") and part.Parent and part ~= hrp
                       and (part.Position - hrp.Position).Magnitude < 200 then
                        hrp.CFrame = CFrame.new(part.Position + Vector3.new(0, 3, 0))
                        task.wait(0.03)
                    end
                end
            end)
            task.wait(0.1)
        end
    end)
end, function() getgenv().CKAutoWalk = false end)

-- Treadmill Farm: finds nearest treadmill and stands on it to grind passively
GameToggle(Tabs["CandyKeyboard"].Left, "Auto Treadmill Farm", function()
    getgenv().CKTreadmill = true
    task.spawn(function()
        while getgenv().CKTreadmill do
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                -- Treadmills are named "Treadmill" or similar in the game
                local closest, closestDist = nil, math.huge
                for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("BasePart") and (v.Name:lower():find("treadmill") or v.Name:lower():find("tread")) then
                        local d = (v.Position - hrp.Position).Magnitude
                        if d < closestDist then closestDist = d; closest = v end
                    end
                end
                if closest then
                    hrp.CFrame = CFrame.new(closest.Position + Vector3.new(0, 3, 0))
                    -- Simulate walking on treadmill by slightly moving back and forth
                    for i = 1, 20 do
                        if not getgenv().CKTreadmill then break end
                        hrp.CFrame = hrp.CFrame * CFrame.new(0, 0, (i % 2 == 0) and 0.5 or -0.5)
                        task.wait(0.05)
                    end
                end
            end)
            task.wait(0.1)
        end
    end)
end, function() getgenv().CKTreadmill = false end)

addSectionHeader(Tabs["CandyKeyboard"].Left, "Stage")

-- Skip Stage: teleports to the next stage checkpoint/end zone
GameBtn(Tabs["CandyKeyboard"].Left, "Skip to Next Stage", function()
    pcall(function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        -- Find stage end zone / finish parts
        local candidates = {}
        for _, v in pairs(Workspace:GetDescendants()) do
            local n = v.Name:lower()
            if v:IsA("BasePart") and (n:find("finish") or n:find("end") or n:find("goal") or n:find("stage") or n:find("checkpoint") or n:find("next")) then
                table.insert(candidates, v)
            end
        end
        -- Teleport to the furthest one (highest Y or furthest from spawn)
        local best = nil
        local bestDist = 0
        for _, v in pairs(candidates) do
            local d = v.Position.Magnitude
            if d > bestDist then bestDist = d; best = v end
        end
        if best then
            hrp.CFrame = CFrame.new(best.Position + Vector3.new(0, 5, 0))
            SendNotification("Razor", "Teleported to next stage!")
        else
            -- Fallback: teleport far forward on Z axis
            hrp.CFrame = hrp.CFrame * CFrame.new(0, 0, -300)
            SendNotification("Razor", "No stage found - moved forward")
        end
    end)
end)

-- Teleport to End: goes to the very end of the map
GameBtn(Tabs["CandyKeyboard"].Left, "Teleport to Map End", function()
    pcall(function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        -- Find the part with the highest Z or furthest position
        local furthest, furthestDist = nil, 0
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") and v.Anchored then
                local d = v.Position.Magnitude
                if d > furthestDist then furthestDist = d; furthest = v end
            end
        end
        if furthest then
            hrp.CFrame = CFrame.new(furthest.Position + Vector3.new(0, 10, 0))
            SendNotification("Razor", "Teleported to end of map!")
        end
    end)
end)

addSectionHeader(Tabs["CandyKeyboard"].Right, "Player")

-- God Mode
GameToggle(Tabs["CandyKeyboard"].Right, "God Mode", function()
    getgenv().CKGod = true
    RunService.Heartbeat:Connect(function()
        if not getgenv().CKGod then return end
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end)
end, function() getgenv().CKGod = false end)

-- No Clip
GameToggle(Tabs["CandyKeyboard"].Right, "No Clip", function()
    getgenv().CKNoclip = true
    RunService.Stepped:Connect(function()
        if not getgenv().CKNoclip then return end
        local char = LocalPlayer.Character
        if char then
            for _, p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end)
end, function() getgenv().CKNoclip = false end)

-- Infinite Jump
GameToggle(Tabs["CandyKeyboard"].Right, "Infinite Jump", function()
    getgenv().CKInfJump = true
    UserInputService.JumpRequest:Connect(function()
        if not getgenv().CKInfJump then return end
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end)
end, function() getgenv().CKInfJump = false end)

addSectionHeader(Tabs["CandyKeyboard"].Right, "Speed Stat")

-- Set WalkSpeed high so you cover more keys per second while auto-walking
local CKSpeedVal = 100
local CKSpeedConn = nil
local CKSpeedValLabel = Instance.new("TextLabel", Tabs["CandyKeyboard"].Right)
CKSpeedValLabel.Size = UDim2.new(1, 0, 0, 18)
CKSpeedValLabel.BackgroundColor3 = Color3.fromRGB(20, 10, 32)
CKSpeedValLabel.BackgroundTransparency = 0.3
CKSpeedValLabel.Text = "Walk Speed: " .. CKSpeedVal
CKSpeedValLabel.TextColor3 = Color3.fromRGB(220, 200, 240)
CKSpeedValLabel.Font = Enum.Font.GothamSemibold
CKSpeedValLabel.TextSize = 11
CKSpeedValLabel.ZIndex = 2
Instance.new("UICorner", CKSpeedValLabel).CornerRadius = UDim.new(0, 4)

local CKSpeedRow = Instance.new("Frame", Tabs["CandyKeyboard"].Right)
CKSpeedRow.Size = UDim2.new(1, 0, 0, 26)
CKSpeedRow.BackgroundTransparency = 1
local CKSpeedLayout = Instance.new("UIListLayout", CKSpeedRow)
CKSpeedLayout.FillDirection = Enum.FillDirection.Horizontal
CKSpeedLayout.Padding = UDim.new(0, 4)

local function UpdateCKSpeed()
    if CKSpeedConn then CKSpeedConn:Disconnect() end
    CKSpeedConn = RunService.RenderStepped:Connect(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = CKSpeedVal end
    end)
    CKSpeedValLabel.Text = "Walk Speed: " .. CKSpeedVal
end

local function CKSpeedBtn(txt, col, bg, delta)
    local B = Instance.new("TextButton", CKSpeedRow)
    B.Size = UDim2.new(0.5, -2, 1, 0)
    B.BackgroundColor3 = bg
    B.Text = txt; B.TextColor3 = col
    B.Font = Enum.Font.GothamBold; B.TextSize = 13; B.ZIndex = 2
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 4)
    B.MouseButton1Click:Connect(function()
        CKSpeedVal = math.clamp(CKSpeedVal + delta, 16, 1000)
        UpdateCKSpeed()
    end)
end
CKSpeedBtn("─", Color3.fromRGB(255,100,100), Color3.fromRGB(35,15,15), -20)
CKSpeedBtn("+", Color3.fromRGB(100,255,130), Color3.fromRGB(15,35,18),  20)

-- Auto Rebirth helper: clicks the rebirth button when it finds it
GameToggle(Tabs["CandyKeyboard"].Right, "Auto Rebirth", function()
    getgenv().CKRebirth = true
    task.spawn(function()
        while getgenv().CKRebirth do
            pcall(function()
                -- Rebirth UI is usually in PlayerGui
                local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
                if pg then
                    for _, v in pairs(pg:GetDescendants()) do
                        if v:IsA("TextButton") and v.Name:lower():find("rebirth") and v.Visible then
                            local click = v.MouseButton1Click
                            if click then
                                -- Simulate click via fire
                                v:FireEvent("MouseButton1Click")
                            end
                            -- Also try the remote route
                            for _, rem in pairs(ReplicatedStorage:GetDescendants()) do
                                if rem:IsA("RemoteEvent") and rem.Name:lower():find("rebirth") then
                                    rem:FireServer()
                                end
                            end
                        end
                    end
                end
            end)
            task.wait(3)
        end
    end)
end, function() getgenv().CKRebirth = false end)

-- ── RE:AURA ───────────────────────────────────────────────────
-- PlaceId: 96576822368326
-- Tower climbing game — climb stairs, gain aura per step, push others off
-- Workspace structure: stairs are Parts/Wedges inside a "Map" or "Tower" model
-- Q=Aura, C=Sprint, F=Push, E=Rest
-- ─────────────────────────────────────────────────────────────

addSectionHeader(Tabs["ReAura"].Left, "[ Tower ]")

-- Find the actual tower top by looking for the stair structure
-- Re:Aura's stairs are inside a model — find the highest STAIR part not skybox/baseplate
local function FindTowerTop()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    -- Strategy: find all walkable parts (not terrain, not skybox/baseplate)
    -- Filter by: part must be small enough to be a stair (not 10000x1x10000 baseplate)
    -- and must be reasonably close horizontally to the spawn area
    local spawnPos = Vector3.new(0, 0, 0)
    -- Find spawn point
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("SpawnLocation") then spawnPos = v.Position; break end
    end

    local bestPart = nil
    local bestY    = -math.huge

    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and v.Anchored and not v:IsA("Terrain") then
            -- Skip enormous parts (baseplate/skybox/ground)
            local sz = v.Size
            if sz.X < 200 and sz.Z < 200 then
                -- Must be within 300 studs horizontally of spawn
                local horizDist = Vector2.new(v.Position.X - spawnPos.X, v.Position.Z - spawnPos.Z).Magnitude
                if horizDist < 300 and v.Position.Y > bestY then
                    bestY    = v.Position.Y
                    bestPart = v
                end
            end
        end
    end
    return bestPart
end

GameBtn(Tabs["ReAura"].Left, "Teleport to Top", function()
    pcall(function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local top = FindTowerTop()
        if top then
            hrp.CFrame = CFrame.new(top.Position + Vector3.new(0, 4, 0))
            SendNotification("Razor", "Teleported to tower top!")
        else
            -- Fallback: move straight up from current pos
            hrp.CFrame = CFrame.new(hrp.Position + Vector3.new(0, 500, 0))
            SendNotification("Razor", "Moved up - aim manually")
        end
    end)
end)

-- Auto Climb: keeps stepping up stair by stair using BodyPosition
GameToggle(Tabs["ReAura"].Left, "Auto Climb (Farm Aura)", function()
    getgenv().RAAutoClimb = true
    task.spawn(function()
        while getgenv().RAAutoClimb do
            pcall(function()
                local char = LocalPlayer.Character
                local hrp  = char and char:FindFirstChild("HumanoidRootPart")
                local hum  = char and char:FindFirstChildOfClass("Humanoid")
                if not hrp or not hum then return end

                -- Find the nearest part that is higher than us and close by
                local myPos   = hrp.Position
                local bestPart = nil
                local bestY    = myPos.Y + 0.5  -- must be above us
                local bestHoriz = math.huge

                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("BasePart") and v.Anchored and not v:IsA("Terrain") then
                        local sz = v.Size
                        if sz.X < 200 and sz.Z < 200 then
                            local horizDist = Vector2.new(v.Position.X - myPos.X, v.Position.Z - myPos.Z).Magnitude
                            if horizDist < 25 and v.Position.Y > bestY then
                                bestY     = v.Position.Y
                                bestHoriz = horizDist
                                bestPart  = v
                            end
                        end
                    end
                end

                if bestPart then
                    -- Step onto it
                    hrp.CFrame = CFrame.new(bestPart.Position + Vector3.new(0, 3.5, 0))
                end
            end)
            task.wait(0.25)
        end
    end)
end, function() getgenv().RAAutoClimb = false end)

-- Auto Farm Loop: climb to top then fall and repeat (most aura efficient)
GameToggle(Tabs["ReAura"].Left, "Auto Farm Loop (Climb+Fall)", function()
    getgenv().RAFarmLoop = true
    task.spawn(function()
        while getgenv().RAFarmLoop do
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                -- Climb: teleport to top
                local top = FindTowerTop()
                if top then
                    hrp.CFrame = CFrame.new(top.Position + Vector3.new(0, 4, 0))
                    task.wait(1.5)
                    -- Fall: teleport back near bottom (aura is gained on the way up AND down)
                    hrp.CFrame = CFrame.new(top.Position.X, 5, top.Position.Z)
                    task.wait(1)
                end
            end)
            task.wait(0.5)
        end
    end)
end, function() getgenv().RAFarmLoop = false end)

addSectionHeader(Tabs["ReAura"].Left, "[ Combat ]")

-- Auto Push: faces nearest player and fires push remote or VirtualUser F key
GameToggle(Tabs["ReAura"].Left, "Auto Push Players", function()
    getgenv().RAPush = true
    task.spawn(function()
        while getgenv().RAPush do
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local closest, closestDist = nil, math.huge
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        local phrp = p.Character:FindFirstChild("HumanoidRootPart")
                        if phrp then
                            local d = (phrp.Position - hrp.Position).Magnitude
                            if d < closestDist then closestDist = d; closest = p end
                        end
                    end
                end
                if closest and closestDist < 15 then
                    local thrp = closest.Character:FindFirstChild("HumanoidRootPart")
                    if thrp then
                        hrp.CFrame = CFrame.new(hrp.Position, thrp.Position)
                        -- Try firing push remote first
                        local pushed = false
                        for _, v in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                            if v:IsA("RemoteEvent") then
                                local n = v.Name:lower()
                                if n:find("push") or n:find("shove") or n:find("hit") then
                                    pcall(function() v:FireServer(thrp) end)
                                    pushed = true
                                end
                            end
                        end
                        if not pushed then
                            -- Fallback: VirtualUser F key
                            pcall(function()
                                VirtualUser:KeyDown("f")
                                task.wait(0.1)
                                VirtualUser:KeyUp("f")
                            end)
                        end
                    end
                end
            end)
            task.wait(0.2)
        end
    end)
end, function()
    getgenv().RAPush = false
    pcall(function() VirtualUser:KeyUp("f") end)
end)

GameBtn(Tabs["ReAura"].Left, "TP Behind Nearest Player", function()
    pcall(function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local closest, closestDist = nil, math.huge
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local phrp = p.Character:FindFirstChild("HumanoidRootPart")
                if phrp then
                    local d = (phrp.Position - hrp.Position).Magnitude
                    if d < closestDist then closestDist = d; closest = p end
                end
            end
        end
        if closest and closest.Character then
            local thrp = closest.Character:FindFirstChild("HumanoidRootPart")
            if thrp then
                -- Teleport behind them (positive Z in their local space = behind)
                hrp.CFrame = thrp.CFrame * CFrame.new(0, 0, 3)
                SendNotification("Razor", "Behind " .. closest.Name)
            end
        end
    end)
end)

addSectionHeader(Tabs["ReAura"].Right, "[ Survival ]")

-- Anti Ragdoll: blocks ragdoll/fallingdown states every Stepped frame
-- and re-enables all motor6D joints so the character never collapses
local AntiRagdollConn = nil
local function ApplyAntiRagdoll()
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        -- Block ragdoll states
        if hum:GetState() == Enum.HumanoidStateType.Ragdoll
        or hum:GetState() == Enum.HumanoidStateType.FallingDown then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    end
    -- Re-enable all Motor6D joints (ragdoll works by disabling these)
    for _, v in pairs(char:GetDescendants()) do
        if v:IsA("Motor6D") then
            v.Enabled = true
        end
    end
end

RunService.Stepped:Connect(function()
    if getgenv().RAAntiRagdoll then
        pcall(ApplyAntiRagdoll)
    end
end)

-- Re-apply on respawn
LocalPlayer.CharacterAdded:Connect(function(char)
    if not getgenv().RAAntiRagdoll then return end
    local hum = char:WaitForChild("Humanoid", 5)
    if hum then
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    end
end)

GameToggle(Tabs["ReAura"].Right, "Anti Ragdoll", function()
    getgenv().RAAntiRagdoll = true
    -- Apply immediately to current character
    pcall(ApplyAntiRagdoll)
    SendNotification("Razor", "Anti Ragdoll ON")
end, function()
    getgenv().RAAntiRagdoll = false
    -- Re-enable states when turned off
    pcall(function()
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        end
    end)
end)

-- Anti Fling: caps HRP velocity every frame so no one can launch you off the tower
-- Also zeroes out any BodyForce/BodyVelocity/LinearVelocity injected by the game
local MAX_VELOCITY = 60  -- studs/s - high enough for normal movement, blocks fling

RunService.Heartbeat:Connect(function()
    if not getgenv().RAntiFling then return end
    pcall(function()
        local char = LocalPlayer.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end

        -- Cap assembly velocity
        local vel = hrp.AssemblyLinearVelocity
        if vel.Magnitude > MAX_VELOCITY then
            hrp.AssemblyLinearVelocity = vel.Unit * MAX_VELOCITY
        end

        -- Remove any injected physics forces (game uses these to fling you)
        for _, v in pairs(hrp:GetChildren()) do
            if v:IsA("BodyVelocity") or v:IsA("BodyForce")
            or v:IsA("BodyAngularVelocity") or v:IsA("LinearVelocity")
            or v:IsA("AngularVelocity") then
                -- Only remove if the force is extreme (not game movement)
                if v:IsA("BodyVelocity") and v.Velocity.Magnitude > MAX_VELOCITY then
                    v:Destroy()
                elseif v:IsA("LinearVelocity") then
                    pcall(function()
                        if v.VectorVelocity.Magnitude > MAX_VELOCITY then
                            v:Destroy()
                        end
                    end)
                end
            end
        end

        -- Also zero out rotational spin (fling usually spins you)
        if hrp.AssemblyAngularVelocity.Magnitude > 10 then
            hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        end
    end)
end)

GameToggle(Tabs["ReAura"].Right, "Anti Fling", function()
    getgenv().RAntiFling = true
    SendNotification("Razor", "Anti Fling ON - capped at " .. MAX_VELOCITY .. " studs/s")
end, function()
    getgenv().RAntiFling = false
end)

-- Anti Respawn Barrier: three-layer approach
-- Layer 1: Heartbeat Y threshold catch — if falling below kill zone, TP back up
-- Layer 2: Disable Died humanoid state so character can't die from kill bricks
-- Layer 3: Destroy nearby kill bricks / void parts before they touch you
local KILL_Y_THRESHOLD = -50  -- anything below this Y = about to hit kill zone, TP up
local savedTowerPos = Vector3.new(0, 10, 0)  -- updated as you climb

RunService.Heartbeat:Connect(function()
    if not getgenv().RAAntiBarrier then return end
    pcall(function()
        local char = LocalPlayer.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        -- Keep saving our highest safe position as we climb
        if hrp.Position.Y > savedTowerPos.Y then
            savedTowerPos = hrp.Position
        end

        -- Layer 1: catch free fall below kill zone threshold
        if hrp.Position.Y < KILL_Y_THRESHOLD then
            -- TP back to last safe position
            hrp.CFrame = CFrame.new(savedTowerPos.X, math.max(savedTowerPos.Y, 5), savedTowerPos.Z)
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end

        -- Layer 2: prevent Died state
        if hum:GetState() == Enum.HumanoidStateType.Dead then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)

        -- Keep health above 0 to survive kill bricks
        if hum.Health <= 0 then
            hum.Health = hum.MaxHealth
        end
    end)
end)

-- Layer 3: scan for kill bricks near the bottom and disable them
RunService.Heartbeat:Connect(function()
    if not getgenv().RAAntiBarrier then return end
    pcall(function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        -- Only scan near the bottom of the map
        if hrp.Position.Y > 20 then return end
        local snap = workspace:GetDescendants()
        for _, v in ipairs(snap) do
            if v:IsA("BasePart") and v.Parent then
                local n = v.Name:lower()
                -- Kill bricks are typically named "KillBrick", "Kill", "Void", "Death", "Barrier"
                if n:find("kill") or n:find("void") or n:find("death") or n:find("barrier") or n:find("respawn") then
                    if (v.Position - hrp.Position).Magnitude < 80 then
                        pcall(function()
                            v.CanTouch = false
                            v.CanCollide = false
                        end)
                    end
                end
            end
        end
    end)
end)

GameToggle(Tabs["ReAura"].Right, "Anti Respawn Barrier", function()
    getgenv().RAAntiBarrier = true
    savedTowerPos = Vector3.new(0, 10, 0)
    SendNotification("Razor", "Anti Barrier ON — you won't respawn")
end, function()
    getgenv().RAAntiBarrier = false
    -- Re-enable dead state
    pcall(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true) end
    end)
end)

-- God Mode
RunService.Heartbeat:Connect(function()
    if getgenv().RAGod then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end
end)
GameToggle(Tabs["ReAura"].Right, "God Mode", function()
    getgenv().RAGod = true
end, function() getgenv().RAGod = false end)

-- Infinite Sanity: Re:Aura's sanity is a NumberValue in character or PlayerGui
-- We spam the E (Rest) key which restores it + try to write the value directly
RunService.Heartbeat:Connect(function()
    if not getgenv().RASanity then return end
    pcall(function()
        local char = LocalPlayer.Character
        if not char then return end
        -- Check every value in char and player for sanity
        for _, v in pairs(char:GetDescendants()) do
            local n = v.Name:lower()
            if (n == "sanity" or n == "san" or n == "mental") and (v:IsA("NumberValue") or v:IsA("IntValue")) then
                v.Value = v.Value > 50 and v.Value or 100  -- only boost if low
            end
        end
        for _, v in pairs(LocalPlayer:GetDescendants()) do
            local n = v.Name:lower()
            if (n == "sanity" or n == "san" or n == "mental") and (v:IsA("NumberValue") or v:IsA("IntValue")) then
                v.Value = 100
            end
        end
    end)
end)

GameToggle(Tabs["ReAura"].Right, "Infinite Sanity (Spam E)", function()
    getgenv().RASanity = true
    task.spawn(function()
        while getgenv().RASanity do
            pcall(function()
                VirtualUser:KeyDown("e")
                task.wait(0.08)
                VirtualUser:KeyUp("e")
            end)
            task.wait(0.4)
        end
    end)
end, function()
    getgenv().RASanity = false
    pcall(function() VirtualUser:KeyUp("e") end)
end)

-- Noclip - single persistent connection
RunService.Stepped:Connect(function()
    if getgenv().RANoclip then
        local char = LocalPlayer.Character
        if char then
            for _, p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end
end)
GameToggle(Tabs["ReAura"].Right, "No Clip", function()
    getgenv().RANoclip = true
end, function() getgenv().RANoclip = false end)

-- Infinite Jump
local RAJumpConn = nil
GameToggle(Tabs["ReAura"].Right, "Infinite Jump", function()
    getgenv().RAInfJump = true
    if RAJumpConn then RAJumpConn:Disconnect() end
    RAJumpConn = UserInputService.JumpRequest:Connect(function()
        if not getgenv().RAInfJump then return end
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end)
end, function()
    getgenv().RAInfJump = false
    if RAJumpConn then RAJumpConn:Disconnect(); RAJumpConn = nil end
end)

addSectionHeader(Tabs["ReAura"].Right, "[ Speed ]")

local RASpeedVal  = 16
local RASpeedConn = nil
local RASpeedLbl  = Instance.new("TextLabel", Tabs["ReAura"].Right)
RASpeedLbl.Size = UDim2.new(1, 0, 0, 18)
RASpeedLbl.BackgroundColor3 = Color3.fromRGB(20, 10, 32)
RASpeedLbl.BackgroundTransparency = 0.3
RASpeedLbl.Text = "Walk Speed: " .. RASpeedVal
RASpeedLbl.TextColor3 = Color3.fromRGB(220, 200, 240)
RASpeedLbl.Font = Enum.Font.GothamSemibold
RASpeedLbl.TextSize = 11; RASpeedLbl.ZIndex = 2
Instance.new("UICorner", RASpeedLbl).CornerRadius = UDim.new(0, 4)

local RASpeedRow = Instance.new("Frame", Tabs["ReAura"].Right)
RASpeedRow.Size = UDim2.new(1, 0, 0, 26); RASpeedRow.BackgroundTransparency = 1
local RAL = Instance.new("UIListLayout", RASpeedRow)
RAL.FillDirection = Enum.FillDirection.Horizontal; RAL.Padding = UDim.new(0, 4)

local function UpdateRASpeed()
    if RASpeedConn then RASpeedConn:Disconnect() end
    RASpeedConn = RunService.RenderStepped:Connect(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = RASpeedVal end
    end)
    RASpeedLbl.Text = "Walk Speed: " .. RASpeedVal
end

local function RASpeedBtn(txt, col, bg, delta)
    local B = Instance.new("TextButton", RASpeedRow)
    B.Size = UDim2.new(0.5, -2, 1, 0); B.BackgroundColor3 = bg
    B.Text = txt; B.TextColor3 = col
    B.Font = Enum.Font.GothamBold; B.TextSize = 13; B.ZIndex = 2
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 4)
    B.MouseButton1Click:Connect(function()
        RASpeedVal = math.clamp(RASpeedVal + delta, 16, 500)
        UpdateRASpeed()
    end)
end
RASpeedBtn("─", Color3.fromRGB(255,100,100), Color3.fromRGB(35,15,15), -10)
RASpeedBtn("+", Color3.fromRGB(100,255,130), Color3.fromRGB(15,35,18),  10)

Tabs["Main"].Space.Visible = true