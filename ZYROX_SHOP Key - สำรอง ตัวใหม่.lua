local Services = {
	Players = game:GetService("Players"),
	TweenService = game:GetService("TweenService"),
	UserInputService = game:GetService("UserInputService"),
	HttpService = game:GetService("HttpService"),
	RbxAnalyticsService = game:GetService("RbxAnalyticsService")
}

local Player = Services.Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Config = {
	BrandName = "ZYROX SHOP",
	BadgeText = "VIP LUXURY",
	Tagline = "รับประกันคุณภาพความPREMIUM และบริการหลังการขาย",
	GetKeyUrl = "https://your-zyrox-key-site.com",
	DiscordUrl = "https://discord.gg/your-zyrox-invite",
	MainScriptUrl = "https://raw.githubusercontent.com/zyrox5564-a11y/ZEROX/refs/heads/main/ZYROX_SHOP%20Script.lua",
	SaveFileName = "ZYROX_SHOP_SavedKey.txt",
	ParticleCount = 20,
	ParticleSpeed = 45,
	UseSavedKeyAutoFill = true,

	KeyAuth = {
		Enabled = true,
		ApiUrl = "https://keyauth.win/api/1.3/",
		Name = "Zyrox5564's Application",
		OwnerId = "rBRhwo34mS",
		Version = "1.0"
	}
}

local Colors = {
	Background = Color3.fromRGB(13, 13, 17),
	Surface = Color3.fromRGB(23, 21, 17),
	Primary = Color3.fromRGB(54, 43, 20),
	SubmitDim = Color3.fromRGB(36, 32, 24),
	SubmitActive = Color3.fromRGB(92, 69, 22),
	HoverSubmitDim = Color3.fromRGB(48, 42, 30),
	HoverSubmitActive = Color3.fromRGB(122, 92, 30),
	Border = Color3.fromRGB(132, 105, 40),
	TextPrimary = Color3.fromRGB(252, 245, 222),
	TextSecondary = Color3.fromRGB(178, 160, 116),
	Success = Color3.fromRGB(46, 175, 115),
	Error = Color3.fromRGB(224, 68, 68),
	Warning = Color3.fromRGB(236, 176, 56),
	Discord = Color3.fromRGB(42, 49, 96),
	GetKey = Color3.fromRGB(178, 135, 34),
	HoverDiscord = Color3.fromRGB(56, 65, 124),
	HoverGetKey = Color3.fromRGB(214, 166, 46),
	GoldBright = Color3.fromRGB(255, 226, 128),
	GoldGlow = Color3.fromRGB(214, 175, 55),
	GoldDeep = Color3.fromRGB(122, 90, 24)
}

local BASE_W, BASE_H = 420, 540

local State = {
	IsLoading = false,
	IsClosing = false,
	SaveEnabled = false,
	SessionId = nil,
	TargetScale = 1,
	Particles = {},
	Animations = {},
	IsDestroyed = false,
	MousePosition = { X = 0, Y = 0 },
	HoverGeneration = {},
	SubmitHovered = false
}

local UI = {}
local Connections = {}

local function TrackConn(conn)
	if conn then table.insert(Connections, conn) end
	return conn
end

local function CleanupConnections()
	for _, conn in ipairs(Connections) do
		pcall(function() conn:Disconnect() end)
	end
	table.clear(Connections)
end

local function GetGuiParent()
	local ok, hui = pcall(function()
		return gethui and gethui()
	end)
	if ok and hui then return hui end
	return PlayerGui
end

local function ComputeResponsiveScale()
	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local padX = vp.X < 600 and 24 or 48
	local padY = vp.Y < 600 and 24 or 48
	local sx = (vp.X - padX) / BASE_W
	local sy = (vp.Y - padY) / BASE_H
	return math.clamp(math.min(sx, sy, 1), 0.45, 1)
end

local function ApplyResponsiveScale(animate)
	if not UI.Scale or State.IsDestroyed then return end
	local s = ComputeResponsiveScale()
	State.TargetScale = s
	if State.IsClosing then return end
	if animate then
		Services.TweenService:Create(UI.Scale, TweenInfo.new(0.18, Enum.EasingStyle.Quad), { Scale = s }):Play()
	else
		UI.Scale.Scale = s
	end
end

local function GetHWID()
	local ok, hwid = pcall(function()
		return Services.RbxAnalyticsService:GetClientId()
	end)
	if ok and type(hwid) == "string" and hwid ~= "" then
		return hwid
	end
	return tostring(Player.UserId)
end

local function HttpPostForm(url, fields)
	local queryParts = {}
	for k, v in pairs(fields) do
		table.insert(queryParts, Services.HttpService:UrlEncode(tostring(k)) .. "=" .. Services.HttpService:UrlEncode(tostring(v)))
	end
	local body = table.concat(queryParts, "&")

	local reqFunc = (syn and syn.request) or http_request or request or (http and http.request)
	if type(reqFunc) == "function" then
		local ok, res = pcall(function()
			return reqFunc({
				Url = url,
				Method = "POST",
				Headers = { ["Content-Type"] = "application/x-www-form-urlencoded" },
				Body = body
			})
		end)
		if ok and res and res.Body then
			return true, res.Body
		end
		return false, "HTTP request ล้มเหลว"
	end

	local ok, res = pcall(function()
		local hg = game.HttpGet
		if type(hg) ~= "function" then error("HttpGet unavailable") end
		return hg(game, url .. "?" .. body)
	end)
	if ok and res then
		return true, res
	end
	return false, "Executor ไม่รองรับ HTTP request"
end

local function SaveKeyLocal(key)
	pcall(function()
		if type(writefile) == "function" then
			writefile(Config.SaveFileName, key)
		end
	end)
end

local function LoadKeyLocal()
	local ok, content = pcall(function()
		if type(isfile) == "function" and type(readfile) == "function" and isfile(Config.SaveFileName) then
			return readfile(Config.SaveFileName)
		end
	end)
	if ok and type(content) == "string" then
		return content:gsub("%s+", "")
	end
	return ""
end

local function ClearKeyLocal()
	pcall(function()
		if type(delfile) == "function" and type(isfile) == "function" and isfile(Config.SaveFileName) then
			delfile(Config.SaveFileName)
		end
	end)
end

local function ShowStatus(message, statusType)
	if not UI.Status or State.IsDestroyed then return end
	UI.Status.Text = message
	if statusType == "success" then
		UI.Status.TextColor3 = Colors.Success
	elseif statusType == "error" then
		UI.Status.TextColor3 = Colors.Error
	else
		UI.Status.TextColor3 = Colors.Warning
	end
	UI.Status.TextTransparency = 1
	Services.TweenService:Create(UI.Status, TweenInfo.new(0.22, Enum.EasingStyle.Quad), { TextTransparency = 0 }):Play()
end

local function ClearStatus()
	if UI.Status and not State.IsDestroyed then
		Services.TweenService:Create(UI.Status, TweenInfo.new(0.18, Enum.EasingStyle.Quad), { TextTransparency = 1 }):Play()
	end
end

local function RefreshSaveCheckboxUI()
	if not UI.SaveCheck then return end
	if State.SaveEnabled then
		UI.SaveCheck.Box.BackgroundColor3 = Colors.GetKey
		UI.SaveCheck.BoxStroke.Color = Colors.GoldBright
		UI.SaveCheck.Mark.Text = "✓"
		UI.SaveCheck.Mark.TextColor3 = Colors.Background
	else
		UI.SaveCheck.Box.BackgroundColor3 = Colors.Surface
		UI.SaveCheck.BoxStroke.Color = Colors.Border
		UI.SaveCheck.Mark.Text = ""
	end
end

local function RefreshSubmitButtonState()
	if not UI.Buttons or not UI.Buttons.Submit or not UI.Input then return end
	local hasText = UI.Input.TextBox.Text:gsub("%s+", "") ~= ""
	local submit = UI.Buttons.Submit
	local stroke = UI.Buttons.SubmitStroke

	local targetColor
	if hasText then
		targetColor = State.SubmitHovered and Colors.HoverSubmitActive or Colors.SubmitActive
	else
		targetColor = State.SubmitHovered and Colors.HoverSubmitDim or Colors.SubmitDim
	end

	Services.TweenService:Create(submit, TweenInfo.new(0.16, Enum.EasingStyle.Quad), { BackgroundColor3 = targetColor }):Play()
	Services.TweenService:Create(submit, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {
		TextColor3 = hasText and Colors.TextPrimary or Colors.TextSecondary
	}):Play()

	if stroke then
		Services.TweenService:Create(stroke, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {
			Color = hasText and Colors.GoldBright or Colors.Border,
			Transparency = hasText and 0.15 or 0.6
		}):Play()
	end
end

local function SetLoading(isLoading)
	State.IsLoading = isLoading
	if not UI.Buttons or State.IsDestroyed then return end

	UI.Buttons.Loading.Container.Visible = isLoading
	UI.Buttons.Submit.Active = not isLoading
	UI.Input.TextBox.TextEditable = not isLoading

	if isLoading then
		UI.Buttons.Submit.Text = ""
		local tween = Services.TweenService:Create(
			UI.Buttons.Loading.Spinner,
			TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
			{ Rotation = 360 }
		)
		tween:Play()
		State.Animations.SpinTween = tween
	else
		UI.Buttons.Submit.Text = "Verify Access Key"
		if State.Animations.SpinTween then
			State.Animations.SpinTween:Cancel()
			UI.Buttons.Loading.Spinner.Rotation = 0
		end
		RefreshSubmitButtonState()
	end
end

local function DestroyGUI(callbackAfter)
	if State.IsClosing or State.IsDestroyed then return end
	State.IsClosing = true
	State.IsDestroyed = true

	CleanupConnections()

	if State.Animations.SpinTween then
		State.Animations.SpinTween:Cancel()
	end

	local backdrop = UI.Backdrop

	if UI.Scale and UI.Scale.Parent then
		local t1 = Services.TweenService:Create(
			UI.Scale,
			TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In),
			{ Scale = 0.01 }
		)
		t1:Play()
		if backdrop and backdrop.Parent then
			Services.TweenService:Create(backdrop, TweenInfo.new(0.2, Enum.EasingStyle.Quad), { BackgroundTransparency = 1 }):Play()
		end
		t1.Completed:Wait()
	end

	if UI.ScreenGui and UI.ScreenGui.Parent then
		UI.ScreenGui:Destroy()
	end

	if callbackAfter then
		callbackAfter()
	end
end

local function CopyToClipboard(text, okMsg)
	local copied = pcall(function()
		if type(setclipboard) == "function" then
			setclipboard(text)
		else
			error("no clipboard")
		end
	end)
	if copied then
		ShowStatus(okMsg, "success")
	else
		ShowStatus("คัดลอกไม่ได้: " .. text, "warning")
	end
end

local function KeyAuthInit()
	local ka = Config.KeyAuth
	if ka.OwnerId == "" or ka.OwnerId == "YOUR_OWNER_ID" then
		return false, "ยังไม่ได้ตั้งค่า KeyAuth OwnerId"
	end

	local ok, raw = HttpPostForm(ka.ApiUrl, {
		type = "init",
		name = ka.Name,
		ownerid = ka.OwnerId,
		ver = ka.Version
	})
	if not ok then
		return false, raw
	end

	local decodedOk, data = pcall(function()
		return Services.HttpService:JSONDecode(raw)
	end)
	if not decodedOk or type(data) ~= "table" then
		return false, "อ่านผลลัพธ์ KeyAuth Init ไม่ได้"
	end

	if data.success then
		State.SessionId = data.sessionid
		return true, "พร้อมตรวจสอบคีย์"
	end

	return false, data.message or "KeyAuth Init ไม่สำเร็จ"
end

local function ValidateKey(key)
	local ka = Config.KeyAuth
	if not State.SessionId then
		local initOk, initMsg = KeyAuthInit()
		if not initOk then
			return false, initMsg
		end
	end

	local ok, raw = HttpPostForm(ka.ApiUrl, {
		type = "license",
		key = key,
		hwid = GetHWID(),
		sessionid = State.SessionId,
		name = ka.Name,
		ownerid = ka.OwnerId
	})
	if not ok then
		return false, raw
	end

	local decodedOk, data = pcall(function()
		return Services.HttpService:JSONDecode(raw)
	end)
	if not decodedOk or type(data) ~= "table" then
		return false, "อ่านผลลัพธ์ KeyAuth ไม่ได้"
	end

	if data.success then
		return true, "คีย์ถูกต้อง กำลังเข้าสู่ ZYROX SHOP"
	end

	if tostring(data.message or ""):lower():find("session") then
		State.SessionId = nil
		local retryInit = select(1, KeyAuthInit())
		if retryInit then
			local ok2, raw2 = HttpPostForm(ka.ApiUrl, {
				type = "license",
				key = key,
				hwid = GetHWID(),
				sessionid = State.SessionId,
				name = ka.Name,
				ownerid = ka.OwnerId
			})
			if ok2 then
				local dOk, d2 = pcall(function()
					return Services.HttpService:JSONDecode(raw2)
				end)
				if dOk and type(d2) == "table" and d2.success then
					return true, "คีย์ถูกต้อง กำลังเข้าสู่ ZYROX SHOP"
				end
			end
		end
	end

	return false, data.message or "คีย์ไม่ถูกต้องหรือหมดอายุ"
end

local function FetchMainScript(url)
	if type(url) ~= "string" or url == "" then
		return nil, "MainScriptUrl ว่าง"
	end

	local body = nil
	local reqFunc = (syn and syn.request) or http_request or request or (http and http.request)
	if type(reqFunc) == "function" then
		local okReq, res = pcall(function()
			return reqFunc({ Url = url, Method = "GET" })
		end)
		if okReq and type(res) == "table" and type(res.Body) == "string" and res.Body ~= "" then
			body = res.Body
		end
	end

	if not body then
		local hg = game.HttpGet
		if type(hg) ~= "function" then
			return nil, "HttpGet ไม่พร้อมใช้งาน"
		end
		local okGet, res = pcall(function()
			return hg(game, url)
		end)
		if not okGet or type(res) ~= "string" or res == "" then
			return nil, "ดาวน์โหลดสคริปต์หลักไม่สำเร็จ"
		end
		body = res
	end

	local loader = loadstring or (getgenv and getgenv().loadstring)
	if type(loader) ~= "function" then
		return nil, "loadstring ไม่พร้อมใช้งาน"
	end

	local fn, loadErr = loader(body)
	if type(fn) ~= "function" then
		return nil, tostring(loadErr or "คอมไพล์สคริปต์หลักไม่สำเร็จ")
	end
	return fn
end

local function OnKeyVerified(key)
	if State.SaveEnabled and key ~= "" then
		SaveKeyLocal(key)
	end
	DestroyGUI(function()
		local fn, err = FetchMainScript(Config.MainScriptUrl)
		if not fn then
			warn("[ZYROX SHOP] โหลดสคริปต์หลักไม่สำเร็จ: " .. tostring(err))
			return
		end
		local ok, runErr = pcall(fn)
		if not ok then
			warn("[ZYROX SHOP] รันสคริปต์หลักไม่สำเร็จ: " .. tostring(runErr))
		end
	end)
end

local function AttemptVerify()
	if State.IsLoading or State.IsDestroyed then return end
	local key = UI.Input.TextBox.Text:gsub("%s+", "")
	if key == "" then
		ShowStatus("กรุณากรอก Access Key", "error")
		return
	end

	SetLoading(true)
	ShowStatus("กำลังตรวจสอบคีย์กับ KeyAuth...", "warning")

	task.spawn(function()
		local valid, msg = ValidateKey(key)
		if State.IsDestroyed then return end
		SetLoading(false)

		if valid then
			ShowStatus(msg, "success")
			task.wait(0.55)
			OnKeyVerified(key)
		else
			ShowStatus(msg, "error")
		end
	end)
end

local function CreateMainGUI()
	local gui = Instance.new("ScreenGui")
	gui.Name = "ZYROX_KeySystemGUI"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 100
	gui.Parent = GetGuiParent()
	UI.ScreenGui = gui
	return gui
end

local function CreateBackdrop(parent)
	local backdrop = Instance.new("Frame")
	backdrop.Name = "Backdrop"
	backdrop.Size = UDim2.fromScale(1, 1)
	backdrop.BackgroundColor3 = Color3.new(0, 0, 0)
	backdrop.BackgroundTransparency = 0.18
	backdrop.BorderSizePixel = 0
	backdrop.ZIndex = 100
	backdrop.Parent = parent
	UI.Backdrop = backdrop
	return backdrop
end

local function CreateParticleContainer(parent)
	local container = Instance.new("Frame")
	container.Size = UDim2.fromScale(1, 1)
	container.BackgroundTransparency = 1
	container.ZIndex = 105
	container.Parent = parent
	UI.ParticleContainer = container
end

local function CreateContainer(parent)
	local container = Instance.new("Frame")
	container.Name = "MainContainer"
	container.AnchorPoint = Vector2.new(0.5, 0.5)
	container.Size = UDim2.fromOffset(BASE_W, BASE_H)
	container.Position = UDim2.fromScale(0.5, 0.5)
	container.BackgroundColor3 = Colors.Background
	container.BorderSizePixel = 0
	container.ClipsDescendants = false
	container.ZIndex = 110
	container.Parent = parent

	local scale = Instance.new("UIScale")
	scale.Scale = 0.01
	scale.Parent = container
	UI.Scale = scale

	Instance.new("UICorner", container).CornerRadius = UDim.new(0, 22)
	local stroke = Instance.new("UIStroke", container)
	stroke.Color = Colors.Border
	stroke.Thickness = 1.2
	stroke.Transparency = 0.25

	local closeBtn = Instance.new("TextButton")
	closeBtn.Name = "CloseButton"
	closeBtn.Size = UDim2.fromOffset(32, 32)
	closeBtn.Position = UDim2.new(1, -48, 0, 16)
	closeBtn.BackgroundColor3 = Colors.Surface
	closeBtn.BorderSizePixel = 0
	closeBtn.Text = "×"
	closeBtn.TextColor3 = Colors.TextSecondary
	closeBtn.TextSize = 20
	closeBtn.Font = Enum.Font.GothamBold
	closeBtn.AutoButtonColor = false
	closeBtn.ZIndex = 120
	closeBtn.Parent = container
	Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)

	local closeStroke = Instance.new("UIStroke", closeBtn)
	closeStroke.Color = Colors.Border
	closeStroke.Thickness = 1
	closeStroke.Transparency = 0.4

	TrackConn(closeBtn.MouseEnter:Connect(function()
		Services.TweenService:Create(closeBtn, TweenInfo.new(0.14), { BackgroundColor3 = Colors.Error, TextColor3 = Color3.new(1, 1, 1) }):Play()
		Services.TweenService:Create(closeStroke, TweenInfo.new(0.14), { Color = Colors.Error, Transparency = 0 }):Play()
	end))
	TrackConn(closeBtn.MouseLeave:Connect(function()
		Services.TweenService:Create(closeBtn, TweenInfo.new(0.14), { BackgroundColor3 = Colors.Surface, TextColor3 = Colors.TextSecondary }):Play()
		Services.TweenService:Create(closeStroke, TweenInfo.new(0.14), { Color = Colors.Border, Transparency = 0.4 }):Play()
	end))
	TrackConn(closeBtn.MouseButton1Click:Connect(function()
		DestroyGUI()
	end))

	UI.Container = container
	UI.CloseButton = closeBtn
	return container
end

local function CreateAnimatedBorder(parent)
	local border = Instance.new("Frame")
	border.Size = UDim2.new(1, 6, 1, 6)
	border.Position = UDim2.fromOffset(-3, -3)
	border.BackgroundTransparency = 1
	border.ZIndex = 109
	border.Parent = parent

	Instance.new("UICorner", border).CornerRadius = UDim.new(0, 25)
	local stroke = Instance.new("UIStroke", border)
	stroke.Color = Colors.GoldBright
	stroke.Thickness = 2
	stroke.Transparency = 0.15

	local gradient = Instance.new("UIGradient", stroke)
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Colors.GoldDeep),
		ColorSequenceKeypoint.new(0.25, Colors.GoldBright),
		ColorSequenceKeypoint.new(0.5, Colors.GoldGlow),
		ColorSequenceKeypoint.new(0.75, Colors.GoldBright),
		ColorSequenceKeypoint.new(1, Colors.GoldDeep)
	})
	gradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.7),
		NumberSequenceKeypoint.new(0.25, 0.05),
		NumberSequenceKeypoint.new(0.75, 0.05),
		NumberSequenceKeypoint.new(1, 0.7)
	})
	UI.AnimatedBorder = { Frame = border, Gradient = gradient }
end

local function CreateHeader(parent)
	local header = Instance.new("Frame")
	header.Size = UDim2.new(1, 0, 0, 96)
	header.BackgroundTransparency = 1
	header.ZIndex = 111
	header.Parent = parent

	local iconContainer = Instance.new("Frame")
	iconContainer.Size = UDim2.fromOffset(60, 60)
	iconContainer.Position = UDim2.new(0.5, -30, 0, 24)
	iconContainer.BackgroundColor3 = Colors.Surface
	iconContainer.BorderSizePixel = 0
	iconContainer.ZIndex = 112
	iconContainer.Parent = header
	Instance.new("UICorner", iconContainer).CornerRadius = UDim.new(0, 16)

	local stroke = Instance.new("UIStroke", iconContainer)
	stroke.Color = Colors.GoldBright
	stroke.Thickness = 1.8
	stroke.Transparency = 0.1

	local strokeGrad = Instance.new("UIGradient", stroke)
	strokeGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Colors.GoldDeep),
		ColorSequenceKeypoint.new(0.5, Colors.GoldBright),
		ColorSequenceKeypoint.new(1, Colors.GoldGlow)
	})

	local letter = Instance.new("TextLabel")
	letter.Size = UDim2.fromScale(1, 1)
	letter.BackgroundTransparency = 1
	letter.Text = "Z"
	letter.TextColor3 = Colors.GoldBright
	letter.TextSize = 34
	letter.Font = Enum.Font.GothamBold
	letter.ZIndex = 113
	letter.Parent = iconContainer

	local textGrad = Instance.new("UIGradient", letter)
	textGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Colors.GoldBright),
		ColorSequenceKeypoint.new(0.5, Colors.GoldGlow),
		ColorSequenceKeypoint.new(1, Colors.GoldDeep)
	})
	textGrad.Rotation = 90
end

local function CreateContent(parent)
	local content = Instance.new("Frame")
	content.Size = UDim2.new(1, -64, 0, 410)
	content.Position = UDim2.fromOffset(32, 112)
	content.BackgroundTransparency = 1
	content.ZIndex = 111
	content.Parent = parent

	local badge = Instance.new("TextLabel")
	badge.Size = UDim2.fromOffset(124, 20)
	badge.Position = UDim2.new(0.5, -62, 0, 0)
	badge.BackgroundColor3 = Colors.Primary
	badge.BorderSizePixel = 0
	badge.Text = Config.BadgeText
	badge.TextColor3 = Colors.GoldBright
	badge.TextSize = 10
	badge.Font = Enum.Font.GothamBold
	badge.ZIndex = 112
	badge.Parent = content
	Instance.new("UICorner", badge).CornerRadius = UDim.new(1, 0)
	local badgeStroke = Instance.new("UIStroke", badge)
	badgeStroke.Color = Colors.Border
	badgeStroke.Thickness = 0.8
	badgeStroke.Transparency = 0.3

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 32)
	title.Position = UDim2.fromOffset(0, 24)
	title.BackgroundTransparency = 1
	title.Text = Config.BrandName
	title.TextColor3 = Colors.TextPrimary
	title.TextSize = 25
	title.Font = Enum.Font.GothamBold
	title.ZIndex = 112
	title.Parent = content

	local subtitle = Instance.new("TextLabel")
	subtitle.Size = UDim2.new(1, 0, 0, 36)
	subtitle.Position = UDim2.fromOffset(0, 56)
	subtitle.BackgroundTransparency = 1
	subtitle.Text = Config.Tagline
	subtitle.TextColor3 = Colors.TextSecondary
	subtitle.TextSize = 13
	subtitle.Font = Enum.Font.Gotham
	subtitle.TextWrapped = true
	subtitle.ZIndex = 112
	subtitle.Parent = content

	local divider = Instance.new("Frame")
	divider.Size = UDim2.new(0.75, 0, 0, 1)
	divider.Position = UDim2.new(0.125, 0, 0, 98)
	divider.BackgroundColor3 = Colors.GoldGlow
	divider.BackgroundTransparency = 0.65
	divider.BorderSizePixel = 0
	divider.ZIndex = 112
	divider.Parent = content

	UI.Content = content
	return content
end

local function CreateInputSection(parent)
	local section = Instance.new("Frame")
	section.Size = UDim2.new(1, 0, 0, 92)
	section.Position = UDim2.fromOffset(0, 112)
	section.BackgroundTransparency = 1
	section.ZIndex = 112
	section.Parent = parent

	local inputContainer = Instance.new("Frame")
	inputContainer.Size = UDim2.new(1, 0, 0, 52)
	inputContainer.BackgroundColor3 = Colors.Surface
	inputContainer.BorderSizePixel = 0
	inputContainer.ClipsDescendants = true
	inputContainer.ZIndex = 113
	inputContainer.Parent = section
	Instance.new("UICorner", inputContainer).CornerRadius = UDim.new(0, 12)

	local stroke = Instance.new("UIStroke", inputContainer)
	stroke.Color = Colors.Border
	stroke.Thickness = 1.2
	stroke.Transparency = 0.3

	local textInput = Instance.new("TextBox")
	textInput.Size = UDim2.new(1, -20, 1, 0)
	textInput.Position = UDim2.fromOffset(10, 0)
	textInput.BackgroundTransparency = 1
	textInput.Text = ""
	textInput.PlaceholderText = "Enter ZYROX access key"
	textInput.TextColor3 = Colors.TextPrimary
	textInput.PlaceholderColor3 = Colors.TextSecondary
	textInput.TextSize = 13
	textInput.Font = Enum.Font.Gotham
	textInput.TextXAlignment = Enum.TextXAlignment.Left
	textInput.ClearTextOnFocus = false
	textInput.ZIndex = 114
	textInput.Parent = inputContainer

	local saveRow = Instance.new("TextButton")
	saveRow.Size = UDim2.fromOffset(115, 24)
	saveRow.Position = UDim2.fromOffset(0, 58)
	saveRow.BackgroundTransparency = 1
	saveRow.Text = ""
	saveRow.AutoButtonColor = false
	saveRow.ZIndex = 114
	saveRow.Parent = section

	local checkBox = Instance.new("Frame")
	checkBox.Size = UDim2.fromOffset(18, 18)
	checkBox.Position = UDim2.fromOffset(0, 3)
	checkBox.BackgroundColor3 = Colors.Surface
	checkBox.BorderSizePixel = 0
	checkBox.ZIndex = 115
	checkBox.Parent = saveRow
	Instance.new("UICorner", checkBox).CornerRadius = UDim.new(0, 5)

	local boxStroke = Instance.new("UIStroke", checkBox)
	boxStroke.Color = Colors.Border
	boxStroke.Thickness = 1.2

	local checkMark = Instance.new("TextLabel")
	checkMark.Size = UDim2.fromScale(1, 1)
	checkMark.BackgroundTransparency = 1
	checkMark.Text = ""
	checkMark.TextColor3 = Colors.Background
	checkMark.TextSize = 13
	checkMark.Font = Enum.Font.GothamBold
	checkMark.ZIndex = 116
	checkMark.Parent = checkBox

	local saveLabel = Instance.new("TextLabel")
	saveLabel.Size = UDim2.new(1, -24, 1, 0)
	saveLabel.Position = UDim2.fromOffset(24, 0)
	saveLabel.BackgroundTransparency = 1
	saveLabel.Text = "Save Key"
	saveLabel.TextColor3 = Colors.TextSecondary
	saveLabel.TextSize = 12
	saveLabel.Font = Enum.Font.Gotham
	saveLabel.TextXAlignment = Enum.TextXAlignment.Left
	saveLabel.ZIndex = 115
	saveLabel.Parent = saveRow

	local clearBtn = Instance.new("TextButton")
	clearBtn.Size = UDim2.fromOffset(50, 22)
	clearBtn.Position = UDim2.new(1, -50, 0, 59)
	clearBtn.BackgroundTransparency = 1
	clearBtn.Text = "Clear"
	clearBtn.TextColor3 = Colors.Error
	clearBtn.TextSize = 12
	clearBtn.Font = Enum.Font.GothamMedium
	clearBtn.AutoButtonColor = false
	clearBtn.TextXAlignment = Enum.TextXAlignment.Right
	clearBtn.ZIndex = 114
	clearBtn.Parent = section

	UI.Input = { TextBox = textInput, Stroke = stroke }
	UI.SaveCheck = { Button = saveRow, Box = checkBox, BoxStroke = boxStroke, Mark = checkMark }
	UI.ClearButton = clearBtn
end

local function MakeButton(parent, pos, size, text, bgColor, zIndex, withGoldStroke)
	local btn = Instance.new("TextButton")
	btn.Position = pos
	btn.Size = size
	btn.BackgroundColor3 = bgColor
	btn.BorderSizePixel = 0
	btn.Text = text
	btn.TextColor3 = Colors.TextPrimary
	btn.TextSize = 14
	btn.Font = Enum.Font.GothamMedium
	btn.AutoButtonColor = false
	btn.ZIndex = zIndex
	btn.Parent = parent
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 11)

	local st = nil
	if withGoldStroke then
		st = Instance.new("UIStroke", btn)
		st.Color = Colors.GoldGlow
		st.Thickness = 1.2
		st.Transparency = 0.35
	end
	return btn, st
end

local function BindHover(btn, hoverColor, baseColor)
	local id = tostring(btn)
	TrackConn(btn.MouseEnter:Connect(function()
		State.HoverGeneration[id] = (State.HoverGeneration[id] or 0) + 1
		Services.TweenService:Create(btn, TweenInfo.new(0.15, Enum.EasingStyle.Quad), { BackgroundColor3 = hoverColor }):Play()
	end))
	TrackConn(btn.MouseLeave:Connect(function()
		local gen = (State.HoverGeneration[id] or 0) + 1
		State.HoverGeneration[id] = gen
		Services.TweenService:Create(btn, TweenInfo.new(0.15, Enum.EasingStyle.Quad), { BackgroundColor3 = baseColor }):Play()
	end))
end

local function CreateButtons(parent)
	local submit, submitStroke = MakeButton(parent, UDim2.fromOffset(0, 212), UDim2.new(1, 0, 0, 48), "Verify Access Key", Colors.SubmitDim, 113, true)
	submit.TextSize = 16

	TrackConn(submit.MouseEnter:Connect(function()
		State.SubmitHovered = true
		if not State.IsLoading then
			RefreshSubmitButtonState()
		end
	end))
	TrackConn(submit.MouseLeave:Connect(function()
		State.SubmitHovered = false
		if not State.IsLoading then
			RefreshSubmitButtonState()
		end
	end))

	local loadingContainer = Instance.new("Frame")
	loadingContainer.Size = UDim2.fromOffset(24, 24)
	loadingContainer.Position = UDim2.new(0.5, -12, 0.5, -12)
	loadingContainer.BackgroundTransparency = 1
	loadingContainer.Visible = false
	loadingContainer.ZIndex = 114
	loadingContainer.Parent = submit

	local spinner = Instance.new("Frame")
	spinner.Size = UDim2.fromScale(1, 1)
	spinner.BackgroundColor3 = Colors.GoldBright
	spinner.BorderSizePixel = 0
	spinner.ZIndex = 115
	spinner.Parent = loadingContainer
	Instance.new("UICorner", spinner).CornerRadius = UDim.new(1, 0)

	local row1 = Instance.new("Frame")
	row1.Size = UDim2.new(1, 0, 0, 44)
	row1.Position = UDim2.fromOffset(0, 272)
	row1.BackgroundTransparency = 1
	row1.ZIndex = 112
	row1.Parent = parent

	local getKey = MakeButton(row1, UDim2.fromScale(0, 0), UDim2.new(0.48, 0, 1, 0), "Get Key", Colors.GetKey, 113, false)
	local discord = MakeButton(row1, UDim2.fromScale(0.52, 0), UDim2.new(0.48, 0, 1, 0), "Discord", Colors.Discord, 113, false)

	BindHover(getKey, Colors.HoverGetKey, Colors.GetKey)
	BindHover(discord, Colors.HoverDiscord, Colors.Discord)

	UI.Buttons = {
		Submit = submit,
		SubmitStroke = submitStroke,
		GetKey = getKey,
		Discord = discord,
		Loading = { Container = loadingContainer, Spinner = spinner }
	}
end

local function CreateStatus(parent)
	local status = Instance.new("TextLabel")
	status.Size = UDim2.new(1, 0, 0, 60)
	status.Position = UDim2.fromOffset(0, 330)
	status.BackgroundTransparency = 1
	status.Text = ""
	status.TextColor3 = Colors.Error
	status.TextSize = 13
	status.Font = Enum.Font.Gotham
	status.TextWrapped = true
	status.ZIndex = 113
	status.Parent = parent
	UI.Status = status
end

local function CreateParticle()
	if State.IsDestroyed or not UI.ParticleContainer or not UI.ParticleContainer.Parent then return end
	local size = math.random(8, 18)
	local p = Instance.new("Frame")
	p.Size = UDim2.fromOffset(size, size)
	p.Position = UDim2.fromScale(math.random(), 1.1)
	p.BackgroundColor3 = Colors.GoldGlow
	p.BackgroundTransparency = 0.85
	p.BorderSizePixel = 0
	p.ZIndex = 106
	p.Parent = UI.ParticleContainer
	Instance.new("UICorner", p).CornerRadius = UDim.new(1, 0)

	table.insert(State.Particles, {
		frame = p,
		vx = (math.random() - 0.5) * 0.002,
		vy = -math.random(18, 38) / 10000,
		created = tick(),
		lifetime = math.random(20, 40)
	})
end

local function UpdateParticles()
	if State.IsDestroyed or not UI.ParticleContainer then return end
	for i = #State.Particles, 1, -1 do
		local item = State.Particles[i]
		local frame = item.frame
		if not frame or not frame.Parent or (tick() - item.created) > item.lifetime or frame.Position.Y.Scale < -0.2 then
			if frame then frame:Destroy() end
			table.remove(State.Particles, i)
		else
			local pos = frame.Position
			frame.Position = UDim2.fromScale((pos.X.Scale + item.vx) % 1, pos.Y.Scale + item.vy)
		end
	end
end

local function ConnectEvents()
	local cam = workspace.CurrentCamera
	if cam then
		TrackConn(cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
			ApplyResponsiveScale(false)
		end))
	end

	TrackConn(Services.UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			State.MousePosition.X = input.Position.X
			State.MousePosition.Y = input.Position.Y
		end
	end))

	TrackConn(UI.Input.TextBox.Focused:Connect(function()
		Services.TweenService:Create(UI.Input.Stroke, TweenInfo.new(0.16), { Color = Colors.GoldBright, Transparency = 0.05 }):Play()
	end))

	TrackConn(UI.Input.TextBox.FocusLost:Connect(function(enterPressed)
		Services.TweenService:Create(UI.Input.Stroke, TweenInfo.new(0.16), { Color = Colors.Border, Transparency = 0.3 }):Play()
		if enterPressed then
			AttemptVerify()
		end
	end))

	TrackConn(UI.Input.TextBox:GetPropertyChangedSignal("Text"):Connect(function()
		ClearStatus()
		if not State.IsLoading then
			RefreshSubmitButtonState()
		end
	end))

	TrackConn(UI.SaveCheck.Button.MouseButton1Click:Connect(function()
		State.SaveEnabled = not State.SaveEnabled
		RefreshSaveCheckboxUI()
		if State.SaveEnabled then
			local key = UI.Input.TextBox.Text:gsub("%s+", "")
			if key ~= "" then
				SaveKeyLocal(key)
				ShowStatus("เปิดบันทึกคีย์อัตโนมัติแล้ว", "success")
			else
				ShowStatus("เปิดติ๊กบันทึกคีย์แล้ว (จะบันทึกเมื่อกรอกคีย์)", "warning")
			end
		else
			ClearKeyLocal()
			ShowStatus("ปิดการบันทึกคีย์แล้ว", "warning")
		end
	end))

	TrackConn(UI.ClearButton.MouseEnter:Connect(function()
		Services.TweenService:Create(UI.ClearButton, TweenInfo.new(0.12), { TextColor3 = Color3.fromRGB(255, 115, 115) }):Play()
	end))
	TrackConn(UI.ClearButton.MouseLeave:Connect(function()
		Services.TweenService:Create(UI.ClearButton, TweenInfo.new(0.12), { TextColor3 = Colors.Error }):Play()
	end))
	TrackConn(UI.ClearButton.MouseButton1Click:Connect(function()
		UI.Input.TextBox.Text = ""
		ClearKeyLocal()
		ShowStatus("ล้างคีย์เรียบร้อย", "error")
		if not State.IsLoading then
			RefreshSubmitButtonState()
		end
	end))

	TrackConn(UI.Buttons.Submit.MouseButton1Click:Connect(AttemptVerify))

	TrackConn(UI.Buttons.GetKey.MouseButton1Click:Connect(function()
		CopyToClipboard(Config.GetKeyUrl, "คัดลอกลิงก์รับคีย์ ZYROX แล้ว")
	end))

	TrackConn(UI.Buttons.Discord.MouseButton1Click:Connect(function()
		CopyToClipboard(Config.DiscordUrl, "คัดลอกลิงก์ Discord ZYROX แล้ว")
	end))
end

local function StartLoops()
	task.spawn(function()
		for _ = 1, 10 do
			if State.IsDestroyed then break end
			CreateParticle()
			task.wait(0.05)
		end
		while not State.IsDestroyed and UI.ScreenGui.Parent do
			if #State.Particles < Config.ParticleCount then
				CreateParticle()
			end
			task.wait(0.8)
		end
	end)

	task.spawn(function()
		while not State.IsDestroyed and UI.ScreenGui.Parent do
			pcall(UpdateParticles)
			task.wait(1 / Config.ParticleSpeed)
		end
	end)

	task.spawn(function()
		while not State.IsDestroyed and UI.AnimatedBorder and UI.AnimatedBorder.Frame.Parent do
			local g = UI.AnimatedBorder.Gradient
			local startRot = g.Rotation
			local tw = Services.TweenService:Create(g, TweenInfo.new(4, Enum.EasingStyle.Linear), { Rotation = startRot + 360 })
			tw:Play()
			tw.Completed:Wait()
			if State.IsDestroyed or not g.Parent then break end
			g.Rotation = g.Rotation % 360
		end
	end)
end

local function Initialize()
	local gui = CreateMainGUI()
	local backdrop = CreateBackdrop(gui)
	CreateParticleContainer(backdrop)
	local container = CreateContainer(gui)
	CreateAnimatedBorder(container)
	CreateHeader(container)
	local content = CreateContent(container)
	CreateInputSection(content)
	CreateButtons(content)
	CreateStatus(content)

	if Config.UseSavedKeyAutoFill then
		local saved = LoadKeyLocal()
		if saved ~= "" then
			State.SaveEnabled = true
			UI.Input.TextBox.Text = saved
		end
	end
	RefreshSaveCheckboxUI()
	RefreshSubmitButtonState()

	ConnectEvents()
	StartLoops()

	ApplyResponsiveScale(false)
	UI.Scale.Scale = 0.01
	Services.TweenService:Create(
		UI.Scale,
		TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{ Scale = State.TargetScale }
	):Play()

	task.spawn(function()
		local ok, msg = KeyAuthInit()
		if not ok and not State.IsDestroyed then
			ShowStatus(msg, "warning")
		end
	end)
end

Initialize()
