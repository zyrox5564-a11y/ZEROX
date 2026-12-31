-- ZYROX SHOP - KeyAuth Loader (Ready to Run)

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local RbxAnalytics = game:GetService("RbxAnalyticsService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local KEYAUTH_CFG = {
    APP_NAME = "Zyrox5564's Application",
    OWNER_ID = "rBRhwo34mS",
    VERSION = "1.0",
    API_URL = "https://keyauth.win/api/1.2/",
    MAIN_SCRIPT_URL = "https://raw.githubusercontent.com/zyrox5564-a11y/ZEROX/refs/heads/main/ZYROX_SHOP%20Script.lua",
    DISCORD_INVITE = "https://discord.gg/zyroxshop",
    SAVE_FILE = "ZYROX_SHOP_Key.txt",
}

local Env = (getgenv and getgenv()) or _G

local function GetHttpRequest()
    return request or http_request or (syn and syn.request) or (http and http.request)
end

local function GetHWID()
    local ok, id = pcall(function() return RbxAnalytics:GetClientId() end)
    if ok and id and id ~= "" then return tostring(id) end
    return "RBX_" .. tostring(LocalPlayer.UserId)
end

local function PostKeyAuth(params)
    local reqFn = GetHttpRequest()
    if not reqFn then
        return false, "ตัวรันไม่รองรับ HTTP Request"
    end
    local bodyParts = {}
    for k, v in pairs(params) do
        table.insert(bodyParts, HttpService:UrlEncode(tostring(k)) .. "=" .. HttpService:UrlEncode(tostring(v)))
    end
    local ok, res = pcall(function()
        return reqFn({
            Url = KEYAUTH_CFG.API_URL,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/x-www-form-urlencoded" },
            Body = table.concat(bodyParts, "&"),
        })
    end)
    if not ok or type(res) ~= "table" or type(res.Body) ~= "string" then
        return false, "เชื่อมต่อ KeyAuth ไม่ได้"
    end
    local okJson, data = pcall(function() return HttpService:JSONDecode(res.Body) end)
    if not okJson or type(data) ~= "table" then
        return false, "KeyAuth ตอบกลับผิดรูปแบบ"
    end
    return true, data
end

local function ValidateKeyAuth(inputKey)
    local key = tostring(inputKey or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if key == "" then return false, "กรุณากรอก Key ก่อนกดยืนยัน" end

    local okInit, initData = PostKeyAuth({
        type = "init",
        ver = KEYAUTH_CFG.VERSION,
        name = KEYAUTH_CFG.APP_NAME,
        ownerid = KEYAUTH_CFG.OWNER_ID,
    })
    if not okInit then return false, initData end
    if not initData.success or not initData.sessionid then
        return false, tostring(initData.message or "Init KeyAuth ไม่สำเร็จ")
    end

    local okLic, licData = PostKeyAuth({
        type = "license",
        key = key,
        hwid = GetHWID(),
        sessionid = initData.sessionid,
        name = KEYAUTH_CFG.APP_NAME,
        ownerid = KEYAUTH_CFG.OWNER_ID,
    })
    if not okLic then return false, licData end
    if not licData.success then
        return false, tostring(licData.message or "Key ไม่ถูกต้องหรือถูกใช้กับเครื่องอื่นแล้ว")
    end

    return true, licData.info
end

local function OnKeyVerified(keyCode, keyInfo)
    if Env.ZYROX_MAIN_LOADED then return end
    Env.ZYROX_MAIN_LOADED = true
    local sub = (keyInfo and keyInfo.subscriptions and keyInfo.subscriptions[1] and keyInfo.subscriptions[1].subscription) or "default"
    print(string.format("[ZYROX KEYAUTH] Verified: %s | Plan: %s", tostring(keyCode), tostring(sub)))
    local ok, err = pcall(function()
        loadstring(game:HttpGet(KEYAUTH_CFG.MAIN_SCRIPT_URL))()
    end)
    if not ok then
        Env.ZYROX_MAIN_LOADED = false
        warn("[ZYROX KEYAUTH] Load failed: " .. tostring(err))
    end
end

local function ReadSavedKey()
    if isfile and readfile then
        local ok, ex = pcall(isfile, KEYAUTH_CFG.SAVE_FILE)
        if ok and ex then
            local okR, txt = pcall(readfile, KEYAUTH_CFG.SAVE_FILE)
            if okR and type(txt) == "string" then return txt:gsub("^%s+", ""):gsub("%s+$", "") end
        end
    end
    return ""
end

local function SaveKey(key)
    if writefile then return pcall(writefile, KEYAUTH_CFG.SAVE_FILE, tostring(key)) end
    return false
end

local function ClearSavedKey()
    if delfile and isfile then
        pcall(function() if isfile(KEYAUTH_CFG.SAVE_FILE) then delfile(KEYAUTH_CFG.SAVE_FILE) end end)
    elseif writefile then
        pcall(writefile, KEYAUTH_CFG.SAVE_FILE, "")
    end
end

local function GetGuiParent()
    if gethui then local ok, ui = pcall(gethui); if ok and ui then return ui end end
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    return (ok and cg) or PlayerGui
end

pcall(function()
    local old = GetGuiParent():FindFirstChild("ZYROX_SHOP_KeyGui")
    if old then old:Destroy() end
end)

local Gui = Instance.new("ScreenGui")
Gui.Name = "ZYROX_SHOP_KeyGui"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 999999
Gui.Parent = GetGuiParent()

local Card = Instance.new("Frame")
Card.Size = UDim2.fromOffset(400, 242)
Card.AnchorPoint = Vector2.new(0.5, 0.5)
Card.Position = UDim2.fromScale(0.5, 0.5)
Card.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
Card.BorderSizePixel = 0
Card.Parent = Gui
Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 16)
local CardStroke = Instance.new("UIStroke", Card)
CardStroke.Color = Color3.fromRGB(228, 186, 76)
CardStroke.Thickness = 1.4

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -60, 0, 28)
Title.Position = UDim2.fromOffset(20, 14)
Title.BackgroundTransparency = 1
Title.RichText = true
Title.Text = 'ZYROX <font color="#E4BA4C">SHOP</font>  •  KEY SYSTEM'
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextColor3 = Color3.fromRGB(248, 247, 244)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Card

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.fromOffset(28, 28)
CloseBtn.Position = UDim2.new(1, -42, 0, 14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
CloseBtn.Text = "X"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 13
CloseBtn.TextColor3 = Color3.fromRGB(170, 168, 162)
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Card
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)
CloseBtn.MouseButton1Click:Connect(function() Gui:Destroy() end)

local savedKey = ReadSavedKey()
local saveChecked = savedKey ~= ""

local Box = Instance.new("TextBox")
Box.Size = UDim2.new(1, -40, 0, 42)
Box.Position = UDim2.fromOffset(20, 54)
Box.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
Box.PlaceholderText = "ใส่ Key จาก KeyAuth ที่นี่"
Box.Text = savedKey
Box.ClearTextOnFocus = false
Box.Font = Enum.Font.GothamMedium
Box.TextSize = 13
Box.TextColor3 = Color3.fromRGB(248, 247, 244)
Box.BorderSizePixel = 0
Box.Parent = Card
Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 10)

local OptRow = Instance.new("Frame")
OptRow.Size = UDim2.new(1, -40, 0, 26)
OptRow.Position = UDim2.fromOffset(20, 102)
OptRow.BackgroundTransparency = 1
OptRow.Parent = Card

local CheckRow = Instance.new("TextButton")
CheckRow.Size = UDim2.new(1, -94, 1, 0)
CheckRow.Position = UDim2.new(0, 0, 0, 0)
CheckRow.BackgroundTransparency = 1
CheckRow.Text = ""
CheckRow.AutoButtonColor = false
CheckRow.Parent = OptRow

local CheckBox = Instance.new("Frame")
CheckBox.Size = UDim2.fromOffset(18, 18)
CheckBox.Position = UDim2.new(0, 0, 0.5, -9)
CheckBox.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
CheckBox.BorderSizePixel = 0
CheckBox.Parent = CheckRow
Instance.new("UICorner", CheckBox).CornerRadius = UDim.new(0, 5)
local CheckStroke = Instance.new("UIStroke", CheckBox)
CheckStroke.Color = Color3.fromRGB(228, 186, 76)
CheckStroke.Thickness = 1.2

local CheckMark = Instance.new("TextLabel")
CheckMark.Size = UDim2.fromScale(1, 1)
CheckMark.BackgroundTransparency = 1
CheckMark.Text = "✓"
CheckMark.Font = Enum.Font.GothamBold
CheckMark.TextSize = 13
CheckMark.TextColor3 = Color3.fromRGB(14, 12, 8)
CheckMark.Visible = false
CheckMark.Parent = CheckBox

local CheckLabel = Instance.new("TextLabel")
CheckLabel.Size = UDim2.new(1, -26, 1, 0)
CheckLabel.Position = UDim2.fromOffset(26, 0)
CheckLabel.BackgroundTransparency = 1
CheckLabel.Text = "จำรหัสไว้ในช่อง"
CheckLabel.Font = Enum.Font.GothamMedium
CheckLabel.TextSize = 11.5
CheckLabel.TextColor3 = Color3.fromRGB(220, 218, 212)
CheckLabel.TextXAlignment = Enum.TextXAlignment.Left
CheckLabel.Parent = CheckRow

local ClearBtn = Instance.new("TextButton")
ClearBtn.Size = UDim2.fromOffset(86, 22)
ClearBtn.Position = UDim2.new(1, -86, 0.5, -11)
ClearBtn.BackgroundColor3 = Color3.fromRGB(26, 16, 20)
ClearBtn.Text = "ลบรหัส"
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.TextSize = 10.5
ClearBtn.TextColor3 = Color3.fromRGB(235, 75, 90)
ClearBtn.BorderSizePixel = 0
ClearBtn.AutoButtonColor = false
ClearBtn.Parent = OptRow
Instance.new("UICorner", ClearBtn).CornerRadius = UDim.new(0, 6)
local ClearStroke = Instance.new("UIStroke", ClearBtn)
ClearStroke.Color = Color3.fromRGB(235, 75, 90)
ClearStroke.Thickness = 1
ClearStroke.Transparency = 0.45

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -40, 0, 22)
Status.Position = UDim2.fromOffset(20, 132)
Status.BackgroundTransparency = 1
Status.Text = saveChecked and "ดึงรหัสที่เซฟไว้มาใส่ให้แล้ว" or "สถานะ: รอการตรวจสอบ Key"
Status.Font = Enum.Font.GothamMedium
Status.TextSize = 11.5
Status.TextColor3 = Color3.fromRGB(255, 232, 154)
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Card

local function RefreshCheckVisual()
    CheckMark.Visible = saveChecked
    CheckBox.BackgroundColor3 = saveChecked and Color3.fromRGB(228, 186, 76) or Color3.fromRGB(18, 18, 25)
    CheckStroke.Transparency = saveChecked and 0 or 0.35
end
RefreshCheckVisual()

local VerifyBtn = Instance.new("TextButton")
VerifyBtn.Size = UDim2.new(1, -168, 0, 42)
VerifyBtn.Position = UDim2.new(0, 20, 0, 162)
VerifyBtn.BackgroundColor3 = Color3.fromRGB(228, 186, 76)
VerifyBtn.Text = "ยืนยันคีย์"
VerifyBtn.Font = Enum.Font.GothamBold
VerifyBtn.TextSize = 13
VerifyBtn.TextColor3 = Color3.fromRGB(14, 12, 8)
VerifyBtn.BorderSizePixel = 0
VerifyBtn.Parent = Card
Instance.new("UICorner", VerifyBtn).CornerRadius = UDim.new(0, 10)

local GetKeyBtn = Instance.new("TextButton")
GetKeyBtn.Size = UDim2.fromOffset(122, 36)
GetKeyBtn.Position = UDim2.new(1, -142, 0, 165)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
GetKeyBtn.Text = "รับคีย์"
GetKeyBtn.Font = Enum.Font.GothamBold
GetKeyBtn.TextSize = 11.5
GetKeyBtn.TextColor3 = Color3.fromRGB(255, 232, 154)
GetKeyBtn.BorderSizePixel = 0
GetKeyBtn.Parent = Card
Instance.new("UICorner", GetKeyBtn).CornerRadius = UDim.new(0, 9)
local GetKeyStroke = Instance.new("UIStroke", GetKeyBtn)
GetKeyStroke.Color = Color3.fromRGB(228, 186, 76)
GetKeyStroke.Thickness = 1
GetKeyStroke.Transparency = 0.45

local Foot = Instance.new("TextLabel")
Foot.Size = UDim2.new(1, -40, 0, 18)
Foot.Position = UDim2.fromOffset(20, 214)
Foot.BackgroundTransparency = 1
Foot.Text = "รันใหม่จะเด้งหน้านี้ทุกครั้ง • กดลบรหัส 2 ครั้งเพื่อยืนยัน"
Foot.Font = Enum.Font.Gotham
Foot.TextSize = 10.5
Foot.TextColor3 = Color3.fromRGB(150, 148, 144)
Foot.TextXAlignment = Enum.TextXAlignment.Center
Foot.Parent = Card

GetKeyBtn.MouseButton1Click:Connect(function()
    if type(setclipboard) == "function" then
        pcall(setclipboard, KEYAUTH_CFG.DISCORD_INVITE)
        Status.Text = "คัดลอกลิงก์รับคีย์แล้ว"
        Status.TextColor3 = Color3.fromRGB(255, 232, 154)
    else
        Status.Text = "ลิงก์: " .. KEYAUTH_CFG.DISCORD_INVITE
        Status.TextColor3 = Color3.fromRGB(175, 172, 166)
    end
end)

CheckRow.MouseButton1Click:Connect(function()
    saveChecked = not saveChecked
    RefreshCheckVisual()
    if saveChecked then
        local k = Box.Text:gsub("^%s+", ""):gsub("%s+$", "")
        if k ~= "" then
            if SaveKey(k) then
                Status.Text = "ติ๊กเซฟรหัสไว้แล้ว"
                Status.TextColor3 = Color3.fromRGB(70, 220, 120)
            else
                Status.Text = "ตัวรันไม่รองรับการเซฟไฟล์"
                Status.TextColor3 = Color3.fromRGB(235, 75, 90)
            end
        else
            Status.Text = "เปิดเซฟรหัสแล้ว"
            Status.TextColor3 = Color3.fromRGB(255, 232, 154)
        end
    else
        ClearSavedKey()
        Status.Text = "ปิดการจำรหัสแล้ว"
        Status.TextColor3 = Color3.fromRGB(175, 172, 166)
    end
end)

local clearArmed = false
local clearToken = 0
ClearBtn.MouseButton1Click:Connect(function()
    if not clearArmed then
        clearArmed = true
        clearToken += 1
        local tok = clearToken
        ClearBtn.Text = "กดย้ำเพื่อลบ"
        ClearBtn.BackgroundColor3 = Color3.fromRGB(185, 45, 60)
        ClearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        Status.Text = "กดลบรหัสอีกครั้งเพื่อยืนยัน"
        Status.TextColor3 = Color3.fromRGB(255, 190, 80)
        task.delay(3, function()
            if clearArmed and tok == clearToken and ClearBtn.Parent then
                clearArmed = false
                ClearBtn.Text = "ลบรหัส"
                ClearBtn.BackgroundColor3 = Color3.fromRGB(26, 16, 20)
                ClearBtn.TextColor3 = Color3.fromRGB(235, 75, 90)
            end
        end)
        return
    end
    clearArmed = false
    clearToken += 1
    ClearBtn.Text = "ลบรหัส"
    ClearBtn.BackgroundColor3 = Color3.fromRGB(26, 16, 20)
    ClearBtn.TextColor3 = Color3.fromRGB(235, 75, 90)
    saveChecked = false
    RefreshCheckVisual()
    ClearSavedKey()
    Box.Text = ""
    Status.Text = "ลบรหัสที่เซฟไว้แล้ว"
    Status.TextColor3 = Color3.fromRGB(235, 75, 90)
end)

local busy = false
VerifyBtn.MouseButton1Click:Connect(function()
    if busy then return end
    busy = true
    VerifyBtn.Text = "กำลังตรวจ..."
    Status.Text = "กำลังตรวจสอบกับ KeyAuth"
    Status.TextColor3 = Color3.fromRGB(255, 232, 154)
    task.spawn(function()
        local rawKey = Box.Text:gsub("^%s+", ""):gsub("%s+$", "")
        local ok, res = ValidateKeyAuth(rawKey)
        if ok then
            if saveChecked then SaveKey(rawKey) end
            Status.Text = "ผ่านแล้ว"
            Status.TextColor3 = Color3.fromRGB(70, 220, 120)
            task.wait(0.35)
            if Gui and Gui.Parent then Gui:Destroy() end
            OnKeyVerified(rawKey, res)
        else
            Status.Text = tostring(res)
            Status.TextColor3 = Color3.fromRGB(235, 75, 90)
            VerifyBtn.Text = "ยืนยันคีย์"
            busy = false
        end
    end)
end)
