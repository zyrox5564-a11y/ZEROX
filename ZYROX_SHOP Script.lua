-- ZYROX SHOP UI (Full Fixed + Telemetry Safe + FPS Guard + MinimizeBtn [-] + Device Guard PC/Mobile + Icons Fixed + Camera Safe)
local Players, UIS, TweenService, HttpService = game:GetService("Players"), game:GetService("UserInputService"), game:GetService("TweenService"), game:GetService("HttpService")
local MarketplaceService, RunService, StatsService = game:GetService("MarketplaceService"), game:GetService("RunService"), game:GetService("Stats")
local ReplicatedStorage, Lighting, VirtualUser, VIM = game:GetService("ReplicatedStorage"), game:GetService("Lighting"), game:GetService("VirtualUser"), game:GetService("VirtualInputManager")
local GuiService = game:GetService("GuiService")

local FNT = (function()
	local function E(n) local ok, v = pcall(function() return Enum.Font[n] end); return ok and v or Enum.Font.Gotham end
	return { R = E("Montserrat"), M = E("MontserratMedium"), B = E("MontserratBold") }
end)()

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local CONFIG_FILE = "ZYROX_SHOP_Config.json"

local DeviceInfo = (function()
	local touch, kb, mouse, isConsole = false, false, false, false
	pcall(function()
		touch = UIS.TouchEnabled == true
		kb = UIS.KeyboardEnabled == true
		mouse = UIS.MouseEnabled == true
	end)
	pcall(function() isConsole = GuiService:IsTenFootInterface() == true end)
	local isMobile = touch and (not isConsole) and (not (kb and mouse))
	return {
		IsMobile = isMobile,
		Label = isMobile and "Mobile" or (isConsole and "Console" or "PC"),
	}
end)()

local Defaults = {
	Aimbot = false, AimMode = "Camera", AlwaysAim = false, AimKey = "MouseButton2",
	SilentAim = false, AutoFire = false, VisibleOnly = false, AimPart = "Head",
	AimOffsetX = 0, AimOffsetY = 0, AimFOV = 90, AimSmooth = 0.2, AimMaxDist = 1000,
	ShowFOV = true, FOVColor = "E4BA4C",
	AutoMed = false, MedKeep = 2, HealAt = 60, MedDelay = 4.3,
	Recoil = false, RecoilStrength = 70, Spread = false, SpreadStrength = 60,
	FastPick = false, PickRange = 40, PickSpeed = 0.12,
	MoveBoost = false, MoveSpeed = 22, JumpBoost = false, JumpPowerVal = 62,
	FastReload = false, ReloadSpeed = 1.25,
	BoostFPS = "Default", FPSCap = 240,
	FarmZombieSilent = false, FarmBossSilent = false, FarmFOV = 160, FarmMaxDist = 800,
	ESPZombies = false, ZombieDist = 600, ZombieColor = "46E088", BossColor = "FF5A5A",
	ESPZombieName = false, ESPZombieHealth = false, ESPZombieDist = false,
	PVPSilentAim = false, PVPFOV = 160, PVPMaxDist = 900, PVPHeadChance = 100, PVPTeamCheck = false,
	BodyToHead = false, BodyToHeadPart = "Head", BodyToHeadPlayersOnly = false,
	CrosshairEnabled = false, CrosshairStyle = "กากบาท + จุด (Cross + Dot)", CrosshairSize = 12, CrosshairColor = "46E088",
	MobileAimbot = false, MobileADSLock = false, MobileLockBtn = false, MobileBtnMode = "กดค้าง (Hold)",
	MobileBtnSize = 68, MobileBtnX = 0.84, MobileBtnY = 0.52,
	ESPPlayers = true, ESPName = true, ESPHealth = true, ESPDist = true, ESPHighlight = true, ESPScale = 0.72,
	PlayerDist = 800, PlayerColor = "FF5A5A", HighlightColor = "FF5A5A", WallCheckColor = true, WallHighlightColor = "B464FF",
	ESPItems = true, ItemDist = 300, ItemColor = "FFD250",
	ToggleKey = "Insert", StatsVisible = true, UIScalePercent = 100,
	LastTab = "Home", WindowVisible = true, Maximized = false, CollapsedSections = "",
	WindowX = 0.5, WindowY = 0.5, FloatX = 0.04, FloatY = 0.25, StatsX = 0.5, StatsY = 0.045,
}

local Config, LoadedFromFile = {}, false
for k, v in pairs(Defaults) do Config[k] = v end
if isfile and readfile then
	local ok, exists = pcall(isfile, CONFIG_FILE)
	if ok and exists then
		pcall(function()
			local d = HttpService:JSONDecode(readfile(CONFIG_FILE))
			if type(d) == "table" then for k, v in pairs(Defaults) do if type(d[k]) == type(v) then Config[k] = d[k] end end; LoadedFromFile = true end
		end)
	end
end

local function NormalizeCap(c) local n = tonumber(c) or 240; return (n <= 0) and 999 or math.clamp(n, 1, 999) end
local ClampRanges = {
	WindowX = {0.15,0.85}, WindowY = {0.15,0.85}, FloatX = {0.02,0.98}, FloatY = {0.02,0.98},
	StatsX = {0.02,0.98}, StatsY = {0.02,0.98}, MobileBtnX = {0.02,0.98}, MobileBtnY = {0.02,0.98},
	UIScalePercent = {60,120}, ESPScale = {0.5,1.2}, MoveSpeed = {16,28}, JumpPowerVal = {50,75},
	ReloadSpeed = {1.0,1.5}, PlayerDist = {50,3000}, ItemDist = {50,1000}, AimFOV = {15,300},
	AimSmooth = {0,1}, AimMaxDist = {50,3000}, AimOffsetX = {-3,3}, AimOffsetY = {-3,3},
	MobileBtnSize = {45,110}, CrosshairSize = {4,40}, ZombieDist = {50,2500}, FarmFOV = {20,400}, FarmMaxDist = {50,2500},
}
for k, r in pairs(ClampRanges) do Config[k] = math.clamp(tonumber(Config[k]) or Defaults[k], r[1], r[2]) end
Config.FPSCap = NormalizeCap(Config.FPSCap)
if not DeviceInfo.IsMobile then Config.MobileAimbot = false end

local SaveHooks, SaveToken = {}, 0
local function FireSave(s) for _, h in ipairs(SaveHooks) do pcall(h, s) end end
local function SaveConfig(instant)
	SaveToken += 1; local tok = SaveToken; FireSave("saving")
	local function commit()
		if tok ~= SaveToken then return end
		local res = "unsupported"
		if writefile then res = pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(Config)) end) and "saved" or "failed" end
		FireSave(res)
		if res == "saved" then task.delay(1.8, function() if tok == SaveToken then FireSave("idle") end end) end
	end
	if instant then commit() else task.delay(0.3, commit) end
end
local function SetConfig(k, v, skip) if Config[k] == v then return end; Config[k] = v; if not skip then SaveConfig() end end
local function HexToColor3(h, fb) local ok, c = pcall(function() return Color3.fromHex(tostring(h)) end); return (ok and c) or fb or Color3.new(1,1,1) end
local SetFpsCapFn = (type(setfpscap) == "function" and setfpscap) or (type(set_fps_cap) == "function" and set_fps_cap) or nil
local function ApplyFPSCap(cap) if SetFpsCapFn then pcall(SetFpsCapFn, NormalizeCap(cap)) end end
local function SafeCall(fn, v) if type(fn) == "function" then task.spawn(function() pcall(fn, v) end) end end
local function SafeDefer(fn, v) if type(fn) == "function" then task.defer(function() pcall(fn, v) end) end end

local Guard = { Enabled = true, PanicActive = false, MaxSilentAngleDeg = 45, PanicKey = Enum.KeyCode.End }
local function RGB(r,g,b) return Color3.fromRGB(r,g,b) end
local Theme = {
	Bg = RGB(6,6,9), Surface = RGB(12,12,17), Surface2 = RGB(18,18,25), Stroke = RGB(38,36,46),
	Text = RGB(248,247,244), Sub = RGB(175,172,166), Muted = RGB(106,104,100),
	Accent = RGB(228,186,76), Accent2 = RGB(255,232,154), AccentDeep = RGB(148,112,32),
	OnAccent = RGB(12,11,8), Button = RGB(24,24,32),
}
local ColorSwatches = {
	{name="แดง",hex="FF5A5A"},{name="ส้ม",hex="FF9640"},{name="ทอง",hex="E4BA4C"},{name="เขียว",hex="46E088"},
	{name="ฟ้า",hex="3CE6FF"},{name="น้ำเงิน",hex="4D8CFF"},{name="ม่วง",hex="B464FF"},{name="ชมพู",hex="FF64C8"},{name="ขาว",hex="F5F5F5"},
}

local Env = (getgenv and getgenv()) or _G
local App = {
	Destroyed=false, Screen=nil, ToggleGui=nil, StatsGui=nil, EspGui=nil, FovGui=nil, CrosshairGui=nil, MobileGui=nil,
	Main=nil, Deco=nil, Body=nil, Rail=nil, MainScale=nil, TopClockLabel=nil, FovCircle=nil, FovStroke=nil,
	MobileBtn=nil, MobileStroke=nil, MobileIcon=nil, MobileText=nil, FpsLabel=nil, MsLabel=nil, StatsBox=nil,
	BrandSub=nil, Float=nil, CatList=nil, oldNamecall=nil, SilentHookSuccess=false, firing=false,
	CurrentTarget=nil, LockedTarget=nil, CurrentFarmTarget=nil, MobileLocked=false, BindingKey=false, Opening=false,
	AnimToken=0, ActiveToast=nil, CurrentTab=nil, FloatApplyPosition=nil, RestoreBoostFPS=nil,
	Conns={}, ExtraConns={}, Refreshers={}, StatusCheckers={}, Pages={}, TabList={}, SectionsByPage={}, Collapsed={},
	playerEntries={}, itemEntries={}, zombieEntries={}, highlights={}, Metrics={fps=60,ping=0}, ExtraRunning=true,
	FpsOrig={captured=false,lighting={},terrain={},effects={},parts={},textures={}},
	ExtraFlags={AutoMed=Config.AutoMed,Keep=Config.MedKeep,HealAt=Config.HealAt,MedDelay=Config.MedDelay,Recoil=Config.Recoil,RecoilStrength=Config.RecoilStrength,Spread=Config.Spread,SpreadStrength=Config.SpreadStrength,FastPick=Config.FastPick,PickRange=Config.PickRange,PickSpeed=Config.PickSpeed},
}

local function EnforceDeviceRules()
	if not DeviceInfo.IsMobile then
		if Config.MobileAimbot then SetConfig("MobileAimbot", false, true) end
		App.MobileLocked = false
		if App.MobileGui then App.MobileGui.Enabled = false end
	end
end

local HasMouseMoveRel = (type(mousemoverel) == "function")
local UserGameSettings = nil; pcall(function() UserGameSettings = UserSettings():GetService("UserGameSettings") end)
local function Track(c) App.Conns[#App.Conns+1] = c; return c end
local function HasSessionRequest() local s = ReplicatedStorage:FindFirstChild("WarZSession"); return s and s:FindFirstChild("Request") ~= nil end
local function IsAngleWithinLimit(o, d, t, maxDeg)
	if not o or not t then return false end; local v = t - o; if v.Magnitude < 0.01 then return false end
	local g, c = v.Unit, (d and typeof(d)=="Vector3" and d.Magnitude>0.01) and d.Unit or v.Unit
	return math.deg(math.acos(math.clamp(c:Dot(g),-1,1))) <= (maxDeg or 45)
end
local function CanModifySilentPayload(p, o, t)
	if Guard.PanicActive or not (Config.SilentAim or Config.PVPSilentAim or Config.BodyToHead or Config.FarmZombieSilent or Config.FarmBossSilent) then return false end
	if type(p) ~= "table" then return false end
	local act = p.action
	if act ~= nil and act ~= "Fire" and act ~= "Intent" then return false end
	return IsAngleWithinLimit(o, p.direction, t, (Config.PVPSilentAim or Config.BodyToHead) and math.max(Guard.MaxSilentAngleDeg or 45, 65) or (Guard.MaxSilentAngleDeg or 45))
end

local MoveOrig = {speed=16,jumpPower=50,jumpHeight=7.2,captured=false}
local function CaptureMoveOrig(h) if h and not MoveOrig.captured then MoveOrig.captured=true; MoveOrig.speed,MoveOrig.jumpPower,MoveOrig.jumpHeight=h.WalkSpeed,h.JumpPower,h.JumpHeight end end
local function ApplyMoveMods()
	local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if not h then return end
	CaptureMoveOrig(h)
	if Guard.PanicActive or App.Destroyed then
		h.WalkSpeed = MoveOrig.speed
		if h.UseJumpPower then h.JumpPower = MoveOrig.jumpPower else h.JumpHeight = MoveOrig.jumpHeight end
		return
	end
	if Config.MoveBoost then
		local sp = math.clamp(tonumber(Config.MoveSpeed) or 22, 16, 28)
		if h.WalkSpeed ~= sp then h.WalkSpeed = sp end
	elseif h.WalkSpeed ~= MoveOrig.speed then
		h.WalkSpeed = MoveOrig.speed
	end
	if Config.JumpBoost then
		local jp = math.clamp(tonumber(Config.JumpPowerVal) or 62, 50, 75)
		if h.UseJumpPower then
			if h.JumpPower ~= jp then h.JumpPower = jp end
		else
			local jh = math.clamp((MoveOrig.jumpHeight > 0 and MoveOrig.jumpHeight or 7.2) * (jp / 50), 7.2, 12.5)
			if math.abs(h.JumpHeight - jh) > 0.05 then h.JumpHeight = jh end
		end
	else
		if h.UseJumpPower then
			if h.JumpPower ~= MoveOrig.jumpPower then h.JumpPower = MoveOrig.jumpPower end
		else
			if math.abs(h.JumpHeight - MoveOrig.jumpHeight) > 0.05 then h.JumpHeight = MoveOrig.jumpHeight end
		end
	end
end
Track(LocalPlayer.CharacterAdded:Connect(function(c) MoveOrig.captured=false; local h=c:WaitForChild("Humanoid",5); if h then CaptureMoveOrig(h); task.defer(ApplyMoveMods) end end))
Track(RunService.Heartbeat:Connect(function() if not App.Destroyed and not Env.ZYROX_UNLOADED and (Config.MoveBoost or Config.JumpBoost or Guard.PanicActive) then ApplyMoveMods() end end))

local ReloadOrigSpeeds = setmetatable({}, { __mode = "k" })
local function IsReloadTrack(track)
	local anim = track and track.Animation
	local nm = ((anim and anim.Name or "") .. " " .. (track and track.Name or "")):lower()
	return nm:find("reload", 1, true) ~= nil
end
local function ApplyFastReload()
	local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	local animator = h and h:FindFirstChildOfClass("Animator"); if not animator then return end
	local active = Config.FastReload and (not Guard.PanicActive) and (not App.Destroyed)
	local mult = math.clamp(tonumber(Config.ReloadSpeed) or 1.25, 1.0, 1.5)
	for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
		if IsReloadTrack(track) then
			if ReloadOrigSpeeds[track] == nil then ReloadOrigSpeeds[track] = (track.Speed > 0) and track.Speed or 1 end
			pcall(function() track:AdjustSpeed(active and (ReloadOrigSpeeds[track] * mult) or ReloadOrigSpeeds[track]) end)
		end
	end
end
local lastReloadTick = 0
Track(RunService.Heartbeat:Connect(function()
	if App.Destroyed or Env.ZYROX_UNLOADED or not (Config.FastReload or Guard.PanicActive) then return end
	local now = os.clock()
	if (now - lastReloadTick) < 0.15 then return end
	lastReloadTick = now
	ApplyFastReload()
end))

local function CaptureFpsOrig()
	local o = App.FpsOrig; if o.captured then return end; o.captured=true
	o.lighting={GlobalShadows=Lighting.GlobalShadows,FogEnd=Lighting.FogEnd,EnvironmentDiffuseScale=Lighting.EnvironmentDiffuseScale,EnvironmentSpecularScale=Lighting.EnvironmentSpecularScale}
	local ter = workspace:FindFirstChildOfClass("Terrain")
	if ter then o.terrain={WaterWaveSize=ter.WaterWaveSize,WaterWaveSpeed=ter.WaterWaveSpeed,WaterReflectance=ter.WaterReflectance,WaterTransparency=ter.WaterTransparency}; pcall(function() o.terrain.Decoration=ter.Decoration end) end
	for _, i in ipairs(Lighting:GetChildren()) do if i:IsA("PostEffect") or i:IsA("Atmosphere") then o.effects[i]=i:IsA("Atmosphere") and {Density=i.Density,Haze=i.Haze} or {Enabled=i.Enabled} end end
end
local function IsCharacterDescendant(i) local m=i:FindFirstAncestorOfClass("Model"); return m~=nil and m:FindFirstChildOfClass("Humanoid")~=nil end
local function ApplyBoostFPS(mode)
	mode=tostring(mode or "Default"); CaptureFpsOrig()
	local o, ter = App.FpsOrig, workspace:FindFirstChildOfClass("Terrain")
	if mode=="Default" or mode=="Default (ค่าเริ่มต้น)" then
		pcall(function()
			for k,v in pairs(o.lighting) do Lighting[k]=v end
			if ter then for k,v in pairs(o.terrain) do pcall(function() ter[k]=v end) end end
			for i,p in pairs(o.effects) do if i and i.Parent then for k,v in pairs(p) do pcall(function() i[k]=v end) end end end
			for p,pr in pairs(o.parts) do if p and p.Parent then p.Material,p.CastShadow=pr.Material,pr.CastShadow; if pr.RenderFidelity and p:IsA("MeshPart") then pcall(function() p.RenderFidelity=pr.RenderFidelity end) end end end
			for x,pr in pairs(o.textures) do if x and x.Parent then for k,v in pairs(pr) do pcall(function() x[k]=v end) end end end
		end); return
	end
	local vl = (mode=="VeryLow")
	pcall(function()
		Lighting.GlobalShadows,Lighting.EnvironmentDiffuseScale,Lighting.EnvironmentSpecularScale=false,0,0
		if vl then Lighting.FogEnd=math.min(o.lighting.FogEnd or 1000, 900) end
		if ter then ter.WaterWaveSize,ter.WaterWaveSpeed,ter.WaterReflectance,ter.WaterTransparency=0,0,0,0; pcall(function() ter.Decoration=false end) end
		for i in pairs(o.effects) do if i and i.Parent then if i:IsA("Atmosphere") then if vl then i.Density,i.Haze=0,0 end else i.Enabled=false end end end
		for _, i in ipairs(workspace:GetDescendants()) do
			if not IsCharacterDescendant(i) then
				if i:IsA("BasePart") and not i:IsA("Terrain") then
					if not o.parts[i] then o.parts[i]={Material=i.Material,CastShadow=i.CastShadow,RenderFidelity=i:IsA("MeshPart") and i.RenderFidelity or nil} end
					i.Material,i.CastShadow=Enum.Material.SmoothPlastic,false
					if vl and i:IsA("MeshPart") then pcall(function() i.RenderFidelity=Enum.RenderFidelity.Performance end) end
				elseif vl then
					if i:IsA("Decal") or i:IsA("Texture") then if not o.textures[i] then o.textures[i]={Transparency=i.Transparency} end; i.Transparency=1
					elseif i:IsA("ParticleEmitter") or i:IsA("Trail") or i:IsA("Beam") or i:IsA("Smoke") or i:IsA("Fire") then if not o.textures[i] then o.textures[i]={Enabled=i.Enabled} end; i.Enabled=false end
				elseif o.textures[i] then for k,v in pairs(o.textures[i]) do pcall(function() i[k]=v end) end end
			end
		end
	end)
end
App.RestoreBoostFPS = function() ApplyBoostFPS("Default") end

local Orders = setmetatable({}, {__mode="k"})
local function Next(p) Orders[p]=(Orders[p] or 0)+1; return Orders[p] end
local function New(cls, props, p) local o=Instance.new(cls); for k,v in pairs(props or {}) do o[k]=v end; o.Parent=p; return o end
local function Corner(p, r) return New("UICorner",{CornerRadius=UDim.new(0,r)},p) end
local function Stroke(p, c, t, tr) return New("UIStroke",{Color=c,Thickness=t or 1,Transparency=tr or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},p) end
local function Pad(p,l,r,t,b) return New("UIPadding",{PaddingLeft=UDim.new(0,l or 0),PaddingRight=UDim.new(0,r or 0),PaddingTop=UDim.new(0,t or 0),PaddingBottom=UDim.new(0,b or 0)},p) end
local function List(p, pad) return New("UIListLayout",{Padding=UDim.new(0,pad or 0),SortOrder=Enum.SortOrder.LayoutOrder},p) end
local function Text(p, txt, sz, fnt, col, al)
	local l = New("TextLabel",{BackgroundTransparency=1,BorderSizePixel=0,Text=txt or "",TextSize=sz or 13,Font=fnt or FNT.R,TextXAlignment=al or Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd},p)
	if type(col)=="string" then l.TextColor3=Theme[col] elseif col then l.TextColor3=col end; return l
end
local function Tween(o,t,pr,st,dir) local tw=TweenService:Create(o,TweenInfo.new(t,st or Enum.EasingStyle.Quint,dir or Enum.EasingDirection.Out),pr); tw:Play(); return tw end
local function Apply(o,anim,pr) if anim then Tween(o,0.16,pr) else for k,v in pairs(pr) do o[k]=v end end end
local function GoldGrad(p,rot) return New("UIGradient",{Rotation=rot or 0,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Theme.AccentDeep),ColorSequenceKeypoint.new(0.35,Theme.Accent),ColorSequenceKeypoint.new(0.65,Theme.Accent2),ColorSequenceKeypoint.new(1,Theme.Accent)})},p) end
local function AddHudBrackets(p,sz,col,tr)
	sz,col,tr=sz or 8,col or Theme.Accent,tr or 0.45
	for _,v in ipairs({{0,0},{1,0},{0,1},{1,1}}) do
		local ap,pos=Vector2.new(v[1],v[2]),UDim2.new(v[1],0,v[2],0)
		New("Frame",{Size=UDim2.fromOffset(sz,1),AnchorPoint=ap,Position=pos,BackgroundColor3=col,BackgroundTransparency=tr,BorderSizePixel=0,ZIndex=6},p)
		New("Frame",{Size=UDim2.fromOffset(1,sz),AnchorPoint=ap,Position=pos,BackgroundColor3=col,BackgroundTransparency=tr,BorderSizePixel=0,ZIndex=6},p)
	end
end
local function Panel(p,sz,cls)
	local f=New(cls or "Frame",{BorderSizePixel=0,LayoutOrder=Next(p)},p)
	if cls=="TextButton" then f.Text=""; f.AutoButtonColor=false end; if sz then f.Size=sz end
	f.BackgroundColor3=Theme.Surface; f.BackgroundTransparency=0.04; Corner(f,12); Stroke(f,Theme.Stroke,1,0.3); return f
end
local function HoverRow(b)
	local s=b:FindFirstChildOfClass("UIStroke")
	b.MouseEnter:Connect(function() b.BackgroundColor3=Theme.Surface2; if s then s.Color,s.Transparency=Theme.Accent,0.55 end end)
	b.MouseLeave:Connect(function() b.BackgroundColor3=Theme.Surface; if s then s.Color,s.Transparency=Theme.Stroke,0.3 end end)
end
local function Tint(p) local t=New("Frame",{Size=UDim2.fromScale(1,1),BorderSizePixel=0,BackgroundColor3=Color3.new(1,1,1)},p); Corner(t,12); GoldGrad(t,25).Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.9),NumberSequenceKeypoint.new(1,1)}); return t end
local function IsPointer(i) return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local function IsMove(i) return i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch end
local function GetHiddenGuiParent()
	if gethui then local ok, ui = pcall(gethui); if ok and ui then return ui end end
	local ok, cg = pcall(function() return game:GetService("CoreGui") end)
	return (ok and cg) or PlayerGui
end
local function MakeGui(name, order, enabled)
	return New("ScreenGui",{Name=name,ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=order,Enabled=enabled~=false},GetHiddenGuiParent())
end

local function Icon(parent, kind, x, y)
	local baseZ = (parent.ZIndex or 1) + 1
	local box = New("Frame", { Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(x, y), BackgroundTransparency = 1, ZIndex = baseZ }, parent)
	local parts = {}
	local function rect(px, py, w, h, r, rot)
		local f = New("Frame", { Size = UDim2.fromOffset(w, h), Position = UDim2.fromOffset(px, py), BorderSizePixel = 0, Rotation = rot or 0, ZIndex = baseZ + 1 }, box)
		Corner(f, r or 1); parts[#parts + 1] = { f = f }
	end
	local function ring(px, py, sz, rad)
		local r = New("Frame", { Size = UDim2.fromOffset(sz, sz), Position = UDim2.fromOffset(px, py), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = baseZ + 1 }, box)
		Corner(r, rad); parts[#parts + 1] = { stroke = Stroke(r, Color3.new(1, 1, 1), 1.8, 0) }
	end
	if kind == "grid" then rect(1,1,7,7,2); rect(10,1,7,7,2); rect(1,10,7,7,2); rect(10,10,7,7,2)
	elseif kind == "target" then ring(2,2,14,7); rect(8,0,2,5,1); rect(8,13,2,5,1); rect(0,8,5,2,1); rect(13,8,5,2,1)
	elseif kind == "plusbox" then ring(2,2,14,4); rect(8,5,2,8,1); rect(5,8,8,2,1)
	elseif kind == "bolt" then rect(8,1,5,7,1,22); rect(5,8,7,2,1); rect(6,10,5,7,1,22)
	elseif kind == "sliders" then rect(1,2,16,2,1); rect(1,8,11,2,1); rect(1,14,14,2,1)
	elseif kind == "close" then rect(1,8,16,2,1,45); rect(1,8,16,2,1,-45)
	elseif kind == "minus" then rect(2,8,14,2,1)
	elseif kind == "max" then ring(3,3,12,3)
	else ring(1,1,16,8); rect(7,7,4,4,2) end
	return function(c) for _, pt in ipairs(parts) do if pt.stroke then pt.stroke.Color = c else pt.f.BackgroundColor3 = c end end end
end

local function ReleaseAutoFire(cx,cy)
	if not App.firing then return end; App.firing=false
	pcall(function() VIM:SendMouseButtonEvent(cx or 0,cy or 0,0,false,game,1) end)
end

local function UnloadScript()
	if App.Destroyed then return end; App.Destroyed,App.ExtraRunning=true,false
	pcall(ApplyMoveMods); pcall(ApplyFastReload); pcall(function() RunService:UnbindFromRenderStep("ZYROX_Aimbot") end)
	if App.firing then local cam=workspace.CurrentCamera; ReleaseAutoFire(cam and cam.ViewportSize.X*0.5 or 0, cam and cam.ViewportSize.Y*0.5 or 0) end
	for _,c in ipairs(App.Conns) do pcall(function() c:Disconnect() end) end; table.clear(App.Conns)
	for _,c in ipairs(App.ExtraConns) do pcall(function() c:Disconnect() end) end; table.clear(App.ExtraConns)
	App.CurrentFarmTarget=nil
	for _,e in pairs(App.zombieEntries) do pcall(function() if e.bb then e.bb:Destroy() end end) end; table.clear(App.zombieEntries)
	if type(restorefunction)=="function" and type(App.oldNamecall)=="function" then pcall(function() restorefunction(App.oldNamecall) end) end
	Env.ZYROX_HOOKED_NAMECALL,Env.ZYROX_PVP_RAY_HOOKED,Env.ZYROX_UNLOADED,Env.ZYROX_MAIN_LOADED=false,false,true,false
	for _,g in ipairs({App.Screen,App.ToggleGui,App.StatsGui,App.EspGui,App.FovGui,App.CrosshairGui,App.MobileGui}) do pcall(function() if g then g:Destroy() end end) end
	if App.RestoreBoostFPS then pcall(App.RestoreBoostFPS) end
end

pcall(function()
	RunService:UnbindFromRenderStep("ZYROX_Aimbot")
	local names={"ZYROX_SHOP_UI","ZYROX_SHOP_Floating","ZYROX_SHOP_Stats","ZYROX_SHOP_ESP","ZYROX_SHOP_FOV","ZYROX_SHOP_Crosshair","ZYROX_SHOP_Mobile"}
	for _,v in ipairs(PlayerGui:GetChildren()) do if table.find(names,v.Name) then v:Destroy() end end
	local ep=GetHiddenGuiParent(); if ep then for _,n in ipairs(names) do local o=ep:FindFirstChild(n); if o then o:Destroy() end end end
end)

Env.ZYROX_UNLOADED=false
App.Screen=MakeGui("ZYROX_SHOP_UI",999998,true)
App.Screen.Destroying:Connect(function() if not App.Destroyed then UnloadScript() end end)

local CrosshairRefs={}
local function RebuildCrosshair()
	local r=CrosshairRefs; if not (App.CrosshairGui and r.T) then return end
	App.CrosshairGui.Enabled=(not Guard.PanicActive) and Config.CrosshairEnabled
	local col,sz,style=HexToColor3(Config.CrosshairColor,RGB(70,224,136)),math.clamp(Config.CrosshairSize or 12,4,40),tostring(Config.CrosshairStyle or "กากบาท + จุด (Cross + Dot)")
	local thick,gap=math.max(2,math.floor(sz/6)),math.max(3,math.floor(sz*0.35))
	for _,a in ipairs({r.T,r.B,r.L,r.R,r.D}) do a.BackgroundColor3,a.Visible=col,false end; r.Ring.Visible,r.RingStroke.Color=false,col
	if style=="กากบาท (Cross)" or style=="กากบาท + จุด (Cross + Dot)" then
		for _,v in ipairs({{r.T,thick,sz,0.5,0,0.5,-gap},{r.B,thick,sz,0.5,0,0.5,gap},{r.L,sz,thick,0.5,0,-gap,0.5},{r.R,sz,thick,0.5,0,gap,0.5}}) do v[1].Visible,v[1].Size,v[1].Position=true,UDim2.fromOffset(v[2],v[3]),UDim2.new(v[4],v[5],v[6],v[7]) end
		if style=="กากบาท + จุด (Cross + Dot)" then local ds=math.max(3,thick+1); r.D.Visible,r.D.Size=true,UDim2.fromOffset(ds,ds) end
	elseif style=="จุด (Dot)" then local ds=math.max(4,math.floor(sz*0.55)); r.D.Visible,r.D.Size=true,UDim2.fromOffset(ds,ds)
	elseif style=="วงกลม (Circle)" then r.Ring.Visible,r.Ring.Size,r.RingStroke.Thickness=true,UDim2.fromOffset(sz*2,sz*2),thick
	elseif style=="ตัว T (T-Shape)" then
		r.B.Visible,r.B.Size,r.B.Position=true,UDim2.fromOffset(thick,sz),UDim2.new(0.5,0,0.5,gap)
		r.L.Visible,r.L.Size,r.L.Position=true,UDim2.fromOffset(sz,thick),UDim2.new(0.5,-gap,0.5,0)
		r.R.Visible,r.R.Size,r.R.Position=true,UDim2.fromOffset(sz,thick),UDim2.new(0.5,gap,0.5,0)
	end
end
do
	App.CrosshairGui=MakeGui("ZYROX_SHOP_Crosshair",45,Config.CrosshairEnabled)
	local h=New("Frame",{Size=UDim2.fromOffset(100,100),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),BackgroundTransparency=1},App.CrosshairGui)
	CrosshairRefs.T=New("Frame",{AnchorPoint=Vector2.new(0.5,1),BorderSizePixel=0},h); CrosshairRefs.B=New("Frame",{AnchorPoint=Vector2.new(0.5,0),BorderSizePixel=0},h)
	CrosshairRefs.L=New("Frame",{AnchorPoint=Vector2.new(1,0.5),BorderSizePixel=0},h); CrosshairRefs.R=New("Frame",{AnchorPoint=Vector2.new(0,0.5),BorderSizePixel=0},h)
	CrosshairRefs.D=New("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),BorderSizePixel=0},h); Corner(CrosshairRefs.D,999)
	CrosshairRefs.Ring=New("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0},h); Corner(CrosshairRefs.Ring,999)
	CrosshairRefs.RingStroke=Stroke(CrosshairRefs.Ring,Color3.new(1,1,1),2,0)
	for _,a in ipairs({CrosshairRefs.T,CrosshairRefs.B,CrosshairRefs.L,CrosshairRefs.R,CrosshairRefs.D}) do Stroke(a,Color3.new(0,0,0),1,0.35) end
	RebuildCrosshair()
end

local function GetAimPart(c,m)
	if not c then return nil end; local dv=c:FindFirstChild("WarZDamageVolumes69")
	if m=="Head" then local h=c:FindFirstChild("Head"); if h and h:IsA("BasePart") then return h end; local b=dv and dv:FindFirstChild("Bip01_Head"); if b and b:IsA("BasePart") then return b end
	elseif m=="Neck" and dv then local b=dv:FindFirstChild("Bip01_Neck"); if b and b:IsA("BasePart") then return b end
	elseif m=="Chest" and dv then local b=dv:FindFirstChild("Bip01_Spine2") or dv:FindFirstChild("Bip01_Spine1"); if b and b:IsA("BasePart") then return b end end
	return c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart")
end
local PlayerCharSet,LastPlayerSetScan={},0
local function IsPlayerCharacter(m)
	local now=os.clock(); if (now-LastPlayerSetScan)>=0.5 then LastPlayerSetScan=now; table.clear(PlayerCharSet); for _,p in ipairs(Players:GetPlayers()) do if p.Character then PlayerCharSet[p.Character]=true end end end
	return PlayerCharSet[m]==true
end
local ClassifyCache=setmetatable({},{__mode="k"})
local function ClassifyInfected(m)
	if not m or not m:IsA("Model") or not m.Parent or m==LocalPlayer.Character or IsPlayerCharacter(m) then return nil end
	local h=m:FindFirstChildOfClass("Humanoid"); local head=h and h.Health>0 and GetAimPart(m,"Head"); if not head then return nil end
	local c=ClassifyCache[m]; if c and c.h==h and c.head==head then return c.k,h,head end
	local nl=m.Name:lower()
	local boss=(m:GetAttribute("IsBoss")==true) or (m:GetAttribute("Boss")==true) or nl:find("boss",1,true) or nl:find("mutant",1,true) or nl:find("juggernaut",1,true) or (h.MaxHealth>=500)
	local z=boss or (m:GetAttribute("Zombie")==true) or (m:GetAttribute("Infected")==true) or nl:find("zombie",1,true) or nl:find("walker",1,true) or nl:find("infected",1,true) or (m:FindFirstChild("WarZDamageVolumes69")~=nil) or (m.Parent and m.Parent.Name:lower():find("zombie",1,true)~=nil)
	if not z then return nil end; local k=boss and "Boss" or "Zombie"; ClassifyCache[m]={k=k,h=h,head=head}; return k,h,head
end
local InfectedCache,LastInfectedScan={},0
local function CollectInfectedModels()
	local now=os.clock(); if (now-LastInfectedScan)<0.35 and #InfectedCache>0 then return InfectedCache end; LastInfectedScan=now; table.clear(InfectedCache)
	local seen={}; for _,f in ipairs({workspace:FindFirstChild("Zombies"),workspace:FindFirstChild("Infected"),workspace:FindFirstChild("Bosses"),workspace:FindFirstChild("Enemies")}) do
		if f then for _,m in ipairs(f:GetChildren()) do if m:IsA("Model") and m.Parent and not seen[m] then seen[m]=true; InfectedCache[#InfectedCache+1]=m end end end
	end; return InfectedCache
end
local function GetBestFarmTarget(cam,c2,fov)
	if Guard.PanicActive or not (Config.FarmZombieSilent or Config.FarmBossSilent) then return nil end
	local pos0,best,bd=cam.CFrame.Position,nil,fov
	for _,m in ipairs(CollectInfectedModels()) do
		local k,h,pt=ClassifyInfected(m)
		if k and h and pt and ((k=="Boss" and Config.FarmBossSilent) or (k=="Zombie" and Config.FarmZombieSilent)) then
			local d=(pt.Position-pos0).Magnitude; if d<=Config.FarmMaxDist then local sp,on=cam:WorldToViewportPoint(pt.Position); if on and sp.Z>0 then local pd=(Vector2.new(sp.X,sp.Y)-c2).Magnitude; if pd<=bd then best,bd={kind=k,model=m,part=pt,aimPos=pt.Position,dist=d},pd end end end
		end
	end; return best
end
local function GetAdjustedTargetPos(cam,pt)
	local ox,oy=Config.AimOffsetX or 0,Config.AimOffsetY or 0
	return (ox~=0 or oy~=0) and cam and (pt.Position+cam.CFrame.RightVector*ox+cam.CFrame.UpVector*oy) or pt.Position
end
local AimRayParams=RaycastParams.new(); AimRayParams.FilterType,AimRayParams.IgnoreWater=Enum.RaycastFilterType.Exclude,true
local lastVisCheck,lastVisResult=0,true
local function IsAimVisible(fromPos,pt,char)
	if (pt.Position-fromPos).Magnitude>600 then return true end; local now=os.clock(); if now-lastVisCheck<0.12 then return lastVisResult end; lastVisCheck=now
	AimRayParams.FilterDescendantsInstances={LocalPlayer.Character,char}; local r=workspace:Raycast(fromPos,pt.Position-fromPos,AimRayParams)
	lastVisResult=(not r) or r.Instance:IsDescendantOf(char); return lastVisResult
end
local function IsTargetStillValid(t,cam,pos0,c2,fov,maxD)
	if not t or not t.pl or not t.pl.Parent then return false end; local ch=t.pl.Character; local h=ch and ch:FindFirstChildOfClass("Humanoid"); local pt=h and h.Health>0 and GetAimPart(ch,Config.AimPart); if not pt then return false end
	local ap=GetAdjustedTargetPos(cam,pt); local d=(ap-pos0).Magnitude; if d>maxD then return false end
	local sp,on=cam:WorldToViewportPoint(ap); if not on or sp.Z<=0 then return false end; local s2=Vector2.new(sp.X,sp.Y)
	if (s2-c2).Magnitude>(fov*1.6) or (Config.VisibleOnly and not IsAimVisible(pos0,pt,ch)) then return false end
	t.char,t.part,t.aimPos,t.dist,t.screenPos=ch,pt,ap,d,s2; return true
end
local function GetBestTarget(cam,c2,fov)
	local pos0,best,bd=cam.CFrame.Position,nil,fov
	for _,pl in ipairs(Players:GetPlayers()) do
		if pl~=LocalPlayer and pl.Character then
			local ch=pl.Character; local h=ch:FindFirstChildOfClass("Humanoid"); local pt=h and h.Health>0 and GetAimPart(ch,Config.AimPart)
			if pt then local ap=GetAdjustedTargetPos(cam,pt); local wd=(ap-pos0).Magnitude; if wd<=Config.AimMaxDist then local sp,on=cam:WorldToViewportPoint(ap); if on and sp.Z>0 then local t2=Vector2.new(sp.X,sp.Y); local pd=(t2-c2).Magnitude; if pd<=bd and ((not Config.VisibleOnly) or IsAimVisible(pos0,pt,ch)) then best,bd={pl=pl,char=ch,part=pt,aimPos=ap,dist=wd,screenPos=t2},pd end end end end
		end
	end; return best
end
local function SanitizeSpreadPayload(p)
	if Guard.PanicActive or type(p)~="table" or not App.ExtraFlags.Spread then return end; local k=(App.ExtraFlags.SpreadStrength or 0)/100
	for key,v in pairs(p) do if type(key)=="string" and type(v)=="number" then local lk=key:lower(); if lk:find("spread") or lk:find("cone") or lk:find("recoil") or lk:find("bloom") or lk:find("deviation") then p[key]=v*(1-k) end end end
end
local function PVP_GetHeadPart(ch)
	if not ch then return nil end; local c=Config.BodyToHeadPart or "Head"; if c=="Random" then c=(math.random()<0.75) and "Head" or "HumanoidRootPart" end
	return (c=="Neck" and (ch:FindFirstChild("Neck") or ch:FindFirstChild("Head"))) or ch:FindFirstChild(c) or ch:FindFirstChild("Head") or ch:FindFirstChild("HumanoidRootPart")
end
local function PVP_IsEnemyPlayer(plr)
	if not plr or plr==LocalPlayer or (Config.PVPTeamCheck and LocalPlayer.Team and plr.Team and plr.Team==LocalPlayer.Team) then return false end
	local ch=plr.Character; local h=ch and ch:FindFirstChildOfClass("Humanoid"); return h~=nil and h.Health>0 and (ch:FindFirstChild("Head")~=nil or ch:FindFirstChild("HumanoidRootPart")~=nil)
end
local function PVP_RollHeadshot() return math.random(1,100)<=math.clamp(tonumber(Config.PVPHeadChance) or 100,0,100) end
local function PVP_ResolveSilentTarget(fb)
	if Guard and Guard.PanicActive then return fb end
	if Config.BodyToHead and fb and fb.Parent then
		local m=fb:IsA("Model") and fb or fb:FindFirstAncestorOfClass("Model"); local plr=m and Players:GetPlayerFromCharacter(m)
		if (not Config.BodyToHeadPlayersOnly) or (plr and PVP_IsEnemyPlayer(plr)) then if PVP_RollHeadshot() and m then local hd=PVP_GetHeadPart(m); if hd then return hd end end end
	end
	if Config.PVPSilentAim then
		local cam,myR=workspace.CurrentCamera,LocalPlayer.Character and (LocalPlayer.Character:FindFirstChild("Head") or LocalPlayer.Character:FindFirstChild("HumanoidRootPart"))
		if cam and myR then
			local ctr,best,bd=Vector2.new(cam.ViewportSize.X*0.5,cam.ViewportSize.Y*0.5),nil,Config.PVPFOV or 160
			for _,plr in ipairs(Players:GetPlayers()) do if PVP_IsEnemyPlayer(plr) then local ap=PVP_GetHeadPart(plr.Character); if ap and (ap.Position-myR.Position).Magnitude<=(Config.PVPMaxDist or 900) then local sp,on=cam:WorldToViewportPoint(ap.Position); if on and sp.Z>0 then local d=(Vector2.new(sp.X,sp.Y)-ctr).Magnitude; if d<=bd then bd,best=d,ap end end end end end
			if best and PVP_RollHeadshot() then return best end
		end
	end; return fb
end
local busyNamecallHook = false

task.spawn(function()
	if Env.ZYROX_HOOKED_NAMECALL then App.SilentHookSuccess = (type(hookmetamethod) == "function"); return end
	local fireRemote; for _=1,20 do if App.Destroyed or Env.ZYROX_UNLOADED then return end; local s=ReplicatedStorage:FindFirstChild("WarZSession"); fireRemote=s and s:FindFirstChild("Request"); if fireRemote then break end; task.wait(0.5) end
	if type(hookmetamethod)=="function" and type(getnamecallmethod)=="function" and type(checkcaller)=="function" then
		local logged, maxLog = 0, 25
		local ok,err=pcall(function()
			local prev; prev=hookmetamethod(game,"__namecall",function(self,...)
				local m=getnamecallmethod()
				if busyNamecallHook or App.Destroyed or Env.ZYROX_UNLOADED or Guard.PanicActive or checkcaller() then return prev(self,...) end
				if (m=="FireServer" or m=="InvokeServer") and (self:IsA("RemoteEvent") or self:IsA("RemoteFunction")) then
					local fullName = ""
					pcall(function() fullName = string.lower(self:GetFullName()) end)
					if fullName:find("fps", 1, true) or fullName:find("telemetry", 1, true) or fullName:find("metric", 1, true) then
						return prev(self, ...)
					end
					local args=table.pack(...); local pl=args[1]
					if type(pl)=="table" and (fireRemote == nil or self == fireRemote or pl.direction ~= nil or pl.origin ~= nil) then
						if not Env.__ZYROX_LOG_HOOK and logged < maxLog then
							logged += 1
							pcall(function() warn(string.format("[LOG #%d] %s (%s) action=%s", logged, self:GetFullName(), self.ClassName, tostring(pl.action))) end)
						end
						busyNamecallHook = true
						pcall(function()
							SanitizeSpreadPayload(pl)
							local cam=workspace.CurrentCamera; local orig=pl.origin or (cam and cam.CFrame.Position); local applied=false
							if Config.SilentAim and App.CurrentTarget and App.CurrentTarget.part and App.CurrentTarget.part.Parent then
								local okP,rp=pcall(PVP_ResolveSilentTarget,App.CurrentTarget.part); local part=(okP and rp and rp.Parent) and rp or App.CurrentTarget.part
								local tp=cam and GetAdjustedTargetPos(cam,part) or part.Position
								if CanModifySilentPayload(pl,orig,tp) then local d=tp-orig; if d.Magnitude>0.01 then pl.direction,pl.aim,applied=d.Unit,true,true end end
							end
							if not applied and (Config.PVPSilentAim or Config.BodyToHead) then
								local okP,pp=pcall(PVP_ResolveSilentTarget,App.CurrentTarget and App.CurrentTarget.part or nil)
								if okP and pp and pp.Parent then local tp=cam and GetAdjustedTargetPos(cam,pp) or pp.Position; if CanModifySilentPayload(pl,orig,tp) then local d=tp-orig; if d.Magnitude>0.01 then pl.direction,pl.aim,pl.targetPart,pl.hitPart,pl.position,applied=d.Unit,true,pp,pp,tp,true end end end
							end
							if not applied and (Config.FarmZombieSilent or Config.FarmBossSilent) and App.CurrentFarmTarget and App.CurrentFarmTarget.part and App.CurrentFarmTarget.part.Parent then
								local fp=App.CurrentFarmTarget.part
								if Config.BodyToHead and not Config.BodyToHeadPlayersOnly and App.CurrentFarmTarget.model then local okH,hp=pcall(PVP_GetHeadPart,App.CurrentFarmTarget.model); if okH and hp and hp.Parent then fp=hp end end
								if CanModifySilentPayload(pl,orig,fp.Position) then local d=fp.Position-orig; if d.Magnitude>0.01 then pl.direction,pl.aim=d.Unit,true end end
							end
						end)
						busyNamecallHook = false
						return prev(self,table.unpack(args,1,args.n))
					end
				end
				return prev(self,...)
			end)
			Env.__ZYROX_LOG_HOOK = true
			App.oldNamecall, Env.ZYROX_HOOKED_NAMECALL, Env.ZYROX_PVP_RAY_HOOKED = prev, true, false; App.SilentHookSuccess = (prev ~= nil)
		end); if not ok then App.SilentHookSuccess=false; warn("[ZYROX SHOP] Silent Aim hook failed: "..tostring(err)) end
	end
end)

local lastFovRadius,NormalFOV=-1,70
local function IsMobileAiming(cam)
	if cam.FieldOfView>=68 then NormalFOV=cam.FieldOfView end
	if cam.FieldOfView<(NormalFOV-4) or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return true end
	local c=LocalPlayer.Character; return c~=nil and (c:GetAttribute("Aiming")==true or c:GetAttribute("IsAiming")==true)
end
local function IsAimKeyHeld()
	local k=tostring(Config.AimKey or "MouseButton2")
	if k:sub(1,11)=="MouseButton" then local mb=Enum.UserInputType[k]; return mb~=nil and UIS:IsMouseButtonPressed(mb) end
	local kc=Enum.KeyCode[k]; return kc~=nil and UIS:IsKeyDown(kc)
end
local function ComputeMouseDelta(cam,c2,t2,dt)
	local d=t2-c2; local a=(Config.AimSmooth<=0) and 1 or math.clamp(1-math.exp(-((1.05-Config.AimSmooth)*26)*math.clamp(dt or 0.016,0.001,0.1)),0.05,1)
	if UIS.MouseBehavior~=Enum.MouseBehavior.Default then local f=(cam.ViewportSize.Y*0.5)/math.max(math.tan(math.rad(math.max(cam.FieldOfView,1)*0.5)),0.01); local sc=1/math.max(f*0.0035*((UserGameSettings and UserGameSettings.MouseSensitivity) or 1),0.2); return d.X*sc*a,d.Y*sc*a end; return d.X*a,d.Y*a
end
local function ApplyCameraLock(cam,c2,t2,ap,dt)
	if HasMouseMoveRel and UIS.MouseBehavior~=Enum.MouseBehavior.Default then local dx,dy=ComputeMouseDelta(cam,c2,t2,dt); mousemoverel(dx,dy); return end
	local a=(Config.AimSmooth<=0) and 1 or math.clamp(1-math.exp(-((1.05-Config.AimSmooth)*24)*math.clamp(dt or 0.016,0.001,0.1)),0.06,1)
	cam.CFrame=cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position,ap),a)
end
do
	App.FovGui=MakeGui("ZYROX_SHOP_FOV",40,false)
	App.FovCircle=New("Frame",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(Config.AimFOV*2,Config.AimFOV*2)},App.FovGui); Corner(App.FovCircle,9999)
	App.FovStroke=Stroke(App.FovCircle,HexToColor3(Config.FOVColor,Theme.Accent),1.5,0.3)
end
RunService:BindToRenderStep("ZYROX_Aimbot",Enum.RenderPriority.Last.Value,function(dt)
	if App.Destroyed or Env.ZYROX_UNLOADED then return end
	local cam=workspace.CurrentCamera; local c2=cam and Vector2.new(cam.ViewportSize.X*0.5,cam.ViewportSize.Y*0.5) or Vector2.zero
	local mobileAllowed = DeviceInfo.IsMobile and Config.MobileAimbot
	local active=(not Guard.PanicActive) and (Config.Aimbot or Config.SilentAim or mobileAllowed)
	App.CurrentFarmTarget=(cam and not Guard.PanicActive and (Config.FarmZombieSilent or Config.FarmBossSilent)) and GetBestFarmTarget(cam,c2,Config.FarmFOV) or nil
	local show=active and Config.ShowFOV; if App.FovGui then App.FovGui.Enabled=show end
	local mh=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if not active or not cam or UIS:GetFocusedTextBox()~=nil or (mh and mh.Health<=0) then App.CurrentTarget,App.LockedTarget=nil,nil; ReleaseAutoFire(c2.X,c2.Y); return end
	if show and App.FovCircle and Config.AimFOV~=lastFovRadius then lastFovRadius=Config.AimFOV; App.FovCircle.Size=UDim2.fromOffset(Config.AimFOV*2,Config.AimFOV*2) end
	local pk=Config.AlwaysAim or IsAimKeyHeld()
	local mk=mobileAllowed and ((Config.MobileADSLock and IsMobileAiming(cam)) or (Config.MobileBtnMode=="ล็อคอัตโนมัติ (Auto)") or App.MobileLocked)
	local hold=(Config.Aimbot and pk) or (mobileAllowed and mk)
	local t=hold and IsTargetStillValid(App.LockedTarget,cam,cam.CFrame.Position,c2,Config.AimFOV,Config.AimMaxDist) and App.LockedTarget or nil
	if not t then t=GetBestTarget(cam,c2,Config.AimFOV); App.LockedTarget=hold and t or nil end; App.CurrentTarget=t
	local wa=(Config.Aimbot and t~=nil and pk) or (mobileAllowed and t~=nil and mk)
	if wa and not Config.SilentAim then
		if Config.AimMode=="Mouse" and HasMouseMoveRel and not (mobileAllowed and not (Config.Aimbot and pk)) then local dx,dy=ComputeMouseDelta(cam,c2,t.screenPos,dt); mousemoverel(dx,dy)
		else ApplyCameraLock(cam,c2,t.screenPos,t.aimPos,dt) end
	end
	if (not Guard.PanicActive) and Config.AutoFire and t~=nil and (wa or (Config.SilentAim and (pk or mk))) then
		if not App.firing then App.firing=true; pcall(function() VIM:SendMouseButtonEvent(c2.X,c2.Y,0,true,game,1) end) end
	else ReleaseAutoFire(c2.X,c2.Y) end
end)

App.EspGui=MakeGui("ZYROX_SHOP_ESP",50,true)
local okCat,ItemCatalog=pcall(function() local s=ReplicatedStorage:FindFirstChild("WarZSession"); local c=s and s:FindFirstChild("ItemCatalog"); return (c and c:IsA("ModuleScript")) and require(c) or nil end)
local function GetItemName(id)
	if okCat and ItemCatalog and type(ItemCatalog.get)=="function" then local ok,info=pcall(ItemCatalog.get,id); if ok and type(info)=="table" then return info.name or info.displayName or info.label or ("Item "..tostring(id)) end end
	return "Item "..tostring(id)
end
local function GetHeadPart(ch)
	if not ch then return nil end; local h=ch:FindFirstChild("Head"); if h and h:IsA("BasePart") then return h end
	local dv=ch:FindFirstChild("WarZDamageVolumes69"); local b=dv and dv:FindFirstChild("Bip01_Head"); if b and b:IsA("BasePart") then return b end
	return ch:FindFirstChild("HumanoidRootPart")
end
local function ApplyEspScale(e,dist)
	if not e or not e.bb then return end
	local s=math.clamp(tonumber(Config.ESPScale) or 0.72,0.5,1.2); local f=s*(dist and math.clamp(115/math.max(dist,25),0.75,1.1) or 1)
	local bbW,bbH=math.max(96,math.floor(156*s+0.5)),math.max(30,math.floor(44*s+0.5))
	e.bb.Size,e.bb.StudsOffsetWorldSpace=UDim2.fromOffset(bbW,bbH),Vector3.new(0,2.2+0.4*s,0)
	local nSz,dSz=math.clamp(math.floor(14*f+0.5),9,15),math.clamp(math.floor(12*f+0.5),8,13)
	e.name.TextSize,e.name.Size=nSz,UDim2.new(1,0,0,math.max(12,nSz+2))
	e.dist.TextSize,e.dist.Position,e.dist.Size=dSz,UDim2.fromOffset(0,e.name.Size.Y.Offset),UDim2.new(1,0,0,math.max(10,dSz+2))
	local bW,bH=math.max(48,math.floor(96*s+0.5)),math.max(3,math.floor(5*s+0.5))
	e.hpBack.Size,e.hpBack.Position=UDim2.fromOffset(bW,bH),UDim2.fromOffset(math.floor((bbW-bW)*0.5),e.dist.Position.Y.Offset+e.dist.Size.Y.Offset+2)
end
local function RefreshAllEspScale()
	local cam=workspace.CurrentCamera; if not cam then return end; local cp=cam.CFrame.Position
	for pl,e in pairs(App.playerEntries) do local pt=pl.Character and GetHeadPart(pl.Character); ApplyEspScale(e,pt and (pt.Position-cp).Magnitude or 100) end
	for m,e in pairs(App.zombieEntries) do local pt=m and GetHeadPart(m); ApplyEspScale(e,pt and (pt.Position-cp).Magnitude or 100) end
	for d,e in pairs(App.itemEntries) do local pp=d and d:FindFirstChild("PickupPoint"); ApplyEspScale(e,pp and (pp.Position-cp).Magnitude or 100) end
end
local function NewEspEntry(ad,col,txt)
	local bb=New("BillboardGui",{Name="ZYROX_ESP",Adornee=ad,AlwaysOnTop=true,MaxDistance=1000,Size=UDim2.fromOffset(146,42),StudsOffsetWorldSpace=Vector3.new(0,2.5,0)},App.EspGui)
	local nl=New("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,15),Font=Enum.Font.GothamBold,TextSize=11,TextColor3=col,TextStrokeTransparency=0.35,Text=txt},bb)
	local dl=New("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(0,15),Size=UDim2.new(1,0,0,13),Font=Enum.Font.Gotham,TextSize=10,TextColor3=RGB(230,230,230),TextStrokeTransparency=0.4,Text=""},bb)
	local hb=New("Frame",{Position=UDim2.fromOffset(25,31),Size=UDim2.fromOffset(96,4),BackgroundColor3=RGB(30,30,30),BorderSizePixel=0},bb)
	local e={bb=bb,name=nl,dist=dl,hpBack=hb,hpFill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=RGB(60,220,120),BorderSizePixel=0},hb)}; ApplyEspScale(e,60); return e
end
Track(Players.PlayerRemoving:Connect(function(pl)
	if App.playerEntries[pl] then pcall(function() App.playerEntries[pl].bb:Destroy() end); App.playerEntries[pl]=nil end
	if pl.Character and App.highlights[pl.Character] then pcall(function() App.highlights[pl.Character]:Destroy() end); App.highlights[pl.Character]=nil end
end))
local WallRayParams=RaycastParams.new(); WallRayParams.FilterType,WallRayParams.IgnoreWater=Enum.RaycastFilterType.Exclude,true
local function IsBehindWall(cp,pt,ch) WallRayParams.FilterDescendantsInstances={LocalPlayer.Character,ch}; return workspace:Raycast(cp,pt.Position-cp,WallRayParams)~=nil end
local MAX_HIGHLIGHTS=40
local function UpdatePlayersESP(cp)
	local seen,seenC,hlC={},{},0; local pC,hC,wC=HexToColor3(Config.PlayerColor,RGB(255,90,90)),HexToColor3(Config.HighlightColor,RGB(255,90,90)),HexToColor3(Config.WallHighlightColor,RGB(180,100,255))
	if Config.ESPPlayers and not Guard.PanicActive then
		local cand={}; for _,pl in ipairs(Players:GetPlayers()) do if pl~=LocalPlayer and pl.Character then local pt=GetHeadPart(pl.Character); if pt then local d=(pt.Position-cp).Magnitude; if d<=(Config.PlayerDist or 800) then cand[#cand+1]={pl=pl,ch=pl.Character,pt=pt,d=d} end end end end
		table.sort(cand,function(a,b) return a.d<b.d end)
		for i=1,math.min(#cand,MAX_HIGHLIGHTS) do
			local it=cand[i]; seen[it.pl]=true; local e=App.playerEntries[it.pl] or NewEspEntry(it.pt,pC,it.pl.DisplayName); App.playerEntries[it.pl]=e
			e.bb.Adornee,e.name.Text,e.name.TextColor3=it.pt,it.pl.DisplayName,pC; e.name.Visible,e.dist.Visible,e.hpBack.Visible=Config.ESPName,Config.ESPDist,Config.ESPHealth; ApplyEspScale(e,it.d)
			if Config.ESPHealth then local h=it.ch:FindFirstChildOfClass("Humanoid"); if h then local pct=math.clamp(h.Health/math.max(h.MaxHealth,1),0,1); e.hpFill.Size,e.hpFill.BackgroundColor3=UDim2.fromScale(pct,1),RGB(255,90,90):Lerp(RGB(60,220,120),pct) end end
			if Config.ESPDist then e.dist.Text=string.format("%d m",math.floor(it.d)) end
			if Config.ESPHighlight and hlC<MAX_HIGHLIGHTS then hlC+=1; seenC[it.ch]=true; local col=(Config.WallCheckColor and it.d<=250 and IsBehindWall(cp,it.pt,it.ch)) and wC or hC; local hl=App.highlights[it.ch]; if not hl or not hl.Parent then hl=New("Highlight",{Name="ZYROX_HL",Adornee=it.ch,FillTransparency=0.75,OutlineTransparency=0,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop},App.EspGui); App.highlights[it.ch]=hl end; hl.FillColor,hl.OutlineColor=col,col end
		end
	end
	for k,e in pairs(App.playerEntries) do if not seen[k] then pcall(function() e.bb:Destroy() end); App.playerEntries[k]=nil end end
	for ch,hl in pairs(App.highlights) do if not seenC[ch] or not ch.Parent or not Config.ESPHighlight or not Config.ESPPlayers or Guard.PanicActive then pcall(function() hl:Destroy() end); App.highlights[ch]=nil end end
end
local function UpdateZombiesESP(cp)
	local seen={}; local zC,bC=HexToColor3(Config.ZombieColor,RGB(70,224,136)),HexToColor3(Config.BossColor,RGB(255,90,90))
	if Config.ESPZombies and not Guard.PanicActive then
		for _,m in ipairs(CollectInfectedModels()) do local k,h,hd=ClassifyInfected(m); if k and h and hd then local d=(hd.Position-cp).Magnitude; if d<=(Config.ZombieDist or 600) then seen[m]=true; local col=(k=="Boss") and bC or zC; local tag=Config.ESPZombieName and string.format("[%s] %s",k:upper(),m.Name) or m.Name; local e=App.zombieEntries[m] or NewEspEntry(hd,col,tag); App.zombieEntries[m]=e; e.bb.Adornee,e.name.Text,e.name.TextColor3=hd,tag,col; e.name.Visible,e.dist.Visible,e.hpBack.Visible=Config.ESPZombieName==true,Config.ESPZombieDist==true,Config.ESPZombieHealth==true; ApplyEspScale(e,d); if Config.ESPZombieDist then e.dist.Text=string.format("%d m",math.floor(d)) end; if Config.ESPZombieHealth then local pct=math.clamp(h.Health/math.max(h.MaxHealth,1),0,1); e.hpFill.Size,e.hpFill.BackgroundColor3=UDim2.fromScale(pct,1),col end end end end
	end
	for m,e in pairs(App.zombieEntries) do if not seen[m] or not m.Parent then pcall(function() e.bb:Destroy() end); App.zombieEntries[m]=nil end end
end
local function UpdateItemsESP(cp)
	local seen,iC={},HexToColor3(Config.ItemColor,RGB(255,210,80))
	if Config.ESPItems and not Guard.PanicActive then
		local drops=workspace:FindFirstChild("WarZWorldDrops"); if drops then local maxD=Config.ItemDist or 300; for _,d in ipairs(drops:GetChildren()) do local pp=d:FindFirstChild("PickupPoint"); if pp and pp:IsA("BasePart") and math.abs(pp.Position.X-cp.X)<=maxD and (pp.Position-cp).Magnitude<=maxD then local dist=(pp.Position-cp).Magnitude; seen[d]=true; local e=App.itemEntries[d]; if not e then local nm="Item"; local vis=d:FindFirstChild("Visual"); if vis then for _,v in ipairs(vis:GetChildren()) do local id=v.Name:match("Item_(%d+)"); if id then nm=GetItemName(tonumber(id)); break end end end; e=NewEspEntry(pp,iC,nm); App.itemEntries[d]=e end; e.bb.Adornee,e.name.TextColor3,e.dist.Text,e.hpBack.Visible=pp,iC,string.format("%d m",math.floor(dist)),false; ApplyEspScale(e,dist) end end end
	end
	for k,e in pairs(App.itemEntries) do if not seen[k] then pcall(function() e.bb:Destroy() end); App.itemEntries[k]=nil end end
end
task.spawn(function() while not App.Destroyed and not Env.ZYROX_UNLOADED do local cam=workspace.CurrentCamera; if cam and not Guard.PanicActive then local cp=cam.CFrame.Position; if Config.ESPPlayers or next(App.playerEntries) or next(App.highlights) then pcall(UpdatePlayersESP,cp) end; if Config.ESPZombies or next(App.zombieEntries) then pcall(UpdateZombiesESP,cp) end; if Config.ESPItems or next(App.itemEntries) then pcall(UpdateItemsESP,cp) end end; task.wait(0.5) end end)

local BW,BH,SW=750,588,176
local function ViewSize() local s=App.Screen and App.Screen.AbsoluteSize or Vector2.zero; return (s.X>0 and s.Y>0) and s or (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280,720)) end
local UI_BASE_SCALE=0.85
local function TargetScale() local v=ViewSize(); local fit=math.min(v.X*0.97/BW,v.Y*0.95/BH); return math.clamp(math.min(fit*(Config.Maximized and 1 or 0.92),Config.Maximized and 1.4 or 1.1)*UI_BASE_SCALE*(Config.UIScalePercent/100),0.3,math.max(0.3,fit)) end
local function ApplyScale(a) if App.Opening or not App.MainScale or not App.Main then return end; if a and App.Main.Visible then Tween(App.MainScale,0.2,{Scale=TargetScale()},Enum.EasingStyle.Quint) else App.MainScale.Scale=TargetScale() end end
local function PlayOpen()
	App.AnimToken+=1; local tok=App.AnimToken; App.Opening=true; local t=TargetScale()
	Config.WindowX,Config.WindowY=math.clamp(Config.WindowX or 0.5,0.2,0.8),math.clamp(Config.WindowY or 0.5,0.2,0.8)
	App.Main.Size,App.Main.AnchorPoint,App.Main.Position=UDim2.fromOffset(BW,BH),Vector2.new(0.5,0.5),UDim2.fromScale(Config.WindowX,Config.WindowY)
	App.MainScale.Scale,App.Main.Visible=math.max(0.35,t*0.65),true
	Tween(App.MainScale,0.24,{Scale=t},Enum.EasingStyle.Quint)
	task.delay(0.26,function() if tok==App.AnimToken then App.Opening=false end end)
end
local function PlayClose()
	App.AnimToken+=1; local tok=App.AnimToken; App.Opening=true; local s0=App.MainScale.Scale
	Tween(App.MainScale,0.18,{Scale=math.max(0.2,s0*0.5)},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
	task.delay(0.19,function() if tok==App.AnimToken then App.Main.Visible,App.MainScale.Scale,App.Opening=false,s0,false end end)
end
local function SetWindow(v) SetConfig("WindowVisible",v); if v then PlayOpen() else PlayClose() end end
local function ClampCenterToScreen(cx,cy,hw,hh) local s=ViewSize(); local px,py=math.max(16,hw or 0),math.max(16,hh or 0); return math.clamp(cx,px,math.max(px,s.X-px)),math.clamp(cy,py,math.max(py,s.Y-py)) end
local function SavePosition(t,kx,ky)
	local s=ViewSize(); if s.X<=0 or s.Y<=0 then return end; local ap,sz,pos=t.AnchorPoint,t.AbsoluteSize,t.AbsolutePosition
	local cx,cy=ClampCenterToScreen(pos.X+sz.X*ap.X,pos.Y+sz.Y*ap.Y,12,12); local fx,fy=math.clamp(cx/s.X,0.05,0.95),math.clamp(cy/s.Y,0.05,0.95)
	t.Position=UDim2.fromScale(fx,fy); SetConfig(kx,math.floor(fx*10000)/10000); SetConfig(ky,math.floor(fy*10000)/10000)
end
local function MakeDraggable(handle,target,kx,ky,onClick,opts)
	opts=opts or {}; local th=opts.threshold or 8; local act,drag,moved=nil,false,false; local sp,sc,lc=Vector3.zero,Vector2.zero,Vector2.zero
	handle.InputBegan:Connect(function(i) if drag or not IsPointer(i) then return end; act,drag,moved,sp=i.UserInputType,true,false,i.Position; local sz,ap=target.AbsoluteSize,target.AnchorPoint; sc=target.AbsolutePosition+Vector2.new(sz.X*ap.X,sz.Y*ap.Y); lc=sc; if opts.onPress then opts.onPress() end end)
	Track(UIS.InputChanged:Connect(function(i)
		if not drag or not IsMove(i) then return end
		if (act==Enum.UserInputType.MouseButton1 and i.UserInputType~=Enum.UserInputType.MouseMovement) or (act==Enum.UserInputType.Touch and i.UserInputType~=Enum.UserInputType.Touch) then return end
		local d=i.Position-sp; if not moved and d.Magnitude>th then moved=true; if opts.onDragStart then opts.onDragStart() end end
		if moved then local nx,ny=ClampCenterToScreen(sc.X+d.X,sc.Y+d.Y,16,16); lc=Vector2.new(nx,ny); target.Position=UDim2.fromOffset(nx,ny) end
	end))
	local function finish(i) if not drag or (i and act and i.UserInputType~=act) then return end; local wm=moved; drag,moved,act=false,false,nil; if wm then target.Position=UDim2.fromOffset(lc.X,lc.Y); SavePosition(target,kx,ky) end; if opts.onRelease then opts.onRelease(wm) end; if not wm and onClick then onClick() end end
	Track(UIS.InputEnded:Connect(function(i) if IsPointer(i) then finish(i) end end)); Track(handle.InputEnded:Connect(function(i) if IsPointer(i) then finish(i) end end))
end
local function Toast(txt,on)
	if App.Destroyed or Guard.PanicActive or not App.Screen then return end; if App.ActiveToast then App.ActiveToast:Destroy(); App.ActiveToast=nil end
	local t=New("TextLabel",{Size=UDim2.fromOffset(0,36),AutomaticSize=Enum.AutomaticSize.X,AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,48),BorderSizePixel=0,Text=txt,TextSize=12,Font=FNT.M,BackgroundColor3=Theme.Surface2,TextColor3=Theme.Text,ZIndex=300},App.Screen)
	Corner(t,12); Stroke(t,Theme.Accent,1,0.35); Pad(t,36,18,0,0)
	Corner(New("Frame",{Size=UDim2.fromOffset(8,8),Position=UDim2.new(0,-22,0.5,-4),BorderSizePixel=0,BackgroundColor3=(on==true) and RGB(70,200,120) or (on==false and Theme.Muted or Theme.Accent)},t),4)
	App.ActiveToast=t; Tween(t,0.3,{Position=UDim2.new(0.5,0,1,-26)},Enum.EasingStyle.Back)
	task.delay(1.8,function() if App.ActiveToast==t and t.Parent then Tween(t,0.22,{Position=UDim2.new(0.5,0,1,48)},Enum.EasingStyle.Quad,Enum.EasingDirection.In); task.delay(0.25,function() if t.Parent then t:Destroy() end; if App.ActiveToast==t then App.ActiveToast=nil end end) end end)
end

local function SetPanicHide(active)
	Guard.PanicActive=active; pcall(ApplyMoveMods); pcall(ApplyFastReload)
	if active then
		App.CurrentTarget,App.LockedTarget=nil,nil; ReleaseAutoFire(0,0)
		for _,g in ipairs({App.Screen,App.ToggleGui,App.StatsGui,App.EspGui,App.FovGui,App.CrosshairGui,App.MobileGui}) do if g then pcall(function() g.Enabled=false end) end end
	else
		for _,g in ipairs({App.Screen,App.ToggleGui}) do if g then g.Enabled=true end end
		if App.EspGui then App.EspGui.Enabled=(Config.ESPPlayers or Config.ESPZombies or Config.ESPItems)==true end
		if App.StatsGui then App.StatsGui.Enabled=Config.StatsVisible==true end; RebuildCrosshair(); RefreshMobileBtnVisual(); Toast("คืนค่าหน้าจอและฟังก์ชันแล้ว")
	end
end

do
	App.Main=New("Frame",{Name="Main",Size=UDim2.fromOffset(BW,BH),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(Config.WindowX,Config.WindowY),BorderSizePixel=0,BackgroundTransparency=1,Active=false,Visible=false,ZIndex=2},App.Screen)
	App.Deco=New("Frame",{Name="Deco",Size=UDim2.new(1,-100,1,-84),Position=UDim2.fromOffset(88,72),BorderSizePixel=0,BackgroundColor3=Theme.Bg,BackgroundTransparency=0.02,ClipsDescendants=true,ZIndex=1},App.Main); Corner(App.Deco,18)
	New("TextLabel",{Size=UDim2.fromOffset(500,100),AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-18,1,-6),BackgroundTransparency=1,Text="ZYROX SHOP",Font=FNT.B,TextSize=68,TextColor3=Theme.Accent,TextXAlignment=Enum.TextXAlignment.Right,TextTransparency=0.94,ZIndex=1},App.Deco)
	local inner=New("Frame",{Size=UDim2.new(1,-8,1,-8),Position=UDim2.fromOffset(4,4),BackgroundTransparency=1,ZIndex=2},App.Deco); Corner(inner,15); Stroke(inner,Theme.Accent,1,0.86); AddHudBrackets(inner,10,Theme.Accent2,0.4)
	New("UIGradient",{Rotation=45,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Theme.Accent),ColorSequenceKeypoint.new(0.5,Theme.Accent2),ColorSequenceKeypoint.new(1,Theme.Stroke)})},Stroke(App.Deco,Color3.new(1,1,1),1.5,0.15))
	App.MainScale=New("UIScale",{Scale=TargetScale()},App.Main); Track(App.Screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() ApplyScale(false) end))

	local Top=New("Frame",{Size=UDim2.new(1,-56,0,56),Position=UDim2.fromOffset(28,8),BackgroundColor3=Theme.Bg,BorderSizePixel=0,BackgroundTransparency=0,ClipsDescendants=true,ZIndex=20},App.Main); Corner(Top,18)
	New("UIGradient",{Rotation=0,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Theme.Stroke),ColorSequenceKeypoint.new(0.5,Theme.Accent2),ColorSequenceKeypoint.new(1,Theme.Stroke)})},Stroke(Top,Color3.new(1,1,1),1.4,0.2))
	local Badge=New("Frame",{Size=UDim2.fromOffset(36,36),Position=UDim2.fromOffset(13,10),BackgroundColor3=Theme.Surface2,BorderSizePixel=0,ZIndex=22},Top); Corner(Badge,10); Stroke(Badge,Theme.Accent2,1.2,0.25)
	local BadgeZ=Text(Badge,"Z",18,FNT.B,Color3.new(1,1,1),Enum.TextXAlignment.Center); BadgeZ.Size,BadgeZ.ZIndex=UDim2.fromScale(1,1),23; GoldGrad(BadgeZ,35)
	local Brand=Text(Top,"",15,FNT.B,"Text"); Brand.RichText,Brand.Text,Brand.Position,Brand.Size,Brand.ZIndex=true,'ZYROX <font color="#'..Theme.Accent:ToHex()..'">SHOP</font>',UDim2.fromOffset(58,10),UDim2.new(0,125,0,22),22
	local EditionTag=New("TextLabel",{Size=UDim2.fromOffset(66,16),Position=UDim2.fromOffset(175,13),BackgroundColor3=Theme.Accent,BackgroundTransparency=0.85,Text="VIP LUXURY",TextColor3=Theme.Accent2,Font=FNT.B,TextSize=8,BorderSizePixel=0,ZIndex=22},Top); Corner(EditionTag,4); Stroke(EditionTag,Theme.Accent,1,0.45)
	App.BrandSub=Text(Top,tostring(game.Name or ""),10,FNT.R,"Muted"); App.BrandSub.Position,App.BrandSub.Size,App.BrandSub.ZIndex=UDim2.fromOffset(58,31),UDim2.new(1,-280,0,16),22
	local function WinBtn(kind,xOff,danger)
		local b=New("TextButton",{Size=UDim2.fromOffset(32,32),Position=UDim2.new(1,xOff,0.5,-16),BackgroundColor3=Theme.Surface2,BorderSizePixel=0,Text="",AutoButtonColor=false,ZIndex=24},Top); Corner(b,9); Stroke(b,Theme.Stroke,1,0.4)
		local paint=Icon(b,kind,7,7); paint(Theme.Text)
		b.MouseEnter:Connect(function() b.BackgroundColor3=danger and RGB(200,70,80) or Theme.Button; paint(danger and Color3.new(1,1,1) or Theme.Accent2) end)
		b.MouseLeave:Connect(function() b.BackgroundColor3=Theme.Surface2; paint(Theme.Text) end); return b
	end
	local MinBtn,CloseBtn=WinBtn("minus",-86,false),WinBtn("close",-48,true); CloseBtn.MouseButton1Click:Connect(function() SetWindow(false) end)
	local pill=New("Frame",{Size=UDim2.fromOffset(114,26),Position=UDim2.new(1,-210,0.5,-13),BackgroundColor3=Theme.Surface2,BorderSizePixel=0,ZIndex=22},Top); Corner(pill,8); Stroke(pill,Theme.Stroke,1,0.4)
	Corner(New("Frame",{Size=UDim2.fromOffset(6,6),Position=UDim2.fromOffset(11,10),BackgroundColor3=Theme.Accent2,BorderSizePixel=0,ZIndex=23},pill),3)
	App.TopClockLabel=Text(pill,"",11,FNT.M,"Sub"); App.TopClockLabel.Position,App.TopClockLabel.Size,App.TopClockLabel.ZIndex=UDim2.fromOffset(24,0),UDim2.new(1,-28,1,0),23
	MakeDraggable(Top,App.Main,"WindowX","WindowY")
	MinBtn.MouseButton1Click:Connect(function() if App.Opening then return end; SetWindow(false) end)

	App.Rail=New("Frame",{Size=UDim2.new(0,64,1,-84),Position=UDim2.fromOffset(12,72),BackgroundColor3=Theme.Bg,BorderSizePixel=0,BackgroundTransparency=0,ClipsDescendants=true,ZIndex=10},App.Main); Corner(App.Rail,18); Stroke(App.Rail,Theme.Stroke,1,0.3)
	local CatList=New("ScrollingFrame",{Size=UDim2.new(1,-16,1,-80),Position=UDim2.fromOffset(8,10),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=Theme.Accent,ScrollBarImageTransparency=0.3,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,ElasticBehavior=Enum.ElasticBehavior.Never,ZIndex=12},App.Rail); List(CatList,4); Pad(CatList,0,4,1,1)
	local UserBox=New("Frame",{Size=UDim2.new(1,-16,0,52),Position=UDim2.new(0,8,1,-60),BackgroundColor3=Theme.Surface2,BorderSizePixel=0,ZIndex=12},App.Rail); Corner(UserBox,11); Stroke(UserBox,Theme.Stroke,1,0.4)
	local Avatar=New("ImageLabel",{Size=UDim2.fromOffset(34,34),Position=UDim2.new(0,9,0.5,-17),BackgroundColor3=Theme.Button,BorderSizePixel=0,Image="rbxthumb://type=AvatarHeadShot&id="..LocalPlayer.UserId.."&w=60&h=60",ZIndex=13},UserBox); Corner(Avatar,17); Stroke(Avatar,Theme.Accent,1.5,0.15)
	local UName,UTag=Text(UserBox,LocalPlayer.DisplayName,12,FNT.B,"Text"),Text(UserBox,"@"..LocalPlayer.Name,10,FNT.R,"Muted")
	UName.Position,UName.Size,UName.ZIndex=UDim2.fromOffset(52,9),UDim2.new(1,-58,0,18),13; UTag.Position,UTag.Size,UTag.ZIndex=UDim2.fromOffset(52,27),UDim2.new(1,-58,0,14),13

	App.Body=New("Frame",{Size=UDim2.new(1,-100,1,-84),Position=UDim2.fromOffset(88,72),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=4},App.Main); Pad(App.Body,14,10,12,10)
	local function SetSidebarExpanded(exp)
		local w=exp and SW or 64
		Tween(App.Rail,0.22,{Size=UDim2.new(0,w,1,-84)},Enum.EasingStyle.Quint)
		for _,f in ipairs({App.Body,App.Deco}) do Tween(f,0.22,{Position=UDim2.fromOffset(w+24,72),Size=UDim2.new(1,-(w+36),1,-84)},Enum.EasingStyle.Quint) end
	end
	App.Rail.MouseEnter:Connect(function() SetSidebarExpanded(true) end); App.Rail.MouseLeave:Connect(function() SetSidebarExpanded(false) end)
	App.CatList=CatList
end

local function CatGroup(n) local l=Text(App.CatList,n,10,FNT.B,"Muted"); l.Size,l.LayoutOrder,l.ZIndex=UDim2.new(1,0,0,26),Next(App.CatList),13; Pad(l,10,0,6,0); return l end
local function SelectTab(id)
	if not App.Pages[id] then id="Home" end; SetConfig("LastTab",id,true); local ch=id~=App.CurrentTab; App.CurrentTab=id
	for pid,p in pairs(App.Pages) do p.Visible=(pid==id) end
	if ch then local p=App.Pages[id]; p.Position=UDim2.fromOffset(0,10); Tween(p,0.22,{Position=UDim2.fromOffset(0,0)},Enum.EasingStyle.Quint) end
	for _,t in ipairs(App.TabList) do t.active=(t.id==id); t.paint() end
end
local function Category(name,id,kind)
	local b=New("TextButton",{Size=UDim2.new(1,0,0,42),BackgroundTransparency=1,BorderSizePixel=0,Text="",AutoButtonColor=false,LayoutOrder=Next(App.CatList),ZIndex=14},App.CatList); Corner(b,12)
	local bst,setIcon,lbl=Stroke(b,Theme.Accent,1,1),Icon(b,kind,15,12),Text(b,name,13,FNT.M); lbl.Position,lbl.Size,lbl.ZIndex=UDim2.fromOffset(44,0),UDim2.new(1,-48,1,0),15
	local tab={id=id,active=false,hover=false}
	function tab.paint() b.BackgroundColor3,b.BackgroundTransparency=tab.active and Theme.Accent or Theme.Button,tab.active and 0 or (tab.hover and 0.45 or 1); bst.Color,bst.Transparency=Theme.Accent2,tab.active and 0.35 or 1; local c=tab.active and Theme.OnAccent or Theme.Sub; lbl.TextColor3=c; setIcon(c) end
	App.TabList[#App.TabList+1]=tab; tab.paint(); b.MouseEnter:Connect(function() tab.hover=true; tab.paint() end); b.MouseLeave:Connect(function() tab.hover=false; tab.paint() end); b.MouseButton1Click:Connect(function() SelectTab(id) end)
end
local function MakePage(id,title,sub)
	local p=New("ScrollingFrame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=Theme.Accent,ScrollBarImageTransparency=0.4,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false,ZIndex=5},App.Body); List(p,8); Pad(p,0,8,0,14)
	local h=New("Frame",{Size=UDim2.new(1,0,0,56),BackgroundTransparency=1,LayoutOrder=Next(p)},p)
	local t,s=Text(h,title,22,FNT.B,"Text"),Text(h,sub or "",11,FNT.R,"Muted"); t.Size,s.Position,s.Size=UDim2.new(1,0,0,28),UDim2.fromOffset(0,28),UDim2.new(1,0,0,18)
	local hb=New("Frame",{Size=UDim2.new(1,0,0,2),Position=UDim2.fromOffset(0,50),BorderSizePixel=0,BackgroundColor3=Color3.new(1,1,1)},h); Corner(hb,1); GoldGrad(hb,0).Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.45,0.5),NumberSequenceKeypoint.new(1,1)})
	App.Pages[id]=p; return p
end

for id in string.gmatch(Config.CollapsedSections,"[^|]+") do App.Collapsed[id]=true end
local function SaveCollapsed() local t={}; for id,v in pairs(App.Collapsed) do if v then t[#t+1]=id end end; table.sort(t); SetConfig("CollapsedSections",table.concat(t,"|")) end
local CurrentSection=nil
local function Section(p,title)
	local hdr=New("TextButton",{Size=UDim2.new(1,0,0,34),BackgroundTransparency=1,Text="",AutoButtonColor=false,LayoutOrder=Next(p)},p)
	Corner(New("Frame",{Size=UDim2.fromOffset(3,14),Position=UDim2.new(0,2,0.5,-7),BorderSizePixel=0,BackgroundColor3=Color3.new(1,1,1)},hdr),2); GoldGrad(hdr:FindFirstChildOfClass("Frame"),90)
	local lbl=Text(hdr,title,13,FNT.B,"Accent"); lbl.Position,lbl.Size=UDim2.fromOffset(14,0),UDim2.new(1,-44,1,0)
	local chev=New("Frame",{Size=UDim2.fromOffset(14,14),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(1,-18,0.5,0),BackgroundTransparency=1},hdr)
	local c1,c2=New("Frame",{Size=UDim2.fromOffset(8,2),Position=UDim2.fromOffset(1,6),Rotation=45,BackgroundColor3=Theme.Muted,BorderSizePixel=0},chev),New("Frame",{Size=UDim2.fromOffset(8,2),Position=UDim2.fromOffset(6,6),Rotation=-45,BackgroundColor3=Theme.Muted,BorderSizePixel=0},chev); Corner(c1,1); Corner(c2,1)
	local sec={label=hdr,items={},collapsed=App.Collapsed[title]==true}
	function sec.refresh(a) local any=false; for _,it in ipairs(sec.items) do if it.matched then any=true end; it.frame.Visible=it.matched and not sec.collapsed end; hdr.Visible=(#sec.items==0) or any; local r=sec.collapsed and -90 or 0; if a then Tween(chev,0.16,{Rotation=r}) else chev.Rotation=r end end
	sec.refresh(false); hdr.MouseButton1Click:Connect(function() sec.collapsed=not sec.collapsed; App.Collapsed[title]=sec.collapsed; SaveCollapsed(); sec.refresh(true) end)
	CurrentSection=sec; App.SectionsByPage[p]=App.SectionsByPage[p] or {}; table.insert(App.SectionsByPage[p],sec); return sec
end
local function Register(row,s) if CurrentSection then table.insert(CurrentSection.items,{frame=row,search=string.lower(s or ""),matched=true}); CurrentSection.refresh(false) end end
local function AddSearchBar(p,ph)
	local w=Panel(p,UDim2.new(1,0,0,40)); local inp=New("TextBox",{Size=UDim2.new(1,-32,1,0),Position=UDim2.fromOffset(16,0),BackgroundTransparency=1,Text="",PlaceholderText=ph or "ค้นหาฟังก์ชัน...",ClearTextOnFocus=false,TextSize=12,Font=FNT.M,TextColor3=Theme.Text,PlaceholderColor3=Theme.Muted,TextXAlignment=Enum.TextXAlignment.Left},w)
	inp:GetPropertyChangedSignal("Text"):Connect(function() local q=inp.Text:lower(); for _,sec in ipairs(App.SectionsByPage[p] or {}) do for _,it in ipairs(sec.items) do it.matched=(q=="") or (it.search:find(q,1,true)~=nil) end; sec.refresh(false) end end)
end

local function AttachBadge(parent,risk,ro)
	if not risk then return end; local ir=risk:lower()=="risk"
	local tag=New("TextLabel",{Size=UDim2.fromOffset(64,18),Position=UDim2.new(1,-(ro or 138),0.5,-9),BackgroundColor3=ir and RGB(235,75,90) or RGB(45,185,110),BackgroundTransparency=0.84,Text=ir and "เสี่ยงแบน" or "SAFE",TextColor3=ir and RGB(255,115,125) or RGB(95,235,155),Font=FNT.B,TextSize=9.5,BorderSizePixel=0,ZIndex=4},parent); Corner(tag,5); Stroke(tag,ir and RGB(235,75,90) or RGB(45,185,110),1,0.55)
end
local function Toggle(p,o)
	local row=Panel(p,UDim2.new(1,0,0,62),"TextButton"); HoverRow(row); Register(row,o.title.." "..(o.desc or "")); local rs=row:FindFirstChildOfClass("UIStroke")
	local dot=New("Frame",{Size=UDim2.fromOffset(8,8),Position=UDim2.fromOffset(18,17),BackgroundColor3=RGB(70,220,120),BorderSizePixel=0,Visible=false,ZIndex=3},row); Corner(dot,4)
	local tw=o.badge and -154 or -92; local t,d=Text(row,o.title,13.5,FNT.B,"Text"),Text(row,o.desc or "",11.5,FNT.R,"Sub"); AttachBadge(row,o.badge)
	local trk=New("Frame",{Size=UDim2.fromOffset(46,24),Position=UDim2.new(1,-62,0.5,-12),BackgroundColor3=Theme.Button,BorderSizePixel=0},row); Corner(trk,12); local ts=Stroke(trk,Theme.Stroke,1,0.2)
	local fill=New("Frame",{Size=UDim2.fromScale(1,1),BorderSizePixel=0,BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=1},trk); Corner(fill,12); GoldGrad(fill,0)
	local knob=New("Frame",{Size=UDim2.fromOffset(18,18),Position=UDim2.fromOffset(3,3),BorderSizePixel=0},trk); Corner(knob,9); local state=Config[o.key]==true
	local function upd() if not state then dot.Visible=false; t.Position,d.Position=UDim2.fromOffset(18,11),UDim2.fromOffset(18,32); return end; local ok,res=true,true; if o.check then ok,res=pcall(o.check) end; dot.Visible,dot.BackgroundColor3=true,(ok and res==true) and RGB(70,220,120) or RGB(235,75,90); t.Position,d.Position=UDim2.fromOffset(32,11),UDim2.fromOffset(32,32) end
	t.Size,d.Size=UDim2.new(1,tw,0,20),UDim2.new(1,tw,0,18)
	local function rnd(a) Apply(fill,a,{BackgroundTransparency=state and 0 or 1}); Apply(knob,a,{Position=state and UDim2.fromOffset(25,3) or UDim2.fromOffset(3,3),BackgroundColor3=state and Theme.OnAccent or Theme.Sub}); ts.Color=state and Theme.Accent2 or Theme.Stroke; if rs then rs.Color,rs.Transparency=state and Theme.Accent or Theme.Stroke,state and 0.45 or 0.3 end; upd() end
	rnd(false); row.MouseButton1Click:Connect(function()
		if o.canToggle and not o.canToggle(not state) then
			state = false
			SetConfig(o.key, false, true)
			rnd(false)
			SafeCall(o.callback, false)
			return
		end
		state=not state; SetConfig(o.key,state); rnd(true); SafeCall(o.callback,state); task.spawn(function() for _,fn in ipairs(App.StatusCheckers) do pcall(fn) end end)
	end)
	App.StatusCheckers[#App.StatusCheckers+1]=upd; App.Refreshers[#App.Refreshers+1]=function() state=Config[o.key]==true; rnd(false); SafeCall(o.callback,state) end; SafeDefer(o.callback,state); task.defer(upd)
end
local function Slider(p,o)
	local min,max,step=o.min,o.max,o.step or 1; local row=Panel(p,UDim2.new(1,0,0,74)); Register(row,o.title.." "..(o.desc or ""))
	local tw=o.badge and -185 or -110; local t,d=Text(row,o.title,13.5,FNT.B,"Text"),Text(row,o.desc or "",11.5,FNT.R,"Sub"); t.Position,t.Size,d.Position,d.Size=UDim2.fromOffset(18,10),UDim2.new(1,tw,0,20),UDim2.fromOffset(18,30),UDim2.new(1,tw,0,16)
	if o.badge then AttachBadge(row,o.badge,174) end
	local pill=New("Frame",{Size=UDim2.fromOffset(84,24),Position=UDim2.new(1,-100,0,9),BackgroundColor3=Theme.Surface2,BorderSizePixel=0},row); Corner(pill,7); local ps=Stroke(pill,Theme.Accent,1,0.4)
	local val=New("TextBox",{Size=UDim2.fromOffset(84,24),Position=UDim2.new(1,-100,0,9),BackgroundTransparency=1,BorderSizePixel=0,Text="",TextSize=11.5,Font=FNT.B,TextColor3=Theme.Accent2,TextXAlignment=Enum.TextXAlignment.Center,ClearTextOnFocus=false,ZIndex=3},row)
	local bar=New("Frame",{Size=UDim2.new(1,-36,0,6),Position=UDim2.fromOffset(18,57),BackgroundColor3=Theme.Button,BorderSizePixel=0},row); Corner(bar,3)
	local fill=New("Frame",{Size=UDim2.fromScale(0,1),BorderSizePixel=0,BackgroundColor3=Color3.new(1,1,1)},bar); Corner(fill,3); GoldGrad(fill,0)
	local knob=New("Frame",{Size=UDim2.fromOffset(16,16),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),BackgroundColor3=Theme.Text,BorderSizePixel=0},bar); Corner(knob,8); Stroke(knob,Theme.Accent,2.5,0)
	local hit=New("TextButton",{Size=UDim2.new(1,-36,0,28),Position=UDim2.fromOffset(18,46),BackgroundTransparency=1,Text="",AutoButtonColor=false},row)
	local value=math.clamp(Config[o.key] or min,min,max); if value==0 then value=0 end
	local function show() local a=(value-min)/(max-min); fill.Size,knob.Position,val.Text=UDim2.fromScale(a,1),UDim2.fromScale(a,0.5),string.format("%g",value)..(o.suffix or "") end
	local function setV(v,fire,exact) v=exact and math.clamp(v,min,max) or math.clamp(math.floor((v-min)/step+0.5)*step+min,min,max); v=math.floor(v*1000+0.5)/1000; if v==0 then v=0 end; if v==value and fire then show(); return end; value=v; show(); if fire then SetConfig(o.key,v); SafeCall(o.callback,v) end end
	val.Focused:Connect(function() ps.Color,ps.Transparency,val.Text=Theme.Text,0,string.format("%g",value) end)
	val.FocusLost:Connect(function() ps.Color,ps.Transparency=Theme.Accent,0.4; local n=tonumber(val.Text:match("[%-%.%d]+") or ""); if n then setV(n,true,true) else show() end end)
	local drag=false; local function fx(x) setV(min+(max-min)*math.clamp((x-bar.AbsolutePosition.X)/math.max(1,bar.AbsoluteSize.X),0,1),true,false) end
	hit.InputBegan:Connect(function(i) if IsPointer(i) then drag,p.ScrollingEnabled=true,false; knob.Size=UDim2.fromOffset(19,19); fx(i.Position.X) end end)
	Track(UIS.InputChanged:Connect(function(i) if drag and IsMove(i) then fx(i.Position.X) end end)); Track(UIS.InputEnded:Connect(function(i) if drag and IsPointer(i) then drag,p.ScrollingEnabled=false,true; knob.Size=UDim2.fromOffset(16,16) end end))
	show(); App.Refreshers[#App.Refreshers+1]=function() value=math.clamp(Config[o.key] or min,min,max); if value==0 then value=0 end; show(); SafeCall(o.callback,value) end; SafeDefer(o.callback,value)
end
local function Dropdown(p,o)
	local opts,open,bh,ih=o.options or {},false,58,32; local row=Panel(p,UDim2.new(1,0,0,bh)); row.ClipsDescendants=true; Register(row,o.title.." "..(o.desc or ""))
	local hb=New("TextButton",{Size=UDim2.new(1,0,0,bh),BackgroundTransparency=1,Text="",AutoButtonColor=false},row); local tw=o.badge and -265 or -195
	local t,d=Text(hb,o.title,13.5,FNT.B,"Text"),Text(hb,o.desc or "คลิกเพื่อเลือกตัวเลือก",11.5,FNT.R,"Sub"); t.Position,t.Size,d.Position,d.Size=UDim2.fromOffset(18,10),UDim2.new(1,tw,0,18),UDim2.fromOffset(18,30),UDim2.new(1,tw,0,16)
	if o.badge then AttachBadge(hb,o.badge,250) end
	local sb=New("Frame",{Size=UDim2.fromOffset(162,28),Position=UDim2.new(1,-178,0.5,-14),BackgroundColor3=Theme.Surface2,BorderSizePixel=0},hb); Corner(sb,7); Stroke(sb,Theme.Accent,1,0.4)
	local cur=Config[o.key] or opts[1] or "-"; local st=Text(sb,tostring(cur),10.5,FNT.B,"Accent2",Enum.TextXAlignment.Center); st.Size=UDim2.fromScale(1,1)
	local lh=New("Frame",{Size=UDim2.new(1,-36,0,#opts*(ih+4)),Position=UDim2.fromOffset(18,bh+2),BackgroundTransparency=1},row); List(lh,4)
	local function tog() open=not open; Tween(row,0.18,{Size=UDim2.new(1,0,0,open and (bh+#opts*(ih+4)+10) or bh)}) end
	for _,opt in ipairs(opts) do local ob=New("TextButton",{Size=UDim2.new(1,0,0,ih),BackgroundColor3=Theme.Surface2,TextColor3=Theme.Text,BorderSizePixel=0,Text="   "..tostring(opt),TextSize=12,Font=FNT.M,TextXAlignment=Enum.TextXAlignment.Left,AutoButtonColor=false},lh); Corner(ob,7); ob.MouseEnter:Connect(function() ob.BackgroundColor3,ob.TextColor3=Theme.Button,Theme.Accent2 end); ob.MouseLeave:Connect(function() ob.BackgroundColor3,ob.TextColor3=Theme.Surface2,Theme.Text end); ob.MouseButton1Click:Connect(function() cur=opt; st.Text=tostring(opt); SetConfig(o.key,opt); tog(); SafeCall(o.callback,opt) end) end
	hb.MouseButton1Click:Connect(tog); App.Refreshers[#App.Refreshers+1]=function() cur=Config[o.key] or opts[1] or "-"; st.Text=tostring(cur); SafeCall(o.callback,cur) end; SafeDefer(o.callback,cur)
end
local function ColorPicker(p,o)
	local row=Panel(p,UDim2.new(1,0,0,82)); Register(row,o.title.." "..(o.desc or "")); local tw=o.badge and -165 or -110
	local t,d=Text(row,o.title,13.5,FNT.B,"Text"),Text(row,o.desc or "เลือกสีที่ต้องการใช้งาน",11,FNT.R,"Sub"); t.Position,t.Size,d.Position,d.Size=UDim2.fromOffset(18,10),UDim2.new(1,tw,0,18),UDim2.fromOffset(18,28),UDim2.new(1,tw,0,15)
	if o.badge then AttachBadge(row,o.badge,150) end
	local prev=New("Frame",{Size=UDim2.fromOffset(58,22),Position=UDim2.new(1,-74,0,12),BackgroundColor3=HexToColor3(Config[o.key]),BorderSizePixel=0},row); Corner(prev,6); Stroke(prev,Theme.Text,1,0.5)
	local sh=New("Frame",{Size=UDim2.new(1,-36,0,24),Position=UDim2.fromOffset(18,49),BackgroundTransparency=1},row); New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},sh)
	local btns={}; local function upd() local cur=tostring(Config[o.key] or "FFFFFF"):upper(); prev.BackgroundColor3=HexToColor3(cur); for _,it in ipairs(btns) do local s=it.hex==cur; it.stroke.Color,it.stroke.Thickness,it.stroke.Transparency=s and Theme.Text or Theme.Stroke,s and 2 or 1,s and 0 or 0.4 end end
	for _,sw in ipairs(ColorSwatches) do local b=New("TextButton",{Size=UDim2.fromOffset(22,22),BackgroundColor3=HexToColor3(sw.hex),BorderSizePixel=0,Text="",AutoButtonColor=false,LayoutOrder=Next(sh)},sh); Corner(b,6); btns[#btns+1]={stroke=Stroke(b,Theme.Stroke,1,0.4),hex=sw.hex}; b.MouseButton1Click:Connect(function() SetConfig(o.key,sw.hex); upd(); SafeCall(o.callback,sw.hex) end) end
	upd(); App.Refreshers[#App.Refreshers+1]=function() upd(); SafeCall(o.callback,Config[o.key]) end
end
local MouseDisplayNames={MouseButton1="คลิกซ้าย (MB1)",MouseButton2="คลิกขวา (MB2)",MouseButton3="คลิกกลาง (MB3)"}
local function Keybind(p,o)
	local fb,row=o.default or "Insert",Panel(p,UDim2.new(1,0,0,58),"TextButton"); HoverRow(row); Register(row,o.title.." "..(o.desc or "")); local tw=o.badge and -235 or -165
	local t,d=Text(row,o.title,13.5,FNT.B,"Text"),Text(row,o.desc or "คลิกแล้วกดปุ่มที่ต้องการเพื่อเปลี่ยน",11.5,FNT.R,"Sub"); t.Position,t.Size,d.Position,d.Size=UDim2.fromOffset(18,10),UDim2.new(1,tw,0,18),UDim2.fromOffset(18,30),UDim2.new(1,tw,0,16)
	if o.badge then AttachBadge(row,o.badge,220) end
	local kb=New("Frame",{Size=UDim2.fromOffset(132,28),Position=UDim2.new(1,-148,0.5,-14),BackgroundColor3=Theme.Surface2,BorderSizePixel=0},row); Corner(kb,7); local ks=Stroke(kb,Theme.Accent,1,0.4)
	local kt=Text(kb,MouseDisplayNames[tostring(Config[o.key] or fb)] or tostring(Config[o.key] or fb),11,FNT.B,"Accent2",Enum.TextXAlignment.Center); kt.Size=UDim2.fromScale(1,1)
	local lst,rdy,tk=false,false,0; local function upd() local raw=tostring(Config[o.key] or fb); kt.Text=lst and "กดปุ่ม / คลิกเมาส์..." or (MouseDisplayNames[raw] or raw); ks.Color=lst and Theme.Text or Theme.Accent end
	row.MouseButton1Click:Connect(function() if lst then return end; lst,rdy,tk,App.BindingKey=true,false,tick(),true; upd() end)
	Track(UIS.InputEnded:Connect(function(i) if lst and not rdy and IsPointer(i) then rdy=true end end))
	Track(UIS.InputBegan:Connect(function(i)
		if not lst or (not rdy and (tick()-tk)<0.2) then return end
		if i.UserInputType==Enum.UserInputType.Keyboard then lst,rdy=false,false; task.defer(function() App.BindingKey=false end); if i.KeyCode~=Enum.KeyCode.Escape and i.KeyCode~=Enum.KeyCode.Unknown then SetConfig(o.key,i.KeyCode.Name); SafeCall(o.callback,i.KeyCode.Name) end; upd()
		elseif o.allowMouse and i.UserInputType.Name:sub(1,11)=="MouseButton" then lst,rdy=false,false; task.defer(function() App.BindingKey=false end); SetConfig(o.key,i.UserInputType.Name); SafeCall(o.callback,i.UserInputType.Name); upd() end
	end)); App.Refreshers[#App.Refreshers+1]=function() lst,rdy=false,false; upd() end
end
local function InfoLabel(p,txt) local row=Panel(p,UDim2.new(1,0,0,36)); Register(row,txt); local l=Text(row,txt,11.5,FNT.M,"Sub"); l.Position,l.Size=UDim2.fromOffset(18,0),UDim2.new(1,-36,1,0); return row end

local function RefreshMobileBtnVisual()
	EnforceDeviceRules()
	if not App.MobileGui then return end; local sz=Config.MobileBtnSize; App.MobileBtn.Size=UDim2.fromOffset(sz,sz)
	local ib=App.MobileBtn:FindFirstChildOfClass("Frame"); if ib then ib.Position=UDim2.fromOffset(sz*0.5-9,sz*0.5-15) end
	App.MobileBtn.BackgroundColor3,App.MobileStroke.Color=App.MobileLocked and Theme.Accent or Theme.Bg,App.MobileLocked and Theme.Accent2 or Theme.Accent
	App.MobileText.Text,App.MobileText.TextColor3=App.MobileLocked and "LOCKED" or "LOCK",App.MobileLocked and Theme.OnAccent or Theme.Text; App.MobileIcon(App.MobileLocked and Theme.OnAccent or Theme.Accent2)
	App.MobileGui.Enabled=DeviceInfo.IsMobile and (not Guard.PanicActive) and Config.MobileAimbot and Config.MobileLockBtn and (Config.MobileBtnMode~="ล็อคอัตโนมัติ (Auto)")
end
do
	App.MobileGui=MakeGui("ZYROX_SHOP_Mobile",999997,false)
	App.MobileBtn=New("TextButton",{Size=UDim2.fromOffset(Config.MobileBtnSize,Config.MobileBtnSize),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(Config.MobileBtnX,Config.MobileBtnY),BackgroundColor3=Theme.Bg,BackgroundTransparency=0.12,BorderSizePixel=0,Text="",AutoButtonColor=false,Active=true},App.MobileGui)
	Corner(App.MobileBtn,999); App.MobileStroke=Stroke(App.MobileBtn,Theme.Accent,2,0.15); App.MobileIcon=Icon(App.MobileBtn,"target",Config.MobileBtnSize*0.5-9,Config.MobileBtnSize*0.5-15); App.MobileIcon(Theme.Accent2)
	App.MobileText=Text(App.MobileBtn,"LOCK",10,FNT.B,"Text",Enum.TextXAlignment.Center); App.MobileText.Size,App.MobileText.Position=UDim2.new(1,0,0,16),UDim2.new(0,0,0.5,6)
	MakeDraggable(App.MobileBtn,App.MobileBtn,"MobileBtnX","MobileBtnY",function() if DeviceInfo.IsMobile and Config.MobileBtnMode=="กดเปิด/ปิด (Toggle)" then App.MobileLocked=not App.MobileLocked; RefreshMobileBtnVisual() end end,{
		threshold=12,
		onPress=function() if DeviceInfo.IsMobile and Config.MobileBtnMode=="กดค้าง (Hold)" then App.MobileLocked=true; RefreshMobileBtnVisual() end end,
		onDragStart=function() if DeviceInfo.IsMobile and Config.MobileBtnMode=="กดค้าง (Hold)" then App.MobileLocked=false; RefreshMobileBtnVisual() end end,
		onRelease=function() if DeviceInfo.IsMobile and Config.MobileBtnMode=="กดค้าง (Hold)" then App.MobileLocked=false; RefreshMobileBtnVisual() end end,
	}); RefreshMobileBtnVisual()
end

local SaveStates={idle={"Auto Save",Theme.Accent},saving={"กำลังบันทึก...",RGB(240,190,60)},saved={"บันทึกแล้ว",RGB(70,200,120)},failed={"บันทึกไม่ได้",RGB(235,75,90)},unsupported={"ไม่รองรับไฟล์",RGB(235,75,90)}}
local function StatusPill(p,w)
	local pill=New("Frame",{Size=UDim2.fromOffset(w or 108,26),BackgroundColor3=Theme.Surface2,BorderSizePixel=0},p); Corner(pill,13); Stroke(pill,Theme.Stroke,1,0.3)
	local dot=Corner(New("Frame",{Size=UDim2.fromOffset(8,8),Position=UDim2.new(0,11,0.5,-4),BackgroundColor3=Theme.Accent,BorderSizePixel=0},pill),4)
	local lbl=Text(pill,"Auto Save",10,FNT.M,"Sub"); lbl.Position,lbl.Size=UDim2.fromOffset(26,0),UDim2.new(1,-30,1,0)
	SaveHooks[#SaveHooks+1]=function(s) local st=SaveStates[s]; lbl.Text,dot.BackgroundColor3=st[1],st[2] end; return pill
end
local function Level(v,g,m,hi) local gc,mc,bc=RGB(70,200,120),RGB(240,190,60),RGB(235,75,90); return hi and (v>=g and gc or (v>=m and mc or bc)) or (v<=g and gc or (v<=m and mc or bc)) end
local function GetPing() local ok,v=pcall(function() return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue() end); return (ok and type(v)=="number") and math.floor(v+0.5) or 0 end
local function RefreshStats()
	if not App.FpsLabel or not App.MsLabel then return end; local m="#"..Theme.Muted:ToHex()
	App.FpsLabel.Text=string.format('<font color="#%s"><b>%d</b></font> <font color="%s">FPS</font>',Level(App.Metrics.fps,50,30,true):ToHex(),App.Metrics.fps,m)
	App.MsLabel.Text=string.format('<font color="#%s"><b>%d</b></font> <font color="%s">MS</font>',Level(App.Metrics.ping,80,160,false):ToHex(),App.Metrics.ping,m)
end
do
	App.StatsGui=MakeGui("ZYROX_SHOP_Stats",999999,Config.StatsVisible)
	App.StatsBox=New("Frame",{Size=UDim2.fromOffset(162,30),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(Config.StatsX,Config.StatsY),BackgroundColor3=Theme.Bg,BorderSizePixel=0,BackgroundTransparency=0.04,Active=true},App.StatsGui); Corner(App.StatsBox,10); Stroke(App.StatsBox,Theme.Accent,1,0.55)
	App.FpsLabel=Text(App.StatsBox,"",11,FNT.M,"Sub",Enum.TextXAlignment.Center); App.FpsLabel.RichText,App.FpsLabel.Size=true,UDim2.new(0.5,-1,1,0)
	App.MsLabel=Text(App.StatsBox,"",11,FNT.M,"Sub",Enum.TextXAlignment.Center); App.MsLabel.RichText,App.MsLabel.Position,App.MsLabel.Size=true,UDim2.new(0.5,1,0,0),UDim2.new(0.5,-1,1,0)
	New("Frame",{Size=UDim2.fromOffset(1,14),Position=UDim2.new(0.5,0,0.5,-7),BackgroundColor3=Theme.Stroke,BorderSizePixel=0},App.StatsBox); MakeDraggable(App.StatsBox,App.StatsBox,"StatsX","StatsY")
	local fr,acc=0,0; Track(RunService.Heartbeat:Connect(function(dt) fr+=1; acc+=dt; if acc>=1 then App.Metrics.fps=math.floor(fr/acc+0.5); fr,acc=0,0 end end))
end

local HomeUI={PerfBar={},PerfHist={},sessionStart=os.time()}
do
	local Home=MakePage("Home","หน้าหลัก","ZYROX SHOP  •  อุปกรณ์: "..DeviceInfo.Label)
	local Hero=Panel(Home,UDim2.new(1,0,0,84)); Tint(Hero); AddHudBrackets(Hero,9,Theme.Accent2,0.45)
	HomeUI.HeroSub=Text(Hero,"",11,FNT.M,"Muted"); HomeUI.HeroSub.Position,HomeUI.HeroSub.Size=UDim2.fromOffset(20,14),UDim2.new(0.6,0,0,16)
	HomeUI.HeroName=Text(Hero,LocalPlayer.DisplayName,24,FNT.B,Color3.new(1,1,1)); HomeUI.HeroName.Position,HomeUI.HeroName.Size=UDim2.fromOffset(20,32),UDim2.new(0.6,0,0,38); GoldGrad(HomeUI.HeroName,0)
	HomeUI.HeroClock=Text(Hero,"",26,FNT.B,"Text",Enum.TextXAlignment.Right); HomeUI.HeroClock.Position,HomeUI.HeroClock.Size=UDim2.new(0.5,0,0,16),UDim2.new(0.5,-20,0,34)
	HomeUI.HeroDate=Text(Hero,"",10,FNT.M,"Muted",Enum.TextXAlignment.Right); HomeUI.HeroDate.Position,HomeUI.HeroDate.Size=UDim2.new(0.5,0,0,52),UDim2.new(0.5,-20,0,16)

	local MapImage="rbxthumb://type=GameIcon&id="..tostring(game.GameId).."&w=150&h=150"
	local MapCard=Panel(Home,UDim2.new(1,0,0,112)); MapCard.ClipsDescendants=true
	Corner(New("ImageLabel",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image=MapImage,ScaleType=Enum.ScaleType.Crop,ImageTransparency=0.88},MapCard),12)
	local fade=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Theme.Surface,BorderSizePixel=0},MapCard); Corner(fade,12); New("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.1),NumberSequenceKeypoint.new(1,0.72)})},fade); Tint(MapCard)
	local icon=New("ImageLabel",{Size=UDim2.fromOffset(80,80),Position=UDim2.fromOffset(16,16),BackgroundColor3=Theme.Button,BorderSizePixel=0,Image=MapImage,ScaleType=Enum.ScaleType.Crop},MapCard); Corner(icon,12); Stroke(icon,Theme.Accent,1.5,0.4)
	HomeUI.MapName=Text(MapCard,tostring(game.Name or "Unknown"),16,FNT.B,"Text"); HomeUI.MapName.Position,HomeUI.MapName.Size=UDim2.fromOffset(110,16),UDim2.new(1,-126,0,24)
	HomeUI.MapBy=Text(MapCard,"กำลังโหลดข้อมูลแมพ...",11,FNT.R,"Muted"); HomeUI.MapBy.Position,HomeUI.MapBy.Size=UDim2.fromOffset(110,41),UDim2.new(1,-126,0,16)
	local chips=New("Frame",{Size=UDim2.new(1,-126,0,24),Position=UDim2.fromOffset(110,70),BackgroundTransparency=1},MapCard); New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},chips)
	local function chip(tx) local c=New("TextLabel",{Size=UDim2.fromOffset(0,24),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Theme.Surface2,TextColor3=Theme.Sub,BorderSizePixel=0,Text=tx,TextSize=10,Font=FNT.M,LayoutOrder=Next(chips)},chips); Corner(c,8); Stroke(c,Theme.Stroke,1,0.5); Pad(c,10,10,0,0); return c end
	chip("ID "..tostring(game.PlaceId)); HomeUI.ChipPlayers=chip("ผู้เล่น -/-"); chip("แพลตฟอร์ม "..DeviceInfo.Label)
	task.spawn(function() pcall(function() local info=MarketplaceService:GetProductInfo(game.PlaceId); if info then if info.Name and info.Name~="" then HomeUI.MapName.Text=tostring(info.Name); if App.BrandSub then App.BrandSub.Text=tostring(info.Name) end end; HomeUI.MapBy.Text=info.Creator and info.Creator.Name and ("โดย "..tostring(info.Creator.Name)) or "" end end) end)

	local Grid=New("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=Next(Home)},Home); New("UIGridLayout",{CellSize=UDim2.new(0.5,-5,0,62),CellPadding=UDim2.fromOffset(10,10),SortOrder=Enum.SortOrder.LayoutOrder},Grid)
	local function stat(lbl) local c=Panel(Grid); Corner(New("Frame",{Size=UDim2.fromOffset(3,18),Position=UDim2.fromOffset(0,12),BorderSizePixel=0,BackgroundColor3=Color3.new(1,1,1)},c),2); GoldGrad(c:FindFirstChildOfClass("Frame"),90); local l,v=Text(c,lbl,10,FNT.M,"Muted"),Text(c,"-",14,FNT.B,"Text"); l.Position,l.Size,v.Position,v.Size=UDim2.fromOffset(16,11),UDim2.new(1,-30,0,14),UDim2.fromOffset(16,30),UDim2.new(1,-30,0,22); return v end
	HomeUI.StatPlayer,HomeUI.StatTime,HomeUI.StatFps,HomeUI.StatPing=stat("ผู้เล่น"),stat("เวลาในเซิร์ฟ"),stat("FPS"),stat("Ping")
	local PerfCard=Panel(Home,UDim2.new(1,0,0,116)); Tint(PerfCard)
	local pt=Text(PerfCard,"ประสิทธิภาพ (FPS)",12,FNT.B,"Text"); pt.Position,pt.Size=UDim2.fromOffset(18,12),UDim2.new(0.5,0,0,18)
	HomeUI.PerfAvg=Text(PerfCard,"",11,FNT.M,"Sub",Enum.TextXAlignment.Right); HomeUI.PerfAvg.Position,HomeUI.PerfAvg.Size=UDim2.new(0.5,0,0,12),UDim2.new(0.5,-18,0,18)
	local bars=New("Frame",{Size=UDim2.new(1,-36,0,64),Position=UDim2.fromOffset(18,38),BackgroundTransparency=1},PerfCard)
	for i=1,24 do local b=New("Frame",{Size=UDim2.new(1/24,-2,0,2),AnchorPoint=Vector2.new(0,1),Position=UDim2.new((i-1)/24,1,1,0),BorderSizePixel=0,BackgroundTransparency=1},bars); Corner(b,2); HomeUI.PerfBar[i],HomeUI.PerfHist[i]=b,0 end
end
local function RefreshHome()
	if not HomeUI.HeroSub then return end; local hr=tonumber(os.date("%H")) or 12
	HomeUI.HeroSub.Text=(hr>=5 and hr<12 and "อรุณสวัสดิ์") or (hr>=12 and hr<17 and "สวัสดีตอนบ่าย") or (hr>=17 and hr<21 and "สวัสดีตอนเย็น") or "ราตรีสวัสดิ์"
	HomeUI.HeroClock.Text,HomeUI.HeroDate.Text=os.date("%H:%M"),os.date("%d / %m / %Y")
	local sec=math.max(0,os.time()-HomeUI.sessionStart); HomeUI.StatPlayer.Text=LocalPlayer.DisplayName
	HomeUI.StatTime.Text=string.format("%02d:%02d:%02d",math.floor(sec/3600),math.floor((sec%3600)/60),sec%60)
	HomeUI.StatFps.Text,HomeUI.StatFps.TextColor3=tostring(App.Metrics.fps),Level(App.Metrics.fps,50,30,true)
	HomeUI.StatPing.Text,HomeUI.StatPing.TextColor3=tostring(App.Metrics.ping).." ms",Level(App.Metrics.ping,80,160,false)
	HomeUI.ChipPlayers.Text=string.format("ผู้เล่น %d/%d",#Players:GetPlayers(),Players.MaxPlayers)
	table.remove(HomeUI.PerfHist,1); HomeUI.PerfHist[#HomeUI.PerfHist+1]=App.Metrics.fps
	local peak,sum,cnt=60,0,0; for _,v in ipairs(HomeUI.PerfHist) do if v>peak then peak=v end; if v>0 then sum+=v; cnt+=1 end end
	for i,v in ipairs(HomeUI.PerfHist) do local b=HomeUI.PerfBar[i]; if b and b:IsA("GuiObject") then b.Size,b.BackgroundColor3,b.BackgroundTransparency=UDim2.new(1/24,-2,math.clamp(v/peak,0.04,1),0),Level(v,50,30,true),v==0 and 1 or 0.08 end end
	HomeUI.PerfAvg.Text="เฉลี่ย "..tostring(cnt>0 and math.floor(sum/cnt+0.5) or 0).." FPS"
end
task.spawn(function()
	while App.Screen and App.Screen.Parent and not App.Destroyed do
		local sv,mv=(App.StatsGui~=nil) and App.StatsGui.Enabled==true,(App.Main~=nil) and App.Main.Visible==true
		local hv=(not Guard.PanicActive) and mv and App.CurrentTab=="Home"
		if sv or hv then App.Metrics.ping=GetPing() end; if sv then RefreshStats() end
		if mv and not Guard.PanicActive then if App.TopClockLabel then App.TopClockLabel.Text=os.date("%H:%M:%S").." • "..tostring(App.Metrics.fps) end; if hv then RefreshHome() else for _,fn in ipairs(App.StatusCheckers) do pcall(fn) end end end
		task.wait(1)
	end
end)

do
	local P=MakePage("Aimbot","AIMBOT","รองรับโหมดกล้อง คุมเมาส์ โหมดมือถือ และเป้ากลางจอ"); AddSearchBar(P,"ค้นหา Aimbot...")
	Section(P,"AIMBOT (PC)")
	Toggle(P,{key="Aimbot",title="เปิดใช้งาน Aimbot",desc="เปิดระบบ Aimbot ตามโหมดที่เลือก",badge="risk",check=function() return workspace.CurrentCamera~=nil and (Config.AimMode~="Mouse" or HasMouseMoveRel) end})
	Dropdown(P,{key="AimMode",title="โหมดการล็อค (Camera / Mouse)",desc="Camera = ดึงมุมกล้อง | Mouse = ขยับเมาส์",options={"Camera","Mouse"},callback=function(o) if o=="Mouse" and not HasMouseMoveRel then Toast("ตัวรันนี้ไม่รองรับคุมเมาส์") end end})
	Toggle(P,{key="AlwaysAim",title="ล็อคตลอดเวลา",desc="ทำงานทันทีโดยไม่ต้องกดปุ่มค้าง",check=function() return Config.Aimbot==true end})
	Keybind(P,{key="AimKey",default="MouseButton2",allowMouse=true,title="ปุ่มกดล็อคเป้า",desc="รองรับเมาส์และคีย์บอร์ด"})
	Slider(P,{key="AimSmooth",title="ความนุ่มนวล",desc="0 = ทันที",min=0,max=1,step=0.05})
	Toggle(P,{key="VisibleOnly",title="เช็คหลังกำแพง",desc="ไม่ล็อคเป้าหลังกำแพง",check=function() return Config.Aimbot or Config.SilentAim or (DeviceInfo.IsMobile and Config.MobileAimbot) end})
	Dropdown(P,{key="AimPart",title="ส่วนที่ล็อค",desc="Head / Neck / Chest",options={"Head","Neck","Chest"}})
	Slider(P,{key="AimMaxDist",title="ระยะล็อคสูงสุด",desc="เมตร",min=50,max=3000,step=50,suffix=" m"})
	Toggle(P,{key="SilentAim",title="Silent Aim",desc="เบี่ยงทิศทางกระสุนเข้าเป้า",badge="risk",check=function() return App.SilentHookSuccess==true end})
	Toggle(P,{key="AutoFire",title="ยิงอัตโนมัติ",desc="กดยิงเมื่อล็อคเป้าสำเร็จ",badge="risk",check=function() return Config.Aimbot or Config.SilentAim or (DeviceInfo.IsMobile and Config.MobileAimbot) end})
	Slider(P,{key="AimOffsetX",title="แกน X",desc="ซ้าย (-) / ขวา (+)",min=-3,max=3,step=0.05}); Slider(P,{key="AimOffsetY",title="แกน Y",desc="ต่ำ (-) / สูง (+)",min=-3,max=3,step=0.05})
	Section(P,"FOV"); Toggle(P,{key="ShowFOV",title="แสดงวงกลม FOV",desc="ขอบเขตตรวจจับกลางจอ",check=function() return App.FovGui~=nil and (Config.Aimbot or Config.SilentAim or (DeviceInfo.IsMobile and Config.MobileAimbot)) end})
	ColorPicker(P,{key="FOVColor",title="สีวงกลม FOV",desc="เลือกสี FOV",callback=function(h) if App.FovStroke then App.FovStroke.Color=HexToColor3(h,Theme.Accent) end end})
	Slider(P,{key="AimFOV",title="ขนาดวง FOV",desc="15 - 300 px",min=15,max=300,step=5,suffix=" px",callback=function(v) lastFovRadius=v; if App.FovCircle then App.FovCircle.Size=UDim2.fromOffset(v*2,v*2) end end})
	Section(P,"เป้ากลางจอ"); Toggle(P,{key="CrosshairEnabled",title="เปิดใช้งานเป้ากลางจอ",desc="แสดงเป้าเล็งกลางจอ",check=function() return App.CrosshairGui~=nil end,callback=RebuildCrosshair})
	Dropdown(P,{key="CrosshairStyle",title="รูปแบบเป้า",desc="เลือกสไตล์",options={"กากบาท (Cross)","กากบาท + จุด (Cross + Dot)","จุด (Dot)","วงกลม (Circle)","ตัว T (T-Shape)"},callback=RebuildCrosshair})
	Slider(P,{key="CrosshairSize",title="ขนาดเป้า",desc="4 - 40 px",min=4,max=40,step=1,suffix=" px",callback=RebuildCrosshair}); ColorPicker(P,{key="CrosshairColor",title="สีเป้า",desc="เลือกสี",callback=RebuildCrosshair})
	Section(P,"AIMBOT (Mobile)")
	Toggle(P,{
		key="MobileAimbot",
		title="เปิดใช้งาน Aimbot",
		desc=DeviceInfo.IsMobile and "ล็อคเป้าสำหรับทัชสกรีน" or ("ใช้ได้เฉพาะมือถือ (เครื่องนี้: "..DeviceInfo.Label..")"),
		badge="risk",
		check=function() return DeviceInfo.IsMobile and workspace.CurrentCamera~=nil end,
		canToggle=function(nextState)
			if nextState and not DeviceInfo.IsMobile then
				Toast("ฟังก์ชันนี้ใช้ได้เฉพาะมือถือ (Mobile)")
				return false
			end
			return true
		end,
		callback=function(v)
			if v and not DeviceInfo.IsMobile then
				SetConfig("MobileAimbot",false)
				App.MobileLocked=false
				RefreshMobileBtnVisual()
				return
			end
			if not v then App.MobileLocked=false end
			RefreshMobileBtnVisual()
		end,
	})
	Toggle(P,{key="MobileADSLock",title="เล็งเพื่อล็อคหัว",desc="ล็อคเมื่อซูม/เล็ง",check=function() return DeviceInfo.IsMobile and Config.MobileAimbot==true end})
	Toggle(P,{key="MobileLockBtn",title="แสดงปุ่มล็อคลอย",desc="ลากย้ายได้",check=function() return DeviceInfo.IsMobile and Config.MobileAimbot==true and Config.MobileBtnMode~="ล็อคอัตโนมัติ (Auto)" end,callback=RefreshMobileBtnVisual})
	Dropdown(P,{key="MobileBtnMode",title="โหมดปุ่มมือถือ",desc="Hold / Toggle / Auto",options={"กดค้าง (Hold)","กดเปิด/ปิด (Toggle)","ล็อคอัตโนมัติ (Auto)"},callback=function() App.MobileLocked=false; RefreshMobileBtnVisual() end}); Slider(P,{key="MobileBtnSize",title="ขนาดปุ่มมือถือ",desc="45 - 110 px",min=45,max=110,step=5,suffix=" px",callback=RefreshMobileBtnVisual})
end
do
	local P=MakePage("PVP","PVP","กระสุนดูดหัวผู้เล่น • ยิงตัวเข้าหัว"); AddSearchBar(P,"ค้นหา PVP...")
	Section(P,"กระสุนดูดหัวผู้เล่น"); Toggle(P,{key="PVPSilentAim",title="เปิดใช้งานกระสุนดูดหัวผู้เล่น",desc="แยกจาก Farm",badge="risk",check=function() return App.SilentHookSuccess==true end}); Toggle(P,{key="PVPTeamCheck",title="กรองเพื่อนร่วมทีม",desc="ไม่ล็อคทีมเดียวกัน",badge="safe"})
	Slider(P,{key="PVPFOV",title="ขอบเขตFOV",desc="20 - 400 px",min=20,max=400,step=10,suffix=" px"}); Slider(P,{key="PVPMaxDist",title="ระยะยิงสูงสุด",desc="เมตร",min=50,max=2500,step=50,suffix=" m"}); Slider(P,{key="PVPHeadChance",title="โอกาสเข้าหัว %",desc="0 - 100%",min=0,max=100,step=5,suffix="%"})
	Section(P,"ยิงตัวเข้าหัว"); Toggle(P,{key="BodyToHead",title="เปิดใช้งานยิงตัวเข้าหัว",desc="เบี่ยงจุดตกไปที่หัว",badge="risk",check=function() return App.SilentHookSuccess==true end}); Toggle(P,{key="BodyToHeadPlayersOnly",title="เฉพาะผู้เล่น",desc="กรองเฉพาะผู้เล่น",badge="safe"}); Dropdown(P,{key="BodyToHeadPart",title="จุดเล็งหลัก",desc="Head / Neck / Random",options={"Head","Neck","Random"}})
end
do
	local P=MakePage("Functions","ESP","มองทะลุผู้เล่นและไอเทม"); AddSearchBar(P,"ค้นหา ESP...")
	Section(P,"ESP ผู้เล่น"); Slider(P,{key="ESPScale",title="ขนาด ESP",desc="ย่อ/ขยายชื่อ ระยะ และหลอดเลือด",min=0.5,max=1.2,step=0.05,suffix="x",callback=RefreshAllEspScale}); Slider(P,{key="PlayerDist",title="ระยะผู้เล่น",desc="เมตร",min=50,max=3000,step=50,suffix=" m"})
	Toggle(P,{key="ESPPlayers",title="ESP ผู้เล่น",desc="แสดงป้ายผู้เล่น",badge="safe",check=function() return App.EspGui~=nil end}); Toggle(P,{key="ESPName",title="แสดงชื่อ",desc="DisplayName",check=function() return Config.ESPPlayers==true end}); ColorPicker(P,{key="PlayerColor",title="สีชื่อผู้เล่น",desc="เลือกสี"})
	Toggle(P,{key="ESPHealth",title="แสดงหลอดเลือด",desc="แถบ HP",check=function() return Config.ESPPlayers==true end}); Toggle(P,{key="ESPDist",title="แสดงระยะทาง",desc="เมตร",check=function() return Config.ESPPlayers==true end}); Toggle(P,{key="ESPHighlight",title="ไฮไลท์ตัวละคร",desc="จำกัดสูงสุด 40 ตัวใกล้สุดเพื่อลดแล็ก",check=function() return Config.ESPPlayers==true end})
	ColorPicker(P,{key="HighlightColor",title="สีไฮไลท์",desc="เลือกสี"}); Toggle(P,{key="WallCheckColor",title="แยกสีหลังกำแพง",desc="เฉพาะระยะ <= 250m",check=function() return Config.ESPPlayers==true and Config.ESPHighlight==true end}); ColorPicker(P,{key="WallHighlightColor",title="สีหลังกำแพง",desc="เลือกสี"})
	Section(P,"ESP ไอเทม (PC / Mobile)"); Toggle(P,{key="ESPItems",title="ESP ไอเทม",desc="แสดงของตก",badge="safe",check=function() return App.EspGui~=nil end}); ColorPicker(P,{key="ItemColor",title="สีไอเทม",desc="เลือกสี"}); Slider(P,{key="ItemDist",title="ระยะไอเทม",desc="เมตร",min=50,max=1000,step=50,suffix=" m"})
end
do
	local P=MakePage("Extra","ฟังก์ชันเสริม","Auto Med • Recoil / Spread • Fast Pickup • Move/Jump • Fast Reload • Anti-AFK"); AddSearchBar(P,"ค้นหา Extra...")
	local EX={flags=App.ExtraFlags,lastMed=0,lastPitch=nil,pickupInitDone=false,keyMap={Enum.KeyCode.One,Enum.KeyCode.Two,Enum.KeyCode.Three,Enum.KeyCode.Four,Enum.KeyCode.Five,Enum.KeyCode.Six},medWords={"ยา","ปฐมพยาบาล","ผ้าพัน","เข็ม","มอร์ฟีน","bandage","medkit","medic","syringe","morphine","painkiller","antibiotic","heal","firstaid","salve","antidote","vitamin"}}
	local function HudSlots() local out,hud={},PlayerGui:FindFirstChild("WarZGameplayHUD"); local q=hud and hud:FindFirstChild("Quickslots"); if not q then return out end; for i=1,6 do local s=q:FindFirstChild("Slot"..i); if s then local nm,qty=s:FindFirstChild("ItemName"),s:FindFirstChild("Quantity"); local name=nm and nm.Text or ""; if name~="" then local l,m=name:lower(),false; for _,w in ipairs(EX.medWords) do if l:find(w,1,true) then m=true; break end end; out[i]={qty=qty and tonumber(qty.Text) or 0,med=m} end end end; return out end
	task.spawn(function() while App.ExtraRunning and not App.Destroyed do if EX.flags.AutoMed and not Guard.PanicActive then pcall(function() local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if h and h.Health>0 and h.Health<=EX.flags.HealAt and (os.clock()-EX.lastMed)>=EX.flags.MedDelay then local slots=HudSlots(); local tot,best,bq=0,nil,-1; for i,s in pairs(slots) do if s.med then tot+=s.qty; if s.qty>bq then best,bq=i,s.qty end end end; if tot>EX.flags.Keep and best and EX.keyMap[best] then pcall(function() if keypress then keypress(EX.keyMap[best]) end end); task.wait(0.05); pcall(function() if keyrelease then keyrelease(EX.keyMap[best]) end end); EX.lastMed=os.clock() end end end) end; task.wait(0.25) end end)
	App.ExtraConns[#App.ExtraConns+1]=RunService.RenderStepped:Connect(function() if App.Destroyed or Env.ZYROX_UNLOADED or not EX.flags.Recoil or Guard.PanicActive then EX.lastPitch=nil; return end; local cam=workspace.CurrentCamera; if not cam then return end; local cf=cam.CFrame; local p=math.asin(math.clamp(cf.LookVector.Y,-1,1)); if EX.lastPitch then local d=p-EX.lastPitch; if d>0.0006 then local c=d*(EX.flags.RecoilStrength/100); cam.CFrame=cf*CFrame.Angles(-c,0,0); p-=c end end; EX.lastPitch=p end)
	local function EnsurePickupModules() if EX.pickupInitDone then return end; EX.pickupInitDone=true; pcall(function() local m=ReplicatedStorage:FindFirstChild("WarZSession") and ReplicatedStorage.WarZSession:FindFirstChild("PickupTargetResolver"); if m and m:IsA("ModuleScript") then local PTR=require(m); if type(PTR)=="table" then PTR.ScanSeconds,PTR.AimPaddingPixels=0.01,260 end end end) end
	task.spawn(function() while App.ExtraRunning and not App.Destroyed do if EX.flags.FastPick and not Guard.PanicActive then EnsurePickupModules(); pcall(function() local r=LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"); local d=workspace:FindFirstChild("WarZWorldDrops"); if r and d and firetouchinterest then local rad,rp=EX.flags.PickRange or 40,r.Position; for _,x in ipairs(d:GetChildren()) do local pp=x:FindFirstChild("PickupPoint"); if pp and pp:IsA("BasePart") and math.abs(pp.Position.X-rp.X)<=rad and math.abs(pp.Position.Z-rp.Z)<=rad and (pp.Position-rp).Magnitude<=rad then firetouchinterest(r,pp,0); firetouchinterest(r,pp,1) end end end end) end; task.wait(math.clamp(EX.flags.PickSpeed or 0.12,0.15,1)) end end)
	App.ExtraConns[#App.ExtraConns+1]=LocalPlayer.Idled:Connect(function() pcall(function() VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end) end)
	Section(P,"ปั้มยา Auto"); Toggle(P,{key="AutoMed",title="ปั้มยาออโต้",desc="ใช้ยาเมื่อ HP ต่ำ",callback=function(v) EX.flags.AutoMed=v end}); Slider(P,{key="MedKeep",title="เหลือยาไว้",desc="ชิ้น",min=0,max=20,step=1,callback=function(v) EX.flags.Keep=v end}); Slider(P,{key="HealAt",title="ใช้ยาเมื่อ HP <=",desc="เกณฑ์เลือด",min=10,max=95,step=1,callback=function(v) EX.flags.HealAt=v end}); Slider(P,{key="MedDelay",title="หน่วงใช้ยา",desc="วินาที",min=1,max=10,step=0.1,suffix=" s",callback=function(v) EX.flags.MedDelay=v end}); InfoLabel(P,"คูลดาวน์ยาของเกม = 4 วิ + grace 0.5")
	Section(P,"ลดดีด / ลดกระจาย"); Toggle(P,{key="Recoil",title="ลดดีด",desc="ชดเชยแรงดีด",badge="risk",callback=function(v) EX.flags.Recoil=v end}); Slider(P,{key="RecoilStrength",title="แรงชดเชยดีด %",desc="0 - 100%",min=0,max=100,step=5,suffix="%",callback=function(v) EX.flags.RecoilStrength=v end}); Toggle(P,{key="Spread",title="ลดกระจาย",desc="ลด spread ใน payload",badge="risk",callback=function(v) EX.flags.Spread=v end}); Slider(P,{key="SpreadStrength",title="ลดกระจาย %",desc="0 - 100%",min=0,max=100,step=5,suffix="%",callback=function(v) EX.flags.SpreadStrength=v end})
	Section(P,"ดูดของไว"); Toggle(P,{key="FastPick",title="ดูดของไว",desc="ดึงของในระยะ",badge="risk",callback=function(v) EX.flags.FastPick=v; if v then EnsurePickupModules() end end}); Slider(P,{key="PickRange",title="ระยะดูด",desc="studs",min=5,max=200,step=5,suffix=" s",callback=function(v) EX.flags.PickRange=v end}); Slider(P,{key="PickSpeed",title="ความเร็ว",desc="วิ/รอบ",min=0.05,max=1,step=0.01,suffix=" s",callback=function(v) EX.flags.PickSpeed=v end})
	Section(P,"เดินไว / กระโดดสูง (ไม่เวอร์)")
	Toggle(P,{key="MoveBoost",title="เดินไว",desc="ปรับสูงสุด 28 (ปกติ 16)",badge="risk",callback=ApplyMoveMods}); Slider(P,{key="MoveSpeed",title="ความเร็วเดิน",desc="16 - 28",min=16,max=28,step=1,callback=ApplyMoveMods})
	Toggle(P,{key="JumpBoost",title="กระโดดสูง",desc="ปรับสูงสุด 75 (ปกติ 50)",badge="risk",callback=ApplyMoveMods}); Slider(P,{key="JumpPowerVal",title="แรงกระโดด",desc="50 - 75",min=50,max=75,step=1,callback=ApplyMoveMods})
	Section(P,"รีแม็กไว (Fast Reload)")
	Toggle(P,{key="FastReload",title="รีแม็กไว",desc="เร่งแอนิเมชันรีโหลดฝั่งเครื่อง",badge="risk",callback=ApplyFastReload}); Slider(P,{key="ReloadSpeed",title="ความไวรีแม็ก",desc="1.0x - 1.5x",min=1.0,max=1.5,step=0.05,suffix="x",callback=ApplyFastReload})
end
do
	local P=MakePage("Farm","Farm","กระสุนดูดหัวซอมบี้ / บอส • ESP แยกสี"); AddSearchBar(P,"ค้นหา Farm...")
	Section(P,"กระสุนดูดหัว ซอมบี้ & บอส"); Toggle(P,{key="FarmZombieSilent",title="ซอมบี้ Headshot",desc="ในระยะ FOV",badge="risk",check=function() return App.SilentHookSuccess==true end}); Toggle(P,{key="FarmBossSilent",title="บอส Headshot",desc="ในระยะ FOV",badge="risk",check=function() return App.SilentHookSuccess==true end}); Slider(P,{key="FarmFOV",title="Farm FOV",desc="20 - 400 px",min=20,max=400,step=10,suffix=" px"}); Slider(P,{key="FarmMaxDist",title="ระยะสูงสุด",desc="เมตร",min=50,max=2500,step=50,suffix=" m"})
	Section(P,"ESP ซอมบี้ & บอส"); Toggle(P,{key="ESPZombies",title="เปิด ESP ซอมบี้/บอส",desc="แสดงป้ายศัตรู",badge="safe",check=function() return App.EspGui~=nil end}); Slider(P,{key="ZombieDist",title="ระยะ ESP",desc="เมตร",min=50,max=2500,step=50,suffix=" m"}); ColorPicker(P,{key="ZombieColor",title="สีซอมบี้",desc="เลือกสี"}); ColorPicker(P,{key="BossColor",title="สีบอส",desc="เลือกสี"})
	Toggle(P,{key="ESPZombieName",title="แสดงชื่อ",desc="[ZOMBIE]/[BOSS]",check=function() return Config.ESPZombies==true end}); Toggle(P,{key="ESPZombieHealth",title="แสดงเลือด",desc="แถบ HP",check=function() return Config.ESPZombies==true end}); Toggle(P,{key="ESPZombieDist",title="แสดงระยะ",desc="เมตร",check=function() return Config.ESPZombies==true end})
end
do
	local P=MakePage("Settings","ตั้งค่า","กด End เพื่อซ่อนจอฉุกเฉิน"); Section(P,"ระบบ")
	Keybind(P,{key="ToggleKey",default="Insert",title="ปุ่มเปิด/ปิดเมนู",desc="Esc ยกเลิก • End ซ่อนทั้งหมด"})
	Toggle(P,{key="StatsVisible",title="แสดง FPS / MS",desc="ลากย้ายได้",callback=function(v) if App.StatsGui then App.StatsGui.Enabled=(not Guard.PanicActive) and v end end,check=function() return App.StatsGui~=nil and App.StatsGui.Enabled==true end})
	Slider(P,{key="UIScalePercent",title="ขนาดหน้าต่าง",desc="60 - 120%",min=60,max=120,step=5,suffix="%",callback=function() ApplyScale(true) end})
	Section(P,"ปรับภาพเพิ่มFPS"); Dropdown(P,{key="BoostFPS",title="ระดับกราฟิก (BoostFPS)",desc="VeryLow / Low / Default",options={"Default (ค่าเริ่มต้น)","Low","VeryLow"},callback=function(o) ApplyBoostFPS(o) end})
	Dropdown(P,{key="FPSCap",title="เพดาน FPS",desc=SetFpsCapFn and "999 = ไม่จำกัด (รองรับ setfpscap)" or "999 = ไม่จำกัด (ตัวรันไม่รองรับ setfpscap)",options={60,120,144,240,360,999},callback=function(o) ApplyFPSCap(o) end})
	Section(P,"Config & ความปลอดภัย"); local cfg=Panel(P,UDim2.new(1,0,0,62))
	local ct,cd=Text(cfg,"บันทึกอัตโนมัติ",13,FNT.M,"Text"),Text(cfg,writefile and CONFIG_FILE or "ไม่รองรับไฟล์",10,FNT.R,"Muted"); ct.Position,ct.Size,cd.Position,cd.Size=UDim2.fromOffset(16,11),UDim2.new(1,-140,0,20),UDim2.fromOffset(16,33),UDim2.new(1,-140,0,18)
	local cp=StatusPill(cfg,108); cp.AnchorPoint,cp.Position=Vector2.new(1,0.5),UDim2.new(1,-14,0.5,0)
	local reset=Panel(P,UDim2.new(1,0,0,50),"TextButton"); HoverRow(reset); local rl=Text(reset,"รีเซ็ตการตั้งค่าทั้งหมด",12,FNT.M,"Sub"); rl.Position,rl.Size=UDim2.fromOffset(16,0),UDim2.new(1,-32,1,0); local rArm=false
	reset.MouseButton1Click:Connect(function()
		if not rArm then rArm=true; rl.Text,rl.TextColor3="กดอีกครั้งเพื่อยืนยันการรีเซ็ต",Theme.Accent2; task.delay(3,function() if rArm and rl.Parent then rArm=false; rl.Text,rl.TextColor3="รีเซ็ตการตั้งค่าทั้งหมด",Theme.Sub end end); return end
		rArm=false; rl.Text,rl.TextColor3="รีเซ็ตการตั้งค่าทั้งหมด",Theme.Sub; for k,v in pairs(Defaults) do Config[k]=v end; App.MobileLocked,App.Collapsed=false,{}; EnforceDeviceRules()
		for _,secs in pairs(App.SectionsByPage) do for _,sec in ipairs(secs) do sec.collapsed=false; sec.refresh(true) end end; for _,fn in ipairs(App.Refreshers) do pcall(fn) end
		lastFovRadius=Config.AimFOV; if App.FovCircle then App.FovCircle.Size=UDim2.fromOffset(Config.AimFOV*2,Config.AimFOV*2) end; if App.FovStroke then App.FovStroke.Color=HexToColor3(Config.FOVColor,Theme.Accent) end
		RebuildCrosshair(); if App.MobileBtn then App.MobileBtn.Position=UDim2.fromScale(Config.MobileBtnX,Config.MobileBtnY) end; RefreshMobileBtnVisual()
		if App.Main then Tween(App.Main,0.25,{Position=UDim2.fromScale(Config.WindowX,Config.WindowY)},Enum.EasingStyle.Quint) end; ApplyScale(true)
		if App.FloatApplyPosition then App.FloatApplyPosition() end; if App.StatsBox then App.StatsBox.Position=UDim2.fromScale(Config.StatsX,Config.StatsY) end; if App.StatsGui then App.StatsGui.Enabled=(not Guard.PanicActive) and Config.StatsVisible end
		ApplyFPSCap(Config.FPSCap); ApplyMoveMods(); ApplyFastReload(); SelectTab(Config.LastTab); SaveConfig(true); Toast("รีเซ็ตการตั้งค่าแล้ว")
	end)
	local dest=Panel(P,UDim2.new(1,0,0,54),"TextButton"); HoverRow(dest); local ds=dest:FindFirstChildOfClass("UIStroke"); if ds then ds.Color,ds.Transparency=RGB(235,75,90),0.55 end
	local dt,dd=Text(dest,"ทำลายสคริปต์ทั้งหมด",13,FNT.B,RGB(245,95,110)),Text(dest,"หยุดการทำงานทั้งหมดทันที",11,FNT.R,"Muted"); dt.Position,dt.Size,dd.Position,dd.Size=UDim2.fromOffset(18,9),UDim2.new(1,-110,0,18),UDim2.fromOffset(18,28),UDim2.new(1,-110,0,16)
	local db=New("TextLabel",{Size=UDim2.fromOffset(74,24),Position=UDim2.new(1,-90,0.5,-12),BackgroundColor3=RGB(235,75,90),BackgroundTransparency=0.85,Text="DESTROY",TextColor3=RGB(255,115,125),Font=FNT.B,TextSize=10,BorderSizePixel=0},dest); Corner(db,7); Stroke(db,RGB(235,75,90),1,0.45); local dArm=false
	dest.MouseButton1Click:Connect(function() if not dArm then dArm=true; dt.Text,db.Text,db.BackgroundTransparency,db.TextColor3="กดอีกครั้งเพื่อยืนยันการทำลายสคริปต์!","CONFIRM",0.2,Color3.new(1,1,1); task.delay(3,function() if dArm and dest.Parent then dArm=false; dt.Text,db.Text,db.BackgroundTransparency,db.TextColor3="ทำลายสคริปต์ทั้งหมด","DESTROY",0.85,RGB(255,115,125) end end); return end; UnloadScript() end)
end

CatGroup("เมนูหลัก"); Category("หน้าหลัก","Home","grid"); Category("Aimbot","Aimbot","target"); Category("PVP","PVP","target"); Category("ESP","Functions","sliders"); Category("Farm","Farm","bolt"); Category("ฟังก์ชันเสริม","Extra","plusbox")
CatGroup("ระบบ"); Category("ตั้งค่า","Settings","ring")

do
	App.ToggleGui=MakeGui("ZYROX_SHOP_Floating",999999,true)
	App.Float=New("Frame",{Size=UDim2.fromOffset(50,50),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(Config.FloatX,Config.FloatY),BackgroundTransparency=1,Active=true},App.ToggleGui)
	local ZS=New("TextButton",{Size=UDim2.fromScale(1,1),BackgroundColor3=Theme.Bg,Text="Z",Font=FNT.B,TextSize=24,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,AutoButtonColor=false,Active=true},App.Float); Corner(ZS,14); GoldGrad(ZS,35)
	New("UIGradient",{Rotation=45,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Theme.Accent),ColorSequenceKeypoint.new(0.5,Theme.Accent2),ColorSequenceKeypoint.new(1,Theme.AccentDeep)})},Stroke(ZS,Color3.new(1,1,1),2,0.05))
	App.FloatApplyPosition=function() App.Float.Position=UDim2.fromScale(Config.FloatX,Config.FloatY) end
	MakeDraggable(ZS,App.Float,"FloatX","FloatY",function() if not Guard.PanicActive then SetWindow(not Config.WindowVisible) end end,{threshold=10})
end

Track(UIS.InputBegan:Connect(function(i,gp)
	if gp or App.Destroyed or App.BindingKey or i.UserInputType~=Enum.UserInputType.Keyboard then return end
	if i.KeyCode==Guard.PanicKey then SetPanicHide(not Guard.PanicActive); return end
	if not Guard.PanicActive and i.KeyCode==(Enum.KeyCode[Config.ToggleKey] or Enum.KeyCode.Insert) then SetWindow(not Config.WindowVisible) end
end))

EnforceDeviceRules(); SelectTab("Home"); if App.StatsGui then App.StatsGui.Enabled=Config.StatsVisible end
App.Metrics.ping=GetPing(); RefreshStats(); RefreshHome(); ApplyFPSCap(Config.FPSCap); ApplyMoveMods(); ApplyFastReload()
if Config.WindowVisible then PlayOpen() else App.Main.Visible=false end
if not LoadedFromFile then SaveConfig(true) end
