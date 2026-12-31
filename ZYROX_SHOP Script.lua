-- ZYROX SHOP UI (Register-Safe + Type-Safe + WarZ ESP + PC/Mobile Aimbot + Crosshair + Stealth Guard)

local Svc = {
    Players = game:GetService("Players"),
    UIS = game:GetService("UserInputService"),
    TweenService = game:GetService("TweenService"),
    HttpService = game:GetService("HttpService"),
    MarketplaceService = game:GetService("MarketplaceService"),
    RunService = game:GetService("RunService"),
    StatsService = game:GetService("Stats"),
    SoundService = game:GetService("SoundService"),
    Debris = game:GetService("Debris"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    VIM = game:GetService("VirtualInputManager"),
}

local Players = Svc.Players
local UIS = Svc.UIS
local TweenService = Svc.TweenService
local HttpService = Svc.HttpService
local MarketplaceService = Svc.MarketplaceService
local RunService = Svc.RunService
local StatsService = Svc.StatsService
local SoundService = Svc.SoundService
local Debris = Svc.Debris
local ReplicatedStorage = Svc.ReplicatedStorage
local VIM = Svc.VIM

local FNT = (function()
    local function E(name)
        local ok, v = pcall(function() return Enum.Font[name] end)
        return ok and v or Enum.Font.Gotham
    end
    local families = {
        Montserrat = { R = E("Montserrat"), M = E("MontserratMedium"), B = E("MontserratBold") },
        BuilderSans = { R = E("BuilderSans"), M = E("BuilderSansMedium"), B = E("BuilderSansBold") },
        Gotham = { R = Enum.Font.Gotham, M = Enum.Font.GothamMedium, B = Enum.Font.GothamBold },
    }
    return families.Montserrat or families.Gotham
end)()

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local LOGO_ASSET_ID = "rbxassetid://134788884575580"
do
    local LOGO_URL = "https://cdn.discordapp.com/attachments/1568800731438518362/1585453294938103808/IMG_8593.png"
    local LOGO_FALLBACK_URL = "https://media.discordapp.net/attachments/1568800731438518362/1585453294938103808/IMG_8593.png?ex=6b305af1&is=6b2f0971&hm=7e9366eaf84143e026b2c1a930cf0bf494992b929dee977b38330e1c372e36e9&format=png"
    local fileName = "ZYROX_SHOP_Logo.png"
    if writefile and getcustomasset then
        local hasCached = false
        if isfile and readfile then
            local ok, exists = pcall(isfile, fileName)
            if ok and exists then
                local okRead, content = pcall(readfile, fileName)
                if okRead and content and #content > 100 then hasCached = true end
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
            if okAsset and customAsset then LOGO_ASSET_ID = customAsset end
        end
    end
end

--==================================================
-- CONFIG (Auto Save / Auto Load)
--==================================================

local CONFIG_FILE = "ZYROX_SHOP_Config.json"

local Defaults = {
    Aimbot = false, AimMode = "Camera", AlwaysAim = false, AimKey = "MouseButton2",
    SilentAim = false, AutoFire = false, VisibleOnly = false, AimPart = "Head",
    AimOffsetX = 0, AimOffsetY = 0, AimFOV = 90, AimSmooth = 0.2, AimMaxDist = 1000,
    ShowFOV = true, FOVColor = "E4BA4C",
    AutoMed = false, MedKeep = 2, HealAt = 60, MedDelay = 4.3,
    Recoil = false, RecoilStrength = 70, Spread = false, SpreadStrength = 60,
    FastPick = false, PickRange = 40, PickSpeed = 0.12,
    BoostFPS = "Default",
    FarmZombieSilent = false, FarmBossSilent = false, FarmFOV = 160, FarmMaxDist = 800,
    ESPZombies = false, ZombieDist = 600, ZombieColor = "46E088", BossColor = "FF5A5A",
    ESPZombieName = false, ESPZombieHealth = false, ESPZombieDist = false,
    PVPSilentAim = false, PVPFOV = 160, PVPMaxDist = 900, PVPHeadChance = 100, PVPTeamCheck = false,
    BodyToHead = false, BodyToHeadPart = "Head", BodyToHeadPlayersOnly = false,
    CrosshairEnabled = false, CrosshairStyle = "กากบาท + จุด (Cross + Dot)", CrosshairSize = 12, CrosshairColor = "46E088",
    MobileAimbot = false, MobileADSLock = false, MobileLockBtn = false, MobileBtnMode = "กดค้าง (Hold)",
    MobileBtnSize = 68, MobileBtnX = 0.84, MobileBtnY = 0.52,
    ESPPlayers = true, ESPName = true, ESPHealth = true, ESPDist = true, ESPHighlight = true,
    PlayerDist = 800, PlayerColor = "FF5A5A", HighlightColor = "FF5A5A", WallCheckColor = true, WallHighlightColor = "B464FF",
    ESPItems = true, ItemDist = 300, ItemColor = "FFD250",
    ToggleKey = "Insert", SoundEnabled = true, StatsVisible = true, UIScalePercent = 100,
    LastTab = "Home", WindowVisible = true, Maximized = false, CollapsedSections = "",
    WindowX = 0.5, WindowY = 0.5, FloatX = 0.04, FloatY = 0.25, StatsX = 0.5, StatsY = 0.045,
}

local Config = {}
for k, v in pairs(Defaults) do Config[k] = v end

local LoadedFromFile = false
do
    if isfile and readfile then
        local ok, exists = pcall(isfile, CONFIG_FILE)
        if ok and exists then
            pcall(function()
                local data = HttpService:JSONDecode(readfile(CONFIG_FILE))
                if type(data) == "table" then
                    for k, v in pairs(Defaults) do
                        if type(data[k]) == type(v) then Config[k] = data[k] end
                    end
                    LoadedFromFile = true
                end
            end)
        end
    end
end

for _, k in ipairs({ "WindowX", "WindowY" }) do Config[k] = math.clamp(Config[k], 0.05, 0.95) end
for _, k in ipairs({ "FloatX", "FloatY", "StatsX", "StatsY", "MobileBtnX", "MobileBtnY" }) do Config[k] = math.clamp(Config[k], 0.02, 0.98) end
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

local SaveHooks, SaveToken = {}, 0
local function FireSave(state) for _, h in ipairs(SaveHooks) do pcall(h, state) end end
local function SaveConfig(instant)
    SaveToken = SaveToken + 1
    local token = SaveToken
    FireSave("saving")
    local function commit()
        if token ~= SaveToken then return end
        local result = "unsupported"
        if writefile then
            local ok = pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(Config)) end)
            result = ok and "saved" or "failed"
        end
        FireSave(result)
        if result == "saved" then
            task.delay(1.8, function() if token == SaveToken then FireSave("idle") end end)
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
    local ok, c = pcall(function() return Color3.fromHex(tostring(hex)) end)
    return (ok and c) or fallback or Color3.new(1, 1, 1)
end

--==================================================
-- STEALTH GUARD, THEME & RUNTIME TABLES
--==================================================

local Guard = { Enabled = true, PanicActive = false, MaxSilentAngleDeg = 22, PanicKey = Enum.KeyCode.End }
local function RGB(r, g, b) return Color3.fromRGB(r, g, b) end

local Theme = {
    Bg = RGB(6, 6, 9), Surface = RGB(12, 12, 17), Surface2 = RGB(18, 18, 25),
    Stroke = RGB(38, 36, 46), Text = RGB(248, 247, 244), Sub = RGB(175, 172, 166),
    Muted = RGB(106, 104, 100), Accent = RGB(228, 186, 76), Accent2 = RGB(255, 232, 154),
    AccentDeep = RGB(148, 112, 32), OnAccent = RGB(12, 11, 8), Button = RGB(24, 24, 32),
}

local ColorSwatches = {
    { name = "แดง", hex = "FF5A5A" }, { name = "ส้ม", hex = "FF9640" }, { name = "ทอง", hex = "E4BA4C" },
    { name = "เขียว", hex = "46E088" }, { name = "ฟ้า", hex = "3CE6FF" }, { name = "น้ำเงิน", hex = "4D8CFF" },
    { name = "ม่วง", hex = "B464FF" }, { name = "ชมพู", hex = "FF64C8" }, { name = "ขาว", hex = "F5F5F5" },
}

local Env = (getgenv and getgenv()) or _G
local App = {
    Destroyed = false,
    Screen = nil, ToggleGui = nil, StatsGui = nil, EspGui = nil, FovGui = nil, CrosshairGui = nil, MobileGui = nil,
    Main = nil, Deco = nil, Body = nil, Rail = nil, MainScale = nil, TopClockLabel = nil,
    FovCircle = nil, FovStroke = nil, MobileBtn = nil, MobileStroke = nil, MobileIcon = nil, MobileText = nil,
    FpsLabel = nil, MsLabel = nil, StatsBox = nil, BrandSub = nil, Float = nil, CatList = nil,
    oldNamecall = nil, oldRayHook = nil, SilentHookSuccess = false, firing = false,
    CurrentTarget = nil, LockedTarget = nil, CurrentFarmTarget = nil, MobileLocked = false,
    BindingKey = false, Opening = false, AnimToken = 0, ActiveToast = nil, CurrentTab = nil,
    FloatApplyPosition = nil, RestoreBoostFPS = nil,
    Conns = {}, ExtraConns = {}, HookedRemotes = {}, Refreshers = {}, StatusCheckers = {},
    Pages = {}, TabList = {}, SectionsByPage = {}, Collapsed = {},
    playerEntries = {}, itemEntries = {}, zombieEntries = {}, highlights = {},
    dropState = { cache = {}, lastScan = 0 },
    Metrics = { fps = 60, ping = 0 },
    ExtraRunning = true, ExtraState = nil,
    FpsOrig = { captured = false, lighting = {}, terrain = {}, effects = {}, parts = {}, textures = {} },
    ExtraFlags = {
        AutoMed = Config.AutoMed, Keep = Config.MedKeep, HealAt = Config.HealAt, MedDelay = Config.MedDelay,
        Recoil = Config.Recoil, RecoilStrength = Config.RecoilStrength,
        Spread = Config.Spread, SpreadStrength = Config.SpreadStrength,
        FastPick = Config.FastPick, PickRange = Config.PickRange, PickSpeed = Config.PickSpeed,
    },
}

local HasMouseMoveRel = (type(mousemoverel) == "function")
local UserGameSettings = nil
pcall(function() UserGameSettings = UserSettings():GetService("UserGameSettings") end)

local function Track(c) App.Conns[#App.Conns + 1] = c; return c end

local function HasSessionRequest()
    local sess = ReplicatedStorage:FindFirstChild("WarZSession")
    return sess and sess:FindFirstChild("Request") ~= nil
end

local function IsAngleWithinLimit(origin, currentDir, targetPos, maxDeg)
    if not origin or not targetPos then return false end
    local toTarget = targetPos - origin
    if toTarget.Magnitude < 0.01 then return false end
    local goalDir = toTarget.Unit
    local curDir = (currentDir and typeof(currentDir) == "Vector3" and currentDir.Magnitude > 0.01) and currentDir.Unit or goalDir
    return math.deg(math.acos(math.clamp(curDir:Dot(goalDir), -1, 1))) <= (maxDeg or 22)
end

local function CanModifySilentPayload(payload, origin, targetPos)
    if Guard.PanicActive then return false end
    local anySilent = Config.SilentAim or Config.PVPSilentAim or Config.BodyToHead or Config.FarmZombieSilent or Config.FarmBossSilent
    if not anySilent then return false end
    if Guard.Enabled and not HasSessionRequest() then return false end
    if type(payload) ~= "table" or (payload.action ~= "Fire" and payload.action ~= "Intent") then return false end
    local maxDeg = (Config.PVPSilentAim or Config.BodyToHead) and math.max(Guard.MaxSilentAngleDeg or 22, 45) or (Guard.MaxSilentAngleDeg or 22)
    return IsAngleWithinLimit(origin, payload.direction, targetPos, maxDeg)
end

--==================================================
-- UI HELPERS
--==================================================

local Orders = setmetatable({}, { __mode = "k" })
local function Next(parent) Orders[parent] = (Orders[parent] or 0) + 1; return Orders[parent] end
local function New(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end
local function Corner(parent, radius) return New("UICorner", { CornerRadius = UDim.new(0, radius) }, parent) end
local function Stroke(parent, color, thickness, transparency)
    return New("UIStroke", { Color = color, Thickness = thickness or 1, Transparency = transparency or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, parent)
end
local function Pad(parent, l, r, t, b)
    return New("UIPadding", { PaddingLeft = UDim.new(0, l or 0), PaddingRight = UDim.new(0, r or 0), PaddingTop = UDim.new(0, t or 0), PaddingBottom = UDim.new(0, b or 0) }, parent)
end
local function List(parent, padding) return New("UIListLayout", { Padding = UDim.new(0, padding or 0), SortOrder = Enum.SortOrder.LayoutOrder }, parent) end
local function Text(parent, text, size, font, color, align)
    local l = New("TextLabel", { BackgroundTransparency = 1, BorderSizePixel = 0, Text = text or "", TextSize = size or 13, Font = font or FNT.R, TextXAlignment = align or Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd }, parent)
    if type(color) == "string" then l.TextColor3 = Theme[color] elseif color then l.TextColor3 = color end
    return l
end
local function Tween(obj, t, props, style, dir)
    local tw = TweenService:Create(obj, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end
local function Apply(obj, animate, props)
    if animate then Tween(obj, 0.16, props) else for k, v in pairs(props) do obj[k] = v end end
end
local function GoldGrad(parent, rotation)
    return New("UIGradient", {
        Rotation = rotation or 0,
        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.AccentDeep), ColorSequenceKeypoint.new(0.35, Theme.Accent), ColorSequenceKeypoint.new(0.65, Theme.Accent2), ColorSequenceKeypoint.new(1, Theme.Accent) }),
    }, parent)
end
local function AddHudBrackets(parent, size, col, trans)
    local sz, c, tr = size or 8, col or Theme.Accent, trans or 0.45
    for _, v in ipairs({ {0,0}, {1,0}, {0,1}, {1,1} }) do
        New("Frame", { Size = UDim2.fromOffset(sz, 1), AnchorPoint = Vector2.new(v[1], v[2]), Position = UDim2.new(v[1], 0, v[2], 0), BackgroundColor3 = c, BackgroundTransparency = tr, BorderSizePixel = 0, ZIndex = 6 }, parent)
        New("Frame", { Size = UDim2.fromOffset(1, sz), AnchorPoint = Vector2.new(v[1], v[2]), Position = UDim2.new(v[1], 0, v[2], 0), BackgroundColor3 = c, BackgroundTransparency = tr, BorderSizePixel = 0, ZIndex = 6 }, parent)
    end
end
local function Panel(parent, size, class)
    local f = New(class or "Frame", { BorderSizePixel = 0, LayoutOrder = Next(parent) }, parent)
    if class == "TextButton" then f.Text = ""; f.AutoButtonColor = false end
    if size then f.Size = size end
    f.BackgroundColor3 = Theme.Surface; f.BackgroundTransparency = 0.04
    Corner(f, 12); Stroke(f, Theme.Stroke, 1, 0.3)
    return f
end
local function HoverRow(btn)
    local st = btn:FindFirstChildOfClass("UIStroke")
    btn.MouseEnter:Connect(function() btn.BackgroundColor3 = Theme.Surface2; if st then st.Color = Theme.Accent; st.Transparency = 0.55 end end)
    btn.MouseLeave:Connect(function() btn.BackgroundColor3 = Theme.Surface; if st then st.Color = Theme.Stroke; st.Transparency = 0.3 end end)
end
local function Tint(parent)
    local t = New("Frame", { Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1) }, parent)
    Corner(t, 12)
    local g = GoldGrad(t, 25)
    g.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 1) })
    return t
end
local function IsPointer(input) return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch end
local function IsMove(input) return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType.Touch end

local function Icon(parent, kind, x, y)
    local box = New("Frame", { Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(x, y), BackgroundTransparency = 1 }, parent)
    local parts = {}
    local function rect(px, py, w, h, r, rot)
        local f = New("Frame", { Size = UDim2.fromOffset(w, h), Position = UDim2.fromOffset(px, py), BorderSizePixel = 0, Rotation = rot or 0 }, box)
        Corner(f, r or 1); parts[#parts + 1] = { f = f }; return f
    end
    if kind == "grid" then rect(1,1,7,7,2); rect(10,1,7,7,2); rect(1,10,7,7,2); rect(10,10,7,7,2)
    elseif kind == "target" then
        local r = New("Frame", { Size = UDim2.fromOffset(14,14), Position = UDim2.fromOffset(2,2), BackgroundTransparency = 1, BorderSizePixel = 0 }, box)
        Corner(r, 7); parts[#parts + 1] = { stroke = Stroke(r, Color3.new(1,1,1), 1.8, 0) }
        rect(8,0,2,5,1); rect(8,13,2,5,1); rect(0,8,5,2,1); rect(13,8,5,2,1)
    elseif kind == "plusbox" then
        local r = New("Frame", { Size = UDim2.fromOffset(14,14), Position = UDim2.fromOffset(2,2), BackgroundTransparency = 1, BorderSizePixel = 0 }, box)
        Corner(r, 4); parts[#parts + 1] = { stroke = Stroke(r, Color3.new(1,1,1), 1.8, 0) }
        rect(8,5,2,8,1); rect(5,8,8,2,1)
    elseif kind == "bolt" then rect(8,1,5,7,1,22); rect(5,8,7,2,1); rect(6,10,5,7,1,22)
    elseif kind == "sliders" then rect(1,2,16,2,1); rect(1,8,11,2,1); rect(1,14,14,2,1)
    elseif kind == "close" then rect(1,8,16,2,1,45); rect(1,8,16,2,1,-45)
    elseif kind == "max" then
        local r = New("Frame", { Size = UDim2.fromOffset(12,12), Position = UDim2.fromOffset(3,3), BackgroundTransparency = 1, BorderSizePixel = 0 }, box)
        Corner(r, 3); parts[#parts + 1] = { stroke = Stroke(r, Color3.new(1,1,1), 2, 0) }
    else
        local r = New("Frame", { Size = UDim2.fromOffset(16,16), Position = UDim2.fromOffset(1,1), BackgroundTransparency = 1, BorderSizePixel = 0 }, box)
        Corner(r, 8); parts[#parts + 1] = { stroke = Stroke(r, Color3.new(1,1,1), 2, 0) }; rect(7,7,4,4,2)
    end
    return function(c)
        for _, p in ipairs(parts) do if p.stroke then p.stroke.Color = c else p.f.BackgroundColor3 = c end end
    end
end

--==================================================
-- ROOT GUI & CLEANUP ENGINE
--==================================================

local function GetHiddenGuiParent()
    if gethui then local ok, ui = pcall(gethui); if ok and ui then return ui end end
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    return (ok and cg) or PlayerGui
end

local function UnloadScript()
    if App.Destroyed then return end
    App.Destroyed = true; App.ExtraRunning = false
    pcall(function() RunService:UnbindFromRenderStep("ZYROX_Aimbot") end)
    if App.firing then
        App.firing = false
        pcall(function()
            local cam = workspace.CurrentCamera
            VIM:SendMouseButtonEvent(cam and cam.ViewportSize.X * 0.5 or 0, cam and cam.ViewportSize.Y * 0.5 or 0, 0, false, game, 1)
        end)
    end
    for _, c in ipairs(App.Conns) do pcall(function() c:Disconnect() end) end; table.clear(App.Conns)
    for _, c in ipairs(App.ExtraConns) do pcall(function() c:Disconnect() end) end; table.clear(App.ExtraConns)
    table.clear(App.dropState.cache); App.CurrentFarmTarget = nil
    for _, e in pairs(App.zombieEntries) do pcall(function() if e.bb then e.bb:Destroy() end end) end; table.clear(App.zombieEntries)
    if type(restorefunction) == "function" then
        for _, entry in ipairs(App.HookedRemotes) do if type(entry.original) == "function" then pcall(function() restorefunction(entry.original) end) end end
        if type(App.oldNamecall) == "function" then pcall(function() restorefunction(App.oldNamecall) end) end
        if type(App.oldRayHook) == "function" then pcall(function() restorefunction(App.oldRayHook) end) end
    end
    table.clear(App.HookedRemotes)
    Env.ZYROX_HOOKED_NAMECALL = false; Env.ZYROX_PVP_RAY_HOOKED = false; Env.ZYROX_UNLOADED = true
    Env.ZYROX_MAIN_LOADED = false
    for _, g in ipairs({ App.Screen, App.ToggleGui, App.StatsGui, App.EspGui, App.FovGui, App.CrosshairGui, App.MobileGui }) do
        pcall(function() if g then g:Destroy() end end)
    end
    if App.RestoreBoostFPS then pcall(App.RestoreBoostFPS) end
    print("[ZYROX SHOP] Script completely unloaded & destroyed.")
end

pcall(function()
    RunService:UnbindFromRenderStep("ZYROX_Aimbot")
    local guiNames = { "ZYROX_SHOP_UI", "ZYROX_SHOP_Floating", "ZYROX_SHOP_Stats", "ZYROX_SHOP_ESP", "ZYROX_SHOP_FOV", "ZYROX_SHOP_Crosshair", "ZYROX_SHOP_Mobile" }
    for _, v in ipairs(PlayerGui:GetChildren()) do if table.find(guiNames, v.Name) then v:Destroy() end end
    local ep = GetHiddenGuiParent()
    if ep then for _, name in ipairs(guiNames) do local old = ep:FindFirstChild(name); if old then old:Destroy() end end end
end)

Env.ZYROX_UNLOADED = false
App.Screen = New("ScreenGui", { Name = "ZYROX_SHOP_UI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 999998, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, GetHiddenGuiParent())
App.Screen.Destroying:Connect(function() if not App.Destroyed then UnloadScript() end end)

--==================================================
-- CROSSHAIR OVERLAY (Type-Safe & Nil-Guarded)
--==================================================

local CrosshairRefs = {
    T = nil,
    B = nil,
    L = nil,
    R = nil,
    D = nil,
    Ring = nil,
    RingStroke = nil,
}

local function RebuildCrosshair()
    if not App.CrosshairGui then return end
    local refs = CrosshairRefs
    if not (refs.T and refs.B and refs.L and refs.R and refs.D and refs.Ring and refs.RingStroke) then
        return
    end

    App.CrosshairGui.Enabled = (not Guard.PanicActive) and Config.CrosshairEnabled
    local col = HexToColor3(Config.CrosshairColor, RGB(70, 224, 136))
    local sz = math.clamp(Config.CrosshairSize or 12, 4, 40)
    local style = tostring(Config.CrosshairStyle or "กากบาท + จุด (Cross + Dot)")
    local thick = math.max(2, math.floor(sz / 6))
    local gap = math.max(3, math.floor(sz * 0.35))

    for _, arm in ipairs({ refs.T, refs.B, refs.L, refs.R, refs.D }) do
        arm.BackgroundColor3 = col
        arm.Visible = false
    end
    refs.Ring.Visible = false
    refs.RingStroke.Color = col

    if style == "กากบาท (Cross)" or style == "กากบาท + จุด (Cross + Dot)" then
        refs.T.Visible = true; refs.B.Visible = true; refs.L.Visible = true; refs.R.Visible = true
        refs.T.Size = UDim2.fromOffset(thick, sz); refs.T.Position = UDim2.new(0.5, 0, 0.5, -gap)
        refs.B.Size = UDim2.fromOffset(thick, sz); refs.B.Position = UDim2.new(0.5, 0, 0.5, gap)
        refs.L.Size = UDim2.fromOffset(sz, thick); refs.L.Position = UDim2.new(0.5, -gap, 0.5, 0)
        refs.R.Size = UDim2.fromOffset(sz, thick); refs.R.Position = UDim2.new(0.5, gap, 0.5, 0)
        if style == "กากบาท + จุด (Cross + Dot)" then
            refs.D.Visible = true
            local dotSz = math.max(3, thick + 1)
            refs.D.Size = UDim2.fromOffset(dotSz, dotSz)
        end
    elseif style == "จุด (Dot)" then
        refs.D.Visible = true
        local dotSz = math.max(4, math.floor(sz * 0.55))
        refs.D.Size = UDim2.fromOffset(dotSz, dotSz)
    elseif style == "วงกลม (Circle)" then
        refs.Ring.Visible = true
        refs.Ring.Size = UDim2.fromOffset(sz * 2, sz * 2)
        refs.RingStroke.Thickness = thick
    elseif style == "ตัว T (T-Shape)" then
        refs.B.Visible = true; refs.L.Visible = true; refs.R.Visible = true
        refs.B.Size = UDim2.fromOffset(thick, sz); refs.B.Position = UDim2.new(0.5, 0, 0.5, gap)
        refs.L.Size = UDim2.fromOffset(sz, thick); refs.L.Position = UDim2.new(0.5, -gap, 0.5, 0)
        refs.R.Size = UDim2.fromOffset(sz, thick); refs.R.Position = UDim2.new(0.5, gap, 0.5, 0)
    end
end

do
    App.CrosshairGui = New("ScreenGui", { Name = "ZYROX_SHOP_Crosshair", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 45, Enabled = Config.CrosshairEnabled }, GetHiddenGuiParent())
    local holder = New("Frame", { Size = UDim2.fromOffset(100, 100), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1 }, App.CrosshairGui)
    CrosshairRefs.T = New("Frame", { AnchorPoint = Vector2.new(0.5, 1), BorderSizePixel = 0 }, holder)
    CrosshairRefs.B = New("Frame", { AnchorPoint = Vector2.new(0.5, 0), BorderSizePixel = 0 }, holder)
    CrosshairRefs.L = New("Frame", { AnchorPoint = Vector2.new(1, 0.5), BorderSizePixel = 0 }, holder)
    CrosshairRefs.R = New("Frame", { AnchorPoint = Vector2.new(0, 0.5), BorderSizePixel = 0 }, holder)
    CrosshairRefs.D = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BorderSizePixel = 0 }, holder); Corner(CrosshairRefs.D, 999)
    CrosshairRefs.Ring = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1, BorderSizePixel = 0 }, holder); Corner(CrosshairRefs.Ring, 999)
    CrosshairRefs.RingStroke = Stroke(CrosshairRefs.Ring, Color3.new(1, 1, 1), 2, 0)
    for _, arm in ipairs({ CrosshairRefs.T, CrosshairRefs.B, CrosshairRefs.L, CrosshairRefs.R, CrosshairRefs.D }) do Stroke(arm, Color3.new(0, 0, 0), 1, 0.35) end
    RebuildCrosshair()
end

--==================================================
-- AIMBOT & SILENT AIM ENGINE
--==================================================

local function GetAimPart(char, mode)
    if not char then return nil end
    local dv = char:FindFirstChild("WarZDamageVolumes69")
    if mode == "Head" then
        local h = char:FindFirstChild("Head"); if h and h:IsA("BasePart") then return h end
        if dv then local b = dv:FindFirstChild("Bip01_Head"); if b and b:IsA("BasePart") then return b end end
    elseif mode == "Neck" and dv then
        local b = dv:FindFirstChild("Bip01_Neck"); if b and b:IsA("BasePart") then return b end
    elseif mode == "Chest" and dv then
        local b = dv:FindFirstChild("Bip01_Spine2") or dv:FindFirstChild("Bip01_Spine1"); if b and b:IsA("BasePart") then return b end
    end
    return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end

local PlayerCharSet, LastPlayerSetScan = {}, 0
local function GetPlayerCharSet()
    local now = os.clock()
    if (now - LastPlayerSetScan) < 0.5 then return PlayerCharSet end
    LastPlayerSetScan = now
    table.clear(PlayerCharSet)
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl.Character then PlayerCharSet[pl.Character] = true end
    end
    return PlayerCharSet
end

local function IsPlayerCharacter(model)
    return GetPlayerCharSet()[model] == true
end

local ClassifyCache = setmetatable({}, { __mode = "k" })
local function ClassifyInfected(model)
    if not model or not model:IsA("Model") or not model.Parent or model == LocalPlayer.Character or IsPlayerCharacter(model) then return nil end
    local hum = model:FindFirstChildOfClass("Humanoid"); if not hum or hum.Health <= 0 then return nil end
    local head = GetAimPart(model, "Head"); if not head then return nil end
    local cached = ClassifyCache[model]
    if cached and cached.hum == hum and cached.head == head then
        return cached.kind, hum, head
    end
    local nameL = string.lower(model.Name)
    local isBoss = (model:GetAttribute("IsBoss") == true) or (model:GetAttribute("Boss") == true) or nameL:find("boss", 1, true) or nameL:find("mutant", 1, true) or nameL:find("juggernaut", 1, true) or (hum.MaxHealth >= 500)
    local isZombie = isBoss or (model:GetAttribute("Zombie") == true) or (model:GetAttribute("Infected") == true) or nameL:find("zombie", 1, true) or nameL:find("walker", 1, true) or nameL:find("infected", 1, true) or (model:FindFirstChild("WarZDamageVolumes69") ~= nil) or (model.Parent and model.Parent.Name:lower():find("zombie", 1, true) ~= nil)
    if not isZombie then return nil end
    local kind = isBoss and "Boss" or "Zombie"
    ClassifyCache[model] = { kind = kind, hum = hum, head = head }
    return kind, hum, head
end

local InfectedCache, LastInfectedScan = {}, 0
local function CollectInfectedModels()
    local now = os.clock()
    if (now - LastInfectedScan) < 0.35 and #InfectedCache > 0 then return InfectedCache end
    LastInfectedScan = now
    table.clear(InfectedCache)
    local seen = {}
    for _, folder in ipairs({ workspace:FindFirstChild("Zombies"), workspace:FindFirstChild("Infected"), workspace:FindFirstChild("Bosses"), workspace:FindFirstChild("Enemies") }) do
        if folder then
            for _, m in ipairs(folder:GetChildren()) do
                if m:IsA("Model") and m.Parent and not seen[m] then seen[m] = true; InfectedCache[#InfectedCache + 1] = m end
            end
        end
    end
    return InfectedCache
end

local function GetBestFarmTarget(cam, center2D, fovRadiusPx)
    if Guard.PanicActive or not (Config.FarmZombieSilent or Config.FarmBossSilent) then return nil end
    local camPos, best, bestPxDist = cam.CFrame.Position, nil, fovRadiusPx
    for _, model in ipairs(CollectInfectedModels()) do
        local kind, hum, part = ClassifyInfected(model)
        if kind and hum and part and ((kind == "Boss" and Config.FarmBossSilent) or (kind == "Zombie" and Config.FarmZombieSilent)) then
            local pos = part.Position
            local dist = (pos - camPos).Magnitude
            if dist <= Config.FarmMaxDist then
                local sp, onScr = cam:WorldToViewportPoint(pos)
                if onScr and sp.Z > 0 then
                    local pxDist = (Vector2.new(sp.X, sp.Y) - center2D).Magnitude
                    if pxDist <= bestPxDist then best = { kind = kind, model = model, part = part, aimPos = pos, dist = dist }; bestPxDist = pxDist end
                end
            end
        end
    end
    return best
end

local function GetAdjustedTargetPos(cam, part)
    local pos = part.Position
    local ox, oy = Config.AimOffsetX or 0, Config.AimOffsetY or 0
    if (ox ~= 0 or oy ~= 0) and cam then
        local cf = cam.CFrame
        pos = pos + (cf.RightVector * ox) + (cf.UpVector * oy)
    end
    return pos
end

local AimRayParams = RaycastParams.new(); AimRayParams.FilterType = Enum.RaycastFilterType.Exclude; AimRayParams.IgnoreWater = true
local lastVisCheck, lastVisResult = 0, true
local function IsAimVisible(fromPos, part, char)
    if (part.Position - fromPos).Magnitude > 600 then return true end
    local now = os.clock()
    if now - lastVisCheck < 0.12 then return lastVisResult end
    lastVisCheck = now
    AimRayParams.FilterDescendantsInstances = { LocalPlayer.Character, char }
    local res = workspace:Raycast(fromPos, part.Position - fromPos, AimRayParams)
    lastVisResult = (not res) or res.Instance:IsDescendantOf(char)
    return lastVisResult
end

local function IsTargetStillValid(t, cam, camPos, center2D, fovRadiusPx, maxD)
    if not t or not t.pl or not t.pl.Parent then return false end
    local char = t.pl.Character; if not char or not char.Parent then return false end
    local hum = char:FindFirstChildOfClass("Humanoid"); local part = GetAimPart(char, Config.AimPart)
    if not hum or hum.Health <= 0 or not part then return false end
    local aimPos = GetAdjustedTargetPos(cam, part)
    local dist = (aimPos - camPos).Magnitude; if dist > maxD then return false end
    local sp, onScr = cam:WorldToViewportPoint(aimPos); if not onScr or sp.Z <= 0 then return false end
    local screenPos2D = Vector2.new(sp.X, sp.Y)
    if (screenPos2D - center2D).Magnitude > (fovRadiusPx * 1.6) then return false end
    if Config.VisibleOnly and not IsAimVisible(camPos, part, char) then return false end
    t.char, t.part, t.aimPos, t.dist, t.screenPos = char, part, aimPos, dist, screenPos2D
    return true
end

local function GetBestTarget(cam, center2D, fovRadiusPx)
    local camPos, best, bestPxDist = cam.CFrame.Position, nil, fovRadiusPx
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LocalPlayer and pl.Character then
            local char = pl.Character
            local hum = char:FindFirstChildOfClass("Humanoid"); local part = GetAimPart(char, Config.AimPart)
            if hum and hum.Health > 0 and part then
                local aimPos = GetAdjustedTargetPos(cam, part)
                local worldDist = (aimPos - camPos).Magnitude
                if worldDist <= Config.AimMaxDist then
                    local screenPos, onScreen = cam:WorldToViewportPoint(aimPos)
                    if onScreen and screenPos.Z > 0 then
                        local target2D = Vector2.new(screenPos.X, screenPos.Y)
                        local pxDist = (target2D - center2D).Magnitude
                        if pxDist <= bestPxDist and ((not Config.VisibleOnly) or IsAimVisible(camPos, part, char)) then
                            best = { pl = pl, char = char, part = part, aimPos = aimPos, dist = worldDist, screenPos = target2D }
                            bestPxDist = pxDist
                        end
                    end
                end
            end
        end
    end
    return best
end

local function SanitizeSpreadPayload(payload)
    if Guard.PanicActive or type(payload) ~= "table" or not App.ExtraFlags.Spread then return end
    local k = (App.ExtraFlags.SpreadStrength or 0) / 100
    for key, val in pairs(payload) do
        if type(key) == "string" and type(val) == "number" then
            local lk = key:lower()
            if lk:find("spread") or lk:find("cone") or lk:find("recoil") or lk:find("bloom") or lk:find("deviation") then
                payload[key] = val * (1 - k)
            end
        end
    end
end

local function PVP_GetHeadPart(char)
    if not char then return nil end
    local choice = Config.BodyToHeadPart or "Head"
    if choice == "Random" then choice = (math.random() < 0.75) and "Head" or "HumanoidRootPart" end
    if choice == "Neck" then return char:FindFirstChild("Neck") or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart") end
    return char:FindFirstChild(choice) or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end

local function PVP_IsEnemyPlayer(plr)
    if not plr or plr == LocalPlayer then return false end
    if Config.PVPTeamCheck and LocalPlayer.Team and plr.Team and plr.Team == LocalPlayer.Team then return false end
    local char = plr.Character; local hum = char and char:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0 and (char:FindFirstChild("Head") ~= nil or char:FindFirstChild("HumanoidRootPart") ~= nil)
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
            local aimPart = PVP_GetHeadPart(plr.Character)
            if aimPart and (aimPart.Position - myRoot.Position).Magnitude <= (Config.PVPMaxDist or 900) then
                local screenPos, onScreen = cam:WorldToViewportPoint(aimPart.Position)
                if onScreen and screenPos.Z > 0 then
                    local dist2D = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                    if dist2D <= bestDist2D then bestDist2D = dist2D; bestPart = aimPart end
                end
            end
        end
    end
    return bestPart
end

local function PVP_RollHeadshot()
    return math.random(1, 100) <= math.clamp(tonumber(Config.PVPHeadChance) or 100, 0, 100)
end

local function PVP_ResolveSilentTarget(fallbackPart)
    if Guard and Guard.PanicActive then return fallbackPart end
    if Config.BodyToHead and fallbackPart and fallbackPart.Parent then
        local model = fallbackPart:IsA("Model") and fallbackPart or fallbackPart:FindFirstAncestorOfClass("Model")
        local plr = model and Players:GetPlayerFromCharacter(model)
        if (not Config.BodyToHeadPlayersOnly) or (plr and PVP_IsEnemyPlayer(plr)) then
            if PVP_RollHeadshot() and model then
                local head = PVP_GetHeadPart(model)
                if head then return head end
            end
        end
    end
    if Config.PVPSilentAim then
        local target = PVP_FindBestTarget()
        if target and PVP_RollHeadshot() then return target end
    end
    return fallbackPart
end

local busyRayHook = false
local function aimDir(origin, targetPart, fallbackDir)
    if not targetPart or not targetPart.Parent then return fallbackDir end
    local d = targetPart.Position - origin
    if d.Magnitude < 1e-4 then return fallbackDir end
    return d.Unit * ((typeof(fallbackDir) == "Vector3" and fallbackDir.Magnitude > 0) and fallbackDir.Magnitude or d.Magnitude)
end

task.spawn(function()
    if Env.ZYROX_HOOKED_NAMECALL then App.SilentHookSuccess = true; return end
    local fireRemote
    for _ = 1, 20 do
        if App.Destroyed or Env.ZYROX_UNLOADED then return end
        local sess = ReplicatedStorage:FindFirstChild("WarZSession")
        fireRemote = sess and sess:FindFirstChild("Request")
        if fireRemote then break end
        task.wait(0.5)
    end
    if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" and type(checkcaller) == "function" then
        local okHook, errHook = pcall(function()
            local prev
            prev = hookmetamethod(game, "__namecall", function(self, ...)
                local method = getnamecallmethod()
                if App.Destroyed or Env.ZYROX_UNLOADED or Guard.PanicActive or checkcaller() then
                    return prev(self, ...)
                end
                if fireRemote and self == fireRemote and (method == "FireServer" or method == "InvokeServer") then
                    local args = table.pack(...)
                    local payload = args[1]
                    if type(payload) == "table" then
                        SanitizeSpreadPayload(payload)
                        local cam = workspace.CurrentCamera
                        local origin = payload.origin or (cam and cam.CFrame.Position)
                        local applied = false
                        if Config.SilentAim and App.CurrentTarget and App.CurrentTarget.part and App.CurrentTarget.part.Parent then
                            local okP, resP = pcall(PVP_ResolveSilentTarget, App.CurrentTarget.part)
                            local resolvedPart = (okP and resP and resP.Parent) and resP or App.CurrentTarget.part
                            local targetPos = cam and GetAdjustedTargetPos(cam, resolvedPart) or resolvedPart.Position
                            if CanModifySilentPayload(payload, origin, targetPos) then
                                local dir = targetPos - origin
                                if dir.Magnitude > 0.01 then payload.direction = dir.Unit; payload.aim = true; applied = true end
                            end
                        end
                        if not applied and (Config.PVPSilentAim or Config.BodyToHead) then
                            local fallback = App.CurrentTarget and App.CurrentTarget.part or nil
                            local okP, pvpPart = pcall(PVP_ResolveSilentTarget, fallback)
                            if okP and pvpPart and pvpPart.Parent then
                                local targetPos = cam and GetAdjustedTargetPos(cam, pvpPart) or pvpPart.Position
                                if CanModifySilentPayload(payload, origin, targetPos) then
                                    local dir = targetPos - origin
                                    if dir.Magnitude > 0.01 then
                                        payload.direction = dir.Unit; payload.aim = true; payload.targetPart = pvpPart; payload.hitPart = pvpPart; payload.position = targetPos; applied = true
                                    end
                                end
                            end
                        end
                        if not applied and (Config.FarmZombieSilent or Config.FarmBossSilent) and App.CurrentFarmTarget and App.CurrentFarmTarget.part and App.CurrentFarmTarget.part.Parent then
                            local farmPart = App.CurrentFarmTarget.part
                            if Config.BodyToHead and (not Config.BodyToHeadPlayersOnly) and App.CurrentFarmTarget.model then
                                local okH, hPart = pcall(PVP_GetHeadPart, App.CurrentFarmTarget.model)
                                if okH and hPart and hPart.Parent then farmPart = hPart end
                            end
                            local targetPos = farmPart.Position
                            if CanModifySilentPayload(payload, origin, targetPos) then
                                local dir = targetPos - origin
                                if dir.Magnitude > 0.01 then payload.direction = dir.Unit; payload.aim = true end
                            end
                        end
                    end
                    return prev(self, table.unpack(args, 1, args.n))
                end
                if not busyRayHook and (Config.PVPSilentAim or Config.BodyToHead) and self == workspace then
                    if method == "Raycast" then
                        local args = table.pack(...); local origin, direction = args[1], args[2]
                        if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" then
                            busyRayHook = true; local okP, tp = pcall(PVP_ResolveSilentTarget, nil); busyRayHook = false
                            if okP and tp and tp.Parent and IsAngleWithinLimit(origin, direction, tp.Position, 65) then
                                args[2] = aimDir(origin, tp, direction)
                                return prev(self, table.unpack(args, 1, args.n))
                            end
                        end
                    elseif method == "FindPartOnRay" or method == "FindPartOnRayWithWhitelist" or method == "FindPartOnRayWithIgnoreList" then
                        local args = table.pack(...); local ray = args[1]
                        if typeof(ray) == "Ray" then
                            busyRayHook = true; local okP, tp = pcall(PVP_ResolveSilentTarget, nil); busyRayHook = false
                            if okP and tp and tp.Parent and IsAngleWithinLimit(ray.Origin, ray.Direction, tp.Position, 65) then
                                args[1] = Ray.new(ray.Origin, aimDir(ray.Origin, tp, ray.Direction))
                                return prev(self, table.unpack(args, 1, args.n))
                            end
                        end
                    end
                end
                return prev(self, ...)
            end)
            App.oldNamecall = prev
            Env.ZYROX_HOOKED_NAMECALL = true
            Env.ZYROX_PVP_RAY_HOOKED = true
            App.SilentHookSuccess = fireRemote ~= nil
        end)
        if not okHook then warn("[ZYROX SHOP] Silent Aim hook failed: " .. tostring(errHook)) end
    end
end)

local lastFovRadius = -1
local function ReleaseAutoFire(centerX, centerY)
    if not App.firing then return end
    App.firing = false
    pcall(function() VIM:SendMouseButtonEvent(centerX or 0, centerY or 0, 0, false, game, 1) end)
end

local NormalFOV = 70
local function IsMobileAiming(cam)
    if cam.FieldOfView >= 68 then NormalFOV = cam.FieldOfView end
    if cam.FieldOfView < (NormalFOV - 4) or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return true end
    local char = LocalPlayer.Character
    return char ~= nil and (char:GetAttribute("Aiming") == true or char:GetAttribute("IsAiming") == true)
end

local function IsAimKeyHeld()
    local k = tostring(Config.AimKey or "MouseButton2")
    if k:sub(1, 11) == "MouseButton" then local mb = Enum.UserInputType[k]; return mb ~= nil and UIS:IsMouseButtonPressed(mb) end
    local kc = Enum.KeyCode[k]; return kc ~= nil and UIS:IsKeyDown(kc)
end

local function ComputeMouseDelta(cam, center2D, target2D, dt)
    local delta = target2D - center2D
    local alpha = (Config.AimSmooth <= 0) and 1 or math.clamp(1 - math.exp(-((1.05 - Config.AimSmooth) * 26) * math.clamp(dt or 0.016, 0.001, 0.1)), 0.05, 1)
    if UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
        local f = (cam.ViewportSize.Y * 0.5) / math.max(math.tan(math.rad(math.max(cam.FieldOfView, 1) * 0.5)), 0.01)
        local sens = (UserGameSettings and UserGameSettings.MouseSensitivity) or 1
        local scale = 1 / math.max(f * 0.0035 * sens, 0.2)
        return delta.X * scale * alpha, delta.Y * scale * alpha
    end
    return delta.X * alpha, delta.Y * alpha
end

local function ApplyCameraLock(cam, center2D, target2D, aimPos, dt)
    if HasMouseMoveRel and UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
        local dx, dy = ComputeMouseDelta(cam, center2D, target2D, dt)
        mousemoverel(dx, dy); return
    end
    local goal = CFrame.lookAt(cam.CFrame.Position, aimPos)
    local alpha = (Config.AimSmooth <= 0) and 1 or math.clamp(1 - math.exp(-((1.05 - Config.AimSmooth) * 24) * math.clamp(dt or 0.016, 0.001, 0.1)), 0.06, 1)
    cam.CFrame = cam.CFrame:Lerp(goal, alpha)
end

do
    App.FovGui = New("ScreenGui", { Name = "ZYROX_SHOP_FOV", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 40, Enabled = false }, GetHiddenGuiParent())
    App.FovCircle = New("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(Config.AimFOV * 2, Config.AimFOV * 2) }, App.FovGui)
    Corner(App.FovCircle, 9999)
    App.FovStroke = Stroke(App.FovCircle, HexToColor3(Config.FOVColor, Theme.Accent), 1.5, 0.3)
end

RunService:BindToRenderStep("ZYROX_Aimbot", Enum.RenderPriority.Last.Value, function(dt)
    if App.Destroyed or Env.ZYROX_UNLOADED then return end
    local cam = workspace.CurrentCamera
    local center2D = cam and Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5) or Vector2.zero
    local activeMode = (not Guard.PanicActive) and (Config.Aimbot or Config.SilentAim or Config.PVPSilentAim or Config.BodyToHead or Config.MobileAimbot)
    local needFarm = cam and (not Guard.PanicActive) and (Config.FarmZombieSilent or Config.FarmBossSilent)
    App.CurrentFarmTarget = needFarm and GetBestFarmTarget(cam, center2D, Config.FarmFOV) or nil
    local showCircle = activeMode and Config.ShowFOV
    App.FovGui.Enabled = showCircle
    local myChar = LocalPlayer.Character
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if not activeMode or not cam or UIS:GetFocusedTextBox() ~= nil or (myHum and myHum.Health <= 0) then
        App.CurrentTarget = nil; App.LockedTarget = nil; ReleaseAutoFire(center2D.X, center2D.Y); return
    end
    if showCircle and Config.AimFOV ~= lastFovRadius then lastFovRadius = Config.AimFOV; App.FovCircle.Size = UDim2.fromOffset(Config.AimFOV * 2, Config.AimFOV * 2) end
    local pcKeyOk = Config.AlwaysAim or IsAimKeyHeld()
    local mobKeyOk = (Config.MobileADSLock and IsMobileAiming(cam)) or (Config.MobileBtnMode == "ล็อคอัตโนมัติ (Auto)") or App.MobileLocked
    local holdingLock = (Config.Aimbot and pcKeyOk) or (Config.MobileAimbot and mobKeyOk)
    local t = holdingLock and IsTargetStillValid(App.LockedTarget, cam, cam.CFrame.Position, center2D, Config.AimFOV, Config.AimMaxDist) and App.LockedTarget or nil
    if not t then t = GetBestTarget(cam, center2D, Config.AimFOV); App.LockedTarget = holdingLock and t or nil end
    App.CurrentTarget = t
    local wantAim = (Config.Aimbot and t ~= nil and pcKeyOk) or (Config.MobileAimbot and t ~= nil and mobKeyOk)
    if wantAim and not Config.SilentAim then
        if Config.AimMode == "Mouse" and HasMouseMoveRel and not (Config.MobileAimbot and not (Config.Aimbot and pcKeyOk)) then
            local dx, dy = ComputeMouseDelta(cam, center2D, t.screenPos, dt); mousemoverel(dx, dy)
        else
            ApplyCameraLock(cam, center2D, t.screenPos, t.aimPos, dt)
        end
    end
    if (not Guard.PanicActive) and Config.AutoFire and t ~= nil and (wantAim or (Config.SilentAim and (pcKeyOk or mobKeyOk))) then
        if not App.firing then App.firing = true; pcall(function() VIM:SendMouseButtonEvent(center2D.X, center2D.Y, 0, true, game, 1) end) end
    else
        ReleaseAutoFire(center2D.X, center2D.Y)
    end
end)

--==================================================
-- ESP ENGINE
--==================================================

App.EspGui = New("ScreenGui", { Name = "ZYROX_SHOP_ESP", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 50 }, GetHiddenGuiParent())
local okCat, ItemCatalog = pcall(function()
    local sess = ReplicatedStorage:FindFirstChild("WarZSession")
    local cat = sess and sess:FindFirstChild("ItemCatalog")
    return (cat and cat:IsA("ModuleScript")) and require(cat) or nil
end)
local function GetItemName(id)
    if okCat and ItemCatalog and type(ItemCatalog.get) == "function" then
        local ok2, info = pcall(ItemCatalog.get, id)
        if ok2 and type(info) == "table" then return info.name or info.displayName or info.label or ("Item " .. tostring(id)) end
    end
    return "Item " .. tostring(id)
end
local function GetHeadPart(char)
    if not char then return nil end
    local h = char:FindFirstChild("Head"); if h and h:IsA("BasePart") then return h end
    local dv = char:FindFirstChild("WarZDamageVolumes69")
    if dv then local b = dv:FindFirstChild("Bip01_Head"); if b and b:IsA("BasePart") then return b end end
    return char:FindFirstChild("HumanoidRootPart")
end
local function NewEspEntry(adornee, color, nameText)
    local bb = New("BillboardGui", { Name = "ZYROX_ESP", Adornee = adornee, AlwaysOnTop = true, MaxDistance = 1000, Size = UDim2.fromOffset(190, 54), StudsOffsetWorldSpace = Vector3.new(0, 2.6, 0) }, App.EspGui)
    local nameLbl = New("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 18), Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = color, TextStrokeTransparency = 0.35, Text = nameText }, bb)
    local distLbl = New("TextLabel", { BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 18), Size = UDim2.new(1, 0, 0, 16), Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = RGB(230, 230, 230), TextStrokeTransparency = 0.4, Text = "" }, bb)
    local hpBack = New("Frame", { Position = UDim2.fromOffset(35, 40), Size = UDim2.fromOffset(120, 6), BackgroundColor3 = RGB(30, 30, 30), BorderSizePixel = 0 }, bb)
    local hpFill = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = RGB(60, 220, 120), BorderSizePixel = 0 }, hpBack)
    return { bb = bb, name = nameLbl, dist = distLbl, hpBack = hpBack, hpFill = hpFill }
end

Track(Players.PlayerRemoving:Connect(function(pl)
    if App.playerEntries[pl] then pcall(function() App.playerEntries[pl].bb:Destroy() end); App.playerEntries[pl] = nil end
    if pl.Character and App.highlights[pl.Character] then pcall(function() App.highlights[pl.Character]:Destroy() end); App.highlights[pl.Character] = nil end
end))

local WallRayParams = RaycastParams.new(); WallRayParams.FilterType = Enum.RaycastFilterType.Exclude; WallRayParams.IgnoreWater = true
local function IsBehindWall(camPos, part, char)
    WallRayParams.FilterDescendantsInstances = { LocalPlayer.Character, char }
    return workspace:Raycast(camPos, part.Position - camPos, WallRayParams) ~= nil
end

local MAX_HIGHLIGHTS = 40
local function UpdatePlayersESP(camPos)
    local seen, seenChars, hlCount = {}, {}, 0
    local pColor, hColor, wColor = HexToColor3(Config.PlayerColor, RGB(255, 90, 90)), HexToColor3(Config.HighlightColor, RGB(255, 90, 90)), HexToColor3(Config.WallHighlightColor, RGB(180, 100, 255))
    if Config.ESPPlayers and not Guard.PanicActive then
        local candidates = {}
        local maxDist = Config.PlayerDist or 800
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= LocalPlayer and pl.Character then
                local char = pl.Character
                local part = GetHeadPart(char)
                if part then
                    local dist = (part.Position - camPos).Magnitude
                    if dist <= maxDist then
                        candidates[#candidates + 1] = { pl = pl, char = char, part = part, dist = dist }
                    end
                end
            end
        end
        table.sort(candidates, function(a, b) return a.dist < b.dist end)
        for i = 1, math.min(#candidates, MAX_HIGHLIGHTS) do
            local item = candidates[i]
            local pl, char, part, dist = item.pl, item.char, item.part, item.dist
            seen[pl] = true
            local e = App.playerEntries[pl] or NewEspEntry(part, pColor, pl.DisplayName)
            App.playerEntries[pl] = e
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
            if Config.ESPDist then e.dist.Text = string.format("%d m", math.floor(dist)) end
            if Config.ESPHighlight and hlCount < MAX_HIGHLIGHTS then
                hlCount = hlCount + 1
                seenChars[char] = true
                local col = (Config.WallCheckColor and dist <= 450 and IsBehindWall(camPos, part, char)) and wColor or hColor
                local hl = App.highlights[char]
                if not hl or not hl.Parent then
                    hl = New("Highlight", { Name = "ZYROX_HL", Adornee = char, FillTransparency = 0.75, OutlineTransparency = 0, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop }, App.EspGui)
                    App.highlights[char] = hl
                end
                hl.FillColor = col
                hl.OutlineColor = col
            end
        end
    end
    for k, e in pairs(App.playerEntries) do if not seen[k] then pcall(function() e.bb:Destroy() end); App.playerEntries[k] = nil end end
    for char, hl in pairs(App.highlights) do if not seenChars[char] or not char.Parent or not Config.ESPHighlight or not Config.ESPPlayers or Guard.PanicActive then pcall(function() hl:Destroy() end); App.highlights[char] = nil end end
end

local function UpdateZombiesESP(camPos)
    local seen = {}
    local zColor, bColor = HexToColor3(Config.ZombieColor, RGB(70, 224, 136)), HexToColor3(Config.BossColor, RGB(255, 90, 90))
    if Config.ESPZombies and not Guard.PanicActive then
        for _, model in ipairs(CollectInfectedModels()) do
            local kind, hum, head = ClassifyInfected(model)
            if kind and hum and head then
                local dist = (head.Position - camPos).Magnitude
                if dist <= (Config.ZombieDist or 600) then
                    seen[model] = true
                    local col = (kind == "Boss") and bColor or zColor
                    local tag = Config.ESPZombieName and string.format("[%s] %s", kind:upper(), model.Name) or model.Name
                    local e = App.zombieEntries[model] or NewEspEntry(head, col, tag); App.zombieEntries[model] = e
                    e.bb.Adornee = head; e.name.Text = tag; e.name.TextColor3 = col
                    e.name.Visible = Config.ESPZombieName == true; e.dist.Visible = Config.ESPZombieDist == true; e.hpBack.Visible = Config.ESPZombieHealth == true
                    if Config.ESPZombieDist then e.dist.Text = string.format("%d m", math.floor(dist)) end
                    if Config.ESPZombieHealth then local pct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1); e.hpFill.Size = UDim2.fromScale(pct, 1); e.hpFill.BackgroundColor3 = col end
                end
            end
        end
    end
    for model, e in pairs(App.zombieEntries) do if not seen[model] or not model.Parent then pcall(function() e.bb:Destroy() end); App.zombieEntries[model] = nil end end
end

local function UpdateItemsESP(camPos)
    local seen, iColor = {}, HexToColor3(Config.ItemColor, RGB(255, 210, 80))
    if Config.ESPItems and not Guard.PanicActive then
        local drops = workspace:FindFirstChild("WarZWorldDrops")
        if drops then
            local maxD = Config.ItemDist or 300
            for _, d in ipairs(drops:GetChildren()) do
                local pp = d:FindFirstChild("PickupPoint")
                if pp and pp:IsA("BasePart") and math.abs(pp.Position.X - camPos.X) <= maxD and (pp.Position - camPos).Magnitude <= maxD then
                    seen[d] = true
                    local e = App.itemEntries[d]
                    if not e then
                        local nm = "Item"
                        local vis = d:FindFirstChild("Visual")
                        if vis then for _, v in ipairs(vis:GetChildren()) do local id = v.Name:match("Item_(%d+)"); if id then nm = GetItemName(tonumber(id)); break end end end
                        e = NewEspEntry(pp, iColor, nm); App.itemEntries[d] = e
                    end
                    e.bb.Adornee = pp; e.name.TextColor3 = iColor; e.dist.Text = string.format("%d m", math.floor((pp.Position - camPos).Magnitude)); e.hpBack.Visible = false
                end
            end
        end
    end
    for k, e in pairs(App.itemEntries) do if not seen[k] then pcall(function() e.bb:Destroy() end); App.itemEntries[k] = nil end end
end

task.spawn(function()
    while not App.Destroyed and not Env.ZYROX_UNLOADED do
        local cam = workspace.CurrentCamera
        if cam and not Guard.PanicActive then
            local camPos = cam.CFrame.Position
            if Config.ESPPlayers or next(App.playerEntries) or next(App.highlights) then pcall(UpdatePlayersESP, camPos) end
            if Config.ESPZombies or next(App.zombieEntries) then pcall(UpdateZombiesESP, camPos) end
            if Config.ESPItems or next(App.itemEntries) then pcall(UpdateItemsESP, camPos) end
        end
        task.wait(0.5)
    end
end)

--==================================================
-- MAIN WINDOW, TOP BAR, SIDEBAR & HELPERS
--==================================================

local BW, BH, SW = 750, 588, 176
local function ViewSize()
    local s = App.Screen.AbsoluteSize
    return (s.X > 0 and s.Y > 0) and s or (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720))
end
local UI_BASE_SCALE = 0.85
local function TargetScale()
    local v = ViewSize()
    local fit = math.min(v.X * 0.97 / BW, v.Y * 0.95 / BH)
    local base = math.min(fit * (Config.Maximized and 1 or 0.92), Config.Maximized and 1.4 or 1.1) * UI_BASE_SCALE
    return math.clamp(base * (Config.UIScalePercent / 100), 0.3, math.max(0.3, fit))
end
local function ApplyScale(animate)
    if App.Opening or not App.MainScale then return end
    if animate and App.Main.Visible then Tween(App.MainScale, 0.2, { Scale = TargetScale() }, Enum.EasingStyle.Quint) else App.MainScale.Scale = TargetScale() end
end

local lastSoundAt = 0
local function PlayToggleSound(on, big)
    if not Config.SoundEnabled or Guard.PanicActive then return end
    local now = os.clock()
    if not big and (now - lastSoundAt) < 0.08 then return end
    lastSoundAt = now
    pcall(function()
        local function play(id, vol, speed)
            local s = New("Sound", { SoundId = id, Volume = vol, PlaybackSpeed = speed }, SoundService); s:Play(); Debris:AddItem(s, 2.5); return s
        end
        local s = play(on and "rbxasset://sounds/switch.wav" or "rbxasset://sounds/button.wav", big and 0.65 or 0.55, (on and 1.15 or 0.88) * (big and 0.9 or 1))
        task.delay(0.35, function() if s.Parent and s.TimeLength == 0 then play("rbxasset://sounds/electronicpingshort.wav", 0.5, on and 1.3 or 0.85) end end)
    end)
end

local function PlayOpen()
    App.AnimToken += 1; local token = App.AnimToken; App.Opening = true
    local t = TargetScale(); local s = App.Screen.AbsoluteSize
    App.Main.Size = UDim2.fromOffset(BW, BH); App.Main.Position = UDim2.fromOffset(s.X * Config.FloatX, s.Y * Config.FloatY)
    App.MainScale.Scale = t * 0.25; App.Main.Visible = true; PlayToggleSound(true, true)
    Tween(App.Main, 0.3, { Position = UDim2.fromScale(Config.WindowX, Config.WindowY) }, Enum.EasingStyle.Quint)
    Tween(App.MainScale, 0.32, { Scale = t }, Enum.EasingStyle.Back)
    task.delay(0.34, function() if token == App.AnimToken then App.Opening = false end end)
end

local function PlayClose()
    App.AnimToken += 1; local token = App.AnimToken; App.Opening = true; PlayToggleSound(false, true)
    local s0 = App.MainScale.Scale; local s = App.Screen.AbsoluteSize
    Tween(App.Main, 0.22, { Position = UDim2.fromOffset(s.X * Config.FloatX, s.Y * Config.FloatY) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    Tween(App.MainScale, 0.22, { Scale = s0 * 0.25 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    task.delay(0.23, function() if token == App.AnimToken then App.Main.Visible = false; App.Main.Position = UDim2.fromScale(Config.WindowX, Config.WindowY); App.MainScale.Scale = s0; App.Opening = false end end)
end

local function SetWindow(visible) SetConfig("WindowVisible", visible); if visible then PlayOpen() else PlayClose() end end

local function SavePosition(target, kx, ky)
    local s = App.Screen.AbsoluteSize; if s.X <= 0 or s.Y <= 0 then return end
    local c = target.AbsolutePosition + target.AbsoluteSize / 2
    local fx, fy = math.clamp(c.X / s.X, 0.02, 0.98), math.clamp(c.Y / s.Y, 0.02, 0.98)
    target.Position = UDim2.fromScale(fx, fy)
    SetConfig(kx, math.floor(fx * 10000) / 10000); SetConfig(ky, math.floor(fy * 10000) / 10000)
end

local function MakeDraggable(handle, target, kx, ky, onClick)
    local dragging, moved = false, false
    local dragInput, startPos, startCenter = nil, Vector3.zero, Vector2.zero
    handle.InputBegan:Connect(function(input)
        if IsPointer(input) then dragging = true; moved = false; dragInput = input; startPos = input.Position; startCenter = target.AbsolutePosition + target.AbsoluteSize / 2 end
    end)
    Track(UIS.InputChanged:Connect(function(input)
        if not dragging then return end
        if not IsMove(input) or (input.UserInputType == Enum.UserInputType.Touch and input ~= dragInput) then return end
        local d = input.Position - startPos; if d.Magnitude > 8 then moved = true end
        if moved then local s = App.Screen.AbsoluteSize; target.Position = UDim2.fromOffset(math.clamp(startCenter.X + d.X, 0, s.X), math.clamp(startCenter.Y + d.Y, 0, s.Y)) end
    end))
    Track(UIS.InputEnded:Connect(function(input)
        if dragging and IsPointer(input) and not (input.UserInputType == Enum.UserInputType.Touch and input ~= dragInput) then
            dragging = false; if moved then SavePosition(target, kx, ky) elseif onClick then onClick() end
        end
    end))
end

local function Toast(text, on)
    if App.Destroyed or Guard.PanicActive then return end
    if App.ActiveToast then App.ActiveToast:Destroy(); App.ActiveToast = nil end
    local t = New("TextLabel", { Size = UDim2.fromOffset(0, 36), AutomaticSize = Enum.AutomaticSize.X, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 48), BorderSizePixel = 0, Text = text, TextSize = 12, Font = FNT.M, BackgroundColor3 = Theme.Surface2, TextColor3 = Theme.Text, ZIndex = 300 }, App.Screen)
    Corner(t, 12); Stroke(t, Theme.Accent, 1, 0.35); Pad(t, 36, 18, 0, 0)
    Corner(New("Frame", { Size = UDim2.fromOffset(8, 8), Position = UDim2.new(0, -22, 0.5, -4), BorderSizePixel = 0, BackgroundColor3 = (on == true) and RGB(70,200,120) or (on == false and Theme.Muted or Theme.Accent) }, t), 4)
    App.ActiveToast = t; Tween(t, 0.3, { Position = UDim2.new(0.5, 0, 1, -26) }, Enum.EasingStyle.Back)
    task.delay(1.8, function() if App.ActiveToast == t and t.Parent then Tween(t, 0.22, { Position = UDim2.new(0.5, 0, 1, 48) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In); task.delay(0.25, function() if t.Parent then t:Destroy() end; if App.ActiveToast == t then App.ActiveToast = nil end end) end end)
end

do
    App.Main = New("Frame", { Name = "Main", Size = UDim2.fromOffset(BW, BH), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(Config.WindowX, Config.WindowY), BorderSizePixel = 0, BackgroundTransparency = 1, Active = false, Visible = false }, App.Screen)
    App.Deco = New("Frame", { Name = "Deco", Size = UDim2.new(1, -100, 1, -84), Position = UDim2.fromOffset(88, 72), BorderSizePixel = 0, BackgroundColor3 = Theme.Bg, BackgroundTransparency = 0.02, ClipsDescendants = true }, App.Main)
    Corner(App.Deco, 18)
    New("TextLabel", { Size = UDim2.fromOffset(500, 100), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -18, 1, -6), BackgroundTransparency = 1, Text = "ZYROX SHOP", Font = FNT.B, TextSize = 68, TextColor3 = Theme.Accent, TextXAlignment = Enum.TextXAlignment.Right, TextTransparency = 0.94 }, App.Deco)
    local inner = New("Frame", { Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), BackgroundTransparency = 1 }, App.Deco); Corner(inner, 15); Stroke(inner, Theme.Accent, 1, 0.86); AddHudBrackets(inner, 10, Theme.Accent2, 0.4)
    local ds = Stroke(App.Deco, Color3.new(1, 1, 1), 1.5, 0.15)
    New("UIGradient", { Rotation = 45, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.Accent), ColorSequenceKeypoint.new(0.5, Theme.Accent2), ColorSequenceKeypoint.new(1, Theme.Stroke) }) }, ds)
    App.MainScale = New("UIScale", { Scale = TargetScale() }, App.Main)
    Track(App.Screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() ApplyScale(false) end))

    local Top = New("Frame", { Size = UDim2.new(1, -56, 0, 56), Position = UDim2.fromOffset(28, 8), BackgroundColor3 = Theme.Bg, BorderSizePixel = 0, BackgroundTransparency = 0.02, ClipsDescendants = true }, App.Main); Corner(Top, 18)
    New("UIGradient", { Rotation = 0, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.Stroke), ColorSequenceKeypoint.new(0.5, Theme.Accent2), ColorSequenceKeypoint.new(1, Theme.Stroke) }) }, Stroke(Top, Color3.new(1, 1, 1), 1.4, 0.2))
    local Badge = New("Frame", { Size = UDim2.fromOffset(36, 36), Position = UDim2.fromOffset(13, 10), BackgroundColor3 = Theme.Surface2, BorderSizePixel = 0, ClipsDescendants = true }, Top); Corner(Badge, 10); Stroke(Badge, Theme.Accent2, 1.2, 0.25)
    New("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = LOGO_ASSET_ID, ScaleType = Enum.ScaleType.Crop }, Badge)
    local Brand = Text(Top, "", 15, FNT.B, "Text"); Brand.RichText = true; Brand.Text = 'ZYROX <font color="#' .. Theme.Accent:ToHex() .. '">SHOP</font>'; Brand.Position = UDim2.fromOffset(58, 10); Brand.Size = UDim2.new(0, 125, 0, 22)
    local EditionTag = New("TextLabel", { Size = UDim2.fromOffset(66, 16), Position = UDim2.fromOffset(175, 13), BackgroundColor3 = Theme.Accent, BackgroundTransparency = 0.85, Text = "VIP LUXURY", TextColor3 = Theme.Accent2, Font = FNT.B, TextSize = 8, BorderSizePixel = 0 }, Top); Corner(EditionTag, 4); Stroke(EditionTag, Theme.Accent, 1, 0.45)
    App.BrandSub = Text(Top, tostring(game.Name or ""), 10, FNT.R, "Muted"); App.BrandSub.Position = UDim2.fromOffset(58, 31); App.BrandSub.Size = UDim2.new(1, -280, 0, 16)
    local function WinBtn(kind, xOff, danger)
        local b = New("TextButton", { Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, xOff, 0.5, -16), BackgroundColor3 = Theme.Surface2, BorderSizePixel = 0, Text = "", AutoButtonColor = false }, Top); Corner(b, 9); Stroke(b, Theme.Stroke, 1, 0.4)
        local paint = Icon(b, kind, 7, 7); paint(Theme.Sub)
        b.MouseEnter:Connect(function() b.BackgroundColor3 = danger and RGB(200,70,80) or Theme.Button; paint(danger and Color3.new(1,1,1) or Theme.Accent2) end)
        b.MouseLeave:Connect(function() b.BackgroundColor3 = Theme.Surface2; paint(Theme.Sub) end)
        return b
    end
    local MaxBtn = WinBtn("max", -86, false); local CloseBtn = WinBtn("close", -48, true)
    CloseBtn.MouseButton1Click:Connect(function() SetWindow(false) end)
    local pill = New("Frame", { Size = UDim2.fromOffset(114, 26), Position = UDim2.new(1, -210, 0.5, -13), BackgroundColor3 = Theme.Surface2, BorderSizePixel = 0 }, Top); Corner(pill, 8); Stroke(pill, Theme.Stroke, 1, 0.4)
    Corner(New("Frame", { Size = UDim2.fromOffset(6, 6), Position = UDim2.fromOffset(11, 10), BackgroundColor3 = Theme.Accent2, BorderSizePixel = 0 }, pill), 3)
    App.TopClockLabel = Text(pill, "", 11, FNT.M, "Sub"); App.TopClockLabel.Position = UDim2.fromOffset(24, 0); App.TopClockLabel.Size = UDim2.new(1, -28, 1, 0)
    MakeDraggable(Top, App.Main, "WindowX", "WindowY")
    MaxBtn.MouseButton1Click:Connect(function()
        SetConfig("Maximized", not Config.Maximized); SetConfig("WindowX", 0.5); SetConfig("WindowY", 0.5)
        Tween(App.Main, 0.25, { Position = UDim2.fromScale(0.5, 0.5) }, Enum.EasingStyle.Quint); ApplyScale(true)
    end)

    App.Rail = New("Frame", { Size = UDim2.new(0, 64, 1, -84), Position = UDim2.fromOffset(12, 72), BackgroundColor3 = Theme.Bg, BorderSizePixel = 0, BackgroundTransparency = 0.02, ClipsDescendants = true, ZIndex = 10 }, App.Main); Corner(App.Rail, 18); Stroke(App.Rail, Theme.Stroke, 1, 0.3)
    local CatList = New("ScrollingFrame", { Size = UDim2.new(1, -16, 1, -80), Position = UDim2.fromOffset(8, 10), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = Theme.Accent, ScrollBarImageTransparency = 0.3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, ElasticBehavior = Enum.ElasticBehavior.Never }, App.Rail)
    List(CatList, 4); Pad(CatList, 0, 4, 1, 1)
    local UserBox = New("Frame", { Size = UDim2.new(1, -16, 0, 52), Position = UDim2.new(0, 8, 1, -60), BackgroundColor3 = Theme.Surface2, BorderSizePixel = 0 }, App.Rail); Corner(UserBox, 11); Stroke(UserBox, Theme.Stroke, 1, 0.4)
    local Avatar = New("ImageLabel", { Size = UDim2.fromOffset(34, 34), Position = UDim2.new(0, 9, 0.5, -17), BackgroundColor3 = Theme.Button, BorderSizePixel = 0, Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=60&h=60" }, UserBox); Corner(Avatar, 17); Stroke(Avatar, Theme.Accent, 1.5, 0.15)
    local UName = Text(UserBox, LocalPlayer.DisplayName, 12, FNT.B, "Text"); UName.Position = UDim2.fromOffset(52, 9); UName.Size = UDim2.new(1, -58, 0, 18)
    local UTag = Text(UserBox, "@" .. LocalPlayer.Name, 10, FNT.R, "Muted"); UTag.Position = UDim2.fromOffset(52, 27); UTag.Size = UDim2.new(1, -58, 0, 14)

    App.Body = New("Frame", { Size = UDim2.new(1, -100, 1, -84), Position = UDim2.fromOffset(88, 72), BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true }, App.Main)
    Pad(App.Body, 14, 10, 12, 10)
    local function SetSidebarExpanded(expand)
        local w = expand and SW or 64
        Tween(App.Rail, 0.22, { Size = UDim2.new(0, w, 1, -84) }, Enum.EasingStyle.Quint)
        Tween(App.Body, 0.22, { Position = UDim2.fromOffset(w + 24, 72), Size = UDim2.new(1, -(w + 36), 1, -84) }, Enum.EasingStyle.Quint)
        Tween(App.Deco, 0.22, { Position = UDim2.fromOffset(w + 24, 72), Size = UDim2.new(1, -(w + 36), 1, -84) }, Enum.EasingStyle.Quint)
    end
    App.Rail.MouseEnter:Connect(function() SetSidebarExpanded(true) end)
    App.Rail.MouseLeave:Connect(function() SetSidebarExpanded(false) end)

    App.CatList = CatList
end

local function CatGroup(name)
    local l = Text(App.CatList, name, 10, FNT.B, "Muted"); l.Size = UDim2.new(1, 0, 0, 26); l.LayoutOrder = Next(App.CatList); Pad(l, 10, 0, 6, 0); return l
end
local function SelectTab(id)
    if not App.Pages[id] then id = "Home" end; SetConfig("LastTab", id)
    local changed = id ~= App.CurrentTab; App.CurrentTab = id
    for pid, page in pairs(App.Pages) do page.Visible = (pid == id) end
    if changed then local p = App.Pages[id]; p.Position = UDim2.fromOffset(0, 10); Tween(p, 0.22, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quint) end
    for _, t in ipairs(App.TabList) do t.active = (t.id == id); t.paint() end
end
local function Category(name, id, iconKind)
    local b = New("TextButton", { Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = Next(App.CatList) }, App.CatList)
    Corner(b, 12); local bst = Stroke(b, Theme.Accent, 1, 1); local setIcon = Icon(b, iconKind, 15, 12); local lbl = Text(b, name, 13, FNT.M); lbl.Position = UDim2.fromOffset(44, 0); lbl.Size = UDim2.new(1, -48, 1, 0)
    local tab = { id = id, active = false, hover = false }
    function tab.paint() b.BackgroundColor3 = tab.active and Theme.Accent or Theme.Button; b.BackgroundTransparency = tab.active and 0 or (tab.hover and 0.45 or 1); bst.Color = Theme.Accent2; bst.Transparency = tab.active and 0.35 or 1; lbl.TextColor3 = tab.active and Theme.OnAccent or Theme.Sub; setIcon(tab.active and Theme.OnAccent or Theme.Sub) end
    App.TabList[#App.TabList + 1] = tab; tab.paint()
    b.MouseEnter:Connect(function() tab.hover = true; tab.paint() end); b.MouseLeave:Connect(function() tab.hover = false; tab.paint() end); b.MouseButton1Click:Connect(function() SelectTab(id) end)
end
local function MakePage(id, title, subtitle)
    local page = New("ScrollingFrame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Accent, ScrollBarImageTransparency = 0.4, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false }, App.Body)
    List(page, 8); Pad(page, 0, 8, 0, 14)
    local head = New("Frame", { Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1, LayoutOrder = Next(page) }, page)
    local t = Text(head, title, 22, FNT.B, "Text"); t.Size = UDim2.new(1, 0, 0, 28)
    local s = Text(head, subtitle or "", 11, FNT.R, "Muted"); s.Position = UDim2.fromOffset(0, 28); s.Size = UDim2.new(1, 0, 0, 18)
    local hb = New("Frame", { Size = UDim2.new(1, 0, 0, 2), Position = UDim2.fromOffset(0, 50), BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1) }, head); Corner(hb, 1)
    GoldGrad(hb, 0).Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.5), NumberSequenceKeypoint.new(1, 1) })
    App.Pages[id] = page; return page
end

for id in string.gmatch(Config.CollapsedSections, "[^|]+") do App.Collapsed[id] = true end
local function SaveCollapsed()
    local t = {}; for id, v in pairs(App.Collapsed) do if v then t[#t + 1] = id end end
    table.sort(t); SetConfig("CollapsedSections", table.concat(t, "|"))
end
local CurrentSection = nil
local function Section(page, title)
    local hdr = New("TextButton", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = Next(page) }, page)
    local bar = New("Frame", { Size = UDim2.fromOffset(3, 14), Position = UDim2.new(0, 2, 0.5, -7), BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1) }, hdr); Corner(bar, 2); GoldGrad(bar, 90)
    local label = Text(hdr, title, 13, FNT.B, "Accent"); label.Position = UDim2.fromOffset(14, 0); label.Size = UDim2.new(1, -44, 1, 0)
    local chev = New("Frame", { Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -18, 0.5, 0), BackgroundTransparency = 1 }, hdr)
    local c1 = New("Frame", { Size = UDim2.fromOffset(8, 2), Position = UDim2.fromOffset(1, 6), Rotation = 45, BackgroundColor3 = Theme.Muted, BorderSizePixel = 0 }, chev)
    local c2 = New("Frame", { Size = UDim2.fromOffset(8, 2), Position = UDim2.fromOffset(6, 6), Rotation = -45, BackgroundColor3 = Theme.Muted, BorderSizePixel = 0 }, chev)
    Corner(c1, 1); Corner(c2, 1)
    local sec = { label = hdr, items = {}, collapsed = App.Collapsed[title] == true }
    function sec.refresh(animate)
        local anyMatch = false; for _, it in ipairs(sec.items) do if it.matched then anyMatch = true end; it.frame.Visible = it.matched and not sec.collapsed end
        hdr.Visible = (#sec.items == 0) or anyMatch
        local rot = sec.collapsed and -90 or 0; if animate then Tween(chev, 0.16, { Rotation = rot }) else chev.Rotation = rot end
    end
    sec.refresh(false)
    hdr.MouseButton1Click:Connect(function() sec.collapsed = not sec.collapsed; App.Collapsed[title] = sec.collapsed; SaveCollapsed(); sec.refresh(true) end)
    CurrentSection = sec; App.SectionsByPage[page] = App.SectionsByPage[page] or {}; table.insert(App.SectionsByPage[page], sec); return sec
end
local function Register(row, search) if CurrentSection then table.insert(CurrentSection.items, { frame = row, search = string.lower(search or ""), matched = true }); CurrentSection.refresh(false) end end
local function AddSearchBar(page, placeholder)
    local boxWrap = Panel(page, UDim2.new(1, 0, 0, 40))
    local input = New("TextBox", { Size = UDim2.new(1, -32, 1, 0), Position = UDim2.fromOffset(16, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = placeholder or "ค้นหาฟังก์ชัน...", ClearTextOnFocus = false, TextSize = 12, Font = FNT.M, TextColor3 = Theme.Text, PlaceholderColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Left }, boxWrap)
    input:GetPropertyChangedSignal("Text"):Connect(function()
        local q = string.lower(input.Text)
        for _, sec in ipairs(App.SectionsByPage[page] or {}) do
            for _, it in ipairs(sec.items) do it.matched = (q == "") or (string.find(it.search, q, 1, true) ~= nil) end
            sec.refresh(false)
        end
    end)
end

--==================================================
-- CONTROLS: Toggle / Slider / Dropdown / ColorPicker / Keybind
--==================================================

local function AttachBadge(parent, risk, rightOffset)
    if not risk then return end
    local isRisk = string.lower(risk) == "risk"
    local tag = New("TextLabel", { Size = UDim2.fromOffset(64, 18), Position = UDim2.new(1, -(rightOffset or 138), 0.5, -9), BackgroundColor3 = isRisk and RGB(235,75,90) or RGB(45,185,110), BackgroundTransparency = 0.84, Text = isRisk and "เสี่ยงแบน" or "SAFE", TextColor3 = isRisk and RGB(255,115,125) or RGB(95,235,155), Font = FNT.B, TextSize = 9.5, BorderSizePixel = 0, ZIndex = 4 }, parent)
    Corner(tag, 5); Stroke(tag, isRisk and RGB(235,75,90) or RGB(45,185,110), 1, 0.55)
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

    local tw = opts.badge and -154 or -92
    local title = Text(row, opts.title, 13.5, FNT.B, "Text")
    title.Position = UDim2.fromOffset(18, 11)
    title.Size = UDim2.new(1, tw, 0, 20)

    local desc = Text(row, opts.desc or "", 11.5, FNT.R, "Sub")
    desc.Position = UDim2.fromOffset(18, 32)
    desc.Size = UDim2.new(1, tw, 0, 18)
    AttachBadge(row, opts.badge)

    local track = New("Frame", { Size = UDim2.fromOffset(46, 24), Position = UDim2.new(1, -62, 0.5, -12), BackgroundColor3 = Theme.Button, BorderSizePixel = 0 }, row)
    Corner(track, 12)
    local tStroke = Stroke(track, Theme.Stroke, 1, 0.2)

    local fill = New("Frame", { Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1 }, track)
    Corner(fill, 12)
    GoldGrad(fill, 0)

    local knob = New("Frame", { Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(3, 3), BorderSizePixel = 0 }, track)
    Corner(knob, 9)

    local state = Config[opts.key] == true

    local function updateStatus()
        if not state then
            statusDot.Visible = false
            title.Position = UDim2.fromOffset(18, 11)
            desc.Position = UDim2.fromOffset(18, 32)
            return
        end
        local okCall, result = true, true
        if opts.check then okCall, result = pcall(opts.check) end
        statusDot.Visible = true
        statusDot.BackgroundColor3 = (okCall and result == true) and RGB(70, 220, 120) or RGB(235, 75, 90)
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

    local function set(v, fire)
        state = v
        SetConfig(opts.key, v)
        render(true)
        if fire then
            PlayToggleSound(v)
            task.spawn(function()
                if opts.callback then opts.callback(v) end
                for _, fn in ipairs(App.StatusCheckers) do pcall(fn) end
            end)
        end
    end

    row.MouseButton1Click:Connect(function() set(not state, true) end)
    App.StatusCheckers[#App.StatusCheckers + 1] = updateStatus
    App.Refreshers[#App.Refreshers + 1] = function()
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
end

local function Slider(page, opts)
    local min, max, step = opts.min, opts.max, opts.step or 1
    local row = Panel(page, UDim2.new(1, 0, 0, 74)); Register(row, opts.title .. " " .. (opts.desc or ""))
    local title = Text(row, opts.title, 13.5, FNT.B, "Text"); title.Position = UDim2.fromOffset(18, 10); title.Size = UDim2.new(1, opts.badge and -185 or -110, 0, 20)
    local desc = Text(row, opts.desc or "", 11.5, FNT.R, "Sub"); desc.Position = UDim2.fromOffset(18, 30); desc.Size = UDim2.new(1, opts.badge and -185 or -110, 0, 16)
    if opts.badge then AttachBadge(row, opts.badge, 174) end
    local pill = New("Frame", { Size = UDim2.fromOffset(84, 24), Position = UDim2.new(1, -100, 0, 9), BackgroundColor3 = Theme.Surface2, BorderSizePixel = 0 }, row); Corner(pill, 7); local pillStroke = Stroke(pill, Theme.Accent, 1, 0.4)
    local val = New("TextBox", { Size = UDim2.fromOffset(84, 24), Position = UDim2.new(1, -100, 0, 9), BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", TextSize = 11.5, Font = FNT.B, TextColor3 = Theme.Accent2, TextXAlignment = Enum.TextXAlignment.Center, ClearTextOnFocus = false, ZIndex = 3 }, row)
    local bar = New("Frame", { Size = UDim2.new(1, -36, 0, 6), Position = UDim2.fromOffset(18, 57), BackgroundColor3 = Theme.Button, BorderSizePixel = 0 }, row); Corner(bar, 3)
    local fill = New("Frame", { Size = UDim2.fromScale(0, 1), BorderSizePixel = 0, BackgroundColor3 = Color3.new(1,1,1) }, bar); Corner(fill, 3); GoldGrad(fill, 0)
    local knob = New("Frame", { Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = Theme.Text, BorderSizePixel = 0 }, bar); Corner(knob, 8); Stroke(knob, Theme.Accent, 2.5, 0)
    local hit = New("TextButton", { Size = UDim2.new(1, -36, 0, 28), Position = UDim2.fromOffset(18, 46), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
    local value = math.clamp(Config[opts.key] or min, min, max); if value == 0 then value = 0 end
    local function show() local a = (value - min) / (max - min); fill.Size = UDim2.fromScale(a, 1); knob.Position = UDim2.fromScale(a, 0.5); val.Text = string.format("%g", value) .. (opts.suffix or "") end
    local function setValue(v, fire, exact)
        v = exact and math.clamp(v, min, max) or math.clamp(math.floor((v - min) / step + 0.5) * step + min, min, max)
        v = math.floor(v * 1000 + 0.5) / 1000; if v == 0 then v = 0 end
        if v == value and fire then show(); return end
        value = v; show()
        if fire then SetConfig(opts.key, v); if opts.callback then task.spawn(opts.callback, v) end end
    end
    val.Focused:Connect(function() pillStroke.Color = Theme.Text; pillStroke.Transparency = 0; val.Text = string.format("%g", value) end)
    val.FocusLost:Connect(function()
        pillStroke.Color = Theme.Accent; pillStroke.Transparency = 0.4
        local num = tonumber(val.Text:match("[%-%.%d]+") or "")
        if num then PlayToggleSound(true); setValue(num, true, true) else show() end
    end)
    local dragging = false
    local function fromX(x) setValue(min + (max - min) * math.clamp((x - bar.AbsolutePosition.X) / math.max(1, bar.AbsoluteSize.X), 0, 1), true, false) end
    hit.InputBegan:Connect(function(input) if IsPointer(input) then dragging = true; page.ScrollingEnabled = false; knob.Size = UDim2.fromOffset(19, 19); fromX(input.Position.X) end end)
    Track(UIS.InputChanged:Connect(function(input) if not dragging then return end; if IsMove(input) then fromX(input.Position.X) end end))
    Track(UIS.InputEnded:Connect(function(input) if dragging and IsPointer(input) then dragging = false; page.ScrollingEnabled = true; knob.Size = UDim2.fromOffset(16, 16) end end))
    show()
    App.Refreshers[#App.Refreshers + 1] = function() value = math.clamp(Config[opts.key] or min, min, max); if value == 0 then value = 0 end; show(); if opts.callback then task.spawn(opts.callback, value) end end
    if opts.callback then task.defer(opts.callback, value) end
end

local function Dropdown(page, opts)
    local options, open, baseH, itemH = opts.options or {}, false, 58, 32
    local row = Panel(page, UDim2.new(1, 0, 0, baseH)); row.ClipsDescendants = true; Register(row, opts.title .. " " .. (opts.desc or ""))
    local headBtn = New("TextButton", { Size = UDim2.new(1, 0, 0, baseH), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
    local title = Text(headBtn, opts.title, 13.5, FNT.B, "Text"); title.Position = UDim2.fromOffset(18, 10); title.Size = UDim2.new(1, opts.badge and -265 or -195, 0, 18)
    local desc = Text(headBtn, opts.desc or "คลิกเพื่อเลือกตัวเลือก", 11.5, FNT.R, "Sub"); desc.Position = UDim2.fromOffset(18, 30); desc.Size = UDim2.new(1, opts.badge and -265 or -195, 0, 16)
    if opts.badge then AttachBadge(headBtn, opts.badge, 250) end
    local selBox = New("Frame", { Size = UDim2.fromOffset(162, 28), Position = UDim2.new(1, -178, 0.5, -14), BackgroundColor3 = Theme.Surface2, BorderSizePixel = 0 }, headBtn); Corner(selBox, 7); Stroke(selBox, Theme.Accent, 1, 0.4)
    local current = Config[opts.key] or options[1] or "-"
    local selText = Text(selBox, tostring(current), 10.5, FNT.B, "Accent2", Enum.TextXAlignment.Center); selText.Size = UDim2.fromScale(1, 1)
    local listHolder = New("Frame", { Size = UDim2.new(1, -36, 0, #options * (itemH + 4)), Position = UDim2.fromOffset(18, baseH + 2), BackgroundTransparency = 1 }, row); List(listHolder, 4)
    local function toggleDrop() open = not open; Tween(row, 0.18, { Size = UDim2.new(1, 0, 0, open and (baseH + #options * (itemH + 4) + 10) or baseH) }) end
    for _, opt in ipairs(options) do
        local optBtn = New("TextButton", { Size = UDim2.new(1, 0, 0, itemH), BackgroundColor3 = Theme.Surface2, TextColor3 = Theme.Text, BorderSizePixel = 0, Text = "   " .. tostring(opt), TextSize = 12, Font = FNT.M, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false }, listHolder); Corner(optBtn, 7)
        optBtn.MouseEnter:Connect(function() optBtn.BackgroundColor3 = Theme.Button; optBtn.TextColor3 = Theme.Accent2 end)
        optBtn.MouseLeave:Connect(function() optBtn.BackgroundColor3 = Theme.Surface2; optBtn.TextColor3 = Theme.Text end)
        optBtn.MouseButton1Click:Connect(function() current = opt; selText.Text = tostring(opt); SetConfig(opts.key, opt); PlayToggleSound(true); toggleDrop(); if opts.callback then task.spawn(opts.callback, opt) end end)
    end
    headBtn.MouseButton1Click:Connect(toggleDrop)
    App.Refreshers[#App.Refreshers + 1] = function() current = Config[opts.key] or options[1] or "-"; selText.Text = tostring(current); if opts.callback then task.spawn(opts.callback, current) end end
    if opts.callback then task.defer(opts.callback, current) end
end

local function ColorPicker(page, opts)
    local row = Panel(page, UDim2.new(1, 0, 0, 82)); Register(row, opts.title .. " " .. (opts.desc or ""))
    local title = Text(row, opts.title, 13.5, FNT.B, "Text"); title.Position = UDim2.fromOffset(18, 10); title.Size = UDim2.new(1, opts.badge and -165 or -110, 0, 18)
    local desc = Text(row, opts.desc or "เลือกสีที่ต้องการใช้งาน", 11, FNT.R, "Sub"); desc.Position = UDim2.fromOffset(18, 28); desc.Size = UDim2.new(1, opts.badge and -165 or -110, 0, 15)
    if opts.badge then AttachBadge(row, opts.badge, 150) end
    local preview = New("Frame", { Size = UDim2.fromOffset(58, 22), Position = UDim2.new(1, -74, 0, 12), BackgroundColor3 = HexToColor3(Config[opts.key]), BorderSizePixel = 0 }, row); Corner(preview, 6); Stroke(preview, Theme.Text, 1, 0.5)
    local swatchHolder = New("Frame", { Size = UDim2.new(1, -36, 0, 24), Position = UDim2.fromOffset(18, 49), BackgroundTransparency = 1 }, row)
    New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, swatchHolder)
    local buttons = {}
    local function updateVisual()
        local cur = tostring(Config[opts.key] or "FFFFFF"):upper(); preview.BackgroundColor3 = HexToColor3(cur)
        for _, item in ipairs(buttons) do local sel = item.hex == cur; item.stroke.Color = sel and Theme.Text or Theme.Stroke; item.stroke.Thickness = sel and 2 or 1; item.stroke.Transparency = sel and 0 or 0.4 end
    end
    for _, sw in ipairs(ColorSwatches) do
        local btn = New("TextButton", { Size = UDim2.fromOffset(22, 22), BackgroundColor3 = HexToColor3(sw.hex), BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = Next(swatchHolder) }, swatchHolder); Corner(btn, 6)
        buttons[#buttons + 1] = { stroke = Stroke(btn, Theme.Stroke, 1, 0.4), hex = sw.hex }
        btn.MouseButton1Click:Connect(function() SetConfig(opts.key, sw.hex); PlayToggleSound(true); updateVisual(); if opts.callback then task.spawn(opts.callback, sw.hex) end end)
    end
    updateVisual()
    App.Refreshers[#App.Refreshers + 1] = function() updateVisual(); if opts.callback then task.spawn(opts.callback, Config[opts.key]) end end
end

local MouseDisplayNames = { MouseButton1 = "คลิกซ้าย (MB1)", MouseButton2 = "คลิกขวา (MB2)", MouseButton3 = "คลิกกลาง (MB3)" }
local function Keybind(page, opts)
    local fallback = opts.default or "Insert"
    local row = Panel(page, UDim2.new(1, 0, 0, 58), "TextButton"); HoverRow(row); Register(row, opts.title .. " " .. (opts.desc or ""))
    local title = Text(row, opts.title, 13.5, FNT.B, "Text"); title.Position = UDim2.fromOffset(18, 10); title.Size = UDim2.new(1, opts.badge and -235 or -165, 0, 18)
    local desc = Text(row, opts.desc or "คลิกแล้วกดปุ่มที่ต้องการเพื่อเปลี่ยน", 11.5, FNT.R, "Sub"); desc.Position = UDim2.fromOffset(18, 30); desc.Size = UDim2.new(1, opts.badge and -235 or -165, 0, 16)
    if opts.badge then AttachBadge(row, opts.badge, 220) end
    local keyBox = New("Frame", { Size = UDim2.fromOffset(132, 28), Position = UDim2.new(1, -148, 0.5, -14), BackgroundColor3 = Theme.Surface2, BorderSizePixel = 0 }, row); Corner(keyBox, 7); local keyStroke = Stroke(keyBox, Theme.Accent, 1, 0.4)
    local keyText = Text(keyBox, MouseDisplayNames[tostring(Config[opts.key] or fallback)] or tostring(Config[opts.key] or fallback), 11, FNT.B, "Accent2", Enum.TextXAlignment.Center); keyText.Size = UDim2.fromScale(1, 1)
    local listening, listenReady, listenTick = false, false, 0
    local function updateLabel() local raw = tostring(Config[opts.key] or fallback); keyText.Text = listening and "กดปุ่ม / คลิกเมาส์..." or (MouseDisplayNames[raw] or raw); keyStroke.Color = listening and Theme.Text or Theme.Accent end
    row.MouseButton1Click:Connect(function() if listening then return end; listening = true; listenReady = false; listenTick = tick(); App.BindingKey = true; PlayToggleSound(true); updateLabel() end)
    Track(UIS.InputEnded:Connect(function(input) if listening and not listenReady and IsPointer(input) then listenReady = true end end))
    Track(UIS.InputBegan:Connect(function(input)
        if not listening or (not listenReady and (tick() - listenTick) < 0.2) then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            listening = false; listenReady = false; task.defer(function() App.BindingKey = false end)
            if input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode ~= Enum.KeyCode.Unknown then SetConfig(opts.key, input.KeyCode.Name); PlayToggleSound(true); if opts.callback then task.spawn(opts.callback, input.KeyCode.Name) end end
            updateLabel()
        elseif opts.allowMouse and input.UserInputType.Name:sub(1, 11) == "MouseButton" then
            listening = false; listenReady = false; task.defer(function() App.BindingKey = false end)
            SetConfig(opts.key, input.UserInputType.Name); PlayToggleSound(true); if opts.callback then task.spawn(opts.callback, input.UserInputType.Name) end; updateLabel()
        end
    end))
    App.Refreshers[#App.Refreshers + 1] = function() listening = false; listenReady = false; updateLabel() end
end
local function InfoLabel(page, text)
    local row = Panel(page, UDim2.new(1, 0, 0, 36)); Register(row, text)
    local lbl = Text(row, text, 11.5, FNT.M, "Sub"); lbl.Position = UDim2.fromOffset(18, 0); lbl.Size = UDim2.new(1, -36, 1, 0); return row
end

--==================================================
-- MOBILE BUTTON & STATS HUD (Balanced Assignments)
--==================================================

local function RefreshMobileBtnVisual()
    if not App.MobileGui then return end
    local sz = Config.MobileBtnSize; App.MobileBtn.Size = UDim2.fromOffset(sz, sz)
    local iconBox = App.MobileBtn:FindFirstChildOfClass("Frame")
    if iconBox then iconBox.Position = UDim2.fromOffset((sz * 0.5) - 9, (sz * 0.5) - 15) end
    App.MobileBtn.BackgroundColor3 = App.MobileLocked and Theme.Accent or Theme.Bg
    App.MobileStroke.Color = App.MobileLocked and Theme.Accent2 or Theme.Accent
    App.MobileText.Text = App.MobileLocked and "LOCKED" or "LOCK"; App.MobileText.TextColor3 = App.MobileLocked and Theme.OnAccent or Theme.Text
    App.MobileIcon(App.MobileLocked and Theme.OnAccent or Theme.Accent2)
    App.MobileGui.Enabled = (not Guard.PanicActive) and Config.MobileAimbot and Config.MobileLockBtn and (Config.MobileBtnMode ~= "ล็อคอัตโนมัติ (Auto)")
end

do
    App.MobileGui = New("ScreenGui", { Name = "ZYROX_SHOP_Mobile", ResetOnSpawn = false, DisplayOrder = 999997, IgnoreGuiInset = true, Enabled = false }, GetHiddenGuiParent())
    App.MobileBtn = New("TextButton", { Size = UDim2.fromOffset(Config.MobileBtnSize, Config.MobileBtnSize), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(Config.MobileBtnX, Config.MobileBtnY), BackgroundColor3 = Theme.Bg, BackgroundTransparency = 0.12, BorderSizePixel = 0, Text = "", AutoButtonColor = false, Active = true }, App.MobileGui)
    Corner(App.MobileBtn, 999); App.MobileStroke = Stroke(App.MobileBtn, Theme.Accent, 2, 0.15)
    App.MobileIcon = Icon(App.MobileBtn, "target", (Config.MobileBtnSize * 0.5) - 9, (Config.MobileBtnSize * 0.5) - 15); App.MobileIcon(Theme.Accent2)
    App.MobileText = Text(App.MobileBtn, "LOCK", 10, FNT.B, "Text", Enum.TextXAlignment.Center); App.MobileText.Size = UDim2.new(1, 0, 0, 16); App.MobileText.Position = UDim2.new(0, 0, 0.5, 6)
    local dragging, moved = false, false
    local dragInput, startPos, startCenter = nil, Vector3.zero, Vector2.zero
    App.MobileBtn.InputBegan:Connect(function(input) if IsPointer(input) then dragging = true; moved = false; dragInput = input; startPos = input.Position; startCenter = App.MobileBtn.AbsolutePosition + App.MobileBtn.AbsoluteSize / 2; if Config.MobileBtnMode == "กดค้าง (Hold)" then App.MobileLocked = true; RefreshMobileBtnVisual() end end end)
    Track(UIS.InputChanged:Connect(function(input) if not dragging then return end; if not IsMove(input) or (input.UserInputType == Enum.UserInputType.Touch and input ~= dragInput) then return end; local d = input.Position - startPos; if d.Magnitude > 10 then moved = true end; if moved then local s = App.Screen.AbsoluteSize; App.MobileBtn.Position = UDim2.fromOffset(math.clamp(startCenter.X + d.X, 0, s.X), math.clamp(startCenter.Y + d.Y, 0, s.Y)) end end))
    Track(UIS.InputEnded:Connect(function(input)
        if dragging and IsPointer(input) and not (input.UserInputType == Enum.UserInputType.Touch and input ~= dragInput) then
            dragging = false; dragInput = nil
            if Config.MobileBtnMode == "กดค้าง (Hold)" then App.MobileLocked = false; RefreshMobileBtnVisual()
            elseif not moved and Config.MobileBtnMode == "กดเปิด/ปิด (Toggle)" then App.MobileLocked = not App.MobileLocked; PlayToggleSound(App.MobileLocked); RefreshMobileBtnVisual() end
            if moved then SavePosition(App.MobileBtn, "MobileBtnX", "MobileBtnY") end
        end
    end))
    RefreshMobileBtnVisual()
end

local SaveStates = { idle = { "Auto Save", Theme.Accent }, saving = { "กำลังบันทึก...", RGB(240,190,60) }, saved = { "บันทึกแล้ว", RGB(70,200,120) }, failed = { "บันทึกไม่ได้", RGB(235,75,90) }, unsupported = { "ไม่รองรับไฟล์", RGB(235,75,90) } }
local function StatusPill(parent, width)
    local pill = New("Frame", { Size = UDim2.fromOffset(width or 108, 26), BackgroundColor3 = Theme.Surface2, BorderSizePixel = 0 }, parent); Corner(pill, 13); Stroke(pill, Theme.Stroke, 1, 0.3)
    local dot = Corner(New("Frame", { Size = UDim2.fromOffset(8, 8), Position = UDim2.new(0, 11, 0.5, -4), BackgroundColor3 = Theme.Accent, BorderSizePixel = 0 }, pill), 4)
    local label = Text(pill, "Auto Save", 10, FNT.M, "Sub"); label.Position = UDim2.fromOffset(26, 0); label.Size = UDim2.new(1, -30, 1, 0)
    SaveHooks[#SaveHooks + 1] = function(state) local s = SaveStates[state]; label.Text = s[1]; dot.BackgroundColor3 = s[2] end
    return pill
end

local function Level(value, good, mid, higherIsBetter)
    local g, m, b = RGB(70,200,120), RGB(240,190,60), RGB(235,75,90)
    return higherIsBetter and (value >= good and g or (value >= mid and m or b)) or (value <= good and g or (value <= mid and m or b))
end
local function GetPing()
    local ok, v = pcall(function() return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue() end)
    return (ok and type(v) == "number") and math.floor(v + 0.5) or 0
end
local function RefreshStats()
    if not App.FpsLabel then return end
    local fc, mc, muted = Level(App.Metrics.fps, 50, 30, true), Level(App.Metrics.ping, 80, 160, false), "#" .. Theme.Muted:ToHex()
    App.FpsLabel.Text = string.format('<font color="#%s"><b>%d</b></font> <font color="%s">FPS</font>', fc:ToHex(), App.Metrics.fps, muted)
    App.MsLabel.Text = string.format('<font color="#%s"><b>%d</b></font> <font color="%s">MS</font>', mc:ToHex(), App.Metrics.ping, muted)
end

do
    App.StatsGui = New("ScreenGui", { Name = "ZYROX_SHOP_Stats", ResetOnSpawn = false, DisplayOrder = 999999, IgnoreGuiInset = true, Enabled = Config.StatsVisible }, GetHiddenGuiParent())
    App.StatsBox = New("Frame", { Size = UDim2.fromOffset(162, 30), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(Config.StatsX, Config.StatsY), BackgroundColor3 = Theme.Bg, BorderSizePixel = 0, BackgroundTransparency = 0.04, Active = true }, App.StatsGui)
    Corner(App.StatsBox, 10); Stroke(App.StatsBox, Theme.Accent, 1, 0.55)
    App.FpsLabel = Text(App.StatsBox, "", 11, FNT.M, "Sub", Enum.TextXAlignment.Center); App.FpsLabel.RichText = true; App.FpsLabel.Size = UDim2.new(0.5, -1, 1, 0)
    App.MsLabel = Text(App.StatsBox, "", 11, FNT.M, "Sub", Enum.TextXAlignment.Center); App.MsLabel.RichText = true; App.MsLabel.Position = UDim2.new(0.5, 1, 0, 0); App.MsLabel.Size = UDim2.new(0.5, -1, 1, 0)
    New("Frame", { Size = UDim2.fromOffset(1, 14), Position = UDim2.new(0.5, 0, 0.5, -7), BackgroundColor3 = Theme.Stroke, BorderSizePixel = 0 }, App.StatsBox)
    MakeDraggable(App.StatsBox, App.StatsBox, "StatsX", "StatsY")
    local frames, acc = 0, 0
    Track(RunService.Heartbeat:Connect(function(dt) frames += 1; acc += dt; if acc >= 1 then App.Metrics.fps = math.floor(frames / acc + 0.5); frames, acc = 0, 0 end end))
end

--==================================================
-- HOME PAGE
--==================================================

local HomeUI = { PerfBar = {}, PerfHist = {}, sessionStart = os.time() }
do
    local Home = MakePage("Home", "หน้าหลัก", "ZYROX SHOP  •  รับประกันคุณภาพความ PREMIUM")
    do
        local Hero = Panel(Home, UDim2.new(1, 0, 0, 84)); Tint(Hero); AddHudBrackets(Hero, 9, Theme.Accent2, 0.45)
        HomeUI.HeroSub = Text(Hero, "", 11, FNT.M, "Muted"); HomeUI.HeroSub.Position = UDim2.fromOffset(20, 14); HomeUI.HeroSub.Size = UDim2.new(0.6, 0, 0, 16)
        HomeUI.HeroName = Text(Hero, LocalPlayer.DisplayName, 24, FNT.B, Color3.new(1,1,1)); HomeUI.HeroName.Position = UDim2.fromOffset(20, 32); HomeUI.HeroName.Size = UDim2.new(0.6, 0, 0, 38); GoldGrad(HomeUI.HeroName, 0)
        HomeUI.HeroClock = Text(Hero, "", 26, FNT.B, "Text", Enum.TextXAlignment.Right); HomeUI.HeroClock.Position = UDim2.new(0.5, 0, 0, 16); HomeUI.HeroClock.Size = UDim2.new(0.5, -20, 0, 34)
        HomeUI.HeroDate = Text(Hero, "", 10, FNT.M, "Muted", Enum.TextXAlignment.Right); HomeUI.HeroDate.Position = UDim2.new(0.5, 0, 0, 52); HomeUI.HeroDate.Size = UDim2.new(0.5, -20, 0, 16)
    end
    do
        local MapImage = "rbxthumb://type=GameIcon&id=" .. tostring(game.GameId) .. "&w=150&h=150"
        local MapCard = Panel(Home, UDim2.new(1, 0, 0, 112)); MapCard.ClipsDescendants = true
        Corner(New("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = MapImage, ScaleType = Enum.ScaleType.Crop, ImageTransparency = 0.88 }, MapCard), 12)
        local fade = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Surface, BorderSizePixel = 0 }, MapCard); Corner(fade, 12)
        New("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 0.72) }) }, fade); Tint(MapCard)
        local icon = New("ImageLabel", { Size = UDim2.fromOffset(80, 80), Position = UDim2.fromOffset(16, 16), BackgroundColor3 = Theme.Button, BorderSizePixel = 0, Image = MapImage, ScaleType = Enum.ScaleType.Crop }, MapCard); Corner(icon, 12); Stroke(icon, Theme.Accent, 1.5, 0.4)
        HomeUI.MapName = Text(MapCard, tostring(game.Name or "Unknown"), 16, FNT.B, "Text"); HomeUI.MapName.Position = UDim2.fromOffset(110, 16); HomeUI.MapName.Size = UDim2.new(1, -126, 0, 24)
        HomeUI.MapBy = Text(MapCard, "กำลังโหลดข้อมูลแมพ...", 11, FNT.R, "Muted"); HomeUI.MapBy.Position = UDim2.fromOffset(110, 41); HomeUI.MapBy.Size = UDim2.new(1, -126, 0, 16)
        local chips = New("Frame", { Size = UDim2.new(1, -126, 0, 24), Position = UDim2.fromOffset(110, 70), BackgroundTransparency = 1 }, MapCard)
        New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, chips)
        local function makeChip(txt)
            local c = New("TextLabel", { Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Theme.Surface2, TextColor3 = Theme.Sub, BorderSizePixel = 0, Text = txt, TextSize = 10, Font = FNT.M, LayoutOrder = Next(chips) }, chips)
            Corner(c, 8); Stroke(c, Theme.Stroke, 1, 0.5); Pad(c, 10, 10, 0, 0); return c
        end
        makeChip("ID " .. tostring(game.PlaceId)); HomeUI.ChipPlayers = makeChip("ผู้เล่น -/-")
        task.spawn(function() pcall(function() local info = MarketplaceService:GetProductInfo(game.PlaceId); if info then if info.Name and info.Name ~= "" then HomeUI.MapName.Text = tostring(info.Name); if App.BrandSub then App.BrandSub.Text = tostring(info.Name) end end; HomeUI.MapBy.Text = info.Creator and info.Creator.Name and ("โดย " .. tostring(info.Creator.Name)) or "" end end) end)
    end
    do
        local Grid = New("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = Next(Home) }, Home)
        New("UIGridLayout", { CellSize = UDim2.new(0.5, -5, 0, 62), CellPadding = UDim2.fromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder }, Grid)
        local function stat(lbl)
            local c = Panel(Grid); Corner(New("Frame", { Size = UDim2.fromOffset(3, 18), Position = UDim2.fromOffset(0, 12), BorderSizePixel = 0, BackgroundColor3 = Color3.new(1,1,1) }, c), 2); GoldGrad(c:FindFirstChildOfClass("Frame"), 90)
            local l = Text(c, lbl, 10, FNT.M, "Muted"); l.Position = UDim2.fromOffset(16, 11); l.Size = UDim2.new(1, -30, 0, 14)
            local v = Text(c, "-", 14, FNT.B, "Text"); v.Position = UDim2.fromOffset(16, 30); v.Size = UDim2.new(1, -30, 0, 22); return v
        end
        HomeUI.StatPlayer = stat("ผู้เล่น"); HomeUI.StatTime = stat("เวลาในเซิร์ฟ"); HomeUI.StatFps = stat("FPS"); HomeUI.StatPing = stat("Ping")
        local PerfCard = Panel(Home, UDim2.new(1, 0, 0, 116)); Tint(PerfCard)
        local pt = Text(PerfCard, "ประสิทธิภาพ (FPS)", 12, FNT.B, "Text"); pt.Position = UDim2.fromOffset(18, 12); pt.Size = UDim2.new(0.5, 0, 0, 18)
        HomeUI.PerfAvg = Text(PerfCard, "", 11, FNT.M, "Sub", Enum.TextXAlignment.Right); HomeUI.PerfAvg.Position = UDim2.new(0.5, 0, 0, 12); HomeUI.PerfAvg.Size = UDim2.new(0.5, -18, 0, 18)
        local bars = New("Frame", { Size = UDim2.new(1, -36, 0, 64), Position = UDim2.fromOffset(18, 38), BackgroundTransparency = 1 }, PerfCard)
        for i = 1, 24 do
            local bar = New("Frame", {
                Size = UDim2.new(1 / 24, -2, 0, 2),
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new((i - 1) / 24, 1, 1, 0),
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
            }, bars)
            Corner(bar, 2)
            HomeUI.PerfBar[i] = bar
            HomeUI.PerfHist[i] = 0
        end
    end
end

local function RefreshHome()
    if not HomeUI.HeroSub then return end
    local hr = tonumber(os.date("%H")) or 12
    HomeUI.HeroSub.Text = (hr >= 5 and hr < 12 and "อรุณสวัสดิ์") or (hr >= 12 and hr < 17 and "สวัสดีตอนบ่าย") or (hr >= 17 and hr < 21 and "สวัสดีตอนเย็น") or "ราตรีสวัสดิ์"
    HomeUI.HeroClock.Text = os.date("%H:%M"); HomeUI.HeroDate.Text = os.date("%d / %m / %Y")
    local sec = math.max(0, os.time() - HomeUI.sessionStart)
    HomeUI.StatPlayer.Text = LocalPlayer.DisplayName
    HomeUI.StatTime.Text = string.format("%02d:%02d:%02d", math.floor(sec/3600), math.floor((sec%3600)/60), sec%60)
    HomeUI.StatFps.Text = tostring(App.Metrics.fps); HomeUI.StatFps.TextColor3 = Level(App.Metrics.fps, 50, 30, true)
    HomeUI.StatPing.Text = tostring(App.Metrics.ping) .. " ms"; HomeUI.StatPing.TextColor3 = Level(App.Metrics.ping, 80, 160, false)
    HomeUI.ChipPlayers.Text = string.format("ผู้เล่น %d/%d", #Players:GetPlayers(), Players.MaxPlayers)
    table.remove(HomeUI.PerfHist, 1); HomeUI.PerfHist[#HomeUI.PerfHist + 1] = App.Metrics.fps
    local peak, sum, cnt = 60, 0, 0
    for _, v in ipairs(HomeUI.PerfHist) do if v > peak then peak = v end; if v > 0 then sum += v; cnt += 1 end end
    for i, v in ipairs(HomeUI.PerfHist) do
        local b = HomeUI.PerfBar[i]
        if b and b:IsA("GuiObject") then
            b.Size = UDim2.new(1 / 24, -2, math.clamp(v / peak, 0.04, 1), 0)
            b.BackgroundColor3 = Level(v, 50, 30, true)
            b.BackgroundTransparency = v == 0 and 1 or 0.08
        end
    end
    HomeUI.PerfAvg.Text = "เฉลี่ย " .. tostring(cnt > 0 and math.floor(sum / cnt + 0.5) or 0) .. " FPS"
end

task.spawn(function()
    while App.Screen.Parent and not App.Destroyed do
        local homeVisible = (not Guard.PanicActive) and App.Main.Visible and App.CurrentTab == "Home"
        if App.StatsGui.Enabled or homeVisible then App.Metrics.ping = GetPing() end
        if App.StatsGui.Enabled then RefreshStats() end
        if App.Main.Visible and not Guard.PanicActive then
            App.TopClockLabel.Text = os.date("%H:%M:%S") .. " • " .. tostring(App.Metrics.fps)
            if homeVisible then
                RefreshHome()
            else
                for _, fn in ipairs(App.StatusCheckers) do pcall(fn) end
            end
        end
        task.wait(1)
    end
end)

--==================================================
-- PAGES: AIMBOT / PVP / ESP / EXTRA / FARM / SETTINGS
--==================================================

do
    local P = MakePage("Aimbot", "AIMBOT", "รองรับโหมดกล้อง คุมเมาส์ โหมดมือถือ และเป้ากลางจอ"); AddSearchBar(P, "ค้นหา Aimbot...")
    Section(P, "AIMBOT (PC)")
    Toggle(P, { key = "Aimbot", title = "เปิดใช้งาน Aimbot", desc = "เปิดระบบ Aimbot ตามโหมดที่เลือก", badge = "risk", check = function() return workspace.CurrentCamera ~= nil and (Config.AimMode ~= "Mouse" or HasMouseMoveRel) end })
    Dropdown(P, { key = "AimMode", title = "โหมดการล็อค (Camera / Mouse)", desc = "Camera = ดึงมุมกล้อง | Mouse = ขยับเมาส์", options = { "Camera", "Mouse" }, callback = function(opt) if opt == "Mouse" and not HasMouseMoveRel then Toast("ตัวรันนี้ไม่รองรับคุมเมาส์") end end })
    Toggle(P, { key = "AlwaysAim", title = "ล็อคตลอดเวลา (Always Aim)", desc = "ทำงานทันทีโดยไม่ต้องกดปุ่มค้าง", check = function() return Config.Aimbot == true end })
    Keybind(P, { key = "AimKey", default = "MouseButton2", allowMouse = true, title = "ปุ่มกดล็อคเป้า (Aim Key)", desc = "รองรับเมาส์และคีย์บอร์ด" })
    Toggle(P, { key = "SilentAim", title = "Silent Aim", desc = "เบี่ยงทิศทางกระสุนเข้าเป้า", badge = "risk", check = function() return App.SilentHookSuccess == true end })
    Toggle(P, { key = "AutoFire", title = "ยิงอัตโนมัติ (Auto Fire)", desc = "กดยิงเมื่อล็อคเป้าสำเร็จ", badge = "risk", check = function() return Config.Aimbot or Config.SilentAim or Config.MobileAimbot end })
    Toggle(P, { key = "VisibleOnly", title = "ล็อคเฉพาะตัวที่มองเห็น", desc = "ไม่ล็อคเป้าหลังกำแพง", check = function() return Config.Aimbot or Config.SilentAim or Config.MobileAimbot end })
    Dropdown(P, { key = "AimPart", title = "ส่วนที่ล็อค", desc = "Head / Neck / Chest", options = { "Head", "Neck", "Chest" } })
    Slider(P, { key = "AimOffsetX", title = "แกน X Offset", desc = "ซ้าย (-) / ขวา (+)", min = -3, max = 3, step = 0.05 })
    Slider(P, { key = "AimOffsetY", title = "แกน Y Offset", desc = "ต่ำ (-) / สูง (+)", min = -3, max = 3, step = 0.05 })
    Section(P, "FOV (PC / Mobile)")
    Toggle(P, { key = "ShowFOV", title = "แสดงวงกลม FOV", desc = "ขอบเขตตรวจจับกลางจอ", check = function() return App.FovGui ~= nil and (Config.Aimbot or Config.SilentAim or Config.MobileAimbot) end })
    ColorPicker(P, { key = "FOVColor", title = "สีวงกลม FOV", desc = "เลือกสี FOV", callback = function(hex) App.FovStroke.Color = HexToColor3(hex, Theme.Accent) end })
    Slider(P, { key = "AimFOV", title = "ขนาดวง FOV", desc = "15 - 300 px", min = 15, max = 300, step = 5, suffix = " px", callback = function(v) lastFovRadius = v; App.FovCircle.Size = UDim2.fromOffset(v * 2, v * 2) end })
    Slider(P, { key = "AimSmooth", title = "ความนุ่มนวล", desc = "0 = ทันที", min = 0, max = 1, step = 0.05 })
    Slider(P, { key = "AimMaxDist", title = "ระยะล็อคสูงสุด", desc = "เมตร", min = 50, max = 3000, step = 50, suffix = " m" })
    Section(P, "เป้ากลางจอ (PC / Mobile)")
    Toggle(P, { key = "CrosshairEnabled", title = "เปิดใช้งานเป้ากลางจอ", desc = "แสดงเป้าเล็งกลางจอ", check = function() return App.CrosshairGui ~= nil end, callback = RebuildCrosshair })
    Dropdown(P, { key = "CrosshairStyle", title = "รูปแบบเป้า", desc = "เลือกสไตล์", options = { "กากบาท (Cross)", "กากบาท + จุด (Cross + Dot)", "จุด (Dot)", "วงกลม (Circle)", "ตัว T (T-Shape)" }, callback = RebuildCrosshair })
    Slider(P, { key = "CrosshairSize", title = "ขนาดเป้า", desc = "4 - 40 px", min = 4, max = 40, step = 1, suffix = " px", callback = RebuildCrosshair })
    ColorPicker(P, { key = "CrosshairColor", title = "สีเป้า", desc = "เลือกสี", callback = RebuildCrosshair })
    Section(P, "AIMBOT (Mobile)")
    Toggle(P, { key = "MobileAimbot", title = "เปิดใช้งาน Aimbot มือถือ", desc = "ล็อคเป้าสำหรับทัชสกรีน", badge = "risk", check = function() return workspace.CurrentCamera ~= nil end, callback = function(v) if not v then App.MobileLocked = false end; RefreshMobileBtnVisual() end })
    Toggle(P, { key = "MobileADSLock", title = "เล็งเพื่อล็อคหัว (ADS)", desc = "ล็อคเมื่อซูม/เล็ง", check = function() return Config.MobileAimbot == true end })
    Toggle(P, { key = "MobileLockBtn", title = "แสดงปุ่มล็อคลอย", desc = "ลากย้ายได้", check = function() return Config.MobileAimbot == true and Config.MobileBtnMode ~= "ล็อคอัตโนมัติ (Auto)" end, callback = RefreshMobileBtnVisual })
    Dropdown(P, { key = "MobileBtnMode", title = "โหมดปุ่มมือถือ", desc = "Hold / Toggle / Auto", options = { "กดค้าง (Hold)", "กดเปิด/ปิด (Toggle)", "ล็อคอัตโนมัติ (Auto)" }, callback = function() App.MobileLocked = false; RefreshMobileBtnVisual() end })
    Slider(P, { key = "MobileBtnSize", title = "ขนาดปุ่มมือถือ", desc = "45 - 110 px", min = 45, max = 110, step = 5, suffix = " px", callback = RefreshMobileBtnVisual })
end

do
    local P = MakePage("PVP", "PVP", "กระสุนดูดหัวผู้เล่น • ยิงตัวเข้าหัว"); AddSearchBar(P, "ค้นหา PVP...")
    Section(P, "กระสุนดูดหัวผู้เล่น (PC / Mobile)")
    Toggle(P, { key = "PVPSilentAim", title = "เปิดใช้งานกระสุนดูดหัวผู้เล่น", desc = "แยกจาก Farm", badge = "risk", check = function() return App.SilentHookSuccess == true end })
    Toggle(P, { key = "PVPTeamCheck", title = "กรองเพื่อนร่วมทีม", desc = "ไม่ล็อคทีมเดียวกัน", badge = "safe" })
    Slider(P, { key = "PVPFOV", title = "ขอบเขต PVP FOV", desc = "20 - 400 px", min = 20, max = 400, step = 10, suffix = " px" })
    Slider(P, { key = "PVPMaxDist", title = "ระยะยิงสูงสุด PVP", desc = "เมตร", min = 50, max = 2500, step = 50, suffix = " m" })
    Slider(P, { key = "PVPHeadChance", title = "โอกาสเข้าหัว %", desc = "0 - 100%", min = 0, max = 100, step = 5, suffix = "%" })
    Section(P, "ยิงตัวเข้าหัว (PC / Mobile)")
    Toggle(P, { key = "BodyToHead", title = "เปิดใช้งานยิงตัวเข้าหัว", desc = "เบี่ยงจุดตกไปที่หัว", badge = "risk", check = function() return App.SilentHookSuccess == true end })
    Toggle(P, { key = "BodyToHeadPlayersOnly", title = "เฉพาะผู้เล่น", desc = "กรองเฉพาะผู้เล่น", badge = "safe" })
    Dropdown(P, { key = "BodyToHeadPart", title = "จุดเล็งหลัก", desc = "Head / Neck / Random", options = { "Head", "Neck", "Random" } })
end

do
    local P = MakePage("Functions", "ESP", "มองทะลุผู้เล่นและไอเทม"); AddSearchBar(P, "ค้นหา ESP...")
    Section(P, "ESP ผู้เล่น (PC / Mobile)")
    Slider(P, { key = "PlayerDist", title = "ระยะผู้เล่น", desc = "เมตร", min = 50, max = 3000, step = 50, suffix = " m" })
    Toggle(P, { key = "ESPPlayers", title = "ESP ผู้เล่น", desc = "แสดงป้ายผู้เล่น", badge = "safe", check = function() return App.EspGui ~= nil end })
    Toggle(P, { key = "ESPName", title = "แสดงชื่อ", desc = "DisplayName", check = function() return Config.ESPPlayers == true end })
    ColorPicker(P, { key = "PlayerColor", title = "สีชื่อผู้เล่น", desc = "เลือกสี" })
    Toggle(P, { key = "ESPHealth", title = "แสดงหลอดเลือด", desc = "แถบ HP", check = function() return Config.ESPPlayers == true end })
    Toggle(P, { key = "ESPDist", title = "แสดงระยะทาง", desc = "เมตร", check = function() return Config.ESPPlayers == true end })
    Toggle(P, { key = "ESPHighlight", title = "ไฮไลท์ตัวละคร", desc = "จำกัดสูงสุด 40 ตัวใกล้สุดเพื่อลดแล็ก", check = function() return Config.ESPPlayers == true end })
    ColorPicker(P, { key = "HighlightColor", title = "สีไฮไลท์", desc = "เลือกสี" })
    Toggle(P, { key = "WallCheckColor", title = "แยกสีหลังกำแพง", desc = "เฉพาะระยะ <= 450m", check = function() return Config.ESPPlayers == true and Config.ESPHighlight == true end })
    ColorPicker(P, { key = "WallHighlightColor", title = "สีหลังกำแพง", desc = "เลือกสี" })
    Section(P, "ESP ไอเทม (PC / Mobile)")
    Toggle(P, { key = "ESPItems", title = "ESP ไอเทม", desc = "แสดงของตก", badge = "safe", check = function() return App.EspGui ~= nil end })
    ColorPicker(P, { key = "ItemColor", title = "สีไอเทม", desc = "เลือกสี" })
    Slider(P, { key = "ItemDist", title = "ระยะไอเทม", desc = "เมตร", min = 50, max = 1000, step = 50, suffix = " m" })
end

do
    local P = MakePage("Extra", "ฟังก์ชันเสริม", "Auto Med • Recoil / Spread • Fast Pickup • Anti-AFK • BoostFPS"); AddSearchBar(P, "ค้นหา Extra...")
    local VirtualUser = game:GetService("VirtualUser")
    local Lighting = game:GetService("Lighting")
    local EX = { flags = App.ExtraFlags, lastMed = 0, lastPitch = nil, pickupInitDone = false, keyMap = { Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three, Enum.KeyCode.Four, Enum.KeyCode.Five, Enum.KeyCode.Six }, medWords = { "ยา", "ปฐมพยาบาล", "ผ้าพัน", "เข็ม", "มอร์ฟีน", "bandage", "medkit", "medic", "syringe", "morphine", "painkiller", "antibiotic", "heal", "firstaid", "salve", "antidote", "vitamin" } }
    local gcAttempts, lastGcTry = 0, 0
    local function RefreshState()
        if App.ExtraState or gcAttempts >= 3 then return end
        local now = os.clock()
        if (now - lastGcTry) < 20 then return end
        lastGcTry = now; gcAttempts += 1
        local found; pcall(function() if not getgc then return end; for _, v in pairs(getgc(true)) do if type(v) == "table" and v.health and v.quickslots and v.medicalCooldownUntil then found = v; break end end end)
        if found then App.ExtraState = found end
    end
    task.spawn(function() while App.ExtraRunning and not App.Destroyed do if EX.flags.AutoMed and not Guard.PanicActive and not App.ExtraState then RefreshState() end; task.wait(5) end end)
    local function HudSlots()
        local out = {}; local hud = PlayerGui:FindFirstChild("WarZGameplayHUD"); local q = hud and hud:FindFirstChild("Quickslots"); if not q then return out end
        for i = 1, 6 do local slot = q:FindFirstChild("Slot" .. i); if slot then local nm, qty = slot:FindFirstChild("ItemName"), slot:FindFirstChild("Quantity"); local name = nm and nm.Text or ""; if name ~= "" then local l = name:lower(); local isMed = false; for _, w in ipairs(EX.medWords) do if l:find(w, 1, true) then isMed = true; break end end; out[i] = { qty = qty and tonumber(qty.Text) or 0, med = isMed } end end end
        return out
    end
    task.spawn(function()
        while App.ExtraRunning and not App.Destroyed do
            if EX.flags.AutoMed and not Guard.PanicActive then
                pcall(function()
                    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 and hum.Health <= EX.flags.HealAt and (os.clock() - EX.lastMed) >= EX.flags.MedDelay then
                        local slots = HudSlots()
                        local total, best, bestQty = 0, nil, -1
                        for i, s in pairs(slots) do
                            if s.med then
                                total += s.qty
                                if s.qty > bestQty then best, bestQty = i, s.qty end
                            end
                        end
                        if total > EX.flags.Keep and best and EX.keyMap[best] then
                            pcall(function() if keypress then keypress(EX.keyMap[best]) end end)
                            task.wait(0.05)
                            pcall(function() if keyrelease then keyrelease(EX.keyMap[best]) end end)
                            EX.lastMed = os.clock()
                        end
                    end
                end)
            end
            task.wait(0.25)
        end
    end)
    App.ExtraConns[#App.ExtraConns + 1] = RunService.RenderStepped:Connect(function()
        if App.Destroyed or Env.ZYROX_UNLOADED or not EX.flags.Recoil or Guard.PanicActive then EX.lastPitch = nil; return end
        local cam = workspace.CurrentCamera; if not cam then return end
        local cf = cam.CFrame; local pitch = math.asin(math.clamp(cf.LookVector.Y, -1, 1))
        if EX.lastPitch then local d = pitch - EX.lastPitch; if d > 0.0006 then local comp = d * (EX.flags.RecoilStrength / 100); cam.CFrame = cf * CFrame.Angles(-comp, 0, 0); pitch -= comp end end
        EX.lastPitch = pitch
    end)
    local function EnsurePickupModules()
        if EX.pickupInitDone then return end; EX.pickupInitDone = true
        pcall(function() local mod = ReplicatedStorage:FindFirstChild("WarZSession") and ReplicatedStorage.WarZSession:FindFirstChild("PickupTargetResolver"); if mod and mod:IsA("ModuleScript") then local PTR = require(mod); if type(PTR) == "table" then PTR.ScanSeconds = 0.01; PTR.AimPaddingPixels = 260 end end end)
    end
    task.spawn(function()
        while App.ExtraRunning and not App.Destroyed do
            if EX.flags.FastPick and not Guard.PanicActive then
                EnsurePickupModules()
                pcall(function()
                    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    local drops = workspace:FindFirstChild("WarZWorldDrops")
                    if root and drops and firetouchinterest then
                        local r = EX.flags.PickRange or 40
                        local rp = root.Position
                        for _, d in ipairs(drops:GetChildren()) do
                            local pp = d:FindFirstChild("PickupPoint")
                            if pp and pp:IsA("BasePart")
                                and math.abs(pp.Position.X - rp.X) <= r
                                and math.abs(pp.Position.Z - rp.Z) <= r
                                and (pp.Position - rp).Magnitude <= r then
                                firetouchinterest(root, pp, 0); firetouchinterest(root, pp, 1)
                            end
                        end
                    end
                end)
            end
            task.wait(math.clamp(EX.flags.PickSpeed or 0.12, 0.15, 1))
        end
    end)
    App.ExtraConns[#App.ExtraConns + 1] = LocalPlayer.Idled:Connect(function() pcall(function() VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end) end)

    local function CaptureFpsOrig()
        local o = App.FpsOrig
        if o.captured then return end
        o.captured = true
        o.lighting = {
            GlobalShadows = Lighting.GlobalShadows,
            FogEnd = Lighting.FogEnd,
            EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
            EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
        }
        local ter = workspace:FindFirstChildOfClass("Terrain")
        if ter then
            o.terrain = {
                WaterWaveSize = ter.WaterWaveSize,
                WaterWaveSpeed = ter.WaterWaveSpeed,
                WaterReflectance = ter.WaterReflectance,
                WaterTransparency = ter.WaterTransparency,
            }
            pcall(function() o.terrain.Decoration = ter.Decoration end)
        end
        for _, inst in ipairs(Lighting:GetChildren()) do
            if inst:IsA("PostEffect") or inst:IsA("Atmosphere") then
                o.effects[inst] = inst:IsA("Atmosphere") and { Density = inst.Density, Haze = inst.Haze } or { Enabled = inst.Enabled }
            end
        end
    end
    local function IsCharacterDescendant(inst)
        local m = inst:FindFirstAncestorOfClass("Model")
        return m ~= nil and m:FindFirstChildOfClass("Humanoid") ~= nil
    end
    local function ApplyBoostFPS(mode)
        mode = tostring(mode or "Default")
        CaptureFpsOrig()
        local o = App.FpsOrig
        local ter = workspace:FindFirstChildOfClass("Terrain")
        if mode == "Default" then
            pcall(function()
                for k, v in pairs(o.lighting) do Lighting[k] = v end
                if ter then for k, v in pairs(o.terrain) do pcall(function() ter[k] = v end) end end
                for inst, props in pairs(o.effects) do
                    if inst and inst.Parent then
                        for k, v in pairs(props) do pcall(function() inst[k] = v end) end
                    end
                end
                for part, props in pairs(o.parts) do
                    if part and part.Parent then
                        part.Material = props.Material
                        part.CastShadow = props.CastShadow
                        if props.RenderFidelity and part:IsA("MeshPart") then
                            pcall(function() part.RenderFidelity = props.RenderFidelity end)
                        end
                    end
                end
                for obj, props in pairs(o.textures) do
                    if obj and obj.Parent then
                        for k, v in pairs(props) do pcall(function() obj[k] = v end) end
                    end
                end
            end)
            return
        end
        local isVeryLow = (mode == "VeryLow")
        pcall(function()
            Lighting.GlobalShadows = false
            Lighting.EnvironmentDiffuseScale = 0
            Lighting.EnvironmentSpecularScale = 0
            if isVeryLow then Lighting.FogEnd = math.min(o.lighting.FogEnd or 1000, 900) end
            if ter then
                ter.WaterWaveSize = 0
                ter.WaterWaveSpeed = 0
                ter.WaterReflectance = 0
                ter.WaterTransparency = 0
                pcall(function() ter.Decoration = false end)
            end
            for inst, _ in pairs(o.effects) do
                if inst and inst.Parent then
                    if inst:IsA("Atmosphere") then
                        if isVeryLow then inst.Density = 0; inst.Haze = 0 end
                    else
                        inst.Enabled = false
                    end
                end
            end
            for _, inst in ipairs(workspace:GetDescendants()) do
                if not IsCharacterDescendant(inst) then
                    if inst:IsA("BasePart") and not inst:IsA("Terrain") then
                        if not o.parts[inst] then
                            o.parts[inst] = {
                                Material = inst.Material,
                                CastShadow = inst.CastShadow,
                                RenderFidelity = inst:IsA("MeshPart") and inst.RenderFidelity or nil,
                            }
                        end
                        inst.Material = Enum.Material.SmoothPlastic
                        inst.CastShadow = false
                        if isVeryLow and inst:IsA("MeshPart") then
                            pcall(function() inst.RenderFidelity = Enum.RenderFidelity.Performance end)
                        end
                    elseif isVeryLow then
                        if inst:IsA("Decal") or inst:IsA("Texture") then
                            if not o.textures[inst] then o.textures[inst] = { Transparency = inst.Transparency } end
                            inst.Transparency = 1
                        elseif inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Beam") or inst:IsA("Smoke") or inst:IsA("Fire") then
                            if not o.textures[inst] then o.textures[inst] = { Enabled = inst.Enabled } end
                            inst.Enabled = false
                        end
                    elseif o.textures[inst] then
                        for k, v in pairs(o.textures[inst]) do pcall(function() inst[k] = v end) end
                    end
                end
            end
        end)
    end
    App.RestoreBoostFPS = function() ApplyBoostFPS("Default") end

    Section(P, "ปั้มยา Auto"); Toggle(P, { key = "AutoMed", title = "ปั้มยาออโต้", desc = "ใช้ยาเมื่อ HP ต่ำ", callback = function(v) EX.flags.AutoMed = v end }); Slider(P, { key = "MedKeep", title = "เหลือยาไว้", desc = "ชิ้น", min = 0, max = 20, step = 1, callback = function(v) EX.flags.Keep = v end }); Slider(P, { key = "HealAt", title = "ใช้ยาเมื่อ HP <=", desc = "เกณฑ์เลือด", min = 10, max = 95, step = 1, callback = function(v) EX.flags.HealAt = v end }); Slider(P, { key = "MedDelay", title = "หน่วงใช้ยา", desc = "วินาที", min = 1, max = 10, step = 0.1, suffix = " s", callback = function(v) EX.flags.MedDelay = v end }); InfoLabel(P, "คูลดาวน์ยาของเกม = 4 วิ + grace 0.5")
    Section(P, "ลดดีด / ลดกระจาย"); Toggle(P, { key = "Recoil", title = "ลดดีด", desc = "ชดเชยแรงดีด", badge = "risk", callback = function(v) EX.flags.Recoil = v end }); Slider(P, { key = "RecoilStrength", title = "แรงชดเชยดีด %", desc = "0 - 100%", min = 0, max = 100, step = 5, suffix = "%", callback = function(v) EX.flags.RecoilStrength = v end }); Toggle(P, { key = "Spread", title = "ลดกระจาย", desc = "ลด spread ใน payload", badge = "risk", callback = function(v) EX.flags.Spread = v end }); Slider(P, { key = "SpreadStrength", title = "ลดกระจาย %", desc = "0 - 100%", min = 0, max = 100, step = 5, suffix = "%", callback = function(v) EX.flags.SpreadStrength = v end })
    Section(P, "ดูดของไว"); Toggle(P, { key = "FastPick", title = "ดูดของไว", desc = "ดึงของในระยะ", badge = "risk", callback = function(v) EX.flags.FastPick = v; if v then EnsurePickupModules() end end }); Slider(P, { key = "PickRange", title = "ระยะดูด", desc = "studs", min = 5, max = 200, step = 5, suffix = " s", callback = function(v) EX.flags.PickRange = v end }); Slider(P, { key = "PickSpeed", title = "ความเร็ว", desc = "วิ/รอบ", min = 0.05, max = 1, step = 0.01, suffix = " s", callback = function(v) EX.flags.PickSpeed = v end })
    Section(P, "ปรับภาพเพิ่ม FPS (BoostFPS)"); Dropdown(P, { key = "BoostFPS", title = "ระดับกราฟิก (BoostFPS)", desc = "VeryLow / Low / Default (ค่าเริ่มต้น)", options = { "Default", "Low", "VeryLow" }, callback = function(opt) ApplyBoostFPS(opt) end })
end

do
    local P = MakePage("Farm", "Farm", "กระสุนดูดหัวซอมบี้ / บอส • ESP แยกสี"); AddSearchBar(P, "ค้นหา Farm...")
    Section(P, "กระสุนดูดหัว ซอมบี้ & บอส")
    Toggle(P, { key = "FarmZombieSilent", title = "ซอมบี้ Headshot", desc = "ในระยะ FOV", badge = "risk", check = function() return App.SilentHookSuccess == true end })
    Toggle(P, { key = "FarmBossSilent", title = "บอส Headshot", desc = "ในระยะ FOV", badge = "risk", check = function() return App.SilentHookSuccess == true end })
    Slider(P, { key = "FarmFOV", title = "Farm FOV", desc = "20 - 400 px", min = 20, max = 400, step = 10, suffix = " px" })
    Slider(P, { key = "FarmMaxDist", title = "ระยะสูงสุด", desc = "เมตร", min = 50, max = 2500, step = 50, suffix = " m" })
    Section(P, "ESP ซอมบี้ & บอส")
    Toggle(P, { key = "ESPZombies", title = "เปิด ESP ซอมบี้/บอส", desc = "แสดงป้ายศัตรู", badge = "safe", check = function() return App.EspGui ~= nil end })
    Slider(P, { key = "ZombieDist", title = "ระยะ ESP", desc = "เมตร", min = 50, max = 2500, step = 50, suffix = " m" })
    ColorPicker(P, { key = "ZombieColor", title = "สีซอมบี้", desc = "เลือกสี" }); ColorPicker(P, { key = "BossColor", title = "สีบอส", desc = "เลือกสี" })
    Toggle(P, { key = "ESPZombieName", title = "แสดงชื่อ", desc = "[ZOMBIE]/[BOSS]", check = function() return Config.ESPZombies == true end })
    Toggle(P, { key = "ESPZombieHealth", title = "แสดงเลือด", desc = "แถบ HP", check = function() return Config.ESPZombies == true end })
    Toggle(P, { key = "ESPZombieDist", title = "แสดงระยะ", desc = "เมตร", check = function() return Config.ESPZombies == true end })
end

do
    local P = MakePage("Settings", "ตั้งค่า", "กด End เพื่อซ่อนจอฉุกเฉิน")
    Section(P, "ระบบ")
    Keybind(P, { key = "ToggleKey", default = "Insert", title = "ปุ่มเปิด/ปิดเมนู", desc = "Esc ยกเลิก • End ซ่อนทั้งหมด" })
    Toggle(P, { key = "SoundEnabled", title = "เสียงสวิตช์", desc = "เปิด/ปิดเสียง" })
    Toggle(P, { key = "StatsVisible", title = "แสดง FPS / MS", desc = "ลากย้ายได้", callback = function(v) App.StatsGui.Enabled = (not Guard.PanicActive) and v end, check = function() return App.StatsGui ~= nil and App.StatsGui.Enabled == true end })
    Slider(P, { key = "UIScalePercent", title = "ขนาดหน้าต่าง", desc = "60 - 120%", min = 60, max = 120, step = 5, suffix = "%", callback = function() ApplyScale(true) end })
    Section(P, "Config & ความปลอดภัย")
    local cfgCard = Panel(P, UDim2.new(1, 0, 0, 62))
    local ct = Text(cfgCard, "บันทึกอัตโนมัติ", 13, FNT.M, "Text"); ct.Position = UDim2.fromOffset(16, 11); ct.Size = UDim2.new(1, -140, 0, 20)
    local cd = Text(cfgCard, writefile and CONFIG_FILE or "ไม่รองรับไฟล์", 10, FNT.R, "Muted"); cd.Position = UDim2.fromOffset(16, 33); cd.Size = UDim2.new(1, -140, 0, 18)
    local cp = StatusPill(cfgCard, 108); cp.AnchorPoint = Vector2.new(1, 0.5); cp.Position = UDim2.new(1, -14, 0.5, 0)
    local resetRow = Panel(P, UDim2.new(1, 0, 0, 50), "TextButton"); HoverRow(resetRow)
    local rl = Text(resetRow, "รีเซ็ตการตั้งค่าทั้งหมด", 12, FNT.M, "Sub"); rl.Position = UDim2.fromOffset(16, 0); rl.Size = UDim2.new(1, -32, 1, 0)
    local resetArmed = false
    resetRow.MouseButton1Click:Connect(function()
        if not resetArmed then resetArmed = true; rl.Text = "กดอีกครั้งเพื่อยืนยันการรีเซ็ต"; rl.TextColor3 = Theme.Accent2; task.delay(3, function() if resetArmed and rl.Parent then resetArmed = false; rl.Text = "รีเซ็ตการตั้งค่าทั้งหมด"; rl.TextColor3 = Theme.Sub end end); return end
        resetArmed = false; rl.Text = "รีเซ็ตการตั้งค่าทั้งหมด"; rl.TextColor3 = Theme.Sub
        for k, v in pairs(Defaults) do Config[k] = v end; App.MobileLocked = false; App.Collapsed = {}
        for _, secs in pairs(App.SectionsByPage) do for _, sec in ipairs(secs) do sec.collapsed = false; sec.refresh(true) end end
        for _, fn in ipairs(App.Refreshers) do pcall(fn) end
        lastFovRadius = Config.AimFOV; App.FovCircle.Size = UDim2.fromOffset(Config.AimFOV * 2, Config.AimFOV * 2); App.FovStroke.Color = HexToColor3(Config.FOVColor, Theme.Accent)
        RebuildCrosshair(); App.MobileBtn.Position = UDim2.fromScale(Config.MobileBtnX, Config.MobileBtnY); RefreshMobileBtnVisual()
        Tween(App.Main, 0.25, { Position = UDim2.fromScale(Config.WindowX, Config.WindowY) }, Enum.EasingStyle.Quint); ApplyScale(true)
        if App.FloatApplyPosition then App.FloatApplyPosition() end
        App.StatsBox.Position = UDim2.fromScale(Config.StatsX, Config.StatsY); App.StatsGui.Enabled = (not Guard.PanicActive) and Config.StatsVisible
        SelectTab(Config.LastTab); SaveConfig(true); Toast("รีเซ็ตการตั้งค่าแล้ว")
    end)
    local destroyRow = Panel(P, UDim2.new(1, 0, 0, 54), "TextButton"); HoverRow(destroyRow)
    local ds = destroyRow:FindFirstChildOfClass("UIStroke"); if ds then ds.Color = RGB(235,75,90); ds.Transparency = 0.55 end
    local dt = Text(destroyRow, "ทำลายสคริปต์ทั้งหมด (Unload Script)", 13, FNT.B, RGB(245,95,110)); dt.Position = UDim2.fromOffset(18, 9); dt.Size = UDim2.new(1, -110, 0, 18)
    local dd = Text(destroyRow, "หยุดการทำงานทั้งหมดทันที", 11, FNT.R, "Muted"); dd.Position = UDim2.fromOffset(18, 28); dd.Size = UDim2.new(1, -110, 0, 16)
    local db = New("TextLabel", { Size = UDim2.fromOffset(74, 24), Position = UDim2.new(1, -90, 0.5, -12), BackgroundColor3 = RGB(235,75,90), BackgroundTransparency = 0.85, Text = "DESTROY", TextColor3 = RGB(255,115,125), Font = FNT.B, TextSize = 10, BorderSizePixel = 0 }, destroyRow); Corner(db, 7); Stroke(db, RGB(235,75,90), 1, 0.45)
    local destroyArmed = false
    destroyRow.MouseButton1Click:Connect(function()
        if not destroyArmed then destroyArmed = true; PlayToggleSound(false); dt.Text = "กดอีกครั้งเพื่อยืนยันการทำลายสคริปต์!"; db.Text = "CONFIRM"; db.BackgroundTransparency = 0.2; db.TextColor3 = Color3.new(1,1,1); task.delay(3, function() if destroyArmed and destroyRow.Parent then destroyArmed = false; dt.Text = "ทำลายสคริปต์ทั้งหมด (Unload Script)"; db.Text = "DESTROY"; db.BackgroundTransparency = 0.85; db.TextColor3 = RGB(255,115,125) end end); return end
        UnloadScript()
    end)
end

CatGroup("เมนูหลัก"); Category("หน้าหลัก", "Home", "grid"); Category("Aimbot", "Aimbot", "target"); Category("PVP", "PVP", "target"); Category("ESP", "Functions", "sliders"); Category("Farm", "Farm", "bolt"); Category("ฟังก์ชันเสริม", "Extra", "plusbox")
CatGroup("ระบบ"); Category("ตั้งค่า", "Settings", "ring")

do
    App.ToggleGui = New("ScreenGui", { Name = "ZYROX_SHOP_Floating", ResetOnSpawn = false, DisplayOrder = 999999, IgnoreGuiInset = true }, GetHiddenGuiParent())
    App.Float = New("Frame", { Size = UDim2.fromOffset(50, 50), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(Config.FloatX, Config.FloatY), BackgroundTransparency = 1, Active = true }, App.ToggleGui)
    local ZS = New("ImageButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Bg, Image = LOGO_ASSET_ID, ScaleType = Enum.ScaleType.Crop, BorderSizePixel = 0, AutoButtonColor = false, Active = true }, App.Float); Corner(ZS, 14)
    New("UIGradient", { Rotation = 45, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.Accent), ColorSequenceKeypoint.new(0.5, Theme.Accent2), ColorSequenceKeypoint.new(1, Theme.AccentDeep) }) }, Stroke(ZS, Color3.new(1,1,1), 2, 0.05))
    App.FloatApplyPosition = function() App.Float.Position = UDim2.fromScale(Config.FloatX, Config.FloatY) end
    MakeDraggable(ZS, App.Float, "FloatX", "FloatY", function() if not Guard.PanicActive then SetWindow(not Config.WindowVisible) end end)
end

local function SetPanicHide(active)
    Guard.PanicActive = active
    if active then
        App.CurrentTarget = nil; App.LockedTarget = nil; ReleaseAutoFire(0, 0)
        for _, g in ipairs({ App.Screen, App.ToggleGui, App.StatsGui, App.EspGui, App.FovGui, App.CrosshairGui, App.MobileGui }) do if g then pcall(function() g.Enabled = false end) end end
    else
        if App.Screen then App.Screen.Enabled = true end; if App.ToggleGui then App.ToggleGui.Enabled = true end; if App.EspGui then App.EspGui.Enabled = true end
        if App.StatsGui then App.StatsGui.Enabled = Config.StatsVisible == true end
        RebuildCrosshair(); RefreshMobileBtnVisual(); Toast("คืนค่าหน้าจอและฟังก์ชันแล้ว")
    end
end

Track(UIS.InputBegan:Connect(function(input, gp)
    if gp or App.Destroyed or App.BindingKey or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
    if input.KeyCode == Guard.PanicKey then SetPanicHide(not Guard.PanicActive); return end
    if Guard.PanicActive then return end
    if input.KeyCode == (Enum.KeyCode[Config.ToggleKey] or Enum.KeyCode.Insert) then SetWindow(not Config.WindowVisible) end
end))

SelectTab("Home")
App.StatsGui.Enabled = Config.StatsVisible
App.Metrics.ping = GetPing()
RefreshStats()
RefreshHome()
if Config.WindowVisible then PlayOpen() else App.Main.Visible = false end
if not LoadedFromFile then SaveConfig(true) end
print("[ZYROX SHOP] Loaded (register-safe & type-safe)" .. (LoadedFromFile and " (Config loaded)" or " (new Config)"))
