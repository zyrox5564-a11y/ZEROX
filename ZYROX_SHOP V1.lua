-- ZYROX SHOP UI (Cyber-Luxury Carbon & Liquid Gold - WarZ ESP + PC/Mobile Aimbot + Crosshair + Stealth Guard)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local RunService = game:GetService("RunService")
local StatsService = game:GetService("Stats")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VIM = game:GetService("VirtualInputManager")

local UI_FONT = "Montserrat"
local function E(name)
    local ok, v = pcall(function()
        return Enum.Font[name]
    end)
    return ok and v or Enum.Font.Gotham
end
local FontFamilies = {
    Montserrat = { R = E("Montserrat"), M = E("MontserratMedium"), B = E("MontserratBold") },
    BuilderSans = { R = E("BuilderSans"), M = E("BuilderSansMedium"), B = E("BuilderSansBold") },
    Gotham = { R = Enum.Font.Gotham, M = Enum.Font.GothamMedium, B = Enum.Font.GothamBold },
}
local FNT = FontFamilies[UI_FONT] or FontFamilies.Gotham

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local SOUND_ON = "rbxasset://sounds/switch.wav"
local SOUND_OFF = "rbxasset://sounds/button.wav"
local SOUND_FALLBACK = "rbxasset://sounds/electronicpingshort.wav"

local LOGO_URL = "https://cdn.discordapp.com/attachments/1568800731438518362/1585453294938103808/IMG_8593.png"
local LOGO_FALLBACK_URL = "https://media.discordapp.net/attachments/1568800731438518362/1585453294938103808/IMG_8593.png?ex=6b305af1&is=6b2f0971&hm=7e9366eaf84143e026b2c1a930cf0bf494992b929dee977b38330e1c372e36e9&format=png"
local LOGO_ASSET_ID = "rbxassetid://134788884575580"

do
    local fileName = "ZYROX_SHOP_Logo.png"
    if writefile and getcustomasset then
        local hasCached = false
        if isfile and readfile then
            local ok, exists = pcall(isfile, fileName)
            if ok and exists then
                local okRead, content = pcall(readfile, fileName)
                if okRead and content and #content > 100 then
                    hasCached = true
                end
            end
        end

        if not hasCached then
            local ok, data = pcall(function() return game:HttpGet(LOGO_URL) end)
            if not (ok and data and #data > 100) then
                ok, data = pcall(function() return game:HttpGet(LOGO_FALLBACK_URL) end)
            end
            if ok and data and #data > 100 then
                pcall(function() writefile(fileName, data) end)
                hasCached = true
            end
        end

        if hasCached then
            local okAsset, customAsset = pcall(getcustomasset, fileName)
            if okAsset and customAsset then
                LOGO_ASSET_ID = customAsset
            end
        end
    end
end

--==================================================
-- CONFIG (Auto Save / Auto Load)
--==================================================

local CONFIG_FILE = "ZYROX_SHOP_Config.json"

local Defaults = {
    Aimbot = false,
    AimMode = "Camera",
    AlwaysAim = false,
    AimKey = "MouseButton2",
    SilentAim = false,
    AutoFire = false,
    VisibleOnly = false,
    AimPart = "Head",
    AimOffsetX = 0,
    AimOffsetY = 0,
    AimFOV = 90,
    AimSmooth = 0.2,
    AimMaxDist = 1000,
    ShowFOV = true,
    FOVColor = "E4BA4C",
    AutoMed = false,
    MedKeep = 2,
    HealAt = 60,
    MedDelay = 4.3,
    Recoil = false,
    RecoilStrength = 70,
    Spread = false,
    SpreadStrength = 60,
    FastPick = false,
    PickRange = 40,
    PickSpeed = 0.12,
    FarmZombieSilent = false,
    FarmBossSilent = true,
    FarmFOV = 160,
    FarmMaxDist = 800,
    ESPZombies = true,
    ZombieDist = 600,
    ZombieColor = "46E088",
    BossColor = "FF5A5A",
    ESPZombieName = true,
    ESPZombieHealth = true,
    ESPZombieDist = true,
    PVPSilentAim = false,
    PVPFOV = 160,
    PVPMaxDist = 900,
    PVPHeadChance = 100,
    PVPTeamCheck = true,
    BodyToHead = false,
    BodyToHeadPart = "Head",
    BodyToHeadPlayersOnly = true,

    CrosshairEnabled = false,
    CrosshairStyle = "กากบาท + จุด (Cross + Dot)",
    CrosshairSize = 12,
    CrosshairColor = "46E088",

    MobileAimbot = false,
    MobileADSLock = false,
    MobileLockBtn = true,
    MobileBtnMode = "กดค้าง (Hold)",
    MobileBtnSize = 68,
    MobileBtnX = 0.84,
    MobileBtnY = 0.52,

    ESPPlayers = true,
    ESPName = true,
    ESPHealth = true,
    ESPDist = true,
    ESPHighlight = true,
    PlayerDist = 1000,
    PlayerColor = "FF5A5A",
    HighlightColor = "FF5A5A",
    WallCheckColor = true,
    WallHighlightColor = "B464FF",

    ESPItems = true,
    ItemDist = 400,
    ItemColor = "FFD250",

    ToggleKey = "Insert",
    SoundEnabled = true,
    StatsVisible = true,
    UIScalePercent = 100,
    LastTab = "Home",
    WindowVisible = true,
    Maximized = false,
    CollapsedSections = "",
    WindowX = 0.5,
    WindowY = 0.5,
    FloatX = 0.04,
    FloatY = 0.25,
    StatsX = 0.5,
    StatsY = 0.045,
}

local Config = {}
for k, v in pairs(Defaults) do
    Config[k] = v
end

local LoadedFromFile = false

local function LoadConfig()
    if not (isfile and readfile) then return end
    local ok, exists = pcall(isfile, CONFIG_FILE)
    if not (ok and exists) then return end
    pcall(function()
        local data = HttpService:JSONDecode(readfile(CONFIG_FILE))
        if type(data) == "table" then
            for k, v in pairs(Defaults) do
                if type(data[k]) == type(v) then
                    Config[k] = data[k]
                end
            end
            LoadedFromFile = true
        end
    end)
end

LoadConfig()
for _, k in ipairs({ "WindowX", "WindowY" }) do
    Config[k] = math.clamp(Config[k], 0.05, 0.95)
end
for _, k in ipairs({ "FloatX", "FloatY", "StatsX", "StatsY", "MobileBtnX", "MobileBtnY" }) do
    Config[k] = math.clamp(Config[k], 0.02, 0.98)
end
Config.UIScalePercent = math.clamp(Config.UIScalePercent, 60, 120)
Config.PlayerDist = math.clamp(Config.PlayerDist, 50, 3000)
Config.ItemDist = math.clamp(Config.ItemDist, 50, 1000)
Config.AimFOV = math.clamp(Config.AimFOV, 15, 300)
Config.AimSmooth = math.clamp(Config.AimSmooth, 0, 1)
Config.AimMaxDist = math.clamp(Config.AimMaxDist, 50, 3000)
Config.AimOffsetX = math.clamp(Config.AimOffsetX, -3, 3)
Config.AimOffsetY = math.clamp(Config.AimOffsetY, -3, 3)
Config.MobileBtnSize = math.clamp(Config.MobileBtnSize, 45, 110)
Config.CrosshairSize = math.clamp(Config.CrosshairSize, 4, 40)
Config.ZombieDist = math.clamp(Config.ZombieDist, 50, 2500)
Config.FarmFOV = math.clamp(Config.FarmFOV, 20, 400)
Config.FarmMaxDist = math.clamp(Config.FarmMaxDist, 50, 2500)

local SaveHooks = {}
local SaveToken = 0

local function Fire(state)
    for _, h in ipairs(SaveHooks) do
        pcall(h, state)
    end
end

local function WriteNow()
    if not writefile then return "unsupported" end
    local ok = pcall(function()
        writefile(CONFIG_FILE, HttpService:JSONEncode(Config))
    end)
    return ok and "saved" or "failed"
end

local function SaveConfig(instant)
    SaveToken = SaveToken + 1
    local token = SaveToken
    Fire("saving")
    local function commit()
        if token ~= SaveToken then return end
        local result = WriteNow()
        Fire(result)
        if result == "saved" then
            task.delay(1.8, function()
                if token == SaveToken then Fire("idle") end
            end)
        end
    end
    if instant then commit() else task.delay(0.3, commit) end
end

local function SetConfig(key, value)
    if Config[key] == value then return end
    Config[key] = value
    SaveConfig()
end

local function HexToColor3(hex, fallback)
    local ok, c = pcall(function()
        return Color3.fromHex(tostring(hex))
    end)
    return (ok and c) or fallback or Color3.new(1, 1, 1)
end

--==================================================
-- STEALTH GUARD & PANIC SYSTEM (Client Footprint Limiter)
--==================================================

local Guard = {
    Enabled = true,
    PanicActive = false,
    MaxSilentAngleDeg = 22,
    PanicKey = Enum.KeyCode.End,
}

local function HasSessionRequest()
    local sess = ReplicatedStorage:FindFirstChild("WarZSession")
    local req = sess and sess:FindFirstChild("Request")
    return req ~= nil
end

local function IsAngleWithinLimit(origin, currentDir, targetPos, maxDeg)
    if not origin or not targetPos then return false end
    local toTarget = targetPos - origin
    if toTarget.Magnitude < 0.01 then return false end
    local goalDir = toTarget.Unit
    local curDir = (currentDir and typeof(currentDir) == "Vector3" and currentDir.Magnitude > 0.01)
        and currentDir.Unit or goalDir
    local dot = math.clamp(curDir:Dot(goalDir), -1, 1)
    local deg = math.deg(math.acos(dot))
    return deg <= (maxDeg or 22)
end

local function CanModifySilentPayload(payload, origin, targetPos)
    if Guard.PanicActive then return false end
    local anySilent = Config.SilentAim or Config.PVPSilentAim or Config.BodyToHead or Config.FarmZombieSilent or Config.FarmBossSilent
    if not anySilent then return false end
    if Guard.Enabled and not HasSessionRequest() then return false end
    if type(payload) ~= "table" then return false end
    if payload.action ~= "Fire" and payload.action ~= "Intent" then return false end
    local maxDeg = (Config.PVPSilentAim or Config.BodyToHead) and math.max(Guard.MaxSilentAngleDeg or 22, 45) or (Guard.MaxSilentAngleDeg or 22)
    return IsAngleWithinLimit(origin, payload.direction, targetPos, maxDeg)
end

--==================================================
-- CYBER-LUXURY PALETTE (Carbon Obsidian & Liquid Gold)
--==================================================

local function RGB(r, g, b) return Color3.fromRGB(r, g, b) end

local Theme = {
    Bg = RGB(6, 6, 9),
    Surface = RGB(12, 12, 17),
    Surface2 = RGB(18, 18, 25),
    Stroke = RGB(38, 36, 46),
    Text = RGB(248, 247, 244),
    Sub = RGB(175, 172, 166),
    Muted = RGB(106, 104, 100),
    Accent = RGB(228, 186, 76),
    Accent2 = RGB(255, 232, 154),
    AccentDeep = RGB(148, 112, 32),
    OnAccent = RGB(12, 11, 8),
    Button = RGB(24, 24, 32),
}

local ColorSwatches = {
    { name = "แดง", hex = "FF5A5A" },
    { name = "ส้ม", hex = "FF9640" },
    { name = "ทอง", hex = "E4BA4C" },
    { name = "เขียว", hex = "46E088" },
    { name = "ฟ้า", hex = "3CE6FF" },
    { name = "น้ำเงิน", hex = "4D8CFF" },
    { name = "ม่วง", hex = "B464FF" },
    { name = "ชมพู", hex = "FF64C8" },
    { name = "ขาว", hex = "F5F5F5" },
}

--==================================================
-- UI HELPERS
--==================================================

local Orders = setmetatable({}, { __mode = "k" })
local function Next(parent)
    Orders[parent] = (Orders[parent] or 0) + 1
    return Orders[parent]
end

local function New(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function Corner(parent, radius)
    return New("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
end

local function Stroke(parent, color, thickness, transparency)
    return New("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, parent)
end

local function Pad(parent, l, r, t, b)
    return New("UIPadding", {
        PaddingLeft = UDim.new(0, l or 0),
        PaddingRight = UDim.new(0, r or 0),
        PaddingTop = UDim.new(0, t or 0),
        PaddingBottom = UDim.new(0, b or 0),
    }, parent)
end

local function List(parent, padding)
    return New("UIListLayout", {
        Padding = UDim.new(0, padding or 0),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, parent)
end

local function Text(parent, text, size, font, color, align)
    local l = New("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = text or "",
        TextSize = size or 13,
        Font = font or FNT.R,
        TextXAlignment = align or Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, parent)
    if type(color) == "string" then
        l.TextColor3 = Theme[color]
    elseif color then
        l.TextColor3 = color
    end
    return l
end

local function Tween(obj, t, props, style, dir)
    local tw = TweenService:Create(
        obj,
        TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
        props
    )
    tw:Play()
    return tw
end

local function Apply(obj, animate, props)
    if animate then
        Tween(obj, 0.16, props)
    else
        for k, v in pairs(props) do obj[k] = v end
    end
end

local function GoldGrad(parent, rotation)
    return New("UIGradient", {
        Rotation = rotation or 0,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.AccentDeep),
            ColorSequenceKeypoint.new(0.35, Theme.Accent),
            ColorSequenceKeypoint.new(0.65, Theme.Accent2),
            ColorSequenceKeypoint.new(1, Theme.Accent),
        }),
    }, parent)
end

local function AddHudBrackets(parent, size, col, trans)
    local sz = size or 8
    local c = col or Theme.Accent
    local tr = trans or 0.45
    local corners = {
        { ax = 0, ay = 0, px = 0, py = 0 },
        { ax = 1, ay = 0, px = 1, py = 0 },
        { ax = 0, ay = 1, px = 0, py = 1 },
        { ax = 1, ay = 1, px = 1, py = 1 },
    }
    for _, v in ipairs(corners) do
        New("Frame", {
            Size = UDim2.fromOffset(sz, 1),
            AnchorPoint = Vector2.new(v.ax, v.ay),
            Position = UDim2.new(v.px, 0, v.py, 0),
            BackgroundColor3 = c,
            BackgroundTransparency = tr,
            BorderSizePixel = 0,
            ZIndex = 6,
        }, parent)
        New("Frame", {
            Size = UDim2.fromOffset(1, sz),
            AnchorPoint = Vector2.new(v.ax, v.ay),
            Position = UDim2.new(v.px, 0, v.py, 0),
            BackgroundColor3 = c,
            BackgroundTransparency = tr,
            BorderSizePixel = 0,
            ZIndex = 6,
        }, parent)
    end
end

local function Panel(parent, size, class)
    local f = New(class or "Frame", { BorderSizePixel = 0, LayoutOrder = Next(parent) }, parent)
    if class == "TextButton" then
        f.Text = ""
        f.AutoButtonColor = false
    end
    if size then f.Size = size end
    f.BackgroundColor3 = Theme.Surface
    f.BackgroundTransparency = 0.04
    Corner(f, 12)
    Stroke(f, Theme.Stroke, 1, 0.3)
    return f
end

local function HoverRow(btn)
    local st = btn:FindFirstChildOfClass("UIStroke")
    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = Theme.Surface2
        if st then
            st.Color = Theme.Accent
            st.Transparency = 0.55
        end
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundColor3 = Theme.Surface
        if st then
            st.Color = Theme.Stroke
            st.Transparency = 0.3
        end
    end)
end

local function Tint(parent)
    local t = New("Frame", {
        Size = UDim2.fromScale(1, 1),
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, parent)
    Corner(t, 12)
    local g = GoldGrad(t, 25)
    g.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.9),
        NumberSequenceKeypoint.new(1, 1),
    })
    return t
end

local function IsPointer(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
end

local function IsMove(input)
    return input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
end

local function Icon(parent, kind, x, y)
    local box = New("Frame", {
        Size = UDim2.fromOffset(18, 18),
        Position = UDim2.fromOffset(x, y),
        BackgroundTransparency = 1,
    }, parent)
    local parts = {}
    local function rect(px, py, w, h, r, rot)
        local f = New("Frame", {
            Size = UDim2.fromOffset(w, h),
            Position = UDim2.fromOffset(px, py),
            BorderSizePixel = 0,
            Rotation = rot or 0,
        }, box)
        Corner(f, r or 1)
        parts[#parts + 1] = { f = f }
        return f
    end
    if kind == "grid" then
        rect(1, 1, 7, 7, 2)
        rect(10, 1, 7, 7, 2)
        rect(1, 10, 7, 7, 2)
        rect(10, 10, 7, 7, 2)
    elseif kind == "target" then
        local r = New("Frame", {
            Size = UDim2.fromOffset(14, 14),
            Position = UDim2.fromOffset(2, 2),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, box)
        Corner(r, 7)
        parts[#parts + 1] = { stroke = Stroke(r, Color3.new(1, 1, 1), 1.8, 0) }
        rect(8, 0, 2, 5, 1)
        rect(8, 13, 2, 5, 1)
        rect(0, 8, 5, 2, 1)
        rect(13, 8, 5, 2, 1)
    elseif kind == "plusbox" then
        local r = New("Frame", {
            Size = UDim2.fromOffset(14, 14),
            Position = UDim2.fromOffset(2, 2),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, box)
        Corner(r, 4)
        parts[#parts + 1] = { stroke = Stroke(r, Color3.new(1, 1, 1), 1.8, 0) }
        rect(8, 5, 2, 8, 1)
        rect(5, 8, 8, 2, 1)
    elseif kind == "bolt" then
        rect(8, 1, 5, 7, 1, 22)
        rect(5, 8, 7, 2, 1)
        rect(6, 10, 5, 7, 1, 22)
    elseif kind == "sliders" then
        rect(1, 2, 16, 2, 1)
        rect(1, 8, 11, 2, 1)
        rect(1, 14, 14, 2, 1)
    elseif kind == "close" then
        rect(1, 8, 16, 2, 1, 45)
        rect(1, 8, 16, 2, 1, -45)
    elseif kind == "max" then
        local r = New("Frame", {
            Size = UDim2.fromOffset(12, 12),
            Position = UDim2.fromOffset(3, 3),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, box)
        Corner(r, 3)
        parts[#parts + 1] = { stroke = Stroke(r, Color3.new(1, 1, 1), 2, 0) }
    else
        local r = New("Frame", {
            Size = UDim2.fromOffset(16, 16),
            Position = UDim2.fromOffset(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, box)
        Corner(r, 8)
        parts[#parts + 1] = { stroke = Stroke(r, Color3.new(1, 1, 1), 2, 0) }
        rect(7, 7, 4, 4, 2)
    end
    return function(c)
        for _, p in ipairs(parts) do
            if p.stroke then p.stroke.Color = c else p.f.BackgroundColor3 = c end
        end
    end
end

--==================================================
-- ROOT GUI & CLEANUP ENGINE
--==================================================

local Destroyed = false
local Env = (getgenv and getgenv()) or _G
local Screen, ToggleGui, StatsGui, EspGui, FovGui, CrosshairGui, MobileGui = nil, nil, nil, nil, nil, nil, nil
local oldNamecall = nil
local SilentHookSuccess = false
local firing = false
local HookedRemotes = {}
local dropState = { cache = {}, lastScan = 0 }
local zombieEntries = {}
local CurrentFarmTarget = nil

local Conns = {}
local function Track(c)
    Conns[#Conns + 1] = c
    return c
end

local ExtraRunning = true
local ExtraConns = {}
local ExtraState = nil
local ExtraFlags = {
    AutoMed = Config.AutoMed,
    Keep = Config.MedKeep,
    HealAt = Config.HealAt,
    MedDelay = Config.MedDelay,
    Recoil = Config.Recoil,
    RecoilStrength = Config.RecoilStrength,
    Spread = Config.Spread,
    SpreadStrength = Config.SpreadStrength,
    FastPick = Config.FastPick,
    PickRange = Config.PickRange,
    PickSpeed = Config.PickSpeed,
}

local function GetHiddenGuiParent()
    if gethui then
        local ok, ui = pcall(gethui)
        if ok and ui then return ui end
    end
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then return cg end
    return PlayerGui
end

local function UnloadScript()
    if Destroyed then return end
    Destroyed = true
    ExtraRunning = false

    pcall(function() RunService:UnbindFromRenderStep("ZYROX_Aimbot") end)

    if firing then
        firing = false
        pcall(function()
            local cam = workspace.CurrentCamera
            local vx = cam and cam.ViewportSize.X * 0.5 or 0
            local vy = cam and cam.ViewportSize.Y * 0.5 or 0
            VIM:SendMouseButtonEvent(vx, vy, 0, false, game, 1)
        end)
    end

    for _, c in ipairs(Conns) do
        pcall(function() c:Disconnect() end)
    end
    table.clear(Conns)

    for _, c in ipairs(ExtraConns) do
        pcall(function() c:Disconnect() end)
    end
    table.clear(ExtraConns)
    table.clear(dropState.cache)
        CurrentFarmTarget = nil
    for _, e in pairs(zombieEntries) do
        pcall(function() if e.bb then e.bb:Destroy() end end)
    end
    table.clear(zombieEntries)

    if type(restorefunction) == "function" then
        for _, entry in ipairs(HookedRemotes) do
            if type(entry.original) == "function" then
                pcall(function() restorefunction(entry.original) end)
            end
        end
        if type(oldNamecall) == "function" then
            pcall(function() restorefunction(oldNamecall) end)
        end
    end
    table.clear(HookedRemotes)
    Env.ZYROX_HOOKED_NAMECALL = false
    Env.ZYROX_UNLOADED = true

    pcall(function() if Screen then Screen:Destroy() end end)
    pcall(function() if ToggleGui then ToggleGui:Destroy() end end)
    pcall(function() if StatsGui then StatsGui:Destroy() end end)
    pcall(function() if EspGui then EspGui:Destroy() end end)
    pcall(function() if FovGui then FovGui:Destroy() end end)
    pcall(function() if CrosshairGui then CrosshairGui:Destroy() end end)
    pcall(function() if MobileGui then MobileGui:Destroy() end end)

    print("[ZYROX SHOP] Script completely unloaded & destroyed.")
end

pcall(function()
    RunService:UnbindFromRenderStep("ZYROX_Aimbot")
    local guiNames = {
        "ZYROX_SHOP_UI", "ZYROX_SHOP_Floating", "ZYROX_SHOP_Stats",
        "ZYROX_SHOP_ESP", "ZYROX_SHOP_FOV", "ZYROX_SHOP_Crosshair", "ZYROX_SHOP_Mobile"
    }
    for _, v in ipairs(PlayerGui:GetChildren()) do
        if table.find(guiNames, v.Name) then
            v:Destroy()
        end
    end
    local ep = GetHiddenGuiParent()
    if ep then
        for _, name in ipairs(guiNames) do
            local old = ep:FindFirstChild(name)
            if old then old:Destroy() end
        end
    end
end)

Env.ZYROX_UNLOADED = false

Screen = New("ScreenGui", {
    Name = "ZYROX_SHOP_UI",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 999998,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, GetHiddenGuiParent())

Screen.Destroying:Connect(function()
    if not Destroyed then
        UnloadScript()
    end
end)

--==================================================
-- CENTER CROSSHAIR OVERLAY (5 Styles + Size + Color)
--==================================================

CrosshairGui = New("ScreenGui", {
    Name = "ZYROX_SHOP_Crosshair",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 45,
    Enabled = Config.CrosshairEnabled,
}, GetHiddenGuiParent())

local CrosshairHolder = New("Frame", {
    Size = UDim2.fromOffset(100, 100),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    BackgroundTransparency = 1,
}, CrosshairGui)

local ChTop = New("Frame", { AnchorPoint = Vector2.new(0.5, 1), BorderSizePixel = 0 }, CrosshairHolder)
local ChBottom = New("Frame", { AnchorPoint = Vector2.new(0.5, 0), BorderSizePixel = 0 }, CrosshairHolder)
local ChLeft = New("Frame", { AnchorPoint = Vector2.new(1, 0.5), BorderSizePixel = 0 }, CrosshairHolder)
local ChRight = New("Frame", { AnchorPoint = Vector2.new(0, 0.5), BorderSizePixel = 0 }, CrosshairHolder)
local ChDot = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BorderSizePixel = 0 }, CrosshairHolder)
Corner(ChDot, 999)

local ChRing = New("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
}, CrosshairHolder)
Corner(ChRing, 999)
local ChRingStroke = Stroke(ChRing, Color3.new(1, 1, 1), 2, 0)

for _, arm in ipairs({ ChTop, ChBottom, ChLeft, ChRight, ChDot }) do
    Stroke(arm, Color3.new(0, 0, 0), 1, 0.35)
end

local function RebuildCrosshair()
    CrosshairGui.Enabled = (not Guard.PanicActive) and Config.CrosshairEnabled
    local col = HexToColor3(Config.CrosshairColor, RGB(70, 224, 136))
    local sz = math.clamp(Config.CrosshairSize or 12, 4, 40)
    local style = tostring(Config.CrosshairStyle or "กากบาท + จุด (Cross + Dot)")
    local thick = math.max(2, math.floor(sz / 6))
    local gap = math.max(3, math.floor(sz * 0.35))

    for _, arm in ipairs({ ChTop, ChBottom, ChLeft, ChRight, ChDot }) do
        arm.BackgroundColor3 = col
        arm.Visible = false
    end
    ChRing.Visible = false
    ChRingStroke.Color = col

    if style == "กากบาท (Cross)" then
        ChTop.Visible = true; ChBottom.Visible = true; ChLeft.Visible = true; ChRight.Visible = true
        ChTop.Size = UDim2.fromOffset(thick, sz); ChTop.Position = UDim2.new(0.5, 0, 0.5, -gap)
        ChBottom.Size = UDim2.fromOffset(thick, sz); ChBottom.Position = UDim2.new(0.5, 0, 0.5, gap)
        ChLeft.Size = UDim2.fromOffset(sz, thick); ChLeft.Position = UDim2.new(0.5, -gap, 0.5, 0)
        ChRight.Size = UDim2.fromOffset(sz, thick); ChRight.Position = UDim2.new(0.5, gap, 0.5, 0)
    elseif style == "กากบาท + จุด (Cross + Dot)" then
        ChTop.Visible = true; ChBottom.Visible = true; ChLeft.Visible = true; ChRight.Visible = true; ChDot.Visible = true
        ChTop.Size = UDim2.fromOffset(thick, sz); ChTop.Position = UDim2.new(0.5, 0, 0.5, -gap)
        ChBottom.Size = UDim2.fromOffset(thick, sz); ChBottom.Position = UDim2.new(0.5, 0, 0.5, gap)
        ChLeft.Size = UDim2.fromOffset(sz, thick); ChLeft.Position = UDim2.new(0.5, -gap, 0.5, 0)
        ChRight.Size = UDim2.fromOffset(sz, thick); ChRight.Position = UDim2.new(0.5, gap, 0.5, 0)
        local dotSz = math.max(3, thick + 1)
        ChDot.Size = UDim2.fromOffset(dotSz, dotSz)
    elseif style == "จุด (Dot)" then
        ChDot.Visible = true
        local dotSz = math.max(4, math.floor(sz * 0.55))
        ChDot.Size = UDim2.fromOffset(dotSz, dotSz)
    elseif style == "วงกลม (Circle)" then
        ChRing.Visible = true
        local d = sz * 2
        ChRing.Size = UDim2.fromOffset(d, d)
        ChRingStroke.Thickness = thick
    elseif style == "ตัว T (T-Shape)" then
        ChBottom.Visible = true; ChLeft.Visible = true; ChRight.Visible = true
        ChBottom.Size = UDim2.fromOffset(thick, sz); ChBottom.Position = UDim2.new(0.5, 0, 0.5, gap)
        ChLeft.Size = UDim2.fromOffset(sz, thick); ChLeft.Position = UDim2.new(0.5, -gap, 0.5, 0)
        ChRight.Size = UDim2.fromOffset(sz, thick); ChRight.Position = UDim2.new(0.5, gap, 0.5, 0)
    end
end

RebuildCrosshair()

--==================================================
-- AIMBOT & SILENT AIM ENGINE
--==================================================

local CurrentTarget = nil
local MobileLocked = false
local HasMouseMoveRel = (type(mousemoverel) == "function")
local LockedTarget = nil
local UserGameSettings = nil
pcall(function()
    UserGameSettings = UserSettings():GetService("UserGameSettings")
end)

local function GetAimPart(char, mode)
    if not char then return nil end
    local dv = char:FindFirstChild("WarZDamageVolumes69")
    if mode == "Head" then
        local h = char:FindFirstChild("Head")
        if h and h:IsA("BasePart") then return h end
        if dv then
            local b = dv:FindFirstChild("Bip01_Head")
            if b and b:IsA("BasePart") then return b end
        end
    elseif mode == "Neck" then
        if dv then
            local b = dv:FindFirstChild("Bip01_Neck")
            if b and b:IsA("BasePart") then return b end
        end
    elseif mode == "Chest" then
        if dv then
            local b = dv:FindFirstChild("Bip01_Spine2") or dv:FindFirstChild("Bip01_Spine1")
            if b and b:IsA("BasePart") then return b end
        end
    end
    return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end

local function IsPlayerCharacter(model)
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl.Character == model then
            return true
        end
    end
    return false
end

local function ClassifyInfected(model)
    if not model or not model:IsA("Model") or model == LocalPlayer.Character then
        return nil
    end
    if IsPlayerCharacter(model) then
        return nil
    end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then
        return nil
    end
    local head = GetAimPart(model, "Head")
    if not head then
        return nil
    end

    local nameL = string.lower(model.Name)
    local isBoss = (model:GetAttribute("IsBoss") == true)
        or (model:GetAttribute("Boss") == true)
        or (string.find(nameL, "boss", 1, true) ~= nil)
        or (string.find(nameL, "mutant", 1, true) ~= nil)
        or (string.find(nameL, "juggernaut", 1, true) ~= nil)
        or (hum.MaxHealth >= 500)

    local isZombie = isBoss
        or (model:GetAttribute("Zombie") == true)
        or (model:GetAttribute("Infected") == true)
        or (string.find(nameL, "zombie", 1, true) ~= nil)
        or (string.find(nameL, "walker", 1, true) ~= nil)
        or (string.find(nameL, "infected", 1, true) ~= nil)
        or (model:FindFirstChild("WarZDamageVolumes69") ~= nil)
        or (model.Parent and string.find(string.lower(model.Parent.Name), "zombie", 1, true) ~= nil)

    if not isZombie then
        return nil
    end
    return isBoss and "Boss" or "Zombie", hum, head
end

local function CollectInfectedModels()
    local out = {}
    local folders = {
        workspace:FindFirstChild("Zombies"),
        workspace:FindFirstChild("Infected"),
        workspace:FindFirstChild("Bosses"),
        workspace:FindFirstChild("Enemies"),
    }
    local seen = {}
    for _, folder in ipairs(folders) do
        if folder then
            for _, m in ipairs(folder:GetChildren()) do
                if m:IsA("Model") and not seen[m] then
                    seen[m] = true
                    out[#out + 1] = m
                end
            end
        end
    end
    for _, m in ipairs(workspace:GetChildren()) do
        if m:IsA("Model") and not seen[m] then
            seen[m] = true
            out[#out + 1] = m
        end
    end
    return out
end

local function GetBestFarmTarget(cam, center2D, fovRadiusPx)
    if Guard.PanicActive then return nil end
    if not (Config.FarmZombieSilent or Config.FarmBossSilent) then return nil end

    local camPos = cam.CFrame.Position
    local maxD = Config.FarmMaxDist
    local best, bestPxDist = nil, fovRadiusPx

    for _, model in ipairs(CollectInfectedModels()) do
        local kind, hum, part = ClassifyInfected(model)
        if kind and hum and part then
            local allowed = (kind == "Boss" and Config.FarmBossSilent) or (kind == "Zombie" and Config.FarmZombieSilent)
            if allowed then
                local pos = part.Position
                local dist = (pos - camPos).Magnitude
                if dist <= maxD then
                    local sp, onScr = cam:WorldToViewportPoint(pos)
                    if onScr and sp.Z > 0 then
                        local pxDist = (Vector2.new(sp.X, sp.Y) - center2D).Magnitude
                        if pxDist <= bestPxDist then
                            best = {
                                kind = kind,
                                model = model,
                                part = part,
                                aimPos = pos,
                                dist = dist,
                            }
                            bestPxDist = pxDist
                        end
                    end
                end
            end
        end
    end
    return best
end

local function GetAdjustedTargetPos(cam, part)
    local pos = part.Position
    local ox = Config.AimOffsetX or 0
    local oy = Config.AimOffsetY or 0
    if (ox ~= 0 or oy ~= 0) and cam then
        local cf = cam.CFrame
        pos = pos + (cf.RightVector * ox) + (cf.UpVector * oy)
    end
    return pos
end

local AimRayParams = RaycastParams.new()
AimRayParams.FilterType = Enum.RaycastFilterType.Exclude
AimRayParams.IgnoreWater = true

local function IsAimVisible(fromPos, part, char)
    AimRayParams.FilterDescendantsInstances = { LocalPlayer.Character, char }
    local res = workspace:Raycast(fromPos, part.Position - fromPos, AimRayParams)
    if not res then return true end
    return res.Instance:IsDescendantOf(char)
end

local function IsTargetStillValid(t, cam, camPos, center2D, fovRadiusPx, maxD)
    if not t or not t.pl or not t.pl.Parent then return false end
    local char = t.pl.Character
    if not char or not char.Parent then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local part = GetAimPart(char, Config.AimPart)
    if not hum or hum.Health <= 0 or not part then return false end

    local aimPos = GetAdjustedTargetPos(cam, part)
    local dist = (aimPos - camPos).Magnitude
    if dist > maxD then return false end

    local sp, onScr = cam:WorldToViewportPoint(aimPos)
    if not onScr or sp.Z <= 0 then return false end

    local screenPos2D = Vector2.new(sp.X, sp.Y)
    if (screenPos2D - center2D).Magnitude > (fovRadiusPx * 1.6) then
        return false
    end

    if Config.VisibleOnly and not IsAimVisible(camPos, part, char) then return false end

    t.char = char
    t.part = part
    t.aimPos = aimPos
    t.dist = dist
    t.screenPos = screenPos2D
    return true
end

local function GetBestTarget(cam, center2D, fovRadiusPx)
    local camPos = cam.CFrame.Position
    local maxD = Config.AimMaxDist
    local best, bestPxDist = nil, fovRadiusPx

    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LocalPlayer then
            local char = pl.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                local part = GetAimPart(char, Config.AimPart)
                if hum and hum.Health > 0 and part then
                    local aimPos = GetAdjustedTargetPos(cam, part)
                    local worldDist = (aimPos - camPos).Magnitude
                    if worldDist <= maxD then
                        local screenPos, onScreen = cam:WorldToViewportPoint(aimPos)
                        if onScreen and screenPos.Z > 0 then
                            local target2D = Vector2.new(screenPos.X, screenPos.Y)
                            local pxDist = (target2D - center2D).Magnitude
                            if pxDist <= bestPxDist then
                                if (not Config.VisibleOnly) or IsAimVisible(camPos, part, char) then
                                    best = {
                                        pl = pl,
                                        char = char,
                                        part = part,
                                        aimPos = aimPos,
                                        dist = worldDist,
                                        screenPos = target2D,
                                    }
                                    bestPxDist = pxDist
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end

local function SanitizeSpreadPayload(payload)
    if Guard.PanicActive or type(payload) ~= "table" or not ExtraFlags.Spread then return end
    local k = (ExtraFlags.SpreadStrength or 0) / 100
    for key, val in pairs(payload) do
        if type(key) == "string" and type(val) == "number" then
            local lk = key:lower()
            if lk:find("spread") or lk:find("cone") or lk:find("recoil")
                or lk:find("bloom") or lk:find("deviation") then
                payload[key] = val * (1 - k)
            end
        end
    end
end

local PVPState = {
    LastTarget = nil,
}

local function PVP_GetHeadPart(char)
    if not char then return nil end
    local choice = Config.BodyToHeadPart or "Head"
    if choice == "Random" then
        choice = (math.random() < 0.75) and "Head" or "HumanoidRootPart"
    end
    if choice == "Neck" then
        return char:FindFirstChild("Neck") or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
    end
    return char:FindFirstChild(choice) or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end

local function PVP_IsEnemyPlayer(plr)
    if not plr or plr == LocalPlayer then return false end
    if Config.PVPTeamCheck and LocalPlayer.Team and plr.Team and plr.Team == LocalPlayer.Team then
        return false
    end
    local char = plr.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    return char:FindFirstChild("Head") ~= nil or char:FindFirstChild("HumanoidRootPart") ~= nil
end

local function PVP_FindBestTarget()
    local cam = workspace.CurrentCamera
    local myChar = LocalPlayer.Character
    local myRoot = myChar and (myChar:FindFirstChild("Head") or myChar:FindFirstChild("HumanoidRootPart"))
    if not cam or not myRoot then return nil end

    local center = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
    local bestPart, bestDist2D = nil, Config.PVPFOV or 160

    for _, plr in ipairs(Players:GetPlayers()) do
        if PVP_IsEnemyPlayer(plr) then
            local char = plr.Character
            local aimPart = PVP_GetHeadPart(char)
            if aimPart then
                local dist3D = (aimPart.Position - myRoot.Position).Magnitude
                if dist3D <= (Config.PVPMaxDist or 900) then
                    local screenPos, onScreen = cam:WorldToViewportPoint(aimPart.Position)
                    if onScreen and screenPos.Z > 0 then
                        local dist2D = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                        if dist2D <= bestDist2D then
                            bestDist2D = dist2D
                            bestPart = aimPart
                        end
                    end
                end
            end
        end
    end

    PVPState.LastTarget = bestPart
    return bestPart
end

local function PVP_RollHeadshot()
    local chance = math.clamp(tonumber(Config.PVPHeadChance) or 100, 0, 100)
    return math.random(1, 100) <= chance
end

-- เรียกใช้ฟังก์ชันนี้ใน Hook ยิงของคุณ:
-- 1) กระสุนดูดหัวผู้เล่น: คืนค่า Part เป้าหมาย (หรือ nil ถ้าไม่เข้าเงื่อนไข)
local function PVP_ResolveSilentTarget(fallbackPart)
    if Guard and Guard.PanicActive then return fallbackPart end

    -- ยิงตัวเข้าหัว (Body-to-Head Redirect)
    if Config.BodyToHead and fallbackPart and fallbackPart.Parent then
        local model = fallbackPart:FindFirstAncestorOfClass("Model")
        local plr = model and Players:GetPlayerFromCharacter(model)
        if (not Config.BodyToHeadPlayersOnly) or (plr and PVP_IsEnemyPlayer(plr)) then
            if PVP_RollHeadshot() then
                local head = PVP_GetHeadPart(model)
                if head then return head end
            end
        end
    end

    -- กระสุนดูดหัวผู้เล่น (Player Silent Aim)
    if Config.PVPSilentAim then
        local target = PVP_FindBestTarget()
        if target and PVP_RollHeadshot() then
            return target
        end
    end

    return fallbackPart
end

-- Silent Aim + Spread Hook (WarZSession.Request) with Angle & Duplicate-Hook Guard
task.spawn(function()
    if Env.ZYROX_HOOKED_NAMECALL then
        SilentHookSuccess = true
        return
    end
    local sess, fireRemote
    for _ = 1, 20 do
        if Destroyed or Env.ZYROX_UNLOADED then return end
        sess = ReplicatedStorage:FindFirstChild("WarZSession")
        fireRemote = sess and sess:FindFirstChild("Request")
        if fireRemote then break end
        task.wait(0.5)
    end
    if fireRemote
        and type(hookmetamethod) == "function"
        and type(getnamecallmethod) == "function"
        and type(checkcaller) == "function" then
        local okHook, errHook = pcall(function()
            local prev
            prev = hookmetamethod(game, "__namecall", function(self, ...)
                local method = getnamecallmethod()
                if not Destroyed and not Env.ZYROX_UNLOADED
                    and not checkcaller() and self == fireRemote
                    and (method == "FireServer" or method == "InvokeServer") then
                    local args = table.pack(...)
                    local payload = args[1]
                                            if type(payload) == "table" then
                            SanitizeSpreadPayload(payload)
                            local cam = workspace.CurrentCamera
                            local origin = payload.origin or (cam and cam.CFrame.Position)

                            local applied = false
                            if Config.SilentAim then
                                local t = CurrentTarget
                                if t and t.part and t.part.Parent then
                                    local resolvedPart = t.part
                                    if type(PVP_ResolveSilentTarget) == "function" then
                                        local okP, resP = pcall(PVP_ResolveSilentTarget, t.part)
                                        if okP and resP and resP.Parent then
                                            resolvedPart = resP
                                        end
                                    end
                                    local targetPos = cam and GetAdjustedTargetPos(cam, resolvedPart) or resolvedPart.Position
                                    if CanModifySilentPayload(payload, origin, targetPos) then
                                        local dir = targetPos - origin
                                        if dir.Magnitude > 0.01 then
                                            payload.direction = dir.Unit
                                            payload.aim = true
                                            applied = true
                                        end
                                    end
                                end
                            end

                            if not applied and (Config.PVPSilentAim or Config.BodyToHead) then
                                local pvpPart = nil
                                if type(PVP_ResolveSilentTarget) == "function" then
                                    local fallback = (CurrentTarget and CurrentTarget.part) or nil
                                    local okP, resP = pcall(PVP_ResolveSilentTarget, fallback)
                                    if okP and resP and resP.Parent then
                                        pvpPart = resP
                                    end
                                end
                                if pvpPart then
                                    local targetPos = cam and GetAdjustedTargetPos(cam, pvpPart) or pvpPart.Position
                                    if CanModifySilentPayload(payload, origin, targetPos) then
                                        local dir = targetPos - origin
                                        if dir.Magnitude > 0.01 then
                                            payload.direction = dir.Unit
                                            payload.aim = true
                                            payload.targetPart = pvpPart
                                            payload.hitPart = pvpPart
                                            payload.position = targetPos
                                            applied = true
                                        end
                                    end
                                end
                            end

                            if not applied and (Config.FarmZombieSilent or Config.FarmBossSilent) then
                                local ft = CurrentFarmTarget
                                if ft and ft.part and ft.part.Parent then
                                    local farmPart = ft.part
                                    if Config.BodyToHead and (not Config.BodyToHeadPlayersOnly) and type(PVP_GetHeadPart) == "function" and ft.model then
                                        local okH, hPart = pcall(PVP_GetHeadPart, ft.model)
                                        if okH and hPart and hPart.Parent then
                                            farmPart = hPart
                                        end
                                    end
                                    local targetPos = farmPart.Position
                                    if CanModifySilentPayload(payload, origin, targetPos) then
                                        local dir = targetPos - origin
                                        if dir.Magnitude > 0.01 then
                                            payload.direction = dir.Unit
                                            payload.aim = true
                                        end
                                    end
                                end
                            end
                        end
                    return prev(self, table.unpack(args, 1, args.n))
                end
                return prev(self, ...)
            end)
            oldNamecall = prev
            Env.ZYROX_HOOKED_NAMECALL = true
            SilentHookSuccess = true
        end)
        if not okHook then
            warn("[ZYROX SHOP] Silent Aim hook failed: " .. tostring(errHook))
        end
    end
end)

-- FOV Circle Overlay
FovGui = New("ScreenGui", {
    Name = "ZYROX_SHOP_FOV",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 40,
    Enabled = false,
}, GetHiddenGuiParent())

local FovCircle = New("Frame", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(Config.AimFOV * 2, Config.AimFOV * 2),
}, FovGui)
Corner(FovCircle, 9999)
local FovStroke = Stroke(FovCircle, HexToColor3(Config.FOVColor, Theme.Accent), 1.5, 0.3)

local function IsAimKeyHeld()
    local k = tostring(Config.AimKey or "MouseButton2")
    if string.sub(k, 1, 11) == "MouseButton" then
        local mb = Enum.UserInputType[k]
        return mb ~= nil and UIS:IsMouseButtonPressed(mb)
    end
    local kc = Enum.KeyCode[k]
    return kc ~= nil and UIS:IsKeyDown(kc)
end

local NormalFOV = 70
local function IsMobileAiming(cam)
    if cam.FieldOfView >= 68 then
        NormalFOV = cam.FieldOfView
    end
    if cam.FieldOfView < (NormalFOV - 4) then
        return true
    end
    if UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        return true
    end
    local char = LocalPlayer.Character
    if char and (char:GetAttribute("Aiming") == true or char:GetAttribute("IsAiming") == true) then
        return true
    end
    return false
end

local function ComputeMouseDelta(cam, center2D, target2D, dt)
    local delta = target2D - center2D
    local smooth = Config.AimSmooth
    local stepDt = math.clamp(dt or 0.016, 0.001, 0.1)
    local alpha = (smooth <= 0) and 1 or math.clamp(1 - math.exp(-((1.05 - smooth) * 26) * stepDt), 0.05, 1)

    if UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
        local vh = cam.ViewportSize.Y
        local fov = math.max(cam.FieldOfView, 1)
        local f = (vh * 0.5) / math.max(math.tan(math.rad(fov * 0.5)), 0.01)
        local sens = (UserGameSettings and UserGameSettings.MouseSensitivity) or 1
        local scale = 1 / math.max(f * 0.0035 * sens, 0.2)
        return delta.X * scale * alpha, delta.Y * scale * alpha
    end
    return delta.X * alpha, delta.Y * alpha
end

local function ApplyCameraLock(cam, center2D, target2D, aimPos, dt)
    if HasMouseMoveRel and UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
        local dx, dy = ComputeMouseDelta(cam, center2D, target2D, dt)
        mousemoverel(dx, dy)
        return
    end

    local camPos = cam.CFrame.Position
    local goal = CFrame.lookAt(camPos, aimPos)
    local smooth = Config.AimSmooth
    local stepDt = math.clamp(dt or 0.016, 0.001, 0.1)
    local alpha = (smooth <= 0) and 1 or math.clamp(1 - math.exp(-((1.05 - smooth) * 24) * stepDt), 0.06, 1)
    cam.CFrame = cam.CFrame:Lerp(goal, alpha)
end

local function ApplyMouseLock(cam, center2D, target2D, dt)
    if not HasMouseMoveRel then return false end
    local dx, dy = ComputeMouseDelta(cam, center2D, target2D, dt)
    mousemoverel(dx, dy)
    return true
end

local lastFovRadius = -1

local function ReleaseAutoFire(centerX, centerY)
    if not firing then return end
    firing = false
    pcall(function()
        VIM:SendMouseButtonEvent(centerX or 0, centerY or 0, 0, false, game, 1)
    end)
end

local function StepAimbot(dt)
    if Destroyed or Env.ZYROX_UNLOADED then return end

    local cam = workspace.CurrentCamera
    local center2D = cam and Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5) or Vector2.zero

    local activeMode = (not Guard.PanicActive) and (Config.Aimbot or Config.SilentAim or Config.PVPSilentAim or Config.BodyToHead or Config.MobileAimbot)
    local farmActive = (not Guard.PanicActive) and (Config.FarmZombieSilent or Config.FarmBossSilent)
    if cam and farmActive then
        CurrentFarmTarget = GetBestFarmTarget(cam, center2D, Config.FarmFOV)
    else
        CurrentFarmTarget = nil
    end
    local showCircle = activeMode and Config.ShowFOV
    FovGui.Enabled = showCircle

    local myChar = LocalPlayer.Character
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    local blockedInput = (UIS:GetFocusedTextBox() ~= nil) or (myHum ~= nil and myHum.Health <= 0)

    if not activeMode or not cam or blockedInput then
        CurrentTarget = nil
        LockedTarget = nil
        ReleaseAutoFire(center2D.X, center2D.Y)
        return
    end

    local fovRadiusPx = Config.AimFOV
    if showCircle and fovRadiusPx ~= lastFovRadius then
        lastFovRadius = fovRadiusPx
        FovCircle.Size = UDim2.fromOffset(fovRadiusPx * 2, fovRadiusPx * 2)
    end

    local pcKeyOk = Config.AlwaysAim or IsAimKeyHeld()
    local mobAdsOk = Config.MobileADSLock and IsMobileAiming(cam)
    local mobKeyOk = mobAdsOk or (Config.MobileBtnMode == "ล็อคอัตโนมัติ (Auto)") or MobileLocked
    local holdingLock = (Config.Aimbot and pcKeyOk) or (Config.MobileAimbot and mobKeyOk)

    local maxD = Config.AimMaxDist
    local camPos = cam.CFrame.Position

    local t = nil
    if holdingLock and IsTargetStillValid(LockedTarget, cam, camPos, center2D, fovRadiusPx, maxD) then
        t = LockedTarget
    end

    if not t then
        t = GetBestTarget(cam, center2D, fovRadiusPx)
        LockedTarget = holdingLock and t or nil
    end

    CurrentTarget = t

    local pcWantAim = Config.Aimbot and t ~= nil and pcKeyOk
    local mobWantAim = Config.MobileAimbot and t ~= nil and mobKeyOk
    local wantAim = pcWantAim or mobWantAim

    if wantAim and not Config.SilentAim then
        if mobWantAim and not pcWantAim then
            ApplyCameraLock(cam, center2D, t.screenPos, t.aimPos, dt)
        elseif Config.AimMode == "Mouse" then
            if not ApplyMouseLock(cam, center2D, t.screenPos, dt) then
                ApplyCameraLock(cam, center2D, t.screenPos, t.aimPos, dt)
            end
        else
            ApplyCameraLock(cam, center2D, t.screenPos, t.aimPos, dt)
        end
    end

    local wantShoot = (not Guard.PanicActive) and Config.AutoFire and t ~= nil and (wantAim or (Config.SilentAim and (pcKeyOk or mobKeyOk)))
    if wantShoot then
        if not firing then
            firing = true
            pcall(function()
                VIM:SendMouseButtonEvent(center2D.X, center2D.Y, 0, true, game, 1)
            end)
        end
    else
        ReleaseAutoFire(center2D.X, center2D.Y)
    end
end

RunService:BindToRenderStep("ZYROX_Aimbot", Enum.RenderPriority.Last.Value, StepAimbot)

--==================================================
-- ESP ENGINE (WARZ 66Z - Players & Items + Custom Colors & Distance)
--==================================================

EspGui = New("ScreenGui", {
    Name = "ZYROX_SHOP_ESP",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 50,
}, GetHiddenGuiParent())

local okCat, ItemCatalog = pcall(function()
    local sess = ReplicatedStorage:FindFirstChild("WarZSession")
    local cat = sess and sess:FindFirstChild("ItemCatalog")
    if cat and cat:IsA("ModuleScript") then
        return require(cat)
    end
    return nil
end)

local function GetItemName(id)
    if okCat and ItemCatalog and type(ItemCatalog.get) == "function" then
        local ok2, info = pcall(ItemCatalog.get, id)
        if ok2 and type(info) == "table" then
            return info.name or info.displayName or info.label or ("Item " .. tostring(id))
        end
    end
    return "Item " .. tostring(id)
end

local function GetHeadPart(char)
    if not char then return nil end
    local h = char:FindFirstChild("Head")
    if h and h:IsA("BasePart") then return h end
    local dv = char:FindFirstChild("WarZDamageVolumes69")
    if dv then
        local b = dv:FindFirstChild("Bip01_Head")
        if b and b:IsA("BasePart") then return b end
    end
    return char:FindFirstChild("HumanoidRootPart")
end

local function NewEspEntry(adornee, color, nameText)
    local bb = Instance.new("BillboardGui")
    bb.Name = "ZYROX_ESP"
    bb.Adornee = adornee
    bb.AlwaysOnTop = true
    bb.MaxDistance = 3000
    bb.Size = UDim2.fromOffset(190, 54)
    bb.StudsOffsetWorldSpace = Vector3.new(0, 2.6, 0)
    bb.Parent = EspGui

    local nameLbl = Instance.new("TextLabel")
    nameLbl.BackgroundTransparency = 1
    nameLbl.Size = UDim2.new(1, 0, 0, 18)
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 14
    nameLbl.TextColor3 = color
    nameLbl.TextStrokeTransparency = 0.35
    nameLbl.Text = nameText
    nameLbl.Parent = bb

    local distLbl = Instance.new("TextLabel")
    distLbl.BackgroundTransparency = 1
    distLbl.Position = UDim2.fromOffset(0, 18)
    distLbl.Size = UDim2.new(1, 0, 0, 16)
    distLbl.Font = Enum.Font.Gotham
    distLbl.TextSize = 12
    distLbl.TextColor3 = Color3.fromRGB(230, 230, 230)
    distLbl.TextStrokeTransparency = 0.4
    distLbl.Text = ""
    distLbl.Parent = bb

    local hpBack = Instance.new("Frame")
    hpBack.Position = UDim2.fromOffset(35, 40)
    hpBack.Size = UDim2.fromOffset(120, 6)
    hpBack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    hpBack.BorderSizePixel = 0
    hpBack.Parent = bb

    local hpFill = Instance.new("Frame")
    hpFill.Size = UDim2.fromScale(1, 1)
    hpFill.BackgroundColor3 = Color3.fromRGB(60, 220, 120)
    hpFill.BorderSizePixel = 0
    hpFill.Parent = hpBack

    return { bb = bb, name = nameLbl, dist = distLbl, hpBack = hpBack, hpFill = hpFill }
end

local playerEntries, itemEntries, highlights = {}, {}, {}

Track(Players.PlayerRemoving:Connect(function(pl)
    local e = playerEntries[pl]
    if e then
        pcall(function() e.bb:Destroy() end)
        playerEntries[pl] = nil
    end
    local char = pl.Character
    if char and highlights[char] then
        pcall(function() highlights[char]:Destroy() end)
        highlights[char] = nil
    end
end))

local function EnsureHighlight(char, color)
    local hl = highlights[char]
    if not hl or not hl.Parent then
        hl = Instance.new("Highlight")
        hl.Name = "ZYROX_HL"
        hl.Adornee = char
        hl.FillTransparency = 0.75
        hl.OutlineTransparency = 0
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = EspGui
        highlights[char] = hl
    end
    hl.FillColor = color
    hl.OutlineColor = color
    return hl
end

local WallRayParams = RaycastParams.new()
WallRayParams.FilterType = Enum.RaycastFilterType.Exclude
WallRayParams.IgnoreWater = true

local function IsBehindWall(camPos, part, char)
    WallRayParams.FilterDescendantsInstances = { LocalPlayer.Character, char }
    return workspace:Raycast(camPos, part.Position - camPos, WallRayParams) ~= nil
end

local function UpdatePlayersESP(camPos)
    local seen = {}
    local seenChars = {}
    local pColor = HexToColor3(Config.PlayerColor, RGB(255, 90, 90))
    local hColor = HexToColor3(Config.HighlightColor, RGB(255, 90, 90))
    local wColor = HexToColor3(Config.WallHighlightColor, RGB(180, 100, 255))

    if Config.ESPPlayers and not Guard.PanicActive then
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= LocalPlayer then
                local char = pl.Character
                local part = char and GetHeadPart(char)
                if char and part then
                    local dist = (part.Position - camPos).Magnitude
                    if dist <= Config.PlayerDist then
                        seen[pl] = true
                        local e = playerEntries[pl]
                        if not e then
                            e = NewEspEntry(part, pColor, pl.DisplayName)
                            playerEntries[pl] = e
                        end
                        e.bb.Adornee = part
                        e.name.Text = pl.DisplayName
                        e.name.TextColor3 = pColor
                        e.name.Visible = Config.ESPName
                        e.dist.Visible = Config.ESPDist
                        e.hpBack.Visible = Config.ESPHealth

                        if Config.ESPHealth then
                            local hum = char:FindFirstChildOfClass("Humanoid")
                            if hum then
                                local pct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                                e.hpFill.Size = UDim2.fromScale(pct, 1)
                                e.hpFill.BackgroundColor3 = RGB(255, 90, 90):Lerp(RGB(60, 220, 120), pct)
                            end
                        end
                        if Config.ESPDist then
                            e.dist.Text = string.format("%d m", math.floor(dist))
                        end

                        if Config.ESPHighlight then
                            seenChars[char] = true
                            local activeColor = hColor
                            if Config.WallCheckColor and IsBehindWall(camPos, part, char) then
                                activeColor = wColor
                            end
                            EnsureHighlight(char, activeColor)
                        end
                    end
                end
            end
        end
    end

    for key, e in pairs(playerEntries) do
        if not seen[key] then
            e.bb:Destroy()
            playerEntries[key] = nil
        end
    end
    for char, hl in pairs(highlights) do
        if not seenChars[char] or not char.Parent or not Config.ESPHighlight or not Config.ESPPlayers or Guard.PanicActive then
            hl:Destroy()
            highlights[char] = nil
        end
    end
end

local function UpdateItemsESP(camPos)
    local seen = {}
    local iColor = HexToColor3(Config.ItemColor, RGB(255, 210, 80))

    if Config.ESPItems and not Guard.PanicActive then
        local drops = workspace:FindFirstChild("WarZWorldDrops")
        if drops then
            for _, d in ipairs(drops:GetChildren()) do
                local pp = d:FindFirstChild("PickupPoint")
                if pp and pp:IsA("BasePart") then
                    local dist = (pp.Position - camPos).Magnitude
                    if dist <= Config.ItemDist then
                        seen[d] = true
                        local e = itemEntries[d]
                        if not e then
                            local nm = "Item"
                            local visual = d:FindFirstChild("Visual")
                            if visual then
                                for _, v in ipairs(visual:GetChildren()) do
                                    local id = v.Name:match("Item_(%d+)")
                                    if id then
                                        nm = GetItemName(tonumber(id))
                                        break
                                    end
                                end
                            end
                            e = NewEspEntry(pp, iColor, nm)
                            itemEntries[d] = e
                        end
                        e.bb.Adornee = pp
                        e.name.TextColor3 = iColor
                        e.dist.Text = string.format("%d m", math.floor(dist))
                        e.hpBack.Visible = false
                    end
                end
            end
        end
    end

    for key, e in pairs(itemEntries) do
        if not seen[key] then
            e.bb:Destroy()
            itemEntries[key] = nil
        end
    end
end

task.spawn(function()
    while not Destroyed and not Env.ZYROX_UNLOADED do
        local cam = workspace.CurrentCamera
        if cam then
            local camPos = cam.CFrame.Position
            if Config.ESPPlayers or next(playerEntries) ~= nil or next(highlights) ~= nil then
                pcall(UpdatePlayersESP, camPos)
            end
            if Config.ESPItems or next(itemEntries) ~= nil then
                pcall(UpdateItemsESP, camPos)
            end
        end
        task.wait(0.2)
    end
end)

--==================================================
-- MAIN WINDOW LAYOUT
--==================================================

local BW, BH = 750, 588
local SW = 176

local function ViewSize()
    local s = Screen.AbsoluteSize
    if s.X > 0 and s.Y > 0 then return s end
    return workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
end

local function TargetScale()
    local v = ViewSize()
    local fit = math.min(v.X * 0.97 / BW, v.Y * 0.95 / BH)
    local base = math.min(fit * (Config.Maximized and 1 or 0.92), Config.Maximized and 1.4 or 1.1)
    local s = base * (Config.UIScalePercent / 100)
    return math.clamp(s, 0.3, math.max(0.3, fit))
end

local Main = New("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(BW, BH),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(Config.WindowX, Config.WindowY),
    BorderSizePixel = 0,
    BackgroundTransparency = 1,
    Active = false,
    Visible = false,
}, Screen)

local Deco = New("Frame", {
    Name = "Deco",
    Size = UDim2.new(1, -100, 1, -84),
    Position = UDim2.fromOffset(88, 72),
    BorderSizePixel = 0,
    BackgroundColor3 = Theme.Bg,
    BackgroundTransparency = 0.02,
    ClipsDescendants = true,
}, Main)
Corner(Deco, 18)

do
    New("TextLabel", {
        Size = UDim2.fromOffset(500, 100),
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -18, 1, -6),
        BackgroundTransparency = 1,
        Text = "ZYROX SHOP",
        Font = FNT.B,
        TextSize = 68,
        TextColor3 = Theme.Accent,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTransparency = 0.94,
    }, Deco)

    local inner = New("Frame", {
        Size = UDim2.new(1, -8, 1, -8),
        Position = UDim2.fromOffset(4, 4),
        BackgroundTransparency = 1,
    }, Deco)
    Corner(inner, 15)
    Stroke(inner, Theme.Accent, 1, 0.86)
    AddHudBrackets(inner, 10, Theme.Accent2, 0.4)

    local ds = Stroke(Deco, Color3.new(1, 1, 1), 1.5, 0.15)
    New("UIGradient", {
        Rotation = 45,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.Accent),
            ColorSequenceKeypoint.new(0.5, Theme.Accent2),
            ColorSequenceKeypoint.new(1, Theme.Stroke),
        }),
    }, ds)
end

local MainScale = New("UIScale", { Scale = TargetScale() }, Main)

local Opening = false
local function ApplyScale(animate)
    if Opening then return end
    if animate and Main.Visible then
        Tween(MainScale, 0.2, { Scale = TargetScale() }, Enum.EasingStyle.Quint)
    else
        MainScale.Scale = TargetScale()
    end
end

Track(Screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    ApplyScale(false)
end))

local function PlayToggleSound(on, big)
    if not Config.SoundEnabled or Guard.PanicActive then return end
    pcall(function()
        local function play(id, vol, speed)
            local s = Instance.new("Sound")
            s.SoundId = id
            s.Volume = vol
            s.PlaybackSpeed = speed
            s.Parent = SoundService
            s:Play()
            Debris:AddItem(s, 2.5)
            return s
        end
        local speed = (on and 1.15 or 0.88) * (big and 0.9 or 1)
        local s = play(on and SOUND_ON or SOUND_OFF, big and 0.65 or 0.55, speed)
        task.delay(0.35, function()
            if s.Parent and s.TimeLength == 0 then
                play(SOUND_FALLBACK, 0.5, on and 1.3 or 0.85)
            end
        end)
    end)
end

local function FloatCenter()
    local s = Screen.AbsoluteSize
    return s.X * Config.FloatX, s.Y * Config.FloatY
end

local AnimToken = 0

local function PlayOpen()
    AnimToken = AnimToken + 1
    local token = AnimToken
    Opening = true
    local t = TargetScale()
    local fx, fy = FloatCenter()

    Main.Size = UDim2.fromOffset(BW, BH)
    Main.Position = UDim2.fromOffset(fx, fy)
    MainScale.Scale = t * 0.25
    Main.Visible = true

    PlayToggleSound(true, true)

    Tween(Main, 0.3, { Position = UDim2.fromScale(Config.WindowX, Config.WindowY) }, Enum.EasingStyle.Quint)
    Tween(MainScale, 0.32, { Scale = t }, Enum.EasingStyle.Back)

    task.delay(0.34, function()
        if token == AnimToken then Opening = false end
    end)
end

local function PlayClose()
    AnimToken = AnimToken + 1
    local token = AnimToken
    Opening = true
    PlayToggleSound(false, true)

    local s0 = MainScale.Scale
    local fx, fy = FloatCenter()

    Tween(Main, 0.22, { Position = UDim2.fromOffset(fx, fy) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    Tween(MainScale, 0.22, { Scale = s0 * 0.25 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)

    task.delay(0.23, function()
        if token ~= AnimToken then return end
        Main.Visible = false
        Main.Position = UDim2.fromScale(Config.WindowX, Config.WindowY)
        MainScale.Scale = s0
        Opening = false
    end)
end

local function SetWindow(visible)
    SetConfig("WindowVisible", visible)
    if visible then PlayOpen() else PlayClose() end
end

local function SavePosition(target, kx, ky)
    local s = Screen.AbsoluteSize
    if s.X <= 0 or s.Y <= 0 then return end
    local c = target.AbsolutePosition + target.AbsoluteSize / 2
    local fx = math.clamp(c.X / s.X, 0.02, 0.98)
    local fy = math.clamp(c.Y / s.Y, 0.02, 0.98)
    target.Position = UDim2.fromScale(fx, fy)
    SetConfig(kx, math.floor(fx * 10000) / 10000)
    SetConfig(ky, math.floor(fy * 10000) / 10000)
end

local function MakeDraggable(handle, target, kx, ky, onClick)
    local dragging, dragInput, startPos, startCenter, moved = false, nil, nil, nil, false

    handle.InputBegan:Connect(function(input)
        if IsPointer(input) then
            dragging = true
            moved = false
            dragInput = input
            startPos = input.Position
            startCenter = target.AbsolutePosition + target.AbsoluteSize / 2
        end
    end)

    Track(UIS.InputChanged:Connect(function(input)
        if not dragging or not IsMove(input) then return end
        if input.UserInputType == Enum.UserInputType.Touch and input ~= dragInput then return end
        local d = input.Position - startPos
        if d.Magnitude > 8 then moved = true end
        if moved then
            local s = Screen.AbsoluteSize
            target.Position = UDim2.fromOffset(
                math.clamp(startCenter.X + d.X, 0, s.X),
                math.clamp(startCenter.Y + d.Y, 0, s.Y)
            )
        end
    end))

    Track(UIS.InputEnded:Connect(function(input)
        if dragging and IsPointer(input) then
            if input.UserInputType == Enum.UserInputType.Touch and input ~= dragInput then return end
            dragging = false
            if moved then
                SavePosition(target, kx, ky)
            elseif onClick then
                onClick()
            end
        end
    end))
end

local ActiveToast
local function Toast(text, on)
    if Destroyed or Guard.PanicActive then return end
    if ActiveToast then
        ActiveToast:Destroy()
        ActiveToast = nil
    end
    local t = New("TextLabel", {
        Size = UDim2.fromOffset(0, 36),
        AutomaticSize = Enum.AutomaticSize.X,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, 48),
        BorderSizePixel = 0,
        Text = text,
        TextSize = 12,
        Font = FNT.M,
        BackgroundColor3 = Theme.Surface2,
        TextColor3 = Theme.Text,
        ZIndex = 300,
    }, Screen)
    Corner(t, 12)
    Stroke(t, Theme.Accent, 1, 0.35)
    Pad(t, 36, 18, 0, 0)
    local dot = New("Frame", {
        Size = UDim2.fromOffset(8, 8),
        Position = UDim2.new(0, -22, 0.5, -4),
        BorderSizePixel = 0,
        BackgroundColor3 = (on == true) and RGB(70, 200, 120) or (on == false and Theme.Muted or Theme.Accent),
    }, t)
    Corner(dot, 4)
    ActiveToast = t
    Tween(t, 0.3, { Position = UDim2.new(0.5, 0, 1, -26) }, Enum.EasingStyle.Back)
    task.delay(1.8, function()
        if ActiveToast == t and t.Parent then
            Tween(t, 0.22, { Position = UDim2.new(0.5, 0, 1, 48) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            task.delay(0.25, function()
                if t.Parent then t:Destroy() end
                if ActiveToast == t then ActiveToast = nil end
            end)
        end
    end)
end

--==================================================
-- MOBILE AIM LOCK FLOATING BUTTON
--==================================================

MobileGui = New("ScreenGui", {
    Name = "ZYROX_SHOP_Mobile",
    ResetOnSpawn = false,
    DisplayOrder = 999997,
    IgnoreGuiInset = true,
    Enabled = false,
}, GetHiddenGuiParent())

local MobileBtn = New("TextButton", {
    Size = UDim2.fromOffset(Config.MobileBtnSize, Config.MobileBtnSize),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(Config.MobileBtnX, Config.MobileBtnY),
    BackgroundColor3 = Theme.Bg,
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = false,
    Active = true,
}, MobileGui)
Corner(MobileBtn, 999)
local MobileStroke = Stroke(MobileBtn, Theme.Accent, 2, 0.15)
local MobileIcon = Icon(MobileBtn, "target", (Config.MobileBtnSize * 0.5) - 9, (Config.MobileBtnSize * 0.5) - 15)
MobileIcon(Theme.Accent2)

local MobileText = Text(MobileBtn, "LOCK", 10, FNT.B, "Text", Enum.TextXAlignment.Center)
MobileText.Size = UDim2.new(1, 0, 0, 16)
MobileText.Position = UDim2.new(0, 0, 0.5, 6)

local function RefreshMobileBtnVisual()
    local sz = Config.MobileBtnSize
    MobileBtn.Size = UDim2.fromOffset(sz, sz)
    local iconBox = MobileBtn:FindFirstChildOfClass("Frame")
    if iconBox then
        iconBox.Position = UDim2.fromOffset((sz * 0.5) - 9, (sz * 0.5) - 15)
    end
    MobileBtn.BackgroundColor3 = MobileLocked and Theme.Accent or Theme.Bg
    MobileStroke.Color = MobileLocked and Theme.Accent2 or Theme.Accent
    MobileText.Text = MobileLocked and "LOCKED" or "LOCK"
    MobileText.TextColor3 = MobileLocked and Theme.OnAccent or Theme.Text
    MobileIcon(MobileLocked and Theme.OnAccent or Theme.Accent2)
    MobileGui.Enabled = (not Guard.PanicActive) and Config.MobileAimbot and Config.MobileLockBtn and (Config.MobileBtnMode ~= "ล็อคอัตโนมัติ (Auto)")
end

do
    local dragging, dragInput, startPos, startCenter, moved = false, nil, nil, nil, false

    MobileBtn.InputBegan:Connect(function(input)
        if IsPointer(input) then
            dragging = true
            moved = false
            dragInput = input
            startPos = input.Position
            startCenter = MobileBtn.AbsolutePosition + MobileBtn.AbsoluteSize / 2

            if Config.MobileBtnMode == "กดค้าง (Hold)" then
                MobileLocked = true
                RefreshMobileBtnVisual()
            end
        end
    end)

    Track(UIS.InputChanged:Connect(function(input)
        if not dragging or not IsMove(input) then return end
        if input.UserInputType == Enum.UserInputType.Touch and input ~= dragInput then return end
        local d = input.Position - startPos
        if d.Magnitude > 10 then moved = true end
        if moved then
            local s = Screen.AbsoluteSize
            MobileBtn.Position = UDim2.fromOffset(
                math.clamp(startCenter.X + d.X, 0, s.X),
                math.clamp(startCenter.Y + d.Y, 0, s.Y)
            )
        end
    end))

    Track(UIS.InputEnded:Connect(function(input)
        if dragging and IsPointer(input) then
            if input.UserInputType == Enum.UserInputType.Touch and input ~= dragInput then return end
            dragging = false
            dragInput = nil

            if Config.MobileBtnMode == "กดค้าง (Hold)" then
                MobileLocked = false
                RefreshMobileBtnVisual()
            elseif not moved and Config.MobileBtnMode == "กดเปิด/ปิด (Toggle)" then
                MobileLocked = not MobileLocked
                PlayToggleSound(MobileLocked)
                RefreshMobileBtnVisual()
            end

            if moved then
                SavePosition(MobileBtn, "MobileBtnX", "MobileBtnY")
            end
        end
    end))
end

RefreshMobileBtnVisual()

--==================================================
-- SAVE STATUS PILL & STATS HUD
--==================================================

local SaveStates = {
    idle = { "Auto Save", Theme.Accent },
    saving = { "กำลังบันทึก...", RGB(240, 190, 60) },
    saved = { "บันทึกแล้ว", RGB(70, 200, 120) },
    failed = { "บันทึกไม่ได้", RGB(235, 75, 90) },
    unsupported = { "ไม่รองรับไฟล์", RGB(235, 75, 90) },
}

local function StatusPill(parent, width)
    local pill = New("Frame", {
        Size = UDim2.fromOffset(width or 108, 26),
        BackgroundColor3 = Theme.Surface2,
        BorderSizePixel = 0,
    }, parent)
    Corner(pill, 13)
    Stroke(pill, Theme.Stroke, 1, 0.3)

    local dot = New("Frame", {
        Size = UDim2.fromOffset(8, 8),
        Position = UDim2.new(0, 11, 0.5, -4),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
    }, pill)
    Corner(dot, 4)

    local label = Text(pill, "Auto Save", 10, FNT.M, "Sub")
    label.Position = UDim2.fromOffset(26, 0)
    label.Size = UDim2.new(1, -30, 1, 0)

    SaveHooks[#SaveHooks + 1] = function(state)
        local s = SaveStates[state]
        label.Text = s[1]
        dot.BackgroundColor3 = s[2]
    end
    return pill
end

StatsGui = New("ScreenGui", {
    Name = "ZYROX_SHOP_Stats",
    ResetOnSpawn = false,
    DisplayOrder = 999999,
    IgnoreGuiInset = true,
    Enabled = Config.StatsVisible,
}, GetHiddenGuiParent())

local StatsBox = New("Frame", {
    Size = UDim2.fromOffset(162, 30),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(Config.StatsX, Config.StatsY),
    BackgroundColor3 = Theme.Bg,
    BorderSizePixel = 0,
    BackgroundTransparency = 0.04,
    Active = true,
}, StatsGui)
Corner(StatsBox, 10)
Stroke(StatsBox, Theme.Accent, 1, 0.55)

local FpsLabel = Text(StatsBox, "", 11, FNT.M, "Sub", Enum.TextXAlignment.Center)
FpsLabel.RichText = true
FpsLabel.Size = UDim2.new(0.5, -1, 1, 0)

local MsLabel = Text(StatsBox, "", 11, FNT.M, "Sub", Enum.TextXAlignment.Center)
MsLabel.RichText = true
MsLabel.Position = UDim2.new(0.5, 1, 0, 0)
MsLabel.Size = UDim2.new(0.5, -1, 1, 0)

New("Frame", {
    Size = UDim2.fromOffset(1, 14),
    Position = UDim2.new(0.5, 0, 0.5, -7),
    BackgroundColor3 = Theme.Stroke,
    BorderSizePixel = 0,
}, StatsBox)

MakeDraggable(StatsBox, StatsBox, "StatsX", "StatsY")

local Metrics = { fps = 60, ping = 0 }
do
    local frames, acc = 0, 0
    Track(RunService.Heartbeat:Connect(function(dt)
        frames = frames + 1
        acc = acc + dt
        if acc >= 1 then
            Metrics.fps = math.floor(frames / acc + 0.5)
            frames, acc = 0, 0
        end
    end))
end

local function GetPing()
    local ok, v = pcall(function()
        return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    return (ok and type(v) == "number") and math.floor(v + 0.5) or 0
end

local function Level(value, good, mid, higherIsBetter)
    local g, m, b = RGB(70, 200, 120), RGB(240, 190, 60), RGB(235, 75, 90)
    if higherIsBetter then
        return value >= good and g or (value >= mid and m or b)
    end
    return value <= good and g or (value <= mid and m or b)
end

local function RefreshStats()
    local fc = Level(Metrics.fps, 50, 30, true)
    local mc = Level(Metrics.ping, 80, 160, false)
    local muted = "#" .. Theme.Muted:ToHex()
    FpsLabel.Text = string.format('<font color="#%s"><b>%d</b></font> <font color="%s">FPS</font>', fc:ToHex(), Metrics.fps, muted)
    MsLabel.Text = string.format('<font color="#%s"><b>%d</b></font> <font color="%s">MS</font>', mc:ToHex(), Metrics.ping, muted)
end

--==================================================
-- TOP BAR
--==================================================

local Top = New("Frame", {
    Size = UDim2.new(1, -56, 0, 56),
    Position = UDim2.fromOffset(28, 8),
    BackgroundColor3 = Theme.Bg,
    BorderSizePixel = 0,
    BackgroundTransparency = 0.02,
    ClipsDescendants = true,
}, Main)
Corner(Top, 18)
do
    local ts = Stroke(Top, Color3.new(1, 1, 1), 1.4, 0.2)
    New("UIGradient", {
        Rotation = 0,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.Stroke),
            ColorSequenceKeypoint.new(0.5, Theme.Accent2),
            ColorSequenceKeypoint.new(1, Theme.Stroke),
        }),
    }, ts)
end

local Badge = New("Frame", {
    Size = UDim2.fromOffset(36, 36),
    Position = UDim2.fromOffset(13, 10),
    BackgroundColor3 = Theme.Surface2,
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, Top)
Corner(Badge, 10)
Stroke(Badge, Theme.Accent2, 1.2, 0.25)
New("ImageLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Image = LOGO_ASSET_ID,
    ScaleType = Enum.ScaleType.Crop,
}, Badge)

local Brand = Text(Top, "", 15, FNT.B, "Text")
Brand.RichText = true
Brand.Text = 'ZYROX <font color="#' .. Theme.Accent:ToHex() .. '">SHOP</font>'
Brand.Position = UDim2.fromOffset(58, 10)
Brand.Size = UDim2.new(0, 125, 0, 22)

local EditionTag = New("TextLabel", {
    Size = UDim2.fromOffset(66, 16),
    Position = UDim2.fromOffset(175, 13),
    BackgroundColor3 = Theme.Accent,
    BackgroundTransparency = 0.85,
    Text = "VIP LUXURY",
    TextColor3 = Theme.Accent2,
    Font = FNT.B,
    TextSize = 8,
    BorderSizePixel = 0,
}, Top)
Corner(EditionTag, 4)
Stroke(EditionTag, Theme.Accent, 1, 0.45)

local BrandSub = Text(Top, tostring(game.Name or ""), 10, FNT.R, "Muted")
BrandSub.Position = UDim2.fromOffset(58, 31)
BrandSub.Size = UDim2.new(1, -280, 0, 16)

local function WindowButton(kind, xOffset, danger)
    local b = New("TextButton", {
        Size = UDim2.fromOffset(32, 32),
        Position = UDim2.new(1, xOffset, 0.5, -16),
        BackgroundColor3 = Theme.Surface2,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
    }, Top)
    Corner(b, 9)
    Stroke(b, Theme.Stroke, 1, 0.4)
    local paint = Icon(b, kind, 7, 7)
    paint(Theme.Sub)
    b.MouseEnter:Connect(function()
        b.BackgroundColor3 = danger and RGB(200, 70, 80) or Theme.Button
        paint(danger and RGB(255, 255, 255) or Theme.Accent2)
    end)
    b.MouseLeave:Connect(function()
        b.BackgroundColor3 = Theme.Surface2
        paint(Theme.Sub)
    end)
    return b
end

local MaxBtn = WindowButton("max", -86, false)
local CloseBtn = WindowButton("close", -48, true)
CloseBtn.MouseButton1Click:Connect(function() SetWindow(false) end)

local TopClockLabel
do
    local pill = New("Frame", {
        Size = UDim2.fromOffset(114, 26),
        Position = UDim2.new(1, -210, 0.5, -13),
        BackgroundColor3 = Theme.Surface2,
        BorderSizePixel = 0,
    }, Top)
    Corner(pill, 8)
    Stroke(pill, Theme.Stroke, 1, 0.4)
    local dot = New("Frame", {
        Size = UDim2.fromOffset(6, 6),
        Position = UDim2.fromOffset(11, 10),
        BackgroundColor3 = Theme.Accent2,
        BorderSizePixel = 0,
    }, pill)
    Corner(dot, 3)
    TopClockLabel = Text(pill, "", 11, FNT.M, "Sub", Enum.TextXAlignment.Left)
    TopClockLabel.Position = UDim2.fromOffset(24, 0)
    TopClockLabel.Size = UDim2.new(1, -28, 1, 0)
end

MakeDraggable(Top, Main, "WindowX", "WindowY")

MaxBtn.MouseButton1Click:Connect(function()
    SetConfig("Maximized", not Config.Maximized)
    SetConfig("WindowX", 0.5)
    SetConfig("WindowY", 0.5)
    Tween(Main, 0.25, { Position = UDim2.fromScale(0.5, 0.5) }, Enum.EasingStyle.Quint)
    ApplyScale(true)
end)

--==================================================
-- SIDEBAR RAIL & PAGES
--==================================================

local Rail = New("Frame", {
    Size = UDim2.new(0, 64, 1, -84),
    Position = UDim2.fromOffset(12, 72),
    BackgroundColor3 = Theme.Bg,
    BorderSizePixel = 0,
    BackgroundTransparency = 0.02,
    ClipsDescendants = true,
    ZIndex = 10,
}, Main)
Corner(Rail, 18)
Stroke(Rail, Theme.Stroke, 1, 0.3)

local CatList = New("ScrollingFrame", {
    Size = UDim2.new(1, -16, 1, -80),
    Position = UDim2.fromOffset(8, 10),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = Theme.Accent,
    ScrollBarImageTransparency = 0.3,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ElasticBehavior = Enum.ElasticBehavior.Never,
}, Rail)
List(CatList, 4)
Pad(CatList, 0, 4, 1, 1)

local UserBox = New("Frame", {
    Size = UDim2.new(1, -16, 0, 52),
    Position = UDim2.new(0, 8, 1, -60),
    BackgroundColor3 = Theme.Surface2,
    BorderSizePixel = 0,
}, Rail)
Corner(UserBox, 11)
Stroke(UserBox, Theme.Stroke, 1, 0.4)

local Avatar = New("ImageLabel", {
    Size = UDim2.fromOffset(34, 34),
    Position = UDim2.new(0, 9, 0.5, -17),
    BackgroundColor3 = Theme.Button,
    BorderSizePixel = 0,
    Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=60&h=60",
}, UserBox)
Corner(Avatar, 17)
Stroke(Avatar, Theme.Accent, 1.5, 0.15)

local UName = Text(UserBox, LocalPlayer.DisplayName, 12, FNT.B, "Text")
UName.Position = UDim2.fromOffset(52, 9)
UName.Size = UDim2.new(1, -58, 0, 18)
local UTag = Text(UserBox, "@" .. LocalPlayer.Name, 10, FNT.R, "Muted")
UTag.Position = UDim2.fromOffset(52, 27)
UTag.Size = UDim2.new(1, -58, 0, 14)

local Pages = {}
local TabList = {}

local function CatGroup(name)
    local l = Text(CatList, name, 10, FNT.B, "Muted")
    l.Size = UDim2.new(1, 0, 0, 26)
    l.LayoutOrder = Next(CatList)
    Pad(l, 10, 0, 6, 0)
    return l
end

local CurrentTab = nil
local function SelectTab(id)
    if not Pages[id] then id = "Home" end
    SetConfig("LastTab", id)
    local changed = id ~= CurrentTab
    CurrentTab = id
    for pid, page in pairs(Pages) do
        page.Visible = (pid == id)
    end
    if changed then
        local p = Pages[id]
        p.Position = UDim2.fromOffset(0, 10)
        Tween(p, 0.22, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quint)
    end
    for _, t in ipairs(TabList) do
        t.active = (t.id == id)
        t.paint()
    end
end

local function Category(name, id, iconKind)
    local b = New("TextButton", {
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = Next(CatList),
    }, CatList)
    Corner(b, 12)
    local bst = Stroke(b, Theme.Accent, 1, 1)
    local setIcon = Icon(b, iconKind, 15, 12)
    local lbl = Text(b, name, 13, FNT.M)
    lbl.Position = UDim2.fromOffset(44, 0)
    lbl.Size = UDim2.new(1, -48, 1, 0)

    local tab = { id = id, active = false, hover = false }
    function tab.paint()
        b.BackgroundColor3 = tab.active and Theme.Accent or Theme.Button
        b.BackgroundTransparency = tab.active and 0 or (tab.hover and 0.45 or 1)
        bst.Color = Theme.Accent2
        bst.Transparency = tab.active and 0.35 or 1
        lbl.TextColor3 = tab.active and Theme.OnAccent or Theme.Sub
        setIcon(tab.active and Theme.OnAccent or Theme.Sub)
    end
    TabList[#TabList + 1] = tab
    tab.paint()

    b.MouseEnter:Connect(function() tab.hover = true; tab.paint() end)
    b.MouseLeave:Connect(function() tab.hover = false; tab.paint() end)
    b.MouseButton1Click:Connect(function() SelectTab(id) end)
    return b
end

local Body = New("Frame", {
    Size = UDim2.new(1, -100, 1, -84),
    Position = UDim2.fromOffset(88, 72),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, Main)
New("UIPadding", {
    PaddingLeft = UDim.new(0, 14),
    PaddingRight = UDim.new(0, 10),
    PaddingTop = UDim.new(0, 12),
    PaddingBottom = UDim.new(0, 10),
}, Body)

local function SetSidebarExpanded(expand)
    local w = expand and SW or 64
    Tween(Rail, 0.22, { Size = UDim2.new(0, w, 1, -84) }, Enum.EasingStyle.Quint)
    Tween(Body, 0.22, {
        Position = UDim2.fromOffset(w + 24, 72),
        Size = UDim2.new(1, -(w + 36), 1, -84),
    }, Enum.EasingStyle.Quint)
    Tween(Deco, 0.22, {
        Position = UDim2.fromOffset(w + 24, 72),
        Size = UDim2.new(1, -(w + 36), 1, -84),
    }, Enum.EasingStyle.Quint)
end

Rail.MouseEnter:Connect(function() SetSidebarExpanded(true) end)
Rail.MouseLeave:Connect(function() SetSidebarExpanded(false) end)

local function MakePage(id, title, subtitle)
    local page = New("ScrollingFrame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.Accent,
        ScrollBarImageTransparency = 0.4,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Visible = false,
    }, Body)
    List(page, 8)
    Pad(page, 0, 8, 0, 14)

    local head = New("Frame", {
        Size = UDim2.new(1, 0, 0, 56),
        BackgroundTransparency = 1,
        LayoutOrder = Next(page),
    }, page)
    local t = Text(head, title, 22, FNT.B, "Text")
    t.Size = UDim2.new(1, 0, 0, 28)

    local s = Text(head, subtitle or "", 11, FNT.R, "Muted")
    s.Position = UDim2.fromOffset(0, 28)
    s.Size = UDim2.new(1, 0, 0, 18)

    local hb = New("Frame", {
        Size = UDim2.new(1, 0, 0, 2),
        Position = UDim2.fromOffset(0, 50),
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, head)
    Corner(hb, 1)
    local hg = GoldGrad(hb, 0)
    hg.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.45, 0.5),
        NumberSequenceKeypoint.new(1, 1),
    })

    Pages[id] = page
    return page
end

--==================================================
-- SECTIONS & SEARCH SYSTEM
--==================================================

local Collapsed = {}
for id in string.gmatch(Config.CollapsedSections, "[^|]+") do
    Collapsed[id] = true
end
local function SaveCollapsed()
    local t = {}
    for id, v in pairs(Collapsed) do
        if v then t[#t + 1] = id end
    end
    table.sort(t)
    SetConfig("CollapsedSections", table.concat(t, "|"))
end

local SectionsByPage = {}
local CurrentSection = nil

local function Section(page, title)
    local hdr = New("TextButton", {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = Next(page),
    }, page)

    local bar = New("Frame", {
        Size = UDim2.fromOffset(3, 14),
        Position = UDim2.new(0, 2, 0.5, -7),
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, hdr)
    Corner(bar, 2)
    GoldGrad(bar, 90)

    local label = Text(hdr, title, 13, FNT.B, "Accent")
    label.Position = UDim2.fromOffset(14, 0)
    label.Size = UDim2.new(1, -44, 1, 0)

    local chev = New("Frame", {
        Size = UDim2.fromOffset(14, 14),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(1, -18, 0.5, 0),
        BackgroundTransparency = 1,
    }, hdr)
    local c1 = New("Frame", { Size = UDim2.fromOffset(8, 2), Position = UDim2.fromOffset(1, 6), Rotation = 45, BackgroundColor3 = Theme.Muted, BorderSizePixel = 0 }, chev)
    local c2 = New("Frame", { Size = UDim2.fromOffset(8, 2), Position = UDim2.fromOffset(6, 6), Rotation = -45, BackgroundColor3 = Theme.Muted, BorderSizePixel = 0 }, chev)
    Corner(c1, 1); Corner(c2, 1)

    local sec = { label = hdr, items = {}, collapsed = Collapsed[title] == true }
    function sec.refresh(animate)
        local anyMatch = false
        for _, it in ipairs(sec.items) do
            if it.matched then anyMatch = true end
            it.frame.Visible = it.matched and not sec.collapsed
        end
        hdr.Visible = (#sec.items == 0) or anyMatch
        local rot = sec.collapsed and -90 or 0
        if animate then Tween(chev, 0.16, { Rotation = rot }) else chev.Rotation = rot end
    end
    sec.refresh(false)

    hdr.MouseButton1Click:Connect(function()
        sec.collapsed = not sec.collapsed
        Collapsed[title] = sec.collapsed
        SaveCollapsed()
        sec.refresh(true)
    end)

    CurrentSection = sec
    SectionsByPage[page] = SectionsByPage[page] or {}
    table.insert(SectionsByPage[page], sec)
    return sec
end

local function Register(row, search)
    local sec = CurrentSection
    if sec then
        table.insert(sec.items, { frame = row, search = string.lower(search or ""), matched = true })
        sec.refresh(false)
    end
end

local function AddSearchBar(page, placeholder)
    local boxWrap = Panel(page, UDim2.new(1, 0, 0, 40))
    local input = New("TextBox", {
        Size = UDim2.new(1, -32, 1, 0),
        Position = UDim2.fromOffset(16, 0),
        BackgroundTransparency = 1,
        Text = "",
        PlaceholderText = placeholder or "ค้นหาฟังก์ชัน...",
        ClearTextOnFocus = false,
        TextSize = 12,
        Font = FNT.M,
        TextColor3 = Theme.Text,
        PlaceholderColor3 = Theme.Muted,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, boxWrap)

    input:GetPropertyChangedSignal("Text"):Connect(function()
        local q = string.lower(input.Text)
        for _, sec in ipairs(SectionsByPage[page] or {}) do
            for _, it in ipairs(sec.items) do
                it.matched = (q == "") or (string.find(it.search, q, 1, true) ~= nil)
            end
            sec.refresh(false)
        end
    end)
end

local Refreshers = {}
local StatusCheckers = {}

--==================================================
-- COMPONENTS: Toggle / Slider / Dropdown / ColorPicker / Keybind
--==================================================

local function AttachBadge(parent, risk, rightOffset)
    if not risk then return end
    local isRisk = string.lower(risk) == "risk"
    local tag = New("TextLabel", {
        Size = UDim2.fromOffset(64, 18),
        Position = UDim2.new(1, -(rightOffset or 138), 0.5, -9),
        BackgroundColor3 = isRisk and RGB(235, 75, 90) or RGB(45, 185, 110),
        BackgroundTransparency = 0.84,
        Text = isRisk and "เสี่ยงแบน" or "SAFE",
        TextColor3 = isRisk and RGB(255, 115, 125) or RGB(95, 235, 155),
        Font = FNT.B,
        TextSize = 9.5,
        BorderSizePixel = 0,
        ZIndex = 4,
    }, parent)
    Corner(tag, 5)
    Stroke(tag, isRisk and RGB(235, 75, 90) or RGB(45, 185, 110), 1, 0.55)
end

local function Toggle(page, opts)
    local row = Panel(page, UDim2.new(1, 0, 0, 62), "TextButton")
    HoverRow(row)
    Register(row, opts.title .. " " .. (opts.desc or ""))
    local rowStroke = row:FindFirstChildOfClass("UIStroke")

    local statusDot = New("Frame", {
        Size = UDim2.fromOffset(8, 8),
        Position = UDim2.fromOffset(18, 17),
        BackgroundColor3 = RGB(70, 220, 120),
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 3,
    }, row)
    Corner(statusDot, 4)

    local titleWidth = opts.badge and -154 or -92
    local title = Text(row, opts.title, 13.5, FNT.B, "Text")
    title.Position = UDim2.fromOffset(18, 11)
    title.Size = UDim2.new(1, titleWidth, 0, 20)

    local desc = Text(row, opts.desc or "", 11.5, FNT.R, "Sub")
    desc.Position = UDim2.fromOffset(18, 32)
    desc.Size = UDim2.new(1, titleWidth, 0, 18)

    AttachBadge(row, opts.badge)

    local track = New("Frame", {
        Size = UDim2.fromOffset(46, 24),
        Position = UDim2.new(1, -62, 0.5, -12),
        BackgroundColor3 = Theme.Button,
        BorderSizePixel = 0,
    }, row)
    Corner(track, 12)
    local tStroke = Stroke(track, Theme.Stroke, 1, 0.2)

    local fill = New("Frame", {
        Size = UDim2.fromScale(1, 1),
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
    }, track)
    Corner(fill, 12)
    GoldGrad(fill, 0)

    local knob = New("Frame", {
        Size = UDim2.fromOffset(18, 18),
        Position = UDim2.fromOffset(3, 3),
        BorderSizePixel = 0,
    }, track)
    Corner(knob, 9)

    local state = Config[opts.key] == true

    local function updateStatus()
        if not state then
            statusDot.Visible = false
            title.Position = UDim2.fromOffset(18, 11)
            desc.Position = UDim2.fromOffset(18, 32)
            return
        end

        local isWorking = true
        if opts.check then
            local okCall, result = pcall(opts.check)
            isWorking = okCall and (result == true)
        end

        statusDot.Visible = true
        statusDot.BackgroundColor3 = isWorking and RGB(70, 220, 120) or RGB(235, 75, 90)
        title.Position = UDim2.fromOffset(32, 11)
        desc.Position = UDim2.fromOffset(32, 32)
    end

    local function render(animate)
        Apply(fill, animate, { BackgroundTransparency = state and 0 or 1 })
        Apply(knob, animate, {
            Position = state and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3),
            BackgroundColor3 = state and Theme.OnAccent or Theme.Sub,
        })
        tStroke.Color = state and Theme.Accent2 or Theme.Stroke
        if rowStroke then
            rowStroke.Color = state and Theme.Accent or Theme.Stroke
            rowStroke.Transparency = state and 0.45 or 0.3
        end
        updateStatus()
    end
    render(false)

    local function refreshAllStatuses()
        for _, fn in ipairs(StatusCheckers) do
            pcall(fn)
        end
    end

    local function set(v, fire)
        state = v
        SetConfig(opts.key, v)
        render(true)
        if fire then
            PlayToggleSound(v)
            if opts.callback then
                task.spawn(function()
                    opts.callback(v)
                    refreshAllStatuses()
                end)
            else
                refreshAllStatuses()
            end
        end
    end

    row.MouseButton1Click:Connect(function() set(not state, true) end)

    StatusCheckers[#StatusCheckers + 1] = updateStatus

    Refreshers[#Refreshers + 1] = function()
        state = Config[opts.key] == true
        render(false)
        if opts.callback then task.spawn(opts.callback, state) end
    end

    if opts.callback then
        task.defer(function()
            opts.callback(state)
            updateStatus()
        end)
    end

    return {
        Get = function() return state end,
        Set = function(v) set(v, true) end,
    }
end

local function Slider(page, opts)
    local min, max, step = opts.min, opts.max, opts.step or 1
    local row = Panel(page, UDim2.new(1, 0, 0, 74))
    Register(row, opts.title .. " " .. (opts.desc or ""))

    local title = Text(row, opts.title, 13.5, FNT.B, "Text")
    title.Position = UDim2.fromOffset(18, 10)
    title.Size = UDim2.new(1, -110, 0, 20)

    local desc = Text(row, opts.desc or "", 11.5, FNT.R, "Sub")
    desc.Position = UDim2.fromOffset(18, 30)
    desc.Size = UDim2.new(1, -110, 0, 16)

    if opts.badge then
        title.Size = UDim2.new(1, -185, 0, 20)
        desc.Size = UDim2.new(1, -185, 0, 16)
        AttachBadge(row, opts.badge, 174)
    end

    local pill = New("Frame", {
        Size = UDim2.fromOffset(84, 24),
        Position = UDim2.new(1, -100, 0, 9),
        BackgroundColor3 = Theme.Surface2,
        BorderSizePixel = 0,
    }, row)
    Corner(pill, 7)
    local pillStroke = Stroke(pill, Theme.Accent, 1, 0.4)

    local val = New("TextBox", {
        Size = UDim2.fromOffset(84, 24),
        Position = UDim2.new(1, -100, 0, 9),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        TextSize = 11.5,
        Font = FNT.B,
        TextColor3 = Theme.Accent2,
        TextXAlignment = Enum.TextXAlignment.Center,
        ClearTextOnFocus = false,
        ZIndex = 3,
    }, row)

    local bar = New("Frame", {
        Size = UDim2.new(1, -36, 0, 6),
        Position = UDim2.fromOffset(18, 57),
        BackgroundColor3 = Theme.Button,
        BorderSizePixel = 0,
    }, row)
    Corner(bar, 3)

    local fill = New("Frame", {
        Size = UDim2.fromScale(0, 1),
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, bar)
    Corner(fill, 3)
    GoldGrad(fill, 0)

    local knob = New("Frame", {
        Size = UDim2.fromOffset(16, 16),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        BackgroundColor3 = Theme.Text,
        BorderSizePixel = 0,
    }, bar)
    Corner(knob, 8)
    Stroke(knob, Theme.Accent, 2.5, 0)

    local hit = New("TextButton", {
        Size = UDim2.new(1, -36, 0, 28),
        Position = UDim2.fromOffset(18, 46),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
    }, row)

    local value = Config[opts.key] or min

    local function show()
        local a = (value - min) / (max - min)
        fill.Size = UDim2.fromScale(a, 1)
        knob.Position = UDim2.fromScale(a, 0.5)
        val.Text = string.format("%g", value) .. (opts.suffix or "")
    end

    local function setValue(v, fire, exact)
        if exact then
            v = math.clamp(v, min, max)
        else
            v = math.clamp(math.floor((v - min) / step + 0.5) * step + min, min, max)
        end
        v = math.floor(v * 1000 + 0.5) / 1000
        if v == 0 then v = 0 end
        if v == value and fire then
            show()
            return
        end
        value = v
        show()
        if fire then
            SetConfig(opts.key, v)
            if opts.callback then task.spawn(opts.callback, v) end
        end
    end

    val.Focused:Connect(function()
        pillStroke.Color = Theme.Text
        pillStroke.Transparency = 0
        val.Text = string.format("%g", value)
    end)

    val.FocusLost:Connect(function()
        pillStroke.Color = Theme.Accent
        pillStroke.Transparency = 0.4
        local cleaned = string.match(val.Text, "[%-%.%d]+")
        local num = cleaned and tonumber(cleaned)
        if num then
            PlayToggleSound(true)
            setValue(num, true, true)
        else
            show()
        end
    end)

    local dragging = false
    local function fromX(x)
        local a = math.clamp((x - bar.AbsolutePosition.X) / math.max(1, bar.AbsoluteSize.X), 0, 1)
        setValue(min + (max - min) * a, true, false)
    end

    hit.InputBegan:Connect(function(input)
        if IsPointer(input) then
            dragging = true
            page.ScrollingEnabled = false
            knob.Size = UDim2.fromOffset(19, 19)
            fromX(input.Position.X)
        end
    end)
    Track(UIS.InputChanged:Connect(function(input)
        if dragging and IsMove(input) then fromX(input.Position.X) end
    end))
    Track(UIS.InputEnded:Connect(function(input)
        if dragging and IsPointer(input) then
            dragging = false
            page.ScrollingEnabled = true
            knob.Size = UDim2.fromOffset(16, 16)
        end
    end))

    value = math.clamp(value, min, max)
    if value == 0 then value = 0 end
    show()

    Refreshers[#Refreshers + 1] = function()
        value = math.clamp(Config[opts.key] or min, min, max)
        if value == 0 then value = 0 end
        show()
        if opts.callback then task.spawn(opts.callback, value) end
    end
    if opts.callback then task.defer(opts.callback, value) end
end

local function Dropdown(page, opts)
    local options = opts.options or {}
    local open = false
    local baseH = 58
    local itemH = 32

    local row = Panel(page, UDim2.new(1, 0, 0, baseH))
    row.ClipsDescendants = true
    Register(row, opts.title .. " " .. (opts.desc or ""))

    local headBtn = New("TextButton", {
        Size = UDim2.new(1, 0, 0, baseH),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
    }, row)

    local title = Text(headBtn, opts.title, 13.5, FNT.B, "Text")
    title.Position = UDim2.fromOffset(18, 10)
    title.Size = UDim2.new(1, -195, 0, 18)

    local desc = Text(headBtn, opts.desc or "คลิกเพื่อเลือกตัวเลือก", 11.5, FNT.R, "Sub")
    desc.Position = UDim2.fromOffset(18, 30)
    desc.Size = UDim2.new(1, -195, 0, 16)

    if opts.badge then
        title.Size = UDim2.new(1, -265, 0, 18)
        desc.Size = UDim2.new(1, -265, 0, 16)
        AttachBadge(headBtn, opts.badge, 250)
    end

    local selBox = New("Frame", {
        Size = UDim2.fromOffset(162, 28),
        Position = UDim2.new(1, -178, 0.5, -14),
        BackgroundColor3 = Theme.Surface2,
        BorderSizePixel = 0,
    }, headBtn)
    Corner(selBox, 7)
    Stroke(selBox, Theme.Accent, 1, 0.4)

    local current = Config[opts.key] or options[1] or "-"
    local selText = Text(selBox, tostring(current), 10.5, FNT.B, "Accent2", Enum.TextXAlignment.Center)
    selText.Size = UDim2.fromScale(1, 1)

    local listHolder = New("Frame", {
        Size = UDim2.new(1, -36, 0, #options * (itemH + 4)),
        Position = UDim2.fromOffset(18, baseH + 2),
        BackgroundTransparency = 1,
    }, row)
    List(listHolder, 4)

    local function toggleDrop()
        open = not open
        local targetH = open and (baseH + #options * (itemH + 4) + 10) or baseH
        Tween(row, 0.18, { Size = UDim2.new(1, 0, 0, targetH) })
    end

    for _, opt in ipairs(options) do
        local optBtn = New("TextButton", {
            Size = UDim2.new(1, 0, 0, itemH),
            BackgroundColor3 = Theme.Surface2,
            TextColor3 = Theme.Text,
            BorderSizePixel = 0,
            Text = "   " .. tostring(opt),
            TextSize = 12,
            Font = FNT.M,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutoButtonColor = false,
        }, listHolder)
        Corner(optBtn, 7)

        optBtn.MouseEnter:Connect(function()
            optBtn.BackgroundColor3 = Theme.Button
            optBtn.TextColor3 = Theme.Accent2
        end)
        optBtn.MouseLeave:Connect(function()
            optBtn.BackgroundColor3 = Theme.Surface2
            optBtn.TextColor3 = Theme.Text
        end)
        optBtn.MouseButton1Click:Connect(function()
            current = opt
            selText.Text = tostring(opt)
            SetConfig(opts.key, opt)
            PlayToggleSound(true)
            toggleDrop()
            if opts.callback then task.spawn(opts.callback, opt) end
        end)
    end

    headBtn.MouseButton1Click:Connect(toggleDrop)

    Refreshers[#Refreshers + 1] = function()
        current = Config[opts.key] or options[1] or "-"
        selText.Text = tostring(current)
        if opts.callback then task.spawn(opts.callback, current) end
    end
    if opts.callback then task.defer(opts.callback, current) end
end

local function ColorPicker(page, opts)
    local row = Panel(page, UDim2.new(1, 0, 0, 82))
    Register(row, opts.title .. " " .. (opts.desc or ""))

    local title = Text(row, opts.title, 13.5, FNT.B, "Text")
    title.Position = UDim2.fromOffset(18, 10)
    title.Size = UDim2.new(1, -110, 0, 18)

    local desc = Text(row, opts.desc or "เลือกสีที่ต้องการใช้งาน", 11, FNT.R, "Sub")
    desc.Position = UDim2.fromOffset(18, 28)
    desc.Size = UDim2.new(1, -110, 0, 15)

    if opts.badge then
        title.Size = UDim2.new(1, -165, 0, 18)
        desc.Size = UDim2.new(1, -165, 0, 15)
        AttachBadge(row, opts.badge, 150)
    end

    local preview = New("Frame", {
        Size = UDim2.fromOffset(58, 22),
        Position = UDim2.new(1, -74, 0, 12),
        BackgroundColor3 = HexToColor3(Config[opts.key]),
        BorderSizePixel = 0,
    }, row)
    Corner(preview, 6)
    Stroke(preview, Theme.Text, 1, 0.5)

    local swatchHolder = New("Frame", {
        Size = UDim2.new(1, -36, 0, 24),
        Position = UDim2.fromOffset(18, 49),
        BackgroundTransparency = 1,
    }, row)
    New("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, swatchHolder)

    local buttons = {}
    local function updateVisual()
        local cur = string.upper(tostring(Config[opts.key] or "FFFFFF"))
        preview.BackgroundColor3 = HexToColor3(cur)
        for _, item in ipairs(buttons) do
            local selected = (item.hex == cur)
            item.stroke.Color = selected and Theme.Text or Theme.Stroke
            item.stroke.Thickness = selected and 2 or 1
            item.stroke.Transparency = selected and 0 or 0.4
        end
    end

    for _, sw in ipairs(ColorSwatches) do
        local btn = New("TextButton", {
            Size = UDim2.fromOffset(22, 22),
            BackgroundColor3 = HexToColor3(sw.hex),
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            LayoutOrder = Next(swatchHolder),
        }, swatchHolder)
        Corner(btn, 6)
        local st = Stroke(btn, Theme.Stroke, 1, 0.4)
        buttons[#buttons + 1] = { btn = btn, stroke = st, hex = sw.hex }

        btn.MouseButton1Click:Connect(function()
            SetConfig(opts.key, sw.hex)
            PlayToggleSound(true)
            updateVisual()
            if opts.callback then task.spawn(opts.callback, sw.hex) end
        end)
    end

    updateVisual()

    Refreshers[#Refreshers + 1] = function()
        updateVisual()
        if opts.callback then task.spawn(opts.callback, Config[opts.key]) end
    end
end

local BindingKey = false

local MouseDisplayNames = {
    MouseButton1 = "คลิกซ้าย (MB1)",
    MouseButton2 = "คลิกขวา (MB2)",
    MouseButton3 = "คลิกกลาง (MB3)",
}

local function FormatBindName(raw)
    local s = tostring(raw or "Insert")
    return MouseDisplayNames[s] or s
end

local function Keybind(page, opts)
    local fallback = opts.default or "Insert"
    local row = Panel(page, UDim2.new(1, 0, 0, 58), "TextButton")
    HoverRow(row)
    Register(row, opts.title .. " " .. (opts.desc or ""))

    local title = Text(row, opts.title, 13.5, FNT.B, "Text")
    title.Position = UDim2.fromOffset(18, 10)
    title.Size = UDim2.new(1, -165, 0, 18)

    local desc = Text(row, opts.desc or "คลิกแล้วกดปุ่มที่ต้องการเพื่อเปลี่ยน", 11.5, FNT.R, "Sub")
    desc.Position = UDim2.fromOffset(18, 30)
    desc.Size = UDim2.new(1, -165, 0, 16)

    if opts.badge then
        title.Size = UDim2.new(1, -235, 0, 18)
        desc.Size = UDim2.new(1, -235, 0, 16)
        AttachBadge(row, opts.badge, 220)
    end

    local keyBox = New("Frame", {
        Size = UDim2.fromOffset(132, 28),
        Position = UDim2.new(1, -148, 0.5, -14),
        BackgroundColor3 = Theme.Surface2,
        BorderSizePixel = 0,
    }, row)
    Corner(keyBox, 7)
    local keyStroke = Stroke(keyBox, Theme.Accent, 1, 0.4)

    local keyText = Text(keyBox, FormatBindName(Config[opts.key] or fallback), 11, FNT.B, "Accent2", Enum.TextXAlignment.Center)
    keyText.Size = UDim2.fromScale(1, 1)

    local listening = false
    local listenReady = false
    local listenTick = 0

    local function updateLabel()
        keyText.Text = listening and "กดปุ่ม / คลิกเมาส์..." or FormatBindName(Config[opts.key] or fallback)
        keyStroke.Color = listening and Theme.Text or Theme.Accent
    end

    row.MouseButton1Click:Connect(function()
        if listening then return end
        listening = true
        listenReady = false
        listenTick = tick()
        BindingKey = true
        PlayToggleSound(true)
        updateLabel()
    end)

    Track(UIS.InputEnded:Connect(function(input)
        if listening and not listenReady and IsPointer(input) then
            listenReady = true
        end
    end))

    Track(UIS.InputBegan:Connect(function(input)
        if not listening then return end
        if not listenReady and (tick() - listenTick) < 0.2 then return end

        if input.UserInputType == Enum.UserInputType.Keyboard then
            listening = false
            listenReady = false
            task.defer(function() BindingKey = false end)
            if input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode ~= Enum.KeyCode.Unknown then
                SetConfig(opts.key, input.KeyCode.Name)
                PlayToggleSound(true)
                if opts.callback then task.spawn(opts.callback, input.KeyCode.Name) end
            end
            updateLabel()
        elseif opts.allowMouse and string.sub(input.UserInputType.Name, 1, 11) == "MouseButton" then
            listening = false
            listenReady = false
            task.defer(function() BindingKey = false end)
            SetConfig(opts.key, input.UserInputType.Name)
            PlayToggleSound(true)
            if opts.callback then task.spawn(opts.callback, input.UserInputType.Name) end
            updateLabel()
        end
    end))

    Refreshers[#Refreshers + 1] = function()
        listening = false
        listenReady = false
        updateLabel()
    end
end

local function InfoLabel(page, text)
    local row = Panel(page, UDim2.new(1, 0, 0, 36))
    Register(row, text)
    local lbl = Text(row, text, 11.5, FNT.M, "Sub")
    lbl.Position = UDim2.fromOffset(18, 0)
    lbl.Size = UDim2.new(1, -36, 1, 0)
    return row
end

--==================================================
-- HOME PAGE
--==================================================

local Home = MakePage("Home", "หน้าหลัก", "ZYROX SHOP  •  รับประกันคุณภาพความ PREMIUM")

local Hero = Panel(Home, UDim2.new(1, 0, 0, 84))
Tint(Hero)
AddHudBrackets(Hero, 9, Theme.Accent2, 0.45)

local HomeUI = {
    PerfBar = {},
    PerfHist = {},
    sessionStart = os.time(),
}

HomeUI.HeroSub = Text(Hero, "", 11, FNT.M, "Muted")
HomeUI.HeroSub.Position = UDim2.fromOffset(20, 14)
HomeUI.HeroSub.Size = UDim2.new(0.6, 0, 0, 16)
HomeUI.HeroName = Text(Hero, LocalPlayer.DisplayName, 24, FNT.B, Color3.new(1, 1, 1))
HomeUI.HeroName.Position = UDim2.fromOffset(20, 32)
HomeUI.HeroName.Size = UDim2.new(0.6, 0, 0, 38)
GoldGrad(HomeUI.HeroName, 0)
HomeUI.HeroClock = Text(Hero, "", 26, FNT.B, "Text", Enum.TextXAlignment.Right)
HomeUI.HeroClock.Position = UDim2.new(0.5, 0, 0, 16)
HomeUI.HeroClock.Size = UDim2.new(0.5, -20, 0, 34)
HomeUI.HeroDate = Text(Hero, "", 10, FNT.M, "Muted", Enum.TextXAlignment.Right)
HomeUI.HeroDate.Position = UDim2.new(0.5, 0, 0, 52)
HomeUI.HeroDate.Size = UDim2.new(0.5, -20, 0, 16)

local MapImage = "rbxthumb://type=GameIcon&id=" .. tostring(game.GameId) .. "&w=150&h=150"
local MapCard = Panel(Home, UDim2.new(1, 0, 0, 112))
MapCard.ClipsDescendants = true

local MapBG = New("ImageLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Image = MapImage,
    ScaleType = Enum.ScaleType.Crop,
    ImageTransparency = 0.88,
}, MapCard)
Corner(MapBG, 12)

local MapFade = New("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Theme.Surface,
    BorderSizePixel = 0,
}, MapCard)
New("UIGradient", {
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(1, 0.72),
    }),
}, MapFade)
Corner(MapFade, 12)
Tint(MapCard)

local MapIcon = New("ImageLabel", {
    Size = UDim2.fromOffset(80, 80),
    Position = UDim2.fromOffset(16, 16),
    BackgroundColor3 = Theme.Button,
    BorderSizePixel = 0,
    Image = MapImage,
    ScaleType = Enum.ScaleType.Crop,
}, MapCard)
Corner(MapIcon, 12)
Stroke(MapIcon, Theme.Accent, 1.5, 0.4)

local MapName = Text(MapCard, tostring(game.Name or "Unknown"), 16, FNT.B, "Text")
MapName.Position = UDim2.fromOffset(110, 16)
MapName.Size = UDim2.new(1, -126, 0, 24)

local MapBy = Text(MapCard, "กำลังโหลดข้อมูลแมพ...", 11, FNT.R, "Muted")
MapBy.Position = UDim2.fromOffset(110, 41)
MapBy.Size = UDim2.new(1, -126, 0, 16)

local Chips = New("Frame", {
    Size = UDim2.new(1, -126, 0, 24),
    Position = UDim2.fromOffset(110, 70),
    BackgroundTransparency = 1,
}, MapCard)
New("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, Chips)

local function Chip(text)
    local c = New("TextLabel", {
        Size = UDim2.fromOffset(0, 24),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Theme.Surface2,
        TextColor3 = Theme.Sub,
        BorderSizePixel = 0,
        Text = text,
        TextSize = 10,
        Font = FNT.M,
        LayoutOrder = Next(Chips),
    }, Chips)
    Corner(c, 8)
    Stroke(c, Theme.Stroke, 1, 0.5)
    Pad(c, 10, 10, 0, 0)
    return c
end

local ChipPlace = Chip("ID " .. tostring(game.PlaceId))
local ChipPlayers = Chip("ผู้เล่น -/-")

task.spawn(function()
    pcall(function()
        local info = MarketplaceService:GetProductInfo(game.PlaceId)
        if info then
            if info.Name and info.Name ~= "" then
                MapName.Text = tostring(info.Name)
                BrandSub.Text = tostring(info.Name)
            end
            MapBy.Text = (info.Creator and info.Creator.Name) and ("โดย " .. tostring(info.Creator.Name)) or ""
        end
    end)
end)

local function Stat(parent, label, size)
    local c = Panel(parent, size)
    local bar = New("Frame", {
        Size = UDim2.fromOffset(3, 18),
        Position = UDim2.fromOffset(0, 12),
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, c)
    Corner(bar, 2)
    GoldGrad(bar, 90)
    local l = Text(c, label, 10, FNT.M, "Muted")
    l.Position = UDim2.fromOffset(16, 11)
    l.Size = UDim2.new(1, -30, 0, 14)
    local v = Text(c, "-", 14, FNT.B, "Text")
    v.Position = UDim2.fromOffset(16, 30)
    v.Size = UDim2.new(1, -30, 0, 22)
    return v
end

local Grid = New("Frame", {
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    LayoutOrder = Next(Home),
}, Home)
New("UIGridLayout", {
    CellSize = UDim2.new(0.5, -5, 0, 62),
    CellPadding = UDim2.fromOffset(10, 10),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, Grid)

HomeUI.StatPlayer = Stat(Grid, "ผู้เล่น")
HomeUI.StatTime = Stat(Grid, "เวลาในเซิร์ฟ")
HomeUI.StatFps = Stat(Grid, "FPS")
HomeUI.StatPing = Stat(Grid, "Ping")

local PerfCard = Panel(Home, UDim2.new(1, 0, 0, 116))
Tint(PerfCard)
local PerfTitle = Text(PerfCard, "ประสิทธิภาพ (FPS)", 12, FNT.B, "Text")
PerfTitle.Position = UDim2.fromOffset(18, 12)
PerfTitle.Size = UDim2.new(0.5, 0, 0, 18)
local PerfAvg = Text(PerfCard, "", 11, FNT.M, "Sub", Enum.TextXAlignment.Right)
PerfAvg.Position = UDim2.new(0.5, 0, 0, 12)
PerfAvg.Size = UDim2.new(0.5, -18, 0, 18)
local PerfBars = New("Frame", {
    Size = UDim2.new(1, -36, 0, 64),
    Position = UDim2.fromOffset(18, 38),
    BackgroundTransparency = 1,
}, PerfCard)

local PERF_N = 24
for i = 1, PERF_N do
    local b = New("Frame", {
        Size = UDim2.new(1 / PERF_N, -2, 0, 2),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new((i - 1) / PERF_N, 1, 1, 0),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
    }, PerfBars)
    Corner(b, 2)
    HomeUI.PerfBar[i] = b
    HomeUI.PerfHist[i] = 0
end

local function PerfUpdate()
    table.remove(HomeUI.PerfHist, 1)
    HomeUI.PerfHist[#HomeUI.PerfHist + 1] = Metrics.fps
    local peak, sum, cnt = 60, 0, 0
    for _, v in ipairs(HomeUI.PerfHist) do
        if v > peak then peak = v end
        if v > 0 then sum = sum + v; cnt = cnt + 1 end
    end
    for i, v in ipairs(HomeUI.PerfHist) do
        local b = HomeUI.PerfBar[i]
        b.Size = UDim2.new(1 / PERF_N, -2, math.clamp(v / peak, 0.04, 1), 0)
        b.BackgroundColor3 = Level(v, 50, 30, true)
        b.BackgroundTransparency = v == 0 and 1 or 0.08
    end
    PerfAvg.Text = "เฉลี่ย " .. tostring(cnt > 0 and math.floor(sum / cnt + 0.5) or 0) .. " FPS"
end

local function RefreshHome()
    local hr = tonumber(os.date("%H")) or 12
    HomeUI.HeroSub.Text = (hr >= 5 and hr < 12 and "อรุณสวัสดิ์")
        or (hr >= 12 and hr < 17 and "สวัสดีตอนบ่าย")
        or (hr >= 17 and hr < 21 and "สวัสดีตอนเย็น")
        or "ราตรีสวัสดิ์"
    HomeUI.HeroClock.Text = os.date("%H:%M")
    HomeUI.HeroDate.Text = os.date("%d / %m / %Y")
    local sec = math.max(0, os.time() - HomeUI.sessionStart)
    HomeUI.StatPlayer.Text = LocalPlayer.DisplayName
    HomeUI.StatTime.Text = string.format("%02d:%02d:%02d", math.floor(sec / 3600), math.floor((sec % 3600) / 60), sec % 60)
    HomeUI.StatFps.Text = tostring(Metrics.fps)
    HomeUI.StatFps.TextColor3 = Level(Metrics.fps, 50, 30, true)
    HomeUI.StatPing.Text = tostring(Metrics.ping) .. " ms"
    HomeUI.StatPing.TextColor3 = Level(Metrics.ping, 80, 160, false)
    ChipPlayers.Text = string.format("ผู้เล่น %d/%d", #Players:GetPlayers(), Players.MaxPlayers)
    PerfUpdate()
end

task.spawn(function()
    while Screen.Parent and not Destroyed do
        local homeVisible = (not Guard.PanicActive) and Main.Visible and CurrentTab == "Home"
        if StatsGui.Enabled or homeVisible then
            Metrics.ping = GetPing()
        end
        if StatsGui.Enabled then
            RefreshStats()
        end
        if Main.Visible and not Guard.PanicActive then
            TopClockLabel.Text = os.date("%H:%M:%S") .. " • " .. tostring(Metrics.fps)
            if homeVisible then
                RefreshHome()
            end
            for _, fn in ipairs(StatusCheckers) do
                pcall(fn)
            end
        end
        task.wait(1)
    end
end)

--==================================================
-- AIMBOT PAGE
--==================================================
do
AimbotPage = MakePage("Aimbot", "AIMBOT", "รองรับโหมดกล้อง คุมเมาส์ โหมดมือถือ และเป้ากลางจอ")
AddSearchBar(AimbotPage, "พิมพ์เพื่อค้นหาฟังก์ชัน Aimbot...")

Section(AimbotPage, "AIMBOT (PC)")

Toggle(AimbotPage, {
    key = "Aimbot",
    title = "เปิดใช้งาน Aimbot",
    desc = "เปิดระบบAIMBOTตามโหมดที่เลือกด้านล่าง",
    badge = "risk",
    check = function()
        return workspace.CurrentCamera ~= nil and (Config.AimMode ~= "Mouse" or HasMouseMoveRel)
    end,
})

Dropdown(AimbotPage, {
    key = "AimMode",
    title = "โหมดการล็อค (Camera / Mouse)",
    desc = "Camera = ดึงมุมกล้อง | Mouse = ขยับเมาส์เข้าหาเป้า",
    options = { "Camera", "Mouse" },
    callback = function(opt)
        if opt == "Mouse" and not HasMouseMoveRel then
            Toast("ตัวรันนี้ไม่รองรับคุมเมาส์ (สลับใช้กล้องอัตโนมัติ)")
        end
    end,
})

Toggle(AimbotPage, {
    key = "AlwaysAim",
    title = "ล็อคตลอดเวลา (Always Aim)",
    desc = "ทำงานทันทีโดยไม่ต้องกดปุ่มล็อคเป้าค้างไว้",
    check = function() return Config.Aimbot == true end,
})

Keybind(AimbotPage, {
    key = "AimKey",
    default = "MouseButton2",
    allowMouse = true,
    title = "ปุ่มกดล็อคเป้า (Aim Key)",
    desc = "รองรับ คลิกซ้าย คลิกขวา คลิกกลาง และปุ่มคีย์บอร์ดทุกปุ่ม",
})

Toggle(AimbotPage, {
    key = "SilentAim",
    title = "Silent Aim (กระสุนติดตามเป้า)",
    desc = "เบี่ยงทิศทางกระสุนเข้าเป้าหมายโดยไม่ต้องหันหน้าจอ (จำกัดมุมปลอดภัย)",
    badge = "risk",
    check = function() return SilentHookSuccess == true end,
})

Toggle(AimbotPage, {
    key = "AutoFire",
    title = "ยิงอัตโนมัติ (Auto Fire)",
    desc = "กดยิงให้อัตโนมัติเมื่อล็อคเป้าหมายสำเร็จ",
    badge = "risk",
    check = function() return Config.Aimbot or Config.SilentAim or Config.MobileAimbot end,
})

Toggle(AimbotPage, {
    key = "VisibleOnly",
    title = "ล็อคเฉพาะตัวที่มองเห็น (Visible Only)",
    desc = "ไม่ล็อคเป้าหมายที่หลบอยู่หลังกำแพง",
    check = function() return Config.Aimbot or Config.SilentAim or Config.MobileAimbot end,
})

Dropdown(AimbotPage, {
    key = "AimPart",
    title = "ส่วนที่ต้องการล็อค (Aim Part)",
    desc = "เลือกตำแหน่งบนตัวเป้าหมาย (Head / Neck / Chest)",
    options = { "Head", "Neck", "Chest" },
})

Slider(AimbotPage, {
    key = "AimOffsetX",
    title = "ปรับแกน X ตำแหน่งล็อคหัว (X-Axis Offset)",
    desc = "ปรับเลื่อนจุดล็อค ซ้าย (-) / ขวา (+) จากจุดศูนย์กลางหัว",
    min = -3,
    max = 3,
    step = 0.05,
})

Slider(AimbotPage, {
    key = "AimOffsetY",
    title = "ปรับแกน Y ตำแหน่งล็อคหัว (Y-Axis Offset)",
    desc = "ปรับเลื่อนจุดล็อค ต่ำลง (-) / สูงขึ้น (+) จากจุดศูนย์กลางหัว",
    min = -3,
    max = 3,
    step = 0.05,
})

Section(AimbotPage, "FOV (PC / Mobile)")

Toggle(AimbotPage, {
    key = "ShowFOV",
    title = "แสดงวงกลม FOV (Show FOV Circle)",
    desc = "แสดงขอบเขตการตรวจจับเป้าหมายกลางหน้าจอ",
    check = function() return FovGui ~= nil and (Config.Aimbot or Config.SilentAim or Config.MobileAimbot) end,
})

ColorPicker(AimbotPage, {
    key = "FOVColor",
    title = "สีวงกลม FOV (FOV Circle Color)",
    desc = "เลือกสีของเส้นวงกลม FOV",
    callback = function(hex)
        FovStroke.Color = HexToColor3(hex, Theme.Accent)
    end,
})

Slider(AimbotPage, {
    key = "AimFOV",
    title = "ขนาดวง FOV (FOV Radius)",
    desc = "ปรับความกว้างของรัศมีวงกลมกลางจอ (15 - 300 px)",
    min = 15,
    max = 300,
    step = 5,
    suffix = " px",
    callback = function(v)
        lastFovRadius = v
        FovCircle.Size = UDim2.fromOffset(v * 2, v * 2)
    end,
})

Slider(AimbotPage, {
    key = "AimSmooth",
    title = "ความนุ่มนวล (Smoothness)",
    desc = "0 = ล็อคทันที, ค่ามากขึ้น = หันกล้อง/เมาส์เนียนขึ้น",
    min = 0,
    max = 1,
    step = 0.05,
})

Slider(AimbotPage, {
    key = "AimMaxDist",
    title = "ระยะล็อคเป้าหมาย (Aimbot Max Distance)",
    desc = "ปรับระยะสูงสุดที่ต้องการให้ Aimbot ล็อคเป้าหมาย",
    min = 50,
    max = 3000,
    step = 50,
    suffix = " m",
})

Section(AimbotPage, "เป้ากลางจอ (PC / Mobile)")

Toggle(AimbotPage, {
    key = "CrosshairEnabled",
    title = "เปิดใช้งานเป้ากลางจอ (Show Crosshair)",
    desc = "แสดงเป้าเล็งกลางหน้าจอทับศูนย์เล็งของเกม",
    check = function() return CrosshairGui ~= nil and CrosshairGui.Parent ~= nil end,
    callback = function()
        RebuildCrosshair()
    end,
})

Dropdown(AimbotPage, {
    key = "CrosshairStyle",
    title = "รูปแบบเป้ากลางจอ (Crosshair Style)",
    desc = "เลือกสไตล์เป้าเล็งที่ต้องการ (กากบาท / จุด / วงกลม / ตัว T)",
    options = {
        "กากบาท (Cross)",
        "กากบาท + จุด (Cross + Dot)",
        "จุด (Dot)",
        "วงกลม (Circle)",
        "ตัว T (T-Shape)",
    },
    callback = function()
        RebuildCrosshair()
    end,
})

Slider(AimbotPage, {
    key = "CrosshairSize",
    title = "ขนาดเป้ากลางจอ (Crosshair Size)",
    desc = "ปรับขนาดความใหญ่ของเส้นและจุดเป้าเล็ง",
    min = 4,
    max = 40,
    step = 1,
    suffix = " px",
    callback = function()
        RebuildCrosshair()
    end,
})

ColorPicker(AimbotPage, {
    key = "CrosshairColor",
    title = "สีเป้ากลางจอ (Crosshair Color)",
    desc = "เลือกสีของเป้าเล็งกลางหน้าจอ",
    callback = function()
        RebuildCrosshair()
    end,
})

Section(AimbotPage, "AIMBOT (Mobile)")

Toggle(AimbotPage, {
    key = "MobileAimbot",
    title = "เปิดใช้งาน Aimbot มือถือ (Mobile Mode)",
    desc = "ระบบล็อคเป้าสำหรับหน้าจอสัมผัส (ใช้งานได้ทันทีโดยไม่ต้องใช้เมาส์)",
    badge = "risk",
    check = function() return workspace.CurrentCamera ~= nil end,
    callback = function(v)
        if not v then MobileLocked = false end
        RefreshMobileBtnVisual()
    end,
})

Toggle(AimbotPage, {
    key = "MobileADSLock",
    title = "เล็งเพื่อล็อคหัว (Aim / ADS Lock)",
    desc = "ล็อคหัวอัตโนมัติทันทีเมื่อกดเล็งหรือซูมสโคปในเกม",
    check = function() return Config.MobileAimbot == true end,
})

Toggle(AimbotPage, {
    key = "MobileLockBtn",
    title = "แสดงปุ่มล็อคเป้าลอยบนหน้าจอ",
    desc = "ปุ่มวงกลมลากย้ายตำแหน่งได้ กดเพื่อล็อคเป้าขณะยิง",
    check = function() return Config.MobileAimbot == true and Config.MobileBtnMode ~= "ล็อคอัตโนมัติ (Auto)" end,
    callback = function()
        RefreshMobileBtnVisual()
    end,
})

Dropdown(AimbotPage, {
    key = "MobileBtnMode",
    title = "รูปแบบการกดปุ่มมือถือ",
    desc = "เลือกว่าจะกดค้าง กดเปิด/ปิด หรือให้ล็อคอัตโนมัติตลอด",
    options = { "กดค้าง (Hold)", "กดเปิด/ปิด (Toggle)", "ล็อคอัตโนมัติ (Auto)" },
    callback = function()
        MobileLocked = false
        RefreshMobileBtnVisual()
    end,
})

Slider(AimbotPage, {
    key = "MobileBtnSize",
    title = "ขนาดปุ่มล็อคมือถือ",
    desc = "ปรับขนาดปุ่มล็อคเป้าให้พอดีกับนิ้ว",
    min = 45,
    max = 110,
    step = 5,
    suffix = " px",
    callback = function()
        RefreshMobileBtnVisual()
    end,
})
end
--==================================================
-- PVP PAGE (Player Silent Aim & Body-to-Head)
--==================================================
;(function()
    local PVPPage = MakePage("PVP", "โหมด PVP", "กระสุนดูดหัวผู้เล่น • ยิงตัวเข้าหัว • ตั้งค่าเฉพาะสายปะทะ")
    AddSearchBar(PVPPage, "พิมพ์เพื่อค้นหาฟังก์ชัน PVP...")

    Section(PVPPage, "กระสุนดูดหัวผู้เล่น (Silent Aim)")

    Toggle(PVPPage, {
        key = "PVPSilentAim",
        title = "เปิดใช้งานกระสุนดูดหัวผู้เล่น",
        desc = "เบี่ยงวิถีกระสุนเข้าผู้เล่นในระยะ FOV อัตโนมัติ (แยกจากโหมด Farm)",
        badge = "risk",
        check = function() return SilentHookSuccess == true end,
    })

    Toggle(PVPPage, {
        key = "PVPTeamCheck",
        title = "กรองเพื่อนร่วมทีม (Team Check)",
        desc = "ไม่ล็อคหรือเบี่ยงกระสุนใส่ผู้เล่นทีมเดียวกัน",
        badge = "safe",
    })

    Slider(PVPPage, {
        key = "PVPFOV",
        title = "ขอบเขตวงดูดหัว PVP (FOV)",
        desc = "รัศมีจับเป้าผู้เล่นกลางหน้าจอ (20 - 400 px)",
        min = 20,
        max = 400,
        step = 10,
        suffix = " px",
    })

    Slider(PVPPage, {
        key = "PVPMaxDist",
        title = "ระยะยิงสูงสุด PVP (Max Distance)",
        desc = "ระยะสูงสุดที่กระสุนดูดหัวผู้เล่นจะทำงาน",
        min = 50,
        max = 2500,
        step = 50,
        suffix = " m",
    })

    Slider(PVPPage, {
        key = "PVPHeadChance",
        title = "โอกาสเข้าหัว % (Headshot Chance)",
        desc = "ปรับเปอร์เซ็นต์การเบี่ยงเข้าหัวให้ดูเนียนขึ้น",
        min = 0,
        max = 100,
        step = 5,
        suffix = "%",
    })

    Section(PVPPage, "ยิงตัวเข้าหัว (Body-to-Head)")

    Toggle(PVPPage, {
        key = "BodyToHead",
        title = "เปิดใช้งานยิงตัวเข้าหัว",
        desc = "เมื่อเล็งหรือยิงโดนลำตัว/แขนขา ให้เบี่ยงจุดตกไปที่หัว",
        badge = "risk",
        check = function() return SilentHookSuccess == true end,
    })

    Toggle(PVPPage, {
        key = "BodyToHeadPlayersOnly",
        title = "ยิงตัวเข้าหัวเฉพาะผู้เล่น",
        desc = "ปิดถ้าต้องการให้มีผลกับเป้าอื่นด้วย",
        badge = "safe",
    })

    Dropdown(PVPPage, {
        key = "BodyToHeadPart",
        title = "จุดเล็งหลักเมื่อยิงตัวเข้าหัว",
        desc = "เลือกตำแหน่งเป้าหมายที่ต้องการให้กระสุนเบี่ยงไป",
        options = { "Head", "Neck", "Random" },
    })
end)()

--==================================================
-- ESP PAGE
--==================================================
do
local Functions = MakePage("Functions", "ESP", "มองทะลุผู้เล่นและไอเทม • ปรับสีและระยะมองได้")
AddSearchBar(Functions, "พิมพ์เพื่อค้นหาฟังก์ชัน ESP...")

Section(Functions, "ESP ผู้เล่น (PC / Mobile)")

Slider(Functions, {
    key = "PlayerDist",
    title = "ระยะมองเห็นผู้เล่น (Player Max Distance)",
    desc = "ปรับระยะสูงสุดที่ต้องการให้แสดง ESP ผู้เล่น",
    min = 50,
    max = 3000,
    step = 50,
    suffix = " m",
})

Toggle(Functions, {
    key = "ESPPlayers",
    title = "ESP ผู้เล่น (Players)",
    desc = "เปิด/ปิดการมองทะลุผู้เล่นทั้งหมดในแมพ",
    badge = "safe",
    check = function() return EspGui ~= nil and EspGui.Parent ~= nil end,
})

Toggle(Functions, {
    key = "ESPName",
    title = "แสดงชื่อ (Name)",
    desc = "แสดงชื่อ DisplayName บนหัวผู้เล่น",
    check = function() return Config.ESPPlayers == true and EspGui ~= nil end,
})

ColorPicker(Functions, {
    key = "PlayerColor",
    title = "สีชื่อผู้เล่น (Player Name Color)",
    desc = "เลือกสีป้ายชื่อผู้เล่น",
})

Toggle(Functions, {
    key = "ESPHealth",
    title = "แสดงหลอดเลือด (Health)",
    desc = "แสดงแถบเลือดพร้อมเปลี่ยนสีตามเปอร์เซ็นต์",
    check = function() return Config.ESPPlayers == true and EspGui ~= nil end,
})

Toggle(Functions, {
    key = "ESPDist",
    title = "แสดงระยะทาง (Distance)",
    desc = "แสดงระยะห่างจากตัวเรา (หน่วยเมตร)",
    check = function() return Config.ESPPlayers == true and EspGui ~= nil end,
})

Toggle(Functions, {
    key = "ESPHighlight",
    title = "ไฮไลท์ตัวละคร (Highlight)",
    desc = "เรืองแสงขอบตัวละครทะลุกำแพง",
    check = function() return Config.ESPPlayers == true and EspGui ~= nil end,
})

ColorPicker(Functions, {
    key = "HighlightColor",
    title = "สีไฮไลท์ตัวละคร (Highlight Color)",
    desc = "เลือกสีเรืองแสงตัวละครผู้เล่น",
})

Toggle(Functions, {
    key = "WallCheckColor",
    title = "แยกสีตัวละครหลังกำแพง (Wall Check Color)",
    desc = "เปลี่ยนสีไฮไลท์อัตโนมัติเมื่อเป้าหมายหลบอยู่หลังกำแพง",
    check = function() return Config.ESPPlayers == true and Config.ESPHighlight == true end,
})

ColorPicker(Functions, {
    key = "WallHighlightColor",
    title = "สีไฮไลท์หลังกำแพง (Behind Wall Color)",
    desc = "เลือกสีตัวละครตอนอยู่หลังกำแพง (บังไม่เห็นตัว)",
})

Section(Functions, "ESP ไอเทม (PC / Mobile)")

Toggle(Functions, {
    key = "ESPItems",
    title = "ESP ไอเทม (Items)",
    desc = "แสดงชื่อและระยะของไอเทมที่ตกตามพื้น",
    badge = "safe",
    check = function() return EspGui ~= nil and workspace:FindFirstChild("WarZWorldDrops") ~= nil end,
})

ColorPicker(Functions, {
    key = "ItemColor",
    title = "สีชื่อไอเทม (Item Color)",
    desc = "เลือกสีป้ายชื่อไอเทมที่ตกตามพื้น",
})

Slider(Functions, {
    key = "ItemDist",
    title = "ระยะมองเห็นไอเทม (Item Max Distance)",
    desc = "ปรับระยะสูงสุดที่ต้องการให้แสดงไอเทม",
    min = 50,
    max = 1000,
    step = 50,
    suffix = " m",
})
end
--==================================================
-- EXTRA PAGE
--==================================================
;(function()
    local ExtraPage = MakePage("Extra", "โหมดฟังก์ชันเสริม", "Auto Med • Recoil / Spread • Fast Pickup • Anti-AFK")
    AddSearchBar(ExtraPage, "พิมพ์เพื่อค้นหาฟังก์ชันเสริม...")

    local VirtualUser = game:GetService("VirtualUser")

    local EX = {
        flags = ExtraFlags,
        conns = ExtraConns,
        state = nil,
        lastMed = 0,
        lastPitch = nil,
        interactKey = Enum.KeyCode.E,
        pickupInitDone = false,
        keyMap = {
            [1] = Enum.KeyCode.One, [2] = Enum.KeyCode.Two, [3] = Enum.KeyCode.Three,
            [4] = Enum.KeyCode.Four, [5] = Enum.KeyCode.Five, [6] = Enum.KeyCode.Six,
        },
        medWords = {
            "ยา", "ปฐมพยาบาล", "ผ้าพัน", "เข็ม", "มอร์ฟีน", "bandage", "medkit", "medic",
            "syringe", "morphine", "painkiller", "antibiotic", "heal", "firstaid", "salve", "antidote", "vitamin",
        },
    }

    function EX.GetRoot()
        local ch = LocalPlayer.Character
        return ch and ch:FindFirstChild("HumanoidRootPart")
    end

    function EX.RefreshState()
        local found
        pcall(function()
            if not getgc then return end
            for _, v in pairs(getgc(true)) do
                if type(v) == "table" and v.health and v.quickslots and v.medicalCooldownUntil then
                    found = v
                end
            end
        end)
        if found then
            EX.state = found
            ExtraState = found
        end
    end

    task.spawn(function()
        while ExtraRunning and not Destroyed do
            if EX.flags.AutoMed and not Guard.PanicActive then
                EX.RefreshState()
            end
            task.wait(1.5)
        end
    end)

    function EX.IsMedName(n)
        local l = tostring(n):lower()
        for _, k in ipairs(EX.medWords) do
            if l:find(k, 1, true) then return true end
        end
        return false
    end

    function EX.HudSlots()
        local out = {}
        local hud = PlayerGui:FindFirstChild("WarZGameplayHUD")
        local q = hud and hud:FindFirstChild("Quickslots")
        if not q then return out end
        for i = 1, 6 do
            local slot = q:FindFirstChild("Slot" .. i)
            if slot then
                local nm = slot:FindFirstChild("ItemName")
                local qty = slot:FindFirstChild("Quantity")
                local name = nm and nm.Text or ""
                local count = qty and tonumber(qty.Text) or 0
                if name ~= "" then
                    out[i] = { name = name, qty = count, med = EX.IsMedName(name) }
                end
            end
        end
        return out
    end

    function EX.MedTotal()
        local total = 0
        for _, s in pairs(EX.HudSlots()) do
            if s.med then total += s.qty end
        end
        return total
    end

    function EX.PressKey(kc)
        pcall(function() if keypress then keypress(kc) end end)
        task.wait(0.05)
        pcall(function() if keyrelease then keyrelease(kc) end end)
    end

    function EX.UseMed()
        local slots = EX.HudSlots()
        local best, bestQty = nil, -1
        for i, s in pairs(slots) do
            if s.med and s.qty > bestQty then best, bestQty = i, s.qty end
        end
        if best and EX.keyMap[best] then
            EX.PressKey(EX.keyMap[best])
            return true
        end
        local mc = PlayerGui:FindFirstChild("WarZMobileControls")
        local btn = mc and mc:FindFirstChild("SafeArea") and mc.SafeArea:FindFirstChild("QuickHeal")
        if btn then
            pcall(function() if firesignal then firesignal(btn.Activated) end end)
            pcall(function() if firesignal then firesignal(btn.MouseButton1Click) end end)
            return true
        end
        return false
    end

    task.spawn(function()
        while ExtraRunning and not Destroyed do
            if EX.flags.AutoMed and not Guard.PanicActive then
                pcall(function()
                    local char = LocalPlayer.Character
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    local hp = hum and hum.Health or 100
                    if hp > 0 and hp <= EX.flags.HealAt and EX.MedTotal() > EX.flags.Keep
                        and (os.clock() - EX.lastMed) >= EX.flags.MedDelay then
                        if EX.UseMed() then EX.lastMed = os.clock() end
                    end
                end)
            end
            task.wait(0.25)
        end
    end)

    EX.conns[#EX.conns + 1] = RunService.RenderStepped:Connect(function()
        if not EX.flags.Recoil or Guard.PanicActive then
            EX.lastPitch = nil
            return
        end
        local cam = workspace.CurrentCamera
        if not cam then return end
        local cf = cam.CFrame
        local pitch = math.asin(math.clamp(cf.LookVector.Y, -1, 1))
        if EX.lastPitch then
            local d = pitch - EX.lastPitch
            if d > 0.0006 then
                local comp = d * (EX.flags.RecoilStrength / 100)
                cam.CFrame = cf * CFrame.Angles(-comp, 0, 0)
                pitch = pitch - comp
            end
        end
        EX.lastPitch = pitch
    end)

    -- Lazy init: เร่งตัวจับเป้าเก็บของของเกมเมื่อเปิดดูดของไว (ไม่กดเก็บอัตโนมัติ)
    function EX.EnsurePickupModules()
        if EX.pickupInitDone then return end
        EX.pickupInitDone = true
        pcall(function()
            local sess = ReplicatedStorage:FindFirstChild("WarZSession")
            local mod = sess and sess:FindFirstChild("PickupTargetResolver")
            if mod and mod:IsA("ModuleScript") then
                local PTR = require(mod)
                if type(PTR) == "table" then
                    PTR.ScanSeconds = 0.01
                    PTR.AimPaddingPixels = 260
                end
            end
        end)
        pcall(function()
            local settingsFolder = ReplicatedStorage:FindFirstChild("WarZSettings")
            local mod = settingsFolder and settingsFolder:FindFirstChild("Client")
            if mod and mod:IsA("ModuleScript") then
                local C = require(mod)
                local b = C.values and C.values.bind and C.values.bind.Interact
                if type(b) == "string" and Enum.KeyCode[b] then
                    EX.interactKey = Enum.KeyCode[b]
                end
            end
        end)
    end

    function EX.ScanDrops()
        local now = os.clock()
        if now - dropState.lastScan < 0.35 then return dropState.cache end
        dropState.lastScan = now

        local root = EX.GetRoot()
        if not root then return dropState.cache end

        local list = {}
        local dropsFolder = workspace:FindFirstChild("WarZWorldDrops")
        if dropsFolder then
            for _, d in ipairs(dropsFolder:GetChildren()) do
                local pp = d:FindFirstChild("PickupPoint")
                local part = (pp and pp:IsA("BasePart") and pp) or (d:IsA("BasePart") and d)
                if part then
                    local dist = (part.Position - root.Position).Magnitude
                    if dist <= EX.flags.PickRange then
                        list[#list + 1] = { part = part, dist = dist }
                    end
                end
            end
        else
            for _, d in ipairs(workspace:GetChildren()) do
                if d:IsA("BasePart") then
                    local attrs = d:GetAttributes()
                    if attrs.WarZMoneyBag or attrs.Drop or attrs.ItemId or attrs.Pickup then
                        local dist = (d.Position - root.Position).Magnitude
                        if dist <= EX.flags.PickRange then
                            list[#list + 1] = { part = d, dist = dist }
                        end
                    end
                end
            end
        end
        table.sort(list, function(a, b) return a.dist < b.dist end)
        dropState.cache = list
        return list
    end

    task.spawn(function()
        while ExtraRunning and not Destroyed do
            if EX.flags.FastPick and not Guard.PanicActive then
                EX.EnsurePickupModules()
                pcall(function()
                    local root = EX.GetRoot()
                    local drops = EX.ScanDrops()
                    if root and #drops > 0 and firetouchinterest then
                        for i = 1, math.min(#drops, 3) do
                            local part = drops[i].part
                            if part and part.Parent then
                                firetouchinterest(root, part, 0)
                                firetouchinterest(root, part, 1)
                            end
                        end
                    end
                end)
            end
            task.wait(math.clamp(EX.flags.PickSpeed or 0.12, 0.05, 1))
        end
    end)

    EX.conns[#EX.conns + 1] = LocalPlayer.Idled:Connect(function()
        pcall(function() VirtualUser:CaptureController() end)
        pcall(function() VirtualUser:ClickButton2(Vector2.new()) end)
    end)

    Section(ExtraPage, "ปั้มยาAuto (PC / Mobile)")
    Toggle(ExtraPage, { key = "AutoMed", title = "ปั้มยาออโต้", desc = "ใช้ยาอัตโนมัติเมื่อ HP ต่ำ", callback = function(v) ExtraFlags.AutoMed = v end })
    Slider(ExtraPage, { key = "MedKeep", title = "เหลือยาไว้ (ชิ้น)", desc = "เก็บยาขั้นต่ำไว้ในตัว", min = 0, max = 20, step = 1, callback = function(v) ExtraFlags.Keep = v end })
    Slider(ExtraPage, { key = "HealAt", title = "ใช้ยาเมื่อ HP <=", desc = "เกณฑ์เลือดที่เริ่มใช้ยา", min = 10, max = 95, step = 1, callback = function(v) ExtraFlags.HealAt = v end })
    Slider(ExtraPage, { key = "MedDelay", title = "หน่วงระหว่างใช้ (วิ)", desc = "ระยะห่างก่อนกดใช้ยาครั้งถัดไป", min = 1, max = 10, step = 0.1, suffix = " s", callback = function(v) ExtraFlags.MedDelay = v end })
    InfoLabel(ExtraPage, "คูลดาวน์ยาของเกม = 4 วิ (GlobalCooldown) + grace 0.5")

    Section(ExtraPage, "ลดดีด / ลดกระจาย (PC / Mobile)")
    Toggle(ExtraPage, { key = "Recoil", title = "ลดดีด (Recomp)", desc = "ชดเชยแรงดีดมุมกล้องอัตโนมัติ", badge = "risk", callback = function(v) ExtraFlags.Recoil = v end })
    Slider(ExtraPage, { key = "RecoilStrength", title = "แรงชดเชยดีด %", desc = "ความแรงในการลดแรงดีด", min = 0, max = 100, step = 5, suffix = "%", callback = function(v) ExtraFlags.RecoilStrength = v end })
    Toggle(ExtraPage, { key = "Spread", title = "ลดกระจาย (Spread)", desc = "ลดค่า spread/cone ใน payload ของ Remote", badge = "risk", callback = function(v) ExtraFlags.Spread = v end })
    Slider(ExtraPage, { key = "SpreadStrength", title = "ลดกระจาย %", desc = "เปอร์เซ็นต์การลดการกระจายของกระสุน", min = 0, max = 100, step = 5, suffix = "%", callback = function(v) ExtraFlags.SpreadStrength = v end })

    Section(ExtraPage, "ดูดของไว (PC / Mobile)")
    Toggle(ExtraPage, { key = "FastPick", title = "ดูดของไว", desc = "เร่งการจับเป้าและดึงของในระยะ โดยไม่กดเก็บอัตโนมัติ", badge = "risk", callback = function(v) ExtraFlags.FastPick = v; if v then EX.EnsurePickupModules() end end })
    Slider(ExtraPage, { key = "PickRange", title = "ระยะดูด (studs)", desc = "รัศมีสแกนไอเท็มรอบตัว", min = 5, max = 200, step = 5, suffix = " s", callback = function(v) ExtraFlags.PickRange = v end })
    Slider(ExtraPage, { key = "PickSpeed", title = "ความเร็ว (วิ/รอบ)", desc = "หน่วงเวลาระหว่างรอบดูดของ", min = 0.05, max = 1, step = 0.01, suffix = " s", callback = function(v) ExtraFlags.PickSpeed = v end })
end)()

--==================================================
-- FARM PAGE (Zombie / Boss Silent Headshot & ESP)
--==================================================
;(function()
    local FarmPage = MakePage("Farm", "โหมด Farm", "กระสุนดูดหัวซอมบี้ / บอส • ESP แยกสีและปรับระยะมองได้")
    AddSearchBar(FarmPage, "พิมพ์เพื่อค้นหาฟังก์ชัน Farm...")

    Section(FarmPage, "กระสุนดูดหัว (Silent Headshot)")

    Toggle(FarmPage, {
        key = "FarmZombieSilent",
        title = "กระสุนดูดหัวซอมบี้ (Zombie Headshot)",
        desc = "เบี่ยงกระสุนเข้าหัวซอมบี้ทั่วไปในระยะ FOV อัตโนมัติ",
        badge = "risk",
        check = function() return SilentHookSuccess == true end,
    })

    Toggle(FarmPage, {
        key = "FarmBossSilent",
        title = "กระสุนดูดหัวบอส (Boss Headshot)",
        desc = "เบี่ยงกระสุนเข้าหัวบอสในระยะ FOV อัตโนมัติ",
        badge = "risk",
        check = function() return SilentHookSuccess == true end,
    })

    Slider(FarmPage, {
        key = "FarmFOV",
        title = "ขอบเขตวงดูดหัว Farm (Farm FOV)",
        desc = "รัศมีการจับเป้าซอมบี้/บอสกลางหน้าจอ (20 - 400 px)",
        min = 20,
        max = 400,
        step = 10,
        suffix = " px",
    })

    Slider(FarmPage, {
        key = "FarmMaxDist",
        title = "ระยะกระสุนดูดหัวสูงสุด (Max Distance)",
        desc = "ระยะสูงสุดที่กระสุนจะดูดเข้าหัวซอมบี้/บอส",
        min = 50,
        max = 2500,
        step = 50,
        suffix = " m",
    })

    Section(FarmPage, "ESP ซอมบี้ & บอส (แยกสี + ปรับระยะ)")

    Toggle(FarmPage, {
        key = "ESPZombies",
        title = "เปิดใช้งาน ESP ซอมบี้ / บอส",
        desc = "แสดงตำแหน่ง ชื่อ เลือด และระยะของซอมบี้กับบอส",
        badge = "safe",
        check = function() return EspGui ~= nil and EspGui.Parent ~= nil end,
    })

    Slider(FarmPage, {
        key = "ZombieDist",
        title = "ระยะการมองเห็นซอมบี้ / บอส (ESP Distance)",
        desc = "ปรับขอบเขตระยะสูงสุดที่แสดง ESP ซอมบี้และบอส",
        min = 50,
        max = 2500,
        step = 50,
        suffix = " m",
    })

    ColorPicker(FarmPage, {
        key = "ZombieColor",
        title = "สี ESP ซอมบี้ (Zombie Color)",
        desc = "เลือกสีป้ายชื่อและแถบเลือดของซอมบี้ทั่วไป",
    })

    ColorPicker(FarmPage, {
        key = "BossColor",
        title = "สี ESP บอส (Boss Color)",
        desc = "เลือกสีป้ายชื่อและแถบเลือดของบอส (แยกจากซอมบี้ชัดเจน)",
    })

    Toggle(FarmPage, {
        key = "ESPZombieName",
        title = "แสดงชื่อซอมบี้ / บอส",
        desc = "แสดงป้าย [ZOMBIE] / [BOSS] บนหัว",
        check = function() return Config.ESPZombies == true end,
    })

    Toggle(FarmPage, {
        key = "ESPZombieHealth",
        title = "แสดงหลอดเลือดซอมบี้ / บอส",
        desc = "แสดงแถบ HP ตามสีที่เลือก",
        check = function() return Config.ESPZombies == true end,
    })

    Toggle(FarmPage, {
        key = "ESPZombieDist",
        title = "แสดงระยะห่างซอมบี้ / บอส",
        desc = "แสดงระยะห่างเป็นเมตร",
        check = function() return Config.ESPZombies == true end,
    })
end)()

--==================================================
-- SETTINGS PAGE
--==================================================
local FloatApplyPosition
;(function()
    local Settings = MakePage("Settings", "ตั้งค่า", "ปรับแต่งระบบ ZYROX SHOP  •  กด End เพื่อซ่อนจอฉุกเฉิน")

    Section(Settings, "ระบบ")

    Keybind(Settings, {
        key = "ToggleKey",
        default = "Insert",
        title = "ปุ่มเปิด/ปิดเมนู (Menu Keybind)",
        desc = "คลิกแล้วกดปุ่มที่ต้องการ (กด Esc เพื่อยกเลิก) • กด End = ซ่อนทั้งหมด",
    })

    Toggle(Settings, {
        key = "SoundEnabled",
        title = "เสียงตอนเปิด/ปิดฟังก์ชัน",
        desc = "เล่นเสียงสั้นๆ เมื่อกดสวิตช์",
    })

    Toggle(Settings, {
        key = "StatsVisible",
        title = "แสดง FPS / MS",
        desc = "กล่องเล็กลากย้ายตำแหน่งได้",
        callback = function(v) StatsGui.Enabled = (not Guard.PanicActive) and v end,
        check = function() return StatsGui ~= nil and StatsGui.Enabled == true end,
    })

    Slider(Settings, {
        key = "UIScalePercent",
        title = "ขนาดหน้าต่าง",
        desc = "ปรับเพิ่มจากขนาดอัตโนมัติตามหน้าจอ",
        min = 60,
        max = 120,
        step = 5,
        suffix = "%",
        callback = function() ApplyScale(true) end,
    })

    Section(Settings, "Config & ความปลอดภัย")

    local CfgCard = Panel(Settings, UDim2.new(1, 0, 0, 62))
    local CfgTitle = Text(CfgCard, "บันทึกอัตโนมัติ", 13, FNT.M, "Text")
    CfgTitle.Position = UDim2.fromOffset(16, 11)
    CfgTitle.Size = UDim2.new(1, -140, 0, 20)
    local CfgDesc = Text(CfgCard, writefile and CONFIG_FILE or "executor นี้ไม่รองรับการเขียนไฟล์", 10, FNT.R, "Muted")
    CfgDesc.Position = UDim2.fromOffset(16, 33)
    CfgDesc.Size = UDim2.new(1, -140, 0, 18)
    local CfgPill = StatusPill(CfgCard, 108)
    CfgPill.AnchorPoint = Vector2.new(1, 0.5)
    CfgPill.Position = UDim2.new(1, -14, 0.5, 0)

    local ResetRow = Panel(Settings, UDim2.new(1, 0, 0, 50), "TextButton")
    HoverRow(ResetRow)
    local ResetLabel = Text(ResetRow, "รีเซ็ตการตั้งค่าทั้งหมด", 12, FNT.M, "Sub")
    ResetLabel.Position = UDim2.fromOffset(16, 0)
    ResetLabel.Size = UDim2.new(1, -32, 1, 0)

    local resetArmed = false
    ResetRow.MouseButton1Click:Connect(function()
        if not resetArmed then
            resetArmed = true
            ResetLabel.Text = "กดอีกครั้งเพื่อยืนยันการรีเซ็ต"
            ResetLabel.TextColor3 = Theme.Accent2
            task.delay(3, function()
                if resetArmed and ResetLabel.Parent then
                    resetArmed = false
                    ResetLabel.Text = "รีเซ็ตการตั้งค่าทั้งหมด"
                    ResetLabel.TextColor3 = Theme.Sub
                end
            end)
            return
        end
        resetArmed = false
        ResetLabel.Text = "รีเซ็ตการตั้งค่าทั้งหมด"
        ResetLabel.TextColor3 = Theme.Sub

        for k, v in pairs(Defaults) do Config[k] = v end
        MobileLocked = false
        Collapsed = {}
        for _, secs in pairs(SectionsByPage) do
            for _, sec in ipairs(secs) do
                sec.collapsed = false
                sec.refresh(true)
            end
        end
        for _, fn in ipairs(Refreshers) do pcall(fn) end
        lastFovRadius = Config.AimFOV
        FovCircle.Size = UDim2.fromOffset(Config.AimFOV * 2, Config.AimFOV * 2)
        FovStroke.Color = HexToColor3(Config.FOVColor, Theme.Accent)
        RebuildCrosshair()
        MobileBtn.Position = UDim2.fromScale(Config.MobileBtnX, Config.MobileBtnY)
        RefreshMobileBtnVisual()
        Tween(Main, 0.25, { Position = UDim2.fromScale(Config.WindowX, Config.WindowY) }, Enum.EasingStyle.Quint)
        ApplyScale(true)
        if FloatApplyPosition then FloatApplyPosition() end
        StatsBox.Position = UDim2.fromScale(Config.StatsX, Config.StatsY)
        StatsGui.Enabled = (not Guard.PanicActive) and Config.StatsVisible
        SelectTab(Config.LastTab)
        SaveConfig(true)
        Toast("รีเซ็ตการตั้งค่าแล้ว")
    end)

    local DestroyRow = Panel(Settings, UDim2.new(1, 0, 0, 54), "TextButton")
    HoverRow(DestroyRow)
    local DestroyStroke = DestroyRow:FindFirstChildOfClass("UIStroke")
    if DestroyStroke then
        DestroyStroke.Color = RGB(235, 75, 90)
        DestroyStroke.Transparency = 0.55
    end

    local DestroyTitle = Text(DestroyRow, "ทำลายสคริปต์ทั้งหมด (Unload Script)", 13, FNT.B, RGB(245, 95, 110))
    DestroyTitle.Position = UDim2.fromOffset(18, 9)
    DestroyTitle.Size = UDim2.new(1, -110, 0, 18)

    local DestroyDesc = Text(DestroyRow, "หยุดการทำงานทั้งหมดทันที", 11, FNT.R, "Muted")
    DestroyDesc.Position = UDim2.fromOffset(18, 28)
    DestroyDesc.Size = UDim2.new(1, -110, 0, 16)

    local DestroyBadge = New("TextLabel", {
        Size = UDim2.fromOffset(74, 24),
        Position = UDim2.new(1, -90, 0.5, -12),
        BackgroundColor3 = RGB(235, 75, 90),
        BackgroundTransparency = 0.85,
        Text = "DESTROY",
        TextColor3 = RGB(255, 115, 125),
        Font = FNT.B,
        TextSize = 10,
        BorderSizePixel = 0,
    }, DestroyRow)
    Corner(DestroyBadge, 7)
    Stroke(DestroyBadge, RGB(235, 75, 90), 1, 0.45)

    local destroyArmed = false
    DestroyRow.MouseButton1Click:Connect(function()
        if not destroyArmed then
            destroyArmed = true
            PlayToggleSound(false)
            DestroyTitle.Text = "กดอีกครั้งเพื่อยืนยันการทำลายสคริปต์!"
            DestroyBadge.Text = "CONFIRM"
            DestroyBadge.BackgroundTransparency = 0.2
            DestroyBadge.TextColor3 = Color3.new(1, 1, 1)
            task.delay(3, function()
                if destroyArmed and DestroyRow.Parent then
                    destroyArmed = false
                    DestroyTitle.Text = "ทำลายสคริปต์ทั้งหมด (Unload Script)"
                    DestroyBadge.Text = "DESTROY"
                    DestroyBadge.BackgroundTransparency = 0.85
                    DestroyBadge.TextColor3 = RGB(255, 115, 125)
                end
            end)
            return
        end
        UnloadScript()
    end)
end)()

--==================================================
-- SIDEBAR CATEGORIES
--==================================================

CatGroup("เมนูหลัก")
Category("หน้าหลัก", "Home", "grid")
Category("Aimbot", "Aimbot", "target")
Category("โหมด PVP", "PVP", "target")
Category("ESP", "Functions", "sliders")
Category("โหมด Farm", "Farm", "bolt")
Category("โหมดฟังก์ชันเสริม", "Extra", "plusbox")
CatGroup("ระบบ")
Category("ตั้งค่า", "Settings", "ring")

--==================================================
-- FLOATING ZS BUTTON & KEYBIND + PANIC HIDE (END)
--==================================================

ToggleGui = New("ScreenGui", {
    Name = "ZYROX_SHOP_Floating",
    ResetOnSpawn = false,
    DisplayOrder = 999999,
    IgnoreGuiInset = true,
}, GetHiddenGuiParent())

local Float = New("Frame", {
    Size = UDim2.fromOffset(50, 50),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(Config.FloatX, Config.FloatY),
    BackgroundTransparency = 1,
    Active = true,
}, ToggleGui)

local ZS = New("ImageButton", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Theme.Bg,
    Image = LOGO_ASSET_ID,
    ScaleType = Enum.ScaleType.Crop,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Active = true,
}, Float)
Corner(ZS, 14)
local ZSStroke = Stroke(ZS, Color3.new(1, 1, 1), 2, 0.05)
New("UIGradient", {
    Rotation = 45,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.Accent),
        ColorSequenceKeypoint.new(0.5, Theme.Accent2),
        ColorSequenceKeypoint.new(1, Theme.AccentDeep),
    }),
}, ZSStroke)

FloatApplyPosition = function()
    Float.Position = UDim2.fromScale(Config.FloatX, Config.FloatY)
end

MakeDraggable(ZS, Float, "FloatX", "FloatY", function()
    if Guard.PanicActive then return end
    SetWindow(not Config.WindowVisible)
end)

local function SetPanicHide(active)
    Guard.PanicActive = active
    if active then
        CurrentTarget = nil
        LockedTarget = nil
        ReleaseAutoFire(0, 0)
        for _, g in ipairs({ Screen, ToggleGui, StatsGui, EspGui, FovGui, CrosshairGui, MobileGui }) do
            if g then
                pcall(function() g.Enabled = false end)
            end
        end
    else
        if Screen then Screen.Enabled = true end
        if ToggleGui then ToggleGui.Enabled = true end
        if EspGui then EspGui.Enabled = true end
        if StatsGui then StatsGui.Enabled = Config.StatsVisible == true end
        RebuildCrosshair()
        RefreshMobileBtnVisual()
        Toast("คืนค่าหน้าจอและฟังก์ชันแล้ว")
    end
end

Track(UIS.InputBegan:Connect(function(input, gp)
    if gp or Destroyed or BindingKey then return end
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if input.KeyCode == Guard.PanicKey then
            SetPanicHide(not Guard.PanicActive)
            return
        end
        if Guard.PanicActive then return end
        local bindKey = Enum.KeyCode[Config.ToggleKey] or Enum.KeyCode.Insert
        if input.KeyCode == bindKey then
            SetWindow(not Config.WindowVisible)
        end
    end
end))

--==================================================
-- PVP RAYCAST / BODY-TO-HEAD FALLBACK HOOK
--==================================================
do
    local PVP_HookBusy = false
    local function PVP_AimDir(origin, targetPart, fallbackDir)
        if not targetPart or not targetPart.Parent then return fallbackDir end
        local delta = targetPart.Position - origin
        if delta.Magnitude < 1e-4 then return fallbackDir end
        local mag = (typeof(fallbackDir) == "Vector3" and fallbackDir.Magnitude > 0) and fallbackDir.Magnitude or delta.Magnitude
        return delta.Unit * mag
    end

    if not Env.ZYROX_PVP_RAY_HOOKED and type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" and type(checkcaller) == "function" then
        Env.ZYROX_PVP_RAY_HOOKED = true
        pcall(function()
            local prevRay
            prevRay = hookmetamethod(game, "__namecall", function(self, ...)
                local method = getnamecallmethod()
                if not Destroyed and not Env.ZYROX_UNLOADED and not Guard.PanicActive and not PVP_HookBusy and not checkcaller() then
                    if (Config.PVPSilentAim or Config.BodyToHead) and self == workspace then
                        if method == "Raycast" then
                            local args = table.pack(...)
                            local origin, direction = args[1], args[2]
                            if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" then
                                PVP_HookBusy = true
                                local okP, targetPart = pcall(PVP_ResolveSilentTarget, nil)
                                PVP_HookBusy = false
                                if okP and targetPart and targetPart.Parent and IsAngleWithinLimit(origin, direction, targetPart.Position, 65) then
                                    args[2] = PVP_AimDir(origin, targetPart, direction)
                                    return prevRay(self, table.unpack(args, 1, args.n))
                                end
                            end
                        elseif method == "FindPartOnRay" or method == "FindPartOnRayWithWhitelist" or method == "FindPartOnRayWithIgnoreList" then
                            local args = table.pack(...)
                            local ray = args[1]
                            if typeof(ray) == "Ray" then
                                PVP_HookBusy = true
                                local okP, targetPart = pcall(PVP_ResolveSilentTarget, nil)
                                PVP_HookBusy = false
                                if okP and targetPart and targetPart.Parent and IsAngleWithinLimit(ray.Origin, ray.Direction, targetPart.Position, 65) then
                                    args[1] = Ray.new(ray.Origin, PVP_AimDir(ray.Origin, targetPart, ray.Direction))
                                    return prevRay(self, table.unpack(args, 1, args.n))
                                end
                            end
                        end
                    end
                end
                return prevRay(self, ...)
            end)
        end)
    end
end

--==================================================
-- START
--==================================================

SelectTab("Home")
StatsGui.Enabled = Config.StatsVisible
Metrics.ping = GetPing()
RefreshStats()
RefreshHome()

if Config.WindowVisible then
    PlayOpen()
else
    Main.Visible = false
end
if not LoadedFromFile then SaveConfig(true) end

print("[ZYROX SHOP] UI + WarZ ESP, Aimbot (PC/Mobile ADS + X/Y Offset), Crosshair & Stealth Guard Loaded" .. (LoadedFromFile and " (Config loaded)" or " (new Config)"))
