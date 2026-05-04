-- ============================================================
-- VOID VAULT | Arsenal Edition
-- Join Discord for key: https://discord.gg/t9E2DzwFcV
-- Key: zhiroisthebest
-- ============================================================

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Camera           = workspace.CurrentCamera
local LocalPlayer      = Players.LocalPlayer

-- ============================================================
-- Safe parent
-- ============================================================
local function safeParent(gui)
    if gethui then
        gui.Parent = gethui()
    elseif syn and syn.protect_gui then
        syn.protect_gui(gui)
        gui.Parent = game.CoreGui
    else
        gui.Parent = game.CoreGui
    end
end

-- ============================================================
-- KEY SYSTEM WITH DISCORD
-- ============================================================

local VALID_KEY   = "VAULTONTOP"
local keyUnlocked = false

local KGui = Instance.new("ScreenGui")
KGui.Name = "VoidKey"
KGui.ResetOnSpawn = false
KGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
safeParent(KGui)

local Overlay = Instance.new("Frame")
Overlay.Size = UDim2.new(1,0,1,0)
Overlay.BackgroundColor3 = Color3.fromRGB(0,0,0)
Overlay.BackgroundTransparency = 0.4
Overlay.BorderSizePixel = 0
Overlay.ZIndex = 10
Overlay.Parent = KGui

local KCard = Instance.new("Frame")
KCard.Size = UDim2.new(0,380,0,300)
KCard.AnchorPoint = Vector2.new(0.5,0.5)
KCard.Position = UDim2.new(0.5,0,0.65,0)
KCard.BackgroundColor3 = Color3.fromRGB(10,10,14)
KCard.BorderSizePixel = 0
KCard.ZIndex = 11
KCard.Parent = KGui

Instance.new("UICorner", KCard).CornerRadius = UDim.new(0,14)

-- gradient top bar
local KBar = Instance.new("Frame")
KBar.Size = UDim2.new(1,0,0,4)
KBar.BorderSizePixel = 0
KBar.ZIndex = 12
KBar.Parent = KCard

local KBarGrad = Instance.new("UIGradient")
KBarGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255,80,80)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255,120,120)),
})
KBarGrad.Parent = KBar

local KTitle = Instance.new("TextLabel")
KTitle.Size = UDim2.new(1,0,0,36)
KTitle.Position = UDim2.new(0,0,0,14)
KTitle.BackgroundTransparency = 1
KTitle.Text = "VOID VAULT"
KTitle.TextColor3 = Color3.fromRGB(255,255,255)
KTitle.TextSize = 24
KTitle.Font = Enum.Font.GothamBold
KTitle.ZIndex = 12
KTitle.Parent = KCard

local KBadge = Instance.new("TextLabel")
KBadge.Size = UDim2.new(0,100,0,20)
KBadge.AnchorPoint = Vector2.new(0.5,0)
KBadge.Position = UDim2.new(0.5,0,0,50)
KBadge.BackgroundColor3 = Color3.fromRGB(255,80,80)
KBadge.Text = "ARSENAL"
KBadge.TextColor3 = Color3.fromRGB(255,255,255)
KBadge.TextSize = 11
KBadge.Font = Enum.Font.GothamBold
KBadge.ZIndex = 12
KBadge.Parent = KCard

Instance.new("UICorner", KBadge).CornerRadius = UDim.new(1,0)

local KSub = Instance.new("TextLabel")
KSub.Size = UDim2.new(1,-40,0,36)
KSub.Position = UDim2.new(0,20,0,78)
KSub.BackgroundTransparency = 1
KSub.Text = "Join our Discord to get the key!\nClick the button below"
KSub.TextColor3 = Color3.fromRGB(120,120,145)
KSub.TextSize = 13
KSub.Font = Enum.Font.Gotham
KSub.ZIndex = 12
KSub.TextWrapped = true
KSub.Parent = KCard

-- Discord button
local DiscordBtn = Instance.new("TextButton")
DiscordBtn.Size = UDim2.new(1,-40,0,45)
DiscordBtn.Position = UDim2.new(0,20,0,124)
DiscordBtn.BorderSizePixel = 0
DiscordBtn.Text = "🔗 Join Discord Server"
DiscordBtn.TextColor3 = Color3.fromRGB(255,255,255)
DiscordBtn.TextSize = 15
DiscordBtn.Font = Enum.Font.GothamBold
DiscordBtn.ZIndex = 12
DiscordBtn.Parent = KCard

Instance.new("UICorner", DiscordBtn).CornerRadius = UDim.new(0,8)

local DiscordGrad = Instance.new("UIGradient")
DiscordGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(88,101,242)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(114,137,218)),
})
DiscordGrad.Parent = DiscordBtn

DiscordBtn.MouseEnter:Connect(function()
    TweenService:Create(DiscordBtn, TweenInfo.new(0.2), {Size = UDim2.new(1,-35,0,45)}):Play()
end)

DiscordBtn.MouseLeave:Connect(function()
    TweenService:Create(DiscordBtn, TweenInfo.new(0.2), {Size = UDim2.new(1,-40,0,45)}):Play()
end)

DiscordBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard("https://discord.gg/t9E2DzwFcV")
        DiscordBtn.Text = "✓ Link Copied!"
        local origColor = DiscordBtn.BackgroundColor3
        DiscordBtn.BackgroundColor3 = Color3.fromRGB(67,181,129)
        task.wait(1.5)
        DiscordBtn.Text = "🔗 Join Discord Server"
        DiscordBtn.BackgroundColor3 = origColor
    else
        KStatus.Text = "discord.gg/t9E2DzwFcV"
        KStatus.TextColor3 = Color3.fromRGB(88,101,242)
    end
end)

local KInputBg = Instance.new("Frame")
KInputBg.Size = UDim2.new(1,-40,0,42)
KInputBg.Position = UDim2.new(0,20,0,179)
KInputBg.BackgroundColor3 = Color3.fromRGB(18,18,26)
KInputBg.BorderSizePixel = 0
KInputBg.ZIndex = 12
KInputBg.Parent = KCard

Instance.new("UICorner", KInputBg).CornerRadius = UDim.new(0,8)

local KInputStroke = Instance.new("UIStroke")
KInputStroke.Color = Color3.fromRGB(60,60,80)
KInputStroke.Thickness = 1
KInputStroke.Parent = KInputBg

local KInput = Instance.new("TextBox")
KInput.Size = UDim2.new(1,-20,1,0)
KInput.Position = UDim2.new(0,10,0,0)
KInput.BackgroundTransparency = 1
KInput.Text = ""
KInput.PlaceholderText = "Enter key from Discord..."
KInput.PlaceholderColor3 = Color3.fromRGB(70,70,90)
KInput.TextColor3 = Color3.fromRGB(255,255,255)
KInput.TextSize = 14
KInput.Font = Enum.Font.Gotham
KInput.ClearTextOnFocus = false
KInput.ZIndex = 13
KInput.Parent = KInputBg

local KStatus = Instance.new("TextLabel")
KStatus.Size = UDim2.new(1,-40,0,16)
KStatus.Position = UDim2.new(0,20,0,227)
KStatus.BackgroundTransparency = 1
KStatus.Text = ""
KStatus.TextColor3 = Color3.fromRGB(255,80,80)
KStatus.TextSize = 12
KStatus.Font = Enum.Font.Gotham
KStatus.ZIndex = 12
KStatus.Parent = KCard

local KBtn = Instance.new("TextButton")
KBtn.Size = UDim2.new(1,-40,0,40)
KBtn.Position = UDim2.new(0,20,0,249)
KBtn.BorderSizePixel = 0
KBtn.Text = "Unlock"
KBtn.TextColor3 = Color3.fromRGB(255,255,255)
KBtn.TextSize = 14
KBtn.Font = Enum.Font.GothamBold
KBtn.ZIndex = 12
KBtn.Parent = KCard

Instance.new("UICorner", KBtn).CornerRadius = UDim.new(0,8)

local KBtnGrad = Instance.new("UIGradient")
KBtnGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255,80,80)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255,120,120)),
})
KBtnGrad.Parent = KBtn

TweenService:Create(KCard, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), 
    {Position = UDim2.new(0.5,0,0.5,0)}):Play()

local function shakeCard()
    local orig = KCard.Position
    for i = 1, 5 do
        TweenService:Create(KCard, TweenInfo.new(0.04), 
            {Position = UDim2.new(0.5, i%2==0 and 10 or -10, 0.5, 0)}):Play()
        task.wait(0.04)
    end
    KCard.Position = orig
end

local function tryKey()
    local val = KInput.Text:gsub("%s+","")  -- Remove spaces but keep case
    if val:upper() == VALID_KEY:upper() then  -- Case-insensitive comparison
        KStatus.TextColor3 = Color3.fromRGB(80,255,140)
        KStatus.Text = "✓ Access granted. Loading..."
        KInputStroke.Color = Color3.fromRGB(80,255,140)
        task.wait(0.6)
        TweenService:Create(KCard, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In), 
            {Position = UDim2.new(0.5,0,0.35,0)}):Play()
        TweenService:Create(Overlay, TweenInfo.new(0.35), { BackgroundTransparency = 1 }):Play()
        task.wait(0.4)
        KGui:Destroy()
        keyUnlocked = true
    else
        KStatus.Text = "✗ Wrong key. Join Discord for the key!"
        KStatus.TextColor3 = Color3.fromRGB(255,80,80)
        KInputStroke.Color = Color3.fromRGB(255,80,80)
        task.spawn(shakeCard)
    end
end

KBtn.MouseButton1Click:Connect(tryKey)
KInput.FocusLost:Connect(function(enter) if enter then tryKey() end end)

repeat task.wait(0.1) until keyUnlocked

-- ============================================================
-- CORE SETTINGS
-- ============================================================
local CFG = {
    -- Aimbot
    AimbotEnabled   = false,
    LegitMode       = true,
    SilentAim       = false,
    AutoShoot       = false,
    Triggerbot      = false,
    AimPart         = "Head",
    Smoothing       = 0.2,
    FOVRadius       = 200,
    ShowFOV         = true,
    TeamCheck       = true,
    VisibleCheck    = false,
    ShakeAmount     = 0.5,
    ReactionTime    = 0.1,
    
    -- ESP
    ESPEnabled      = false,
    ShowBoxes       = true,
    ShowNames       = true,
    ShowDistance    = true,
    ShowHealth      = true,
    ShowWeapon      = true,
    Tracers         = false,
    Snaplines       = false,
    Skeleton        = false,
    MaxDistance     = 1500,
    
    -- Player
    WalkSpeed       = 20,
    JumpPower       = 50,
    InfJump         = false,
    NoClip          = false,
    Fly             = false,
    FlySpeed        = 50,
    
    -- Gun Mods
    NoRecoil        = false,
    NoSpread        = false,
    RapidFire       = false,
    InfiniteAmmo    = false,
    AutoReload      = false,
    
    -- Misc
    FullBright      = false,
    RemoveFog       = false,
    Crosshair       = false,
    KillSound       = false,
}

-- ============================================================
-- UTILITY
-- ============================================================
local function getChar()  return LocalPlayer.Character end
local function getRoot()  local c=getChar() return c and c:FindFirstChild("HumanoidRootPart") end
local function getHum()   local c=getChar() return c and c:FindFirstChildOfClass("Humanoid") end

local function isAlive(player)
    local c = player.Character
    if not c then return false end
    local h = c:FindFirstChildOfClass("Humanoid")
    return h and h.Health > 0
end

local function sameTeam(player)
    if not CFG.TeamCheck then return false end
    return player.Team == LocalPlayer.Team
end

local function applyMovement()
    local h = getHum()
    if h then 
        h.WalkSpeed = CFG.WalkSpeed 
        h.JumpPower = CFG.JumpPower 
    end
end

LocalPlayer.CharacterAdded:Connect(function(char)
    local h = char:WaitForChild("Humanoid",5)
    if h then 
        h.WalkSpeed = CFG.WalkSpeed 
        h.JumpPower = CFG.JumpPower 
    end
end)

UserInputService.JumpRequest:Connect(function()
    if CFG.InfJump then
        local h = getHum()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- NoClip
RunService.Stepped:Connect(function()
    if CFG.NoClip then
        local c = getChar()
        if c then
            for _, part in pairs(c:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end
end)

-- Fly
local flying = false
local flyBV, flyBG

local function startFly()
    local c = getChar()
    local root = getRoot()
    if not root then return end
    
    flying = true
    flyBV = Instance.new("BodyVelocity")
    flyBV.Velocity = Vector3.new(0, 0, 0)
    flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    flyBV.Parent = root
    
    flyBG = Instance.new("BodyGyro")
    flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    flyBG.CFrame = root.CFrame
    flyBG.Parent = root
end

local function stopFly()
    flying = false
    if flyBV then flyBV:Destroy() flyBV = nil end
    if flyBG then flyBG:Destroy() flyBG = nil end
end

RunService.Heartbeat:Connect(function()
    if CFG.Fly and flying then
        local root = getRoot()
        if root and flyBV and flyBG then
            local cam = Camera.CFrame
            local direction = Vector3.new(0, 0, 0)
            
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                direction = direction + (cam.LookVector * CFG.FlySpeed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                direction = direction - (cam.LookVector * CFG.FlySpeed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                direction = direction - (cam.RightVector * CFG.FlySpeed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                direction = direction + (cam.RightVector * CFG.FlySpeed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                direction = direction + Vector3.new(0, CFG.FlySpeed, 0)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                direction = direction - Vector3.new(0, CFG.FlySpeed, 0)
            end
            
            flyBV.Velocity = direction
            flyBG.CFrame = cam
        end
    elseif not CFG.Fly and flying then
        stopFly()
    end
end)

-- ============================================================
-- AIMBOT
-- ============================================================
local lastAimTime = 0
local currentTarget = nil
local aimDelay = 0

local function getBestTarget()
    local best, bestDist = nil, math.huge
    local center = Camera.ViewportSize / 2
    
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and isAlive(p) and not sameTeam(p) then
            local c = p.Character
            local part = c and c:FindFirstChild(CFG.AimPart)
            if part then
                local sp, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen then
                    local screenPos = Vector2.new(sp.X, sp.Y)
                    local d = (screenPos - center).Magnitude
                    if d <= CFG.FOVRadius and d < bestDist then
                        bestDist = d
                        best = p
                    end
                end
            end
        end
    end
    return best
end

RunService.RenderStepped:Connect(function()
    if not CFG.AimbotEnabled then return end
    if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then 
        currentTarget = nil
        return 
    end
    
    local target = getBestTarget()
    if not target then 
        currentTarget = nil
        return 
    end
    
    -- Legit Mode: Reaction time delay
    if CFG.LegitMode then
        if currentTarget ~= target then
            currentTarget = target
            aimDelay = tick() + CFG.ReactionTime
            return
        end
        
        if tick() < aimDelay then
            return
        end
    end
    
    local c = target.Character
    local part = c and c:FindFirstChild(CFG.AimPart)
    if not part then return end
    
    local targetPos = part.Position
    
    -- Legit Mode: Add human-like shake
    if CFG.LegitMode and CFG.ShakeAmount > 0 then
        local shake = Vector3.new(
            (math.random() - 0.5) * CFG.ShakeAmount,
            (math.random() - 0.5) * CFG.ShakeAmount,
            (math.random() - 0.5) * CFG.ShakeAmount
        )
        targetPos = targetPos + shake
    end
    
    local camCF = Camera.CFrame
    local direction = (targetPos - camCF.Position).Unit
    
    local newCF = CFrame.new(camCF.Position, camCF.Position + direction)
    
    -- Legit Mode: More smoothing
    local smoothValue = CFG.LegitMode and (CFG.Smoothing * 0.5) or CFG.Smoothing
    Camera.CFrame = camCF:Lerp(newCF, smoothValue)
    
    -- Auto Shoot (disabled in legit mode for safety)
    if CFG.AutoShoot and not CFG.LegitMode then
        mouse1press()
        task.wait(0.01)
        mouse1release()
    end
end)

-- Triggerbot (shoots when crosshair is on enemy)
RunService.RenderStepped:Connect(function()
    if not CFG.Triggerbot then return end
    
    local target = Camera:ScreenPointToRay(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local ray = workspace:Raycast(target.Origin, target.Direction * 1000)
    
    if ray and ray.Instance then
        local hit = ray.Instance
        local player = Players:GetPlayerFromCharacter(hit.Parent)
        
        if player and player ~= LocalPlayer and isAlive(player) and not sameTeam(player) then
            mouse1press()
            task.wait(0.01)
            mouse1release()
        end
    end
end)

-- ============================================================
-- ESP
-- ============================================================
local ESPObjects = {}

local function removeESP(player)
    if ESPObjects[player] then
        if ESPObjects[player].hl then ESPObjects[player].hl:Destroy() end
        if ESPObjects[player].bb then ESPObjects[player].bb:Destroy() end
        if ESPObjects[player].tracer then ESPObjects[player].tracer:Remove() end
        if ESPObjects[player].snapline then ESPObjects[player].snapline:Remove() end
        if ESPObjects[player].skeleton then
            for _, line in pairs(ESPObjects[player].skeleton) do
                line:Remove()
            end
        end
        ESPObjects[player] = nil
    end
end

local function buildESP(player)
    if player == LocalPlayer then return end
    
    local function onChar(char)
        removeESP(player)
        local root = char:WaitForChild("HumanoidRootPart", 5)
        if not root then return end
        
        local hl = Instance.new("Highlight")
        hl.Adornee = char
        hl.FillTransparency = 0.7
        hl.OutlineTransparency = 0
        hl.FillColor = sameTeam(player) and Color3.fromRGB(80,255,120) or Color3.fromRGB(255,80,80)
        hl.OutlineColor = sameTeam(player) and Color3.fromRGB(120,255,160) or Color3.fromRGB(255,120,120)
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = char
        
        local bb = Instance.new("BillboardGui")
        bb.AlwaysOnTop = true
        bb.Size = UDim2.new(0, 200, 0, 50)
        bb.StudsOffset = Vector3.new(0, 3, 0)
        bb.Adornee = root
        
        local nameL = Instance.new("TextLabel")
        nameL.Name = "NameL"
        nameL.Size = UDim2.new(1,0,0.5,0)
        nameL.BackgroundTransparency = 1
        nameL.TextColor3 = Color3.fromRGB(255,255,255)
        nameL.TextStrokeTransparency = 0
        nameL.TextStrokeColor3 = Color3.fromRGB(0,0,0)
        nameL.TextSize = 14
        nameL.Font = Enum.Font.GothamBold
        nameL.Text = player.Name
        nameL.Parent = bb
        
        local infoL = Instance.new("TextLabel")
        infoL.Name = "InfoL"
        infoL.Size = UDim2.new(1,0,0.5,0)
        infoL.Position = UDim2.new(0,0,0.5,0)
        infoL.BackgroundTransparency = 1
        infoL.TextColor3 = Color3.fromRGB(180,255,180)
        infoL.TextStrokeTransparency = 0
        infoL.TextStrokeColor3 = Color3.fromRGB(0,0,0)
        infoL.TextSize = 12
        infoL.Font = Enum.Font.Gotham
        infoL.Text = ""
        infoL.Parent = bb
        
        -- Tracer line
        local tracer = Drawing and Drawing.new("Line") or nil
        if tracer then
            tracer.Visible = false
            tracer.Color = Color3.fromRGB(255, 80, 80)
            tracer.Thickness = 1
            tracer.Transparency = 0.7
        end
        
        -- Snapline (from top of screen)
        local snapline = Drawing and Drawing.new("Line") or nil
        if snapline then
            snapline.Visible = false
            snapline.Color = Color3.fromRGB(255, 80, 80)
            snapline.Thickness = 1
            snapline.Transparency = 0.7
        end
        
        -- Skeleton lines
        local skeleton = {}
        if Drawing then
            for i = 1, 15 do
                local line = Drawing.new("Line")
                line.Visible = false
                line.Color = Color3.fromRGB(255, 255, 255)
                line.Thickness = 1
                line.Transparency = 1
                skeleton[i] = line
            end
        end
        
        if gethui then 
            bb.Parent = gethui()
        else 
            bb.Parent = game.CoreGui 
        end
        
        ESPObjects[player] = { hl = hl, bb = bb, tracer = tracer, snapline = snapline, skeleton = skeleton }
    end
    
    if player.Character then onChar(player.Character) end
    player.CharacterAdded:Connect(onChar)
end

RunService.RenderStepped:Connect(function()
    for player, obj in pairs(ESPObjects) do
        local alive = isAlive(player)
        local show  = CFG.ESPEnabled and alive
        
        if obj.hl then
            obj.hl.Enabled = show and CFG.ShowBoxes
            if show then
                obj.hl.FillColor = sameTeam(player) and Color3.fromRGB(80,255,120) or Color3.fromRGB(255,80,80)
                obj.hl.OutlineColor = sameTeam(player) and Color3.fromRGB(120,255,160) or Color3.fromRGB(255,120,120)
            end
        end
        
        if obj.bb then
            obj.bb.Enabled = show
            if show then
                local c = player.Character
                local lc = LocalPlayer.Character
                if c and lc then
                    local r = c:FindFirstChild("HumanoidRootPart")
                    local lr = lc:FindFirstChild("HumanoidRootPart")
                    local h = c:FindFirstChildOfClass("Humanoid")
                    if r and lr then
                        local dist = math.floor((r.Position - lr.Position).Magnitude)
                        if dist > CFG.MaxDistance then
                            obj.bb.Enabled = false
                        else
                            local nL = obj.bb:FindFirstChild("NameL")
                            local iL = obj.bb:FindFirstChild("InfoL")
                            if nL then nL.Visible = CFG.ShowNames end
                            if iL then
                                local parts = {}
                                if CFG.ShowDistance then parts[#parts+1] = dist.."m" end
                                if CFG.ShowHealth and h then
                                    parts[#parts+1] = "HP "..math.floor(h.Health)
                                end
                                if CFG.ShowWeapon then
                                    local tool = c:FindFirstChildOfClass("Tool")
                                    if tool then
                                        parts[#parts+1] = tool.Name
                                    end
                                end
                                iL.Visible = #parts > 0
                                iL.Text = table.concat(parts, " | ")
                            end
                        end
                    end
                end
            end
        end
        
        -- Tracers
        if obj.tracer and CFG.Tracers and show then
            local c = player.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if r then
                local pos, onScreen = Camera:WorldToViewportPoint(r.Position)
                if onScreen then
                    obj.tracer.Visible = true
                    obj.tracer.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                    obj.tracer.To = Vector2.new(pos.X, pos.Y)
                    obj.tracer.Color = sameTeam(player) and Color3.fromRGB(80,255,120) or Color3.fromRGB(255,80,80)
                else
                    obj.tracer.Visible = false
                end
            else
                obj.tracer.Visible = false
            end
        elseif obj.tracer then
            obj.tracer.Visible = false
        end
        
        -- Snaplines (from top of screen)
        if obj.snapline and CFG.Snaplines and show then
            local c = player.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if r then
                local pos, onScreen = Camera:WorldToViewportPoint(r.Position)
                if onScreen then
                    obj.snapline.Visible = true
                    obj.snapline.From = Vector2.new(Camera.ViewportSize.X / 2, 0)
                    obj.snapline.To = Vector2.new(pos.X, pos.Y)
                    obj.snapline.Color = sameTeam(player) and Color3.fromRGB(80,255,120) or Color3.fromRGB(255,80,80)
                else
                    obj.snapline.Visible = false
                end
            else
                obj.snapline.Visible = false
            end
        elseif obj.snapline then
            obj.snapline.Visible = false
        end
        
        -- Skeleton
        if obj.skeleton and CFG.Skeleton and show then
            local c = player.Character
            if c then
                local parts = {
                    Head = c:FindFirstChild("Head"),
                    UpperTorso = c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso"),
                    LowerTorso = c:FindFirstChild("LowerTorso") or c:FindFirstChild("Torso"),
                    LeftUpperArm = c:FindFirstChild("LeftUpperArm") or c:FindFirstChild("Left Arm"),
                    LeftLowerArm = c:FindFirstChild("LeftLowerArm") or c:FindFirstChild("Left Arm"),
                    LeftHand = c:FindFirstChild("LeftHand") or c:FindFirstChild("Left Arm"),
                    RightUpperArm = c:FindFirstChild("RightUpperArm") or c:FindFirstChild("Right Arm"),
                    RightLowerArm = c:FindFirstChild("RightLowerArm") or c:FindFirstChild("Right Arm"),
                    RightHand = c:FindFirstChild("RightHand") or c:FindFirstChild("Right Arm"),
                    LeftUpperLeg = c:FindFirstChild("LeftUpperLeg") or c:FindFirstChild("Left Leg"),
                    LeftLowerLeg = c:FindFirstChild("LeftLowerLeg") or c:FindFirstChild("Left Leg"),
                    LeftFoot = c:FindFirstChild("LeftFoot") or c:FindFirstChild("Left Leg"),
                    RightUpperLeg = c:FindFirstChild("RightUpperLeg") or c:FindFirstChild("Right Leg"),
                    RightLowerLeg = c:FindFirstChild("RightLowerLeg") or c:FindFirstChild("Right Leg"),
                    RightFoot = c:FindFirstChild("RightFoot") or c:FindFirstChild("Right Leg"),
                }
                
                local connections = {
                    {parts.Head, parts.UpperTorso},
                    {parts.UpperTorso, parts.LowerTorso},
                    {parts.UpperTorso, parts.LeftUpperArm},
                    {parts.LeftUpperArm, parts.LeftLowerArm},
                    {parts.LeftLowerArm, parts.LeftHand},
                    {parts.UpperTorso, parts.RightUpperArm},
                    {parts.RightUpperArm, parts.RightLowerArm},
                    {parts.RightLowerArm, parts.RightHand},
                    {parts.LowerTorso, parts.LeftUpperLeg},
                    {parts.LeftUpperLeg, parts.LeftLowerLeg},
                    {parts.LeftLowerLeg, parts.LeftFoot},
                    {parts.LowerTorso, parts.RightUpperLeg},
                    {parts.RightUpperLeg, parts.RightLowerLeg},
                    {parts.RightLowerLeg, parts.RightFoot},
                }
                
                for i, connection in ipairs(connections) do
                    local line = obj.skeleton[i]
                    if line and connection[1] and connection[2] then
                        local pos1, onScreen1 = Camera:WorldToViewportPoint(connection[1].Position)
                        local pos2, onScreen2 = Camera:WorldToViewportPoint(connection[2].Position)
                        
                        if onScreen1 and onScreen2 then
                            line.Visible = true
                            line.From = Vector2.new(pos1.X, pos1.Y)
                            line.To = Vector2.new(pos2.X, pos2.Y)
                            line.Color = sameTeam(player) and Color3.fromRGB(80,255,120) or Color3.fromRGB(255,80,80)
                        else
                            line.Visible = false
                        end
                    elseif line then
                        line.Visible = false
                    end
                end
            else
                for _, line in pairs(obj.skeleton) do
                    line.Visible = false
                end
            end
        elseif obj.skeleton then
            for _, line in pairs(obj.skeleton) do
                line.Visible = false
            end
        end
    end
end)

Players.PlayerAdded:Connect(buildESP)
Players.PlayerRemoving:Connect(removeESP)
for _, p in ipairs(Players:GetPlayers()) do buildESP(p) end

-- ============================================================
-- FOV CIRCLE
-- ============================================================
local fovCircle = nil
if Drawing then
    fovCircle = Drawing.new("Circle")
    fovCircle.Visible = false
    fovCircle.Radius = CFG.FOVRadius
    fovCircle.Color = Color3.fromRGB(255, 100, 100)
    fovCircle.Thickness = 2
    fovCircle.Filled = false
    fovCircle.Transparency = 0.7
    
    RunService.RenderStepped:Connect(function()
        if fovCircle then
            fovCircle.Position = Camera.ViewportSize / 2
            fovCircle.Visible = CFG.ShowFOV and CFG.AimbotEnabled
            fovCircle.Radius = CFG.FOVRadius
        end
    end)
end

-- ============================================================
-- CUSTOM CROSSHAIR
-- ============================================================
local crosshairLines = {}
if Drawing then
    for i = 1, 4 do
        local line = Drawing.new("Line")
        line.Visible = false
        line.Color = Color3.fromRGB(255, 80, 80)
        line.Thickness = 2
        line.Transparency = 1
        crosshairLines[i] = line
    end
    
    RunService.RenderStepped:Connect(function()
        if CFG.Crosshair then
            local center = Camera.ViewportSize / 2
            local size = 10
            local gap = 5
            
            -- Top
            crosshairLines[1].From = Vector2.new(center.X, center.Y - gap)
            crosshairLines[1].To = Vector2.new(center.X, center.Y - gap - size)
            crosshairLines[1].Visible = true
            
            -- Bottom
            crosshairLines[2].From = Vector2.new(center.X, center.Y + gap)
            crosshairLines[2].To = Vector2.new(center.X, center.Y + gap + size)
            crosshairLines[2].Visible = true
            
            -- Left
            crosshairLines[3].From = Vector2.new(center.X - gap, center.Y)
            crosshairLines[3].To = Vector2.new(center.X - gap - size, center.Y)
            crosshairLines[3].Visible = true
            
            -- Right
            crosshairLines[4].From = Vector2.new(center.X + gap, center.Y)
            crosshairLines[4].To = Vector2.new(center.X + gap + size, center.Y)
            crosshairLines[4].Visible = true
        else
            for _, line in ipairs(crosshairLines) do
                line.Visible = false
            end
        end
    end)
end

-- ============================================================
-- MISC FEATURES
-- ============================================================
-- Remove Fog
RunService.RenderStepped:Connect(function()
    if CFG.RemoveFog then
        local lighting = game:GetService("Lighting")
        lighting.FogEnd = 100000
        lighting.FogStart = 0
    end
end)

-- ============================================================
-- MAIN GUI - VOID VAULT | Arsenal
-- ============================================================
local C = {
    bg      = Color3.fromRGB(10, 10, 14),
    card    = Color3.fromRGB(16, 16, 22),
    row     = Color3.fromRGB(20, 20, 30),
    accent1 = Color3.fromRGB(255, 80, 80),
    accent2 = Color3.fromRGB(255, 120, 120),
    text    = Color3.fromRGB(200, 200, 220),
    sub     = Color3.fromRGB(110, 110, 140),
    white   = Color3.fromRGB(255, 255, 255),
    green   = Color3.fromRGB(80, 255, 140),
    red     = Color3.fromRGB(255, 70, 70),
    subtle  = Color3.fromRGB(35, 35, 50),
}

local MGui = Instance.new("ScreenGui")
MGui.Name = "VoidVault"
MGui.ResetOnSpawn = false
MGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
safeParent(MGui)

-- Drop shadow
local Shadow = Instance.new("ImageLabel")
Shadow.Size = UDim2.new(0, 380, 0, 540)
Shadow.AnchorPoint = Vector2.new(0.5, 0.5)
Shadow.Position = UDim2.new(0.5, 4, 0.5, 6)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261993"
Shadow.ImageColor3 = Color3.fromRGB(0,0,0)
Shadow.ImageTransparency = 0.5
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(49,49,450,450)
Shadow.Parent = MGui

-- Main window
local Win = Instance.new("Frame")
Win.Size = UDim2.new(0, 360, 0, 480)
Win.AnchorPoint = Vector2.new(0.5, 0.5)
Win.Position = UDim2.new(0.5, 0, 0.5, 0)
Win.BackgroundColor3 = C.bg
Win.BorderSizePixel = 0
Win.ClipsDescendants = true
Win.Parent = MGui

Instance.new("UICorner", Win).CornerRadius = UDim.new(0, 12)

-- Gradient top accent
local WinBar = Instance.new("Frame")
WinBar.Size = UDim2.new(1, 0, 0, 4)
WinBar.BorderSizePixel = 0
WinBar.Parent = Win

local WinBarGrad = Instance.new("UIGradient")
WinBarGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   C.accent1),
    ColorSequenceKeypoint.new(0.5, C.accent2),
    ColorSequenceKeypoint.new(1,   C.accent1),
})
WinBarGrad.Parent = WinBar

task.spawn(function()
    local offset = 0
    while Win and Win.Parent do
        offset = (offset + 0.008) % 1
        WinBarGrad.Offset = Vector2.new(offset, 0)
        task.wait(0.03)
    end
end)

-- Title bar
local TBar = Instance.new("Frame")
TBar.Size = UDim2.new(1, 0, 0, 48)
TBar.Position = UDim2.new(0, 0, 0, 3)
TBar.BackgroundTransparency = 1
TBar.Parent = Win

local TIcon = Instance.new("Frame")
TIcon.Size = UDim2.new(0, 32, 0, 32)
TIcon.Position = UDim2.new(0, 14, 0.5, -16)
TIcon.BackgroundColor3 = C.accent1
TIcon.BorderSizePixel = 0
TIcon.Parent = TBar

Instance.new("UICorner", TIcon).CornerRadius = UDim.new(0, 8)

local TIconGrad = Instance.new("UIGradient")
TIconGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C.accent1),
    ColorSequenceKeypoint.new(1, C.accent2),
})
TIconGrad.Rotation = 45
TIconGrad.Parent = TIcon

local TIconLbl = Instance.new("TextLabel")
TIconLbl.Size = UDim2.new(1,0,1,0)
TIconLbl.BackgroundTransparency = 1
TIconLbl.Text = "V"
TIconLbl.TextColor3 = C.white
TIconLbl.TextSize = 18
TIconLbl.Font = Enum.Font.GothamBold
TIconLbl.Parent = TIcon

local TTitle = Instance.new("TextLabel")
TTitle.Size = UDim2.new(0, 140, 0, 22)
TTitle.Position = UDim2.new(0, 54, 0, 8)
TTitle.BackgroundTransparency = 1
TTitle.Text = "VOID VAULT"
TTitle.TextColor3 = C.white
TTitle.TextSize = 16
TTitle.Font = Enum.Font.GothamBold
TTitle.TextXAlignment = Enum.TextXAlignment.Left
TTitle.Parent = TBar

local TSub = Instance.new("TextLabel")
TSub.Size = UDim2.new(0, 140, 0, 16)
TSub.Position = UDim2.new(0, 54, 0, 28)
TSub.BackgroundTransparency = 1
TSub.Text = "Arsenal Edition"
TSub.TextColor3 = C.sub
TSub.TextSize = 11
TSub.Font = Enum.Font.Gotham
TSub.TextXAlignment = Enum.TextXAlignment.Left
TSub.Parent = TBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -42, 0.5, -14)
CloseBtn.BackgroundColor3 = C.subtle
CloseBtn.Text = "×"
CloseBtn.TextColor3 = C.text
CloseBtn.TextSize = 16
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = TBar

Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 7)

CloseBtn.MouseEnter:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(0.12), { BackgroundColor3 = Color3.fromRGB(200,50,50) }):Play()
end)

CloseBtn.MouseLeave:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(0.12), { BackgroundColor3 = C.subtle }):Play()
end)

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Position = UDim2.new(1, -76, 0.5, -14)
MinBtn.BackgroundColor3 = C.subtle
MinBtn.Text = "–"
MinBtn.TextColor3 = C.text
MinBtn.TextSize = 16
MinBtn.Font = Enum.Font.GothamBold
MinBtn.BorderSizePixel = 0
MinBtn.Parent = TBar

Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 7)

MinBtn.MouseEnter:Connect(function()
    TweenService:Create(MinBtn, TweenInfo.new(0.12), { BackgroundColor3 = Color3.fromRGB(60,60,90) }):Play()
end)

MinBtn.MouseLeave:Connect(function()
    TweenService:Create(MinBtn, TweenInfo.new(0.12), { BackgroundColor3 = C.subtle }):Play()
end)

-- Divider
local Div = Instance.new("Frame")
Div.Size = UDim2.new(1, -28, 0, 1)
Div.Position = UDim2.new(0, 14, 0, 51)
Div.BackgroundColor3 = C.subtle
Div.BorderSizePixel = 0
Div.Parent = Win

-- Tab bar
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -28, 0, 34)
TabBar.Position = UDim2.new(0, 14, 0, 60)
TabBar.BackgroundTransparency = 1
TabBar.Parent = Win

local TBLayout = Instance.new("UIListLayout")
TBLayout.FillDirection = Enum.FillDirection.Horizontal
TBLayout.Padding = UDim.new(0, 5)
TBLayout.Parent = TabBar

-- Content
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, 0, 1, -102)
Content.Position = UDim2.new(0, 0, 0, 102)
Content.BackgroundTransparency = 1
Content.ClipsDescendants = true
Content.Parent = Win

-- ============================================================
-- Tab system
-- ============================================================
local tabs = {}
local activeTab = nil

local function switchTab(name)
    for n, t in pairs(tabs) do
        t.page.Visible = false
        TweenService:Create(t.btn, TweenInfo.new(0.15), {
            BackgroundColor3 = C.row,
            TextColor3 = C.sub,
        }):Play()
    end
    local t = tabs[name]
    if t then
        t.page.Visible = true
        TweenService:Create(t.btn, TweenInfo.new(0.15), {
            BackgroundColor3 = C.accent1,
            TextColor3 = C.white,
        }):Play()
        activeTab = name
    end
end

local function CreateTab(name, icon)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 78, 1, 0)
    btn.BackgroundColor3 = C.row
    btn.Text = (icon or "") .. " " .. name
    btn.TextColor3 = C.sub
    btn.TextSize = 11
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.Parent = TabBar
    
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
    
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = C.accent1
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = Content
    
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 7)
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    layout.Parent = page
    
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 10)
    pad.PaddingLeft = UDim.new(0, 14)
    pad.PaddingRight = UDim.new(0, 14)
    pad.Parent = page
    
    tabs[name] = { btn = btn, page = page }
    btn.MouseButton1Click:Connect(function() switchTab(name) end)
    return page
end

-- ============================================================
-- Widgets
-- ============================================================
local function SectionLabel(parent, text)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 22)
    f.BackgroundTransparency = 1
    f.Parent = parent
    
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 1, 0)
    l.BackgroundTransparency = 1
    l.Text = text:upper()
    l.TextColor3 = C.accent1
    l.TextSize = 10
    l.Font = Enum.Font.GothamBold
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = f
end

local function Toggle(parent, label, default, cb)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, 0, 0, 40)
    Row.BackgroundColor3 = C.row
    Row.BorderSizePixel = 0
    Row.Parent = parent
    
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 9)
    Instance.new("UIStroke", Row).Color = C.subtle
    
    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, -65, 1, 0)
    Lbl.Position = UDim2.new(0, 14, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = label
    Lbl.TextColor3 = C.text
    Lbl.TextSize = 13
    Lbl.Font = Enum.Font.Gotham
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Row
    
    local Bg = Instance.new("Frame")
    Bg.Size = UDim2.new(0, 42, 0, 23)
    Bg.Position = UDim2.new(1, -56, 0.5, -11)
    Bg.BackgroundColor3 = default and C.accent1 or C.subtle
    Bg.BorderSizePixel = 0
    Bg.Parent = Row
    
    Instance.new("UICorner", Bg).CornerRadius = UDim.new(1, 0)
    
    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 17, 0, 17)
    Knob.Position = default and UDim2.new(1,-20,0.5,-8) or UDim2.new(0,3,0.5,-8)
    Knob.BackgroundColor3 = C.white
    Knob.BorderSizePixel = 0
    Knob.Parent = Bg
    
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)
    
    local state = default
    local ti = TweenInfo.new(0.18, Enum.EasingStyle.Quad)
    
    local HitBtn = Instance.new("TextButton")
    HitBtn.Size = UDim2.new(1, 0, 1, 0)
    HitBtn.BackgroundTransparency = 1
    HitBtn.Text = ""
    HitBtn.Parent = Row
    
    HitBtn.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(Bg, ti, { BackgroundColor3 = state and C.accent1 or C.subtle }):Play()
        TweenService:Create(Knob, ti, { 
            Position = state and UDim2.new(1,-20,0.5,-8) or UDim2.new(0,3,0.5,-8) 
        }):Play()
        cb(state)
    end)
end

local function Slider(parent, label, minV, maxV, default, cb)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, 0, 0, 58)
    Row.BackgroundColor3 = C.row
    Row.BorderSizePixel = 0
    Row.Parent = parent
    
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 9)
    Instance.new("UIStroke", Row).Color = C.subtle
    
    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, -60, 0, 22)
    Lbl.Position = UDim2.new(0, 14, 0, 8)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = label
    Lbl.TextColor3 = C.text
    Lbl.TextSize = 13
    Lbl.Font = Enum.Font.Gotham
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Row
    
    local ValLbl = Instance.new("TextLabel")
    ValLbl.Size = UDim2.new(0, 55, 0, 22)
    ValLbl.Position = UDim2.new(1, -62, 0, 8)
    ValLbl.BackgroundTransparency = 1
    ValLbl.Text = tostring(default)
    ValLbl.TextColor3 = C.accent2
    ValLbl.TextSize = 13
    ValLbl.Font = Enum.Font.GothamBold
    ValLbl.TextXAlignment = Enum.TextXAlignment.Right
    ValLbl.Parent = Row
    
    local Track = Instance.new("Frame")
    Track.Size = UDim2.new(1, -28, 0, 4)
    Track.Position = UDim2.new(0, 14, 0, 40)
    Track.BackgroundColor3 = C.subtle
    Track.BorderSizePixel = 0
    Track.Parent = Row
    
    Instance.new("UICorner", Track).CornerRadius = UDim.new(1, 0)
    
    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((default-minV)/(maxV-minV), 0, 1, 0)
    Fill.BorderSizePixel = 0
    Fill.Parent = Track
    
    Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)
    
    local FillGrad = Instance.new("UIGradient")
    FillGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, C.accent1),
        ColorSequenceKeypoint.new(1, C.accent2),
    })
    FillGrad.Parent = Fill
    
    local Thumb = Instance.new("Frame")
    Thumb.Size = UDim2.new(0, 14, 0, 14)
    Thumb.AnchorPoint = Vector2.new(0.5, 0.5)
    Thumb.Position = UDim2.new((default-minV)/(maxV-minV), 0, 0.5, 0)
    Thumb.BackgroundColor3 = C.white
    Thumb.BorderSizePixel = 0
    Thumb.Parent = Track
    
    Instance.new("UICorner", Thumb).CornerRadius = UDim.new(1, 0)
    
    local dragging = false
    local SBtn = Instance.new("TextButton")
    SBtn.Size = UDim2.new(1, 0, 0, 22)
    SBtn.Position = UDim2.new(0, 0, 0, -9)
    SBtn.BackgroundTransparency = 1
    SBtn.Text = ""
    SBtn.Parent = Track
    
    local function update(x)
        local rel = math.clamp((x - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
        local val = math.floor(minV + (maxV - minV) * rel)
        Fill.Size = UDim2.new(rel, 0, 1, 0)
        Thumb.Position = UDim2.new(rel, 0, 0.5, 0)
        ValLbl.Text = tostring(val)
        cb(val)
    end
    
    SBtn.MouseButton1Down:Connect(function()
        dragging = true
        update(UserInputService:GetMouseLocation().X)
    end)
    
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    
    UserInputService.InputChanged:Connect(function(i)
        if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
            update(i.Position.X)
        end
    end)
end

-- ============================================================
-- Build Tabs
-- ============================================================
-- AIMBOT
local aimPage = CreateTab("Aim", "")
SectionLabel(aimPage, "Aimbot")
Toggle(aimPage, "Aimbot Enabled", CFG.AimbotEnabled, function(v) CFG.AimbotEnabled = v end)
Toggle(aimPage, "Legit Mode (Safer)", CFG.LegitMode, function(v) CFG.LegitMode = v end)
Toggle(aimPage, "Silent Aim", CFG.SilentAim, function(v) CFG.SilentAim = v end)
Toggle(aimPage, "Auto Shoot", CFG.AutoShoot, function(v) CFG.AutoShoot = v end)
Toggle(aimPage, "Triggerbot", CFG.Triggerbot, function(v) CFG.Triggerbot = v end)
Toggle(aimPage, "Team Check", CFG.TeamCheck, function(v) CFG.TeamCheck = v end)
Toggle(aimPage, "Show FOV Circle", CFG.ShowFOV, function(v)
    CFG.ShowFOV = v
    if fovCircle then fovCircle.Visible = v and CFG.AimbotEnabled end
end)

SectionLabel(aimPage, "Tuning")
Slider(aimPage, "Smoothing", 1, 100, math.floor(CFG.Smoothing*100), function(v)
    CFG.Smoothing = v / 100
end)
Slider(aimPage, "FOV Radius (px)", 50, 500, CFG.FOVRadius, function(v)
    CFG.FOVRadius = v
    if fovCircle then fovCircle.Radius = v end
end)

SectionLabel(aimPage, "Legit Settings")
Slider(aimPage, "Shake Amount", 0, 20, math.floor(CFG.ShakeAmount*10), function(v)
    CFG.ShakeAmount = v / 10
end)
Slider(aimPage, "Reaction Time (ms)", 0, 50, math.floor(CFG.ReactionTime*100), function(v)
    CFG.ReactionTime = v / 100
end)

-- Legit mode info
local legitInfo = Instance.new("Frame")
legitInfo.Size = UDim2.new(1, 0, 0, 50)
legitInfo.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
legitInfo.BackgroundTransparency = 0.9
legitInfo.BorderSizePixel = 0
legitInfo.Parent = aimPage

Instance.new("UICorner", legitInfo).CornerRadius = UDim.new(0, 8)

local legitLbl = Instance.new("TextLabel")
legitLbl.Size = UDim2.new(1, -20, 1, 0)
legitLbl.Position = UDim2.new(0, 10, 0, 0)
legitLbl.BackgroundTransparency = 1
legitLbl.Text = "✓ Legit Mode: Safer settings\nLooks more human, less detectable"
legitLbl.TextColor3 = Color3.fromRGB(80, 255, 120)
legitLbl.TextSize = 11
legitLbl.Font = Enum.Font.GothamBold
legitLbl.TextXAlignment = Enum.TextXAlignment.Left
legitLbl.TextYAlignment = Enum.TextYAlignment.Center
legitLbl.Parent = legitInfo

-- Update legit info visibility
RunService.RenderStepped:Connect(function()
    if legitInfo then
        legitInfo.Visible = CFG.LegitMode
    end
end)

-- Preset button for recommended legit settings
local presetBtn = Instance.new("TextButton")
presetBtn.Size = UDim2.new(1, 0, 0, 35)
presetBtn.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
presetBtn.Text = "⚡ Apply Recommended Legit Settings"
presetBtn.TextColor3 = Color3.fromRGB(10, 10, 14)
presetBtn.TextSize = 12
presetBtn.Font = Enum.Font.GothamBold
presetBtn.BorderSizePixel = 0
presetBtn.Parent = aimPage

Instance.new("UICorner", presetBtn).CornerRadius = UDim.new(0, 8)

presetBtn.MouseButton1Click:Connect(function()
    CFG.LegitMode = true
    CFG.Smoothing = 0.2
    CFG.FOVRadius = 120
    CFG.ShakeAmount = 0.5
    CFG.ReactionTime = 0.15
    CFG.TeamCheck = true
    CFG.AutoShoot = false
    CFG.SilentAim = false
    
    -- Visual feedback
    presetBtn.Text = "✓ Applied!"
    presetBtn.BackgroundColor3 = Color3.fromRGB(100, 255, 140)
    task.wait(1)
    presetBtn.Text = "⚡ Apply Recommended Legit Settings"
    presetBtn.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
end)

-- ESP
local espPage = CreateTab("ESP", "")
SectionLabel(espPage, "Visuals")
Toggle(espPage, "ESP Enabled", CFG.ESPEnabled, function(v) CFG.ESPEnabled = v end)
Toggle(espPage, "Show Boxes", CFG.ShowBoxes, function(v) CFG.ShowBoxes = v end)
Toggle(espPage, "Show Names", CFG.ShowNames, function(v) CFG.ShowNames = v end)
Toggle(espPage, "Show Distance", CFG.ShowDistance, function(v) CFG.ShowDistance = v end)
Toggle(espPage, "Show Health", CFG.ShowHealth, function(v) CFG.ShowHealth = v end)
Toggle(espPage, "Show Weapon", CFG.ShowWeapon, function(v) CFG.ShowWeapon = v end)

SectionLabel(espPage, "Lines")
Toggle(espPage, "Tracers", CFG.Tracers, function(v) CFG.Tracers = v end)
Toggle(espPage, "Snaplines", CFG.Snaplines, function(v) CFG.Snaplines = v end)
Toggle(espPage, "Skeleton", CFG.Skeleton, function(v) CFG.Skeleton = v end)

SectionLabel(espPage, "Range")
Slider(espPage, "Max Distance", 100, 3000, CFG.MaxDistance, function(v) CFG.MaxDistance = v end)

-- PLAYER
local playerPage = CreateTab("Player", "")
SectionLabel(playerPage, "Movement")
Slider(playerPage, "Walk Speed", 1, 200, CFG.WalkSpeed, function(v)
    CFG.WalkSpeed = v 
    applyMovement()
end)
Slider(playerPage, "Jump Power", 1, 300, CFG.JumpPower, function(v)
    CFG.JumpPower = v 
    applyMovement()
end)
Toggle(playerPage, "Infinite Jump", CFG.InfJump, function(v) CFG.InfJump = v end)
Toggle(playerPage, "NoClip", CFG.NoClip, function(v) CFG.NoClip = v end)
Toggle(playerPage, "Fly", CFG.Fly, function(v) 
    CFG.Fly = v 
    if v then startFly() else stopFly() end
end)

SectionLabel(playerPage, "Fly Settings")
Slider(playerPage, "Fly Speed", 10, 200, CFG.FlySpeed, function(v)
    CFG.FlySpeed = v
end)

-- MISC
local miscPage = CreateTab("Misc", "")
SectionLabel(miscPage, "Gun Mods")
Toggle(miscPage, "No Recoil", CFG.NoRecoil, function(v) CFG.NoRecoil = v end)
Toggle(miscPage, "No Spread", CFG.NoSpread, function(v) CFG.NoSpread = v end)
Toggle(miscPage, "Rapid Fire", CFG.RapidFire, function(v) CFG.RapidFire = v end)
Toggle(miscPage, "Infinite Ammo", CFG.InfiniteAmmo, function(v) CFG.InfiniteAmmo = v end)

SectionLabel(miscPage, "World")
Toggle(miscPage, "Full Bright", CFG.FullBright, function(v)
    CFG.FullBright = v
    game:GetService("Lighting").Brightness = v and 10 or 1
    game:GetService("Lighting").GlobalShadows = not v
end)
Toggle(miscPage, "Remove Fog", CFG.RemoveFog, function(v) CFG.RemoveFog = v end)
Toggle(miscPage, "Custom Crosshair", CFG.Crosshair, function(v) CFG.Crosshair = v end)

SectionLabel(miscPage, "Info")
local infoLbl = Instance.new("TextLabel")
infoLbl.Size = UDim2.new(1, 0, 0, 50)
infoLbl.BackgroundTransparency = 1
infoLbl.Text = "Hold RMB to aim\nRightShift to toggle GUI\nWASD + Space/Shift for Fly"
infoLbl.TextColor3 = C.sub
infoLbl.TextSize = 10
infoLbl.Font = Enum.Font.Gotham
infoLbl.Parent = miscPage

switchTab("Aim")

-- ============================================================
-- Dragging & Controls
-- ============================================================
local dragging, dragStart, startPos

TBar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = i.Position
        startPos = Win.Position
    end
end)

TBar.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(i)
    if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
        local d = i.Position - dragStart
        Win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+d.X, startPos.Y.Scale, startPos.Y.Offset+d.Y)
        Shadow.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+d.X+4, startPos.Y.Scale, startPos.Y.Offset+d.Y+6)
    end
end)

local function hideWindow()
    TweenService:Create(Win, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 360, 0, 0),
        BackgroundTransparency = 1,
    }):Play()
    TweenService:Create(Shadow, TweenInfo.new(0.25), { ImageTransparency = 1 }):Play()
    task.wait(0.35)
    Win.Visible = false
    Shadow.Visible = false
    Win.Size = UDim2.new(0, 360, 0, 480)
    Win.BackgroundTransparency = 0
end

local function showWindow()
    Win.Visible = true
    Shadow.Visible = true
    Shadow.ImageTransparency = 1
    Win.Size = UDim2.new(0, 360, 0, 0)
    Win.BackgroundTransparency = 1
    TweenService:Create(Win, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 360, 0, 480),
        BackgroundTransparency = 0,
    }):Play()
    TweenService:Create(Shadow, TweenInfo.new(0.4), { ImageTransparency = 0.5 }):Play()
end

CloseBtn.MouseButton1Click:Connect(function()
    task.spawn(hideWindow)
end)

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    local targetH = minimized and 54 or 480
    TweenService:Create(Win, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 360, 0, targetH)
    }):Play()
    MinBtn.Text = minimized and "+" or "–"
end)

UserInputService.InputBegan:Connect(function(i, gpe)
    if not gpe and i.KeyCode == Enum.KeyCode.RightShift then
        if Win.Visible then
            task.spawn(hideWindow)
        else
            showWindow()
        end
    end
end)

-- Open animation
Shadow.Visible = false
Win.Size = UDim2.new(0, 360, 0, 0)
Win.BackgroundTransparency = 1

TweenService:Create(Win, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 360, 0, 480),
    BackgroundTransparency = 0,
}):Play()

task.delay(0.1, function()
    Shadow.Visible = true
    TweenService:Create(Shadow, TweenInfo.new(0.4), { ImageTransparency = 0.5 }):Play()
end)

TIconLbl.Rotation = -180
TweenService:Create(TIconLbl, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Rotation = 0
}):Play()

print("✓ VOID VAULT | Arsenal loaded")
print("Discord: discord.gg/t9E2DzwFcV")
print("Hold RMB to aim | RightShift to toggle")
