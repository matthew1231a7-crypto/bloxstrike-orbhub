--[[
    Orb Hub | Bloxstrike
    Key: orbhub
    Discord: https://discord.gg/AG9bjcurht
    Features: Aimbot, ESP, Speed Hack, Inf Jump, No Recoil, Noclip
--]]

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local CoreGui          = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local Workspace        = game:GetService("Workspace")
local Lighting         = game:GetService("Lighting")
local ReplicatedStorage= game:GetService("ReplicatedStorage")
local Camera           = Workspace.CurrentCamera

local lp = Players.LocalPlayer

repeat task.wait() until game:IsLoaded()
task.wait(2)

pcall(function()
    for _, name in ipairs({"OrbHub_KeyUI", "OrbHub_Bloxstrike"}) do
        local old = CoreGui:FindFirstChild(name)
        if old then old:Destroy() end
    end
end)

-------------------------------------------------------------------------
-- KEY SYSTEM
-------------------------------------------------------------------------
local VALID_KEY    = "orbhub"
local DISCORD_LINK = "https://discord.gg/AG9bjcurht"

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "OrbHub_KeyUI"; KeyGui.ResetOnSpawn = false
KeyGui.IgnoreGuiInset = true; KeyGui.Parent = CoreGui

local Blur = Instance.new("BlurEffect")
Blur.Size = 20; Blur.Parent = Lighting

local Overlay = Instance.new("Frame", KeyGui)
Overlay.Size = UDim2.new(1,0,1,0)
Overlay.BackgroundColor3 = Color3.fromRGB(4,6,10)
Overlay.BackgroundTransparency = 0.25
Overlay.BorderSizePixel = 0

local Card = Instance.new("Frame", KeyGui)
Card.Size = UDim2.new(0,340,0,270)
Card.Position = UDim2.new(0.5,-170,0.5,-135)
Card.BackgroundColor3 = Color3.fromRGB(10,13,20)
Card.BorderSizePixel = 0
Instance.new("UICorner", Card).CornerRadius = UDim.new(0,16)
local cs = Instance.new("UIStroke", Card)
cs.Color = Color3.fromRGB(35,125,255); cs.Thickness = 2

local GlowBar = Instance.new("Frame", Card)
GlowBar.Size = UDim2.new(1,0,0,4)
GlowBar.BackgroundColor3 = Color3.fromRGB(35,125,255)
GlowBar.BorderSizePixel = 0
Instance.new("UICorner", GlowBar).CornerRadius = UDim.new(0,16)

local Logo = Instance.new("TextLabel", Card)
Logo.Size = UDim2.new(1,0,0,42); Logo.Position = UDim2.new(0,0,0,16)
Logo.BackgroundTransparency = 1; Logo.Text = "⚡  Orb Hub"
Logo.TextColor3 = Color3.fromRGB(35,125,255)
Logo.Font = Enum.Font.GothamBold; Logo.TextSize = 24

local GameLabel = Instance.new("TextLabel", Card)
GameLabel.Size = UDim2.new(1,0,0,22); GameLabel.Position = UDim2.new(0,0,0,56)
GameLabel.BackgroundTransparency = 1; GameLabel.Text = "Bloxstrike"
GameLabel.TextColor3 = Color3.fromRGB(100,120,160)
GameLabel.Font = Enum.Font.Gotham; GameLabel.TextSize = 12

local Div = Instance.new("Frame", Card)
Div.Size = UDim2.new(0.85,0,0,1); Div.Position = UDim2.new(0.075,0,0,85)
Div.BackgroundColor3 = Color3.fromRGB(30,38,55); Div.BorderSizePixel = 0

local DiscordNote = Instance.new("TextLabel", Card)
DiscordNote.Size = UDim2.new(0.85,0,0,30); DiscordNote.Position = UDim2.new(0.075,0,0,93)
DiscordNote.BackgroundTransparency = 1
DiscordNote.Text = "🔗  Get your key by joining our Discord"
DiscordNote.TextColor3 = Color3.fromRGB(140,160,200)
DiscordNote.Font = Enum.Font.Gotham; DiscordNote.TextSize = 12
DiscordNote.TextWrapped = true

local CopyBtn = Instance.new("TextButton", Card)
CopyBtn.Size = UDim2.new(0.85,0,0,34); CopyBtn.Position = UDim2.new(0.075,0,0,124)
CopyBtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
CopyBtn.TextColor3 = Color3.new(1,1,1); CopyBtn.Text = "📋  Copy Discord Link"
CopyBtn.Font = Enum.Font.GothamBold; CopyBtn.TextSize = 13
CopyBtn.BorderSizePixel = 0
Instance.new("UICorner", CopyBtn).CornerRadius = UDim.new(0,8)
CopyBtn.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    CopyBtn.Text = "✅  Copied!"; CopyBtn.BackgroundColor3 = Color3.fromRGB(50,180,100)
    task.wait(2); CopyBtn.Text = "📋  Copy Discord Link"; CopyBtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
end)

local KeyBox = Instance.new("TextBox", Card)
KeyBox.Size = UDim2.new(0.85,0,0,38); KeyBox.Position = UDim2.new(0.075,0,0,168)
KeyBox.BackgroundColor3 = Color3.fromRGB(16,20,30)
KeyBox.TextColor3 = Color3.new(1,1,1); KeyBox.PlaceholderText = "Enter key..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(65,80,110)
KeyBox.Text = ""; KeyBox.Font = Enum.Font.GothamBold; KeyBox.TextSize = 14
KeyBox.ClearTextOnFocus = false; KeyBox.BorderSizePixel = 0
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0,8)
local kbs = Instance.new("UIStroke", KeyBox)
kbs.Color = Color3.fromRGB(35,125,255); kbs.Thickness = 1; kbs.Transparency = 0.5

local StatusLbl = Instance.new("TextLabel", Card)
StatusLbl.Size = UDim2.new(0.85,0,0,22); StatusLbl.Position = UDim2.new(0.075,0,0,212)
StatusLbl.BackgroundTransparency = 1; StatusLbl.Text = ""
StatusLbl.TextColor3 = Color3.fromRGB(220,70,70)
StatusLbl.Font = Enum.Font.Gotham; StatusLbl.TextSize = 11
StatusLbl.TextWrapped = true

local SubmitBtn = Instance.new("TextButton", Card)
SubmitBtn.Size = UDim2.new(0.85,0,0,36); SubmitBtn.Position = UDim2.new(0.075,0,0,228)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(35,125,255)
SubmitBtn.TextColor3 = Color3.new(1,1,1); SubmitBtn.Text = "Unlock"
SubmitBtn.Font = Enum.Font.GothamBold; SubmitBtn.TextSize = 14
SubmitBtn.BorderSizePixel = 0
Instance.new("UICorner", SubmitBtn).CornerRadius = UDim.new(0,8)

local keyPassed = false
local function shakeCard()
    local orig = Card.Position
    for i = 1,6 do
        Card.Position = orig + UDim2.new(0,(i%2==0 and 6 or -6),0,0)
        task.wait(0.04)
    end
    Card.Position = orig
end
local function checkKey()
    local entered = KeyBox.Text:lower():gsub("%s+","")
    if entered == VALID_KEY then
        keyPassed = true
        StatusLbl.TextColor3 = Color3.fromRGB(50,200,100)
        StatusLbl.Text = "✅ Correct! Loading..."
        SubmitBtn.BackgroundColor3 = Color3.fromRGB(50,180,100)
        SubmitBtn.Text = "✅ Verified"
        task.wait(1.2); Blur:Destroy(); KeyGui:Destroy()
    else
        shakeCard()
        StatusLbl.TextColor3 = Color3.fromRGB(220,70,70)
        StatusLbl.Text = "❌ Wrong key! Join Discord to get it."
    end
end
SubmitBtn.MouseButton1Click:Connect(checkKey)
KeyBox.FocusLost:Connect(function(e) if e then checkKey() end end)
repeat task.wait(0.1) until keyPassed

-------------------------------------------------------------------------
-- MAIN HUB
-------------------------------------------------------------------------
local function new(class, props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        if k ~= "Parent" then pcall(function() obj[k] = v end) end
    end
    if props.Parent then obj.Parent = props.Parent end
    return obj
end

local COLORS = {
    MainBG       = Color3.fromRGB(11,14,20),
    TabBG        = Color3.fromRGB(15,20,28),
    Border       = Color3.fromRGB(35,125,255),
    TextActive   = Color3.fromRGB(35,125,255),
    TextInactive = Color3.fromRGB(140,140,140),
    RowBG        = Color3.fromRGB(18,24,35),
    ToggleOff    = Color3.fromRGB(40,45,55),
    Green        = Color3.fromRGB(50,200,100),
    Red          = Color3.fromRGB(230,60,60),
}

local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging, dragStart, startPos
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
            dragging=true; dragStart=i.Position; startPos=frame.Position
            i.Changed:Connect(function()
                if i.UserInputState==Enum.UserInputState.End then dragging=false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement
        or i.UserInputType==Enum.UserInputType.Touch) then
            local d=i.Position-dragStart
            frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
        end
    end)
end

local ScreenGui = new("ScreenGui",{
    Name="OrbHub_Bloxstrike",ResetOnSpawn=false,
    IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,Parent=CoreGui,
})

local ToggleIcon = new("TextButton",{
    Size=UDim2.new(0,45,0,45),Position=UDim2.new(0.05,0,0.2,0),
    BackgroundColor3=COLORS.MainBG,Text="O",TextColor3=COLORS.Border,
    Font=Enum.Font.GothamBold,TextSize=20,Parent=ScreenGui,
})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=ToggleIcon})
new("UIStroke",{Color=COLORS.Border,Thickness=1.5,Parent=ToggleIcon})

local MainFrame = new("Frame",{
    Size=UDim2.new(0,360,0,430),Position=UDim2.new(0.5,-180,0.5,-215),
    BackgroundColor3=COLORS.MainBG,BackgroundTransparency=0.1,
    ClipsDescendants=true,Visible=false,Parent=ScreenGui,
})
new("UICorner",{CornerRadius=UDim.new(0,12),Parent=MainFrame})
new("UIStroke",{Color=COLORS.Border,Thickness=2,Parent=MainFrame})

local Header = new("Frame",{Size=UDim2.new(1,0,0,45),BackgroundTransparency=1,Parent=MainFrame})
new("TextLabel",{
    Text="Orb Hub  |  Bloxstrike",TextColor3=COLORS.Border,
    Font=Enum.Font.GothamBold,TextSize=16,
    Size=UDim2.new(0.8,0,1,0),Position=UDim2.new(0.04,0,0,0),
    BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,Parent=Header,
})
new("TextLabel",{
    Text="v1.0",TextColor3=Color3.fromRGB(70,80,100),Font=Enum.Font.Gotham,TextSize=11,
    Size=UDim2.new(0.15,0,1,0),Position=UDim2.new(0.83,0,0,0),
    BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Right,Parent=Header,
})

local TabContainer = new("Frame",{
    Size=UDim2.new(0.92,0,0,30),Position=UDim2.new(0.04,0,0.11,0),
    BackgroundColor3=COLORS.TabBG,Parent=MainFrame,
})
new("UICorner",{CornerRadius=UDim.new(0,6),Parent=TabContainer})
new("UIListLayout",{
    FillDirection=Enum.FillDirection.Horizontal,
    HorizontalAlignment=Enum.HorizontalAlignment.Center,
    Parent=TabContainer,
})

local PageContainer = new("Frame",{
    Size=UDim2.new(1,0,0.83,0),Position=UDim2.new(0,0,0.17,0),
    BackgroundTransparency=1,Parent=MainFrame,
})

makeDraggable(MainFrame,Header); makeDraggable(ToggleIcon)
ToggleIcon.MouseButton1Click:Connect(function() MainFrame.Visible=not MainFrame.Visible end)

local Pages,TabButtons,activeTab={},{},nil
local function createPage(name)
    local Page=new("ScrollingFrame",{
        Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Visible=false,
        ScrollBarThickness=3,ScrollBarImageColor3=COLORS.Border,
        AutomaticCanvasSize=Enum.AutomaticSize.Y,Parent=PageContainer,
    })
    new("UIListLayout",{HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,6),Parent=Page})
    new("UIPadding",{PaddingTop=UDim.new(0,6),Parent=Page})
    Pages[name]=Page
    local TabBtn=new("TextButton",{
        Size=UDim2.new(0.24,0,1,0),BackgroundTransparency=1,
        Text=name,TextColor3=COLORS.TextInactive,
        Font=Enum.Font.GothamBold,TextSize=10,Parent=TabContainer,
    })
    TabBtn.MouseButton1Click:Connect(function()
        if activeTab==name then return end; activeTab=name
        for n,p in pairs(Pages) do p.Visible=(n==name) end
        for n,b in pairs(TabButtons) do b.TextColor3=(n==name) and COLORS.TextActive or COLORS.TextInactive end
    end)
    TabButtons[name]=TabBtn
end

for _,t in ipairs({"Combat","Visual","Player","Misc"}) do createPage(t) end
activeTab="Combat"; Pages["Combat"].Visible=true
TabButtons["Combat"].TextColor3=COLORS.TextActive

local function addToggle(pageName,label,default,callback)
    local active=default
    local Row=new("Frame",{
        Size=UDim2.new(0.92,0,0,48),BackgroundColor3=COLORS.RowBG,
        BackgroundTransparency=0.4,Parent=Pages[pageName],
    })
    new("UICorner",{CornerRadius=UDim.new(0,8),Parent=Row})
    new("UIStroke",{Color=COLORS.Border,Thickness=1,Transparency=0.8,Parent=Row})
    new("TextLabel",{
        Text=label,Size=UDim2.new(0.65,0,1,0),Position=UDim2.new(0.05,0,0,0),
        TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,
        BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,Parent=Row,
    })
    local TglBg=new("Frame",{
        Size=UDim2.new(0,42,0,20),Position=UDim2.new(1,-52,0.5,-10),
        BackgroundColor3=active and COLORS.Border or COLORS.ToggleOff,Parent=Row,
    })
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=TglBg})
    local Circle=new("Frame",{
        Size=UDim2.new(0,16,0,16),
        Position=active and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,2,0.5,-8),
        BackgroundColor3=Color3.new(1,1,1),Parent=TglBg,
    })
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=Circle})
    local Btn=new("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",Parent=Row})
    local function setState(state)
        active=state
        local ti=TweenInfo.new(0.18,Enum.EasingStyle.Quad)
        TweenService:Create(TglBg,ti,{BackgroundColor3=active and COLORS.Border or COLORS.ToggleOff}):Play()
        TweenService:Create(Circle,ti,{Position=active and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,2,0.5,-8)}):Play()
        pcall(callback,active)
    end
    if default then pcall(callback,true) end
    Btn.MouseButton1Click:Connect(function() setState(not active) end)
    return setState
end

local function addLabel(pageName,text)
    new("TextLabel",{
        Size=UDim2.new(0.92,0,0,20),BackgroundTransparency=1,
        Text=text,TextColor3=Color3.fromRGB(80,90,110),
        Font=Enum.Font.GothamBold,TextSize=10,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=Pages[pageName],
    })
end

local function addInfo(pageName,text)
    local box=new("Frame",{
        Size=UDim2.new(0.92,0,0,34),BackgroundColor3=COLORS.RowBG,
        BackgroundTransparency=0.5,Parent=Pages[pageName],
    })
    new("UICorner",{CornerRadius=UDim.new(0,8),Parent=box})
    new("TextLabel",{
        Size=UDim2.new(1,-10,1,0),Position=UDim2.new(0,8,0,0),
        BackgroundTransparency=1,Text=text,
        TextColor3=Color3.fromRGB(120,140,170),Font=Enum.Font.Gotham,
        TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,Parent=box,
    })
end

-------------------------------------------------------------------------
-- HELPERS
-------------------------------------------------------------------------
local function getLocalHRP()
    local c=lp.Character; return c and c:FindFirstChild("HumanoidRootPart")
end
local function getLocalHum()
    local c=lp.Character; return c and c:FindFirstChildOfClass("Humanoid")
end

-- Get nearest enemy with FOV check
local function getNearestEnemy(fov, aimPart)
    aimPart = aimPart or "Head"
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    local nearest, nearPos, nearDist = nil, nil, fov or math.huge

    for _,p in ipairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            local target = p.Character:FindFirstChild(aimPart)
                or p.Character:FindFirstChild("HumanoidRootPart")
            local hum = p.Character:FindFirstChild("Humanoid")
            if target and hum and hum.Health > 0 then
                local screenPos, onScreen = Camera:WorldToViewportPoint(target.Position)
                if onScreen then
                    local dist2D = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                    if dist2D < nearDist then
                        nearest = p
                        nearPos = target
                        nearDist = dist2D
                    end
                end
            end
        end
    end
    return nearest, nearPos, nearDist
end

-------------------------------------------------------------------------
-- MODULE: AIMBOT (Silent Aim + Camera Snap)
-------------------------------------------------------------------------
local Aimbot = {
    Enabled    = false,
    FOV        = 200,
    Smoothness = 0.3,  -- lower = snappier, higher = smoother
    AimPart    = "Head",
    Conn       = nil,
    FOVCircle  = nil,
}

-- Draw FOV circle on screen
local function createFOVCircle()
    local circle = Drawing.new("Circle")
    circle.Visible   = true
    circle.Radius    = Aimbot.FOV
    circle.Color     = Color3.fromRGB(35,125,255)
    circle.Thickness = 1.5
    circle.Filled    = false
    circle.Position  = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    circle.Transparency = 0.6
    return circle
end

local function enableAimbot()
    if Aimbot.Conn then return end
    Aimbot.Enabled = true

    -- FOV circle
    pcall(function()
        Aimbot.FOVCircle = createFOVCircle()
    end)

    Aimbot.Conn = RunService.RenderStepped:Connect(function()
        if not Aimbot.Enabled then return end

        -- Update FOV circle position
        pcall(function()
            if Aimbot.FOVCircle then
                Aimbot.FOVCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
            end
        end)

        -- Only aim when holding right click
        if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return end

        local _,target = getNearestEnemy(Aimbot.FOV, Aimbot.AimPart)
        if not target then return end

        -- Smooth camera snap to target
        local targetCF = CFrame.lookAt(Camera.CFrame.Position, target.Position)
        Camera.CFrame = Camera.CFrame:Lerp(targetCF, Aimbot.Smoothness)
    end)
end

local function disableAimbot()
    Aimbot.Enabled = false
    if Aimbot.Conn then Aimbot.Conn:Disconnect() Aimbot.Conn=nil end
    pcall(function()
        if Aimbot.FOVCircle then Aimbot.FOVCircle:Remove() Aimbot.FOVCircle=nil end
    end)
end

-------------------------------------------------------------------------
-- MODULE: NO RECOIL
-------------------------------------------------------------------------
local NoRecoil = {Enabled=false, Conn=nil}

local function enableNoRecoil()
    if NoRecoil.Conn then return end
    NoRecoil.Enabled = true
    -- Hook camera to remove upward kick from recoil
    local lastCF = Camera.CFrame
    NoRecoil.Conn = RunService.RenderStepped:Connect(function()
        if not NoRecoil.Enabled then return end
        local currCF = Camera.CFrame
        local _,lastAngles = lastCF:ToEulerAnglesYXZ()
        local _,currAngles = currCF:ToEulerAnglesYXZ()
        -- If camera kicked upward more than threshold, cancel it
        local diff = currAngles - lastAngles
        if math.abs(diff) > 0.01 then
            Camera.CFrame = lastCF * CFrame.Angles(0, currAngles - lastAngles, 0)
        end
        lastCF = Camera.CFrame
    end)
end

local function disableNoRecoil()
    NoRecoil.Enabled = false
    if NoRecoil.Conn then NoRecoil.Conn:Disconnect() NoRecoil.Conn=nil end
end

-------------------------------------------------------------------------
-- MODULE: PLAYER ESP
-------------------------------------------------------------------------
local ESPEnabled = false
local ESPHighlights,ESPBillboards,ESPConns={},{},{}

local function makeHL(char)
    local h = Instance.new("Highlight")
    h.Adornee = char
    h.FillColor = Color3.fromRGB(255,80,80)
    h.FillTransparency = 0.4
    h.OutlineColor = Color3.fromRGB(255,80,80)
    h.OutlineTransparency = 0
    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    h.Parent = CoreGui
    return h
end

local function makeBB(char, player)
    local hrp = char:WaitForChild("HumanoidRootPart",5)
    if not hrp then return end
    local bb = Instance.new("BillboardGui")
    bb.Adornee = hrp; bb.AlwaysOnTop = true
    bb.Size = UDim2.new(0,130,0,46)
    bb.StudsOffsetWorldSpace = Vector3.new(0,4,0)
    bb.MaxDistance = 1000; bb.Parent = CoreGui

    local bg = new("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=0.4,Parent=bb})
    new("UICorner",{CornerRadius=UDim.new(0,6),Parent=bg})

    local nameLbl = new("TextLabel",{
        Size=UDim2.new(1,0,0.5,0),BackgroundTransparency=1,
        Font=Enum.Font.GothamBold,TextSize=12,
        TextColor3=Color3.new(1,1,1),Text=player.DisplayName,Parent=bg,
    })

    local hpLbl = new("TextLabel",{
        Size=UDim2.new(1,0,0.5,0),Position=UDim2.new(0,0,0.5,0),
        BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=10,
        TextColor3=Color3.fromRGB(100,230,100),Text="HP: ?",Parent=bg,
    })

    -- HP bar
    local hpBarBG = new("Frame",{
        Size=UDim2.new(0.9,0,0.12,0),Position=UDim2.new(0.05,0,0.86,0),
        BackgroundColor3=Color3.fromRGB(50,50,50),Parent=bg,
    })
    new("UICorner",{CornerRadius=UDim.new(0,3),Parent=hpBarBG})
    local hpBar = new("Frame",{
        Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(50,220,80),Parent=hpBarBG,
    })
    new("UICorner",{CornerRadius=UDim.new(0,3),Parent=hpBar})

    RunService.RenderStepped:Connect(function()
        if not ESPEnabled then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local myHRP = getLocalHRP()
        if hum and hrp and hrp.Parent then
            local ratio = hum.Health / math.max(hum.MaxHealth,1)
            hpBar.Size = UDim2.new(ratio,0,1,0)
            hpBar.BackgroundColor3 = Color3.fromRGB(
                math.floor((1-ratio)*255), math.floor(ratio*220), 50
            )
            local dist = myHRP and math.floor((hrp.Position-myHRP.Position).Magnitude) or 0
            hpLbl.Text = "HP: "..math.floor(hum.Health).."  |  "..dist.."m"
            hpLbl.TextColor3 = Color3.fromRGB(
                math.floor((1-ratio)*255), math.floor(ratio*220), 50
            )
        end
    end)
    return bb
end

local function attachESP(player)
    if player==lp then return end
    local function apply(char)
        if ESPHighlights[player] then pcall(function() ESPHighlights[player]:Destroy() end) end
        if ESPBillboards[player] then pcall(function() ESPBillboards[player]:Destroy() end) end
        ESPHighlights[player] = makeHL(char)
        ESPBillboards[player] = makeBB(char,player)
    end
    if player.Character then apply(player.Character) end
    table.insert(ESPConns, player.CharacterAdded:Connect(apply))
end

local function enableESP()
    if ESPEnabled then return end; ESPEnabled=true
    for _,p in ipairs(Players:GetPlayers()) do attachESP(p) end
    table.insert(ESPConns, Players.PlayerAdded:Connect(attachESP))
    table.insert(ESPConns, Players.PlayerRemoving:Connect(function(p)
        if ESPHighlights[p] then pcall(function() ESPHighlights[p]:Destroy() end) ESPHighlights[p]=nil end
        if ESPBillboards[p] then pcall(function() ESPBillboards[p]:Destroy() end) ESPBillboards[p]=nil end
    end))
end

local function disableESP()
    ESPEnabled=false
    for _,h in pairs(ESPHighlights) do pcall(function() h:Destroy() end) end
    for _,b in pairs(ESPBillboards) do pcall(function() b:Destroy() end) end
    for _,c in ipairs(ESPConns) do pcall(function() c:Disconnect() end) end
    ESPHighlights,ESPBillboards,ESPConns={},{},{}
end

-------------------------------------------------------------------------
-- MODULE: SPEED HACK
-------------------------------------------------------------------------
local SpeedHack={Enabled=false,Speed=40,Conn=nil,CharConn=nil,hrp=nil,hum=nil}
local function setupSpeedChar(char)
    SpeedHack.hrp=char:WaitForChild("HumanoidRootPart")
    SpeedHack.hum=char:WaitForChild("Humanoid")
end
local function enableSpeedHack()
    if SpeedHack.Conn then return end
    SpeedHack.Enabled=true
    if lp.Character then setupSpeedChar(lp.Character) end
    if SpeedHack.CharConn then SpeedHack.CharConn:Disconnect() end
    SpeedHack.CharConn=lp.CharacterAdded:Connect(setupSpeedChar)
    SpeedHack.Conn=RunService.Heartbeat:Connect(function()
        if not SpeedHack.Enabled then return end
        local hrp=SpeedHack.hrp; local hum=SpeedHack.hum
        if not hrp or not hum then return end
        local dir=hum.MoveDirection
        if dir.Magnitude>0.1 then
            hrp.AssemblyLinearVelocity=Vector3.new(dir.X*SpeedHack.Speed,hrp.AssemblyLinearVelocity.Y,dir.Z*SpeedHack.Speed)
        end
    end)
end
local function disableSpeedHack()
    SpeedHack.Enabled=false
    if SpeedHack.Conn then SpeedHack.Conn:Disconnect() SpeedHack.Conn=nil end
    if SpeedHack.CharConn then SpeedHack.CharConn:Disconnect() SpeedHack.CharConn=nil end
end

-------------------------------------------------------------------------
-- MODULE: INF JUMP
-------------------------------------------------------------------------
local InfJump={Enabled=false,lastJump=0,Conn=nil}
local function enableInfJump()
    if InfJump.Conn then return end
    InfJump.Enabled=true
    InfJump.Conn=UserInputService.JumpRequest:Connect(function()
        local char=lp.Character
        local hrp=char and char:FindFirstChild("HumanoidRootPart")
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        if hrp and hum and hum.FloorMaterial==Enum.Material.Air then
            local now=tick()
            if now-InfJump.lastJump>=0.15 then
                InfJump.lastJump=now
                hrp.AssemblyLinearVelocity=Vector3.new(hrp.AssemblyLinearVelocity.X,50,hrp.AssemblyLinearVelocity.Z)
            end
        end
    end)
end
local function disableInfJump()
    InfJump.Enabled=false
    if InfJump.Conn then InfJump.Conn:Disconnect() InfJump.Conn=nil end
end

-------------------------------------------------------------------------
-- MODULE: NOCLIP
-------------------------------------------------------------------------
local NoclipConn=nil
local function enableNoclip()
    if NoclipConn then return end
    NoclipConn=RunService.Stepped:Connect(function()
        local char=lp.Character
        if not char then return end
        for _,p in pairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide=false end
        end
    end)
end
local function disableNoclip()
    if NoclipConn then NoclipConn:Disconnect() NoclipConn=nil end
    local char=lp.Character
    if char then
        for _,p in pairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide=true end
        end
    end
end

-------------------------------------------------------------------------
-- BUILD UI
-------------------------------------------------------------------------

-- COMBAT TAB
addLabel("Combat","  AIMBOT")
addToggle("Combat","Aimbot",        false,function(v) if v then enableAimbot()     else disableAimbot()     end end)
addInfo("Combat","  🎯 Hold RIGHT CLICK to aim. Snaps camera to nearest\n  enemy head within FOV circle.")

addLabel("Combat","  WEAPON")
addToggle("Combat","No Recoil",     false,function(v) if v then enableNoRecoil()   else disableNoRecoil()   end end)

-- VISUAL TAB
addLabel("Visual","  PLAYERS")
addToggle("Visual","Player ESP",    false,function(v) if v then enableESP()        else disableESP()        end end)
addInfo("Visual","  👁️ Shows red highlights + HP bar + distance on\n  all enemies through walls.")

addLabel("Visual","  WORLD")
addToggle("Visual","Fullbright",    false,function(v)
    if v then
        _G.FBOrig={Ambient=Lighting.Ambient,OutdoorAmbient=Lighting.OutdoorAmbient,Brightness=Lighting.Brightness,GlobalShadows=Lighting.GlobalShadows}
        Lighting.Ambient=Color3.new(1,1,1); Lighting.OutdoorAmbient=Color3.new(1,1,1)
        Lighting.Brightness=2; Lighting.GlobalShadows=false
    else
        if _G.FBOrig then for k,val in pairs(_G.FBOrig) do pcall(function() Lighting[k]=val end) end end
    end
end)
addToggle("Visual","No Fog",        false,function(v)
    pcall(function()
        local atmo=Lighting:FindFirstChildOfClass("Atmosphere")
        if atmo then atmo.Density=v and 0 or 0.395 end
        Lighting.FogEnd=v and 1000000 or 100000
        Lighting.FogStart=v and 999999 or 0
    end)
end)

-- PLAYER TAB
addLabel("Player","  MOVEMENT")
addToggle("Player","Speed Hack",    false,function(v) if v then enableSpeedHack()  else disableSpeedHack()  end end)
addToggle("Player","Inf Jump",      false,function(v) if v then enableInfJump()    else disableInfJump()    end end)
addToggle("Player","Noclip",        false,function(v) if v then enableNoclip()     else disableNoclip()     end end)

-- MISC TAB
addLabel("Misc","  SETTINGS")
addToggle("Misc","Optimizer",       false,function(v)
    if v then
        Workspace.Terrain.WaterWaveSize=0; Lighting.GlobalShadows=false
        for _,obj in pairs(game:GetDescendants()) do
            pcall(function()
                if obj:IsA("BasePart") then obj.Material=Enum.Material.Plastic
                elseif obj:IsA("Decal") then obj.Transparency=1 end
            end)
        end
    end
end)

local DR=new("Frame",{Size=UDim2.new(0.92,0,0,46),BackgroundColor3=Color3.fromRGB(88,101,242),BackgroundTransparency=0.3,Parent=Pages["Misc"]})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=DR})
local DRB=new("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="📋  Copy Discord Link",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=13,Parent=DR})
DRB.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    DRB.Text="✅  Copied!"; task.wait(2); DRB.Text="📋  Copy Discord Link"
end)
