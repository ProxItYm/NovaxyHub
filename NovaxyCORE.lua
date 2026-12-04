local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local lp               = Players.LocalPlayer
local char             = lp.Character or lp.CharacterAdded:Wait()
lp.CharacterAdded:Connect(function(c) char = c end)

local C = {
    bg         = Color3.fromRGB(15,15,20),
    panel      = Color3.fromRGB(22,22,30),
    accent     = Color3.fromRGB(120,80,255),
    text       = Color3.fromRGB(220,220,230),
    toggle_on  = Color3.fromRGB(100,220,120),
    toggle_off = Color3.fromRGB(60,60,70),
}

local function tw(obj, props, t, style, dir)
    style = style or Enum.EasingStyle.Quad
    dir   = dir   or Enum.EasingDirection.Out
    TweenService:Create(obj, TweenInfo.new(t, style, dir), props):Play()
end

-- GUI root — PlayerGui works on every executor
local gui = Instance.new("ScreenGui")
gui.Name           = "NovaxyCORE"
gui.ResetOnSpawn   = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent         = lp:WaitForChild("PlayerGui")

local main = Instance.new("Frame", gui)
main.Name             = "Main"
main.BackgroundColor3 = C.bg
main.BorderSizePixel  = 0
main.AnchorPoint      = Vector2.new(0.5,0.5)
main.Size             = UDim2.new(0,0,0,0)
main.Position         = UDim2.new(0.5,0,0.5,0)
main.Visible          = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0,10)

local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 2
stroke.Color     = C.accent

-- Rainbow border
task.spawn(function()
    local h = 0
    while gui.Parent do
        h = (h + 0.004) % 1
        stroke.Color = Color3.fromHSV(h, 0.7, 1)
        task.wait()
    end
end)

-- Pop open with Back easing
task.wait(0.1)
tw(main, {
    Size     = UDim2.new(0,560,0,380),
    Position = UDim2.new(0.5,-280,0.5,-190),
}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

-- Topbar
local topbar = Instance.new("Frame", main)
topbar.Name             = "Topbar"
topbar.Size             = UDim2.new(1,0,0,36)
topbar.BackgroundColor3 = C.panel
topbar.BorderSizePixel  = 0
Instance.new("UICorner", topbar).CornerRadius = UDim.new(0,10)

local fix = Instance.new("Frame", topbar)
fix.Size             = UDim2.new(1,0,0.5,0)
fix.Position         = UDim2.new(0,0,0.5,0)
fix.BackgroundColor3 = C.panel
fix.BorderSizePixel  = 0

local title = Instance.new("TextLabel", topbar)
title.Size            = UDim2.new(1,-80,1,0)
title.Position        = UDim2.new(0,12,0,0)
title.BackgroundTransparency = 1
title.Text            = "⚡ Novaxy Hub  |  Slap Battles"
title.TextColor3      = C.text
title.TextSize        = 14
title.Font            = Enum.Font.GothamBold
title.TextXAlignment  = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton", topbar)
closeBtn.Size            = UDim2.new(0,28,0,28)
closeBtn.Position        = UDim2.new(1,-32,0.5,-14)
closeBtn.BackgroundColor3 = Color3.fromRGB(200,60,60)
closeBtn.Text            = "×"
closeBtn.TextColor3      = Color3.new(1,1,1)
closeBtn.TextSize        = 18
closeBtn.Font            = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0,6)
closeBtn.MouseButton1Click:Connect(function()
    tw(main, {Size=UDim2.new(0,0,0,0), Position=UDim2.new(0.5,0,0.5,0)}, 0.3)
    task.wait(0.35)
    gui:Destroy()
end)

-- Drag
local dragging, dragStart, startPos = false, nil, nil
topbar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging  = true
        dragStart = i.Position
        startPos  = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
        local d = i.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + d.X,
            startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

-- Sidebar
local sidebar = Instance.new("Frame", main)
sidebar.Name             = "Sidebar"
sidebar.Size             = UDim2.new(0,110,1,-36)
sidebar.Position         = UDim2.new(0,0,0,36)
sidebar.BackgroundColor3 = C.panel
sidebar.BorderSizePixel  = 0

local sidefix = Instance.new("Frame", sidebar)
sidefix.Size             = UDim2.new(0.5,0,1,0)
sidefix.Position         = UDim2.new(0.5,0,0,0)
sidefix.BackgroundColor3 = C.panel
sidefix.BorderSizePixel  = 0

local sideList = Instance.new("UIListLayout", sidebar)
sideList.SortOrder = Enum.SortOrder.LayoutOrder
sideList.Padding   = UDim.new(0,4)

local sidePad = Instance.new("UIPadding", sidebar)
sidePad.PaddingTop   = UDim.new(0,8)
sidePad.PaddingLeft  = UDim.new(0,6)
sidePad.PaddingRight = UDim.new(0,6)

-- Content area
local content = Instance.new("Frame", main)
content.Name             = "Content"
content.Size             = UDim2.new(1,-110,1,-36)
content.Position         = UDim2.new(0,110,0,36)
content.BackgroundColor3 = C.bg
content.BorderSizePixel  = 0
Instance.new("UICorner", content).CornerRadius = UDim.new(0,8)

-- Tab system
local tabs      = {}
local activeTab = nil

local function newTab(name)
    local scroll = Instance.new("ScrollingFrame", content)
    scroll.Name                   = name
    scroll.Size                   = UDim2.new(1,0,1,0)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel        = 0
    scroll.ScrollBarThickness     = 4
    scroll.ScrollBarImageColor3   = C.accent
    scroll.CanvasSize             = UDim2.new(0,0,0,0)
    scroll.AutomaticCanvasSize    = Enum.AutomaticSize.Y
    scroll.Visible                = false

    local list = Instance.new("UIListLayout", scroll)
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Padding   = UDim.new(0,6)

    local pad = Instance.new("UIPadding", scroll)
    pad.PaddingTop   = UDim.new(0,8)
    pad.PaddingLeft  = UDim.new(0,8)
    pad.PaddingRight = UDim.new(0,8)

    local btn = Instance.new("TextButton", sidebar)
    btn.Size             = UDim2.new(1,0,0,32)
    btn.BackgroundColor3 = C.bg
    btn.Text             = name
    btn.TextColor3       = C.text
    btn.TextSize         = 13
    btn.Font             = Enum.Font.GothamBold
    btn.BorderSizePixel  = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,6)

    btn.MouseButton1Click:Connect(function()
        if activeTab then
            tabs[activeTab].scroll.Visible = false
            tw(tabs[activeTab].btn, {BackgroundColor3=C.bg}, 0.15)
        end
        activeTab = name
        scroll.Visible = true
        tw(btn, {BackgroundColor3=C.accent}, 0.15)
    end)

    tabs[name] = {scroll=scroll, btn=btn}
    return scroll
end

local function newToggle(parent, label, callback)
    local row = Instance.new("Frame", parent)
    row.Size             = UDim2.new(1,-16,0,36)
    row.BackgroundColor3 = C.panel
    row.BorderSizePixel  = 0
    Instance.new("UICorner", row).CornerRadius = UDim.new(0,6)

    local lbl = Instance.new("TextLabel", row)
    lbl.Size             = UDim2.new(1,-60,1,0)
    lbl.Position         = UDim2.new(0,10,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text             = label
    lbl.TextColor3       = C.text
    lbl.TextSize         = 13
    lbl.Font             = Enum.Font.Gotham
    lbl.TextXAlignment   = Enum.TextXAlignment.Left

    local pill = Instance.new("Frame", row)
    pill.Size             = UDim2.new(0,46,0,22)
    pill.Position         = UDim2.new(1,-54,0.5,-11)
    pill.BackgroundColor3 = C.toggle_off
    pill.BorderSizePixel  = 0
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1,0)

    local knob = Instance.new("Frame", pill)
    knob.Size             = UDim2.new(0,18,0,18)
    knob.Position         = UDim2.new(0,3,0.5,-9)
    knob.BackgroundColor3 = Color3.new(1,1,1)
    knob.BorderSizePixel  = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

    local state = false
    local btn = Instance.new("TextButton", row)
    btn.Size             = UDim2.new(1,0,1,0)
    btn.BackgroundTransparency = 1
    btn.Text             = ""
    btn.MouseButton1Click:Connect(function()
        state = not state
        tw(pill, {BackgroundColor3 = state and C.toggle_on or C.toggle_off}, 0.15)
        tw(knob, {Position = state and UDim2.new(0,25,0.5,-9) or UDim2.new(0,3,0.5,-9)}, 0.15)
        callback(state)
    end)
end

local function newSection(parent, label)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size             = UDim2.new(1,-16,0,20)
    lbl.BackgroundTransparency = 1
    lbl.Text             = "— " .. label .. " —"
    lbl.TextColor3       = C.accent
    lbl.TextSize         = 11
    lbl.Font             = Enum.Font.GothamBold
    lbl.TextXAlignment   = Enum.TextXAlignment.Left
end

local flags = {
    autoSlap   = false,
    infReach   = false,
    antiSlap   = false,
    noclip     = false,
    esp        = false,
    fullbright = false,
}

-- Combat tab
local combatScroll = newTab("Combat")
newSection(combatScroll, "Combat")

newToggle(combatScroll, "Auto Slap", function(on)
    flags.autoSlap = on
end)

newToggle(combatScroll, "Infinite Reach", function(on)
    flags.infReach = on
    if char then
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then
            local cfg = tool:FindFirstChild("Configuration")
            if cfg then
                local r = cfg:FindFirstChild("Range")
                if r then r.Value = on and 9999 or 15 end
            end
        end
    end
end)

newToggle(combatScroll, "Anti Slap", function(on)
    flags.antiSlap = on
    if char then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.Anchored = on end
    end
end)

-- Player tab
local playerScroll = newTab("Player")
newSection(playerScroll, "Movement")

newToggle(playerScroll, "Noclip", function(on)
    flags.noclip = on
end)

-- Visual tab
local visualScroll = newTab("Visual")
newSection(visualScroll, "World")

newToggle(visualScroll, "ESP", function(on)
    flags.esp = on
    if not on then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= lp and p.Character then
                local bb = p.Character:FindFirstChild("_NovaxESP")
                if bb then bb:Destroy() end
            end
        end
    end
end)

newToggle(visualScroll, "Fullbright", function(on)
    flags.fullbright = on
    local L = game:GetService("Lighting")
    if on then
        L.Brightness     = 10
        L.Ambient        = Color3.new(1,1,1)
        L.OutdoorAmbient = Color3.new(1,1,1)
    else
        L.Brightness     = 1
        L.Ambient        = Color3.fromRGB(127,127,127)
        L.OutdoorAmbient = Color3.fromRGB(127,127,127)
    end
end)

-- Activate Combat by default
tabs["Combat"].scroll.Visible = true
tw(tabs["Combat"].btn, {BackgroundColor3=C.accent}, 0.15)
activeTab = "Combat"

-- Heartbeat loop
local lastSlap = 0
RunService.Heartbeat:Connect(function()
    char = lp.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    if flags.autoSlap and tick() - lastSlap > 0.15 then
        lastSlap = tick()
        local nearest, nd = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= lp and p.Character then
                local orp = p.Character:FindFirstChild("HumanoidRootPart")
                if orp then
                    local d = (hrp.Position - orp.Position).Magnitude
                    if d < nd then nd = d; nearest = p end
                end
            end
        end
        if nearest then
            local ok, ev = pcall(function()
                return game:GetService("ReplicatedStorage"):WaitForChild("SlapEvent", 1)
            end)
            if ok and ev then
                pcall(function() ev:FireServer(nearest.Character) end)
            end
        end
    end

    if flags.antiSlap then hrp.Anchored = true end

    if flags.esp then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= lp and p.Character then
                local root = p.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    local bb = p.Character:FindFirstChild("_NovaxESP")
                    if not bb then
                        bb = Instance.new("BillboardGui", p.Character)
                        bb.Name        = "_NovaxESP"
                        bb.AlwaysOnTop = true
                        bb.Size        = UDim2.new(0,100,0,30)
                        bb.StudsOffset = Vector3.new(0,3,0)
                        local el = Instance.new("TextLabel", bb)
                        el.Size             = UDim2.new(1,0,1,0)
                        el.BackgroundTransparency = 1
                        el.TextColor3       = Color3.new(1,0.3,0.3)
                        el.TextSize         = 14
                        el.Font             = Enum.Font.GothamBold
                    end
                    local el = bb:FindFirstChildOfClass("TextLabel")
                    if el then
                        local d = math.floor((root.Position - hrp.Position).Magnitude)
                        el.Text = p.Name .. "\n" .. d .. "m"
                    end
                end
            end
        end
    end
end)

RunService.Stepped:Connect(function()
    if flags.noclip and char then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

lp.CharacterAdded:Connect(function(c)
    char = c
    c.ChildAdded:Connect(function(child)
        if child:IsA("Tool") and flags.infReach then
            local cfg = child:FindFirstChild("Configuration")
            if cfg then
                local r = cfg:FindFirstChild("Range")
                if r then r.Value = 9999 end
            end
        end
    end)
end)
