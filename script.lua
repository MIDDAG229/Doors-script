local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local HttpService = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local uiVisible = true

local Themes = {
    Amethyst = { Name = "Amethyst", Bg = Color3.fromRGB(22,20,30), BgGrad = Color3.fromRGB(30,26,44), Sidebar = Color3.fromRGB(16,14,22), Panel = Color3.fromRGB(34,30,48), PanelHover = Color3.fromRGB(44,40,60), Accent = Color3.fromRGB(150,90,255), AccentLight = Color3.fromRGB(190,140,255), AccentDim = Color3.fromRGB(100,60,180), Stroke = Color3.fromRGB(90,75,130) },
    Aqua = { Name = "Aqua", Bg = Color3.fromRGB(16,26,32), BgGrad = Color3.fromRGB(20,40,50), Sidebar = Color3.fromRGB(10,18,24), Panel = Color3.fromRGB(24,40,50), PanelHover = Color3.fromRGB(34,55,68), Accent = Color3.fromRGB(0,220,220), AccentLight = Color3.fromRGB(120,255,255), AccentDim = Color3.fromRGB(0,140,140), Stroke = Color3.fromRGB(60,110,120) },
    Lava = { Name = "Lava", Bg = Color3.fromRGB(30,16,14), BgGrad = Color3.fromRGB(50,20,16), Sidebar = Color3.fromRGB(22,10,10), Panel = Color3.fromRGB(50,24,20), PanelHover = Color3.fromRGB(70,34,28), Accent = Color3.fromRGB(255,90,0), AccentLight = Color3.fromRGB(255,160,80), AccentDim = Color3.fromRGB(180,50,0), Stroke = Color3.fromRGB(120,60,40) },
    Neon = { Name = "Neon", Bg = Color3.fromRGB(14,14,20), BgGrad = Color3.fromRGB(20,20,30), Sidebar = Color3.fromRGB(10,10,16), Panel = Color3.fromRGB(24,24,36), PanelHover = Color3.fromRGB(36,36,52), Accent = Color3.fromRGB(0,255,130), AccentLight = Color3.fromRGB(120,255,180), AccentDim = Color3.fromRGB(0,160,80), Stroke = Color3.fromRGB(50,110,80) },
    Blood = { Name = "Blood", Bg = Color3.fromRGB(24,14,16), BgGrad = Color3.fromRGB(36,16,20), Sidebar = Color3.fromRGB(16,8,10), Panel = Color3.fromRGB(40,20,24), PanelHover = Color3.fromRGB(58,28,34), Accent = Color3.fromRGB(220,20,40), AccentLight = Color3.fromRGB(255,90,100), AccentDim = Color3.fromRGB(140,10,20), Stroke = Color3.fromRGB(100,40,50) },
    Matrix = { Name = "Matrix", Bg = Color3.fromRGB(10,16,10), BgGrad = Color3.fromRGB(14,26,14), Sidebar = Color3.fromRGB(6,12,6), Panel = Color3.fromRGB(18,32,18), PanelHover = Color3.fromRGB(28,46,28), Accent = Color3.fromRGB(0,200,0), AccentLight = Color3.fromRGB(80,255,80), AccentDim = Color3.fromRGB(0,120,0), Stroke = Color3.fromRGB(40,90,40) },
    Rose = { Name = "Rose", Bg = Color3.fromRGB(30,18,26), BgGrad = Color3.fromRGB(46,24,38), Sidebar = Color3.fromRGB(22,12,18), Panel = Color3.fromRGB(48,26,40), PanelHover = Color3.fromRGB(68,36,56), Accent = Color3.fromRGB(255,100,180), AccentLight = Color3.fromRGB(255,170,220), AccentDim = Color3.fromRGB(180,50,120), Stroke = Color3.fromRGB(120,60,100) },
    Gold = { Name = "Gold", Bg = Color3.fromRGB(26,22,12), BgGrad = Color3.fromRGB(40,32,16), Sidebar = Color3.fromRGB(18,14,8), Panel = Color3.fromRGB(42,34,18), PanelHover = Color3.fromRGB(58,48,26), Accent = Color3.fromRGB(255,200,40), AccentLight = Color3.fromRGB(255,230,130), AccentDim = Color3.fromRGB(180,130,20), Stroke = Color3.fromRGB(120,100,40) },
    Ice = { Name = "Ice", Bg = Color3.fromRGB(16,22,30), BgGrad = Color3.fromRGB(22,32,44), Sidebar = Color3.fromRGB(10,14,22), Panel = Color3.fromRGB(24,34,46), PanelHover = Color3.fromRGB(34,48,64), Accent = Color3.fromRGB(90,180,255), AccentLight = Color3.fromRGB(160,220,255), AccentDim = Color3.fromRGB(50,110,180), Stroke = Color3.fromRGB(60,100,140) },
    Rainbow = { Name = "Rainbow", Bg = Color3.fromRGB(20,18,28), BgGrad = Color3.fromRGB(30,24,40), Sidebar = Color3.fromRGB(14,12,20), Panel = Color3.fromRGB(30,26,42), PanelHover = Color3.fromRGB(42,36,56), Accent = Color3.fromRGB(255,80,80), AccentLight = Color3.fromRGB(255,180,80), AccentDim = Color3.fromRGB(120,60,180), Stroke = Color3.fromRGB(120,90,180) },
}

local CurrentTheme = "Amethyst"
local Theme = Themes[CurrentTheme]
local ThemeVars = { Text = Color3.fromRGB(240,240,250), SubText = Color3.fromRGB(150,145,170), ToggleOff = Color3.fromRGB(55,52,70), Knob = Color3.fromRGB(255,255,255), SliderBg = Color3.fromRGB(45,40,60) }

local Settings = { SpeedValue = 100, FOV = 70, ESPFill = 0.5, ESPOutline = 0.1, ChamsFill = 0.3, ESPShowNames = true }

local ESPColors = {
    Item = Color3.fromRGB(255,215,0), Entity = Color3.fromRGB(255,60,60),
    Door = Color3.fromRGB(80,255,120), Chest = Color3.fromRGB(255,140,0),
    Gold = Color3.fromRGB(255,215,0),
}

local COLOR_FILE = "lilcheat_esp_colors.json"
local THEME_FILE = "lilcheat_theme.json"
local TRANSPARENCY_FILE = "lilcheat_transparency.json"

local function LoadData()
    local ok, data = pcall(function() return HttpService:JSONDecode(readfile(COLOR_FILE)) end)
    if ok and data then for k, v in pairs(data) do if ESPColors[k] then ESPColors[k] = Color3.fromRGB(v[1], v[2], v[3]) end end end
    local ok2, tn = pcall(function() return HttpService:JSONDecode(readfile(THEME_FILE)) end)
    if ok2 and tn and Themes[tn] then CurrentTheme = tn Theme = Themes[CurrentTheme] end
    local ok4, trans = pcall(function() return HttpService:JSONDecode(readfile(TRANSPARENCY_FILE)) end)
    if ok4 and trans then
        Settings.ESPFill = trans.ESPFill or Settings.ESPFill
        Settings.ESPOutline = trans.ESPOutline or Settings.ESPOutline
        Settings.ChamsFill = trans.ChamsFill or Settings.ChamsFill
        if trans.ESPShowNames ~= nil then Settings.ESPShowNames = trans.ESPShowNames end
    end
end

local function SaveColors()
    local data = {}
    for k, v in pairs(ESPColors) do data[k] = {math.floor(v.R * 255), math.floor(v.G * 255), math.floor(v.B * 255)} end
    pcall(function() writefile(COLOR_FILE, HttpService:JSONEncode(data)) end)
end

local function SaveTheme() pcall(function() writefile(THEME_FILE, HttpService:JSONEncode(CurrentTheme)) end) end

local function SaveTransparency()
    pcall(function()
        writefile(TRANSPARENCY_FILE, HttpService:JSONEncode({
            ESPFill = Settings.ESPFill,
            ESPOutline = Settings.ESPOutline,
            ChamsFill = Settings.ChamsFill,
            ESPShowNames = Settings.ESPShowNames,
        }))
    end)
end

LoadData()

local RainbowElements = {}

local function GetRainbowColor()
    local hue = (tick() * 0.5) % 1
    return Color3.fromHSV(hue, 1, 1)
end

local function RegisterRainbow(element, prop)
    table.insert(RainbowElements, {el = element, prop = prop})
end

task.spawn(function()
    while true do
        task.wait(0.05)
        if CurrentTheme == "Rainbow" then
            local color = GetRainbowColor()
            for _, item in ipairs(RainbowElements) do
                if item.el and item.el.Parent then
                    pcall(function()
                        item.el[item.prop] = color
                    end)
                end
            end
        end
    end
end)

local Binds = {}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LilCheatUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game.CoreGui

local WatermarkGui = Instance.new("ScreenGui")
WatermarkGui.Name = "LilCheatWatermark"
WatermarkGui.ResetOnSpawn = false
WatermarkGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
WatermarkGui.Parent = game.CoreGui

local WatermarkFrame = Instance.new("Frame")
WatermarkFrame.Name = "WatermarkFrame"
WatermarkFrame.Size = UDim2.new(0, 240, 0, 38)
WatermarkFrame.Position = UDim2.new(1, -255, 1, -55)
WatermarkFrame.BackgroundColor3 = Theme.Bg
WatermarkFrame.BackgroundTransparency = 0.2
WatermarkFrame.BorderSizePixel = 0
WatermarkFrame.Parent = WatermarkGui

local WMCorner = Instance.new("UICorner")
WMCorner.CornerRadius = UDim.new(0, 10)
WMCorner.Parent = WatermarkFrame

local WMGrad = Instance.new("UIGradient")
WMGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Theme.Bg),
    ColorSequenceKeypoint.new(1, Theme.BgGrad),
})
WMGrad.Rotation = 135
WMGrad.Parent = WatermarkFrame

local WMStroke = Instance.new("UIStroke")
WMStroke.Color = Theme.Accent
WMStroke.Thickness = 2
WMStroke.Transparency = 0.2
WMStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
WMStroke.Parent = WatermarkFrame
RegisterRainbow(WMStroke, "Color")

local WMAccent = Instance.new("Frame")
WMAccent.Size = UDim2.new(0, 4, 1, -12)
WMAccent.Position = UDim2.new(0, 6, 0, 6)
WMAccent.BackgroundColor3 = Theme.Accent
WMAccent.BorderSizePixel = 0
WMAccent.Parent = WatermarkFrame
Instance.new("UICorner", WMAccent).CornerRadius = UDim.new(1, 0)
RegisterRainbow(WMAccent, "BackgroundColor3")

local WMName = Instance.new("TextLabel")
WMName.Size = UDim2.new(0, 120, 1, 0)
WMName.Position = UDim2.new(0, 16, 0, 0)
WMName.BackgroundTransparency = 1
WMName.Text = "LIL CHEAT"
WMName.TextColor3 = Theme.AccentLight
WMName.Font = Enum.Font.GothamBold
WMName.TextSize = 14
WMName.TextXAlignment = Enum.TextXAlignment.Left
WMName.TextStrokeTransparency = 0.5
WMName.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
WMName.Parent = WatermarkFrame
RegisterRainbow(WMName, "TextColor3")

local WMDivider = Instance.new("Frame")
WMDivider.Size = UDim2.new(0, 1, 0, 20)
WMDivider.Position = UDim2.new(0, 140, 0.5, -10)
WMDivider.BackgroundColor3 = Theme.Accent
WMDivider.BackgroundTransparency = 0.5
WMDivider.BorderSizePixel = 0
WMDivider.Parent = WatermarkFrame

local WMVersion = Instance.new("TextLabel")
WMVersion.Size = UDim2.new(0, 90, 1, 0)
WMVersion.Position = UDim2.new(1, -96, 0, 0)
WMVersion.BackgroundTransparency = 1
WMVersion.Text = "V 1.5.6"
WMVersion.TextColor3 = ThemeVars.SubText
WMVersion.Font = Enum.Font.GothamBold
WMVersion.TextSize = 12
WMVersion.TextXAlignment = Enum.TextXAlignment.Right
WMVersion.Parent = WatermarkFrame

local WMDot = Instance.new("Frame")
WMDot.Size = UDim2.new(0, 6, 0, 6)
WMDot.Position = UDim2.new(1, -14, 0, 6)
WMDot.BackgroundColor3 = Theme.Accent
WMDot.BorderSizePixel = 0
WMDot.Parent = WatermarkFrame
Instance.new("UICorner", WMDot).CornerRadius = UDim.new(1, 0)
RegisterRainbow(WMDot, "BackgroundColor3")

spawn(function()
    while WMDot.Parent do
        TweenService:Create(WMDot, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { BackgroundTransparency = 0.6 }):Play()
        task.wait(0.8)
        TweenService:Create(WMDot, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { BackgroundTransparency = 0 }):Play()
        task.wait(0.8)
    end
end)

local NotifyGui = Instance.new("ScreenGui")
NotifyGui.Name = "LilCheatNotify"
NotifyGui.ResetOnSpawn = false
NotifyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
NotifyGui.Parent = game.CoreGui

local NotifyContainer = Instance.new("Frame")
NotifyContainer.Name = "NotifyContainer"
NotifyContainer.Size = UDim2.new(0, 280, 0, 400)
NotifyContainer.Position = UDim2.new(0, 15, 1, -415)
NotifyContainer.BackgroundTransparency = 1
NotifyContainer.Parent = NotifyGui

local NotifyLayout = Instance.new("UIListLayout")
NotifyLayout.Padding = UDim.new(0, 6)
NotifyLayout.SortOrder = Enum.SortOrder.LayoutOrder
NotifyLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
NotifyLayout.Parent = NotifyContainer

local WarnContainer = Instance.new("Frame")
WarnContainer.Name = "WarnContainer"
WarnContainer.Size = UDim2.new(0, 280, 0, 200)
WarnContainer.Position = UDim2.new(0.5, -140, 0.5, -200)
WarnContainer.BackgroundTransparency = 1
WarnContainer.Parent = NotifyGui

local WarnLayout = Instance.new("UIListLayout")
WarnLayout.Padding = UDim.new(0, 6)
WarnLayout.SortOrder = Enum.SortOrder.LayoutOrder
WarnLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
WarnLayout.Parent = WarnContainer

local function SendNotify(text, color, icon)
    color = color or Theme.Accent
    local notify = Instance.new("Frame")
    notify.Size = UDim2.new(1, 0, 0, 42)
    notify.BackgroundColor3 = color
    notify.BackgroundTransparency = 1
    notify.BorderSizePixel = 0
    notify.Position = UDim2.new(-1, 0, 0, 0)
    notify.Parent = NotifyContainer

    Instance.new("UICorner", notify).CornerRadius = UDim.new(0, 8)

    local grad = Instance.new("UIGradient")
    if CurrentTheme == "Rainbow" then
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 80, 80)),
            ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 200, 80)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(80, 255, 80)),
            ColorSequenceKeypoint.new(0.75, Color3.fromRGB(80, 200, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 80, 255)),
        })
    else
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.Bg),
            ColorSequenceKeypoint.new(0.5, color),
            ColorSequenceKeypoint.new(1, Theme.Bg),
        })
    end
    grad.Rotation = 0
    grad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.4),
        NumberSequenceKeypoint.new(0.5, 0.1),
        NumberSequenceKeypoint.new(1, 0.4),
    })
    grad.Parent = notify

    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Thickness = 1
    stroke.Transparency = 1
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = notify

    local iconLabel
    if icon then
        iconLabel = Instance.new("TextLabel")
        iconLabel.Size = UDim2.new(0, 26, 1, 0)
        iconLabel.Position = UDim2.new(0, 4, 0, 0)
        iconLabel.BackgroundTransparency = 1
        iconLabel.Text = icon
        iconLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        iconLabel.Font = Enum.Font.GothamBold
        iconLabel.TextSize = 16
        iconLabel.TextTransparency = 1
        iconLabel.Parent = notify
    end

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, icon and -36 or -20, 1, 0)
    label.Position = UDim2.new(0, icon and 30 or 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextTransparency = 1
    label.Parent = notify

    spawn(function()
        while notify.Parent do
            grad.Offset = Vector2.new(-1, 0)
            TweenService:Create(grad, TweenInfo.new(3, Enum.EasingStyle.Linear), { Offset = Vector2.new(1, 0) }):Play()
            task.wait(3)
        end
    end)

    local fadeIn = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(notify, fadeIn, { Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 0.15 }):Play()
    TweenService:Create(stroke, fadeIn, { Transparency = 0.4 }):Play()
    TweenService:Create(label, fadeIn, { TextTransparency = 0 }):Play()
    if iconLabel then TweenService:Create(iconLabel, fadeIn, { TextTransparency = 0 }):Play() end

    task.delay(3, function()
        local fadeOut = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local out1 = TweenService:Create(notify, fadeOut, { Position = UDim2.new(-1, 0, 0, 0), BackgroundTransparency = 1 })
        TweenService:Create(stroke, fadeOut, { Transparency = 1 }):Play()
        TweenService:Create(label, fadeOut, { TextTransparency = 1 }):Play()
        if iconLabel then TweenService:Create(iconLabel, fadeOut, { TextTransparency = 1 }):Play() end
        out1:Play()
        out1.Completed:Connect(function() notify:Destroy() end)
    end)
end

local function SendWarning(text, color)
    color = color or Theme.Accent
    local notify = Instance.new("Frame")
    notify.Size = UDim2.new(1, 0, 0, 48)
    notify.BackgroundColor3 = color
    notify.BackgroundTransparency = 1
    notify.BorderSizePixel = 0
    notify.Position = UDim2.new(-1, 0, 0, 0)
    notify.Parent = WarnContainer

    Instance.new("UICorner", notify).CornerRadius = UDim.new(0, 8)

    local grad = Instance.new("UIGradient")
    if CurrentTheme == "Rainbow" then
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 80, 80)),
            ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 200, 80)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(80, 255, 80)),
            ColorSequenceKeypoint.new(0.75, Color3.fromRGB(80, 200, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 80, 255)),
        })
    else
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.Bg),
            ColorSequenceKeypoint.new(0.5, color),
            ColorSequenceKeypoint.new(1, Theme.Bg),
        })
    end
    grad.Rotation = 0
    grad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.4),
        NumberSequenceKeypoint.new(0.5, 0.1),
        NumberSequenceKeypoint.new(1, 0.4),
    })
    grad.Parent = notify

    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Thickness = 2
    stroke.Transparency = 1
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = notify

    local topBar = Instance.new("Frame")
    topBar.Size = UDim2.new(1, -16, 0, 3)
    topBar.Position = UDim2.new(0, 8, 0, 0)
    topBar.BackgroundColor3 = color
    topBar.BorderSizePixel = 0
    topBar.BackgroundTransparency = 1
    topBar.Parent = notify
    Instance.new("UICorner", topBar).CornerRadius = UDim.new(1, 0)

    local iconLabel = Instance.new("TextLabel")
    iconLabel.Size = UDim2.new(0, 32, 1, 0)
    iconLabel.Position = UDim2.new(0, 6, 0, 0)
    iconLabel.BackgroundTransparency = 1
    iconLabel.Text = "⚠"
    iconLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    iconLabel.Font = Enum.Font.GothamBold
    iconLabel.TextSize = 20
    iconLabel.TextTransparency = 1
    iconLabel.Parent = notify

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -46, 1, 0)
    label.Position = UDim2.new(0, 40, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.TextTransparency = 1
    label.Parent = notify

    spawn(function()
        while notify.Parent do
            grad.Offset = Vector2.new(-1, 0)
            TweenService:Create(grad, TweenInfo.new(3, Enum.EasingStyle.Linear), { Offset = Vector2.new(1, 0) }):Play()
            task.wait(3)
        end
    end)

    local fadeIn = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(notify, fadeIn, { Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 0.15 }):Play()
    TweenService:Create(stroke, fadeIn, { Transparency = 0.2 }):Play()
    TweenService:Create(topBar, fadeIn, { BackgroundTransparency = 0 }):Play()
    TweenService:Create(label, fadeIn, { TextTransparency = 0 }):Play()
    TweenService:Create(iconLabel, fadeIn, { TextTransparency = 0 }):Play()

    task.delay(3, function()
        local fadeOut = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local out1 = TweenService:Create(notify, fadeOut, { Position = UDim2.new(-1, 0, 0, 0), BackgroundTransparency = 1 })
        TweenService:Create(stroke, fadeOut, { Transparency = 1 }):Play()
        TweenService:Create(topBar, fadeOut, { BackgroundTransparency = 1 }):Play()
        TweenService:Create(label, fadeOut, { TextTransparency = 1 }):Play()
        TweenService:Create(iconLabel, fadeOut, { TextTransparency = 1 }):Play()
        out1:Play()
        out1.Completed:Connect(function() notify:Destroy() end)
    end)
end

local _ek = "\x07\x0c\x00\x0f\x0d\x57\x51\x46\x69"
local _xk = "lilcheat_secret_2026_xor_key"
local DISCORD_NAME = "kelle07"
local KEY_FILE = "lilcheat_key.json"

local function xorDecrypt(str, key)
    local result = ""
    for i = 1, #str do
        local char = string.byte(str, i)
        local kchar = string.byte(key, ((i - 1) % #key) + 1)
        result = result .. string.char(bit32.bxor(char, kchar))
    end
    return result
end

local KEY_PASSWORD = xorDecrypt(_ek, _xk)

local function CheckSavedKey()
    local ok, data = pcall(function() return readfile(KEY_FILE) end)
    if ok and data then
        local ok2, decoded = pcall(function() return HttpService:JSONDecode(data) end)
        if ok2 and decoded and decoded.key and string.lower(decoded.key) == string.lower(KEY_PASSWORD) then
            return true
        end
    end
    return false
end

local function SaveKey(key)
    pcall(function() writefile(KEY_FILE, HttpService:JSONEncode({key = key})) end)
end

local keyUnlocked = CheckSavedKey()

if not keyUnlocked then
    local KeyGui = Instance.new("ScreenGui")
    KeyGui.Name = "LilCheatKey"
    KeyGui.ResetOnSpawn = false
    KeyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    KeyGui.Parent = game.CoreGui

    local Blur = Instance.new("BlurEffect")
    Blur.Size = 24
    Blur.Parent = Lighting

    local Dim = Instance.new("Frame")
    Dim.Size = UDim2.new(1, 0, 1, 0)
    Dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Dim.BackgroundTransparency = 0.4
    Dim.BorderSizePixel = 0
    Dim.Parent = KeyGui

    local KeyFrame = Instance.new("Frame")
    KeyFrame.Size = UDim2.new(0, 420, 0, 260)
    KeyFrame.Position = UDim2.new(0.5, -210, 0.5, -130)
    KeyFrame.BackgroundColor3 = Color3.fromRGB(22, 20, 30)
    KeyFrame.BorderSizePixel = 0
    KeyFrame.Active = true
    KeyFrame.Draggable = true
    KeyFrame.Parent = KeyGui
    Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 14)

    local KGrad = Instance.new("UIGradient")
    KGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 20, 30)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 26, 44)),
    })
    KGrad.Rotation = 135
    KGrad.Parent = KeyFrame

    local KStroke = Instance.new("UIStroke")
    KStroke.Color = Color3.fromRGB(150, 90, 255)
    KStroke.Thickness = 1
    KStroke.Transparency = 0.3
    KStroke.Parent = KeyFrame

    local KLogo = Instance.new("TextLabel")
    KLogo.Size = UDim2.new(1, 0, 0, 40)
    KLogo.Position = UDim2.new(0, 0, 0, 20)
    KLogo.BackgroundTransparency = 1
    KLogo.Text = "LIL CHEAT"
    KLogo.TextColor3 = Color3.fromRGB(190, 140, 255)
    KLogo.Font = Enum.Font.GothamBold
    KLogo.TextSize = 32
    KLogo.Parent = KeyFrame

    local KSub = Instance.new("TextLabel")
    KSub.Size = UDim2.new(1, 0, 0, 20)
    KSub.Position = UDim2.new(0, 0, 0, 62)
    KSub.BackgroundTransparency = 1
    KSub.Text = "Key System"
    KSub.TextColor3 = Color3.fromRGB(150, 145, 170)
    KSub.Font = Enum.Font.Gotham
    KSub.TextSize = 12
    KSub.Parent = KeyFrame

    local KDiscord = Instance.new("TextLabel")
    KDiscord.Size = UDim2.new(1, 0, 0, 20)
    KDiscord.Position = UDim2.new(0, 0, 0, 100)
    KDiscord.BackgroundTransparency = 1
    KDiscord.Text = "Discord: " .. DISCORD_NAME
    KDiscord.TextColor3 = Color3.fromRGB(120, 180, 255)
    KDiscord.Font = Enum.Font.GothamBold
    KDiscord.TextSize = 14
    KDiscord.Parent = KeyFrame

    local KPrompt = Instance.new("TextLabel")
    KPrompt.Size = UDim2.new(1, 0, 0, 18)
    KPrompt.Position = UDim2.new(0, 0, 0, 132)
    KPrompt.BackgroundTransparency = 1
    KPrompt.Text = "Enter the key to continue"
    KPrompt.TextColor3 = Color3.fromRGB(200, 200, 210)
    KPrompt.Font = Enum.Font.Gotham
    KPrompt.TextSize = 11
    KPrompt.Parent = KeyFrame

    local KInputFrame = Instance.new("Frame")
    KInputFrame.Size = UDim2.new(1, -60, 0, 40)
    KInputFrame.Position = UDim2.new(0, 30, 0, 158)
    KInputFrame.BackgroundColor3 = Color3.fromRGB(45, 40, 60)
    KInputFrame.BorderSizePixel = 0
    KInputFrame.Parent = KeyFrame
    Instance.new("UICorner", KInputFrame).CornerRadius = UDim.new(0, 8)

    local KInput = Instance.new("TextBox")
    KInput.Size = UDim2.new(1, -20, 1, 0)
    KInput.Position = UDim2.new(0, 10, 0, 0)
    KInput.BackgroundTransparency = 1
    KInput.Text = ""
    KInput.PlaceholderText = "Enter key..."
    KInput.TextColor3 = Color3.fromRGB(240, 240, 250)
    KInput.PlaceholderColor3 = Color3.fromRGB(120, 115, 140)
    KInput.Font = Enum.Font.GothamMedium
    KInput.TextSize = 14
    KInput.ClearTextOnFocus = false
    KInput.Parent = KInputFrame

    local KConfirm = Instance.new("TextButton")
    KConfirm.Size = UDim2.new(1, -60, 0, 36)
    KConfirm.Position = UDim2.new(0, 30, 0, 210)
    KConfirm.BackgroundColor3 = Color3.fromRGB(150, 90, 255)
    KConfirm.Text = "CONFIRM"
    KConfirm.TextColor3 = Color3.fromRGB(255, 255, 255)
    KConfirm.Font = Enum.Font.GothamBold
    KConfirm.TextSize = 13
    KConfirm.AutoButtonColor = false
    KConfirm.Parent = KeyFrame
    Instance.new("UICorner", KConfirm).CornerRadius = UDim.new(0, 8)

    local KError = Instance.new("TextLabel")
    KError.Size = UDim2.new(1, -60, 0, 16)
    KError.Position = UDim2.new(0, 30, 0, 250)
    KError.BackgroundTransparency = 1
    KError.Text = ""
    KError.TextColor3 = Color3.fromRGB(255, 80, 80)
    KError.Font = Enum.Font.GothamMedium
    KError.TextSize = 11
    KError.Parent = KeyFrame

    local function TryUnlock()
        if string.lower(KInput.Text) == string.lower(KEY_PASSWORD) then
            SaveKey(KInput.Text)
            keyUnlocked = true
            Blur:Destroy()
            KeyGui:Destroy()
            SendNotify("Key accepted!", Color3.fromRGB(80, 255, 120), "🔓")
        else
            KError.Text = "Invalid key. Check Discord: " .. DISCORD_NAME
            KConfirm.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
            task.delay(0.5, function()
                KConfirm.BackgroundColor3 = Color3.fromRGB(150, 90, 255)
            end)
        end
    end

    KConfirm.MouseButton1Click:Connect(TryUnlock)
    KInput.FocusLost:Connect(function(enterPressed)
        if enterPressed then TryUnlock() end
    end)

    while not keyUnlocked do task.wait(0.1) end
end

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 620, 0, 460)
MainFrame.Position = UDim2.new(0.5, -310, 0.5, -230)
MainFrame.BackgroundColor3 = Theme.Bg
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)

local BgGrad = Instance.new("UIGradient")
BgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Theme.Bg),
    ColorSequenceKeypoint.new(1, Theme.BgGrad),
})
BgGrad.Rotation = 135
BgGrad.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Theme.Stroke
MainStroke.Thickness = 1
MainStroke.Transparency = 0.5
MainStroke.Parent = MainFrame

local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 170, 1, 0)
Sidebar.BackgroundColor3 = Theme.Sidebar
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 14)

local SidebarFix = Instance.new("Frame")
SidebarFix.Size = UDim2.new(0, 20, 1, 0)
SidebarFix.Position = UDim2.new(1, -10, 0, 0)
SidebarFix.BackgroundColor3 = Theme.Sidebar
SidebarFix.BorderSizePixel = 0
SidebarFix.Parent = Sidebar

local LogoFrame = Instance.new("Frame")
LogoFrame.Size = UDim2.new(1, -20, 0, 55)
LogoFrame.Position = UDim2.new(0, 15, 0, 12)
LogoFrame.BackgroundTransparency = 1
LogoFrame.Parent = Sidebar

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(1, 0, 1, 0)
Logo.BackgroundTransparency = 1
Logo.Text = "LIL CHEAT"
Logo.TextColor3 = Theme.AccentLight
Logo.Font = Enum.Font.GothamBold
Logo.TextSize = 24
Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.Parent = LogoFrame
RegisterRainbow(Logo, "TextColor3")

if CurrentTheme ~= "Rainbow" then
    spawn(function()
        while Logo.Parent do
            TweenService:Create(Logo, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { TextColor3 = Theme.Accent }):Play()
            task.wait(1.5)
            TweenService:Create(Logo, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { TextColor3 = Theme.AccentLight }):Play()
            task.wait(1.5)
        end
    end)
end

local LogoSub = Instance.new("TextLabel")
LogoSub.Size = UDim2.new(1, 0, 0, 14)
LogoSub.Position = UDim2.new(0, 2, 1, -4)
LogoSub.BackgroundTransparency = 1
LogoSub.Text = "V 1.5.6"
LogoSub.TextColor3 = ThemeVars.SubText
LogoSub.Font = Enum.Font.Gotham
LogoSub.TextSize = 10
LogoSub.TextXAlignment = Enum.TextXAlignment.Left
LogoSub.Parent = LogoFrame

local TabList = Instance.new("Frame")
TabList.Name = "TabList"
TabList.Size = UDim2.new(1, -20, 0, 200)
TabList.Position = UDim2.new(0, 10, 0, 80)
TabList.BackgroundTransparency = 1
TabList.Parent = Sidebar

local TabLayout = Instance.new("UIListLayout")
TabLayout.Padding = UDim.new(0, 5)
TabLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabLayout.Parent = TabList

local UserInfoPanel = Instance.new("Frame")
UserInfoPanel.Name = "UserInfoPanel"
UserInfoPanel.Size = UDim2.new(1, -20, 0, 110)
UserInfoPanel.Position = UDim2.new(0, 10, 1, -120)
UserInfoPanel.BackgroundColor3 = Theme.Panel
UserInfoPanel.BorderSizePixel = 0
UserInfoPanel.Parent = Sidebar
Instance.new("UICorner", UserInfoPanel).CornerRadius = UDim.new(0, 10)

local AvatarFrame = Instance.new("Frame")
AvatarFrame.Size = UDim2.new(0, 40, 0, 40)
AvatarFrame.Position = UDim2.new(0, 10, 0, 10)
AvatarFrame.BackgroundColor3 = ThemeVars.SliderBg
AvatarFrame.BorderSizePixel = 0
AvatarFrame.Parent = UserInfoPanel
Instance.new("UICorner", AvatarFrame).CornerRadius = UDim.new(1, 0)

local AvatarImage = Instance.new("ImageLabel")
AvatarImage.Size = UDim2.new(1, -4, 1, -4)
AvatarImage.Position = UDim2.new(0, 2, 0, 2)
AvatarImage.BackgroundTransparency = 1
AvatarImage.Image = "rbxassetid://0"
AvatarImage.Parent = AvatarFrame
Instance.new("UICorner", AvatarImage).CornerRadius = UDim.new(1, 0)

local NameLabel = Instance.new("TextLabel")
NameLabel.Size = UDim2.new(1, -60, 0, 18)
NameLabel.Position = UDim2.new(0, 58, 0, 10)
NameLabel.BackgroundTransparency = 1
NameLabel.Text = LocalPlayer.Name
NameLabel.TextColor3 = ThemeVars.Text
NameLabel.Font = Enum.Font.GothamBold
NameLabel.TextSize = 12
NameLabel.TextXAlignment = Enum.TextXAlignment.Left
NameLabel.TextTruncate = Enum.TextTruncate.AtEnd
NameLabel.Parent = UserInfoPanel

local DisplayName = Instance.new("TextLabel")
DisplayName.Size = UDim2.new(1, -60, 0, 12)
DisplayName.Position = UDim2.new(0, 58, 0, 26)
DisplayName.BackgroundTransparency = 1
DisplayName.Text = "@" .. LocalPlayer.DisplayName
DisplayName.TextColor3 = ThemeVars.SubText
DisplayName.Font = Enum.Font.Gotham
DisplayName.TextSize = 10
DisplayName.TextXAlignment = Enum.TextXAlignment.Left
DisplayName.TextTruncate = Enum.TextTruncate.AtEnd
DisplayName.Parent = UserInfoPanel

local FPSLabel = Instance.new("TextLabel")
FPSLabel.Size = UDim2.new(0.5, -15, 0, 16)
FPSLabel.Position = UDim2.new(0, 10, 0, 60)
FPSLabel.BackgroundTransparency = 1
FPSLabel.Text = "FPS: 0"
FPSLabel.TextColor3 = Theme.AccentLight
FPSLabel.Font = Enum.Font.GothamMedium
FPSLabel.TextSize = 11
FPSLabel.TextXAlignment = Enum.TextXAlignment.Left
FPSLabel.Parent = UserInfoPanel
RegisterRainbow(FPSLabel, "TextColor3")

local PingLabel = Instance.new("TextLabel")
PingLabel.Size = UDim2.new(0.5, -5, 0, 16)
PingLabel.Position = UDim2.new(0.5, 5, 0, 60)
PingLabel.BackgroundTransparency = 1
PingLabel.Text = "Ping: 0"
PingLabel.TextColor3 = Theme.AccentLight
PingLabel.Font = Enum.Font.GothamMedium
PingLabel.TextSize = 11
PingLabel.TextXAlignment = Enum.TextXAlignment.Right
PingLabel.Parent = UserInfoPanel
RegisterRainbow(PingLabel, "TextColor3")

local InjectorLabel = Instance.new("TextLabel")
InjectorLabel.Size = UDim2.new(1, -20, 0, 16)
InjectorLabel.Position = UDim2.new(0, 10, 0, 80)
InjectorLabel.BackgroundTransparency = 1
InjectorLabel.Text = "Injector: Unknown"
InjectorLabel.TextColor3 = ThemeVars.SubText
InjectorLabel.Font = Enum.Font.Gotham
InjectorLabel.TextSize = 10
InjectorLabel.TextXAlignment = Enum.TextXAlignment.Left
InjectorLabel.TextTruncate = Enum.TextTruncate.AtEnd
InjectorLabel.Parent = UserInfoPanel

task.spawn(function()
    local ok, thumb = pcall(function()
        return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
    end)
    if ok and thumb then AvatarImage.Image = thumb end
end)

task.spawn(function()
    local name = "Unknown"
    if syn then name = "Synapse"
    elseif KRNL_LOADED then name = "Krnl"
    elseif is_sirhurt_closure then name = "SirHurt"
    elseif secure_load then name = "Sentinel"
    elseif fluxus then name = "Fluxus"
    end
    InjectorLabel.Text = "Injector: " .. name
end)

task.spawn(function()
    while ScreenGui.Parent do
        local fps = math.floor(1 / RunService.RenderStepped:Wait())
        FPSLabel.Text = "FPS: " .. fps
        local ok, ping = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
        if ok and ping then PingLabel.Text = "Ping: " .. math.floor(ping) end
    end
end)

local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, -190, 1, -20)
Content.Position = UDim2.new(0, 180, 0, 10)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -38, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 55, 70)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.AutoButtonColor = false
CloseBtn.ZIndex = 100
CloseBtn.Parent = MainFrame
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

CloseBtn.MouseButton1Click:Connect(function()
    uiVisible = false
    local tween = TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 620, 0, 0)
    })
    tween:Play()
    tween.Completed:Connect(function() MainFrame.Visible = false end)
end)

local pages = {}
local activePage = nil

local function SwitchTab(name)
    if activePage == name then return end
    for pageName, page in pairs(pages) do
        if pageName ~= name then page.Visible = false end
    end
    local newPage = pages[name]
    if newPage then
        newPage.Visible = true
        newPage.Position = UDim2.new(0, 0, 0, 20)
        TweenService:Create(newPage, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0, 0, 0, 0)
        }):Play()
    end
    activePage = name
    for _, child in ipairs(TabList:GetChildren()) do
        if child:IsA("TextButton") then
            if child.Name == name .. "Tab" then
                TweenService:Create(child, TweenInfo.new(0.25), { BackgroundColor3 = Theme.Accent, TextColor3 = Color3.fromRGB(255,255,255) }):Play()
            else
                TweenService:Create(child, TweenInfo.new(0.25), { BackgroundColor3 = Theme.Panel, TextColor3 = ThemeVars.SubText }):Play()
            end
        end
    end
end

local function CreateTabButton(name, label)
    local btn = Instance.new("TextButton")
    btn.Name = name .. "Tab"
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundColor3 = Theme.Panel
    btn.Text = "  " .. label
    btn.TextColor3 = ThemeVars.SubText
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = TabList
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function() SwitchTab(name) end)
    btn.MouseEnter:Connect(function()
        if activePage ~= name then TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundColor3 = Theme.PanelHover }):Play() end
    end)
    btn.MouseLeave:Connect(function()
        if activePage ~= name then TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundColor3 = Theme.Panel }):Play() end
    end)
    return btn
end

local function CreatePage(name, title)
    local page = Instance.new("Frame")
    page.Name = name .. "Page"
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = Content

    local header = Instance.new("TextLabel")
    header.Size = UDim2.new(1, 0, 0, 30)
    header.BackgroundTransparency = 1
    header.Text = title
    header.TextColor3 = ThemeVars.Text
    header.Font = Enum.Font.GothamBold
    header.TextSize = 17
    header.TextXAlignment = Enum.TextXAlignment.Left
    header.Parent = page

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, 0, 1, -40)
    scroll.Position = UDim2.new(0, 0, 0, 40)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = Theme.Accent
    scroll.ScrollBarImageTransparency = 0.4
    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.Parent = page

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = scroll

    pages[name] = page
    return scroll
end

local function CreateGroup(parent)
    local group = Instance.new("Frame")
    group.Size = UDim2.new(1, -6, 0, 0)
    group.AutomaticSize = Enum.AutomaticSize.Y
    group.BackgroundTransparency = 1
    group.Parent = parent
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 0)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = group
    return group
end

local function CreateSlider(parent, name, min, max, default, callback)
    local Container = Instance.new("Frame")
    Container.Size = UDim2.new(1, 0, 0, 50)
    Container.BackgroundColor3 = Theme.Panel
    Container.BorderSizePixel = 0
    Container.Parent = parent
    Instance.new("UICorner", Container).CornerRadius = UDim.new(0, 8)

    local ContainerGrad = Instance.new("UIGradient")
    ContainerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.Accent),
        ColorSequenceKeypoint.new(1, Theme.Panel),
    })
    ContainerGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.8),
        NumberSequenceKeypoint.new(1, 0.6),
    })
    ContainerGrad.Rotation = 0
    ContainerGrad.Parent = Container

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -70, 0, 20)
    Label.Position = UDim2.new(0, 14, 0, 6)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = ThemeVars.Text
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Container

    local ValueLabel = Instance.new("TextLabel")
    ValueLabel.Size = UDim2.new(0, 60, 0, 20)
    ValueLabel.Position = UDim2.new(1, -70, 0, 6)
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.Text = tostring(default)
    ValueLabel.TextColor3 = Theme.AccentLight
    ValueLabel.Font = Enum.Font.GothamBold
    ValueLabel.TextSize = 12
    ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
    ValueLabel.Parent = Container

    local BarBg = Instance.new("Frame")
    BarBg.Size = UDim2.new(1, -28, 0, 8)
    BarBg.Position = UDim2.new(0, 14, 1, -18)
    BarBg.BackgroundColor3 = ThemeVars.SliderBg
    BarBg.BorderSizePixel = 0
    BarBg.Parent = Container
    Instance.new("UICorner", BarBg).CornerRadius = UDim.new(1, 0)

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = Theme.Accent
    Fill.BorderSizePixel = 0
    Fill.Parent = BarBg
    Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)
    RegisterRainbow(Fill, "BackgroundColor3")

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 16, 0, 16)
    Knob.Position = UDim2.new((default - min) / (max - min), -8, 0.5, -8)
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.BorderSizePixel = 0
    Knob.ZIndex = 2
    Knob.Parent = BarBg
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

    local dragging = false

    local function UpdateFromX(mouseX)
        local rel = math.clamp((mouseX - BarBg.AbsolutePosition.X) / BarBg.AbsoluteSize.X, 0, 1)
        local value = math.floor(min + (max - min) * rel + 0.5)
        ValueLabel.Text = tostring(value)
        Fill.Size = UDim2.new(rel, 0, 1, 0)
        Knob.Position = UDim2.new(rel, -8, 0.5, -8)
        callback(value)
    end

    BarBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true MainFrame.Draggable = false UpdateFromX(input.Position.X)
        end
    end)
    Knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true MainFrame.Draggable = false UpdateFromX(input.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then UpdateFromX(input.Position.X) end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false MainFrame.Draggable = true
        end
    end)

    callback(default)
    return Container
end

local function CreateToggle(parent, name, default, callback, bindId, linkedSlider)
    local Container = Instance.new("Frame")
    Container.Size = UDim2.new(1, 0, 0, 38)
    Container.BackgroundColor3 = Theme.Panel
    Container.BorderSizePixel = 0
    Container.Parent = parent
    Instance.new("UICorner", Container).CornerRadius = UDim.new(0, 8)

    local ContainerGrad = Instance.new("UIGradient")
    ContainerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.Accent),
        ColorSequenceKeypoint.new(1, Theme.Panel),
    })
    ContainerGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.8),
        NumberSequenceKeypoint.new(1, 0.6),
    })
    ContainerGrad.Rotation = 0
    ContainerGrad.Parent = Container

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -150, 1, 0)
    Label.Position = UDim2.new(0, 14, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = ThemeVars.Text
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Container

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, 0, 1, 0)
    Button.BackgroundTransparency = 1
    Button.Text = ""
    Button.ZIndex = 1
    Button.Parent = Container

    local KeyBtn = Instance.new("TextButton")
    KeyBtn.Size = UDim2.new(0, 70, 0, 24)
    KeyBtn.Position = UDim2.new(1, -134, 0.5, -12)
    KeyBtn.BackgroundColor3 = ThemeVars.SliderBg
    KeyBtn.Text = "None"
    KeyBtn.TextColor3 = Theme.AccentLight
    KeyBtn.Font = Enum.Font.GothamBold
    KeyBtn.TextSize = 10
    KeyBtn.AutoButtonColor = false
    KeyBtn.ZIndex = 5
    KeyBtn.Parent = Container
    Instance.new("UICorner", KeyBtn).CornerRadius = UDim.new(0, 6)
    RegisterRainbow(KeyBtn, "TextColor3")

    local ToggleBg = Instance.new("Frame")
    ToggleBg.Size = UDim2.new(0, 40, 0, 22)
    ToggleBg.Position = UDim2.new(1, -54, 0.5, -11)
    ToggleBg.BackgroundColor3 = default and Theme.Accent or ThemeVars.ToggleOff
    ToggleBg.BorderSizePixel = 0
    ToggleBg.ZIndex = 5
    ToggleBg.Parent = Container
    Instance.new("UICorner", ToggleBg).CornerRadius = UDim.new(1, 0)

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 18, 0, 18)
    Knob.Position = default and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
    Knob.BackgroundColor3 = ThemeVars.Knob
    Knob.BorderSizePixel = 0
    Knob.ZIndex = 6
    Knob.Parent = ToggleBg
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

    local isOn = default

    local function Animate(state)
        local ti = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        if CurrentTheme == "Rainbow" then
            if state then
                RegisterRainbow(ToggleBg, "BackgroundColor3")
            else
                TweenService:Create(ToggleBg, ti, { BackgroundColor3 = ThemeVars.ToggleOff }):Play()
            end
        else
            TweenService:Create(ToggleBg, ti, { BackgroundColor3 = state and Theme.Accent or ThemeVars.ToggleOff }):Play()
        end
        TweenService:Create(Knob, ti, { Position = state and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9) }):Play()
        if linkedSlider then linkedSlider.Visible = state end
    end

    if default and CurrentTheme == "Rainbow" then
        RegisterRainbow(ToggleBg, "BackgroundColor3")
    end

    Button.MouseButton1Click:Connect(function()
        isOn = not isOn
        Animate(isOn)
        callback(isOn)
        SendNotify(name .. ": " .. (isOn and "ON" or "OFF"), isOn and Theme.Accent or Color3.fromRGB(120, 60, 60), isOn and "✅" or "❌")
    end)

    local listening = false
    KeyBtn.MouseButton1Click:Connect(function() listening = true KeyBtn.Text = "..." KeyBtn.TextColor3 = Theme.Accent end)
    UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if listening then
            if input.UserInputType == Enum.UserInputType.Keyboard then
                Binds[bindId] = { Key = input.KeyCode, Action = function()
                    isOn = not isOn Animate(isOn) callback(isOn)
                    SendNotify(name .. ": " .. (isOn and "ON" or "OFF"), isOn and Theme.Accent or Color3.fromRGB(120, 60, 60), isOn and "✅" or "❌")
                end }
                KeyBtn.Text = input.KeyCode.Name
                KeyBtn.TextColor3 = Theme.AccentLight
                listening = false
            end
        end
    end)

    return Container
end

local function CreateColorPicker(parent, label, key, onUpdate)
    local Container = Instance.new("Frame")
    Container.Size = UDim2.new(1, -6, 0, 120)
    Container.BackgroundColor3 = Theme.Panel
    Container.BorderSizePixel = 0
    Container.Parent = parent
    Instance.new("UICorner", Container).CornerRadius = UDim.new(0, 8)

    local ContainerGrad = Instance.new("UIGradient")
    ContainerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.Accent),
        ColorSequenceKeypoint.new(1, Theme.Panel),
    })
    ContainerGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.8),
        NumberSequenceKeypoint.new(1, 0.6),
    })
    ContainerGrad.Rotation = 0
    ContainerGrad.Parent = Container

    local Header = Instance.new("TextLabel")
    Header.Size = UDim2.new(1, -60, 0, 22)
    Header.Position = UDim2.new(0, 14, 0, 6)
    Header.BackgroundTransparency = 1
    Header.Text = label
    Header.TextColor3 = ThemeVars.Text
    Header.Font = Enum.Font.GothamBold
    Header.TextSize = 12
    Header.TextXAlignment = Enum.TextXAlignment.Left
    Header.Parent = Container

    local Preview = Instance.new("Frame")
    Preview.Size = UDim2.new(0, 40, 0, 22)
    Preview.Position = UDim2.new(1, -54, 0, 6)
    Preview.BackgroundColor3 = ESPColors[key]
    Preview.BorderSizePixel = 0
    Preview.Parent = Container
    Instance.new("UICorner", Preview).CornerRadius = UDim.new(0, 6)

    local function MakeRow(rowLabel, colorType, y, initial, callback)
        local L = Instance.new("TextLabel")
        L.Size = UDim2.new(0, 20, 0, 20)
        L.Position = UDim2.new(0, 14, 0, y)
        L.BackgroundTransparency = 1
        L.Text = rowLabel
        L.TextColor3 = colorType
        L.Font = Enum.Font.GothamBold
        L.TextSize = 12
        L.Parent = Container

        local BarBg = Instance.new("Frame")
        BarBg.Size = UDim2.new(1, -50, 0, 6)
        BarBg.Position = UDim2.new(0, 40, 0, y + 7)
        BarBg.BackgroundColor3 = ThemeVars.SliderBg
        BarBg.BorderSizePixel = 0
        BarBg.Parent = Container
        Instance.new("UICorner", BarBg).CornerRadius = UDim.new(1, 0)

        local Fill = Instance.new("Frame")
        Fill.Size = UDim2.new(initial, 0, 1, 0)
        Fill.BackgroundColor3 = colorType
        Fill.BorderSizePixel = 0
        Fill.Parent = BarBg
        Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)

        local Knob = Instance.new("Frame")
        Knob.Size = UDim2.new(0, 12, 0, 12)
        Knob.Position = UDim2.new(initial, -6, 0.5, -6)
        Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Knob.BorderSizePixel = 0
        Knob.ZIndex = 2
        Knob.Parent = BarBg
        Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

        local dragging = false
        local function UpdateFromX(mouseX)
            local rel = math.clamp((mouseX - BarBg.AbsolutePosition.X) / BarBg.AbsoluteSize.X, 0, 1)
            Fill.Size = UDim2.new(rel, 0, 1, 0)
            Knob.Position = UDim2.new(rel, -6, 0.5, -6)
            callback(rel)
        end

        BarBg.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true MainFrame.Draggable = false UpdateFromX(input.Position.X)
            end
        end)
        Knob.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true MainFrame.Draggable = false UpdateFromX(input.Position.X)
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then UpdateFromX(input.Position.X) end
        end)
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = false MainFrame.Draggable = true
            end
        end)
    end

    local function UpdateColor()
        Preview.BackgroundColor3 = ESPColors[key]
        if onUpdate then onUpdate(ESPColors[key]) end
        SaveColors()
    end

    MakeRow("R", Color3.fromRGB(255,60,60), 36, ESPColors[key].R, function(v) ESPColors[key] = Color3.new(v, ESPColors[key].G, ESPColors[key].B) UpdateColor() end)
    MakeRow("G", Color3.fromRGB(60,255,60), 66, ESPColors[key].G, function(v) ESPColors[key] = Color3.new(ESPColors[key].R, v, ESPColors[key].B) UpdateColor() end)
    MakeRow("B", Color3.fromRGB(60,120,255), 96, ESPColors[key].B, function(v) ESPColors[key] = Color3.new(ESPColors[key].R, ESPColors[key].G, v) UpdateColor() end)
end

local TrailActive = false
local TrailInstance = nil
local TrailAttachments = {}

local function CreateTrail()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    if TrailInstance then TrailInstance:Destroy() TrailInstance = nil end
    for _, att in pairs(TrailAttachments) do if att then att:Destroy() end end
    TrailAttachments = {}
    
    local att0 = Instance.new("Attachment")
    att0.Name = "TrailAtt0"
    att0.Position = Vector3.new(0, 1, 0)
    att0.Parent = hrp
    
    local att1 = Instance.new("Attachment")
    att1.Name = "TrailAtt1"
    att1.Position = Vector3.new(0, -1, 0)
    att1.Parent = hrp
    
    TrailAttachments = {att0, att1}
    
    local trail = Instance.new("Trail")
    trail.Name = "LilTrail"
    trail.Attachment0 = att0
    trail.Attachment1 = att1
    trail.Lifetime = 1
    trail.MinLength = 0.1
    trail.FaceCamera = true
    trail.LightEmission = 1
    trail.LightInfluence = 0
    trail.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(1, 1),
    })
    trail.WidthScale = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0),
    })
    trail.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.Accent),
        ColorSequenceKeypoint.new(1, Theme.AccentLight),
    })
    trail.Parent = hrp
    TrailInstance = trail
end

local function ToggleTrail(state)
    TrailActive = state
    if state then
        CreateTrail()
    else
        if TrailInstance then TrailInstance:Destroy() TrailInstance = nil end
        for _, att in pairs(TrailAttachments) do if att then att:Destroy() end end
        TrailAttachments = {}
    end
end

CreateTabButton("Home", "Home")
CreateTabButton("ESP", "ESP")
CreateTabButton("Misc", "Misc")
CreateTabButton("Settings", "Settings")

local homePage = CreatePage("Home", "Home")
local espPage = CreatePage("ESP", "ESP Settings")
local miscPage = CreatePage("Misc", "Misc")
local settingsPage = CreatePage("Settings", "Settings")

local ESP_Items, ESP_Entities, ESP_Doors, ESP_Chests, ESP_Golds = {}, {}, {}, {}, {}
local ESP_EntityChams = {}
local ESP_Billboards = {}

local itemESPDescConn = nil
local goldESPDescConn = nil
local entityESPDescConn = nil
local doorESPDescConn = nil
local chestESPDescConn = nil

local function CreateHighlight(target, color, label)
    if not target or target:FindFirstChild("ScriptESP") then return end
    local hl = Instance.new("Highlight")
    hl.Name = "ScriptESP"
    hl.FillColor = color
    hl.FillTransparency = Settings.ESPFill
    hl.OutlineColor = color
    hl.OutlineTransparency = Settings.ESPOutline
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Adornee = target
    hl.Parent = target

    local bb = Instance.new("BillboardGui")
    bb.Name = "ScriptESPLabel"
    bb.Size = UDim2.new(0, 150, 0, 26)
    bb.StudsOffset = Vector3.new(0, 3, 0)
    bb.AlwaysOnTop = true
    bb.Adornee = target
    bb.Parent = target
    ESP_Billboards[bb] = true

    local txt = Instance.new("TextLabel")
    txt.Name = "LabelText"
    txt.Size = UDim2.new(1, 0, 1, 0)
    txt.BackgroundTransparency = 1
    txt.TextColor3 = color
    txt.TextStrokeTransparency = 0.5
    txt.Font = Enum.Font.GothamBold
    txt.TextSize = 11
    txt.Text = label or target.Name
    txt.Visible = Settings.ESPShowNames
    txt.Parent = bb
    return hl
end

local function RemoveESP(t)
    if t then
        local h = t:FindFirstChild("ScriptESP"); if h then h:Destroy() end
        local b = t:FindFirstChild("ScriptESPLabel")
        if b then
            ESP_Billboards[b] = nil
            b:Destroy()
        end
    end
end

local function ClearTable(tbl)
    for obj, _ in pairs(tbl) do RemoveESP(obj) end
    for k in pairs(tbl) do tbl[k] = nil end
end

local function UpdateESPColors()
    local function refresh(tbl, color)
        for obj, _ in pairs(tbl) do
            if obj and obj.Parent then
                local hl = obj:FindFirstChild("ScriptESP")
                if hl then
                    hl.FillColor = color
                    hl.OutlineColor = color
                end
                local bb = obj:FindFirstChild("ScriptESPLabel")
                if bb and bb:FindFirstChild("LabelText") then
                    bb.LabelText.TextColor3 = color
                end
            else
                tbl[obj] = nil
            end
        end
    end
    refresh(ESP_Items,    ESPColors.Item)
    refresh(ESP_Entities, ESPColors.Entity)
    refresh(ESP_Doors,    ESPColors.Door)
    refresh(ESP_Chests,   ESPColors.Chest)
    refresh(ESP_Golds,    ESPColors.Gold)
    for obj, chams in pairs(ESP_EntityChams) do
        if obj and obj.Parent and chams and chams.Parent then
            chams.FillColor = ESPColors.Entity
            chams.OutlineColor = ESPColors.Entity
        else
            ESP_EntityChams[obj] = nil
        end
    end
end

local function RefreshNameVisibility()
    local function refresh(tbl)
        for _, obj in pairs(tbl) do
            local bb = obj and obj:FindFirstChild("ScriptESPLabel")
            if bb and bb:FindFirstChild("LabelText") then
                bb.LabelText.Visible = Settings.ESPShowNames
            end
        end
    end
    refresh(ESP_Items)
    refresh(ESP_Entities)
    refresh(ESP_Doors)
    refresh(ESP_Chests)
    refresh(ESP_Golds)
end

local function IsExcluded(name)
    local lower = name:lower()
    return lower:find("holder") or lower:find("rack") or lower:find("frame")
        or lower:find("wall") or lower:find("garden") or lower:find("ceiling")
        or lower:find("window") or lower:find("lamp") or lower:find("decor")
        or lower:find("candle") or lower:find("medium")
        or lower:find("book") or lower:find("shelf")
        or lower:find("plant") or lower:find("rug")
        or lower:find("painting") or lower:find("picture")
        or lower:find("clock") or lower:find("vase")
        or lower:find("cobweb") or lower:find("web")
end

local itemKeywords = { "key","skeleton","lockpick","shears","multitool","lighter","flashlight","shakelight","straplight","glowstick","bulb","moonlight","vitamins","bandage","starlight","crucifix","alarm","laser","battery","gold","coin","smoothie" }
local entityKeywords = { "rush","ambush","seek","screech","eyes","halt","figure","glitch","hide","jack","timothy","dupe","shadow" }

local function IsItem(name)
    local lower = name:lower()
    if lower == "goldpile" or lower:find("goldpile") then return false end
    if lower:find("candle") or lower:find("medium")
        or lower:find("book") or lower:find("shelf")
        or lower:find("plant") or lower:find("rug")
        or lower:find("painting") or lower:find("picture")
        or lower:find("clock") or lower:find("vase")
        or lower:find("cobweb") or lower:find("web")
        or lower:find("holder") or lower:find("rack")
        or lower:find("frame") or lower:find("wall")
        or lower:find("garden") or lower:find("ceiling")
        or lower:find("window") or lower:find("lamp")
        or lower:find("decor") then
        return false
    end
    for _, kw in ipairs(itemKeywords) do 
        if lower:find(kw) then return true end 
    end
    return false
end

local function IsGold(name)
    local lower = name:lower()
    return lower == "goldpile" or lower:find("goldpile")
end

local function IsEntity(name)
    local lower = name:lower()
    for _, kw in ipairs(entityKeywords) do
        if lower == kw or lower:find("^" .. kw) or lower:find("_" .. kw) or lower:find(kw .. "_") then return true end
    end
    return false
end

local ItemESPState, EntityESPState, DoorESPState, ChestESPState = false, false, false, false
local GoldESPState = false
local EntityChamsState = false
local EntityNotifierState, SpeedHackState = false, false
local FOVState = false
local NoClipState, FullbrightState = false, false

local function ToggleItemESP(state)
    ItemESPState = state
    if state then
        for _, item in ipairs(workspace:GetDescendants()) do
            if (item:IsA("Model") or item:IsA("Part")) and IsItem(item.Name) and not IsExcluded(item.Name) then
                if item:IsA("Part") then
                    ESP_Items[item] = CreateHighlight(item, ESPColors.Item, item.Name)
                else
                    local part = item.PrimaryPart
                    if not part then
                        for _, p in ipairs(item:GetChildren()) do
                            if p:IsA("BasePart") then part = p break end
                        end
                    end
                    if part then
                        ESP_Items[part] = CreateHighlight(part, ESPColors.Item, item.Name)
                    end
                end
            end
        end
        if itemESPDescConn then itemESPDescConn:Disconnect() end
        itemESPDescConn = workspace.DescendantAdded:Connect(function(d)
            if not ItemESPState then return end
            if (d:IsA("Model") or d:IsA("Part")) and IsItem(d.Name) and not IsExcluded(d.Name) then
                if d:IsA("Part") then
                    ESP_Items[d] = CreateHighlight(d, ESPColors.Item, d.Name)
                else
                    local part = d.PrimaryPart
                    if not part then
                        for _, p in ipairs(d:GetChildren()) do
                            if p:IsA("BasePart") then part = p break end
                        end
                    end
                    if part then
                        ESP_Items[part] = CreateHighlight(part, ESPColors.Item, d.Name)
                    end
                end
            end
        end)
    else
        if itemESPDescConn then itemESPDescConn:Disconnect() itemESPDescConn = nil end
        ClearTable(ESP_Items)
    end
end

local function ToggleGoldESP(state)
    GoldESPState = state
    if state then
        for _, g in ipairs(workspace:GetDescendants()) do
            if g:IsA("Model") and IsGold(g.Name) then
                local part = g.PrimaryPart
                if not part then
                    for _, p in ipairs(g:GetChildren()) do
                        if p:IsA("BasePart") then part = p break end
                    end
                end
                if part then
                    ESP_Golds[part] = CreateHighlight(part, ESPColors.Gold, "Gold")
                end
            end
        end
        if goldESPDescConn then goldESPDescConn:Disconnect() end
        goldESPDescConn = workspace.DescendantAdded:Connect(function(d)
            if not GoldESPState then return end
            if d:IsA("Model") and IsGold(d.Name) then
                local part = d.PrimaryPart
                if not part then
                    for _, p in ipairs(d:GetChildren()) do
                        if p:IsA("BasePart") then part = p break end
                    end
                end
                if part then
                    ESP_Golds[part] = CreateHighlight(part, ESPColors.Gold, "Gold")
                end
            end
        end)
    else
        if goldESPDescConn then goldESPDescConn:Disconnect() goldESPDescConn = nil end
        ClearTable(ESP_Golds)
    end
end

local function ToggleEntityESP(state)
    EntityESPState = state
    if state then
        for _, e in ipairs(workspace:GetDescendants()) do
            if e:IsA("Model") and IsEntity(e.Name) and not IsExcluded(e.Name) then
                ESP_Entities[e] = CreateHighlight(e, ESPColors.Entity, e.Name)
            end
        end
        if entityESPDescConn then entityESPDescConn:Disconnect() end
        entityESPDescConn = workspace.DescendantAdded:Connect(function(d)
            if not EntityESPState then return end
            if d:IsA("Model") and IsEntity(d.Name) and not IsExcluded(d.Name) then
                ESP_Entities[d] = CreateHighlight(d, ESPColors.Entity, d.Name)
            end
        end)
    else
        if entityESPDescConn then entityESPDescConn:Disconnect() entityESPDescConn = nil end
        ClearTable(ESP_Entities)
    end
end

local doorOriginalPos = {}

local function ToggleDoorESP(state)
    DoorESPState = state
    if state then
        doorOriginalPos = {}
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("Model") and d.Name == "Door" then
                doorOriginalPos[d] = d:GetPivot()
                ESP_Doors[d] = CreateHighlight(d, ESPColors.Door, "Door")
            end
        end
        if doorESPDescConn then doorESPDescConn:Disconnect() end
        doorESPDescConn = workspace.DescendantAdded:Connect(function(d)
            if not DoorESPState then return end
            if d:IsA("Model") and d.Name == "Door" then
                doorOriginalPos[d] = d:GetPivot()
                ESP_Doors[d] = CreateHighlight(d, ESPColors.Door, "Door")
            end
        end)
        task.spawn(function()
            while DoorESPState do
                for door, _ in pairs(ESP_Doors) do
                    if door and door.Parent then
                        local curPivot = door:GetPivot()
                        local origPivot = doorOriginalPos[door]
                        if origPivot then
                            local moved = (curPivot.Position - origPivot.Position).Magnitude
                            local rotated = (curPivot.LookVector - origPivot.LookVector).Magnitude
                            if moved > 0.5 or rotated > 0.1 then
                                RemoveESP(door)
                                ESP_Doors[door] = nil
                                doorOriginalPos[door] = nil
                            end
                        end
                    else
                        ESP_Doors[door] = nil
                        doorOriginalPos[door] = nil
                    end
                end
                task.wait(0.5)
            end
        end)
    else
        if doorESPDescConn then doorESPDescConn:Disconnect() doorESPDescConn = nil end
        ClearTable(ESP_Doors)
        doorOriginalPos = {}
    end
end

local function ToggleChestESP(state)
    ChestESPState = state
    if state then
        for _, c in ipairs(workspace:GetDescendants()) do
            if c:IsA("Model") and c.Name:lower():find("chest") then ESP_Chests[c] = CreateHighlight(c, ESPColors.Chest, "Chest") end
        end
        if chestESPDescConn then chestESPDescConn:Disconnect() end
        chestESPDescConn = workspace.DescendantAdded:Connect(function(d)
            if not ChestESPState then return end
            if d:IsA("Model") and d.Name:lower():find("chest") then 
                ESP_Chests[d] = CreateHighlight(d, ESPColors.Chest, "Chest") 
            end
        end)
    else
        if chestESPDescConn then chestESPDescConn:Disconnect() chestESPDescConn = nil end
        ClearTable(ESP_Chests)
    end
end

local entityChamsConnection = nil

local function ToggleEntityChams(state)
    EntityChamsState = state
    if state then
        for _, e in ipairs(workspace:GetDescendants()) do
            if e:IsA("Model") and IsEntity(e.Name) and not IsExcluded(e.Name) then
                if not e:FindFirstChild("ScriptChams") then
                    local hl = Instance.new("Highlight")
                    hl.Name = "ScriptChams"
                    hl.FillColor = ESPColors.Entity
                    hl.FillTransparency = Settings.ChamsFill
                    hl.OutlineColor = ESPColors.Entity
                    hl.OutlineTransparency = 0
                    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    hl.Adornee = e
                    hl.Parent = e
                    ESP_EntityChams[e] = hl
                end
            end
        end
        if entityChamsConnection then entityChamsConnection:Disconnect() end
        entityChamsConnection = workspace.DescendantAdded:Connect(function(d)
            if EntityChamsState and d:IsA("Model") and IsEntity(d.Name) and not IsExcluded(d.Name) then
                if not d:FindFirstChild("ScriptChams") then
                    local hl = Instance.new("Highlight")
                    hl.Name = "ScriptChams"
                    hl.FillColor = ESPColors.Entity
                    hl.FillTransparency = Settings.ChamsFill
                    hl.OutlineColor = ESPColors.Entity
                    hl.OutlineTransparency = 0
                    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    hl.Adornee = d
                    hl.Parent = d
                    ESP_EntityChams[d] = hl
                end
            end
        end)
    else
        if entityChamsConnection then entityChamsConnection:Disconnect() entityChamsConnection = nil end
        for obj, chams in pairs(ESP_EntityChams) do
            if chams then chams:Destroy() end
        end
        ESP_EntityChams = {}
    end
end

local notifierCooldown = {}
local notifierConn = nil

local ENTITY_DISPLAY = {
    rush    = "Rush",
    ambush  = "Ambush",
    screech = "Screech",
    eyes    = "Eyes",
}

local ENTITY_THEME_COLORS = {
    Amethyst = { rush = Color3.fromRGB(170, 100, 255), ambush = Color3.fromRGB(200, 150, 255), screech = Color3.fromRGB(120, 70, 200), eyes = Color3.fromRGB(220, 180, 255) },
    Aqua = { rush = Color3.fromRGB(0, 220, 220), ambush = Color3.fromRGB(120, 255, 255), screech = Color3.fromRGB(0, 140, 140), eyes = Color3.fromRGB(180, 255, 255) },
    Lava = { rush = Color3.fromRGB(255, 90, 0), ambush = Color3.fromRGB(255, 160, 80), screech = Color3.fromRGB(180, 50, 0), eyes = Color3.fromRGB(255, 200, 100) },
    Neon = { rush = Color3.fromRGB(0, 255, 130), ambush = Color3.fromRGB(120, 255, 180), screech = Color3.fromRGB(0, 160, 80), eyes = Color3.fromRGB(180, 255, 220) },
    Blood = { rush = Color3.fromRGB(255, 40, 60), ambush = Color3.fromRGB(255, 90, 100), screech = Color3.fromRGB(140, 10, 20), eyes = Color3.fromRGB(255, 150, 150) },
    Matrix = { rush = Color3.fromRGB(0, 255, 0), ambush = Color3.fromRGB(100, 255, 100), screech = Color3.fromRGB(0, 150, 0), eyes = Color3.fromRGB(180, 255, 180) },
    Rose = { rush = Color3.fromRGB(255, 100, 180), ambush = Color3.fromRGB(255, 170, 220), screech = Color3.fromRGB(180, 50, 120), eyes = Color3.fromRGB(255, 210, 240) },
    Gold = { rush = Color3.fromRGB(255, 200, 40), ambush = Color3.fromRGB(255, 230, 130), screech = Color3.fromRGB(180, 130, 20), eyes = Color3.fromRGB(255, 245, 200) },
    Ice = { rush = Color3.fromRGB(90, 180, 255), ambush = Color3.fromRGB(160, 220, 255), screech = Color3.fromRGB(50, 110, 180), eyes = Color3.fromRGB(210, 240, 255) },
    Rainbow = { rush = Color3.fromRGB(255, 100, 100), ambush = Color3.fromRGB(255, 200, 100), screech = Color3.fromRGB(150, 100, 255), eyes = Color3.fromRGB(255, 150, 255) },
}

local function GetEntityColor(kw)
    local themeColors = ENTITY_THEME_COLORS[CurrentTheme] or ENTITY_THEME_COLORS.Amethyst
    return themeColors[kw] or Themes[CurrentTheme].Accent
end

local function DetectEntityName(name)
    local lower = name:lower()
    for kw, display in pairs(ENTITY_DISPLAY) do
        if lower == kw
            or lower:find("^" .. kw .. "_")
            or lower:find("_" .. kw .. "$")
            or lower:find("_" .. kw .. "_") then
            return kw, display
        end
    end
    return nil
end

local function ToggleEntityNotifier(state)
    EntityNotifierState = state
    if state then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") then
                local kw, display = DetectEntityName(obj.Name)
                if kw then
                    local now = tick()
                    if not notifierCooldown[kw] or (now - notifierCooldown[kw]) > 3 then
                        notifierCooldown[kw] = now
                        SendWarning("!! " .. display .. " spawned!", GetEntityColor(kw))
                    end
                end
            end
        end

        if notifierConn then notifierConn:Disconnect() end
        notifierConn = workspace.DescendantAdded:Connect(function(obj)
            if not EntityNotifierState then return end
            if not obj:IsA("Model") then return end
            local kw, display = DetectEntityName(obj.Name)
            if not kw then return end
            local now = tick()
            if notifierCooldown[kw] and (now - notifierCooldown[kw]) < 3 then return end
            notifierCooldown[kw] = now
            SendWarning("!! " .. display .. " spawned!", GetEntityColor(kw))
        end)
    else
        if notifierConn then notifierConn:Disconnect() notifierConn = nil end
        notifierCooldown = {}
    end
end

local speedConnection = nil
local function ToggleSpeedHack(state)
    SpeedHackState = state
    local function apply()
        local ch = LocalPlayer.Character
        if not ch then return end
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = Settings.SpeedValue end
    end
    if state then
        apply()
        if speedConnection then speedConnection:Disconnect() end
        speedConnection = RunService.Heartbeat:Connect(function()
            if not SpeedHackState then return end
            local ch = LocalPlayer.Character
            if not ch then return end
            local hum = ch:FindFirstChildOfClass("Humanoid")
            if hum and hum.WalkSpeed ~= Settings.SpeedValue then hum.WalkSpeed = Settings.SpeedValue end
        end)
    else
        if speedConnection then speedConnection:Disconnect() speedConnection = nil end
        local ch = LocalPlayer.Character
        if ch then
            local hum = ch:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end
    end
end

local fovConnection = nil
local function ToggleFOV(state)
    FOVState = state
    if state then
        Camera.FieldOfView = Settings.FOV
        if fovConnection then fovConnection:Disconnect() end
        fovConnection = RunService.RenderStepped:Connect(function()
            if not FOVState then return end
            if Camera.FieldOfView ~= Settings.FOV then Camera.FieldOfView = Settings.FOV end
        end)
    else
        if fovConnection then fovConnection:Disconnect() fovConnection = nil end
        Camera.FieldOfView = 70
    end
end

local noclipConnection = nil
local noclipOriginal = {}
local function ToggleNoClip(state)
    NoClipState = state
    if state then
        noclipOriginal = {}
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then noclipOriginal[part] = part.CanCollide end
            end
        end
        if noclipConnection then noclipConnection:Disconnect() end
        noclipConnection = RunService.Stepped:Connect(function()
            if not NoClipState then return end
            local c = LocalPlayer.Character
            if c then
                for _, part in ipairs(c:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
        end)
    else
        if noclipConnection then noclipConnection:Disconnect() noclipConnection = nil end
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    if noclipOriginal[part] ~= nil then part.CanCollide = noclipOriginal[part] else part.CanCollide = true end
                end
            end
        end
        noclipOriginal = {}
    end
end

local function ToggleFullbright(state)
    FullbrightState = state
    if state then
        Lighting.Brightness = 3
        Lighting.ClockTime = 12
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
        Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
        Lighting.Ambient = Color3.fromRGB(200, 200, 200)
    else
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = true
        Lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
        Lighting.Ambient = Color3.fromRGB(70, 70, 70)
    end
end

local speedGroup = CreateGroup(homePage)
local speedValueSlider = CreateSlider(speedGroup, "Speed Value", 16, 250, 100, function(v)
    Settings.SpeedValue = v
    if SpeedHackState then
        local ch = LocalPlayer.Character
        if ch then
            local hum = ch:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = v end
        end
    end
end)
speedValueSlider.Visible = false
speedValueSlider.LayoutOrder = 2
local speedToggle = CreateToggle(speedGroup, "Speed Hack", false, ToggleSpeedHack, "SpeedHack", speedValueSlider)
speedToggle.LayoutOrder = 1

CreateToggle(espPage, "Item ESP", false, ToggleItemESP, "ItemESP")
CreateToggle(espPage, "Gold ESP", false, ToggleGoldESP, "GoldESP")
CreateToggle(espPage, "Entity ESP", false, ToggleEntityESP, "EntityESP")
CreateToggle(espPage, "Door ESP", false, ToggleDoorESP, "DoorESP")
CreateToggle(espPage, "Chest ESP", false, ToggleChestESP, "ChestESP")
CreateToggle(espPage, "Entity Chams", false, ToggleEntityChams, "EntityChams")
CreateToggle(espPage, "Entity Warning", false, ToggleEntityNotifier, "EntityNotifier")

local fovGroup = CreateGroup(miscPage)
local fovSlider = CreateSlider(fovGroup, "FOV Value", 30, 120, 70, function(v)
    Settings.FOV = v
    if FOVState then Camera.FieldOfView = v end
end)
fovSlider.Visible = false
fovSlider.LayoutOrder = 2
local fovToggle = CreateToggle(fovGroup, "FOV", false, ToggleFOV, "FOV", fovSlider)
fovToggle.LayoutOrder = 1

CreateToggle(miscPage, "Fullbright", false, ToggleFullbright, "Fullbright")
CreateToggle(miscPage, "NoClip", false, ToggleNoClip, "NoClip")
CreateToggle(miscPage, "Player Trail", false, ToggleTrail, "Trail")

CreateColorPicker(settingsPage, "Item ESP Color", "Item", UpdateESPColors)
CreateColorPicker(settingsPage, "Gold ESP Color", "Gold", UpdateESPColors)
CreateColorPicker(settingsPage, "Entity ESP Color", "Entity", UpdateESPColors)
CreateColorPicker(settingsPage, "Door ESP Color", "Door", UpdateESPColors)
CreateColorPicker(settingsPage, "Chest ESP Color", "Chest", UpdateESPColors)

local function RefreshAllESP()
    local function refresh(tbl)
        for _, obj in pairs(tbl) do
            local hl = obj and obj:FindFirstChild("ScriptESP")
            if hl then hl.FillTransparency = Settings.ESPFill hl.OutlineTransparency = Settings.ESPOutline end
        end
    end
    refresh(ESP_Items)
    refresh(ESP_Golds)
    refresh(ESP_Entities)
    refresh(ESP_Doors)
    refresh(ESP_Chests)
    for _, chams in pairs(ESP_EntityChams) do
        if chams and chams.Parent then chams.FillTransparency = Settings.ChamsFill end
    end
end

CreateSlider(settingsPage, "ESP Fill Transparency", 0, 100, math.floor(Settings.ESPFill * 100), function(v)
    Settings.ESPFill = v / 100
    SaveTransparency()
    RefreshAllESP()
end)

CreateSlider(settingsPage, "ESP Outline Transparency", 0, 100, math.floor(Settings.ESPOutline * 100), function(v)
    Settings.ESPOutline = v / 100
    SaveTransparency()
    RefreshAllESP()
end)

CreateSlider(settingsPage, "Chams Fill Transparency", 0, 100, math.floor(Settings.ChamsFill * 100), function(v)
    Settings.ChamsFill = v / 100
    SaveTransparency()
    RefreshAllESP()
end)

CreateToggle(settingsPage, "Item ESP Names", Settings.ESPShowNames, function(state)
    Settings.ESPShowNames = state
    SaveTransparency()
    RefreshNameVisibility()
end, "ESPShowNames")

local themeDropdown = Instance.new("Frame")
themeDropdown.Size = UDim2.new(1, -6, 0, 240)
themeDropdown.BackgroundColor3 = Theme.Panel
themeDropdown.BorderSizePixel = 0
themeDropdown.Parent = settingsPage
Instance.new("UICorner", themeDropdown).CornerRadius = UDim.new(0, 8)

local themeGrad = Instance.new("UIGradient")
themeGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Theme.Accent),
    ColorSequenceKeypoint.new(1, Theme.Panel),
})
themeGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.8),
    NumberSequenceKeypoint.new(1, 0.6),
})
themeGrad.Rotation = 0
themeGrad.Parent = themeDropdown

local tdl = Instance.new("TextLabel")
tdl.Size = UDim2.new(1, -20, 0, 24)
tdl.Position = UDim2.new(0, 14, 0, 6)
tdl.BackgroundTransparency = 1
tdl.Text = "UI Theme"
tdl.TextColor3 = ThemeVars.Text
tdl.Font = Enum.Font.GothamBold
tdl.TextSize = 12
tdl.TextXAlignment = Enum.TextXAlignment.Left
tdl.Parent = themeDropdown

local themeList = Instance.new("Frame")
themeList.Size = UDim2.new(1, -20, 1, -40)
themeList.Position = UDim2.new(0, 10, 0, 36)
themeList.BackgroundTransparency = 1
themeList.Parent = themeDropdown

local themeLayout = Instance.new("UIListLayout")
themeLayout.Padding = UDim.new(0, 2)
themeLayout.SortOrder = Enum.SortOrder.LayoutOrder
themeLayout.Parent = themeList

for themeKey, themeData in pairs(Themes) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 18)
    btn.BackgroundColor3 = themeData.Accent
    btn.Text = "  " .. themeData.Name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = themeList
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    btn.MouseButton1Click:Connect(function()
        CurrentTheme = themeKey
        SaveTheme()
        SendNotify("Applying " .. themeKey .. "...", Theme.Accent, "🎨")
        task.wait(0.3)
        if ScreenGui then ScreenGui:Destroy() end
        if NotifyGui then NotifyGui:Destroy() end
        if WatermarkGui then WatermarkGui:Destroy() end
        pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/MIDDAG229/Doors-script/refs/heads/main/script.lua"))()
        end)
    end)
end

CreateSlider(settingsPage, "UI Scale", 50, 150, 100, function(v)
    local s = v / 100
    MainFrame.Size = UDim2.new(0, 620 * s, 0, 460 * s)
end)

local KillBtn = Instance.new("TextButton")
KillBtn.Size = UDim2.new(1, -6, 0, 40)
KillBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 40)
KillBtn.Text = "X  SHUT DOWN"
KillBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
KillBtn.Font = Enum.Font.GothamBold
KillBtn.TextSize = 13
KillBtn.AutoButtonColor = false
KillBtn.Parent = settingsPage
Instance.new("UICorner", KillBtn).CornerRadius = UDim.new(0, 8)

local globalBindsConn = UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    for id, bind in pairs(Binds) do
        if bind.Key and input.KeyCode == bind.Key then bind.Action() end
    end
end)

local menuToggleConn = UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        uiVisible = not uiVisible
        if uiVisible then
            MainFrame.Visible = true
            MainFrame.Size = UDim2.new(0, 620, 0, 0)
            TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 620, 0, 460)
            }):Play()
        else
            local tween = TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = UDim2.new(0, 620, 0, 0)
            })
            tween:Play()
            tween.Completed:Connect(function() MainFrame.Visible = false end)
        end
    end
end)

local function FullShutdown()
    if speedConnection then speedConnection:Disconnect() end
    if fovConnection then fovConnection:Disconnect() end
    if noclipConnection then noclipConnection:Disconnect() end
    if entityChamsConnection then entityChamsConnection:Disconnect() end
    if notifierConn then notifierConn:Disconnect() end
    if globalBindsConn then globalBindsConn:Disconnect() end
    if menuToggleConn then menuToggleConn:Disconnect() end
    if itemESPDescConn then itemESPDescConn:Disconnect() end
    if goldESPDescConn then goldESPDescConn:Disconnect() end
    if entityESPDescConn then entityESPDescConn:Disconnect() end
    if doorESPDescConn then doorESPDescConn:Disconnect() end
    if chestESPDescConn then chestESPDescConn:Disconnect() end

    for id, _ in pairs(Binds) do Binds[id] = nil end

    if TrailInstance then TrailInstance:Destroy() end
    for _, att in pairs(TrailAttachments) do if att then att:Destroy() end end

    ItemESPState = false
    GoldESPState = false
    EntityESPState = false
    DoorESPState = false
    ChestESPState = false
    EntityChamsState = false
    EntityNotifierState = false
    SpeedHackState = false
    FOVState = false
    NoClipState = false
    FullbrightState = false

    ClearTable(ESP_Items)
    ClearTable(ESP_Golds)
    ClearTable(ESP_Entities)
    ClearTable(ESP_Doors)
    ClearTable(ESP_Chests)

    for obj, chams in pairs(ESP_EntityChams) do if chams then chams:Destroy() end end
    ESP_EntityChams = {}

    Lighting.Brightness = 2
    Lighting.ClockTime = 14
    Lighting.GlobalShadows = true
    Lighting.FogEnd = 100000
    Lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
    Lighting.Ambient = Color3.fromRGB(70, 70, 70)

    local ch = LocalPlayer.Character
    if ch then
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name == "ScriptESP" or obj.Name == "ScriptESPLabel" or obj.Name == "ScriptChams" then
            obj:Destroy()
        end
    end

    if ScreenGui then ScreenGui:Destroy() end
    if NotifyGui then NotifyGui:Destroy() end
    if WatermarkGui then WatermarkGui:Destroy() end

    print("[LIL CHEAT V 1.5.6] Script unloaded.")
end

KillBtn.MouseButton1Click:Connect(function()
    KillBtn.Text = "Shutting down..."
    KillBtn.BackgroundColor3 = Color3.fromRGB(120, 20, 30)
    task.wait(0.3)
    FullShutdown()
end)

KillBtn.MouseEnter:Connect(function()
    TweenService:Create(KillBtn, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(255, 50, 60) }):Play()
end)
KillBtn.MouseLeave:Connect(function()
    TweenService:Create(KillBtn, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(200, 30, 40) }):Play()
end)

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    if SpeedHackState then ToggleSpeedHack(true) end
    if NoClipState then ToggleNoClip(true) end
    if FOVState then Camera.FieldOfView = Settings.FOV end
    if TrailActive then CreateTrail() end
end)

SwitchTab("Home")

MainFrame.Size = UDim2.new(0, 0, 0, 0)
TweenService:Create(MainFrame, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 620, 0, 460)
}):Play()

print("[LIL CHEAT V 1.5.6] Loaded! RightShift = toggle menu.")
