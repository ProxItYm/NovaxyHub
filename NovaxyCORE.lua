-- NovaxyHub v1 | Slap Battles | by @oll.fx
-- Runtime: Luau (Roblox executor), LocalScript context
-- Execute via: loadstring(game:HttpGet("https://raw.githubusercontent.com/ProxItYm/NovaxyHub/main/NovaxyCORE.lua"))()

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local lp               = Players.LocalPlayer
local char             = lp.Character or lp.CharacterAdded:Wait()
lp.CharacterAdded:Connect(function(c) char = c end)

local C = {
    bg       = Color3.fromRGB(10, 10, 14),
    surface  = Color3.fromRGB(18, 18, 24),
    card     = Color3.fromRGB(24, 24, 32),
    border   = Color3.fromRGB(40, 40, 55),
    accent   = Color3.fromRGB(108, 92, 231),
    accent2  = Color3.fromRGB(0, 184, 212),
    text     = Color3.fromRGB(230, 230, 240),
    subtext  = Color3.fromRGB(140, 140, 160),
    success  = Color3.fromRGB(80, 220, 120),
    danger   = Color3.fromRGB(220, 80, 80),
    tog_off  = Color3.fromRGB(45, 45, 60),
}

local function tw(obj, props, t, style, dir)
    style = style or Enum.EasingStyle.Quart
    dir   = dir   or Enum.EasingDirection.Out
    TweenService:Create(obj, TweenInfo.new(t, style, dir), props):Play()
end

local gui = Instance.new("ScreenGui")
gui.Name           = "NovaxyHub"
gui.ResetOnSpawn   = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder   = 999
local ok = pcall(function() gui.Parent = gethui() end)
if not ok then
    ok = pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not ok then gui.Parent = lp:WaitForChild("PlayerGui") end
end

local shadow = Instance.new("Frame", gui)
shadow.Name             = "Shadow"
shadow.AnchorPoint      = Vector2.new(0.5, 0.5)
shadow.Size             = UDim2.new(0, 580, 0, 410)
shadow.Position         = UDim2.new(0.5, 0, 0.5, 0)
shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
shadow.BackgroundTransparency = 0.55
shadow.BorderSizePixel  = 0
shadow.Visible          = false
Instance.new("UICorner", shadow).CornerRadius = UDim.new(0, 14)

local win = Instance.new("Frame", gui)
win.Name             = "Window"
win.AnchorPoint      = Vector2.new(0.5, 0.5)
win.Size             = UDim2.new(0, 0, 0, 0)
win.Position         = UDim2.new(0.5, 0, 0.5, 0)
win.BackgroundColor3 = C.bg
win.BorderSizePixel  = 0
win.ClipsDescendants = true
Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)

local winStroke = Instance.new("UIStroke", win)
winStroke.Color     = C.border
winStroke.Thickness = 1.2

task.spawn(function()
    local h = 0
    while gui.Parent do
        h = (h + 0.003) % 1
        winStroke.Color = Color3.fromHSV(h, 0.6, 0.9)
        task.wait()
    end
end)

local OPEN_SIZE = UDim2.new(0, 560, 0, 390)
local OPEN_POS  = UDim2.new(0.5, -280, 0.5, -195)
local isOpen    = false

local function openHub()
    shadow.Visible = true
    tw(win, {Size = OPEN_SIZE, Position = OPEN_POS}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    isOpen = true
end

local function closeHub()
    tw(win, {Size = UDim2.new(0,0,0,0), Position = UDim2.new(0.5,0,0.5,0)}, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
    task.delay(0.35, function() shadow.Visible = false end)
    isOpen = false
end

task.wait(0.15)
openHub()

UserInputService.InputBegan:Connect(function(inp, gpe)
    if gpe then return end
    if inp.KeyCode == Enum.KeyCode.RightShift then
        if isOpen then closeHub() else openHub() end
    end
end)

local dragging, dragStart, winStart = false, nil, nil
win.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true; dragStart = i.Position; winStart = win.Position
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
        local d = i.Position - dragStart
        win.Position = UDim2.new(winStart.X.Scale, winStart.X.Offset+d.X, winStart.Y.Scale, winStart.Y.Offset+d.Y)
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

local sidebar = Instance.new("Frame", win)
sidebar.Name             = "Sidebar"
sidebar.Size             = UDim2.new(0, 130, 1, 0)
sidebar.BackgroundColor3 = C.surface
sidebar.BorderSizePixel  = 0

local logoLabel = Instance.new("TextLabel", sidebar)
logoLabel.Size            = UDim2.new(1, 0, 0, 64)
logoLabel.BackgroundTransparency = 1
logoLabel.Text            = "⚡\nNovaxy"
logoLabel.TextColor3      = C.text
logoLabel.TextSize        = 15
logoLabel.Font            = Enum.Font.GothamBold
logoLabel.LineHeight      = 1.3

local navList = Instance.new("UIListLayout", sidebar)
navList.SortOrder = Enum.SortOrder.LayoutOrder
navList.Padding   = UDim.new(0, 2)

local navPad = Instance.new("UIPadding", sidebar)
navPad.PaddingTop   = UDim.new(0, 72)
navPad.PaddingLeft  = UDim.new(0, 8)
navPad.PaddingRight = UDim.new(0, 8)

local verLabel = Instance.new("TextLabel", sidebar)
verLabel.Size             = UDim2.new(1, 0, 0, 20)
verLabel.Position         = UDim2.new(0, 0, 1, -24)
verLabel.BackgroundTransparency = 1
verLabel.Text             = "v1.0.0"
verLabel.TextColor3       = C.subtext
verLabel.TextSize         = 10
verLabel.Font             = Enum.Font.Gotham

local contentArea = Instance.new("Frame", win)
contentArea.Name             = "Content"
contentArea.Size             = UDim2.new(1, -130, 1, 0)
contentArea.Position         = UDim2.new(0, 130, 0, 0)
contentArea.BackgroundColor3 = C.bg
contentArea.BorderSizePixel  = 0
Instance.new("UICorner", contentArea).CornerRadius = UDim.new(0, 10)

local closeBtn = Instance.new("TextButton", contentArea)
closeBtn.Size             = UDim2.new(0, 24, 0, 24)
closeBtn.Position         = UDim2.new(1, -30, 0, 6)
closeBtn.BackgroundColor3 = C.danger
closeBtn.Text             = "x"
closeBtn.TextColor3       = Color3.new(1,1,1)
closeBtn.TextSize         = 16
closeBtn.Font             = Enum.Font.GothamBold
closeBtn.BorderSizePixel  = 0
closeBtn.ZIndex           = 10
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)
closeBtn.MouseButton1Click:Connect(closeHub)

local tabs = {}
local activeTab = nil

local function newTab(name, icon)
    local scroll = Instance.new("ScrollingFrame", contentArea)
    scroll.Name                   = name
    scroll.Size                   = UDim2.new(1, -8, 1, -8)
    scroll.Position               = UDim2.new(0, 4, 0, 4)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel        = 0
    scroll.ScrollBarThickness     = 3
    scroll.ScrollBarImageColor3   = C.accent
    scroll.CanvasSize             = UDim2.new(0, 0, 0, 0)
    scroll.AutomaticCanvasSize    = Enum.AutomaticSize.Y
    scroll.Visible                = false
    local list = Instance.new("UIListLayout", scroll)
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Padding   = UDim.new(0, 8)
    local pad = Instance.new("UIPadding", scroll)
    pad.PaddingTop = UDim.new(0, 10); pad.PaddingLeft = UDim.new(0, 10)
    pad.PaddingRight = UDim.new(0, 10); pad.PaddingBottom = UDim.new(0, 10)

    local btn = Instance.new("TextButton", sidebar)
    btn.Name             = name.."Nav"
    btn.LayoutOrder      = #tabs + 1
    btn.Size             = UDim2.new(1, 0, 0, 34)
    btn.BackgroundColor3 = C.bg
    btn.BackgroundTransparency = 1
    btn.Text             = icon.."  "..name
    btn.TextColor3       = C.subtext
    btn.TextSize         = 13
    btn.Font             = Enum.Font.GothamBold
    btn.TextXAlignment   = Enum.TextXAlignment.Left
    btn.BorderSizePixel  = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
    local bp = Instance.new("UIPadding", btn); bp.PaddingLeft = UDim.new(0, 10)

    local bar = Instance.new("Frame", btn)
    bar.Name = "Bar"; bar.Size = UDim2.new(0, 3, 0.6, 0)
    bar.Position = UDim2.new(0, -8, 0.2, 0)
    bar.BackgroundColor3 = C.accent; bar.BorderSizePixel = 0
    bar.BackgroundTransparency = 1
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    btn.MouseButton1Click:Connect(function()
        if activeTab == name then return end
        if activeTab and tabs[activeTab] then
            local old = tabs[activeTab]
            tw(old.btn, {BackgroundTransparency=1, TextColor3=C.subtext}, 0.18)
            tw(old.bar, {BackgroundTransparency=1}, 0.18)
            tw(old.scroll, {Position=UDim2.new(-0.05,4,0,4)}, 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            task.delay(0.2, function()
                if old.scroll then old.scroll.Visible=false; old.scroll.Position=UDim2.new(0,4,0,4) end
            end)
        end
        activeTab = name
        tw(btn, {BackgroundTransparency=0.88, TextColor3=C.text}, 0.18)
        tw(bar, {BackgroundTransparency=0}, 0.18)
        scroll.Position = UDim2.new(0.05, 4, 0, 4)
        scroll.Visible  = true
        tw(scroll, {Position=UDim2.new(0,4,0,4)}, 0.22, Enum.EasingStyle.Quart)
    end)

    tabs[name] = {scroll=scroll, btn=btn, bar=bar}
    return scroll
end

local function newSection(parent, label)
    local f = Instance.new("Frame", parent)
    f.Size = UDim2.new(1,0,0,22); f.BackgroundTransparency = 1
    local lbl = Instance.new("TextLabel", f)
    lbl.Size = UDim2.new(1,0,1,0); lbl.BackgroundTransparency = 1
    lbl.Text = label:upper(); lbl.TextColor3 = C.accent
    lbl.TextSize = 10; lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.LetterSpacing = 2
    local line = Instance.new("Frame", f)
    line.Size = UDim2.new(1,0,0,1); line.Position = UDim2.new(0,0,1,-1)
    line.BackgroundColor3 = C.border; line.BorderSizePixel = 0
end

local function newToggle(parent, label, desc, callback)
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1,0,0,desc and 52 or 40)
    row.BackgroundColor3 = C.card; row.BorderSizePixel = 0
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
    local stroke2 = Instance.new("UIStroke", row); stroke2.Color = C.border; stroke2.Thickness = 1
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1,-70,0,20); lbl.Position = UDim2.new(0,12,0,desc and 8 or 10)
    lbl.BackgroundTransparency = 1; lbl.Text = label; lbl.TextColor3 = C.text
    lbl.TextSize = 13; lbl.Font = Enum.Font.GothamBold; lbl.TextXAlignment = Enum.TextXAlignment.Left
    if desc then
        local sub = Instance.new("TextLabel", row)
        sub.Size = UDim2.new(1,-70,0,16); sub.Position = UDim2.new(0,12,0,28)
        sub.BackgroundTransparency = 1; sub.Text = desc; sub.TextColor3 = C.subtext
        sub.TextSize = 11; sub.Font = Enum.Font.Gotham; sub.TextXAlignment = Enum.TextXAlignment.Left
    end
    local pill = Instance.new("Frame", row)
    pill.Size = UDim2.new(0,44,0,22); pill.Position = UDim2.new(1,-56,0.5,-11)
    pill.BackgroundColor3 = C.tog_off; pill.BorderSizePixel = 0
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
    local knob = Instance.new("Frame", pill)
    knob.Size = UDim2.new(0,16,0,16); knob.Position = UDim2.new(0,3,0.5,-8)
    knob.BackgroundColor3 = Color3.new(1,1,1); knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    local state = false
    local hitbox = Instance.new("TextButton", row)
    hitbox.Size = UDim2.new(1,0,1,0); hitbox.BackgroundTransparency = 1; hitbox.Text = ""
    hitbox.MouseButton1Click:Connect(function()
        state = not state
        tw(pill, {BackgroundColor3=state and C.success or C.tog_off}, 0.18)
        tw(knob, {Position=state and UDim2.new(0,24,0.5,-8) or UDim2.new(0,3,0.5,-8)}, 0.18, Enum.EasingStyle.Back)
        callback(state)
    end)
end

local function newSlider(parent, label, min, max, default, callback)
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1,0,0,58); row.BackgroundColor3 = C.card; row.BorderSizePixel = 0
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
    Instance.new("UIStroke", row).Color = C.border
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1,-50,0,18); lbl.Position = UDim2.new(0,12,0,8)
    lbl.BackgroundTransparency = 1; lbl.Text = label; lbl.TextColor3 = C.text
    lbl.TextSize = 13; lbl.Font = Enum.Font.GothamBold; lbl.TextXAlignment = Enum.TextXAlignment.Left
    local valLbl = Instance.new("TextLabel", row)
    valLbl.Size = UDim2.new(0,40,0,18); valLbl.Position = UDim2.new(1,-50,0,8)
    valLbl.BackgroundTransparency = 1; valLbl.Text = tostring(default); valLbl.TextColor3 = C.accent
    valLbl.TextSize = 13; valLbl.Font = Enum.Font.GothamBold; valLbl.TextXAlignment = Enum.TextXAlignment.Right
    local track = Instance.new("Frame", row)
    track.Size = UDim2.new(1,-24,0,6); track.Position = UDim2.new(0,12,0,36)
    track.BackgroundColor3 = C.tog_off; track.BorderSizePixel = 0
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
    local initPct = (default-min)/(max-min)
    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.new(initPct,0,1,0); fill.BackgroundColor3 = C.accent; fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    local thumb = Instance.new("Frame", track)
    thumb.Size = UDim2.new(0,14,0,14); thumb.Position = UDim2.new(initPct,-7,0.5,-7)
    thumb.BackgroundColor3 = Color3.new(1,1,1); thumb.BorderSizePixel = 0
    Instance.new("UICorner", thumb).CornerRadius = UDim.new(1, 0)
    local draggingSlider = false
    local function update(x)
        local pct = math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X, 0, 1)
        local val = math.round(min+(max-min)*pct)
        fill.Size = UDim2.new(pct,0,1,0); thumb.Position = UDim2.new(pct,-7,0.5,-7)
        valLbl.Text = tostring(val); callback(val)
    end
    thumb.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then draggingSlider=true end end)
    track.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then draggingSlider=true; update(i.Position.X) end end)
    UserInputService.InputChanged:Connect(function(i) if draggingSlider and i.UserInputType==Enum.UserInputType.MouseMovement then update(i.Position.X) end end)
    UserInputService.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then draggingSlider=false end end)
    callback(default)
end

-- HOME TAB
local homeScroll = newTab("Home", "⌂")
local banner = Instance.new("Frame", homeScroll)
banner.Size = UDim2.new(1,0,0,80); banner.BackgroundColor3 = C.surface; banner.BorderSizePixel = 0
Instance.new("UICorner", banner).CornerRadius = UDim.new(0, 10)
local bannerGrad = Instance.new("UIGradient", banner)
bannerGrad.Color = ColorSequence.new{ColorSequenceKeypoint.new(0,C.accent),ColorSequenceKeypoint.new(1,C.accent2)}
bannerGrad.Rotation = 45
local bannerTitle = Instance.new("TextLabel", banner)
bannerTitle.Size = UDim2.new(1,-20,0,30); bannerTitle.Position = UDim2.new(0,16,0,14)
bannerTitle.BackgroundTransparency = 1; bannerTitle.Text = "⚡ Novaxy Hub"
bannerTitle.TextColor3 = Color3.new(1,1,1); bannerTitle.TextSize = 20
bannerTitle.Font = Enum.Font.GothamBold; bannerTitle.TextXAlignment = Enum.TextXAlignment.Left
local bannerSub = Instance.new("TextLabel", banner)
bannerSub.Size = UDim2.new(1,-20,0,20); bannerSub.Position = UDim2.new(0,16,0,44)
bannerSub.BackgroundTransparency = 1; bannerSub.Text = "Slap Battles  •  v1.0.0  •  by @oll.fx"
bannerSub.TextColor3 = Color3.fromRGB(220,220,255); bannerSub.TextSize = 11
bannerSub.Font = Enum.Font.Gotham; bannerSub.TextXAlignment = Enum.TextXAlignment.Left

local featHdr = Instance.new("TextLabel", homeScroll)
featHdr.Size = UDim2.new(1,0,0,24); featHdr.BackgroundTransparency = 1
featHdr.Text = "FEATURED SCRIPTS"; featHdr.TextColor3 = C.subtext
featHdr.TextSize = 10; featHdr.Font = Enum.Font.GothamBold
featHdr.TextXAlignment = Enum.TextXAlignment.Left; featHdr.LetterSpacing = 3

local function featCard(parent, title, description, tag)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1,0,0,68); card.BackgroundColor3 = C.card; card.BorderSizePixel = 0
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)
    Instance.new("UIStroke", card).Color = C.border
    local dot = Instance.new("Frame", card)
    dot.Size = UDim2.new(0,4,0.6,0); dot.Position = UDim2.new(0,0,0.2,0)
    dot.BackgroundColor3 = C.accent; dot.BorderSizePixel = 0
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    local t = Instance.new("TextLabel", card)
    t.Size = UDim2.new(1,-80,0,22); t.Position = UDim2.new(0,14,0,10)
    t.BackgroundTransparency = 1; t.Text = title; t.TextColor3 = C.text
    t.TextSize = 13; t.Font = Enum.Font.GothamBold; t.TextXAlignment = Enum.TextXAlignment.Left
    local d = Instance.new("TextLabel", card)
    d.Size = UDim2.new(1,-80,0,18); d.Position = UDim2.new(0,14,0,32)
    d.BackgroundTransparency = 1; d.Text = description; d.TextColor3 = C.subtext
    d.TextSize = 11; d.Font = Enum.Font.Gotham; d.TextXAlignment = Enum.TextXAlignment.Left
    local tagFrame = Instance.new("Frame", card)
    tagFrame.Size = UDim2.new(0,56,0,20); tagFrame.Position = UDim2.new(1,-68,0.5,-10)
    tagFrame.BackgroundColor3 = C.accent; tagFrame.BackgroundTransparency = 0.7; tagFrame.BorderSizePixel = 0
    Instance.new("UICorner", tagFrame).CornerRadius = UDim.new(0, 4)
    local tagLbl = Instance.new("TextLabel", tagFrame)
    tagLbl.Size = UDim2.new(1,0,1,0); tagLbl.BackgroundTransparency = 1
    tagLbl.Text = tag; tagLbl.TextColor3 = Color3.new(1,1,1); tagLbl.TextSize = 10; tagLbl.Font = Enum.Font.GothamBold
end

featCard(homeScroll, "⚡ Slap Battles Suite", "Auto Slap, Aura, Reach, Noclip, ESP", "ACTIVE")
featCard(homeScroll, "🏃 Movement Mods", "WalkSpeed & JumpPower modifiers", "ACTIVE")
featCard(homeScroll, "👁 Visual Suite", "ESP, Fullbright", "ACTIVE")

-- SLAP TAB
local slapScroll = newTab("Slap", "⚡")
local flags = {autoSlap=false,slapAura=false,infReach=false,antiSlap=false,noclip=false,esp=false,fullbright=false}
local walkspeed, jumppower = 16, 50

newSection(slapScroll, "Combat")
newToggle(slapScroll,"Auto Slap","Automatically slap nearest player",function(on) flags.autoSlap=on end)
newToggle(slapScroll,"Slap Aura","Slap all players constantly",function(on) flags.slapAura=on end)
newToggle(slapScroll,"Infinite Reach","Extends slap range to 9999",function(on)
    flags.infReach=on
    if char then local t=char:FindFirstChildOfClass("Tool") if t then local c=t:FindFirstChild("Configuration") if c and c:FindFirstChild("Range") then c.Range.Value=on and 9999 or 15 end end end
end)
newToggle(slapScroll,"Anti Slap","Anchors you so you can't be slapped",function(on)
    flags.antiSlap=on
    if char then local h=char:FindFirstChild("HumanoidRootPart") if h then h.Anchored=on end end
end)

newSection(slapScroll, "Movement")
newToggle(slapScroll,"Noclip","Walk through walls",function(on) flags.noclip=on end)
newSlider(slapScroll,"WalkSpeed",1,200,16,function(val)
    walkspeed=val
    if char then local h=char:FindFirstChildOfClass("Humanoid") if h then h.WalkSpeed=val end end
end)
newSlider(slapScroll,"JumpPower",1,300,50,function(val)
    jumppower=val
    if char then local h=char:FindFirstChildOfClass("Humanoid") if h then h.JumpPower=val end end
end)

newSection(slapScroll, "Visual")
newToggle(slapScroll,"ESP","Show player names and distance",function(on)
    flags.esp=on
    if not on then
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=lp and p.Character then
                local b=p.Character:FindFirstChild("_NovaxESP") if b then b:Destroy() end
            end
        end
    end
end)
newToggle(slapScroll,"Fullbright","Max game lighting",function(on)
    flags.fullbright=on
    local L=game:GetService("Lighting")
    if on then L.Brightness=10;L.Ambient=Color3.new(1,1,1);L.OutdoorAmbient=Color3.new(1,1,1)
    else L.Brightness=1;L.Ambient=Color3.fromRGB(127,127,127);L.OutdoorAmbient=Color3.fromRGB(127,127,127) end
end)

-- SETTINGS TAB
local settingsScroll = newTab("Settings", "⚙")
newSection(settingsScroll, "Keybinds")
local kbCard = Instance.new("Frame", settingsScroll)
kbCard.Size = UDim2.new(1,0,0,44); kbCard.BackgroundColor3 = C.card; kbCard.BorderSizePixel = 0
Instance.new("UICorner", kbCard).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", kbCard).Color = C.border
local kbLbl = Instance.new("TextLabel", kbCard)
kbLbl.Size = UDim2.new(1,-100,1,0); kbLbl.Position = UDim2.new(0,12,0,0)
kbLbl.BackgroundTransparency = 1; kbLbl.Text = "Toggle Hub"; kbLbl.TextColor3 = C.text
kbLbl.TextSize = 13; kbLbl.Font = Enum.Font.GothamBold; kbLbl.TextXAlignment = Enum.TextXAlignment.Left
local kbVal = Instance.new("TextLabel", kbCard)
kbVal.Size = UDim2.new(0,90,0,26); kbVal.Position = UDim2.new(1,-100,0.5,-13)
kbVal.BackgroundColor3 = C.surface; kbVal.Text = "RightShift"; kbVal.TextColor3 = C.accent
kbVal.TextSize = 12; kbVal.Font = Enum.Font.GothamBold; kbVal.BorderSizePixel = 0
Instance.new("UICorner", kbVal).CornerRadius = UDim.new(0, 6)

newSection(settingsScroll, "Info")
local infoCard = Instance.new("Frame", settingsScroll)
infoCard.Size = UDim2.new(1,0,0,60); infoCard.BackgroundColor3 = C.card; infoCard.BorderSizePixel = 0
Instance.new("UICorner", infoCard).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", infoCard).Color = C.border
local infoLbl = Instance.new("TextLabel", infoCard)
infoLbl.Size = UDim2.new(1,-20,1,0); infoLbl.Position = UDim2.new(0,12,0,0)
infoLbl.BackgroundTransparency = 1; infoLbl.TextColor3 = C.subtext; infoLbl.TextSize = 11
infoLbl.Font = Enum.Font.Gotham; infoLbl.TextXAlignment = Enum.TextXAlignment.Left; infoLbl.TextWrapped = true
infoLbl.Text = "NovaxyHub v1.0.0\nby @oll.fx • discord.gg/ojailbreaks\nloadstring auto-updates on execute"

-- Activate home tab
tabs["Home"].scroll.Visible = true
tabs["Home"].scroll.Position = UDim2.new(0,4,0,4)
tw(tabs["Home"].btn, {BackgroundTransparency=0.88, TextColor3=C.text}, 0.18)
tw(tabs["Home"].bar, {BackgroundTransparency=0}, 0.18)
activeTab = "Home"

-- RUNTIME LOOPS
local lastSlap = 0
RunService.Heartbeat:Connect(function()
    char = lp.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed=walkspeed; hum.JumpPower=jumppower end
    if flags.antiSlap then hrp.Anchored=true end
    if flags.autoSlap and tick()-lastSlap>0.12 then
        lastSlap=tick()
        local nearest,nd=nil,math.huge
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=lp and p.Character then
                local orp=p.Character:FindFirstChild("HumanoidRootPart")
                if orp then local d=(hrp.Position-orp.Position).Magnitude if d<nd then nd=d;nearest=p end end
            end
        end
        if nearest then
            pcall(function()
                local ev=game:GetService("ReplicatedStorage"):WaitForChild("SlapEvent",1)
                if ev then ev:FireServer(nearest.Character) end
            end)
        end
    end
    if flags.slapAura and tick()-lastSlap>0.12 then
        lastSlap=tick()
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=lp and p.Character then
                pcall(function()
                    local ev=game:GetService("ReplicatedStorage"):WaitForChild("SlapEvent",1)
                    if ev then ev:FireServer(p.Character) end
                end)
            end
        end
    end
    if flags.esp then
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=lp and p.Character then
                local root=p.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    local bb=p.Character:FindFirstChild("_NovaxESP")
                    if not bb then
                        bb=Instance.new("BillboardGui",p.Character); bb.Name="_NovaxESP"
                        bb.AlwaysOnTop=true; bb.Size=UDim2.new(0,120,0,36); bb.StudsOffset=Vector3.new(0,3.5,0)
                        local bg2=Instance.new("Frame",bb); bg2.Size=UDim2.new(1,0,1,0)
                        bg2.BackgroundColor3=Color3.fromRGB(0,0,0); bg2.BackgroundTransparency=0.5; bg2.BorderSizePixel=0
                        Instance.new("UICorner",bg2).CornerRadius=UDim.new(0,6)
                        local el=Instance.new("TextLabel",bg2); el.Size=UDim2.new(1,0,1,0)
                        el.BackgroundTransparency=1; el.TextColor3=Color3.fromRGB(255,100,100)
                        el.TextSize=13; el.Font=Enum.Font.GothamBold; el.Name="Label"
                    end
                    local el=bb:FindFirstChild("Label",true)
                    if el then el.Text=p.Name.."\n"..math.floor((root.Position-hrp.Position).Magnitude).."m" end
                end
            end
        end
    end
end)

RunService.Stepped:Connect(function()
    if flags.noclip and char then
        for _,p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide=false end
        end
    end
end)

lp.CharacterAdded:Connect(function(c)
    char=c
    c.ChildAdded:Connect(function(child)
        if child:IsA("Tool") and flags.infReach then
            local cfg=child:FindFirstChild("Configuration")
            if cfg and cfg:FindFirstChild("Range") then cfg.Range.Value=9999 end
        end
    end)
end)
