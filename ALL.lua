-- ZYROX | ALL Roblox — ล็อคหัว + วง FOV + ESP (เมนูภาษาไทย ธีม ZYROX)
if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local MarketplaceService = game:GetService("MarketplaceService")
local Workspace = workspace
local LocalPlayer = Players.LocalPlayer
local environment = getgenv and getgenv() or _G

--- 1. ระบบสุ่มชื่อและลายเซ็นใหม่ทุกครั้งที่รัน (ไม่ทิ้งคำว่า ZYROX / QQQ / TwoK ในหน่วยความจำ)
local function generateSessionId(prefix)
    local rng = Random.new(os.clock() * 100000 + math.random(1, 999999))
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local buf = table.create(12)
    for i = 1, 12 do
        local idx = rng:NextInteger(1, #chars)
        buf[i] = chars:sub(idx, idx)
    end
    return (prefix or "CorePackages_") .. table.concat(buf)
end

-- ล้างสคริปต์รอบเก่าโดยอ้างอิงจากคีย์ที่ผูกกับ PlaceId (ไม่ใช้ชื่อตายตัว)
local SESSION_SLOT = "_rbx_ui_slot_" .. tostring(game.PlaceId)
local ESP_SLOT = "_rbx_esp_slot_" .. tostring(game.PlaceId)

if type(environment[SESSION_SLOT]) == "function" then
    pcall(environment[SESSION_SLOT])
end

-- ประกอบชื่อแบรนด์ตอนรัน (เลี่ยงการเขียนคำว่า ZYROX ตรง ๆ ในโค้ด)
local function buildBrand(bytes)
    local out = table.create(#bytes)
    for i = 1, #bytes do
        out[i] = string.char(bytes[i] - 5)
    end
    return table.concat(out)
end

local RANDOM_FOLDER = generateSessionId("Cache_")
local RANDOM_LOGO = generateSessionId("tex_") .. ".dat"

-- ประกาศตาราง Hub ไว้ด้านบนสุดเป็นตัวแปร Local (ไม่ฝากไว้ใน getgenv)
local Hub = {
    Running = true,
    Flags = {},
    Conns = {},
    ESP = {},
    NpcESP = {},
    Drawings = {},
    ManagedGuis = {},
}

-- 2. ระบบป้องกันการตรวจจับ, ตัดแรงดีด และ Spoof ค่าความเร็ว
pcall(function()
    local isCaller = checkcaller or function() return false end

    -- ปิดการส่ง Error Log ของสคริปต์ไปยังระบบตรวจจับ
    pcall(function()
        local ScriptContext = game:GetService("ScriptContext")
        if type(getconnections) == "function" then
            for _, conn in ipairs(getconnections(ScriptContext.Error)) do
                pcall(function() conn:Disable() end)
            end
        end
    end)

    -- Hook __namecall: กันเตะ (Kick), ตัดแรงดีด (WarZRecoilKick), บล็อก Remote รายงาน
    if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
        local BLOCKED_REMOTES = {
            "log", "report", "anticheat", "ac_", "detect", "ban", "kick", "flag", "telemetry", "security", "cheat", "exploit"
        }
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
            local method = getnamecallmethod()

            -- กันคำสั่ง LocalPlayer:Kick() ฝั่ง Client
            if not isCaller() and self == LocalPlayer and (method == "Kick" or method == "kick") then
                if not Hub or not Hub.Flags or Hub.Flags.AntiDetect ~= false then
                    return nil
                end
            end

            -- ตัดแรงดีดปืน WarZRecoilKick และ Attribute ที่เกี่ยวกับ Recoil
            if method == "SetAttribute" and not isCaller() and Hub and Hub.Flags and Hub.Flags.NoRecoil then
                local args = table.pack(...)
                if args.n >= 2 and type(args[1]) == "string" then
                    local attrName = args[1]:lower()
                    if attrName:find("recoil", 1, true) or attrName:find("kick", 1, true) then
                        local v = args[2]
                        local scale = Hub.Flags.RecoilScale or 0
                        if typeof(v) == "Vector2" or typeof(v) == "Vector3" or type(v) == "number" then
                            args[2] = v * scale
                            return oldNamecall(self, table.unpack(args, 1, args.n))
                        end
                    end
                end
            end

            -- บล็อก Remote ส่งข้อมูลตรวจจับ
            if not isCaller() and (method == "FireServer" or method == "InvokeServer") and typeof(self) == "Instance" then
                local rName = self.Name:lower()
                for _, word in ipairs(BLOCKED_REMOTES) do
                    if rName:find(word, 1, true) then
                        return nil
                    end
                end
            end

            return oldNamecall(self, ...)
        end)
    end

    -- Hook __index & __newindex: หลอกสคริปต์ของเกมว่า WalkSpeed / JumpPower ยังเป็นค่ามาตรฐานเสมอ
    if type(hookmetamethod) == "function" then
        local oldIndex
        oldIndex = hookmetamethod(game, "__index", function(self, key)
            if not isCaller() and type(key) == "string" and (key == "WalkSpeed" or key == "JumpPower") then
                if Hub and Hub.Flags and Hub.Flags.AntiDetect ~= false and typeof(self) == "Instance" then
                    if self.ClassName == "Humanoid" then
                        local char = LocalPlayer.Character
                        if char and self.Parent == char then
                            return key == "WalkSpeed" and 16 or 50
                        end
                    end
                end
            end
            return oldIndex(self, key)
        end)

        local oldNewIndex
        oldNewIndex = hookmetamethod(game, "__newindex", function(self, key, val)
            if not isCaller() and key == "WalkSpeed" then
                if Hub and Hub.Flags and Hub.Flags.AntiDetect ~= false and typeof(self) == "Instance" then
                    if self.ClassName == "Humanoid" then
                        local char = LocalPlayer.Character
                        if char and self.Parent == char and (Hub.Flags.WalkSpeed or 16) > 16 then
                            return
                        end
                    end
                end
            end
            return oldNewIndex(self, key, val)
        end)
    end
end)

local Config = {
    UiSource = "https://raw.githubusercontent.com/xDTaraZz/Roblox-Scripts/refs/heads/main/ui.lua",
    HubName = buildBrand({ 95, 94, 87, 84, 93, 37, 88, 77, 84, 85 }),
    SubTitle = "Aimbot & ESP",
    SaveFolder = RANDOM_FOLDER,
    MenuKey = Enum.KeyCode.LeftControl,
    UiScale = 0.85,
    LogoUrl = "https://media.discordapp.net/attachments/1568800731438518362/1585453294938103808/IMG_8593.png?ex=6b2db7f1&is=6b2c6671&hm=8eac6afee1b9c5b420e933de392d80244bf7c0eb7b49eea44d9dbb56cfa132b9&format=webp&quality=lossless&width=738&height=696",
    LogoFile = RANDOM_LOGO,
    InfoInterval = 1,
}

local function HttpGet(url)
    local ok, body = pcall(function() return game:HttpGet(url) end)
    if ok and type(body) == "string" then return body end
    local req = (syn and syn.request) or (http and http.request) or http_request or request
    if req then
        local sent, res = pcall(req, { Url = url, Method = "GET" })
        if sent and type(res) == "table" and tonumber(res.StatusCode) == 200 then return res.Body end
    end
    return nil
end

local function GetCustomLogoAsset()
    if type(getcustomasset) ~= "function" then return nil end
    if type(isfile) == "function" and isfile(Config.LogoFile) then
        local ok, asset = pcall(getcustomasset, Config.LogoFile)
        if ok and asset then return asset end
    end
    if Config.LogoUrl and Config.LogoUrl:find("^https?://") and type(writefile) == "function" then
        local imgData = HttpGet(Config.LogoUrl)
        if imgData and #imgData > 100 then
            pcall(writefile, Config.LogoFile, imgData)
            local ok, asset = pcall(getcustomasset, Config.LogoFile)
            if ok and asset then return asset end
        end
    end
    return nil
end

local function Notify(text)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", { Title = Config.HubName, Text = text, Duration = 8 })
    end)
end

local function LoadLibrary()
    local source = HttpGet(Config.UiSource)
    if not source then Notify("โหลดเมนูไม่สำเร็จ ตรวจสอบอินเทอร์เน็ต") return nil end
    local chunk, err = loadstring(source)
    if not chunk then Notify("โหลดเมนูไม่สำเร็จ: " .. tostring(err)) return nil end
    local ok, lib = pcall(chunk)
    if not ok or type(lib) ~= "table" then Notify("โหลดเมนูไม่สำเร็จ: " .. tostring(lib)) return nil end
    return lib
end

local function GuiRoots()
    local roots = {}
    local ok, hui = pcall(function() return gethui() end)
    if ok and typeof(hui) == "Instance" then table.insert(roots, hui) end
    pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if pg then table.insert(roots, pg) end
    return roots
end

local Library = LoadLibrary()
if not Library then return end
local T = function(en, th) return Library:T(en, th) end

-- ================================================================ เอนจิน

Hub.Flags = {
    Aimbot = false,
    AimMode = "กดค้าง",
    Button = "คลิกขวา",
    FOV = 160,
    Smooth = 0.45,
    MaxDist = 500,
    Part = "หัว",
    HeightOffset = 0.00,
    WallCheck = true,
    Prediction = true,
    BulletSpeed = 900,
    Sticky = true,
    ShowFOV = true,
    ESP = true,
    ESPBox = false,
    ESPName = true,
    ESPHealth = true,
    ESPDist = true,
    ESPMaxDist = 600,
    MobileMode = false,
    MobileTrigger = "แตะหน้าจอค้าง",
    CameraLerp = 0.25,
    GameMode = "ปกติ",
    TargetPlayers = true,
    TargetNPC = false,
    TargetBoss = false,
    IgnoreShield = false,
    TeamCheck = true,
    NpcESP = false,
    BossESP = false,
    NpcShowHP = false,
    NpcShowDist = false,
    NpcShowName = false,
    NpcMaxDist = 300,
    AutoAction = false,
    ActionThreshold = 30,
    AutoHealKey = "None",
    HealCooldown = 1.5,
    InfStamina = false,
    WalkSpeed = 16,
    Streamproof = true,
    AntiAFK = true,
    PanicState = false,
    NoRecoil = false,
    RecoilScale = 0.2,
    NoSpread = false,
    SpreadScale = 0.2,
    CatalogPatch = false,
    AntiDetect = true,
    Radar = false,
    RadarRange = 300,
    RadarSize = 150,
    RadarPlayers = true,
    RadarNpc = false,
}

local aimKey = Enum.KeyCode.E
local aimToggled = false
local acc = Vector2.zero
local stickyTarget = nil
local isTouching = false

Hub.Conns[#Hub.Conns + 1] = UserInputService.TouchStarted:Connect(function(touch, gp)
    if not gp then
        isTouching = true
    end
end)

Hub.Conns[#Hub.Conns + 1] = UserInputService.TouchEnded:Connect(function()
    isTouching = false
end)

local moveMouse = (type(mousemoverel) == "function") and mousemoverel or function() end

local PART_MAP = { ["หัว"] = "Bip01_Head", ["คอ"] = "Bip01_Neck", ["อก"] = "Bip01_Spine2" }

local BUTTON_OPTIONS = { "คลิกซ้าย", "คลิกขวา", "ปุ่มกลาง (สกรอลล์)", "ปุ่มข้างเมาส์ 4", "ปุ่มข้างเมาส์ 5", "คีย์บอร์ด (ปุ่มที่ตั้ง)" }
local BUTTON_ENUM = {
    ["คลิกซ้าย"] = "MouseButton1",
    ["คลิกขวา"] = "MouseButton2",
    ["ปุ่มกลาง (สกรอลล์)"] = "MouseButton3",
    ["ปุ่มข้างเมาส์ 4"] = "MouseButton4",
    ["ปุ่มข้างเมาส์ 5"] = "MouseButton5",
}
local buttonEnum = nil
local function refreshButtonEnum()
    buttonEnum = nil
    local n = BUTTON_ENUM[Hub.Flags.Button]
    if not n then return end
    local ok, e = pcall(function() return Enum.UserInputType[n] end)
    if ok and e ~= nil then buttonEnum = e end
end
refreshButtonEnum()

local function buttonDown()
    if not buttonEnum then return false end
    local ok, res = pcall(function() return UserInputService:IsMouseButtonPressed(buttonEnum) end)
    return ok and res == true
end

local defaultFOV = 70
local function isZooming()
    local cam = Workspace.CurrentCamera
    if not cam then return false end
    if cam.FieldOfView >= 68 and cam.FieldOfView <= 120 then
        defaultFOV = cam.FieldOfView
    end
    return cam.FieldOfView < (defaultFOV - 4)
end

local function aimActive()
    if not Hub.Flags.Aimbot then return false end
    if Hub.Flags.MobileMode then
        if Hub.Flags.MobileTrigger == "เปิดตลอดเวลา" then return true end
        if Hub.Flags.MobileTrigger == "กดซูมเพื่อล็อค" then return isZooming() end
        return isTouching
    end
    local kb = typeof(aimKey) == "EnumItem" and aimKey.EnumType == Enum.KeyCode and UserInputService:IsKeyDown(aimKey) or false
    if Hub.Flags.AimMode == "กดสลับ" then return aimToggled or kb end
    if Hub.Flags.AimMode == "กดซูมเพื่อล็อค" then return isZooming() or kb end
    return (buttonEnum ~= nil and buttonDown()) or kb
end

-- ===== วง FOV (ใช้ ScreenGui + Scale 0.5 ให้ตรงกลางจอทั้งมือถือและคอม) =====
local useDrawing = false
pcall(function()
    local t = Drawing.new("Line")
    if t then useDrawing = true; t:Remove() end
end)
local function randomInternalName()
    local prefixes = { "CorePackages_", "RobloxGui_", "PlayerList_", "BubbleChat_", "RbxAnalytics_" }
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local out = prefixes[math.random(1, #prefixes)]
    for _ = 1, 10 do
        local idx = math.random(1, #chars)
        out = out .. chars:sub(idx, idx)
    end
    return out
end

do
    local sg = Instance.new("ScreenGui")
    sg.Name = randomInternalName()
    sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = true
    sg.Parent = (gethui and gethui()) or game:GetService("CoreGui")

    local f = Instance.new("Frame")
    f.BackgroundTransparency = 1
    f.AnchorPoint = Vector2.new(0.5, 0.5)
    f.Position = UDim2.fromScale(0.5, 0.5)
    f.Size = UDim2.fromOffset(Hub.Flags.FOV * 2, Hub.Flags.FOV * 2)
    f.Visible = false

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = f

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1.5
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Transparency = 0.1
    stroke.Parent = f

    f.Parent = sg
    Hub.Drawings.fovGui = sg
    Hub.Drawings.fovFrame = f
end

-- ===== ESP =====
-- ล้าง ESP เก่าที่อาจค้างจากการรันรอบก่อนหน้า
if environment.ZYROX_ESP_CLEANUP then
    pcall(environment.ZYROX_ESP_CLEANUP)
end

local espFolder = Instance.new("Folder")
espFolder.Name = randomInternalName()
espFolder.Parent = (gethui and gethui()) or game:GetService("CoreGui")

local espBoxGui = Instance.new("ScreenGui")
espBoxGui.Name = randomInternalName()
espBoxGui.ResetOnSpawn = false
espBoxGui.IgnoreGuiInset = true
espBoxGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

environment.ZYROX_ESP_CLEANUP = function()
    pcall(function() espFolder:Destroy() end)
    pcall(function() espBoxGui:Destroy() end)
end

local function buildESP(player, displayName)
    local data = {}
    local hl = Instance.new("Highlight")
    hl.Name = randomInternalName()
    hl.FillColor = Color3.fromRGB(255, 70, 70)
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.FillTransparency = 0.72
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Enabled = false
    hl.Parent = espFolder
    data.hl = hl

    local bb = Instance.new("BillboardGui")
    bb.Name = randomInternalName()
    bb.Size = UDim2.fromOffset(110, 28)
    bb.StudsOffset = Vector3.new(0, 2.6, 0)
    bb.AlwaysOnTop = true
    bb.MaxDistance = 2500
    bb.Enabled = false
    bb.Parent = espFolder
    data.bb = bb

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Size = UDim2.new(1, 0, 0, 12)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 10
    nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLbl.TextStrokeTransparency = 0.00
    nameLbl.Text = displayName
    nameLbl.Parent = bb
    data.nameLbl = nameLbl

    local distLbl = Instance.new("TextLabel")
    distLbl.Size = UDim2.new(1, 0, 0, 10)
    distLbl.Position = UDim2.new(0, 0, 0, 12)
    distLbl.BackgroundTransparency = 1
    distLbl.Font = Enum.Font.GothamMedium
    distLbl.TextSize = 9
    distLbl.TextColor3 = Color3.fromRGB(205, 205, 205)
    distLbl.TextStrokeTransparency = 0.4
    distLbl.Text = ""
    distLbl.Parent = bb
    data.distLbl = distLbl

    local hpBack = Instance.new("Frame")
    hpBack.Size = UDim2.new(0, 56, 0, 3)
    hpBack.Position = UDim2.new(0.5, -28, 0, 23)
    hpBack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    hpBack.BorderSizePixel = 0
    hpBack.Parent = bb
    data.hpBack = hpBack

    local hpFill = Instance.new("Frame")
    hpFill.Size = UDim2.new(1, 0, 1, 0)
    hpFill.BackgroundColor3 = Color3.fromRGB(80, 220, 90)
    hpFill.BorderSizePixel = 0
    hpFill.Parent = hpBack
    data.hpFill = hpFill

    local boxFrame = Instance.new("Frame")
    boxFrame.BackgroundTransparency = 1
    boxFrame.BorderSizePixel = 0
    boxFrame.Visible = false
    boxFrame.Parent = espBoxGui

    local boxStroke = Instance.new("UIStroke")
    boxStroke.Thickness = 1.5
    boxStroke.Color = Color3.fromRGB(255, 255, 255)
    boxStroke.Transparency = 0
    boxStroke.Parent = boxFrame

    data.boxFrame = boxFrame

    return data
end

local function hideLines(data)
    if data and data.lines then
        for _, l in ipairs(data.lines) do pcall(function() l.Visible = false end) end
    end
end

local function updateESP()
    -- ซ่อนกล่องทั้งหมดก่อนเริ่มอัปเดตเฟรมใหม่ กันกล่องค้างเวลาผู้เล่นตาย/ออกเกม/ปิด ESP
    for p, d in pairs(Hub.ESP) do
        if d.boxFrame then d.boxFrame.Visible = false end
        if not p or not p.Parent then
            pcall(function() d.hl:Destroy() end)
            pcall(function() d.bb:Destroy() end)
            if d.boxFrame then pcall(function() d.boxFrame:Destroy() end) end
            Hub.ESP[p] = nil
        end
    end

    local cam = Workspace.CurrentCamera
    if not cam then return end
    local espOn = Hub.Flags.ESP

    -- เตรียมตัวกรอง Raycast สำหรับเช็กกำแพงใน ESP
    local espRayParams = RaycastParams.new()
    espRayParams.FilterType = Enum.RaycastFilterType.Exclude
    espRayParams.IgnoreWater = true
    local espExclude = {}
    if LocalPlayer.Character then table.insert(espExclude, LocalPlayer.Character) end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            table.insert(espExclude, p.Character)
        end
    end
    for _, item in ipairs(Hub.NpcTargets or {}) do
        local obj = item.model or item.part
        if obj then table.insert(espExclude, obj) end
    end
    espRayParams.FilterDescendantsInstances = espExclude

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local data = Hub.ESP[player]
            local alive = char ~= nil and hum ~= nil and hum.Health > 0

            if alive and espOn then
                if not data then
                    data = buildESP(player, player.DisplayName)
                    Hub.ESP[player] = data
                end
                local head = char:FindFirstChild("Head")
                local hrp = char:FindFirstChild("HumanoidRootPart")
                local targetCheckPart = head or hrp
                local dist = hrp and (hrp.Position - cam.CFrame.Position).Magnitude or 9999
                local near = dist <= Hub.Flags.ESPMaxDist

                -- เช็กว่ามีกำแพงบังระหว่างกล้องกับผู้เล่นคนนี้หรือไม่
                local isVisible = false
                if near and targetCheckPart then
                    local rayResult = Workspace:Raycast(cam.CFrame.Position, targetCheckPart.Position - cam.CFrame.Position, espRayParams)
                    isVisible = (rayResult == nil)
                end

                -- ตั้งค่าสีแยกตามสถานะ: โล่ง (สีแดงสด/กรอบขาว) vs หลังกำแพง (สีส้ม/กรอบส้ม)
                local fillColor = isVisible and Color3.fromRGB(255, 55, 55) or Color3.fromRGB(255, 165, 0)
                local outlineColor = isVisible and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(255, 200, 80)
                local nameColor = isVisible and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(255, 210, 120)

                data.hl.FillColor = fillColor
                data.hl.OutlineColor = outlineColor
                data.hl.FillTransparency = isVisible and 0.65 or 0.78
                data.nameLbl.TextColor3 = nameColor

                data.hl.Adornee = char
                data.hl.Enabled = near
                data.bb.Adornee = head
                data.bb.Enabled = near and (Hub.Flags.ESPName or Hub.Flags.ESPHealth or Hub.Flags.ESPDist)
                data.nameLbl.Visible = Hub.Flags.ESPName
                data.distLbl.Visible = Hub.Flags.ESPDist
                data.hpBack.Visible = Hub.Flags.ESPHealth
                data.distLbl.Text = string.format("%d ม.", math.floor(dist))

                local ratio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                data.hpFill.Size = UDim2.new(ratio, 0, 1, 0)
                data.hpFill.BackgroundColor3 = Color3.fromRGB(math.floor(255 - 175 * ratio), math.floor(60 + 160 * ratio), 90)

                if data.boxFrame then
                    local stroke = data.boxFrame:FindFirstChildOfClass("UIStroke")
                    if stroke then
                        stroke.Color = outlineColor
                    end

                    local isRealChar = (head ~= nil and hrp ~= nil and char:IsDescendantOf(Workspace))
                    if near and Hub.Flags.ESPBox and isRealChar and hrp.Position.Y > -500 then
                        local topV, onTop = cam:WorldToViewportPoint(head.Position + Vector3.new(0, 0.75, 0))
                        local botV, onBot = cam:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3.0, 0))
                        local vp = cam.ViewportSize
                        if topV.Z > 0 and botV.Z > 0 and onTop and onBot and vp.X > 0 and vp.Y > 0 then
                            local topY = math.min(topV.Y, botV.Y)
                            local botY = math.max(topV.Y, botV.Y)
                            local h = botY - topY
                            if h >= 12 and h <= vp.Y * 0.9 then
                                local w = h * 0.55
                                local cx = (topV.X + botV.X) * 0.5
                                data.boxFrame.Position = UDim2.fromScale((cx - w * 0.5) / vp.X, topY / vp.Y)
                                data.boxFrame.Size = UDim2.fromScale(w / vp.X, h / vp.Y)
                                data.boxFrame.Visible = true
                            else
                                data.boxFrame.Visible = false
                            end
                        else
                            data.boxFrame.Visible = false
                        end
                    else
                        data.boxFrame.Visible = false
                    end
                end
            elseif data then
                data.hl.Enabled = false
                data.bb.Enabled = false
                if data.boxFrame then data.boxFrame.Visible = false end
            end
        end
    end
    -- วาดป้ายข้อมูลสำหรับ NPC และ บอส
    local activeNpcs = {}
    if Hub.Flags.NpcESP or Hub.Flags.BossESP or (Hub.Flags.Radar and Hub.Flags.RadarNpc) then
        for _, item in ipairs(Hub.NpcTargets or {}) do
            local targetObj = item.model or item.part
            local showThis = (item.boss and Hub.Flags.BossESP) or (not item.boss and Hub.Flags.NpcESP)
            if targetObj and targetObj.Parent and showThis then
                local root, head, hum, displayName
                if item.model then
                    hum = item.model:FindFirstChildOfClass("Humanoid")
                    head = item.model:FindFirstChild("Head")
                    root = item.model:FindFirstChild("HumanoidRootPart") or head or item.model.PrimaryPart or item.model:FindFirstChildWhichIsA("BasePart")
                    displayName = item.model.Name
                else
                    root = item.part
                    displayName = item.part.Name
                end

                local alive = (hum == nil) or (hum.Health > 0)
                if alive and root then
                    local dist = (root.Position - cam.CFrame.Position).Magnitude
                    if dist <= Hub.Flags.NpcMaxDist then
                        activeNpcs[targetObj] = true
                        local data = Hub.NpcESP[targetObj]
                        if not data then
                            data = buildESP(targetObj, displayName)
                            Hub.NpcESP[targetObj] = data
                        end
                        -- แยกสไตล์ บอส (เด่นชัด สีทอง/แดง ขนาดใหญ่กว่า) vs ซอมบี้ทั่วไป (สีเขียว ขนาดเล็ก)
                        if item.boss then
                            data.hl.FillColor = Color3.fromRGB(255, 45, 45)
                            data.hl.OutlineColor = Color3.fromRGB(255, 215, 0)
                            data.hl.FillTransparency = 0.55
                            data.bb.Size = UDim2.fromOffset(145, 34)
                            data.nameLbl.Size = UDim2.new(1, 0, 0, 14)
                            data.nameLbl.TextSize = 12
                            data.nameLbl.TextColor3 = Color3.fromRGB(255, 215, 0)
                            data.distLbl.Position = UDim2.new(0, 0, 0, 14)
                            data.distLbl.TextSize = 10
                            data.hpBack.Size = UDim2.new(0, 74, 0, 4)
                            data.hpBack.Position = UDim2.new(0.5, -37, 0, 26)
                        else
                            data.hl.FillColor = Color3.fromRGB(60, 220, 100)
                            data.hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                            data.hl.FillTransparency = 0.78
                            data.bb.Size = UDim2.fromOffset(110, 28)
                            data.nameLbl.Size = UDim2.new(1, 0, 0, 12)
                            data.nameLbl.TextSize = 10
                            data.nameLbl.TextColor3 = Color3.fromRGB(140, 255, 160)
                            data.distLbl.Position = UDim2.new(0, 0, 0, 12)
                            data.distLbl.TextSize = 9
                            data.hpBack.Size = UDim2.new(0, 56, 0, 3)
                            data.hpBack.Position = UDim2.new(0.5, -28, 0, 23)
                        end

                        data.hl.Adornee = targetObj
                        data.hl.Enabled = true
                        data.bb.Adornee = head or root
                        data.bb.Enabled = (Hub.Flags.NpcShowName or Hub.Flags.NpcShowHP or Hub.Flags.NpcShowDist)

                        data.nameLbl.Visible = Hub.Flags.NpcShowName
                        data.nameLbl.Text = item.boss and ("★ [BOSS] " .. displayName) or displayName

                        if hum then
                            data.hpBack.Visible = Hub.Flags.NpcShowHP
                            local ratio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                            data.hpFill.Size = UDim2.new(ratio, 0, 1, 0)
                        else
                            data.hpBack.Visible = false
                        end
                    end
                end
            end
        end
    end

    -- ลบป้ายของตัวที่ตายหรืออยู่นอกระยะ
    for targetObj, data in pairs(Hub.NpcESP) do
        if not activeNpcs[targetObj] then
            pcall(function() data.hl:Destroy() end)
            pcall(function() data.bb:Destroy() end)
            Hub.NpcESP[targetObj] = nil
        end
    end
end

-- ===== เรด้ารอบตัว (2D Radar) =====
local radarGui, radarFrame
local radarDots = {}

do
    local sg = Instance.new("ScreenGui")
    sg.Name = randomInternalName()
    sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = true
    sg.Parent = (gethui and gethui()) or game:GetService("CoreGui")

    local frame = Instance.new("Frame")
    frame.Name = randomInternalName()
    frame.AnchorPoint = Vector2.new(0, 0)
    frame.Position = UDim2.new(0, 24, 0, 90)
    frame.Size = UDim2.fromOffset(Hub.Flags.RadarSize, Hub.Flags.RadarSize)
    frame.BackgroundColor3 = Color3.fromRGB(15, 18, 24)
    frame.BackgroundTransparency = 0.35
    frame.BorderSizePixel = 0
    frame.ClipsDescendants = true
    frame.Visible = false
    frame.Parent = sg

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = frame

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1.5
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Transparency = 0.35
    stroke.Parent = frame

    -- เส้นกากบาทบอกทิศ
    local hLine = Instance.new("Frame")
    hLine.Size = UDim2.new(1, 0, 0, 1)
    hLine.Position = UDim2.fromScale(0, 0.5)
    hLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    hLine.BackgroundTransparency = 0.82
    hLine.BorderSizePixel = 0
    hLine.Parent = frame

    local vLine = Instance.new("Frame")
    vLine.Size = UDim2.new(0, 1, 1, 0)
    vLine.Position = UDim2.fromScale(0.5, 0)
    vLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    vLine.BackgroundTransparency = 0.82
    vLine.BorderSizePixel = 0
    vLine.Parent = frame

    -- จุดตรงกลาง (ตัวเรา)
    local selfDot = Instance.new("Frame")
    selfDot.Size = UDim2.fromOffset(6, 6)
    selfDot.AnchorPoint = Vector2.new(0.5, 0.5)
    selfDot.Position = UDim2.fromScale(0.5, 0.5)
    selfDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    selfDot.BorderSizePixel = 0
    selfDot.ZIndex = 5
    selfDot.Parent = frame

    local selfCorner = Instance.new("UICorner")
    selfCorner.CornerRadius = UDim.new(1, 0)
    selfCorner.Parent = selfDot

    radarGui = sg
    radarFrame = frame
    Hub.Drawings.radarGui = sg
end

local function getRadarDot(key, color, sizePx)
    local dot = radarDots[key]
    if not dot or not dot.Parent then
        dot = Instance.new("Frame")
        dot.AnchorPoint = Vector2.new(0.5, 0.5)
        dot.BorderSizePixel = 0
        dot.ZIndex = 3
        dot.Parent = radarFrame

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(1, 0)
        c.Parent = dot

        radarDots[key] = dot
    end
    dot.Size = UDim2.fromOffset(sizePx, sizePx)
    dot.BackgroundColor3 = color
    return dot
end

local function updateRadar()
    if not radarFrame then return end
    if not Hub.Running or not Hub.Flags.Radar or Hub.Flags.PanicState then
        radarFrame.Visible = false
        return
    end

    local cam = Workspace.CurrentCamera
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not cam or not myRoot then
        radarFrame.Visible = false
        return
    end

    radarFrame.Visible = true
    radarFrame.Size = UDim2.fromOffset(Hub.Flags.RadarSize, Hub.Flags.RadarSize)

    -- คำนวณมุมหันหน้าของกล้องบนระนาบพื้น (XZ)
    local look = cam.CFrame.LookVector
    local yaw = math.atan2(-look.X, -look.Z)
    local cosYaw = math.cos(yaw)
    local sinYaw = math.sin(yaw)

    local myPos = myRoot.Position
    local maxRange = math.max(Hub.Flags.RadarRange, 10)
    local usedKeys = {}

    local function plotPoint(key, worldPos, color, sizePx)
        local dx = worldPos.X - myPos.X
        local dz = worldPos.Z - myPos.Z
        local dist2D = math.sqrt(dx * dx + dz * dz)
        if dist2D > maxRange then return end

        -- หมุนพิกัดให้สัมพันธ์กับทิศกล้อง (ด้านบนเรดาร์ = ด้านหน้ากล้อง)
        local rx = (dx * cosYaw - dz * sinYaw) / maxRange
        local rz = (dx * sinYaw + dz * cosYaw) / maxRange

        local nx = math.clamp(0.5 + rx * 0.46, 0.04, 0.96)
        local ny = math.clamp(0.5 + rz * 0.46, 0.04, 0.96)

        local dot = getRadarDot(key, color, sizePx)
        dot.Position = UDim2.fromScale(nx, ny)
        dot.Visible = true
        usedKeys[key] = true
    end

    -- 1. ผู้เล่นคนอื่น
    if Hub.Flags.RadarPlayers then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                local char = p.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if char and hum and hum.Health > 0 and hrp then
                    local sameTeam = Hub.Flags.TeamCheck and (LocalPlayer.Team ~= nil and p.Team == LocalPlayer.Team)
                    local color = sameTeam and Color3.fromRGB(80, 180, 255) or Color3.fromRGB(255, 65, 65)
                    plotPoint(p, hrp.Position, color, 6)
                end
            end
        end
    end

    -- 2. ซอมบี้และบอส
    if Hub.Flags.RadarNpc then
        for _, item in ipairs(Hub.NpcTargets or {}) do
            local obj = item.model or item.part
            if obj and obj.Parent then
                local root = item.model and (item.model:FindFirstChild("HumanoidRootPart") or item.model.PrimaryPart or item.model:FindFirstChildWhichIsA("BasePart")) or item.part
                local hum = item.model and item.model:FindFirstChildOfClass("Humanoid")
                if root and (hum == nil or hum.Health > 0) then
                    local color = item.boss and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(70, 230, 110)
                    local sizePx = item.boss and 8 or 4
                    plotPoint(obj, root.Position, color, sizePx)
                end
            end
        end
    end

    -- ซ่อนจุดที่ออกนอกระยะหรือตายแล้ว
    for k, dot in pairs(radarDots) do
        if not usedKeys[k] then
            if not k or not k.Parent then
                pcall(function() dot:Destroy() end)
                radarDots[k] = nil
            else
                dot.Visible = false
            end
        end
    end
end

-- ===== No Spread & ItemCatalog (WARZ 66Z) =====
local BallisticsMod, origSpread, origRotate, origGetSpread
local catalogSaved = {}

do
    local ok, mod = pcall(function()
        return require(game:GetService("ReplicatedStorage").WarZSession.Ballistics)
    end)
    if ok and type(mod) == "table" then
        BallisticsMod = mod
        origSpread = mod.spread
        origRotate = mod.rotateSpread
        origGetSpread = mod.getSpread

        if type(origSpread) == "function" then
            mod.spread = function(...)
                local v = origSpread(...)
                if Hub.Running and Hub.Flags.NoSpread then
                    local s = Hub.Flags.SpreadScale or 0
                    if typeof(v) == "Vector2" or typeof(v) == "Vector3" or type(v) == "number" then
                        return v * s
                    end
                end
                return v
            end
        end

        if type(origGetSpread) == "function" then
            mod.getSpread = function(...)
                local v = origGetSpread(...)
                if Hub.Running and Hub.Flags.NoSpread and type(v) == "number" then
                    return v * (Hub.Flags.SpreadScale or 0)
                end
                return v
            end
        end

        if type(origRotate) == "function" then
            mod.rotateSpread = function(dir, yaw, pitch, roll, ...)
                if Hub.Running and Hub.Flags.NoSpread then
                    local s = Hub.Flags.SpreadScale or 0
                    return origRotate(dir, (yaw or 0) * s, (pitch or 0) * s, (roll or 0) * s, ...)
                end
                return origRotate(dir, yaw, pitch, roll, ...)
            end
        end
    end
end

local function setCatalogPatch(on)
    Hub.Flags.CatalogPatch = on
    local ok, Catalog = pcall(function()
        return require(game:GetService("ReplicatedStorage").WarZSession.ItemCatalog)
    end)
    if not ok or type(Catalog) ~= "table" then return end

    if on then
        if #catalogSaved > 0 then return end
        local seen = {}
        local function walk(t, depth)
            if type(t) ~= "table" or depth > 6 or seen[t] then return end
            seen[t] = true
            for k, v in pairs(t) do
                if type(v) == "number" then
                    local lk = string.lower(tostring(k))
                    if lk:find("recoil", 1, true) or lk:find("spread", 1, true) or lk:find("bloom", 1, true) then
                        catalogSaved[#catalogSaved + 1] = { t = t, k = k, v = v }
                        t[k] = 0
                    end
                elseif type(v) == "table" then
                    walk(v, depth + 1)
                end
            end
        end
        walk(Catalog, 0)
    else
        for _, s in ipairs(catalogSaved) do
            pcall(function() s.t[s.k] = s.v end)
        end
        table.clear(catalogSaved)
    end
end

-- ===== เป้า =====
local function isShieldPart(part)
    if not part then return false end
    local n = part.Name:lower()
    if n:find("shield") or n:find("armor") or n:find("riot") or n:find("block") then
        return true
    end
    if part:GetAttribute("IsShield") == true then return true end
    return false
end

local function getTargetPart(targetObj)
    if not targetObj then return nil end
    if targetObj:IsA("BasePart") then
        if Hub.Flags.IgnoreShield and isShieldPart(targetObj) then return nil end
        return targetObj
    end

    local folder = targetObj:FindFirstChild("WarZDamageVolumes69")
    if folder then
        local p = folder:FindFirstChild(PART_MAP[Hub.Flags.Part] or "Bip01_Head")
        if p and (not Hub.Flags.IgnoreShield or not isShieldPart(p)) then
            return p
        end
    end

    local partName = (Hub.Flags.Part == "หัว" and "Head")
        or (Hub.Flags.Part == "คอ" and "UpperTorso")
        or "HumanoidRootPart"

    local p = targetObj:FindFirstChild(partName) or targetObj:FindFirstChild("Head") or targetObj:FindFirstChild("HumanoidRootPart") or targetObj.PrimaryPart
    if not p then
        for _, child in ipairs(targetObj:GetDescendants()) do
            if child:IsA("BasePart") and (not Hub.Flags.IgnoreShield or not isShieldPart(child)) then
                p = child
                break
            end
        end
    end

    if p and Hub.Flags.IgnoreShield and isShieldPart(p) then return nil end
    return p
end

local function isSameTeam(player)
    if not Hub.Flags.TeamCheck then return false end
    if LocalPlayer.Team ~= nil and player.Team ~= nil and LocalPlayer.Team == player.Team then
        return true
    end
    local mySquad = LocalPlayer:GetAttribute("SquadId") or LocalPlayer:GetAttribute("PartyId") or LocalPlayer:GetAttribute("ClanId")
    local theirSquad = player:GetAttribute("SquadId") or player:GetAttribute("PartyId") or player:GetAttribute("ClanId")
    if mySquad ~= nil and mySquad ~= "" and mySquad == theirSquad then
        return true
    end
    return false
end

local function findTarget(cam)
    local center = cam.ViewportSize * 0.5
    local fovR = Hub.Flags.FOV
    local camPos = cam.CFrame.Position

    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.IgnoreWater = true
    local exclude = {}
    if LocalPlayer.Character then table.insert(exclude, LocalPlayer.Character) end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then table.insert(exclude, p.Character) end
    end
    for _, item in ipairs(Hub.NpcTargets or {}) do
        local obj = item.model or item.part
        if obj then table.insert(exclude, obj) end
    end
    rp.FilterDescendantsInstances = exclude

    local candidates = {}

    -- 1. รวบรวมเป้าหมายฝั่งผู้เล่น (Players)
    if Hub.Flags.TargetPlayers then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and not isSameTeam(p) then
                local char = p.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if char and hum and hum.Health > 0 then
                    candidates[#candidates + 1] = { key = p, obj = char }
                end
            end
        end
    end

    -- 2. รวบรวมเป้าหมายฝั่งมอนสเตอร์และบอส (NPC / Bosses)
    if Hub.Flags.TargetNPC or Hub.Flags.TargetBoss then
        local sourceList = Hub.NpcTargets
        if not sourceList or #sourceList == 0 then
            local ok, fresh = pcall(collectNpcTargets)
            if ok then
                sourceList = fresh
                Hub.NpcTargets = fresh
            end
        end
        for _, item in ipairs(sourceList or {}) do
            local obj = item.model or item.part
            local allowed = (item.boss and Hub.Flags.TargetBoss) or (not item.boss and Hub.Flags.TargetNPC)
            if obj and obj.Parent and allowed then
                local hum = item.model and item.model:FindFirstChildOfClass("Humanoid")
                if hum == nil or hum.Health > 0 then
                    candidates[#candidates + 1] = { key = obj, obj = obj }
                end
            end
        end
    end

    local best, bestScore = nil, math.huge

    for _, cand in ipairs(candidates) do
        local part = getTargetPart(cand.obj)
        if part then
            local pos = part.Position + Vector3.new(0, Hub.Flags.HeightOffset, 0)
            local dist = (pos - camPos).Magnitude
            if dist <= Hub.Flags.MaxDist then
                                if Hub.Flags.Prediction then
                    local root = cand.obj:IsA("Model") and (cand.obj:FindFirstChild("HumanoidRootPart") or part) or part
                    local vel = part.AssemblyLinearVelocity
                    if vel.Magnitude < 0.05 and root then
                        vel = root.AssemblyLinearVelocity
                    end
                    local travelTime = dist / math.max(Hub.Flags.BulletSpeed, 1)
                    pos = pos + (vel * travelTime)
                end

                local sp, onScreen = cam:WorldToViewportPoint(pos)
                if onScreen and sp.Z > 0 then
                    local screenPos = Vector2.new(sp.X, sp.Y)
                    local err = (screenPos - center).Magnitude
                    local isCurrentSticky = (Hub.Flags.Sticky and stickyTarget == cand.key)
                    local effectiveFov = isCurrentSticky and (fovR * 1.35) or fovR

                    if err <= effectiveFov then
                        local ok = true
                        if Hub.Flags.WallCheck then
                            local res = Workspace:Raycast(camPos, pos - camPos, rp)
                            ok = (res == nil)
                        end
                        if ok then
                            local score = isCurrentSticky and (err - 1000000) or err
                            if score < bestScore then
                                bestScore = score
                                best = { player = cand.key, screen = screenPos, worldPos = pos, err = err }
                            end
                        end
                    end
                end
            end
        end
    end

    return best
end

local function consumeInt(v)
    if math.abs(v) < 1 then return 0 end
    local n = math.floor(math.abs(v))
    return if v > 0 then n else -n
end

local jitterSeed = 0
local lastAimTick = os.clock()

local function aimStep(cam, target)
    local now = os.clock()
    local dt = math.clamp(now - lastAimTick, 1 / 240, 1 / 20)
    lastAimTick = now

    local modeStr = tostring(Hub.Flags.GameMode or "ปกติ")
    local pullStrength = math.clamp(Hub.Flags.Smooth, 0.05, 1.0)
    if modeStr:find("โหมด 1", 1, true) then
        pullStrength = math.clamp(Hub.Flags.Smooth, 0.30, 0.50)
    elseif modeStr:find("โหมด 2", 1, true) then
        pullStrength = math.clamp(Hub.Flags.Smooth, 0.70, 1.00)
    end

    -- โหมดมือถือ: ใช้ Exponential Smoothing อิง deltaTime ให้นุ่มหนึบไม่ดีดแข็ง
    if Hub.Flags.MobileMode and target.worldPos then
        local camPos = cam.CFrame.Position
        local goalCFrame = CFrame.lookAt(camPos, target.worldPos)
        local rawSpeed = (Hub.Flags.GameMode == "ปกติ")
            and math.clamp(Hub.Flags.CameraLerp, 0.05, 1.0)
            or pullStrength

        -- แปลงค่า 0.05 - 1.0 เป็นความหนึบที่สมูท (ไม่วาบ 100% ในเฟรมเดียว)
        local stiffness = 6 + (rawSpeed * 22)
        local alpha = 1 - math.exp(-stiffness * dt)
        cam.CFrame = cam.CFrame:Lerp(goalCFrame, math.clamp(alpha, 0.04, 0.65))
        return
    end

    -- โหมดคอม: ดึงเข้าหัวนุ่มๆ และชะลอแรงกระชากเมื่อเข้าใกล้จุดกึ่งกลาง
    local center = cam.ViewportSize * 0.5
    local err = target.screen - center
    local distPx = err.Magnitude

    if distPx <= 0.8 then
        acc = Vector2.zero
        return
    end

    -- Soft Ease-In/Out: ยิ่งใกล้หัว ยิ่งประคองนุ่ม ไม่กระตุกแข็ง
    local baseRate = 5 + (pullStrength * 18)
    local nearFactor = math.clamp(distPx / 45, 0.45, 1.0)
    local alpha = 1 - math.exp(-(baseRate * nearFactor) * dt)
    local want = err * math.clamp(alpha, 0.05, 0.55)

    -- จำกัดความเร็วสูงสุดต่อเฟรมให้ดูเป็นธรรมชาติ
    local wm = want.Magnitude
    if wm > 65 then want = want.Unit * 65 end

    acc = acc + want
    local mx = consumeInt(acc.X)
    acc = Vector2.new(acc.X - mx, acc.Y)
    local my = consumeInt(acc.Y)
    acc = Vector2.new(acc.X, acc.Y - my)

    if mx ~= 0 or my ~= 0 then
        moveMouse(mx, my)
    end
end

Hub.Conns[#Hub.Conns + 1] = RunService.RenderStepped:Connect(function()
    if not Hub.Running then return end
    local cam = Workspace.CurrentCamera
    if not cam then return end

    local showFov = Hub.Flags.ShowFOV
    if Hub.Drawings.fovFrame then
        local f = Hub.Drawings.fovFrame
        f.Visible = showFov
        if showFov then
            f.Position = UDim2.fromScale(0.5, 0.5)
            f.Size = UDim2.fromOffset(Hub.Flags.FOV * 2, Hub.Flags.FOV * 2)
        end
    end

    if not aimActive() then
        acc = Vector2.zero
        stickyTarget = nil
        return
    end

    local target = findTarget(cam)
    if not target then
        acc = Vector2.zero
        stickyTarget = nil
        return
    end

    stickyTarget = target.player
    aimStep(cam, target)
end)

Hub.Conns[#Hub.Conns + 1] = UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    local isAimInput = (input.KeyCode == aimKey) or (buttonEnum ~= nil and input.UserInputType == buttonEnum)
    if isAimInput and Hub.Flags.AimMode == "กดสลับ" then
        aimToggled = not aimToggled
        acc = Vector2.zero
        stickyTarget = nil
    end
end)

Hub.Conns[#Hub.Conns + 1] = Players.PlayerRemoving:Connect(function(player)
    local data = Hub.ESP[player]
    if data then
        pcall(function() data.hl:Destroy() end)
        pcall(function() data.bb:Destroy() end)
        if data.boxFrame then pcall(function() data.boxFrame:Destroy() end) end
        Hub.ESP[player] = nil
    end
end)

    -- ================================================================ ระบบซ่อนตัว & ป้องกันการตรวจจับ
local savedStateBeforePanic = nil

local function applyStreamproof(enabled)
    local hiddenRoot = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
    local fallbackRoot = game:GetService("CoreGui")
    local targetParent = enabled and hiddenRoot or fallbackRoot

    if Hub.Drawings.fovGui then pcall(function() Hub.Drawings.fovGui.Parent = targetParent end) end
    if espFolder then pcall(function() espFolder.Parent = targetParent end) end
    if espBoxGui then pcall(function() espBoxGui.Parent = targetParent end) end
    if radarGui then pcall(function() radarGui.Parent = targetParent end) end

    for _, gui in ipairs(Hub.ManagedGuis) do
        if gui and gui.Parent then
            pcall(function() gui.Parent = targetParent end)
        end
    end
end
task.defer(function() applyStreamproof(Hub.Flags.Streamproof) end)

local function togglePanicMode()
    Hub.Flags.PanicState = not Hub.Flags.PanicState
    local isPanic = Hub.Flags.PanicState

    if isPanic then
        savedStateBeforePanic = {
            Aimbot = Hub.Flags.Aimbot,
            ShowFOV = Hub.Flags.ShowFOV,
            ESP = Hub.Flags.ESP,
            NpcESP = Hub.Flags.NpcESP,
            BossESP = Hub.Flags.BossESP,
            WalkSpeed = Hub.Flags.WalkSpeed,
            InfStamina = Hub.Flags.InfStamina,
        }
        Hub.Flags.Aimbot = false
        Hub.Flags.ShowFOV = false
        Hub.Flags.ESP = false
        Hub.Flags.NpcESP = false
        Hub.Flags.BossESP = false
        Hub.Flags.WalkSpeed = 16
        Hub.Flags.InfStamina = false

        if Hub.Drawings.fovFrame then Hub.Drawings.fovFrame.Visible = false end
        for _, d in pairs(Hub.ESP) do
            pcall(function() d.hl.Enabled = false; d.bb.Enabled = false; if d.boxFrame then d.boxFrame.Visible = false end end)
        end
        for _, d in pairs(Hub.NpcESP) do
            pcall(function() d.hl.Enabled = false; d.bb.Enabled = false end)
        end
        for _, g in ipairs(Hub.ManagedGuis) do
            if g and g.Parent then
                pcall(function() g.Enabled = false end)
            end
        end
    else
        if savedStateBeforePanic then
            for k, v in pairs(savedStateBeforePanic) do Hub.Flags[k] = v end
            savedStateBeforePanic = nil
        end
        for _, g in ipairs(Hub.ManagedGuis) do
            if g and g.Parent then
                pcall(function() g.Enabled = true end)
            end
        end
    end
end

Hub.Conns[#Hub.Conns + 1] = UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.End then
        togglePanicMode()
    end
end)

Hub.Conns[#Hub.Conns + 1] = LocalPlayer.Idled:Connect(function()
    if not Hub.Running or not Hub.Flags.AntiAFK then return end
    pcall(function()
        local vu = game:GetService("VirtualUser")
        vu:CaptureController()
        vu:ClickButton2(Vector2.new())
    end)
end)

environment[SESSION_SLOT] = function()
    Hub.Running = false
    for _, c in ipairs(Hub.Conns) do pcall(function() c:Disconnect() end) end
    table.clear(Hub.Conns)
    if Hub.Drawings.fovGui then pcall(function() Hub.Drawings.fovGui:Destroy() end) end
    if espFolder then pcall(function() espFolder:Destroy() end) end
    if espBoxGui then pcall(function() espBoxGui:Destroy() end) end
    for _, g in ipairs(Hub.ManagedGuis) do
        if g and g.Parent then pcall(function() g:Destroy() end) end
    end
    table.clear(Hub.ManagedGuis)
end

task.spawn(function()
    while Hub.Running do
        pcall(updateESP)
        pcall(updateRadar)
        task.wait(0.05)
    end
end)

-- ระบบปรับความเร็วเดิน (เร็วขึ้นแบบเนียน ๆ สำหรับ WarZ)
Hub.Conns[#Hub.Conns + 1] = RunService.Heartbeat:Connect(function(dt)
    if not Hub.Running then return end
    if Hub.Flags.WalkSpeed <= 16 then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if hum and root and hum.MoveDirection.Magnitude > 0 then
        local extraSpeed = math.clamp((Hub.Flags.WalkSpeed - 16) * 0.08, 0, 1.2)
        root.CFrame = root.CFrame + (hum.MoveDirection * extraSpeed * dt)
    end
end)

-- ระบบวิ่งได้ไม่จำกัด (เจาะ Upvalue 100 ของ MovementController & SoundController โดยตรง)
local staminaLocks = {}

local function scanMovementControllerStamina()
    table.clear(staminaLocks)
    if type(getgc) ~= "function" or type(debug) ~= "table" or type(debug.getupvalues) ~= "function" then return end

    for _, fn in ipairs(getgc(false)) do
        if type(fn) == "function" and (not iscclosure or not iscclosure(fn)) then
            local info = debug.getinfo and debug.getinfo(fn, "S")
            local src = info and info.short_src or ""
            if src:find("MovementController", 1, true) or src:find("SoundController", 1, true) then
                local ok, ups = pcall(debug.getupvalues, fn)
                if ok and type(ups) == "table" then
                    for idx, val in pairs(ups) do
                        -- เจาะจงช่องที่เป็นตัวเลขค่า Stamina (ช่วง 0 ถึง 100)
                        if type(val) == "number" and val >= 0 and val <= 100 and (idx == 1 or idx == 2) then
                            staminaLocks[#staminaLocks + 1] = { fn = fn, idx = idx }
                        end
                    end
                end
            end
        end
    end
end

-- อัปเดตรายการฟังก์ชันทุก 3 วินาที (เผื่อตัวละครตายแล้วเกิดใหม่)
task.spawn(function()
    while Hub.Running do
        if Hub.Flags.InfStamina then
            pcall(scanMovementControllerStamina)
        end
        task.wait(6)
    end
end)

-- ดันค่า Stamina ใน MovementController & SoundController กลับเป็น 100 ทุกเฟรม
Hub.Conns[#Hub.Conns + 1] = RunService.RenderStepped:Connect(function()
    if not Hub.Running or not Hub.Flags.InfStamina then return end
    if type(debug) == "table" and type(debug.setupvalue) == "function" then
        for _, item in ipairs(staminaLocks) do
            local ok, cur = pcall(debug.getupvalue, item.fn, item.idx)
            if ok and type(cur) == "number" and cur < 100 then
                pcall(debug.setupvalue, item.fn, item.idx, 100)
            end
        end
    end
end)

-- ระบบปั้มยาออโต้ (Auto Heal / Auto Action)
local HEAL_KEYWORDS = {
    "med", "kit", "bandage", "heal", "potion", "drink", "soda", "water",
    "food", "bean", "pain", "pill", "syringe", "morphine", "antibiotic",
    "ยา", "ผ้าพันแผล", "น้ำ", "อาหาร", "กล่องพยาบาล"
}

local function findHealTool()
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    if not char then return nil end

    -- 1. เช็กก่อนว่าในมือกำลังถือยาอยู่ไหม
    for _, item in ipairs(char:GetChildren()) do
        if item:IsA("Tool") then
            local lower = item.Name:lower()
            for _, kw in ipairs(HEAL_KEYWORDS) do
                if lower:find(kw, 1, true) then return item, true end
            end
        end
    end

    -- 2. ค้นหาในกระเป๋า (Backpack)
    if backpack then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") then
                local lower = item.Name:lower()
                for _, kw in ipairs(HEAL_KEYWORDS) do
                    if lower:find(kw, 1, true) then return item, false end
                end
            end
        end
    end
    return nil
end

task.spawn(function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local lastHealTime = 0

    while Hub.Running do
        if Hub.Flags.AutoAction then
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and hum.MaxHealth > 0 then
                local hpPercent = (hum.Health / hum.MaxHealth) * 100
                if hpPercent <= Hub.Flags.ActionThreshold and (os.clock() - lastHealTime) >= Hub.Flags.HealCooldown then
                    lastHealTime = os.clock()

                    -- วิธีที่ 1: กดปุ่มลัดคีย์บอร์ด (ถ้าตั้งค่า AutoHealKey ไว้ที่ไม่ใช่ None)
                    if Hub.Flags.AutoHealKey and Hub.Flags.AutoHealKey ~= "None" then
                        local ok, keyEnum = pcall(function() return Enum.KeyCode[Hub.Flags.AutoHealKey] end)
                        if ok and keyEnum then
                            pcall(function()
                                VirtualInputManager:SendKeyEvent(true, keyEnum, false, game)
                                task.wait(0.05)
                                VirtualInputManager:SendKeyEvent(false, keyEnum, false, game)
                            end)
                        end
                    end

                    -- วิธีที่ 2: หยิบยาจากกระเป๋า (Tool) แล้วกดใช้
                    local tool, alreadyEquipped = findHealTool()
                    if tool then
                        local prevTool = char:FindFirstChildOfClass("Tool")
                        if not alreadyEquipped then
                            hum:EquipTool(tool)
                            task.wait(0.15)
                        end
                        if tool.Parent == char then
                            pcall(function() tool:Activate() end)
                            task.wait(0.25)
                        end
                        -- สลับกลับไปถือปืน/อาวุธเดิมอัตโนมัติ
                        if prevTool and prevTool.Parent == LocalPlayer:FindFirstChildOfClass("Backpack") then
                            hum:EquipTool(prevTool)
                        end
                    end
                end
            end
        end
        task.wait(0.2)
    end
end)

-- ระบบตรวจจับ NPC และ บอส
Hub.NpcTargets = {}

local function collectNpcTargets()
    local list = {}
    for _, d in ipairs(Workspace:GetDescendants()) do
        if d:IsA("Model") and d ~= LocalPlayer.Character then
            local variant = d:GetAttribute("Variant")
            local zid = d:GetAttribute("WarZZombieId")
            local placement = d:GetAttribute("WarZZombiePlacement")
            local statId = d:GetAttribute("StatId")
            if zid ~= nil or placement == true or variant == "SuperZombie" or statId == 20207 then
                list[#list + 1] = {
                    model = d,
                    boss = (variant == "SuperZombie" or statId == 20207),
                }
            end
        end
    end
        local proxies = Workspace:FindFirstChild("WarZBossHitProxies")
    if proxies then
        for _, p in ipairs(proxies:GetChildren()) do
            if p:IsA("BasePart") then
                list[#list + 1] = { part = p, boss = true }
            end
        end
    end
    return list
end

task.spawn(function()
    while Hub.Running do
        if Hub.Flags.NpcESP or Hub.Flags.BossESP then
            local ok, list = pcall(collectNpcTargets)
            if ok then Hub.NpcTargets = list end
        end
        task.wait(0.5)
    end
end)

-- ================================================================ UI
local function Widget(box, method, opts)
    local fn = box and box[method]
    if type(fn) ~= "function" then return nil end
    local ok, res = pcall(fn, box, opts)
    if ok and res ~= nil then return res end
    local ok2, res2 = pcall(fn, box, opts.Name or opts.Text or method, opts)
    if ok2 then return res2 end
    warn("[ZYROX] widget " .. method .. " ล้มเหลว: " .. tostring(res))
    return nil
end

local function Section(name, fn, ...)
    local ok, err = pcall(fn, ...)
    if not ok then
        warn("[ZYROX SHOP] " .. name .. ": " .. tostring(err))
        Notify(name .. " ล้มเหลว: " .. tostring(err))
    end
    return ok
end

-- Home info
local Info = {}
local fpsCount, fpsValue, fpsLast = 0, 0, os.clock()
local fpsConn

local function Executor()
    local ok, name = pcall(identifyexecutor)
    return (ok and type(name) == "string") and name or "Unknown"
end

local function Ping()
    local ok, value = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
    return ok and math.floor(value) or 0
end

local function RefreshInfo()
    if not (Info.Character and Info.Server) then return end
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local lines
    if humanoid and root then
        local p = root.Position
        local jump = humanoid.UseJumpPower and humanoid.JumpPower or humanoid.JumpHeight
        lines = {
            ("%s: %d / %d"):format("Health / เลือด", math.floor(humanoid.Health), math.floor(humanoid.MaxHealth)),
            ("%s: %d"):format("Speed / ความเร็ว", math.floor(humanoid.WalkSpeed)),
            ("%s: %d"):format("Jump / กระโดด", math.floor(jump)),
            ("%s: %d, %d, %d"):format("Position / ตำแหน่ง", math.floor(p.X), math.floor(p.Y), math.floor(p.Z)),
            ("%s: %s"):format("State / สถานะ", humanoid:GetState().Name),
        }
    else
        lines = { "No character (respawning) / ไม่มีตัวละคร" }
    end
    Info.Character:SetContent(table.concat(lines, "\n"))
    Info.Server:SetContent(table.concat({
        ("FPS: %d"):format(fpsValue),
        ("Ping: %d ms"):format(Ping()),
        ("%s: %d / %d"):format("Players / ผู้เล่น", #Players:GetPlayers(), Players.MaxPlayers),
        ("%s: %s"):format("Team / ทีม", LocalPlayer.Team and LocalPlayer.Team.Name or "-"),
    }, "\n"))
end

local function BuildAccount(tab)
    local box = tab:AddLeftGroupbox(T("Account", "บัญชี"), "star")
    box:AddParagraph({
        Title = LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")",
        Content = table.concat({
            "UserId: " .. tostring(LocalPlayer.UserId),
            "Account age / อายุบัญชี: " .. tostring(LocalPlayer.AccountAge) .. " days / วัน",
            "Membership / สมาชิก: " .. LocalPlayer.MembershipType.Name,
            "Executor / ตัวรัน: " .. Executor(),
        }, "\n"),
    })
    for _, method in ipairs({ "Expand", "Open", "SetOpen", "SetExpanded" }) do
        if type(box[method]) == "function" then
            if pcall(box[method], box, true) then break end
        end
    end
    pcall(function() box.Collapsed = false end)
end

local function BuildCharacter(tab)
    local box = tab:AddLeftGroupbox(T("Character", "ตัวละคร"), "star")
    Info.Character = box:AddParagraph({ Title = T("Live", "สด"), Content = "-" })
end

local function BuildServer(tab)
    local box = tab:AddRightGroupbox(T("Server", "เซิร์ฟเวอร์"), "eye")
    local game_ = box:AddParagraph({
        Title = "Place " .. tostring(game.PlaceId),
        Content = table.concat({
            "PlaceId: " .. tostring(game.PlaceId),
            "GameId: " .. tostring(game.GameId),
            "JobId: " .. (game.JobId ~= "" and game.JobId or "-"),
        }, "\n"),
    })
    Info.Server = box:AddParagraph({ Title = T("Live", "สด"), Content = "-" })
    task.spawn(function()
        local ok, data = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
        if ok and data and data.Name and game_.SetTitle then pcall(game_.SetTitle, game_, data.Name) end
    end)
end

local function BuildModeTab(window)
    local tab = window:AddTab(T("Mode", "กระสุนดูดหัว"), "star", T("Mode & Target Settings", "ตั้งค่าโหมดและเป้าหมาย"))
    local left = tab:AddLeftGroupbox(T("Target Mode", "กระสุนดูดหัว"), "star")
    local right = tab:AddRightGroupbox(T("Options", "ตัวเลือกเพิ่มเติม"), "eye")

    local modeOptions = { "ปกติ", "โหมด 1 ค่า0.3-0.5", "โหมด 2 ค่า0.7-1.0" }
    Widget(left, "AddDropdown", {
        Name = T("Operation Mode", "โหมดการทำงาน"),
        Text = T("Operation Mode", "โหมดการทำงาน"),
        Options = modeOptions,
        Values = modeOptions,
        Default = Hub.Flags.GameMode,
        Callback = function(v)
            Hub.Flags.GameMode = v
            if tostring(v):find("โหมด 1", 1, true) then
                Hub.Flags.Aimbot = true
                Hub.Flags.Smooth = 0.40
                Hub.Flags.CameraLerp = 0.40
            elseif tostring(v):find("โหมด 2", 1, true) then
                Hub.Flags.Aimbot = true
                Hub.Flags.Smooth = 0.85
                Hub.Flags.CameraLerp = 0.85
            end
        end,
    })

    Widget(left, "AddToggle", {
        Name = T("Players", "ผู้เล่น (Players)"),
        Text = T("Players", "ผู้เล่น (Players)"),
        Default = Hub.Flags.TargetPlayers,
        Callback = function(v) Hub.Flags.TargetPlayers = v end,
    })

    Widget(left, "AddToggle", {
        Name = T("NPC / Monsters", "มอนสเตอร์ทั่วไป"),
        Text = T("NPC / Monsters", "มอนสเตอร์ทั่วไป"),
        Default = Hub.Flags.TargetNPC,
        Callback = function(v) Hub.Flags.TargetNPC = v end,
    })

    Widget(left, "AddToggle", {
        Name = T("Bosses", "บอส (Bosses)"),
        Text = T("Bosses", "บอส (Bosses)"),
        Default = Hub.Flags.TargetBoss,
        Callback = function(v) Hub.Flags.TargetBoss = v end,
    })

    Widget(right, "AddToggle", {
        Name = T("Ignore Shield", "ข้ามส่วนที่เป็นโล่"),
        Text = T("Ignore Shield", "ข้ามส่วนที่เป็นโล่"),
        Default = Hub.Flags.IgnoreShield,
        Callback = function(v) Hub.Flags.IgnoreShield = v end,
    })

    Widget(right, "AddToggle", {
        Name = T("Team Check", "เช็กทีมเดียวกัน"),
        Text = T("Team Check", "เช็กทีมเดียวกัน"),
        Default = Hub.Flags.TeamCheck,
        Callback = function(v) Hub.Flags.TeamCheck = v end,
    })
end

local function BuildAimbot(window)
    local tab = window:AddTab(T("Aimbot", "ล็อคหัว"), "star", T("Aim assist & FOV", "ช่วยเล็งและวง FOV"))
    local left = tab:AddLeftGroupbox(T("Aim", "ตั้งค่าการล็อคเป้า"), "star")
    local right = tab:AddRightGroupbox(T("Accuracy", "ความแม่นยำ"), "eye")

    Widget(left, "AddToggle", {
        Name = T("Enable Aimbot", "เปิดใช้งานล็อคหัว"),
        Text = T("Enable Aimbot", "เปิดใช้งานล็อคหัว"),
        Description = "เล็งเป้าอัตโนมัติเข้าไปที่จุดที่เลือก",
        Desc = "เล็งเป้าอัตโนมัติเข้าไปที่จุดที่เลือก",
        Default = false,
        Callback = function(v) Hub.Flags.Aimbot = v end,
    })

    Widget(left, "AddDropdown", {
        Name = T("Mode", "โหมดการทำงาน"),
        Text = T("Mode", "โหมดการทำงาน"),
        Description = "กดค้าง = ต้องกดปุ่มค้างไว้ / กดสลับ = กดครั้งเดียวเปิด-ปิด",
        Desc = "กดค้าง = ต้องกดปุ่มค้างไว้ / กดสลับ = กดครั้งเดียวเปิด-ปิด",
        Options = { "กดค้าง", "กดสลับ" },
        Values = { "กดค้าง", "กดสลับ" },
        Default = "กดค้าง",
        Callback = function(v)
            Hub.Flags.AimMode = v
            aimToggled = false
            acc = Vector2.zero
        end,
    })

    Widget(left, "AddDropdown", {
        Name = T("Aim Button", "ปุ่มที่ใช้ล็อค"),
        Text = T("Aim Button", "ปุ่มที่ใช้ล็อค"),
        Description = "คลิกซ้าย / คลิกขวา / ปุ่มกลาง / ปุ่มข้างเมาส์",
        Desc = "คลิกซ้าย / คลิกขวา / ปุ่มกลาง / ปุ่มข้างเมาส์",
        Options = BUTTON_OPTIONS,
        Values = BUTTON_OPTIONS,
        Default = "คลิกขวา",
        Callback = function(v)
            Hub.Flags.Button = v
            refreshButtonEnum()
            aimToggled = false
            acc = Vector2.zero
        end,
    })

    Widget(left, "AddKeybind", {
        Name = T("Backup Key", "ปุ่มสำรอง (คีย์บอร์ด)"),
        Text = T("Backup Key", "ปุ่มสำรอง (คีย์บอร์ด)"),
        Description = "ใช้ได้ตลอดเวลาแม้เลือกปุ่มเมาส์",
        Desc = "ใช้ได้ตลอดเวลาแม้เลือกปุ่มเมาส์",
        Default = Enum.KeyCode.E,
        Callback = function(k)
            if typeof(k) == "EnumItem" and k.EnumType == Enum.KeyCode then
                aimKey = k
            elseif typeof(k) == "string" and Enum.KeyCode[k] then
                aimKey = Enum.KeyCode[k]
            end
            aimToggled = false
        end,
    })

    Widget(left, "AddToggle", {
        Name = T("Show FOV Circle", "แสดงวง FOV"),
        Text = T("Show FOV Circle", "แสดงวง FOV"),
        Description = "เปิด-ปิดการแสดงวง FOV อิสระ",
        Desc = "เปิด-ปิดการแสดงวง FOV อิสระ",
        Default = true,
        Callback = function(v) Hub.Flags.ShowFOV = v end,
    })

    Widget(right, "AddSlider", {
        Name = T("FOV Radius", "รัศมีวง FOV"),
        Text = T("FOV Radius", "รัศมีวง FOV"),
        Min = 20, Max = 400, Step = 5, Rounding = 0,
        Default = 160, Suffix = " px",
        Callback = function(v) Hub.Flags.FOV = v end,
    })

    Widget(right, "AddSlider", {
        Name = T("Aim Speed", "ความเร็วเล็ง"),
        Text = T("Aim Speed", "ความเร็วเล็ง"),
        Description = "ยิ่งสูงยิ่งเร็ว แต่ถ้าสูงเกินจะแกว่ง",
        Desc = "ยิ่งสูงยิ่งเร็ว แต่ถ้าสูงเกินจะแกว่ง",
        Min = 0.1, Max = 1, Step = 0.05, Rounding = 2,
        Default = 0.85,
        Callback = function(v) Hub.Flags.Smooth = v end,
    })

    Widget(right, "AddSlider", {
        Name = T("Max Distance", "ระยะเล็งสูงสุด"),
        Text = T("Max Distance", "ระยะเล็งสูงสุด"),
        Min = 50, Max = 1500, Step = 25, Rounding = 0,
        Default = 600, Suffix = " studs",
        Callback = function(v) Hub.Flags.MaxDist = v end,
    })

    Widget(right, "AddDropdown", {
        Name = T("Target Part", "จุดเล็ง"),
        Text = T("Target Part", "จุดเล็ง"),
        Description = "หัว = แม่นที่สุด (เล็งกลางหัว)",
        Desc = "หัว = แม่นที่สุด (เล็งกลางหัว)",
        Options = { "หัว", "คอ", "อก" },
        Values = { "หัว", "คอ", "อก" },
        Default = "หัว",
        Callback = function(v) Hub.Flags.Part = v end,
    })

    Widget(right, "AddSlider", {
        Name = T("Height Offset", "ปรับความสูงจุดเล็ง"),
        Text = T("Height Offset", "ปรับความสูงจุดเล็ง"),
        Description = "ค่าบวก = เล็งสูงขึ้น / ค่าลบ = เล็งต่ำลง",
        Desc = "ค่าบวก = เล็งสูงขึ้น / ค่าลบ = เล็งต่ำลง",
        Min = -1, Max = 2, Step = 0.05, Rounding = 2,
        Default = 0.00,
        Callback = function(v) Hub.Flags.HeightOffset = v end,
    })

    Widget(right, "AddToggle", {
        Name = T("Wall Check", "เช็คกำแพง"),
        Text = T("Wall Check", "เช็คกำแพง"),
        Description = "ไม่เล็งทะลุกำแพง",
        Desc = "ไม่เล็งทะลุกำแพง",
        Default = true,
        Callback = function(v) Hub.Flags.WallCheck = v end,
    })

    Widget(right, "AddToggle", {
        Name = T("Prediction", "คำนวณล่วงหน้า"),
        Text = T("Prediction", "คำนวณล่วงหน้า"),
        Description = "นำเป้าตามความเร็วของเป้าหมาย",
        Desc = "นำเป้าตามความเร็วของเป้าหมาย",
        Default = true,
        Callback = function(v) Hub.Flags.Prediction = v end,
    })

    Widget(right, "AddSlider", {
        Name = T("Bullet Speed", "ความเร็วกระสุน"),
        Text = T("Bullet Speed", "ความเร็วกระสุน"),
        Min = 100, Max = 3000, Step = 50, Rounding = 0,
        Default = 900,
        Callback = function(v) Hub.Flags.BulletSpeed = v end,
    })

    Widget(right, "AddToggle", {
        Name = T("Sticky Target", "ล็อคเป้าเดิม"),
        Text = T("Sticky Target", "ล็อคเป้าเดิม"),
        Description = "ไม่สลับไปเป้าอื่นระหว่างเล็ง",
        Desc = "ไม่สลับไปเป้าอื่นระหว่างเล็ง",
        Default = true,
        Callback = function(v) Hub.Flags.Sticky = v end,
    })
    Widget(left, "AddToggle", {
        Name = T("Mobile Mode", "โหมดมือถือ (หมุนกล้อง)"),
        Text = T("Mobile Mode", "โหมดมือถือ (หมุนกล้อง)"),
        Default = Hub.Flags.MobileMode,
        Callback = function(v) Hub.Flags.MobileMode = v end,
    })

    Widget(left, "AddDropdown", {
        Name = T("Mobile Trigger", "รูปแบบการทำงานมือถือ"),
        Text = T("Mobile Trigger", "รูปแบบการทำงานมือถือ"),
        Options = { "แตะหน้าจอค้าง", "เปิดตลอดเวลา", "กดซูมเพื่อล็อค" },
        Values = { "แตะหน้าจอค้าง", "เปิดตลอดเวลา", "กดซูมเพื่อล็อค" },
        Default = Hub.Flags.MobileTrigger,
        Callback = function(v) Hub.Flags.MobileTrigger = v end,
    })

    Widget(right, "AddSlider", {
        Name = T("Camera Smoothness", "ความนุ่มนวลกล้อง (มือถือ)"),
        Text = T("Camera Smoothness", "ความนุ่มนวลกล้อง (มือถือ)"),
        Min = 0.05, Max = 1, Step = 0.05, Rounding = 2,
        Default = Hub.Flags.CameraLerp,
        Callback = function(v) Hub.Flags.CameraLerp = v end,
    })
end

local function BuildESP(window)
    local tab = window:AddTab(T("ESP", "ESP"), "eye", T("Player ESP", "มองเห็นผู้เล่น"))
    local left = tab:AddLeftGroupbox(T("Players", "มองเห็นผู้เล่น"), "eye")
    local right = tab:AddRightGroupbox(T("Info", "ข้อมูล"), "star")

    Widget(left, "AddToggle", {
        Name = T("Enable ESP", "เปิด ESP ผู้เล่น"),
        Text = T("Enable ESP", "เปิด ESP ผู้เล่น"),
        Default = true,
        Callback = function(v) Hub.Flags.ESP = v end,
    })
    Widget(left, "AddToggle", {
        Name = T("Box", "กล่องรอบตัว"),
        Text = T("Box", "กล่องรอบตัว"),
        Default = true,
        Callback = function(v) Hub.Flags.ESPBox = v end,
    })
    Widget(left, "AddToggle", {
        Name = T("Name", "ชื่อผู้เล่น"),
        Text = T("Name", "ชื่อผู้เล่น"),
        Default = true,
        Callback = function(v) Hub.Flags.ESPName = v end,
    })
    Widget(left, "AddToggle", {
        Name = T("Health", "หลอดเลือด"),
        Text = T("Health", "หลอดเลือด"),
        Default = true,
        Callback = function(v) Hub.Flags.ESPHealth = v end,
    })
    Widget(left, "AddToggle", {
        Name = T("Distance", "ระยะทาง"),
        Text = T("Distance", "ระยะทาง"),
        Default = true,
        Callback = function(v) Hub.Flags.ESPDist = v end,
    })
    Widget(left, "AddSlider", {
        Name = T("Max ESP Distance", "ระยะ ESP สูงสุด"),
        Text = T("Max ESP Distance", "ระยะ ESP สูงสุด"),
        Min = 100, Max = 2000, Step = 50, Rounding = 0,
        Default = 800, Suffix = " studs",
        Callback = function(v) Hub.Flags.ESPMaxDist = v end,
    })

    Widget(right, "AddParagraph", {
        Title = T("ESP", "ESP"),
        Content = "แสดงชื่อ ระยะทาง หลอดเลือด และกล่องรอบตัวผู้เล่นที่ยังมีชีวิต\nESP shows name, distance, health bar and box for alive players.",
    })

local radarBox = tab:AddRightGroupbox(T("2D Radar", "เรด้ารอบตัว (2D Radar)"), "eye")

    Widget(radarBox, "AddToggle", {
        Name = T("Enable Radar", "เปิดเรด้ารอบตัว"),
        Text = T("Enable Radar", "เปิดเรด้ารอบตัว"),
        Default = Hub.Flags.Radar,
        Callback = function(v) Hub.Flags.Radar = v end,
    })

    Widget(radarBox, "AddToggle", {
        Name = T("Show Players on Radar", "แสดงผู้เล่นบนเรดาร์ (สีแดง)"),
        Text = T("Show Players on Radar", "แสดงผู้เล่นบนเรดาร์ (สีแดง)"),
        Default = Hub.Flags.RadarPlayers,
        Callback = function(v) Hub.Flags.RadarPlayers = v end,
    })

    Widget(radarBox, "AddToggle", {
        Name = T("Show NPC / Boss on Radar", "แสดงซอมบี้ & บอส (เขียว/ทอง)"),
        Text = T("Show NPC / Boss on Radar", "แสดงซอมบี้ & บอส (เขียว/ทอง)"),
        Default = Hub.Flags.RadarNpc,
        Callback = function(v) Hub.Flags.RadarNpc = v end,
    })

    Widget(radarBox, "AddSlider", {
        Name = T("Radar Range", "ระยะสแกนเรดาร์ (ม.)"),
        Text = T("Radar Range", "ระยะสแกนเรดาร์ (ม.)"),
        Min = 100, Max = 1000, Step = 50, Rounding = 0,
        Default = Hub.Flags.RadarRange,
        Callback = function(v) Hub.Flags.RadarRange = v end,
    })

    Widget(radarBox, "AddSlider", {
        Name = T("Radar Size", "ขนาดวงเรดาร์บนจอ"),
        Text = T("Radar Size", "ขนาดวงเรดาร์บนจอ"),
        Min = 100, Max = 260, Step = 10, Rounding = 0,
        Default = Hub.Flags.RadarSize,
        Callback = function(v) Hub.Flags.RadarSize = v end,
    })
end

local function BuildNpcTab(window)
    local tab = window:AddTab(T("NPC & Boss", "มอนสเตอร์ & บอส"), "eye", T("NPC & Boss Detection", "ตรวจจับมอนสเตอร์และบอส"))
    local left = tab:AddLeftGroupbox(T("Detection", "การตรวจจับ"), "eye")
    local right = tab:AddRightGroupbox(T("Display", "การแสดงผล"), "star")

    Widget(left, "AddToggle", {
        Name = T("NPC / Zombie", "ตรวจจับซอมบี้ / มอนสเตอร์"),
        Text = T("NPC / Zombie", "ตรวจจับซอมบี้ / มอนสเตอร์"),
        Default = false,
        Callback = function(v) Hub.Flags.NpcESP = v end,
    })

    Widget(left, "AddToggle", {
        Name = T("Boss", "ตรวจจับบอส"),
        Text = T("Boss", "ตรวจจับบอส"),
        Default = false,
        Callback = function(v) Hub.Flags.BossESP = v end,
    })

    Widget(right, "AddToggle", {
        Name = T("Show HP", "แสดงหลอดเลือด"),
        Text = T("Show HP", "แสดงหลอดเลือด"),
        Default = false,
        Callback = function(v) Hub.Flags.NpcShowHP = v end,
    })

    Widget(right, "AddToggle", {
        Name = T("Show Distance", "แสดงระยะทาง"),
        Text = T("Show Distance", "แสดงระยะทาง"),
        Default = false,
        Callback = function(v) Hub.Flags.NpcShowDist = v end,
    })

    Widget(right, "AddToggle", {
        Name = T("Show Name", "แสดงชื่อ"),
        Text = T("Show Name", "แสดงชื่อ"),
        Default = false,
        Callback = function(v) Hub.Flags.NpcShowName = v end,
    })
        Widget(right, "AddSlider", {
        Name = T("NPC / Boss ESP Distance", "ระยะมองซอมบี้ / บอส (ม.)"),
        Text = T("NPC / Boss ESP Distance", "ระยะมองซอมบี้ / บอส (ม.)"),
        Min = 50, Max = 2000, Step = 50, Rounding = 0,
        Default = Hub.Flags.NpcMaxDist,
        Callback = function(v) Hub.Flags.NpcMaxDist = v end,
    })
end

local function BuildMoveAutoTab(window)
    local tab = window:AddTab(T("Move & Auto", "ฟังชั่นเพิ่มเติม"), "star", T("Speed & Auto Trigger", "ความเร็วและระบบอัตโนมัติ"))
    local left = tab:AddLeftGroupbox(T("Movement", "ฟังชั่นเพิ่มเติม"), "star")
    local right = tab:AddRightGroupbox(T("Auto Action", "ระบบอัตโนมัติ"), "eye")

    Widget(left, "AddSlider", {
        Name = T("WalkSpeed [Risky]", "ความเร็วเดิน [เสี่ยงแบน]"),
        Text = T("WalkSpeed [Risky]", "ความเร็วเดิน [เสี่ยงแบน]"),
        Description = "ค่าเกิน 22 อาจถูกระบบเช็กพิกัดของเซิร์ฟเวอร์แบน",
        Desc = "ค่าเกิน 22 อาจถูกระบบเช็กพิกัดของเซิร์ฟเวอร์แบน",
        Min = 16, Max = 32, Step = 1, Rounding = 0,
        Default = 16,
        Callback = function(v)
            Hub.Flags.WalkSpeed = v
        end,
    })

    Widget(left, "AddToggle", {
        Name = T("Infinite Stamina [Risky]", "วิ่งได้ไม่จำกัด [เสี่ยงแบน]"),
        Text = T("Infinite Stamina [Risky]", "วิ่งได้ไม่จำกัด [เสี่ยงแบน]"),
        Description = "เจาะค่า Stamina ในหน่วยความจำ (มีความเสี่ยงถูกตรวจจับ)",
        Desc = "เจาะค่า Stamina ในหน่วยความจำ (มีความเสี่ยงถูกตรวจจับ)",
        Default = Hub.Flags.InfStamina,
        Callback = function(v) Hub.Flags.InfStamina = v end,
    })

        Widget(left, "AddToggle", {
        Name = T("Streamproof (Hide UI on OBS)", "โหมดซ่อนหน้าจอ (Streamproof)"),
        Text = T("Streamproof (Hide UI on OBS)", "โหมดซ่อนหน้าจอ (Streamproof)"),
        Default = Hub.Flags.Streamproof,
        Callback = function(v)
            Hub.Flags.Streamproof = v
            applyStreamproof(v)
        end,
    })

    Widget(left, "AddToggle", {
        Name = T("Anti-AFK Protection", "กันหลุดเวลาไม่อยู่หน้าจอ (Anti-AFK)"),
        Text = T("Anti-AFK Protection", "กันหลุดเวลาไม่อยู่หน้าจอ (Anti-AFK)"),
        Default = Hub.Flags.AntiAFK,
        Callback = function(v) Hub.Flags.AntiAFK = v end,
    })

    Widget(left, "AddButton", {
        Name = T("Panic Hide [End Key]", "ซ่อนทุกอย่างฉุกเฉิน (ปุ่ม End)"),
        Text = T("Panic Hide [End Key]", "ซ่อนทุกอย่างฉุกเฉิน (ปุ่ม End)"),
        Callback = function() togglePanicMode() end,
    })

    Widget(left, "AddToggle", {
        Name = T("Anti-Detect & Anti-Kick", "ระบบป้องกันการตรวจจับ / กันเตะ"),
        Text = T("Anti-Detect & Anti-Kick", "ระบบป้องกันการตรวจจับ / กันเตะ"),
        Description = "ปลอมค่า WalkSpeed, กันคำสั่ง Kick ฝั่ง Client และปิด Error Log",
        Desc = "ปลอมค่า WalkSpeed, กันคำสั่ง Kick ฝั่ง Client และปิด Error Log",
        Default = Hub.Flags.AntiDetect,
        Callback = function(v) Hub.Flags.AntiDetect = v end,
    })

    Widget(left, "AddButton", {
        Name = T("Unload Script", "ปิดและล้างสคริปต์ออกจากเกม"),
        Text = T("Unload Script", "ปิดและล้างสคริปต์ออกจากเกม"),
        Callback = function()
            if type(environment[SESSION_SLOT]) == "function" then
                pcall(environment[SESSION_SLOT])
            end
        end,
    })

    Widget(right, "AddToggle", {
        Name = T("Enable Auto", "เปิดระบบอัตโนมัติ"),
        Text = T("Enable Auto", "เปิดระบบอัตโนมัติ"),
        Default = false,
        Callback = function(v) Hub.Flags.AutoAction = v end,
    })

    Widget(right, "AddSlider", {
        Name = T("HP Threshold", "ทำงานเมื่อเลือดต่ำกว่า"),
        Text = T("HP Threshold", "ทำงานเมื่อเลือดต่ำกว่า"),
        Min = 10, Max = 95, Step = 5, Rounding = 0,
        Default = 30 , Suffix = "%",
        Callback = function(v) Hub.Flags.ActionThreshold = v end,
    })
        Widget(right, "AddDropdown", {
        Name = T("Heal Keybind", "ปุ่มลัดกดยา (ถ้ามี)"),
        Text = T("Heal Keybind", "ปุ่มลัดกดยา (ถ้ามี)"),
        Options = { "None", "One", "Two", "Three", "Four", "Five", "H", "X", "Z" },
        Values = { "None", "One", "Two", "Three", "Four", "Five", "H", "X", "Z" },
        Default = "None",
        Callback = function(v) Hub.Flags.AutoHealKey = v end,
    })
        local combatBox = tab:AddRightGroupbox(T("No Recoil / No Spread", "ลดแรงดีด & ลดกระสุนกระจาย"), "star")

    Widget(combatBox, "AddToggle", {
        Name = T("No Recoil (WarZ)", "ลดแรงดีดปืน (No Recoil)"),
        Text = T("No Recoil (WarZ)", "ลดแรงดีดปืน (No Recoil)"),
        Description = "ตัดแรงดีด WarZRecoilKick ที่กล้องรับ",
        Desc = "ตัดแรงดีด WarZRecoilKick ที่กล้องรับ",
        Default = Hub.Flags.NoRecoil,
        Callback = function(v) Hub.Flags.NoRecoil = v end,
    })

    Widget(combatBox, "AddSlider", {
        Name = T("Recoil Scale", "ตัวคูณแรงดีด (0 = นิ่งสนิท)"),
        Text = T("Recoil Scale", "ตัวคูณแรงดีด (0 = นิ่งสนิท)"),
        Min = 0, Max = 1, Step = 0.05, Rounding = 2,
        Default = Hub.Flags.RecoilScale,
        Callback = function(v) Hub.Flags.RecoilScale = v end,
    })

    Widget(combatBox, "AddToggle", {
        Name = T("No Spread (Ballistics)", "ลดกระสุนกระจาย (No Spread)"),
        Text = T("No Spread (Ballistics)", "ลดกระสุนกระจาย (No Spread)"),
        Description = "ล็อคกลุ่มกระสุนไม่ให้บาน",
        Desc = "ล็อคกลุ่มกระสุนไม่ให้บาน",
        Default = Hub.Flags.NoSpread,
        Callback = function(v) Hub.Flags.NoSpread = v end,
    })

    Widget(combatBox, "AddSlider", {
        Name = T("Spread Scale", "ตัวคูณการกระจาย (0 = ยิงตรงจุด)"),
        Text = T("Spread Scale", "ตัวคูณการกระจาย (0 = ยิงตรงจุด)"),
        Min = 0, Max = 1, Step = 0.05, Rounding = 2,
        Default = Hub.Flags.SpreadScale,
        Callback = function(v) Hub.Flags.SpreadScale = v end,
    })

    Widget(combatBox, "AddToggle", {
        Name = T("Deep ItemCatalog Patch", "แก้ค่าปืนใน ItemCatalog (ลึก)"),
        Text = T("Deep ItemCatalog Patch", "แก้ค่าปืนใน ItemCatalog (ลึก)"),
        Description = "ปรับค่า recoil/spread ในคลังไอเทมเป็น 0",
        Desc = "ปรับค่า recoil/spread ในคลังไอเทมเป็น 0",
        Default = Hub.Flags.CatalogPatch,
        Callback = function(v) pcall(setCatalogPatch, v) end,
    })

    Widget(combatBox, "AddButton", {
        Name = T("Reset Recoil / Spread Scale", "รีเซ็ตตัวคูณเป็น 0"),
        Text = T("Reset Recoil / Spread Scale", "รีเซ็ตตัวคูณเป็น 0"),
        Callback = function()
            Hub.Flags.RecoilScale = 0
            Hub.Flags.SpreadScale = 0
            Notify("รีเซ็ตค่า Recoil / Spread เป็น 0 แล้ว")
        end,
    })
end

local function BuildAll()
    local window = Library.Window

    window:AddTabSection(T("Main", "หลัก"))
    local tab = window:AddTab(T("Home", "หน้าหลัก"), "mushroom", T("Account & character", "บัญชีและตัวละคร"))
    Section("Account", BuildAccount, tab)
    Section("Character", BuildCharacter, tab)
    Section("Server", BuildServer, tab)

    window:AddTabSection(T("Cheats", "ฟังก์ชัน"))
    Section("Aimbot", BuildAimbot, window)
    Section("Mode", BuildModeTab, window)
    Section("MoveAuto", BuildMoveAutoTab, window)
    Section("ESP", BuildESP, window)
    Section("Npc", BuildNpcTab, window)

    window:AddTabSection(T("Other", "อื่นๆ"))
    Section("Settings", window.AddSettingsTab, window)

    Section("Refresh", RefreshInfo)
    Section("Refresh timer", function() Library:Every(Config.InfoInterval, RefreshInfo) end)
end

-- menu size + title logo
local before = {}
for _, root in ipairs(GuiRoots()) do
    for _, child in ipairs(root:GetChildren()) do before[child] = true end
end

Library:CreateWindow({
    Title = Config.HubName,
    SubTitle = Config.SubTitle,
    MenuKey = Config.MenuKey,
    ConfigFolder = Config.SaveFolder,
    Language = "Auto",
    Theme = "Overworld",
    Intro = false,
    OnUnlocked = BuildAll,
})

local function SetTitleLogo(gui, customAsset)
    local camera = workspace.CurrentCamera
    local view = camera and camera.ViewportSize or Vector2.new(1920, 1080)
    local window, area = nil, 0
    for _, d in ipairs(gui:GetDescendants()) do
        if d:IsA("Frame") then
            local s = d.AbsoluteSize
            if s.X < view.X * 0.95 and s.X * s.Y > area then window, area = d, s.X * s.Y end
        end
    end
    if not window then return false end
    local wp, ws = window.AbsolutePosition, window.AbsoluteSize
    local changed = false
    for _, d in ipairs(gui:GetDescendants()) do
        if (d:IsA("ImageLabel") or d:IsA("ImageButton")) and d.Image ~= "" then
            local p, z = d.AbsolutePosition, d.AbsoluteSize
            local inTitle = p.Y >= wp.Y - 20 and (p.Y - wp.Y) <= ws.Y * 0.22
            local atLeft = (p.X - wp.X) <= ws.X * 0.25
            local isIconSize = z.X >= 16 and z.X <= 120 and z.Y >= 16 and z.Y <= 120
            if inTitle and atLeft and isIconSize then
                d.Image = customAsset
                d.ScaleType = Enum.ScaleType.Fit
                d.BackgroundTransparency = 1
                d.Visible = true
                changed = true
            end
        end
    end
    return changed
end

local scaled, logoApplied = {}, false
task.spawn(function()
    local customAsset = GetCustomLogoAsset()
    for _ = 1, 60 do
        for _, root in ipairs(GuiRoots()) do
            for _, child in ipairs(root:GetChildren()) do
                if not before[child] and child:IsA("ScreenGui") and not scaled[child] then
                    scaled[child] = true
                    child.Name = generateSessionId("PlayerList_")
                    table.insert(Hub.ManagedGuis, child)
                    local scale = Instance.new("UIScale")
                    scale.Name = generateSessionId("UIScale_")
                    scale.Scale = Config.UiScale
                    scale.Parent = child
                end
            end
        end
        if customAsset and not logoApplied then
            for gui in pairs(scaled) do
                if gui.Parent and SetTitleLogo(gui, customAsset) then logoApplied = true break end
            end
        end
        task.wait(0.5)
    end
end)

fpsConn = RunService.Heartbeat:Connect(function()
    fpsCount += 1
    local now = os.clock()
    if now - fpsLast >= 1 then
        fpsValue = math.floor(fpsCount / (now - fpsLast) + 0.5)
        fpsCount, fpsLast = 0, now
    end
end)

local function Unload()
    Hub.Running = false
    pcall(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end)
    if environment[SESSION_SLOT] == Unload then environment[SESSION_SLOT] = nil end
    if fpsConn then fpsConn:Disconnect() fpsConn = nil end
    for _, c in ipairs(Hub.Conns) do pcall(function() c:Disconnect() end) end
    Hub.Conns = {}
    for _, d in pairs(Hub.ESP) do
        pcall(function() d.hl:Destroy() end)
        pcall(function() d.bb:Destroy() end)
        if d.boxFrame then pcall(function() d.boxFrame:Destroy() end) end
        if d.lines then
            for _, l in ipairs(d.lines) do pcall(function() l:Remove() end) end
        end
    end
    Hub.ESP = {}
    pcall(function() espFolder:Destroy() end)
    pcall(function() espBoxGui:Destroy() end)
    if environment[ESP_SLOT] then pcall(environment[ESP_SLOT]) end
    for _, g in ipairs(Hub.ManagedGuis) do
        if g and g.Parent then pcall(function() g:Destroy() end) end
    end
    table.clear(Hub.ManagedGuis)
    if BallisticsMod then
        pcall(function()
            if origSpread then BallisticsMod.spread = origSpread end
            if origRotate then BallisticsMod.rotateSpread = origRotate end
            if origGetSpread then BallisticsMod.getSpread = origGetSpread end
        end)
    end
    pcall(setCatalogPatch, false)
    if radarGui then pcall(function() radarGui:Destroy() end) end
    table.clear(radarDots)
    for _, dr in pairs(Hub.Drawings) do
        pcall(function() dr:Remove() end)
        pcall(function() dr:Destroy() end)
    end
    Hub.Drawings = {}
    if type(isfile) == "function" and type(delfile) == "function" and isfile(RANDOM_LOGO) then
        pcall(delfile, RANDOM_LOGO)
    end
end

Library:OnUnload(Unload)
environment[SESSION_SLOT] = function()
    if Library and not Library.Unloaded then
        Library:Unload()
    else
        Unload()
    end
end 