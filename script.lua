local _0x289A = game:GetService("Players")
local _0xF912 = game:GetService("UserInputService")
local _0x1DB4 = game:GetService("TweenService")
local _0x3F41 = game:GetService("RunService")
local _0x8F3A = game:GetService("Stats")
local _0xE469 = game:GetService("HttpService")
local _0x4994 = game:GetService("SoundService")
local _0xDB73 = game:GetService("Lighting")
local _0xE791 = _0x289A.LocalPlayer
local _0x07DD = workspace.CurrentCamera
local _0xAEEC = true
local _0xD841 = {
Amethyst = { Name ="Amethyst", Bg = Color3.fromRGB(22,20,30), _0x4D67 = Color3.fromRGB(30,26,44), _0x67DA = Color3.fromRGB(16,14,22), Panel = Color3.fromRGB(34,30,48), PanelHover = Color3.fromRGB(44,40,60), Accent = Color3.fromRGB(150,90,255), AccentLight = Color3.fromRGB(190,140,255), AccentDim = Color3.fromRGB(100,60,180), Stroke = Color3.fromRGB(90,75,130) },
Aqua = { Name ="Aqua", Bg = Color3.fromRGB(16,26,32), _0x4D67 = Color3.fromRGB(20,40,50), _0x67DA = Color3.fromRGB(10,18,24), Panel = Color3.fromRGB(24,40,50), PanelHover = Color3.fromRGB(34,55,68), Accent = Color3.fromRGB(0,220,220), AccentLight = Color3.fromRGB(120,255,255), AccentDim = Color3.fromRGB(0,140,140), Stroke = Color3.fromRGB(60,110,120) },
Lava = { Name ="Lava", Bg = Color3.fromRGB(30,16,14), _0x4D67 = Color3.fromRGB(50,20,16), _0x67DA = Color3.fromRGB(22,10,10), Panel = Color3.fromRGB(50,24,20), PanelHover = Color3.fromRGB(70,34,28), Accent = Color3.fromRGB(255,90,0), AccentLight = Color3.fromRGB(255,160,80), AccentDim = Color3.fromRGB(180,50,0), Stroke = Color3.fromRGB(120,60,40) },
Neon = { Name ="Neon", Bg = Color3.fromRGB(14,14,20), _0x4D67 = Color3.fromRGB(20,20,30), _0x67DA = Color3.fromRGB(10,10,16), Panel = Color3.fromRGB(24,24,36), PanelHover = Color3.fromRGB(36,36,52), Accent = Color3.fromRGB(0,255,130), AccentLight = Color3.fromRGB(120,255,180), AccentDim = Color3.fromRGB(0,160,80), Stroke = Color3.fromRGB(50,110,80) },
Blood = { Name ="Blood", Bg = Color3.fromRGB(24,14,16), _0x4D67 = Color3.fromRGB(36,16,20), _0x67DA = Color3.fromRGB(16,8,10), Panel = Color3.fromRGB(40,20,24), PanelHover = Color3.fromRGB(58,28,34), Accent = Color3.fromRGB(220,20,40), AccentLight = Color3.fromRGB(255,90,100), AccentDim = Color3.fromRGB(140,10,20), Stroke = Color3.fromRGB(100,40,50) },
Matrix = { Name ="Matrix", Bg = Color3.fromRGB(10,16,10), _0x4D67 = Color3.fromRGB(14,26,14), _0x67DA = Color3.fromRGB(6,12,6), Panel = Color3.fromRGB(18,32,18), PanelHover = Color3.fromRGB(28,46,28), Accent = Color3.fromRGB(0,200,0), AccentLight = Color3.fromRGB(80,255,80), AccentDim = Color3.fromRGB(0,120,0), Stroke = Color3.fromRGB(40,90,40) },
Rose = { Name ="Rose", Bg = Color3.fromRGB(30,18,26), _0x4D67 = Color3.fromRGB(46,24,38), _0x67DA = Color3.fromRGB(22,12,18), Panel = Color3.fromRGB(48,26,40), PanelHover = Color3.fromRGB(68,36,56), Accent = Color3.fromRGB(255,100,180), AccentLight = Color3.fromRGB(255,170,220), AccentDim = Color3.fromRGB(180,50,120), Stroke = Color3.fromRGB(120,60,100) },
Gold = { Name ="Gold", Bg = Color3.fromRGB(26,22,12), _0x4D67 = Color3.fromRGB(40,32,16), _0x67DA = Color3.fromRGB(18,14,8), Panel = Color3.fromRGB(42,34,18), PanelHover = Color3.fromRGB(58,48,26), Accent = Color3.fromRGB(255,200,40), AccentLight = Color3.fromRGB(255,230,130), AccentDim = Color3.fromRGB(180,130,20), Stroke = Color3.fromRGB(120,100,40) },
Ice = { Name ="Ice", Bg = Color3.fromRGB(16,22,30), _0x4D67 = Color3.fromRGB(22,32,44), _0x67DA = Color3.fromRGB(10,14,22), Panel = Color3.fromRGB(24,34,46), PanelHover = Color3.fromRGB(34,48,64), Accent = Color3.fromRGB(90,180,255), AccentLight = Color3.fromRGB(160,220,255), AccentDim = Color3.fromRGB(50,110,180), Stroke = Color3.fromRGB(60,100,140) },
Rainbow = { Name ="Rainbow", Bg = Color3.fromRGB(20,18,28), _0x4D67 = Color3.fromRGB(30,24,40), _0x67DA = Color3.fromRGB(14,12,20), Panel = Color3.fromRGB(30,26,42), PanelHover = Color3.fromRGB(42,36,56), Accent = Color3.fromRGB(255,80,80), AccentLight = Color3.fromRGB(255,180,80), AccentDim = Color3.fromRGB(120,60,180), Stroke = Color3.fromRGB(120,90,180) },
}
local _0xA615 ="Amethyst"local _0x54BA = _0xD841[_0xA615]
local _0x44D9 = { Text = Color3.fromRGB(240,240,250), SubText = Color3.fromRGB(150,145,170), ToggleOff = Color3.fromRGB(55,52,70), _0x71FC = Color3.fromRGB(255,255,255), SliderBg = Color3.fromRGB(45,40,60) }
local _0x11B9 = { SpeedValue = 100, FOV = 70, ESPFill = 0.5, ESPOutline = 0.1, ChamsFill = 0.3, ESPShowNames = true }
local _0x4BEB = {
Item = Color3.fromRGB(255,215,0), Entity = Color3.fromRGB(255,60,60),
Door = Color3.fromRGB(80,255,120), Chest = Color3.fromRGB(255,140,0),
Gold = Color3.fromRGB(255,215,0),
}
local _0x0604 ="lilcheat_esp_colors.json"local _0x7642 ="lilcheat_theme.json"local _0x2F88 ="lilcheat_transparency.json"local function _0x185F()
local _0xC1E4, _0x0666 = pcall(function() return _0xE469:JSONDecode(readfile(_0x0604)) end)
if _0xC1E4 and _0x0666 then for k, v in pairs(_0x0666) do if _0x4BEB[k] then _0x4BEB[k] = Color3.fromRGB(v[1], v[2], v[3]) end end end
local _0xC000, _0xEB15 = pcall(function() return _0xE469:JSONDecode(readfile(_0x7642)) end)
if _0xC000 and _0xEB15 and _0xD841[_0xEB15] then _0xA615 = _0xEB15 _0x54BA = _0xD841[_0xA615] end
local _0x79DE, _0xA362 = pcall(function() return _0xE469:JSONDecode(readfile(_0x2F88)) end)
if _0x79DE and _0xA362 then
_0x11B9.ESPFill = _0xA362.ESPFill or _0x11B9.ESPFill
_0x11B9.ESPOutline = _0xA362.ESPOutline or _0x11B9.ESPOutline
_0x11B9.ChamsFill = _0xA362.ChamsFill or _0x11B9.ChamsFill
if _0xA362.ESPShowNames ~= nil then _0x11B9.ESPShowNames = _0xA362.ESPShowNames end
end
end
local function _0x6E9D()
local _0x0666 = {}
for k, v in pairs(_0x4BEB) do _0x0666[k] = {math.floor(v.R * 255), math.floor(v.G * 255), math.floor(v.B * 255)} end
pcall(function() writefile(_0x0604, _0xE469:JSONEncode(_0x0666)) end)
end
local function _0x896F() pcall(function() writefile(_0x7642, _0xE469:JSONEncode(_0xA615)) end) end
local function _0x5DE6()
pcall(function()
writefile(_0x2F88, _0xE469:JSONEncode({
ESPFill = _0x11B9.ESPFill,
ESPOutline = _0x11B9.ESPOutline,
ChamsFill = _0x11B9.ChamsFill,
ESPShowNames = _0x11B9.ESPShowNames,
}))
end)
end
_0x185F()
local _0x50E1 = {}
local function _0x3BC9()
local _0xCAD3 = (tick() * 0.5) % 1
return Color3.fromHSV(_0xCAD3, 1, 1)
end
local function _0x65F7(element, prop)
table.insert(_0x50E1, {el = element, prop = prop})
end
task.spawn(function()
while true do
task.wait(0.05)
if _0xA615 =="Rainbow"then
local _0xB750 = _0x3BC9()
for _, item in ipairs(_0x50E1) do
if item.el and item.el.Parent then
pcall(function()
item.el[item.prop] = _0xB750
end)
end
end
end
end
end)
local _0x2D6D = {}
local _0x7BE5 = Instance.new("ScreenGui")
_0x7BE5.Name ="LilCheatUI"_0x7BE5.ResetOnSpawn = false
_0x7BE5.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x7BE5.Parent = game.CoreGui
local _0xA40B = Instance.new("ScreenGui")
_0xA40B.Name ="LilCheatWatermark"_0xA40B.ResetOnSpawn = false
_0xA40B.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0xA40B.Parent = game.CoreGui
local _0xA7AB = Instance.new("Frame")
_0xA7AB.Name ="WatermarkFrame"_0xA7AB.Size = UDim2.new(0, 240, 0, 38)
_0xA7AB.Position = UDim2.new(1, -255, 1, -55)
_0xA7AB.BackgroundColor3 = _0x54BA.Bg
_0xA7AB.BackgroundTransparency = 0.2
_0xA7AB.BorderSizePixel = 0
_0xA7AB.Parent = _0xA40B
local _0x81F9 = Instance.new("UICorner")
_0x81F9.CornerRadius = UDim.new(0, 10)
_0x81F9.Parent = _0xA7AB
local _0x379E = Instance.new("UIGradient")
_0x379E.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x54BA.Bg),
ColorSequenceKeypoint.new(1, _0x54BA.BgGrad),
})
_0x379E.Rotation = 135
_0x379E.Parent = _0xA7AB
local _0xDFC5 = Instance.new("UIStroke")
_0xDFC5.Color = _0x54BA.Accent
_0xDFC5.Thickness = 2
_0xDFC5.Transparency = 0.2
_0xDFC5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0xDFC5.Parent = _0xA7AB
_0x65F7(_0xDFC5,"Color")
local _0x3926 = Instance.new("Frame")
_0x3926.Size = UDim2.new(0, 4, 1, -12)
_0x3926.Position = UDim2.new(0, 6, 0, 6)
_0x3926.BackgroundColor3 = _0x54BA.Accent
_0x3926.BorderSizePixel = 0
_0x3926.Parent = _0xA7AB
Instance.new("UICorner", _0x3926).CornerRadius = UDim.new(1, 0)
_0x65F7(_0x3926,"BackgroundColor3")
local _0x70BB = Instance.new("TextLabel")
_0x70BB.Size = UDim2.new(0, 120, 1, 0)
_0x70BB.Position = UDim2.new(0, 16, 0, 0)
_0x70BB.BackgroundTransparency = 1
_0x70BB.Text ="LIL CHEAT"_0x70BB.TextColor3 = _0x54BA.AccentLight
_0x70BB.Font = Enum.Font.GothamBold
_0x70BB.TextSize = 14
_0x70BB.TextXAlignment = Enum.TextXAlignment.Left
_0x70BB.TextStrokeTransparency = 0.5
_0x70BB.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0x70BB.Parent = _0xA7AB
_0x65F7(_0x70BB,"TextColor3")
local _0x9472 = Instance.new("Frame")
_0x9472.Size = UDim2.new(0, 1, 0, 20)
_0x9472.Position = UDim2.new(0, 140, 0.5, -10)
_0x9472.BackgroundColor3 = _0x54BA.Accent
_0x9472.BackgroundTransparency = 0.5
_0x9472.BorderSizePixel = 0
_0x9472.Parent = _0xA7AB
local _0xA40F = Instance.new("TextLabel")
_0xA40F.Size = UDim2.new(0, 90, 1, 0)
_0xA40F.Position = UDim2.new(1, -96, 0, 0)
_0xA40F.BackgroundTransparency = 1
_0xA40F.Text ="V 1.5.6"_0xA40F.TextColor3 = _0x44D9.SubText
_0xA40F.Font = Enum.Font.GothamBold
_0xA40F.TextSize = 12
_0xA40F.TextXAlignment = Enum.TextXAlignment.Right
_0xA40F.Parent = _0xA7AB
local _0x4097 = Instance.new("Frame")
_0x4097.Size = UDim2.new(0, 6, 0, 6)
_0x4097.Position = UDim2.new(1, -14, 0, 6)
_0x4097.BackgroundColor3 = _0x54BA.Accent
_0x4097.BorderSizePixel = 0
_0x4097.Parent = _0xA7AB
Instance.new("UICorner", _0x4097).CornerRadius = UDim.new(1, 0)
_0x65F7(_0x4097,"BackgroundColor3")
spawn(function()
while _0x4097.Parent do
_0x1DB4:Create(_0x4097, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { BackgroundTransparency = 0.6 }):Play()
task.wait(0.8)
_0x1DB4:Create(_0x4097, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { BackgroundTransparency = 0 }):Play()
task.wait(0.8)
end
end)
local _0xDBDD = Instance.new("ScreenGui")
_0xDBDD.Name ="LilCheatNotify"_0xDBDD.ResetOnSpawn = false
_0xDBDD.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0xDBDD.Parent = game.CoreGui
local _0x3919 = Instance.new("Frame")
_0x3919.Name ="NotifyContainer"_0x3919.Size = UDim2.new(0, 280, 0, 400)
_0x3919.Position = UDim2.new(0, 15, 1, -415)
_0x3919.BackgroundTransparency = 1
_0x3919.Parent = _0xDBDD
local _0xEB39 = Instance.new("UIListLayout")
_0xEB39.Padding = UDim.new(0, 6)
_0xEB39.SortOrder = Enum.SortOrder.LayoutOrder
_0xEB39.VerticalAlignment = Enum.VerticalAlignment.Bottom
_0xEB39.Parent = _0x3919
local _0xA579 = Instance.new("Frame")
_0xA579.Name ="WarnContainer"_0xA579.Size = UDim2.new(0, 280, 0, 200)
_0xA579.Position = UDim2.new(0.5, -140, 0.5, -200)
_0xA579.BackgroundTransparency = 1
_0xA579.Parent = _0xDBDD
local _0xBD98 = Instance.new("UIListLayout")
_0xBD98.Padding = UDim.new(0, 6)
_0xBD98.SortOrder = Enum.SortOrder.LayoutOrder
_0xBD98.VerticalAlignment = Enum.VerticalAlignment.Bottom
_0xBD98.Parent = _0xA579
local function _0x70E2(text, _0xB750, icon)
_0xB750 = _0xB750 or _0x54BA.Accent
local _0xC34F = Instance.new("Frame")
_0xC34F.Size = UDim2.new(1, 0, 0, 42)
_0xC34F.BackgroundColor3 = _0xB750
_0xC34F.BackgroundTransparency = 1
_0xC34F.BorderSizePixel = 0
_0xC34F.Position = UDim2.new(-1, 0, 0, 0)
_0xC34F.Parent = _0x3919
Instance.new("UICorner", _0xC34F).CornerRadius = UDim.new(0, 8)
local _0xD70F = Instance.new("UIGradient")
if _0xA615 =="Rainbow"then
_0xD70F.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 80, 80)),
ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 200, 80)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(80, 255, 80)),
ColorSequenceKeypoint.new(0.75, Color3.fromRGB(80, 200, 255)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 80, 255)),
})
else
_0xD70F.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x54BA.Bg),
ColorSequenceKeypoint.new(0.5, _0xB750),
ColorSequenceKeypoint.new(1, _0x54BA.Bg),
})
end
_0xD70F.Rotation = 0
_0xD70F.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.4),
NumberSequenceKeypoint.new(0.5, 0.1),
NumberSequenceKeypoint.new(1, 0.4),
})
_0xD70F.Parent = _0xC34F
local _0xF701 = Instance.new("UIStroke")
_0xF701.Color = _0xB750
_0xF701.Thickness = 1
_0xF701.Transparency = 1
_0xF701.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0xF701.Parent = _0xC34F
local _0x9AFC
if icon then
_0x9AFC = Instance.new("TextLabel")
_0x9AFC.Size = UDim2.new(0, 26, 1, 0)
_0x9AFC.Position = UDim2.new(0, 4, 0, 0)
_0x9AFC.BackgroundTransparency = 1
_0x9AFC.Text = icon
_0x9AFC.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x9AFC.Font = Enum.Font.GothamBold
_0x9AFC.TextSize = 16
_0x9AFC.TextTransparency = 1
_0x9AFC.Parent = _0xC34F
end
local _0x4A08 = Instance.new("TextLabel")
_0x4A08.Size = UDim2.new(1, icon and -36 or -20, 1, 0)
_0x4A08.Position = UDim2.new(0, icon and 30 or 10, 0, 0)
_0x4A08.BackgroundTransparency = 1
_0x4A08.Text = text
_0x4A08.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x4A08.Font = Enum.Font.GothamBold
_0x4A08.TextSize = 12
_0x4A08.TextXAlignment = Enum.TextXAlignment.Left
_0x4A08.TextTransparency = 1
_0x4A08.Parent = _0xC34F
spawn(function()
while _0xC34F.Parent do
_0xD70F.Offset = Vector2.new(-1, 0)
_0x1DB4:Create(_0xD70F, TweenInfo.new(3, Enum.EasingStyle.Linear), { Offset = Vector2.new(1, 0) }):Play()
task.wait(3)
end
end)
local _0x6C9A = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
_0x1DB4:Create(_0xC34F, _0x6C9A, { Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 0.15 }):Play()
_0x1DB4:Create(_0xF701, _0x6C9A, { Transparency = 0.4 }):Play()
_0x1DB4:Create(_0x4A08, _0x6C9A, { TextTransparency = 0 }):Play()
if _0x9AFC then _0x1DB4:Create(_0x9AFC, _0x6C9A, { TextTransparency = 0 }):Play() end
task.delay(3, function()
local _0xE46D = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local _0x6E42 = _0x1DB4:Create(_0xC34F, _0xE46D, { Position = UDim2.new(-1, 0, 0, 0), BackgroundTransparency = 1 })
_0x1DB4:Create(_0xF701, _0xE46D, { Transparency = 1 }):Play()
_0x1DB4:Create(_0x4A08, _0xE46D, { TextTransparency = 1 }):Play()
if _0x9AFC then _0x1DB4:Create(_0x9AFC, _0xE46D, { TextTransparency = 1 }):Play() end
_0x6E42:Play()
_0x6E42.Completed:Connect(function() _0xC34F:Destroy() end)
end)
end
local function _0x728B(text, _0xB750)
_0xB750 = _0xB750 or _0x54BA.Accent
local _0xC34F = Instance.new("Frame")
_0xC34F.Size = UDim2.new(1, 0, 0, 48)
_0xC34F.BackgroundColor3 = _0xB750
_0xC34F.BackgroundTransparency = 1
_0xC34F.BorderSizePixel = 0
_0xC34F.Position = UDim2.new(-1, 0, 0, 0)
_0xC34F.Parent = _0xA579
Instance.new("UICorner", _0xC34F).CornerRadius = UDim.new(0, 8)
local _0xD70F = Instance.new("UIGradient")
if _0xA615 =="Rainbow"then
_0xD70F.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 80, 80)),
ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 200, 80)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(80, 255, 80)),
ColorSequenceKeypoint.new(0.75, Color3.fromRGB(80, 200, 255)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 80, 255)),
})
else
_0xD70F.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x54BA.Bg),
ColorSequenceKeypoint.new(0.5, _0xB750),
ColorSequenceKeypoint.new(1, _0x54BA.Bg),
})
end
_0xD70F.Rotation = 0
_0xD70F.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.4),
NumberSequenceKeypoint.new(0.5, 0.1),
NumberSequenceKeypoint.new(1, 0.4),
})
_0xD70F.Parent = _0xC34F
local _0xF701 = Instance.new("UIStroke")
_0xF701.Color = _0xB750
_0xF701.Thickness = 2
_0xF701.Transparency = 1
_0xF701.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0xF701.Parent = _0xC34F
local _0x6656 = Instance.new("Frame")
_0x6656.Size = UDim2.new(1, -16, 0, 3)
_0x6656.Position = UDim2.new(0, 8, 0, 0)
_0x6656.BackgroundColor3 = _0xB750
_0x6656.BorderSizePixel = 0
_0x6656.BackgroundTransparency = 1
_0x6656.Parent = _0xC34F
Instance.new("UICorner", _0x6656).CornerRadius = UDim.new(1, 0)
local _0x9AFC = Instance.new("TextLabel")
_0x9AFC.Size = UDim2.new(0, 32, 1, 0)
_0x9AFC.Position = UDim2.new(0, 6, 0, 0)
_0x9AFC.BackgroundTransparency = 1
_0x9AFC.Text ="⚠"_0x9AFC.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x9AFC.Font = Enum.Font.GothamBold
_0x9AFC.TextSize = 20
_0x9AFC.TextTransparency = 1
_0x9AFC.Parent = _0xC34F
local _0x4A08 = Instance.new("TextLabel")
_0x4A08.Size = UDim2.new(1, -46, 1, 0)
_0x4A08.Position = UDim2.new(0, 40, 0, 0)
_0x4A08.BackgroundTransparency = 1
_0x4A08.Text = text
_0x4A08.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x4A08.Font = Enum.Font.GothamBold
_0x4A08.TextSize = 14
_0x4A08.TextXAlignment = Enum.TextXAlignment.Center
_0x4A08.TextTransparency = 1
_0x4A08.Parent = _0xC34F
spawn(function()
while _0xC34F.Parent do
_0xD70F.Offset = Vector2.new(-1, 0)
_0x1DB4:Create(_0xD70F, TweenInfo.new(3, Enum.EasingStyle.Linear), { Offset = Vector2.new(1, 0) }):Play()
task.wait(3)
end
end)
local _0x6C9A = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
_0x1DB4:Create(_0xC34F, _0x6C9A, { Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 0.15 }):Play()
_0x1DB4:Create(_0xF701, _0x6C9A, { Transparency = 0.2 }):Play()
_0x1DB4:Create(_0x6656, _0x6C9A, { BackgroundTransparency = 0 }):Play()
_0x1DB4:Create(_0x4A08, _0x6C9A, { TextTransparency = 0 }):Play()
_0x1DB4:Create(_0x9AFC, _0x6C9A, { TextTransparency = 0 }):Play()
task.delay(3, function()
local _0xE46D = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local _0x6E42 = _0x1DB4:Create(_0xC34F, _0xE46D, { Position = UDim2.new(-1, 0, 0, 0), BackgroundTransparency = 1 })
_0x1DB4:Create(_0xF701, _0xE46D, { Transparency = 1 }):Play()
_0x1DB4:Create(_0x6656, _0xE46D, { BackgroundTransparency = 1 }):Play()
_0x1DB4:Create(_0x4A08, _0xE46D, { TextTransparency = 1 }):Play()
_0x1DB4:Create(_0x9AFC, _0xE46D, { TextTransparency = 1 }):Play()
_0x6E42:Play()
_0x6E42.Completed:Connect(function() _0xC34F:Destroy() end)
end)
end
local _0xAF79 ="\x07\x0c\x00\x0f\x0d\x57\x51\x46\x69"local _0x534D ="lilcheat_secret_2026_xor_key"local _0x3CF5 ="kelle07"local _0x946D ="lilcheat_key.json"local function _0xBC36(str, key)
local _0x1375 =""for i = 1, #str do
local _0x6415 = string.byte(str, i)
local _0xDF40 = string.byte(key, ((i - 1) % #key) + 1)
_0x1375 = _0x1375 .. string.char(bit32.bxor(_0x6415, _0xDF40))
end
return _0x1375
end
local _0x4307 = _0xBC36(_0xAF79, _0x534D)
local function _0xC25C()
local _0xC1E4, _0x0666 = pcall(function() return readfile(_0x946D) end)
if _0xC1E4 and _0x0666 then
local _0xC000, _0xFEC0 = pcall(function() return _0xE469:JSONDecode(_0x0666) end)
if _0xC000 and _0xFEC0 and _0xFEC0.key and string.lower(_0xFEC0.key) == string.lower(_0x4307) then
return true
end
end
return false
end
local function _0xA317(key)
pcall(function() writefile(_0x946D, _0xE469:JSONEncode({key = key})) end)
end
local _0xA547 = _0xC25C()
if not _0xA547 then
local _0x40DC = Instance.new("ScreenGui")
_0x40DC.Name ="LilCheatKey"_0x40DC.ResetOnSpawn = false
_0x40DC.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x40DC.Parent = game.CoreGui
local _0x0F28 = Instance.new("BlurEffect")
_0x0F28.Size = 24
_0x0F28.Parent = _0xDB73
local _0xCB73 = Instance.new("Frame")
_0xCB73.Size = UDim2.new(1, 0, 1, 0)
_0xCB73.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_0xCB73.BackgroundTransparency = 0.4
_0xCB73.BorderSizePixel = 0
_0xCB73.Parent = _0x40DC
local _0x45EC = Instance.new("Frame")
_0x45EC.Size = UDim2.new(0, 420, 0, 260)
_0x45EC.Position = UDim2.new(0.5, -210, 0.5, -130)
_0x45EC.BackgroundColor3 = Color3.fromRGB(22, 20, 30)
_0x45EC.BorderSizePixel = 0
_0x45EC.Active = true
_0x45EC.Draggable = true
_0x45EC.Parent = _0x40DC
Instance.new("UICorner", _0x45EC).CornerRadius = UDim.new(0, 14)
local _0x305E = Instance.new("UIGradient")
_0x305E.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 20, 30)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 26, 44)),
})
_0x305E.Rotation = 135
_0x305E.Parent = _0x45EC
local _0xFADF = Instance.new("UIStroke")
_0xFADF.Color = Color3.fromRGB(150, 90, 255)
_0xFADF.Thickness = 1
_0xFADF.Transparency = 0.3
_0xFADF.Parent = _0x45EC
local _0x6BF7 = Instance.new("TextLabel")
_0x6BF7.Size = UDim2.new(1, 0, 0, 40)
_0x6BF7.Position = UDim2.new(0, 0, 0, 20)
_0x6BF7.BackgroundTransparency = 1
_0x6BF7.Text ="LIL CHEAT"_0x6BF7.TextColor3 = Color3.fromRGB(190, 140, 255)
_0x6BF7.Font = Enum.Font.GothamBold
_0x6BF7.TextSize = 32
_0x6BF7.Parent = _0x45EC
local _0x2BF6 = Instance.new("TextLabel")
_0x2BF6.Size = UDim2.new(1, 0, 0, 20)
_0x2BF6.Position = UDim2.new(0, 0, 0, 62)
_0x2BF6.BackgroundTransparency = 1
_0x2BF6.Text ="Key System"_0x2BF6.TextColor3 = Color3.fromRGB(150, 145, 170)
_0x2BF6.Font = Enum.Font.Gotham
_0x2BF6.TextSize = 12
_0x2BF6.Parent = _0x45EC
local _0x85E8 = Instance.new("TextLabel")
_0x85E8.Size = UDim2.new(1, 0, 0, 20)
_0x85E8.Position = UDim2.new(0, 0, 0, 100)
_0x85E8.BackgroundTransparency = 1
_0x85E8.Text ="Discord: ".. _0x3CF5
_0x85E8.TextColor3 = Color3.fromRGB(120, 180, 255)
_0x85E8.Font = Enum.Font.GothamBold
_0x85E8.TextSize = 14
_0x85E8.Parent = _0x45EC
local _0xB9F4 = Instance.new("TextLabel")
_0xB9F4.Size = UDim2.new(1, 0, 0, 18)
_0xB9F4.Position = UDim2.new(0, 0, 0, 132)
_0xB9F4.BackgroundTransparency = 1
_0xB9F4.Text ="Enter the key to continue"_0xB9F4.TextColor3 = Color3.fromRGB(200, 200, 210)
_0xB9F4.Font = Enum.Font.Gotham
_0xB9F4.TextSize = 11
_0xB9F4.Parent = _0x45EC
local _0xE6A4 = Instance.new("Frame")
_0xE6A4.Size = UDim2.new(1, -60, 0, 40)
_0xE6A4.Position = UDim2.new(0, 30, 0, 158)
_0xE6A4.BackgroundColor3 = Color3.fromRGB(45, 40, 60)
_0xE6A4.BorderSizePixel = 0
_0xE6A4.Parent = _0x45EC
Instance.new("UICorner", _0xE6A4).CornerRadius = UDim.new(0, 8)
local _0x9B25 = Instance.new("TextBox")
_0x9B25.Size = UDim2.new(1, -20, 1, 0)
_0x9B25.Position = UDim2.new(0, 10, 0, 0)
_0x9B25.BackgroundTransparency = 1
_0x9B25.Text =""_0x9B25.PlaceholderText ="Enter key..."_0x9B25.TextColor3 = Color3.fromRGB(240, 240, 250)
_0x9B25.PlaceholderColor3 = Color3.fromRGB(120, 115, 140)
_0x9B25.Font = Enum.Font.GothamMedium
_0x9B25.TextSize = 14
_0x9B25.ClearTextOnFocus = false
_0x9B25.Parent = _0xE6A4
local _0xC088 = Instance.new("TextButton")
_0xC088.Size = UDim2.new(1, -60, 0, 36)
_0xC088.Position = UDim2.new(0, 30, 0, 210)
_0xC088.BackgroundColor3 = Color3.fromRGB(150, 90, 255)
_0xC088.Text ="CONFIRM"_0xC088.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xC088.Font = Enum.Font.GothamBold
_0xC088.TextSize = 13
_0xC088.AutoButtonColor = false
_0xC088.Parent = _0x45EC
Instance.new("UICorner", _0xC088).CornerRadius = UDim.new(0, 8)
local _0x030C = Instance.new("TextLabel")
_0x030C.Size = UDim2.new(1, -60, 0, 16)
_0x030C.Position = UDim2.new(0, 30, 0, 250)
_0x030C.BackgroundTransparency = 1
_0x030C.Text =""_0x030C.TextColor3 = Color3.fromRGB(255, 80, 80)
_0x030C.Font = Enum.Font.GothamMedium
_0x030C.TextSize = 11
_0x030C.Parent = _0x45EC
local function _0x6C1B()
if string.lower(_0x9B25.Text) == string.lower(_0x4307) then
_0xA317(_0x9B25.Text)
_0xA547 = true
_0x0F28:Destroy()
_0x40DC:Destroy()
_0x70E2("Key accepted!", Color3.fromRGB(80, 255, 120),"🔓")
else
_0x030C.Text ="Invalid key. Check Discord: ".. _0x3CF5
_0xC088.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
task.delay(0.5, function()
_0xC088.BackgroundColor3 = Color3.fromRGB(150, 90, 255)
end)
end
end
_0xC088.MouseButton1Click:Connect(_0x6C1B)
_0x9B25.FocusLost:Connect(function(enterPressed)
if enterPressed then _0x6C1B() end
end)
while not _0xA547 do task.wait(0.1) end
end
local _0x00E1 = Instance.new("Frame")
_0x00E1.Name ="MainFrame"_0x00E1.Size = UDim2.new(0, 620, 0, 460)
_0x00E1.Position = UDim2.new(0.5, -310, 0.5, -230)
_0x00E1.BackgroundColor3 = _0x54BA.Bg
_0x00E1.BorderSizePixel = 0
_0x00E1.Active = true
_0x00E1.Draggable = true
_0x00E1.ClipsDescendants = true
_0x00E1.Parent = _0x7BE5
Instance.new("UICorner", _0x00E1).CornerRadius = UDim.new(0, 14)
local _0x4D67 = Instance.new("UIGradient")
_0x4D67.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x54BA.Bg),
ColorSequenceKeypoint.new(1, _0x54BA.BgGrad),
})
_0x4D67.Rotation = 135
_0x4D67.Parent = _0x00E1
local _0x7F0E = Instance.new("UIStroke")
_0x7F0E.Color = _0x54BA.Stroke
_0x7F0E.Thickness = 1
_0x7F0E.Transparency = 0.5
_0x7F0E.Parent = _0x00E1
local _0x67DA = Instance.new("Frame")
_0x67DA.Name ="Sidebar"_0x67DA.Size = UDim2.new(0, 170, 1, 0)
_0x67DA.BackgroundColor3 = _0x54BA.Sidebar
_0x67DA.BorderSizePixel = 0
_0x67DA.Parent = _0x00E1
Instance.new("UICorner", _0x67DA).CornerRadius = UDim.new(0, 14)
local _0x0841 = Instance.new("Frame")
_0x0841.Size = UDim2.new(0, 20, 1, 0)
_0x0841.Position = UDim2.new(1, -10, 0, 0)
_0x0841.BackgroundColor3 = _0x54BA.Sidebar
_0x0841.BorderSizePixel = 0
_0x0841.Parent = _0x67DA
local _0xAAEC = Instance.new("Frame")
_0xAAEC.Size = UDim2.new(1, -20, 0, 55)
_0xAAEC.Position = UDim2.new(0, 15, 0, 12)
_0xAAEC.BackgroundTransparency = 1
_0xAAEC.Parent = _0x67DA
local _0x3513 = Instance.new("TextLabel")
_0x3513.Size = UDim2.new(1, 0, 1, 0)
_0x3513.BackgroundTransparency = 1
_0x3513.Text ="LIL CHEAT"_0x3513.TextColor3 = _0x54BA.AccentLight
_0x3513.Font = Enum.Font.GothamBold
_0x3513.TextSize = 24
_0x3513.TextXAlignment = Enum.TextXAlignment.Left
_0x3513.Parent = _0xAAEC
_0x65F7(_0x3513,"TextColor3")
if _0xA615 ~="Rainbow"then
spawn(function()
while _0x3513.Parent do
_0x1DB4:Create(_0x3513, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { TextColor3 = _0x54BA.Accent }):Play()
task.wait(1.5)
_0x1DB4:Create(_0x3513, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { TextColor3 = _0x54BA.AccentLight }):Play()
task.wait(1.5)
end
end)
end
local _0xC5D9 = Instance.new("TextLabel")
_0xC5D9.Size = UDim2.new(1, 0, 0, 14)
_0xC5D9.Position = UDim2.new(0, 2, 1, -4)
_0xC5D9.BackgroundTransparency = 1
_0xC5D9.Text ="V 1.5.6"_0xC5D9.TextColor3 = _0x44D9.SubText
_0xC5D9.Font = Enum.Font.Gotham
_0xC5D9.TextSize = 10
_0xC5D9.TextXAlignment = Enum.TextXAlignment.Left
_0xC5D9.Parent = _0xAAEC
local _0xC13A = Instance.new("Frame")
_0xC13A.Name ="TabList"_0xC13A.Size = UDim2.new(1, -20, 0, 200)
_0xC13A.Position = UDim2.new(0, 10, 0, 80)
_0xC13A.BackgroundTransparency = 1
_0xC13A.Parent = _0x67DA
local _0xC5EF = Instance.new("UIListLayout")
_0xC5EF.Padding = UDim.new(0, 5)
_0xC5EF.SortOrder = Enum.SortOrder.LayoutOrder
_0xC5EF.Parent = _0xC13A
local _0x4F1E = Instance.new("Frame")
_0x4F1E.Name ="UserInfoPanel"_0x4F1E.Size = UDim2.new(1, -20, 0, 110)
_0x4F1E.Position = UDim2.new(0, 10, 1, -120)
_0x4F1E.BackgroundColor3 = _0x54BA.Panel
_0x4F1E.BorderSizePixel = 0
_0x4F1E.Parent = _0x67DA
Instance.new("UICorner", _0x4F1E).CornerRadius = UDim.new(0, 10)
local _0x3844 = Instance.new("Frame")
_0x3844.Size = UDim2.new(0, 40, 0, 40)
_0x3844.Position = UDim2.new(0, 10, 0, 10)
_0x3844.BackgroundColor3 = _0x44D9.SliderBg
_0x3844.BorderSizePixel = 0
_0x3844.Parent = _0x4F1E
Instance.new("UICorner", _0x3844).CornerRadius = UDim.new(1, 0)
local _0xCA21 = Instance.new("ImageLabel")
_0xCA21.Size = UDim2.new(1, -4, 1, -4)
_0xCA21.Position = UDim2.new(0, 2, 0, 2)
_0xCA21.BackgroundTransparency = 1
_0xCA21.Image ="rbxassetid://0"_0xCA21.Parent = _0x3844
Instance.new("UICorner", _0xCA21).CornerRadius = UDim.new(1, 0)
local _0x1343 = Instance.new("TextLabel")
_0x1343.Size = UDim2.new(1, -60, 0, 18)
_0x1343.Position = UDim2.new(0, 58, 0, 10)
_0x1343.BackgroundTransparency = 1
_0x1343.Text = _0xE791.Name
_0x1343.TextColor3 = _0x44D9.Text
_0x1343.Font = Enum.Font.GothamBold
_0x1343.TextSize = 12
_0x1343.TextXAlignment = Enum.TextXAlignment.Left
_0x1343.TextTruncate = Enum.TextTruncate.AtEnd
_0x1343.Parent = _0x4F1E
local _0x24CE = Instance.new("TextLabel")
_0x24CE.Size = UDim2.new(1, -60, 0, 12)
_0x24CE.Position = UDim2.new(0, 58, 0, 26)
_0x24CE.BackgroundTransparency = 1
_0x24CE.Text ="@".. _0xE791.DisplayName
_0x24CE.TextColor3 = _0x44D9.SubText
_0x24CE.Font = Enum.Font.Gotham
_0x24CE.TextSize = 10
_0x24CE.TextXAlignment = Enum.TextXAlignment.Left
_0x24CE.TextTruncate = Enum.TextTruncate.AtEnd
_0x24CE.Parent = _0x4F1E
local _0x3B79 = Instance.new("TextLabel")
_0x3B79.Size = UDim2.new(0.5, -15, 0, 16)
_0x3B79.Position = UDim2.new(0, 10, 0, 60)
_0x3B79.BackgroundTransparency = 1
_0x3B79.Text ="FPS: 0"_0x3B79.TextColor3 = _0x54BA.AccentLight
_0x3B79.Font = Enum.Font.GothamMedium
_0x3B79.TextSize = 11
_0x3B79.TextXAlignment = Enum.TextXAlignment.Left
_0x3B79.Parent = _0x4F1E
_0x65F7(_0x3B79,"TextColor3")
local _0x6EE4 = Instance.new("TextLabel")
_0x6EE4.Size = UDim2.new(0.5, -5, 0, 16)
_0x6EE4.Position = UDim2.new(0.5, 5, 0, 60)
_0x6EE4.BackgroundTransparency = 1
_0x6EE4.Text ="Ping: 0"_0x6EE4.TextColor3 = _0x54BA.AccentLight
_0x6EE4.Font = Enum.Font.GothamMedium
_0x6EE4.TextSize = 11
_0x6EE4.TextXAlignment = Enum.TextXAlignment.Right
_0x6EE4.Parent = _0x4F1E
_0x65F7(_0x6EE4,"TextColor3")
local _0x01E3 = Instance.new("TextLabel")
_0x01E3.Size = UDim2.new(1, -20, 0, 16)
_0x01E3.Position = UDim2.new(0, 10, 0, 80)
_0x01E3.BackgroundTransparency = 1
_0x01E3.Text ="Injector: Unknown"_0x01E3.TextColor3 = _0x44D9.SubText
_0x01E3.Font = Enum.Font.Gotham
_0x01E3.TextSize = 10
_0x01E3.TextXAlignment = Enum.TextXAlignment.Left
_0x01E3.TextTruncate = Enum.TextTruncate.AtEnd
_0x01E3.Parent = _0x4F1E
task.spawn(function()
local _0xC1E4, _0x8D6E = pcall(function()
return _0x289A:GetUserThumbnailAsync(_0xE791.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
end)
if _0xC1E4 and _0x8D6E then _0xCA21.Image = _0x8D6E end
end)
task.spawn(function()
local _0x57B0 ="Unknown"if syn then _0x57B0 ="Synapse"elseif KRNL_LOADED then _0x57B0 ="Krnl"elseif is_sirhurt_closure then _0x57B0 ="SirHurt"elseif secure_load then _0x57B0 ="Sentinel"elseif fluxus then _0x57B0 ="Fluxus"end
_0x01E3.Text ="Injector: ".. _0x57B0
end)
task.spawn(function()
while _0x7BE5.Parent do
local _0x6EF3 = math.floor(1 / _0x3F41.RenderStepped:Wait())
_0x3B79.Text ="FPS: ".. _0x6EF3
local _0xC1E4, _0x2F56 = pcall(function() return _0x8F3A.Network.ServerStatsItem["Data Ping"]:GetValue() end)
if _0xC1E4 and _0x2F56 then _0x6EE4.Text ="Ping: ".. math.floor(_0x2F56) end
end
end)
local _0x029E = Instance.new("Frame")
_0x029E.Name ="Content"_0x029E.Size = UDim2.new(1, -190, 1, -20)
_0x029E.Position = UDim2.new(0, 180, 0, 10)
_0x029E.BackgroundTransparency = 1
_0x029E.Parent = _0x00E1
local _0xD5C3 = Instance.new("TextButton")
_0xD5C3.Name ="CloseBtn"_0xD5C3.Size = UDim2.new(0, 28, 0, 28)
_0xD5C3.Position = UDim2.new(1, -38, 0, 10)
_0xD5C3.BackgroundColor3 = Color3.fromRGB(200, 55, 70)
_0xD5C3.Text ="X"_0xD5C3.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xD5C3.Font = Enum.Font.GothamBold
_0xD5C3.TextSize = 14
_0xD5C3.AutoButtonColor = false
_0xD5C3.ZIndex = 100
_0xD5C3.Parent = _0x00E1
Instance.new("UICorner", _0xD5C3).CornerRadius = UDim.new(0, 8)
_0xD5C3.MouseButton1Click:Connect(function()
_0xAEEC = false
local _0xBBD3 = _0x1DB4:Create(_0x00E1, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
Size = UDim2.new(0, 620, 0, 0)
})
_0xBBD3:Play()
_0xBBD3.Completed:Connect(function() _0x00E1.Visible = false end)
end)
local _0x93DC = {}
local _0xC00A = nil
local function _0x58DA(_0x57B0)
if _0xC00A == _0x57B0 then return end
for pageName, _0x70E5 in pairs(_0x93DC) do
if pageName ~= _0x57B0 then _0x70E5.Visible = false end
end
local _0x910D = _0x93DC[_0x57B0]
if _0x910D then
_0x910D.Visible = true
_0x910D.Position = UDim2.new(0, 0, 0, 20)
_0x1DB4:Create(_0x910D, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
Position = UDim2.new(0, 0, 0, 0)
}):Play()
end
_0xC00A = _0x57B0
for _, child in ipairs(_0xC13A:GetChildren()) do
if child:IsA("TextButton") then
if child.Name == _0x57B0 .."Tab"then
_0x1DB4:Create(child, TweenInfo.new(0.25), { BackgroundColor3 = _0x54BA.Accent, TextColor3 = Color3.fromRGB(255,255,255) }):Play()
else
_0x1DB4:Create(child, TweenInfo.new(0.25), { BackgroundColor3 = _0x54BA.Panel, TextColor3 = _0x44D9.SubText }):Play()
end
end
end
end
local function _0x3951(_0x57B0, _0x4A08)
local _0x3FB9 = Instance.new("TextButton")
_0x3FB9.Name = _0x57B0 .."Tab"_0x3FB9.Size = UDim2.new(1, 0, 0, 36)
_0x3FB9.BackgroundColor3 = _0x54BA.Panel
_0x3FB9.Text ="  ".. _0x4A08
_0x3FB9.TextColor3 = _0x44D9.SubText
_0x3FB9.Font = Enum.Font.GothamMedium
_0x3FB9.TextSize = 12
_0x3FB9.TextXAlignment = Enum.TextXAlignment.Left
_0x3FB9.AutoButtonColor = false
_0x3FB9.Parent = _0xC13A
Instance.new("UICorner", _0x3FB9).CornerRadius = UDim.new(0, 8)
_0x3FB9.MouseButton1Click:Connect(function() _0x58DA(_0x57B0) end)
_0x3FB9.MouseEnter:Connect(function()
if _0xC00A ~= _0x57B0 then _0x1DB4:Create(_0x3FB9, TweenInfo.new(0.15), { BackgroundColor3 = _0x54BA.PanelHover }):Play() end
end)
_0x3FB9.MouseLeave:Connect(function()
if _0xC00A ~= _0x57B0 then _0x1DB4:Create(_0x3FB9, TweenInfo.new(0.15), { BackgroundColor3 = _0x54BA.Panel }):Play() end
end)
return _0x3FB9
end
local function _0x2B75(_0x57B0, title)
local _0x70E5 = Instance.new("Frame")
_0x70E5.Name = _0x57B0 .."Page"_0x70E5.Size = UDim2.new(1, 0, 1, 0)
_0x70E5.BackgroundTransparency = 1
_0x70E5.Visible = false
_0x70E5.Parent = _0x029E
local _0x94C7 = Instance.new("TextLabel")
_0x94C7.Size = UDim2.new(1, 0, 0, 30)
_0x94C7.BackgroundTransparency = 1
_0x94C7.Text = title
_0x94C7.TextColor3 = _0x44D9.Text
_0x94C7.Font = Enum.Font.GothamBold
_0x94C7.TextSize = 17
_0x94C7.TextXAlignment = Enum.TextXAlignment.Left
_0x94C7.Parent = _0x70E5
local _0x8B0B = Instance.new("ScrollingFrame")
_0x8B0B.Size = UDim2.new(1, 0, 1, -40)
_0x8B0B.Position = UDim2.new(0, 0, 0, 40)
_0x8B0B.BackgroundTransparency = 1
_0x8B0B.BorderSizePixel = 0
_0x8B0B.ScrollBarThickness = 3
_0x8B0B.ScrollBarImageColor3 = _0x54BA.Accent
_0x8B0B.ScrollBarImageTransparency = 0.4
_0x8B0B.CanvasSize = UDim2.new(0, 0, 0, 0)
_0x8B0B.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0x8B0B.Parent = _0x70E5
local _0xC6DE = Instance.new("UIListLayout")
_0xC6DE.Padding = UDim.new(0, 8)
_0xC6DE.SortOrder = Enum.SortOrder.LayoutOrder
_0xC6DE.Parent = _0x8B0B
_0x93DC[_0x57B0] = _0x70E5
return _0x8B0B
end
local function _0x9576(parent)
local _0xFD13 = Instance.new("Frame")
_0xFD13.Size = UDim2.new(1, -6, 0, 0)
_0xFD13.AutomaticSize = Enum.AutomaticSize.Y
_0xFD13.BackgroundTransparency = 1
_0xFD13.Parent = parent
local _0xC6DE = Instance.new("UIListLayout")
_0xC6DE.Padding = UDim.new(0, 0)
_0xC6DE.SortOrder = Enum.SortOrder.LayoutOrder
_0xC6DE.Parent = _0xFD13
return _0xFD13
end
local function _0xEFC6(parent, _0x57B0, min, max, default, callback)
local _0x1EE7 = Instance.new("Frame")
_0x1EE7.Size = UDim2.new(1, 0, 0, 50)
_0x1EE7.BackgroundColor3 = _0x54BA.Panel
_0x1EE7.BorderSizePixel = 0
_0x1EE7.Parent = parent
Instance.new("UICorner", _0x1EE7).CornerRadius = UDim.new(0, 8)
local _0x2351 = Instance.new("UIGradient")
_0x2351.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x54BA.Accent),
ColorSequenceKeypoint.new(1, _0x54BA.Panel),
})
_0x2351.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.8),
NumberSequenceKeypoint.new(1, 0.6),
})
_0x2351.Rotation = 0
_0x2351.Parent = _0x1EE7
local _0x1A54 = Instance.new("TextLabel")
_0x1A54.Size = UDim2.new(1, -70, 0, 20)
_0x1A54.Position = UDim2.new(0, 14, 0, 6)
_0x1A54.BackgroundTransparency = 1
_0x1A54.Text = _0x57B0
_0x1A54.TextColor3 = _0x44D9.Text
_0x1A54.Font = Enum.Font.GothamMedium
_0x1A54.TextSize = 12
_0x1A54.TextXAlignment = Enum.TextXAlignment.Left
_0x1A54.Parent = _0x1EE7
local _0xDB53 = Instance.new("TextLabel")
_0xDB53.Size = UDim2.new(0, 60, 0, 20)
_0xDB53.Position = UDim2.new(1, -70, 0, 6)
_0xDB53.BackgroundTransparency = 1
_0xDB53.Text = tostring(default)
_0xDB53.TextColor3 = _0x54BA.AccentLight
_0xDB53.Font = Enum.Font.GothamBold
_0xDB53.TextSize = 12
_0xDB53.TextXAlignment = Enum.TextXAlignment.Right
_0xDB53.Parent = _0x1EE7
local _0xB07F = Instance.new("Frame")
_0xB07F.Size = UDim2.new(1, -28, 0, 8)
_0xB07F.Position = UDim2.new(0, 14, 1, -18)
_0xB07F.BackgroundColor3 = _0x44D9.SliderBg
_0xB07F.BorderSizePixel = 0
_0xB07F.Parent = _0x1EE7
Instance.new("UICorner", _0xB07F).CornerRadius = UDim.new(1, 0)
local _0xA4BF = Instance.new("Frame")
_0xA4BF.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
_0xA4BF.BackgroundColor3 = _0x54BA.Accent
_0xA4BF.BorderSizePixel = 0
_0xA4BF.Parent = _0xB07F
Instance.new("UICorner", _0xA4BF).CornerRadius = UDim.new(1, 0)
_0x65F7(_0xA4BF,"BackgroundColor3")
local _0x71FC = Instance.new("Frame")
_0x71FC.Size = UDim2.new(0, 16, 0, 16)
_0x71FC.Position = UDim2.new((default - min) / (max - min), -8, 0.5, -8)
_0x71FC.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_0x71FC.BorderSizePixel = 0
_0x71FC.ZIndex = 2
_0x71FC.Parent = _0xB07F
Instance.new("UICorner", _0x71FC).CornerRadius = UDim.new(1, 0)
local _0x0FC1 = false
local function _0x29AA(mouseX)
local _0x4D8D = math.clamp((mouseX - _0xB07F.AbsolutePosition.X) / _0xB07F.AbsoluteSize.X, 0, 1)
local _0x85C5 = math.floor(min + (max - min) * _0x4D8D + 0.5)
_0xDB53.Text = tostring(_0x85C5)
_0xA4BF.Size = UDim2.new(_0x4D8D, 0, 1, 0)
_0x71FC.Position = UDim2.new(_0x4D8D, -8, 0.5, -8)
callback(_0x85C5)
end
_0xB07F.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x0FC1 = true _0x00E1.Draggable = false _0x29AA(input.Position.X)
end
end)
_0x71FC.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x0FC1 = true _0x00E1.Draggable = false _0x29AA(input.Position.X)
end
end)
_0xF912.InputChanged:Connect(function(input)
if _0x0FC1 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then _0x29AA(input.Position.X) end
end)
_0xF912.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x0FC1 = false _0x00E1.Draggable = true
end
end)
callback(default)
return _0x1EE7
end
local function _0x8005(parent, _0x57B0, default, callback, bindId, linkedSlider)
local _0x1EE7 = Instance.new("Frame")
_0x1EE7.Size = UDim2.new(1, 0, 0, 38)
_0x1EE7.BackgroundColor3 = _0x54BA.Panel
_0x1EE7.BorderSizePixel = 0
_0x1EE7.Parent = parent
Instance.new("UICorner", _0x1EE7).CornerRadius = UDim.new(0, 8)
local _0x2351 = Instance.new("UIGradient")
_0x2351.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x54BA.Accent),
ColorSequenceKeypoint.new(1, _0x54BA.Panel),
})
_0x2351.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.8),
NumberSequenceKeypoint.new(1, 0.6),
})
_0x2351.Rotation = 0
_0x2351.Parent = _0x1EE7
local _0x1A54 = Instance.new("TextLabel")
_0x1A54.Size = UDim2.new(1, -150, 1, 0)
_0x1A54.Position = UDim2.new(0, 14, 0, 0)
_0x1A54.BackgroundTransparency = 1
_0x1A54.Text = _0x57B0
_0x1A54.TextColor3 = _0x44D9.Text
_0x1A54.Font = Enum.Font.GothamMedium
_0x1A54.TextSize = 12
_0x1A54.TextXAlignment = Enum.TextXAlignment.Left
_0x1A54.Parent = _0x1EE7
local _0xAAFD = Instance.new("TextButton")
_0xAAFD.Size = UDim2.new(1, 0, 1, 0)
_0xAAFD.BackgroundTransparency = 1
_0xAAFD.Text =""_0xAAFD.ZIndex = 1
_0xAAFD.Parent = _0x1EE7
local _0x9CA3 = Instance.new("TextButton")
_0x9CA3.Size = UDim2.new(0, 70, 0, 24)
_0x9CA3.Position = UDim2.new(1, -134, 0.5, -12)
_0x9CA3.BackgroundColor3 = _0x44D9.SliderBg
_0x9CA3.Text ="None"_0x9CA3.TextColor3 = _0x54BA.AccentLight
_0x9CA3.Font = Enum.Font.GothamBold
_0x9CA3.TextSize = 10
_0x9CA3.AutoButtonColor = false
_0x9CA3.ZIndex = 5
_0x9CA3.Parent = _0x1EE7
Instance.new("UICorner", _0x9CA3).CornerRadius = UDim.new(0, 6)
_0x65F7(_0x9CA3,"TextColor3")
local _0x48D0 = Instance.new("Frame")
_0x48D0.Size = UDim2.new(0, 40, 0, 22)
_0x48D0.Position = UDim2.new(1, -54, 0.5, -11)
_0x48D0.BackgroundColor3 = default and _0x54BA.Accent or _0x44D9.ToggleOff
_0x48D0.BorderSizePixel = 0
_0x48D0.ZIndex = 5
_0x48D0.Parent = _0x1EE7
Instance.new("UICorner", _0x48D0).CornerRadius = UDim.new(1, 0)
local _0x71FC = Instance.new("Frame")
_0x71FC.Size = UDim2.new(0, 18, 0, 18)
_0x71FC.Position = default and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
_0x71FC.BackgroundColor3 = _0x44D9.Knob
_0x71FC.BorderSizePixel = 0
_0x71FC.ZIndex = 6
_0x71FC.Parent = _0x48D0
Instance.new("UICorner", _0x71FC).CornerRadius = UDim.new(1, 0)
local _0x571D = default
local function _0x98B3(state)
local _0x5F7F = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
if _0xA615 =="Rainbow"then
if state then
_0x65F7(_0x48D0,"BackgroundColor3")
else
_0x1DB4:Create(_0x48D0, _0x5F7F, { BackgroundColor3 = _0x44D9.ToggleOff }):Play()
end
else
_0x1DB4:Create(_0x48D0, _0x5F7F, { BackgroundColor3 = state and _0x54BA.Accent or _0x44D9.ToggleOff }):Play()
end
_0x1DB4:Create(_0x71FC, _0x5F7F, { Position = state and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9) }):Play()
if linkedSlider then linkedSlider.Visible = state end
end
if default and _0xA615 =="Rainbow"then
_0x65F7(_0x48D0,"BackgroundColor3")
end
_0xAAFD.MouseButton1Click:Connect(function()
_0x571D = not _0x571D
_0x98B3(_0x571D)
callback(_0x571D)
_0x70E2(_0x57B0 ..": ".. (_0x571D and"ON"or"OFF"), _0x571D and _0x54BA.Accent or Color3.fromRGB(120, 60, 60), _0x571D and"✅"or"❌")
end)
local _0xD644 = false
_0x9CA3.MouseButton1Click:Connect(function() _0xD644 = true _0x9CA3.Text ="..."_0x9CA3.TextColor3 = _0x54BA.Accent end)
_0xF912.InputBegan:Connect(function(input, gp)
if gp then return end
if _0xD644 then
if input.UserInputType == Enum.UserInputType.Keyboard then
_0x2D6D[bindId] = { Key = input.KeyCode, Action = function()
_0x571D = not _0x571D _0x98B3(_0x571D) callback(_0x571D)
_0x70E2(_0x57B0 ..": ".. (_0x571D and"ON"or"OFF"), _0x571D and _0x54BA.Accent or Color3.fromRGB(120, 60, 60), _0x571D and"✅"or"❌")
end }
_0x9CA3.Text = input.KeyCode.Name
_0x9CA3.TextColor3 = _0x54BA.AccentLight
_0xD644 = false
end
end
end)
return _0x1EE7
end
local function _0x3865(parent, _0x4A08, key, onUpdate)
local _0x1EE7 = Instance.new("Frame")
_0x1EE7.Size = UDim2.new(1, -6, 0, 120)
_0x1EE7.BackgroundColor3 = _0x54BA.Panel
_0x1EE7.BorderSizePixel = 0
_0x1EE7.Parent = parent
Instance.new("UICorner", _0x1EE7).CornerRadius = UDim.new(0, 8)
local _0x2351 = Instance.new("UIGradient")
_0x2351.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x54BA.Accent),
ColorSequenceKeypoint.new(1, _0x54BA.Panel),
})
_0x2351.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.8),
NumberSequenceKeypoint.new(1, 0.6),
})
_0x2351.Rotation = 0
_0x2351.Parent = _0x1EE7
local _0x8213 = Instance.new("TextLabel")
_0x8213.Size = UDim2.new(1, -60, 0, 22)
_0x8213.Position = UDim2.new(0, 14, 0, 6)
_0x8213.BackgroundTransparency = 1
_0x8213.Text = _0x4A08
_0x8213.TextColor3 = _0x44D9.Text
_0x8213.Font = Enum.Font.GothamBold
_0x8213.TextSize = 12
_0x8213.TextXAlignment = Enum.TextXAlignment.Left
_0x8213.Parent = _0x1EE7
local _0x9606 = Instance.new("Frame")
_0x9606.Size = UDim2.new(0, 40, 0, 22)
_0x9606.Position = UDim2.new(1, -54, 0, 6)
_0x9606.BackgroundColor3 = _0x4BEB[key]
_0x9606.BorderSizePixel = 0
_0x9606.Parent = _0x1EE7
Instance.new("UICorner", _0x9606).CornerRadius = UDim.new(0, 6)
local function _0x7DE0(rowLabel, colorType, y, initial, callback)
local _0x8DAD = Instance.new("TextLabel")
_0x8DAD.Size = UDim2.new(0, 20, 0, 20)
_0x8DAD.Position = UDim2.new(0, 14, 0, y)
_0x8DAD.BackgroundTransparency = 1
_0x8DAD.Text = rowLabel
_0x8DAD.TextColor3 = colorType
_0x8DAD.Font = Enum.Font.GothamBold
_0x8DAD.TextSize = 12
_0x8DAD.Parent = _0x1EE7
local _0xB07F = Instance.new("Frame")
_0xB07F.Size = UDim2.new(1, -50, 0, 6)
_0xB07F.Position = UDim2.new(0, 40, 0, y + 7)
_0xB07F.BackgroundColor3 = _0x44D9.SliderBg
_0xB07F.BorderSizePixel = 0
_0xB07F.Parent = _0x1EE7
Instance.new("UICorner", _0xB07F).CornerRadius = UDim.new(1, 0)
local _0xA4BF = Instance.new("Frame")
_0xA4BF.Size = UDim2.new(initial, 0, 1, 0)
_0xA4BF.BackgroundColor3 = colorType
_0xA4BF.BorderSizePixel = 0
_0xA4BF.Parent = _0xB07F
Instance.new("UICorner", _0xA4BF).CornerRadius = UDim.new(1, 0)
local _0x71FC = Instance.new("Frame")
_0x71FC.Size = UDim2.new(0, 12, 0, 12)
_0x71FC.Position = UDim2.new(initial, -6, 0.5, -6)
_0x71FC.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_0x71FC.BorderSizePixel = 0
_0x71FC.ZIndex = 2
_0x71FC.Parent = _0xB07F
Instance.new("UICorner", _0x71FC).CornerRadius = UDim.new(1, 0)
local _0x0FC1 = false
local function _0x29AA(mouseX)
local _0x4D8D = math.clamp((mouseX - _0xB07F.AbsolutePosition.X) / _0xB07F.AbsoluteSize.X, 0, 1)
_0xA4BF.Size = UDim2.new(_0x4D8D, 0, 1, 0)
_0x71FC.Position = UDim2.new(_0x4D8D, -6, 0.5, -6)
callback(_0x4D8D)
end
_0xB07F.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x0FC1 = true _0x00E1.Draggable = false _0x29AA(input.Position.X)
end
end)
_0x71FC.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x0FC1 = true _0x00E1.Draggable = false _0x29AA(input.Position.X)
end
end)
_0xF912.InputChanged:Connect(function(input)
if _0x0FC1 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then _0x29AA(input.Position.X) end
end)
_0xF912.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x0FC1 = false _0x00E1.Draggable = true
end
end)
end
local function _0xA752()
_0x9606.BackgroundColor3 = _0x4BEB[key]
if onUpdate then onUpdate(_0x4BEB[key]) end
_0x6E9D()
end
_0x7DE0("R", Color3.fromRGB(255,60,60), 36, _0x4BEB[key].R, function(v) _0x4BEB[key] = Color3.new(v, _0x4BEB[key].G, _0x4BEB[key].B) _0xA752() end)
_0x7DE0("G", Color3.fromRGB(60,255,60), 66, _0x4BEB[key].G, function(v) _0x4BEB[key] = Color3.new(_0x4BEB[key].R, v, _0x4BEB[key].B) _0xA752() end)
_0x7DE0("B", Color3.fromRGB(60,120,255), 96, _0x4BEB[key].B, function(v) _0x4BEB[key] = Color3.new(_0x4BEB[key].R, _0x4BEB[key].G, v) _0xA752() end)
end
local _0xADD6 = false
local _0x0C11 = nil
local _0x22E5 = {}
local function _0x193B()
local _0x6415 = _0xE791.Character
if not _0x6415 then return end
local _0xAA46 = _0x6415:FindFirstChild("HumanoidRootPart")
if not _0xAA46 then return end
if _0x0C11 then _0x0C11:Destroy() _0x0C11 = nil end
for _, att in pairs(_0x22E5) do if att then att:Destroy() end end
_0x22E5 = {}
local _0x6AE0 = Instance.new("Attachment")
_0x6AE0.Name ="TrailAtt0"_0x6AE0.Position = Vector3.new(0, 1, 0)
_0x6AE0.Parent = _0xAA46
local _0x19BB = Instance.new("Attachment")
_0x19BB.Name ="TrailAtt1"_0x19BB.Position = Vector3.new(0, -1, 0)
_0x19BB.Parent = _0xAA46
_0x22E5 = {_0x6AE0, _0x19BB}
local _0x347D = Instance.new("Trail")
_0x347D.Name ="LilTrail"_0x347D.Attachment0 = _0x6AE0
_0x347D.Attachment1 = _0x19BB
_0x347D.Lifetime = 1
_0x347D.MinLength = 0.1
_0x347D.FaceCamera = true
_0x347D.LightEmission = 1
_0x347D.LightInfluence = 0
_0x347D.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.2),
NumberSequenceKeypoint.new(1, 1),
})
_0x347D.WidthScale = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(1, 0),
})
_0x347D.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x54BA.Accent),
ColorSequenceKeypoint.new(1, _0x54BA.AccentLight),
})
_0x347D.Parent = _0xAA46
_0x0C11 = _0x347D
end
local function _0xCB9D(state)
_0xADD6 = state
if state then
_0x193B()
else
if _0x0C11 then _0x0C11:Destroy() _0x0C11 = nil end
for _, att in pairs(_0x22E5) do if att then att:Destroy() end end
_0x22E5 = {}
end
end
_0x3951("Home","Home")
_0x3951("ESP","ESP")
_0x3951("Misc","Misc")
_0x3951("Settings","Settings")
local _0x433E = _0x2B75("Home","Home")
local _0x0E16 = _0x2B75("ESP","ESP Settings")
local _0xA0AB = _0x2B75("Misc","Misc")
local _0x0E81 = _0x2B75("Settings","Settings")
local _0x6F71, _0xB14A, _0xD1EB, _0xE14B, _0xC78C = {}, {}, {}, {}, {}
local _0xE6AE = {}
local _0x9F6B = {}
local _0x7D63 = nil
local _0xAF5F = nil
local _0xF86E = nil
local _0x4733 = nil
local _0x65DB = nil
local function _0x38A3(target, _0xB750, _0x4A08)
if not target or target:FindFirstChild("ScriptESP") then return end
local _0x103F = Instance.new("Highlight")
_0x103F.Name ="ScriptESP"_0x103F.FillColor = _0xB750
_0x103F.FillTransparency = _0x11B9.ESPFill
_0x103F.OutlineColor = _0xB750
_0x103F.OutlineTransparency = _0x11B9.ESPOutline
_0x103F.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0x103F.Adornee = target
_0x103F.Parent = target
local _0xC694 = Instance.new("BillboardGui")
_0xC694.Name ="ScriptESPLabel"_0xC694.Size = UDim2.new(0, 150, 0, 26)
_0xC694.StudsOffset = Vector3.new(0, 3, 0)
_0xC694.AlwaysOnTop = true
_0xC694.Adornee = target
_0xC694.Parent = target
_0x9F6B[_0xC694] = true
local _0xDF17 = Instance.new("TextLabel")
_0xDF17.Name ="LabelText"_0xDF17.Size = UDim2.new(1, 0, 1, 0)
_0xDF17.BackgroundTransparency = 1
_0xDF17.TextColor3 = _0xB750
_0xDF17.TextStrokeTransparency = 0.5
_0xDF17.Font = Enum.Font.GothamBold
_0xDF17.TextSize = 11
_0xDF17.Text = _0x4A08 or target.Name
_0xDF17.Visible = _0x11B9.ESPShowNames
_0xDF17.Parent = _0xC694
return _0x103F
end
local function _0x2419(t)
if t then
local _0x03F3 = t:FindFirstChild("ScriptESP"); if _0x03F3 then _0x03F3:Destroy() end
local _0x07D6 = t:FindFirstChild("ScriptESPLabel")
if _0x07D6 then
_0x9F6B[_0x07D6] = nil
_0x07D6:Destroy()
end
end
end
local function _0xB22B(tbl)
for obj, _ in pairs(tbl) do _0x2419(obj) end
for k in pairs(tbl) do tbl[k] = nil end
end
local function _0xEEC5()
local function _0x2B00(tbl, _0xB750)
for obj, _ in pairs(tbl) do
if obj and obj.Parent then
local _0x103F = obj:FindFirstChild("ScriptESP")
if _0x103F then
_0x103F.FillColor = _0xB750
_0x103F.OutlineColor = _0xB750
end
local _0xC694 = obj:FindFirstChild("ScriptESPLabel")
if _0xC694 and _0xC694:FindFirstChild("LabelText") then
_0xC694.LabelText.TextColor3 = _0xB750
end
else
tbl[obj] = nil
end
end
end
_0x2B00(_0x6F71, _0x4BEB.Item)
_0x2B00(_0xB14A, _0x4BEB.Entity)
_0x2B00(_0xD1EB, _0x4BEB.Door)
_0x2B00(_0xE14B, _0x4BEB.Chest)
_0x2B00(_0xC78C, _0x4BEB.Gold)
for obj, chams in pairs(_0xE6AE) do
if obj and obj.Parent and chams and chams.Parent then
chams.FillColor = _0x4BEB.Entity
chams.OutlineColor = _0x4BEB.Entity
else
_0xE6AE[obj] = nil
end
end
end
local function _0x2A32()
local function _0x2B00(tbl)
for _, obj in pairs(tbl) do
local _0xC694 = obj and obj:FindFirstChild("ScriptESPLabel")
if _0xC694 and _0xC694:FindFirstChild("LabelText") then
_0xC694.LabelText.Visible = _0x11B9.ESPShowNames
end
end
end
_0x2B00(_0x6F71)
_0x2B00(_0xB14A)
_0x2B00(_0xD1EB)
_0x2B00(_0xE14B)
_0x2B00(_0xC78C)
end
local function _0xEAF3(_0x57B0)
local _0x5CB0 = _0x57B0:lower()
return _0x5CB0:find("holder") or _0x5CB0:find("rack") or _0x5CB0:find("frame")
or _0x5CB0:find("wall") or _0x5CB0:find("garden") or _0x5CB0:find("ceiling")
or _0x5CB0:find("window") or _0x5CB0:find("lamp") or _0x5CB0:find("decor")
or _0x5CB0:find("candle") or _0x5CB0:find("medium")
or _0x5CB0:find("book") or _0x5CB0:find("shelf")
or _0x5CB0:find("plant") or _0x5CB0:find("rug")
or _0x5CB0:find("painting") or _0x5CB0:find("picture")
or _0x5CB0:find("clock") or _0x5CB0:find("vase")
or _0x5CB0:find("cobweb") or _0x5CB0:find("web")
end
local _0x19DB = {"key","skeleton","lockpick","shears","multitool","lighter","flashlight","shakelight","straplight","glowstick","bulb","moonlight","vitamins","bandage","starlight","crucifix","alarm","laser","battery","gold","coin","smoothie"}
local _0xAF45 = {"rush","ambush","seek","screech","eyes","halt","figure","glitch","hide","jack","timothy","dupe","shadow"}
local function _0x09AC(_0x57B0)
local _0x5CB0 = _0x57B0:lower()
if _0x5CB0 =="goldpile"or _0x5CB0:find("goldpile") then return false end
if _0x5CB0:find("candle") or _0x5CB0:find("medium")
or _0x5CB0:find("book") or _0x5CB0:find("shelf")
or _0x5CB0:find("plant") or _0x5CB0:find("rug")
or _0x5CB0:find("painting") or _0x5CB0:find("picture")
or _0x5CB0:find("clock") or _0x5CB0:find("vase")
or _0x5CB0:find("cobweb") or _0x5CB0:find("web")
or _0x5CB0:find("holder") or _0x5CB0:find("rack")
or _0x5CB0:find("frame") or _0x5CB0:find("wall")
or _0x5CB0:find("garden") or _0x5CB0:find("ceiling")
or _0x5CB0:find("window") or _0x5CB0:find("lamp")
or _0x5CB0:find("decor") then
return false
end
for _, _0xAAD0 in ipairs(_0x19DB) do
if _0x5CB0:find(_0xAAD0) then return true end
end
return false
end
local function _0x5E07(_0x57B0)
local _0x5CB0 = _0x57B0:lower()
return _0x5CB0 =="goldpile"or _0x5CB0:find("goldpile")
end
local function _0x9E5D(_0x57B0)
local _0x5CB0 = _0x57B0:lower()
for _, _0xAAD0 in ipairs(_0xAF45) do
if _0x5CB0 == _0xAAD0 or _0x5CB0:find("^".. _0xAAD0) or _0x5CB0:find("_".. _0xAAD0) or _0x5CB0:find(_0xAAD0 .."_") then return true end
end
return false
end
local _0x0D6C, _0x0667, _0x4750, _0x21D9 = false, false, false, false
local _0xD7DC = false
local _0x9C3F = false
local _0x127A, _0x3C4A = false, false
local _0x18F8 = false
local _0xF627, _0x6346 = false, false
local function _0xCA5F(state)
_0x0D6C = state
if state then
for _, item in ipairs(workspace:GetDescendants()) do
if (item:IsA("Model") or item:IsA("Part")) and _0x09AC(item.Name) and not _0xEAF3(item.Name) then
if item:IsA("Part") then
_0x6F71[item] = _0x38A3(item, _0x4BEB.Item, item.Name)
else
local _0xF0E8 = item.PrimaryPart
if not _0xF0E8 then
for _, p in ipairs(item:GetChildren()) do
if p:IsA("BasePart") then _0xF0E8 = p break end
end
end
if _0xF0E8 then
_0x6F71[_0xF0E8] = _0x38A3(_0xF0E8, _0x4BEB.Item, item.Name)
end
end
end
end
if _0x7D63 then _0x7D63:Disconnect() end
_0x7D63 = workspace.DescendantAdded:Connect(function(d)
if not _0x0D6C then return end
if (d:IsA("Model") or d:IsA("Part")) and _0x09AC(d.Name) and not _0xEAF3(d.Name) then
if d:IsA("Part") then
_0x6F71[d] = _0x38A3(d, _0x4BEB.Item, d.Name)
else
local _0xF0E8 = d.PrimaryPart
if not _0xF0E8 then
for _, p in ipairs(d:GetChildren()) do
if p:IsA("BasePart") then _0xF0E8 = p break end
end
end
if _0xF0E8 then
_0x6F71[_0xF0E8] = _0x38A3(_0xF0E8, _0x4BEB.Item, d.Name)
end
end
end
end)
else
if _0x7D63 then _0x7D63:Disconnect() _0x7D63 = nil end
_0xB22B(_0x6F71)
end
end
local function _0x699A(state)
_0xD7DC = state
if state then
for _, g in ipairs(workspace:GetDescendants()) do
if g:IsA("Model") and _0x5E07(g.Name) then
local _0xF0E8 = g.PrimaryPart
if not _0xF0E8 then
for _, p in ipairs(g:GetChildren()) do
if p:IsA("BasePart") then _0xF0E8 = p break end
end
end
if _0xF0E8 then
_0xC78C[_0xF0E8] = _0x38A3(_0xF0E8, _0x4BEB.Gold,"Gold")
end
end
end
if _0xAF5F then _0xAF5F:Disconnect() end
_0xAF5F = workspace.DescendantAdded:Connect(function(d)
if not _0xD7DC then return end
if d:IsA("Model") and _0x5E07(d.Name) then
local _0xF0E8 = d.PrimaryPart
if not _0xF0E8 then
for _, p in ipairs(d:GetChildren()) do
if p:IsA("BasePart") then _0xF0E8 = p break end
end
end
if _0xF0E8 then
_0xC78C[_0xF0E8] = _0x38A3(_0xF0E8, _0x4BEB.Gold,"Gold")
end
end
end)
else
if _0xAF5F then _0xAF5F:Disconnect() _0xAF5F = nil end
_0xB22B(_0xC78C)
end
end
local function _0xE1B1(state)
_0x0667 = state
if state then
for _, e in ipairs(workspace:GetDescendants()) do
if e:IsA("Model") and _0x9E5D(e.Name) and not _0xEAF3(e.Name) then
_0xB14A[e] = _0x38A3(e, _0x4BEB.Entity, e.Name)
end
end
if _0xF86E then _0xF86E:Disconnect() end
_0xF86E = workspace.DescendantAdded:Connect(function(d)
if not _0x0667 then return end
if d:IsA("Model") and _0x9E5D(d.Name) and not _0xEAF3(d.Name) then
_0xB14A[d] = _0x38A3(d, _0x4BEB.Entity, d.Name)
end
end)
else
if _0xF86E then _0xF86E:Disconnect() _0xF86E = nil end
_0xB22B(_0xB14A)
end
end
local _0x9851 = {}
local function _0xF1AF(state)
_0x4750 = state
if state then
_0x9851 = {}
for _, d in ipairs(workspace:GetDescendants()) do
if d:IsA("Model") and d.Name =="Door"then
_0x9851[d] = d:GetPivot()
_0xD1EB[d] = _0x38A3(d, _0x4BEB.Door,"Door")
end
end
if _0x4733 then _0x4733:Disconnect() end
_0x4733 = workspace.DescendantAdded:Connect(function(d)
if not _0x4750 then return end
if d:IsA("Model") and d.Name =="Door"then
_0x9851[d] = d:GetPivot()
_0xD1EB[d] = _0x38A3(d, _0x4BEB.Door,"Door")
end
end)
task.spawn(function()
while _0x4750 do
for door, _ in pairs(_0xD1EB) do
if door and door.Parent then
local _0x3366 = door:GetPivot()
local _0x532D = _0x9851[door]
if _0x532D then
local _0xAFE6 = (_0x3366.Position - _0x532D.Position).Magnitude
local _0xD510 = (_0x3366.LookVector - _0x532D.LookVector).Magnitude
if _0xAFE6 > 0.5 or _0xD510 > 0.1 then
_0x2419(door)
_0xD1EB[door] = nil
_0x9851[door] = nil
end
end
else
_0xD1EB[door] = nil
_0x9851[door] = nil
end
end
task.wait(0.5)
end
end)
else
if _0x4733 then _0x4733:Disconnect() _0x4733 = nil end
_0xB22B(_0xD1EB)
_0x9851 = {}
end
end
local function _0xC3CB(state)
_0x21D9 = state
if state then
for _, _0xE206 in ipairs(workspace:GetDescendants()) do
if _0xE206:IsA("Model") and _0xE206.Name:lower():find("chest") then _0xE14B[_0xE206] = _0x38A3(_0xE206, _0x4BEB.Chest,"Chest") end
end
if _0x65DB then _0x65DB:Disconnect() end
_0x65DB = workspace.DescendantAdded:Connect(function(d)
if not _0x21D9 then return end
if d:IsA("Model") and d.Name:lower():find("chest") then
_0xE14B[d] = _0x38A3(d, _0x4BEB.Chest,"Chest")
end
end)
else
if _0x65DB then _0x65DB:Disconnect() _0x65DB = nil end
_0xB22B(_0xE14B)
end
end
local _0x1625 = nil
local function _0x42FF(state)
_0x9C3F = state
if state then
for _, e in ipairs(workspace:GetDescendants()) do
if e:IsA("Model") and _0x9E5D(e.Name) and not _0xEAF3(e.Name) then
if not e:FindFirstChild("ScriptChams") then
local _0x103F = Instance.new("Highlight")
_0x103F.Name ="ScriptChams"_0x103F.FillColor = _0x4BEB.Entity
_0x103F.FillTransparency = _0x11B9.ChamsFill
_0x103F.OutlineColor = _0x4BEB.Entity
_0x103F.OutlineTransparency = 0
_0x103F.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0x103F.Adornee = e
_0x103F.Parent = e
_0xE6AE[e] = _0x103F
end
end
end
if _0x1625 then _0x1625:Disconnect() end
_0x1625 = workspace.DescendantAdded:Connect(function(d)
if _0x9C3F and d:IsA("Model") and _0x9E5D(d.Name) and not _0xEAF3(d.Name) then
if not d:FindFirstChild("ScriptChams") then
local _0x103F = Instance.new("Highlight")
_0x103F.Name ="ScriptChams"_0x103F.FillColor = _0x4BEB.Entity
_0x103F.FillTransparency = _0x11B9.ChamsFill
_0x103F.OutlineColor = _0x4BEB.Entity
_0x103F.OutlineTransparency = 0
_0x103F.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0x103F.Adornee = d
_0x103F.Parent = d
_0xE6AE[d] = _0x103F
end
end
end)
else
if _0x1625 then _0x1625:Disconnect() _0x1625 = nil end
for obj, chams in pairs(_0xE6AE) do
if chams then chams:Destroy() end
end
_0xE6AE = {}
end
end
local _0x5C5C = {}
local _0x1F00 = nil
local _0x5F2E = {
rush ="Rush",
ambush ="Ambush",
screech ="Screech",
eyes ="Eyes",
}
local _0x7737 = {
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
local function _0x6710(_0xAAD0)
local _0xB847 = _0x7737[_0xA615] or _0x7737.Amethyst
return _0xB847[_0xAAD0] or _0xD841[_0xA615].Accent
end
local function _0xCF6F(_0x57B0)
local _0x5CB0 = _0x57B0:lower()
for _0xAAD0, _0x0AA0 in pairs(_0x5F2E) do
if _0x5CB0 == _0xAAD0
or _0x5CB0:find("^".. _0xAAD0 .."_")
or _0x5CB0:find("_".. _0xAAD0 .."$")
or _0x5CB0:find("_".. _0xAAD0 .."_") then
return _0xAAD0, _0x0AA0
end
end
return nil
end
local function _0xB65D(state)
_0x127A = state
if state then
for _, obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Model") then
local _0xAAD0, _0x0AA0 = _0xCF6F(obj.Name)
if _0xAAD0 then
local _0xD2A0 = tick()
if not _0x5C5C[_0xAAD0] or (_0xD2A0 - _0x5C5C[_0xAAD0]) > 3 then
_0x5C5C[_0xAAD0] = _0xD2A0
_0x728B("!! ".. _0x0AA0 .." spawned!", _0x6710(_0xAAD0))
end
end
end
end
if _0x1F00 then _0x1F00:Disconnect() end
_0x1F00 = workspace.DescendantAdded:Connect(function(obj)
if not _0x127A then return end
if not obj:IsA("Model") then return end
local _0xAAD0, _0x0AA0 = _0xCF6F(obj.Name)
if not _0xAAD0 then return end
local _0xD2A0 = tick()
if _0x5C5C[_0xAAD0] and (_0xD2A0 - _0x5C5C[_0xAAD0]) < 3 then return end
_0x5C5C[_0xAAD0] = _0xD2A0
_0x728B("!! ".. _0x0AA0 .." spawned!", _0x6710(_0xAAD0))
end)
else
if _0x1F00 then _0x1F00:Disconnect() _0x1F00 = nil end
_0x5C5C = {}
end
end
local _0xAF0A = nil
local function _0xEE1D(state)
_0x3C4A = state
local function _0xD89D()
local _0x6290 = _0xE791.Character
if not _0x6290 then return end
local _0xA810 = _0x6290:FindFirstChildOfClass("Humanoid")
if _0xA810 then _0xA810.WalkSpeed = _0x11B9.SpeedValue end
end
if state then
_0xD89D()
if _0xAF0A then _0xAF0A:Disconnect() end
_0xAF0A = _0x3F41.Heartbeat:Connect(function()
if not _0x3C4A then return end
local _0x6290 = _0xE791.Character
if not _0x6290 then return end
local _0xA810 = _0x6290:FindFirstChildOfClass("Humanoid")
if _0xA810 and _0xA810.WalkSpeed ~= _0x11B9.SpeedValue then _0xA810.WalkSpeed = _0x11B9.SpeedValue end
end)
else
if _0xAF0A then _0xAF0A:Disconnect() _0xAF0A = nil end
local _0x6290 = _0xE791.Character
if _0x6290 then
local _0xA810 = _0x6290:FindFirstChildOfClass("Humanoid")
if _0xA810 then _0xA810.WalkSpeed = 16 end
end
end
end
local _0xCF7E = nil
local function _0x8E4C(state)
_0x18F8 = state
if state then
_0x07DD.FieldOfView = _0x11B9.FOV
if _0xCF7E then _0xCF7E:Disconnect() end
_0xCF7E = _0x3F41.RenderStepped:Connect(function()
if not _0x18F8 then return end
if _0x07DD.FieldOfView ~= _0x11B9.FOV then _0x07DD.FieldOfView = _0x11B9.FOV end
end)
else
if _0xCF7E then _0xCF7E:Disconnect() _0xCF7E = nil end
_0x07DD.FieldOfView = 70
end
end
local _0x737A = nil
local _0xDF09 = {}
local function _0x27CB(state)
_0xF627 = state
if state then
_0xDF09 = {}
local _0x6415 = _0xE791.Character
if _0x6415 then
for _, _0xF0E8 in ipairs(_0x6415:GetDescendants()) do
if _0xF0E8:IsA("BasePart") then _0xDF09[_0xF0E8] = _0xF0E8.CanCollide end
end
end
if _0x737A then _0x737A:Disconnect() end
_0x737A = _0x3F41.Stepped:Connect(function()
if not _0xF627 then return end
local _0xE206 = _0xE791.Character
if _0xE206 then
for _, _0xF0E8 in ipairs(_0xE206:GetDescendants()) do
if _0xF0E8:IsA("BasePart") then _0xF0E8.CanCollide = false end
end
end
end)
else
if _0x737A then _0x737A:Disconnect() _0x737A = nil end
local _0x6415 = _0xE791.Character
if _0x6415 then
for _, _0xF0E8 in ipairs(_0x6415:GetDescendants()) do
if _0xF0E8:IsA("BasePart") then
if _0xDF09[_0xF0E8] ~= nil then _0xF0E8.CanCollide = _0xDF09[_0xF0E8] else _0xF0E8.CanCollide = true end
end
end
end
_0xDF09 = {}
end
end
local function _0x30A6(state)
_0x6346 = state
if state then
_0xDB73.Brightness = 3
_0xDB73.ClockTime = 12
_0xDB73.FogEnd = 100000
_0xDB73.GlobalShadows = false
_0xDB73.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
_0xDB73.Ambient = Color3.fromRGB(200, 200, 200)
else
_0xDB73.Brightness = 2
_0xDB73.ClockTime = 14
_0xDB73.FogEnd = 100000
_0xDB73.GlobalShadows = true
_0xDB73.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
_0xDB73.Ambient = Color3.fromRGB(70, 70, 70)
end
end
local _0x9FC7 = _0x9576(_0x433E)
local _0x1623 = _0xEFC6(_0x9FC7,"Speed Value", 16, 250, 100, function(v)
_0x11B9.SpeedValue = v
if _0x3C4A then
local _0x6290 = _0xE791.Character
if _0x6290 then
local _0xA810 = _0x6290:FindFirstChildOfClass("Humanoid")
if _0xA810 then _0xA810.WalkSpeed = v end
end
end
end)
_0x1623.Visible = false
_0x1623.LayoutOrder = 2
local _0xFCFF = _0x8005(_0x9FC7,"Speed Hack", false, _0xEE1D,"SpeedHack", _0x1623)
_0xFCFF.LayoutOrder = 1
_0x8005(_0x0E16,"Item ESP", false, _0xCA5F,"ItemESP")
_0x8005(_0x0E16,"Gold ESP", false, _0x699A,"GoldESP")
_0x8005(_0x0E16,"Entity ESP", false, _0xE1B1,"EntityESP")
_0x8005(_0x0E16,"Door ESP", false, _0xF1AF,"DoorESP")
_0x8005(_0x0E16,"Chest ESP", false, _0xC3CB,"ChestESP")
_0x8005(_0x0E16,"Entity Chams", false, _0x42FF,"EntityChams")
_0x8005(_0x0E16,"Entity Warning", false, _0xB65D,"EntityNotifier")
local _0xAF0B = _0x9576(_0xA0AB)
local _0xBD65 = _0xEFC6(_0xAF0B,"FOV Value", 30, 120, 70, function(v)
_0x11B9.FOV = v
if _0x18F8 then _0x07DD.FieldOfView = v end
end)
_0xBD65.Visible = false
_0xBD65.LayoutOrder = 2
local _0x624E = _0x8005(_0xAF0B,"FOV", false, _0x8E4C,"FOV", _0xBD65)
_0x624E.LayoutOrder = 1
_0x8005(_0xA0AB,"Fullbright", false, _0x30A6,"Fullbright")
_0x8005(_0xA0AB,"NoClip", false, _0x27CB,"NoClip")
_0x8005(_0xA0AB,"Player Trail", false, _0xCB9D,"Trail")
_0x3865(_0x0E81,"Item ESP Color","Item", _0xEEC5)
_0x3865(_0x0E81,"Gold ESP Color","Gold", _0xEEC5)
_0x3865(_0x0E81,"Entity ESP Color","Entity", _0xEEC5)
_0x3865(_0x0E81,"Door ESP Color","Door", _0xEEC5)
_0x3865(_0x0E81,"Chest ESP Color","Chest", _0xEEC5)
local function _0x16BC()
local function _0x2B00(tbl)
for _, obj in pairs(tbl) do
local _0x103F = obj and obj:FindFirstChild("ScriptESP")
if _0x103F then _0x103F.FillTransparency = _0x11B9.ESPFill _0x103F.OutlineTransparency = _0x11B9.ESPOutline end
end
end
_0x2B00(_0x6F71)
_0x2B00(_0xC78C)
_0x2B00(_0xB14A)
_0x2B00(_0xD1EB)
_0x2B00(_0xE14B)
for _, chams in pairs(_0xE6AE) do
if chams and chams.Parent then chams.FillTransparency = _0x11B9.ChamsFill end
end
end
_0xEFC6(_0x0E81,"ESP Fill Transparency", 0, 100, math.floor(_0x11B9.ESPFill * 100), function(v)
_0x11B9.ESPFill = v / 100
_0x5DE6()
_0x16BC()
end)
_0xEFC6(_0x0E81,"ESP Outline Transparency", 0, 100, math.floor(_0x11B9.ESPOutline * 100), function(v)
_0x11B9.ESPOutline = v / 100
_0x5DE6()
_0x16BC()
end)
_0xEFC6(_0x0E81,"Chams Fill Transparency", 0, 100, math.floor(_0x11B9.ChamsFill * 100), function(v)
_0x11B9.ChamsFill = v / 100
_0x5DE6()
_0x16BC()
end)
_0x8005(_0x0E81,"Item ESP Names", _0x11B9.ESPShowNames, function(state)
_0x11B9.ESPShowNames = state
_0x5DE6()
_0x2A32()
end,"ESPShowNames")
local _0x0AE8 = Instance.new("Frame")
_0x0AE8.Size = UDim2.new(1, -6, 0, 240)
_0x0AE8.BackgroundColor3 = _0x54BA.Panel
_0x0AE8.BorderSizePixel = 0
_0x0AE8.Parent = _0x0E81
Instance.new("UICorner", _0x0AE8).CornerRadius = UDim.new(0, 8)
local _0x0B99 = Instance.new("UIGradient")
_0x0B99.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x54BA.Accent),
ColorSequenceKeypoint.new(1, _0x54BA.Panel),
})
_0x0B99.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.8),
NumberSequenceKeypoint.new(1, 0.6),
})
_0x0B99.Rotation = 0
_0x0B99.Parent = _0x0AE8
local _0x45D9 = Instance.new("TextLabel")
_0x45D9.Size = UDim2.new(1, -20, 0, 24)
_0x45D9.Position = UDim2.new(0, 14, 0, 6)
_0x45D9.BackgroundTransparency = 1
_0x45D9.Text ="UI Theme"_0x45D9.TextColor3 = _0x44D9.Text
_0x45D9.Font = Enum.Font.GothamBold
_0x45D9.TextSize = 12
_0x45D9.TextXAlignment = Enum.TextXAlignment.Left
_0x45D9.Parent = _0x0AE8
local _0x8534 = Instance.new("Frame")
_0x8534.Size = UDim2.new(1, -20, 1, -40)
_0x8534.Position = UDim2.new(0, 10, 0, 36)
_0x8534.BackgroundTransparency = 1
_0x8534.Parent = _0x0AE8
local _0x3E81 = Instance.new("UIListLayout")
_0x3E81.Padding = UDim.new(0, 2)
_0x3E81.SortOrder = Enum.SortOrder.LayoutOrder
_0x3E81.Parent = _0x8534
for themeKey, themeData in pairs(_0xD841) do
local _0x3FB9 = Instance.new("TextButton")
_0x3FB9.Size = UDim2.new(1, 0, 0, 18)
_0x3FB9.BackgroundColor3 = themeData.Accent
_0x3FB9.Text ="  ".. themeData.Name
_0x3FB9.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x3FB9.Font = Enum.Font.GothamBold
_0x3FB9.TextSize = 11
_0x3FB9.TextXAlignment = Enum.TextXAlignment.Left
_0x3FB9.AutoButtonColor = false
_0x3FB9.Parent = _0x8534
Instance.new("UICorner", _0x3FB9).CornerRadius = UDim.new(0, 5)
_0x3FB9.MouseButton1Click:Connect(function()
_0xA615 = themeKey
_0x896F()
_0x70E2("Applying ".. themeKey .."...", _0x54BA.Accent,"🎨")
task.wait(0.3)
if _0x7BE5 then _0x7BE5:Destroy() end
if _0xDBDD then _0xDBDD:Destroy() end
if _0xA40B then _0xA40B:Destroy() end
pcall(function()
loadstring(game:HttpGet("https://pastebin.com/raw/tjZXbEjf"))()
end)
end)
end
_0xEFC6(_0x0E81,"UI Scale", 50, 150, 100, function(v)
local _0x9ACA = v / 100
_0x00E1.Size = UDim2.new(0, 620 * _0x9ACA, 0, 460 * _0x9ACA)
end)
local _0xD97B = Instance.new("TextButton")
_0xD97B.Size = UDim2.new(1, -6, 0, 40)
_0xD97B.BackgroundColor3 = Color3.fromRGB(200, 30, 40)
_0xD97B.Text ="X  SHUT DOWN"_0xD97B.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xD97B.Font = Enum.Font.GothamBold
_0xD97B.TextSize = 13
_0xD97B.AutoButtonColor = false
_0xD97B.Parent = _0x0E81
Instance.new("UICorner", _0xD97B).CornerRadius = UDim.new(0, 8)
local _0x3CB8 = _0xF912.InputBegan:Connect(function(input, gp)
if gp then return end
for id, bind in pairs(_0x2D6D) do
if bind.Key and input.KeyCode == bind.Key then bind.Action() end
end
end)
local _0xB69A = _0xF912.InputBegan:Connect(function(input, gp)
if gp then return end
if input.KeyCode == Enum.KeyCode.RightShift then
_0xAEEC = not _0xAEEC
if _0xAEEC then
_0x00E1.Visible = true
_0x00E1.Size = UDim2.new(0, 620, 0, 0)
_0x1DB4:Create(_0x00E1, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
Size = UDim2.new(0, 620, 0, 460)
}):Play()
else
local _0xBBD3 = _0x1DB4:Create(_0x00E1, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
Size = UDim2.new(0, 620, 0, 0)
})
_0xBBD3:Play()
_0xBBD3.Completed:Connect(function() _0x00E1.Visible = false end)
end
end
end)
local function _0xFAFB()
if _0xAF0A then _0xAF0A:Disconnect() end
if _0xCF7E then _0xCF7E:Disconnect() end
if _0x737A then _0x737A:Disconnect() end
if _0x1625 then _0x1625:Disconnect() end
if _0x1F00 then _0x1F00:Disconnect() end
if _0x3CB8 then _0x3CB8:Disconnect() end
if _0xB69A then _0xB69A:Disconnect() end
if _0x7D63 then _0x7D63:Disconnect() end
if _0xAF5F then _0xAF5F:Disconnect() end
if _0xF86E then _0xF86E:Disconnect() end
if _0x4733 then _0x4733:Disconnect() end
if _0x65DB then _0x65DB:Disconnect() end
for id, _ in pairs(_0x2D6D) do _0x2D6D[id] = nil end
if _0x0C11 then _0x0C11:Destroy() end
for _, att in pairs(_0x22E5) do if att then att:Destroy() end end
_0x0D6C = false
_0xD7DC = false
_0x0667 = false
_0x4750 = false
_0x21D9 = false
_0x9C3F = false
_0x127A = false
_0x3C4A = false
_0x18F8 = false
_0xF627 = false
_0x6346 = false
_0xB22B(_0x6F71)
_0xB22B(_0xC78C)
_0xB22B(_0xB14A)
_0xB22B(_0xD1EB)
_0xB22B(_0xE14B)
for obj, chams in pairs(_0xE6AE) do if chams then chams:Destroy() end end
_0xE6AE = {}
_0xDB73.Brightness = 2
_0xDB73.ClockTime = 14
_0xDB73.GlobalShadows = true
_0xDB73.FogEnd = 100000
_0xDB73.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
_0xDB73.Ambient = Color3.fromRGB(70, 70, 70)
local _0x6290 = _0xE791.Character
if _0x6290 then
local _0xA810 = _0x6290:FindFirstChildOfClass("Humanoid")
if _0xA810 then _0xA810.WalkSpeed = 16 end
end
for _, obj in ipairs(workspace:GetDescendants()) do
if obj.Name =="ScriptESP"or obj.Name =="ScriptESPLabel"or obj.Name =="ScriptChams"then
obj:Destroy()
end
end
if _0x7BE5 then _0x7BE5:Destroy() end
if _0xDBDD then _0xDBDD:Destroy() end
if _0xA40B then _0xA40B:Destroy() end
print("[LIL CHEAT V 1.5.6] Script unloaded.")
end
_0xD97B.MouseButton1Click:Connect(function()
_0xD97B.Text ="Shutting down..."_0xD97B.BackgroundColor3 = Color3.fromRGB(120, 20, 30)
task.wait(0.3)
_0xFAFB()
end)
_0xD97B.MouseEnter:Connect(function()
_0x1DB4:Create(_0xD97B, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(255, 50, 60) }):Play()
end)
_0xD97B.MouseLeave:Connect(function()
_0x1DB4:Create(_0xD97B, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(200, 30, 40) }):Play()
end)
_0xE791.CharacterAdded:Connect(function()
task.wait(1)
if _0x3C4A then _0xEE1D(true) end
if _0xF627 then _0x27CB(true) end
if _0x18F8 then _0x07DD.FieldOfView = _0x11B9.FOV end
if _0xADD6 then _0x193B() end
end)
_0x58DA("Home")
_0x00E1.Size = UDim2.new(0, 0, 0, 0)
_0x1DB4:Create(_0x00E1, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
Size = UDim2.new(0, 620, 0, 460)
}):Play()
print("[LIL CHEAT V 1.5.6] Loaded! RightShift = toggle menu.")
