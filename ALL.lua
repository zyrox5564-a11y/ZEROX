--[[
 .____                  ________ ___.    _____                           __                
 |    |    __ _______   \_____  \\_ |___/ ____\_ __  ______ ____ _____ _/  |_  ___________ 
 |    |   |  |  \__  \   /   |   \| __ \   __\  |  \/  ___// ___\\__  \\   __\/  _ \_  __ \
 |    |___|  |  // __ \_/    |    \ \_\ \  | |  |  /\___ \\  \___ / __ \|  | (  <_> )  | \/
 |_______ \____/(____  /\_______  /___  /__| |____//____  >\___  >____  /__|  \____/|__|   
         \/          \/         \/    \/                \/     \/     \/                   
          \_Welcome to LuaObfuscator.com   (Alpha 0.10.9) ~  Much Love, Ferib 

]]--

if not game:IsLoaded() then
	game.Loaded:Wait();
end
local v0 = game:GetService("Players");
local v1 = game:GetService("RunService");
local v2 = game:GetService("UserInputService");
local v3 = game:GetService("Stats");
local v4 = game:GetService("MarketplaceService");
local v5 = workspace;
local v6 = v0.LocalPlayer;
local v7 = (getgenv and getgenv()) or _G;
local function v8(v119)
	local v120 = 0 - 0;
	local v121;
	local v122;
	local v123;
	while true do
		if (v120 == 2) then
			return (v119 or "CorePackages_") .. table.concat(v123);
		end
		if ((43 - (19 + 23)) == v120) then
			v123 = table.create(26 - 14);
			for v691 = 3 - 2, 12 do
				local v692 = v121:NextInteger(1, #v122);
				v123[v691] = v122:sub(v692, v692);
			end
			v120 = 2;
		end
		if ((1428 - (1233 + 195)) == v120) then
			v121 = Random.new((os.clock() * (333476 - 233476)) + math.random(1 + 0, 407061 + 592938));
			v122 = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
			v120 = 1 + 0;
		end
	end
end
local v9 = "_rbx_ui_slot_" .. tostring(game.PlaceId);
local v10 = "_rbx_esp_slot_" .. tostring(game.PlaceId);
if (type(v7[v9]) == "function") then
	pcall(v7[v9]);
end
local function v11(v124)
	local v125 = 0 + 0;
	local v126;
	while true do
		if (v125 == 1) then
			return table.concat(v126);
		end
		if (v125 == 0) then
			v126 = table.create(#v124);
			for v694 = 1, #v124 do
				v126[v694] = string.char(v124[v694] - (3 + 2));
			end
			v125 = 1434 - (797 + 636);
		end
	end
end
local v12 = v8("Cache_");
local v13 = v8("tex_") .. ".dat";
local v14 = {Running=true,Flags={},Conns={},ESP={},NpcESP={},Drawings={},ManagedGuis={}};
pcall(function()
	local v127 = 0;
	local v128;
	while true do
		if (0 == v127) then
			v128 = game:GetService("ScriptContext");
			if (type(getconnections) == "function") then
				for v826, v827 in ipairs(getconnections(v128.Error)) do
					pcall(function()
						v827:Disable();
					end);
				end
			end
			break;
		end
	end
end);
local v15 = {UiSource="https://raw.githubusercontent.com/xDTaraZz/Roblox-Scripts/refs/heads/main/ui.lua",HubName=v11({95,94,(201 - 114),(39 + 45),(1369 - (316 + 960)),(21 + 16),88,(294 - 217),(1890 - (1202 + 604)),85}),SubTitle="Aimbot & ESP",SaveFolder=v12,MenuKey=Enum.KeyCode.LeftControl,UiScale=(0.85 - 0),LogoUrl="https://media.discordapp.net/attachments/1568800731438518362/1585453294938103808/IMG_8593.png?ex=6b2db7f1&is=6b2c6671&hm=8eac6afee1b9c5b420e933de392d80244bf7c0eb7b49eea44d9dbb56cfa132b9&format=webp&quality=lossless&width=738&height=696",LogoFile=v13,InfoInterval=(1 - 0)};
local function v16(v129)
	local v130 = 0 - 0;
	local v131;
	local v132;
	local v133;
	while true do
		if (v130 == (325 - (45 + 280))) then
			v131, v132 = pcall(function()
				return game:HttpGet(v129);
			end);
			if (v131 and (type(v132) == "string")) then
				return v132;
			end
			v130 = 1;
		end
		if (v130 == 1) then
			v133 = (syn and syn.request) or (http and http.request) or http_request or request;
			if v133 then
				local v771, v772 = pcall(v133, {Url=v129,Method="GET"});
				if (v771 and (type(v772) == "table") and (tonumber(v772.StatusCode) == (194 + 6))) then
					return v772.Body;
				end
			end
			v130 = 2 + 0;
		end
		if (v130 == (1 + 1)) then
			return nil;
		end
	end
end
local function v17()
	local v134 = 0 + 0;
	while true do
		if (v134 == (0 + 0)) then
			if (type(getcustomasset) ~= "function") then
				return nil;
			end
			if ((type(isfile) == "function") and isfile(v15.LogoFile)) then
				local v773, v774 = pcall(getcustomasset, v15.LogoFile);
				if (v773 and v774) then
					return v774;
				end
			end
			v134 = 1 - 0;
		end
		if (v134 == (1912 - (340 + 1571))) then
			if (v15.LogoUrl and v15.LogoUrl:find("^https?://") and (type(writefile) == "function")) then
				local v775 = 0 + 0;
				local v776;
				while true do
					if (v775 == (1772 - (1733 + 39))) then
						v776 = v16(v15.LogoUrl);
						if (v776 and (#v776 > (274 - 174))) then
							local v978 = 1034 - (125 + 909);
							local v979;
							local v980;
							while true do
								if (v978 == (1949 - (1096 + 852))) then
									if (v979 and v980) then
										return v980;
									end
									break;
								end
								if (v978 == 0) then
									pcall(writefile, v15.LogoFile, v776);
									v979, v980 = pcall(getcustomasset, v15.LogoFile);
									v978 = 1 + 0;
								end
							end
						end
						break;
					end
				end
			end
			return nil;
		end
	end
end
local function v18(v135)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {Title=v15.HubName,Text=v135,Duration=(11 - 3)});
	end);
end
local function v19()
	local v136 = 0 + 0;
	local v137;
	local v138;
	local v139;
	local v140;
	local v141;
	while true do
		if (v136 == (514 - (409 + 103))) then
			v140, v141 = pcall(v138);
			if (not v140 or (type(v141) ~= "table")) then
				local v777 = 236 - (46 + 190);
				while true do
					if (v777 == 0) then
						v18("โหลดเมนูไม่สำเร็จ: " .. tostring(v141));
						return nil;
					end
				end
			end
			v136 = 98 - (51 + 44);
		end
		if (v136 == (0 + 0)) then
			v137 = v16(v15.UiSource);
			if not v137 then
				local v778 = 0;
				while true do
					if (v778 == (1317 - (1114 + 203))) then
						v18("โหลดเมนูไม่สำเร็จ ตรวจสอบอินเทอร์เน็ต");
						return nil;
					end
				end
			end
			v136 = 1;
		end
		if (v136 == 1) then
			v138, v139 = loadstring(v137);
			if not v138 then
				v18("โหลดเมนูไม่สำเร็จ: " .. tostring(v139));
				return nil;
			end
			v136 = 728 - (228 + 498);
		end
		if (v136 == (1 + 2)) then
			return v141;
		end
	end
end
local function v20()
	local v142 = 0 + 0;
	local v143;
	local v144;
	local v145;
	local v146;
	while true do
		if (v142 == (664 - (174 + 489))) then
			if (v144 and (typeof(v145) == "Instance")) then
				table.insert(v143, v145);
			end
			pcall(function()
				table.insert(v143, game:GetService("CoreGui"));
			end);
			v142 = 5 - 3;
		end
		if ((1908 - (830 + 1075)) == v142) then
			return v143;
		end
		if (v142 == (524 - (303 + 221))) then
			v143 = {};
			v144, v145 = pcall(function()
				return gethui();
			end);
			v142 = 1270 - (231 + 1038);
		end
		if (v142 == (2 + 0)) then
			v146 = v6:FindFirstChildOfClass("PlayerGui");
			if v146 then
				table.insert(v143, v146);
			end
			v142 = 1165 - (171 + 991);
		end
	end
end
local v21 = v19();
if not v21 then
	return;
end
local v22 = function(v147, v148)
	return v21:T(v147, v148);
end;
v14.Flags = {Aimbot=false,AimMode="กดค้าง",Button="คลิกขวา",FOV=(659 - 499),Smooth=(0.45 - 0),MaxDist=500,Part="หัว",HeightOffset=(0 - 0),WallCheck=true,Prediction=true,BulletSpeed=(721 + 179),Sticky=true,ShowFOV=true,ESP=true,ESPBox=false,ESPName=true,ESPHealth=true,ESPDist=true,ESPMaxDist=(2103 - 1503),MobileMode=false,MobileTrigger="แตะหน้าจอค้าง",CameraLerp=0.25,GameMode="ปกติ",TargetPlayers=true,TargetNPC=false,TargetBoss=false,IgnoreShield=false,TeamCheck=true,NpcESP=false,BossESP=false,NpcShowHP=false,NpcShowDist=false,NpcShowName=false,NpcMaxDist=(865 - 565),AutoAction=false,ActionThreshold=(48 - 18),AutoHealKey="None",HealCooldown=1.5,InfStamina=false,WalkSpeed=16,Streamproof=true,AntiAFK=true,PanicState=false,NoRecoil=false,RecoilScale=0.2,NoSpread=false,SpreadScale=0.2,CatalogPatch=false,AntiDetect=true,Radar=false,RadarRange=(927 - 627),RadarSize=150,RadarPlayers=true,RadarNpc=false};
local v24 = Enum.KeyCode.E;
local v25 = false;
local v26 = Vector2.zero;
local v27 = nil;
local v28 = false;
v14.Conns[#v14.Conns + (1249 - (111 + 1137))] = v2.TouchStarted:Connect(function(v149, v150)
	if not v150 then
		v28 = true;
	end
end);
v14.Conns[#v14.Conns + 1] = v2.TouchEnded:Connect(function()
	v28 = false;
end);
local v31 = ((type(mousemoverel) == "function") and mousemoverel) or function()
end;
local v32 = {["หัว"]="Bip01_Head",["คอ"]="Bip01_Neck",["อก"]="Bip01_Spine2"};
local v33 = {"คลิกซ้าย","คลิกขวา","ปุ่มกลาง (สกรอลล์)","ปุ่มข้างเมาส์ 4","ปุ่มข้างเมาส์ 5","คีย์บอร์ด (ปุ่มที่ตั้ง)"};
local v34 = {["คลิกซ้าย"]="MouseButton1",["คลิกขวา"]="MouseButton2",["ปุ่มกลาง (สกรอลล์)"]="MouseButton3",["ปุ่มข้างเมาส์ 4"]="MouseButton4",["ปุ่มข้างเมาส์ 5"]="MouseButton5"};
local v35 = nil;
local function v36()
	local v151 = 523 - (423 + 100);
	local v152;
	local v153;
	local v154;
	while true do
		if (2 == v151) then
			if (v153 and (v154 ~= nil)) then
				v35 = v154;
			end
			break;
		end
		if (v151 == (0 + 0)) then
			v35 = nil;
			v152 = v34[v14.Flags.Button];
			v151 = 2 - 1;
		end
		if ((1 + 0) == v151) then
			if not v152 then
				return;
			end
			v153, v154 = pcall(function()
				return Enum.UserInputType[v152];
			end);
			v151 = 2;
		end
	end
end
v36();
local function v37()
	local v155 = 771 - (326 + 445);
	local v156;
	local v157;
	while true do
		if (v155 == 1) then
			return v156 and (v157 == true);
		end
		if (v155 == (0 - 0)) then
			if not v35 then
				return false;
			end
			v156, v157 = pcall(function()
				return v2:IsMouseButtonPressed(v35);
			end);
			v155 = 2 - 1;
		end
	end
end
local v38 = 163 - 93;
local function v39()
	local v158 = 711 - (530 + 181);
	local v159;
	while true do
		if (v158 == (882 - (614 + 267))) then
			if ((v159.FieldOfView >= 68) and (v159.FieldOfView <= 120)) then
				v38 = v159.FieldOfView;
			end
			return v159.FieldOfView < (v38 - 4);
		end
		if (v158 == 0) then
			v159 = v5.CurrentCamera;
			if not v159 then
				return false;
			end
			v158 = 33 - (19 + 13);
		end
	end
end
local function v40()
	local v160 = 0;
	local v161;
	while true do
		if ((0 - 0) == v160) then
			if not v14.Flags.Aimbot then
				return false;
			end
			if v14.Flags.MobileMode then
				if (v14.Flags.MobileTrigger == "เปิดตลอดเวลา") then
					return true;
				end
				if (v14.Flags.MobileTrigger == "กดซูมเพื่อล็อค") then
					return v39();
				end
				return v28;
			end
			v160 = 2 - 1;
		end
		if (v160 == (2 - 1)) then
			v161 = ((typeof(v24) == "EnumItem") and (v24.EnumType == Enum.KeyCode) and v2:IsKeyDown(v24)) or false;
			if (v14.Flags.AimMode == "กดสลับ") then
				return v25 or v161;
			end
			v160 = 1 + 1;
		end
		if (v160 == (3 - 1)) then
			if (v14.Flags.AimMode == "กดซูมเพื่อล็อค") then
				return v39() or v161;
			end
			return ((v35 ~= nil) and v37()) or v161;
		end
	end
end
local v41 = false;
pcall(function()
	local v162 = 0 - 0;
	local v163;
	while true do
		if (v162 == (1812 - (1293 + 519))) then
			v163 = Drawing.new("Line");
			if v163 then
				v41 = true;
				v163:Remove();
			end
			break;
		end
	end
end);
local function v42()
	local v164 = 0 - 0;
	local v165;
	local v166;
	local v167;
	while true do
		if (v164 == (2 - 1)) then
			v167 = v165[math.random(1, #v165)];
			for v696 = 1 - 0, 43 - 33 do
				local v697 = 0;
				local v698;
				while true do
					if (v697 == (0 - 0)) then
						v698 = math.random(1, #v166);
						v167 = v167 .. v166:sub(v698, v698);
						break;
					end
				end
			end
			v164 = 2 + 0;
		end
		if (v164 == (0 + 0)) then
			v165 = {"CorePackages_","RobloxGui_","PlayerList_","BubbleChat_","RbxAnalytics_"};
			v166 = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
			v164 = 1;
		end
		if (v164 == (2 + 0)) then
			return v167;
		end
	end
end
do
	local v168 = 0;
	local v169;
	local v170;
	local v171;
	local v172;
	while true do
		if (v168 == 6) then
			v172.Parent = v170;
			v170.Parent = v169;
			v14.Drawings.fovGui = v169;
			v168 = 1103 - (709 + 387);
		end
		if (v168 == (1862 - (673 + 1185))) then
			v171.CornerRadius = UDim.new(2 - 1, 0 - 0);
			v171.Parent = v170;
			v172 = Instance.new("UIStroke");
			v168 = 8 - 3;
		end
		if (v168 == 7) then
			v14.Drawings.fovFrame = v170;
			break;
		end
		if (v168 == (0 + 0)) then
			v169 = Instance.new("ScreenGui");
			v169.Name = v42();
			v169.ResetOnSpawn = false;
			v168 = 1 + 0;
		end
		if (v168 == (6 - 1)) then
			v172.Thickness = 1.5 + 0;
			v172.Color = Color3.fromRGB(255, 255, 255);
			v172.Transparency = 0.1 - 0;
			v168 = 6;
		end
		if (v168 == (5 - 2)) then
			v170.Size = UDim2.fromOffset(v14.Flags.FOV * (1882 - (446 + 1434)), v14.Flags.FOV * 2);
			v170.Visible = false;
			v171 = Instance.new("UICorner");
			v168 = 1287 - (1040 + 243);
		end
		if (v168 == (2 - 1)) then
			v169.IgnoreGuiInset = true;
			v169.Parent = (gethui and gethui()) or game:GetService("CoreGui");
			v170 = Instance.new("Frame");
			v168 = 1849 - (559 + 1288);
		end
		if (v168 == 2) then
			v170.BackgroundTransparency = 1932 - (609 + 1322);
			v170.AnchorPoint = Vector2.new(454.5 - (13 + 441), 0.5);
			v170.Position = UDim2.fromScale(0.5 - 0, 0.5);
			v168 = 7 - 4;
		end
	end
end
if v7.ZYROX_ESP_CLEANUP then
	pcall(v7.ZYROX_ESP_CLEANUP);
end
local v43 = Instance.new("Folder");
v43.Name = v42();
v43.Parent = (gethui and gethui()) or game:GetService("CoreGui");
local v46 = Instance.new("ScreenGui");
v46.Name = v42();
v46.ResetOnSpawn = false;
v46.IgnoreGuiInset = true;
v46.Parent = (gethui and gethui()) or game:GetService("CoreGui");
v7.ZYROX_ESP_CLEANUP = function()
	local v173 = 0 - 0;
	while true do
		if (v173 == 0) then
			pcall(function()
				v43:Destroy();
			end);
			pcall(function()
				v46:Destroy();
			end);
			break;
		end
	end
end;
local function v52(v174, v175)
	local v176 = 0 + 0;
	local v177;
	local v178;
	local v179;
	local v180;
	local v181;
	local v182;
	local v183;
	local v184;
	local v185;
	while true do
		if (3 == v176) then
			v179.Parent = v43;
			v177.bb = v179;
			v180 = Instance.new("TextLabel");
			v180.Size = UDim2.new(3 - 2, 0, 0 + 0, 6 + 6);
			v180.BackgroundTransparency = 2 - 1;
			v180.Font = Enum.Font.GothamBold;
			v176 = 4;
		end
		if (v176 == 10) then
			v185.Thickness = 1.5 + 0;
			v185.Color = Color3.fromRGB(468 - 213, 169 + 86, 142 + 113);
			v185.Transparency = 0 + 0;
			v185.Parent = v184;
			v177.boxFrame = v184;
			return v177;
		end
		if (v176 == (8 + 1)) then
			v184 = Instance.new("Frame");
			v184.BackgroundTransparency = 1 + 0;
			v184.BorderSizePixel = 433 - (153 + 280);
			v184.Visible = false;
			v184.Parent = v46;
			v185 = Instance.new("UIStroke");
			v176 = 10;
		end
		if (v176 == (19 - 12)) then
			v182.Size = UDim2.new(0, 51 + 5, 0 + 0, 2 + 1);
			v182.Position = UDim2.new(0.5 + 0, -28, 0, 23);
			v182.BackgroundColor3 = Color3.fromRGB(30, 30, 22 + 8);
			v182.BorderSizePixel = 0 - 0;
			v182.Parent = v179;
			v177.hpBack = v182;
			v176 = 5 + 3;
		end
		if (v176 == 5) then
			v181 = Instance.new("TextLabel");
			v181.Size = UDim2.new(668 - (89 + 578), 0 + 0, 0, 20 - 10);
			v181.Position = UDim2.new(1049 - (572 + 477), 0 + 0, 0 + 0, 12);
			v181.BackgroundTransparency = 1 + 0;
			v181.Font = Enum.Font.GothamMedium;
			v181.TextSize = 9;
			v176 = 92 - (84 + 2);
		end
		if ((13 - 5) == v176) then
			v183 = Instance.new("Frame");
			v183.Size = UDim2.new(1, 0 + 0, 843 - (497 + 345), 0);
			v183.BackgroundColor3 = Color3.fromRGB(3 + 77, 38 + 182, 1423 - (605 + 728));
			v183.BorderSizePixel = 0 + 0;
			v183.Parent = v182;
			v177.hpFill = v183;
			v176 = 19 - 10;
		end
		if (0 == v176) then
			v177 = {};
			v178 = Instance.new("Highlight");
			v178.Name = v42();
			v178.FillColor = Color3.fromRGB(12 + 243, 258 - 188, 64 + 6);
			v178.OutlineColor = Color3.fromRGB(706 - 451, 255, 193 + 62);
			v178.FillTransparency = 0.72;
			v176 = 490 - (457 + 32);
		end
		if (v176 == (2 + 2)) then
			v180.TextSize = 1412 - (832 + 570);
			v180.TextColor3 = Color3.fromRGB(241 + 14, 67 + 188, 902 - 647);
			v180.TextStrokeTransparency = 0 + 0;
			v180.Text = v175;
			v180.Parent = v179;
			v177.nameLbl = v180;
			v176 = 801 - (588 + 208);
		end
		if (v176 == (2 - 1)) then
			v178.OutlineTransparency = 0;
			v178.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
			v178.Enabled = false;
			v178.Parent = v43;
			v177.hl = v178;
			v179 = Instance.new("BillboardGui");
			v176 = 2;
		end
		if (v176 == (1802 - (884 + 916))) then
			v179.Name = v42();
			v179.Size = UDim2.fromOffset(110, 58 - 30);
			v179.StudsOffset = Vector3.new(0 + 0, 655.6 - (232 + 421), 0);
			v179.AlwaysOnTop = true;
			v179.MaxDistance = 2500;
			v179.Enabled = false;
			v176 = 1892 - (1569 + 320);
		end
		if (v176 == (2 + 4)) then
			v181.TextColor3 = Color3.fromRGB(205, 205, 205);
			v181.TextStrokeTransparency = 0.4 + 0;
			v181.Text = "";
			v181.Parent = v179;
			v177.distLbl = v181;
			v182 = Instance.new("Frame");
			v176 = 23 - 16;
		end
	end
end
local function v53(v186)
	if (v186 and v186.lines) then
		for v598, v599 in ipairs(v186.lines) do
			pcall(function()
				v599.Visible = false;
			end);
		end
	end
end
local v54 = RaycastParams.new();
v54.FilterType = Enum.RaycastFilterType.Exclude;
v54.IgnoreWater = true;
local v58, v59, v60 = {}, {}, 0;
local function v61()
	for v381, v382 in pairs(v14.ESP) do
		local v383 = 605 - (316 + 289);
		while true do
			if (v383 == (0 - 0)) then
				if v382.boxFrame then
					v382.boxFrame.Visible = false;
				end
				if (not v381 or not v381.Parent) then
					local v829 = 0;
					while true do
						if (v829 == (1 + 0)) then
							if v382.boxFrame then
								pcall(function()
									v382.boxFrame:Destroy();
								end);
							end
							v14.ESP[v381] = nil;
							break;
						end
						if (v829 == (1453 - (666 + 787))) then
							pcall(function()
								v382.hl:Destroy();
							end);
							pcall(function()
								v382.bb:Destroy();
							end);
							v829 = 426 - (360 + 65);
						end
					end
				end
				break;
			end
		end
	end
	local v187 = v5.CurrentCamera;
	if not v187 then
		return;
	end
	local v188 = v14.Flags.ESP;
	local v189 = os.clock();
	if ((v189 - v60) >= (1 + 0)) then
		local v498 = 0;
		local v499;
		while true do
			if (v498 == (254 - (79 + 175))) then
				v60 = v189;
				v499 = {v6.Character};
				v498 = 1 + 0;
			end
			if (v498 == 1) then
				for v830, v831 in ipairs(v0:GetPlayers()) do
					if ((v831 ~= v6) and v831.Character) then
						v499[#v499 + (2 - 1)] = v831.Character;
					end
				end
				v54.FilterDescendantsInstances = v499;
				break;
			end
		end
	end
	for v384, v385 in ipairs(v0:GetPlayers()) do
		if (v385 ~= v6) then
			local v600 = 0;
			local v601;
			local v602;
			local v603;
			local v604;
			while true do
				if (v600 == (1 - 0)) then
					v603 = v14.ESP[v385];
					v604 = (v601 ~= nil) and (v602 ~= nil) and (v602.Health > 0);
					v600 = 901 - (503 + 396);
				end
				if (v600 == (183 - (92 + 89))) then
					if (v604 and v188) then
						if not v603 then
							local v981 = 0;
							while true do
								if (v981 == (0 - 0)) then
									v603 = v52(v385, v385.DisplayName);
									v14.ESP[v385] = v603;
									break;
								end
							end
						end
						local v891 = v601:FindFirstChild("Head");
						local v892 = v601:FindFirstChild("HumanoidRootPart");
						local v893 = v891 or v892;
						local v894 = (v892 and (v892.Position - v187.CFrame.Position).Magnitude) or (5128 + 4871);
						local v895 = v894 <= v14.Flags.ESPMaxDist;
						local v896 = false;
						if (v895 and v893 and (v894 <= (148 + 102))) then
							if ((v189 - (v58[v385] or (0 - 0))) >= 0.25) then
								local v1027 = 0;
								local v1028;
								while true do
									if (v1027 == (0 + 0)) then
										v58[v385] = v189;
										v1028 = v5:Raycast(v187.CFrame.Position, v893.Position - v187.CFrame.Position, v54);
										v1027 = 2 - 1;
									end
									if (v1027 == (1 + 0)) then
										v59[v385] = v1028 == nil;
										break;
									end
								end
							end
							v896 = v59[v385] or false;
						end
						local v897 = (v896 and Color3.fromRGB(255, 55, 27 + 28)) or Color3.fromRGB(255, 165, 0);
						local v898 = (v896 and Color3.fromRGB(776 - 521, 32 + 223, 255)) or Color3.fromRGB(388 - 133, 1444 - (485 + 759), 185 - 105);
						local v899 = (v896 and Color3.fromRGB(1444 - (442 + 747), 1390 - (832 + 303), 1201 - (88 + 858))) or Color3.fromRGB(78 + 177, 174 + 36, 5 + 115);
						v603.hl.FillColor = v897;
						v603.hl.OutlineColor = v898;
						v603.hl.FillTransparency = (v896 and (789.65 - (766 + 23))) or (0.78 - 0);
						v603.nameLbl.TextColor3 = v899;
						v603.hl.Adornee = v601;
						v603.hl.Enabled = v895;
						v603.bb.Adornee = v891;
						v603.bb.Enabled = v895 and (v14.Flags.ESPName or v14.Flags.ESPHealth or v14.Flags.ESPDist);
						v603.nameLbl.Visible = v14.Flags.ESPName;
						v603.distLbl.Visible = v14.Flags.ESPDist;
						v603.hpBack.Visible = v14.Flags.ESPHealth;
						v603.distLbl.Text = string.format("%d ม.", math.floor(v894));
						local v915 = math.clamp(v602.Health / math.max(v602.MaxHealth, 1 - 0), 0 - 0, 1);
						v603.hpFill.Size = UDim2.new(v915, 0 - 0, 1074 - (1036 + 37), 0 + 0);
						v603.hpFill.BackgroundColor3 = Color3.fromRGB(math.floor((496 - 241) - (175 * v915)), math.floor(60 + ((126 + 34) * v915)), 1570 - (641 + 839));
						if v603.boxFrame then
							local v982 = v603.boxFrame:FindFirstChildOfClass("UIStroke");
							if v982 then
								v982.Color = v898;
							end
							local v983 = (v891 ~= nil) and (v892 ~= nil) and v601:IsDescendantOf(v5);
							if (v895 and v14.Flags.ESPBox and v983 and (v892.Position.Y > -500)) then
								local v1030, v1031 = v187:WorldToViewportPoint(v891.Position + Vector3.new(0, 0.75, 913 - (910 + 3)));
								local v1032, v1033 = v187:WorldToViewportPoint(v892.Position - Vector3.new(0 - 0, 1687 - (1466 + 218), 0 + 0));
								local v1034 = v187.ViewportSize;
								if ((v1030.Z > (1148 - (556 + 592))) and (v1032.Z > (0 + 0)) and v1031 and v1033 and (v1034.X > (808 - (329 + 479))) and (v1034.Y > 0)) then
									local v1069 = 854 - (174 + 680);
									local v1070;
									local v1071;
									local v1072;
									while true do
										if (v1069 == (3 - 2)) then
											v1072 = v1071 - v1070;
											if ((v1072 >= 12) and (v1072 <= (v1034.Y * 0.9))) then
												local v1116 = 0;
												local v1117;
												local v1118;
												while true do
													if (v1116 == (3 - 1)) then
														v603.boxFrame.Visible = true;
														break;
													end
													if (v1116 == 0) then
														v1117 = v1072 * 0.55;
														v1118 = (v1030.X + v1032.X) * (0.5 + 0);
														v1116 = 740 - (396 + 343);
													end
													if (v1116 == (1 + 0)) then
														v603.boxFrame.Position = UDim2.fromScale((v1118 - (v1117 * (1477.5 - (29 + 1448)))) / v1034.X, v1070 / v1034.Y);
														v603.boxFrame.Size = UDim2.fromScale(v1117 / v1034.X, v1072 / v1034.Y);
														v1116 = 1391 - (135 + 1254);
													end
												end
											else
												v603.boxFrame.Visible = false;
											end
											break;
										end
										if (v1069 == (0 - 0)) then
											v1070 = math.min(v1030.Y, v1032.Y);
											v1071 = math.max(v1030.Y, v1032.Y);
											v1069 = 4 - 3;
										end
									end
								else
									v603.boxFrame.Visible = false;
								end
							else
								v603.boxFrame.Visible = false;
							end
						end
					elseif v603 then
						v603.hl.Enabled = false;
						v603.bb.Enabled = false;
						if v603.boxFrame then
							v603.boxFrame.Visible = false;
						end
					end
					break;
				end
				if (v600 == 0) then
					v601 = v385.Character;
					v602 = v601 and v601:FindFirstChildOfClass("Humanoid");
					v600 = 1 + 0;
				end
			end
		end
	end
	local v190 = {};
	if (v14.Flags.NpcESP or v14.Flags.BossESP or (v14.Flags.Radar and v14.Flags.RadarNpc)) then
		for v605, v606 in ipairs(v14.NpcTargets or {}) do
			local v607 = 1527 - (389 + 1138);
			local v608;
			local v609;
			while true do
				if (v607 == (574 - (102 + 472))) then
					v608 = v606.model or v606.part;
					v609 = (v606.boss and v14.Flags.BossESP) or (not v606.boss and v14.Flags.NpcESP);
					v607 = 1;
				end
				if (v607 == 1) then
					if (v608 and v608.Parent and v609) then
						local v918, v919, v920, v921;
						if v606.model then
							local v986 = 0 + 0;
							while true do
								if (v986 == (1 + 0)) then
									v918 = v606.model:FindFirstChild("HumanoidRootPart") or v919 or v606.model.PrimaryPart or v606.model:FindFirstChildWhichIsA("BasePart");
									v921 = v606.model.Name;
									break;
								end
								if (v986 == (0 + 0)) then
									v920 = v606.model:FindFirstChildOfClass("Humanoid");
									v919 = v606.model:FindFirstChild("Head");
									v986 = 1546 - (320 + 1225);
								end
							end
						else
							v918 = v606.part;
							v921 = v606.part.Name;
						end
						local v922 = (v920 == nil) or (v920.Health > 0);
						if (v922 and v918) then
							local v989 = (v918.Position - v187.CFrame.Position).Magnitude;
							if (v989 <= v14.Flags.NpcMaxDist) then
								v190[v608] = true;
								local v1038 = v14.NpcESP[v608];
								if not v1038 then
									v1038 = v52(v608, v921);
									v14.NpcESP[v608] = v1038;
								end
								if v606.boss then
									v1038.hl.FillColor = Color3.fromRGB(255, 80 - 35, 28 + 17);
									v1038.hl.OutlineColor = Color3.fromRGB(1719 - (157 + 1307), 215, 1859 - (821 + 1038));
									v1038.hl.FillTransparency = 0.55 - 0;
									v1038.bb.Size = UDim2.fromOffset(145, 4 + 30);
									v1038.nameLbl.Size = UDim2.new(1, 0 - 0, 0 + 0, 34 - 20);
									v1038.nameLbl.TextSize = 1038 - (834 + 192);
									v1038.nameLbl.TextColor3 = Color3.fromRGB(17 + 238, 56 + 159, 0 + 0);
									v1038.distLbl.Position = UDim2.new(0 - 0, 304 - (300 + 4), 0 + 0, 36 - 22);
									v1038.distLbl.TextSize = 10;
									v1038.hpBack.Size = UDim2.new(0, 74, 0, 4);
									v1038.hpBack.Position = UDim2.new(362.5 - (112 + 250), -37, 0 + 0, 65 - 39);
								else
									v1038.hl.FillColor = Color3.fromRGB(60, 220, 58 + 42);
									v1038.hl.OutlineColor = Color3.fromRGB(132 + 123, 191 + 64, 255);
									v1038.hl.FillTransparency = 0.78;
									v1038.bb.Size = UDim2.fromOffset(55 + 55, 28);
									v1038.nameLbl.Size = UDim2.new(1 + 0, 1414 - (1001 + 413), 0 - 0, 12);
									v1038.nameLbl.TextSize = 892 - (244 + 638);
									v1038.nameLbl.TextColor3 = Color3.fromRGB(833 - (627 + 66), 759 - 504, 762 - (512 + 90));
									v1038.distLbl.Position = UDim2.new(1906 - (1665 + 241), 0, 717 - (373 + 344), 6 + 6);
									v1038.distLbl.TextSize = 3 + 6;
									v1038.hpBack.Size = UDim2.new(0 - 0, 56, 0, 4 - 1);
									v1038.hpBack.Position = UDim2.new(0.5, -28, 0, 1122 - (35 + 1064));
								end
								v1038.hl.Adornee = v608;
								v1038.hl.Enabled = true;
								v1038.bb.Adornee = v919 or v918;
								v1038.bb.Enabled = v14.Flags.NpcShowName or v14.Flags.NpcShowHP or v14.Flags.NpcShowDist;
								v1038.nameLbl.Visible = v14.Flags.NpcShowName;
								v1038.nameLbl.Text = (v606.boss and ("★ [BOSS] " .. v921)) or v921;
								if v920 then
									local v1097 = 0 + 0;
									local v1098;
									while true do
										if (v1097 == 0) then
											v1038.hpBack.Visible = v14.Flags.NpcShowHP;
											v1098 = math.clamp(v920.Health / math.max(v920.MaxHealth, 2 - 1), 0 + 0, 1237 - (298 + 938));
											v1097 = 1;
										end
										if (v1097 == 1) then
											v1038.hpFill.Size = UDim2.new(v1098, 1259 - (233 + 1026), 1, 1666 - (636 + 1030));
											break;
										end
									end
								else
									v1038.hpBack.Visible = false;
								end
							end
						end
					end
					break;
				end
			end
		end
	end
	for v386, v387 in pairs(v14.NpcESP) do
		if not v190[v386] then
			local v610 = 0;
			while true do
				if (v610 == (1 + 0)) then
					v14.NpcESP[v386] = nil;
					break;
				end
				if (0 == v610) then
					pcall(function()
						v387.hl:Destroy();
					end);
					pcall(function()
						v387.bb:Destroy();
					end);
					v610 = 1 + 0;
				end
			end
		end
	end
end
local v62, v63;
local v64 = {};
do
	local v191 = 0 + 0;
	local v192;
	local v193;
	local v194;
	local v195;
	local v196;
	local v197;
	local v198;
	local v199;
	while true do
		if (7 == v191) then
			v196.BackgroundTransparency = 0.82 + 0;
			v196.BorderSizePixel = 221 - (55 + 166);
			v196.Parent = v193;
			v197 = Instance.new("Frame");
			v191 = 2 + 6;
		end
		if (v191 == (1 + 0)) then
			v192.Parent = (gethui and gethui()) or game:GetService("CoreGui");
			v193 = Instance.new("Frame");
			v193.Name = v42();
			v193.AnchorPoint = Vector2.new(0 - 0, 0);
			v191 = 299 - (36 + 261);
		end
		if (v191 == (0 - 0)) then
			v192 = Instance.new("ScreenGui");
			v192.Name = v42();
			v192.ResetOnSpawn = false;
			v192.IgnoreGuiInset = true;
			v191 = 1369 - (34 + 1334);
		end
		if (v191 == (4 + 6)) then
			v198.AnchorPoint = Vector2.new(0.5, 0.5 + 0);
			v198.Position = UDim2.fromScale(1283.5 - (1035 + 248), 0.5);
			v198.BackgroundColor3 = Color3.fromRGB(276 - (20 + 1), 133 + 122, 574 - (134 + 185));
			v198.BorderSizePixel = 1133 - (549 + 584);
			v191 = 11;
		end
		if ((694 - (314 + 371)) == v191) then
			v197.BorderSizePixel = 0 - 0;
			v197.Parent = v193;
			v198 = Instance.new("Frame");
			v198.Size = UDim2.fromOffset(974 - (478 + 490), 4 + 2);
			v191 = 1182 - (786 + 386);
		end
		if (v191 == (6 - 4)) then
			v193.Position = UDim2.new(1379 - (1055 + 324), 24, 1340 - (1093 + 247), 80 + 10);
			v193.Size = UDim2.fromOffset(v14.Flags.RadarSize, v14.Flags.RadarSize);
			v193.BackgroundColor3 = Color3.fromRGB(2 + 13, 71 - 53, 24);
			v193.BackgroundTransparency = 0.35;
			v191 = 9 - 6;
		end
		if (v191 == (8 - 5)) then
			v193.BorderSizePixel = 0;
			v193.ClipsDescendants = true;
			v193.Visible = false;
			v193.Parent = v192;
			v191 = 9 - 5;
		end
		if (5 == v191) then
			v195.Thickness = 1.5 + 0;
			v195.Color = Color3.fromRGB(255, 982 - 727, 878 - 623);
			v195.Transparency = 0.35 + 0;
			v195.Parent = v193;
			v191 = 15 - 9;
		end
		if (v191 == 8) then
			v197.Size = UDim2.new(0, 1, 689 - (364 + 324), 0);
			v197.Position = UDim2.fromScale(0.5, 0 - 0);
			v197.BackgroundColor3 = Color3.fromRGB(611 - 356, 85 + 170, 1066 - 811);
			v197.BackgroundTransparency = 0.82 - 0;
			v191 = 9;
		end
		if (v191 == (18 - 12)) then
			v196 = Instance.new("Frame");
			v196.Size = UDim2.new(1, 1268 - (1249 + 19), 0 + 0, 3 - 2);
			v196.Position = UDim2.fromScale(1086 - (686 + 400), 0.5 + 0);
			v196.BackgroundColor3 = Color3.fromRGB(484 - (73 + 156), 255, 255);
			v191 = 1 + 6;
		end
		if (v191 == (823 - (721 + 90))) then
			v199.Parent = v198;
			v62 = v192;
			v63 = v193;
			v14.Drawings.radarGui = v192;
			break;
		end
		if (v191 == 11) then
			v198.ZIndex = 1 + 4;
			v198.Parent = v193;
			v199 = Instance.new("UICorner");
			v199.CornerRadius = UDim.new(1, 0);
			v191 = 38 - 26;
		end
		if ((474 - (224 + 246)) == v191) then
			v194 = Instance.new("UICorner");
			v194.CornerRadius = UDim.new(1, 0);
			v194.Parent = v193;
			v195 = Instance.new("UIStroke");
			v191 = 5;
		end
	end
end
local function v65(v200, v201, v202)
	local v203 = v64[v200];
	if (not v203 or not v203.Parent) then
		v203 = Instance.new("Frame");
		v203.AnchorPoint = Vector2.new(0.5 - 0, 0.5 - 0);
		v203.BorderSizePixel = 0;
		v203.ZIndex = 3;
		v203.Parent = v63;
		local v504 = Instance.new("UICorner");
		v504.CornerRadius = UDim.new(1 + 0, 0 + 0);
		v504.Parent = v203;
		v64[v200] = v203;
	end
	v203.Size = UDim2.fromOffset(v202, v202);
	v203.BackgroundColor3 = v201;
	return v203;
end
local function v66()
	if not v63 then
		return;
	end
	if (not v14.Running or not v14.Flags.Radar or v14.Flags.PanicState) then
		local v508 = 0 + 0;
		while true do
			if (v508 == (0 - 0)) then
				v63.Visible = false;
				return;
			end
		end
	end
	local v206 = v5.CurrentCamera;
	local v207 = v6.Character;
	local v208 = v207 and v207:FindFirstChild("HumanoidRootPart");
	if (not v206 or not v208) then
		v63.Visible = false;
		return;
	end
	v63.Visible = true;
	v63.Size = UDim2.fromOffset(v14.Flags.RadarSize, v14.Flags.RadarSize);
	local v211 = v206.CFrame.LookVector;
	local v212 = math.atan2(-v211.X, -v211.Z);
	local v213 = math.cos(v212);
	local v214 = math.sin(v212);
	local v215 = v208.Position;
	local v216 = math.max(v14.Flags.RadarRange, 33 - 23);
	local v217 = {};
	local function v218(v388, v389, v390, v391)
		local v392 = 513 - (203 + 310);
		local v393;
		local v394;
		local v395;
		local v396;
		local v397;
		local v398;
		local v399;
		local v400;
		while true do
			if (0 == v392) then
				v393 = v389.X - v215.X;
				v394 = v389.Z - v215.Z;
				v395 = math.sqrt((v393 * v393) + (v394 * v394));
				if (v395 > v216) then
					return;
				end
				v392 = 1;
			end
			if (v392 == (1994 - (1238 + 755))) then
				v396 = ((v393 * v213) - (v394 * v214)) / v216;
				v397 = ((v393 * v214) + (v394 * v213)) / v216;
				v398 = math.clamp(0.5 + (v396 * (0.46 + 0)), 1534.04 - (709 + 825), 0.96);
				v399 = math.clamp((0.5 - 0) + (v397 * (0.46 - 0)), 864.04 - (196 + 668), 0.96 - 0);
				v392 = 3 - 1;
			end
			if (v392 == (835 - (171 + 662))) then
				v400 = v65(v388, v390, v391);
				v400.Position = UDim2.fromScale(v398, v399);
				v400.Visible = true;
				v217[v388] = true;
				break;
			end
		end
	end
	if v14.Flags.RadarPlayers then
		for v653, v654 in ipairs(v0:GetPlayers()) do
			if (v654 ~= v6) then
				local v782 = 0;
				local v783;
				local v784;
				local v785;
				while true do
					if (v782 == (93 - (4 + 89))) then
						v783 = v654.Character;
						v784 = v783 and v783:FindFirstChildOfClass("Humanoid");
						v782 = 3 - 2;
					end
					if (v782 == 1) then
						v785 = v783 and v783:FindFirstChild("HumanoidRootPart");
						if (v783 and v784 and (v784.Health > (0 + 0)) and v785) then
							local v990 = 0 - 0;
							local v991;
							local v992;
							while true do
								if (v990 == 1) then
									v218(v654, v785.Position, v992, 3 + 3);
									break;
								end
								if (v990 == (1486 - (35 + 1451))) then
									v991 = v14.Flags.TeamCheck and (v6.Team ~= nil) and (v654.Team == v6.Team);
									v992 = (v991 and Color3.fromRGB(1533 - (28 + 1425), 180, 2248 - (941 + 1052))) or Color3.fromRGB(245 + 10, 1579 - (822 + 692), 92 - 27);
									v990 = 1 + 0;
								end
							end
						end
						break;
					end
				end
			end
		end
	end
	if v14.Flags.RadarNpc then
		for v655, v656 in ipairs(v14.NpcTargets or {}) do
			local v657 = v656.model or v656.part;
			if (v657 and v657.Parent) then
				local v786 = 297 - (45 + 252);
				local v787;
				local v788;
				while true do
					if (v786 == 1) then
						if (v787 and ((v788 == nil) or (v788.Health > (0 + 0)))) then
							local v993 = 0 + 0;
							local v994;
							local v995;
							while true do
								if (v993 == (0 - 0)) then
									v994 = (v656.boss and Color3.fromRGB(688 - (114 + 319), 308 - 93, 0 - 0)) or Color3.fromRGB(70, 147 + 83, 110);
									v995 = (v656.boss and 8) or 4;
									v993 = 1 - 0;
								end
								if ((1 - 0) == v993) then
									v218(v657, v787.Position, v994, v995);
									break;
								end
							end
						end
						break;
					end
					if (v786 == 0) then
						v787 = (v656.model and (v656.model:FindFirstChild("HumanoidRootPart") or v656.model.PrimaryPart or v656.model:FindFirstChildWhichIsA("BasePart"))) or v656.part;
						v788 = v656.model and v656.model:FindFirstChildOfClass("Humanoid");
						v786 = 1964 - (556 + 1407);
					end
				end
			end
		end
	end
	for v401, v402 in pairs(v64) do
		if not v217[v401] then
			if (not v401 or not v401.Parent) then
				local v789 = 1206 - (741 + 465);
				while true do
					if ((465 - (170 + 295)) == v789) then
						pcall(function()
							v402:Destroy();
						end);
						v64[v401] = nil;
						break;
					end
				end
			else
				v402.Visible = false;
			end
		end
	end
end
local v67, v68, v69, v70;
local v71 = {};
do
	local v219, v220 = pcall(function()
		return require(game:GetService("ReplicatedStorage").WarZSession.Ballistics);
	end);
	if (v219 and (type(v220) == "table")) then
		local v510 = 0;
		while true do
			if (v510 == (2 + 1)) then
				if (type(v69) == "function") then
					v220.rotateSpread = function(v925, v926, v927, v928, ...)
						local v929 = 0 + 0;
						while true do
							if (v929 == (0 - 0)) then
								if (v14.Running and v14.Flags.NoSpread) then
									local v1052 = 0;
									local v1053;
									while true do
										if ((0 + 0) == v1052) then
											v1053 = v14.Flags.SpreadScale or (0 + 0);
											return v69(v925, (v926 or 0) * v1053, (v927 or (0 + 0)) * v1053, (v928 or 0) * v1053, ...);
										end
									end
								end
								return v69(v925, v926, v927, v928, ...);
							end
						end
					end;
				end
				break;
			end
			if (v510 == (1230 - (957 + 273))) then
				v67 = v220;
				v68 = v220.spread;
				v510 = 1;
			end
			if (v510 == (1 + 0)) then
				v69 = v220.rotateSpread;
				v70 = v220.getSpread;
				v510 = 1 + 1;
			end
			if ((7 - 5) == v510) then
				if (type(v68) == "function") then
					v220.spread = function(...)
						local v930 = 0 - 0;
						local v931;
						while true do
							if (v930 == (2 - 1)) then
								return v931;
							end
							if (v930 == (0 - 0)) then
								v931 = v68(...);
								if (v14.Running and v14.Flags.NoSpread) then
									local v1054 = 1780 - (389 + 1391);
									local v1055;
									while true do
										if (v1054 == 0) then
											v1055 = v14.Flags.SpreadScale or (0 + 0);
											if ((typeof(v931) == "Vector2") or (typeof(v931) == "Vector3") or (type(v931) == "number")) then
												return v931 * v1055;
											end
											break;
										end
									end
								end
								v930 = 1;
							end
						end
					end;
				end
				if (type(v70) == "function") then
					v220.getSpread = function(...)
						local v932 = v70(...);
						if (v14.Running and v14.Flags.NoSpread and (type(v932) == "number")) then
							return v932 * (v14.Flags.SpreadScale or (0 + 0));
						end
						return v932;
					end;
				end
				v510 = 6 - 3;
			end
		end
	end
end
local function v72(v221)
	local v222 = 0;
	local v223;
	local v224;
	while true do
		if (v222 == 1) then
			if (not v223 or (type(v224) ~= "table")) then
				return;
			end
			if v221 then
				local v794 = 0;
				local v795;
				local v796;
				while true do
					if (v794 == (952 - (783 + 168))) then
						v796 = nil;
						function v796(v960, v961)
							local v962 = 0;
							while true do
								if (v962 == 0) then
									if ((type(v960) ~= "table") or (v961 > (19 - 13)) or v795[v960]) then
										return;
									end
									v795[v960] = true;
									v962 = 1 + 0;
								end
								if (v962 == 1) then
									for v1056, v1057 in pairs(v960) do
										if (type(v1057) == "number") then
											local v1104 = 311 - (309 + 2);
											local v1105;
											while true do
												if (v1104 == (0 - 0)) then
													v1105 = string.lower(tostring(v1056));
													if (v1105:find("recoil", 1213 - (1090 + 122), true) or v1105:find("spread", 1 + 0, true) or v1105:find("bloom", 3 - 2, true)) then
														local v1124 = 0;
														while true do
															if (v1124 == (0 + 0)) then
																v71[#v71 + (1119 - (628 + 490))] = {t=v960,k=v1056,v=v1057};
																v960[v1056] = 0;
																break;
															end
														end
													end
													break;
												end
											end
										elseif (type(v1057) == "table") then
											v796(v1057, v961 + 1);
										end
									end
									break;
								end
							end
						end
						v794 = 1 + 1;
					end
					if (v794 == (4 - 2)) then
						v796(v224, 0);
						break;
					end
					if (v794 == (0 - 0)) then
						if (#v71 > (774 - (431 + 343))) then
							return;
						end
						v795 = {};
						v794 = 1 - 0;
					end
				end
			else
				for v835, v836 in ipairs(v71) do
					pcall(function()
						v836.t[v836.k] = v836.v;
					end);
				end
				table.clear(v71);
			end
			break;
		end
		if (v222 == 0) then
			v14.Flags.CatalogPatch = v221;
			v223, v224 = pcall(function()
				return require(game:GetService("ReplicatedStorage").WarZSession.ItemCatalog);
			end);
			v222 = 1;
		end
	end
end
local function v73(v225)
	local v226 = 0;
	local v227;
	while true do
		if ((0 - 0) == v226) then
			if not v225 then
				return false;
			end
			v227 = v225.Name:lower();
			v226 = 1 + 0;
		end
		if (v226 == (1 + 0)) then
			if (v227:find("shield") or v227:find("armor") or v227:find("riot") or v227:find("block")) then
				return true;
			end
			if (v225:GetAttribute("IsShield") == true) then
				return true;
			end
			v226 = 1697 - (556 + 1139);
		end
		if (v226 == 2) then
			return false;
		end
	end
end
local function v74(v228)
	local v229 = 0;
	local v230;
	local v231;
	local v232;
	while true do
		if (v229 == (16 - (6 + 9))) then
			v230 = v228:FindFirstChild("WarZDamageVolumes69");
			if v230 then
				local v797 = 0 + 0;
				local v798;
				while true do
					if (v797 == (0 + 0)) then
						v798 = v230:FindFirstChild(v32[v14.Flags.Part] or "Bip01_Head");
						if (v798 and (not v14.Flags.IgnoreShield or not v73(v798))) then
							return v798;
						end
						break;
					end
				end
			end
			v229 = 171 - (28 + 141);
		end
		if (v229 == (1 + 1)) then
			v231 = ((v14.Flags.Part == "หัว") and "Head") or ((v14.Flags.Part == "คอ") and "UpperTorso") or "HumanoidRootPart";
			v232 = v228:FindFirstChild(v231) or v228:FindFirstChild("Head") or v228:FindFirstChild("HumanoidRootPart") or v228.PrimaryPart;
			v229 = 3 - 0;
		end
		if ((3 + 1) == v229) then
			return v232;
		end
		if (v229 == (1317 - (486 + 831))) then
			if not v228 then
				return nil;
			end
			if v228:IsA("BasePart") then
				local v799 = 0 - 0;
				while true do
					if (v799 == (0 - 0)) then
						if (v14.Flags.IgnoreShield and v73(v228)) then
							return nil;
						end
						return v228;
					end
				end
			end
			v229 = 1 + 0;
		end
		if (v229 == (9 - 6)) then
			if not v232 then
				for v837, v838 in ipairs(v228:GetDescendants()) do
					if (v838:IsA("BasePart") and (not v14.Flags.IgnoreShield or not v73(v838))) then
						v232 = v838;
						break;
					end
				end
			end
			if (v232 and v14.Flags.IgnoreShield and v73(v232)) then
				return nil;
			end
			v229 = 1267 - (668 + 595);
		end
	end
end
local function v75(v233)
	if not v14.Flags.TeamCheck then
		return false;
	end
	if ((v6.Team ~= nil) and (v233.Team ~= nil) and (v6.Team == v233.Team)) then
		return true;
	end
	local v234 = v6:GetAttribute("SquadId") or v6:GetAttribute("PartyId") or v6:GetAttribute("ClanId");
	local v235 = v233:GetAttribute("SquadId") or v233:GetAttribute("PartyId") or v233:GetAttribute("ClanId");
	if ((v234 ~= nil) and (v234 ~= "") and (v234 == v235)) then
		return true;
	end
	return false;
end
local function v76(v236)
	local v237 = v236.ViewportSize * 0.5;
	local v238 = v14.Flags.FOV;
	local v239 = v236.CFrame.Position;
	local v240 = RaycastParams.new();
	v240.FilterType = Enum.RaycastFilterType.Exclude;
	v240.IgnoreWater = true;
	local v244 = {};
	if v6.Character then
		table.insert(v244, v6.Character);
	end
	for v403, v404 in ipairs(v0:GetPlayers()) do
		if ((v404 ~= v6) and v404.Character) then
			table.insert(v244, v404.Character);
		end
	end
	for v405, v406 in ipairs(v14.NpcTargets or {}) do
		local v407 = 0 + 0;
		local v408;
		while true do
			if (v407 == 0) then
				v408 = v406.model or v406.part;
				if v408 then
					table.insert(v244, v408);
				end
				break;
			end
		end
	end
	v240.FilterDescendantsInstances = v244;
	local v246 = {};
	if v14.Flags.TargetPlayers then
		for v659, v660 in ipairs(v0:GetPlayers()) do
			if ((v660 ~= v6) and not v75(v660)) then
				local v800 = v660.Character;
				local v801 = v800 and v800:FindFirstChildOfClass("Humanoid");
				if (v800 and v801 and (v801.Health > (0 + 0))) then
					v246[#v246 + 1] = {key=v660,obj=v800};
				end
			end
		end
	end
	if (v14.Flags.TargetNPC or v14.Flags.TargetBoss) then
		local v511 = 0 - 0;
		local v512;
		while true do
			if ((291 - (23 + 267)) == v511) then
				for v839, v840 in ipairs(v512 or {}) do
					local v841 = 1944 - (1129 + 815);
					local v842;
					local v843;
					while true do
						if (v841 == 1) then
							if (v842 and v842.Parent and v843) then
								local v1006 = v840.model and v840.model:FindFirstChildOfClass("Humanoid");
								if ((v1006 == nil) or (v1006.Health > (387 - (371 + 16)))) then
									v246[#v246 + 1] = {key=v842,obj=v842};
								end
							end
							break;
						end
						if (v841 == (1750 - (1326 + 424))) then
							v842 = v840.model or v840.part;
							v843 = (v840.boss and v14.Flags.TargetBoss) or (not v840.boss and v14.Flags.TargetNPC);
							v841 = 1;
						end
					end
				end
				break;
			end
			if ((0 - 0) == v511) then
				v512 = v14.NpcTargets;
				if (not v512 or (#v512 == 0)) then
					local v878 = 0;
					local v879;
					local v880;
					while true do
						if ((0 - 0) == v878) then
							v879, v880 = pcall(collectNpcTargets);
							if v879 then
								local v1047 = 0;
								while true do
									if (v1047 == (118 - (88 + 30))) then
										v512 = v880;
										v14.NpcTargets = v880;
										break;
									end
								end
							end
							break;
						end
					end
				end
				v511 = 1;
			end
		end
	end
	local v247, v248 = nil, math.huge;
	for v409, v410 in ipairs(v246) do
		local v411 = v74(v410.obj);
		if v411 then
			local v661 = 771 - (720 + 51);
			local v662;
			local v663;
			while true do
				if (v661 == (0 - 0)) then
					v662 = v411.Position + Vector3.new(1776 - (421 + 1355), v14.Flags.HeightOffset, 0 - 0);
					v663 = (v662 - v239).Magnitude;
					v661 = 1 + 0;
				end
				if (v661 == (1084 - (286 + 797))) then
					if (v663 <= v14.Flags.MaxDist) then
						local v933 = 0 - 0;
						local v934;
						local v935;
						while true do
							if (v933 == (1 - 0)) then
								if (v935 and (v934.Z > (439 - (397 + 42)))) then
									local v1059 = 0;
									local v1060;
									local v1061;
									local v1062;
									local v1063;
									while true do
										if (v1059 == (0 + 0)) then
											v1060 = Vector2.new(v934.X, v934.Y);
											v1061 = (v1060 - v237).Magnitude;
											v1059 = 1;
										end
										if ((801 - (24 + 776)) == v1059) then
											v1062 = v14.Flags.Sticky and (v27 == v410.key);
											v1063 = (v1062 and (v238 * 1.35)) or v238;
											v1059 = 2 - 0;
										end
										if (v1059 == 2) then
											if (v1061 <= v1063) then
												local v1115 = true;
												if v14.Flags.WallCheck then
													local v1125 = 785 - (222 + 563);
													local v1126;
													while true do
														if (v1125 == (0 - 0)) then
															v1126 = v5:Raycast(v239, v662 - v239, v240);
															v1115 = v1126 == nil;
															break;
														end
													end
												end
												if v1115 then
													local v1127 = (v1062 and (v1061 - (719978 + 280022))) or v1061;
													if (v1127 < v248) then
														local v1131 = 190 - (23 + 167);
														while true do
															if (v1131 == (1798 - (690 + 1108))) then
																v248 = v1127;
																v247 = {player=v410.key,screen=v1060,worldPos=v662,err=v1061};
																break;
															end
														end
													end
												end
											end
											break;
										end
									end
								end
								break;
							end
							if (v933 == 0) then
								if v14.Flags.Prediction then
									local v1064 = (v410.obj:IsA("Model") and (v410.obj:FindFirstChild("HumanoidRootPart") or v411)) or v411;
									local v1065 = v411.AssemblyLinearVelocity;
									if ((v1065.Magnitude < 0.05) and v1064) then
										v1065 = v1064.AssemblyLinearVelocity;
									end
									local v1066 = v663 / math.max(v14.Flags.BulletSpeed, 1);
									v662 = v662 + (v1065 * v1066);
								end
								v934, v935 = v236:WorldToViewportPoint(v662);
								v933 = 1;
							end
						end
					end
					break;
				end
			end
		end
	end
	return v247;
end
local function v77(v249)
	local v250 = 0;
	local v251;
	while true do
		if (v250 == (1 + 0)) then
			return function()
				if (v249 > 0) then
					return v251;
				else
					return -v251;
				end
			end();
		end
		if (v250 == 0) then
			if (math.abs(v249) < (1 + 0)) then
				return 848 - (40 + 808);
			end
			v251 = math.floor(math.abs(v249));
			v250 = 1 + 0;
		end
	end
end
local v78 = 0;
local v79 = os.clock();
local function v80(v252, v253)
	local v254 = 0 - 0;
	local v255;
	local v256;
	local v257;
	local v258;
	local v259;
	local v260;
	local v261;
	local v262;
	local v263;
	local v264;
	local v265;
	local v266;
	local v267;
	local v268;
	while true do
		if (v254 == (5 + 0)) then
			v268 = v77(v26.Y);
			v26 = Vector2.new(v26.X, v26.Y - v268);
			if ((v267 ~= (0 + 0)) or (v268 ~= 0)) then
				v31(v267, v268);
			end
			break;
		end
		if ((0 + 0) == v254) then
			v255 = os.clock();
			v256 = math.clamp(v255 - v79, (572 - (47 + 524)) / (156 + 84), (2 - 1) / (29 - 9));
			v79 = v255;
			v257 = tostring(v14.Flags.GameMode or "ปกติ");
			v254 = 1;
		end
		if (v254 == (2 - 1)) then
			v258 = math.clamp(v14.Flags.Smooth, 1726.05 - (1165 + 561), 1);
			if v257:find("โหมด 1", 1 + 0, true) then
				v258 = math.clamp(v14.Flags.Smooth, 0.3 - 0, 0.5);
			elseif v257:find("โหมด 2", 1 + 0, true) then
				v258 = math.clamp(v14.Flags.Smooth, 479.7 - (341 + 138), 1);
			end
			if (v14.Flags.MobileMode and v253.worldPos) then
				local v803 = 0 + 0;
				local v804;
				local v805;
				local v806;
				local v807;
				local v808;
				while true do
					if (2 == v803) then
						v808 = (1 - 0) - math.exp(-v807 * v256);
						v252.CFrame = v252.CFrame:Lerp(v805, math.clamp(v808, 326.04 - (89 + 237), 0.65));
						v803 = 3;
					end
					if (v803 == (0 - 0)) then
						v804 = v252.CFrame.Position;
						v805 = CFrame.lookAt(v804, v253.worldPos);
						v803 = 1 - 0;
					end
					if (v803 == (884 - (581 + 300))) then
						return;
					end
					if (v803 == (1221 - (855 + 365))) then
						v806 = ((v14.Flags.GameMode == "ปกติ") and math.clamp(v14.Flags.CameraLerp, 0.05 - 0, 1)) or v258;
						v807 = 2 + 4 + (v806 * 22);
						v803 = 2;
					end
				end
			end
			v259 = v252.ViewportSize * (1235.5 - (1030 + 205));
			v254 = 2;
		end
		if (2 == v254) then
			v260 = v253.screen - v259;
			v261 = v260.Magnitude;
			if (v261 <= (0.8 + 0)) then
				local v809 = 0;
				while true do
					if (v809 == (0 + 0)) then
						v26 = Vector2.zero;
						return;
					end
				end
			end
			v262 = (291 - (156 + 130)) + (v258 * (40 - 22));
			v254 = 3;
		end
		if (3 == v254) then
			v263 = math.clamp(v261 / (75 - 30), 0.45, 1 - 0);
			v264 = 1 - math.exp(-(v262 * v263) * v256);
			v265 = v260 * math.clamp(v264, 0.05, 0.55 + 0);
			v266 = v265.Magnitude;
			v254 = 4;
		end
		if (v254 == (3 + 1)) then
			if (v266 > (134 - (10 + 59))) then
				v265 = v265.Unit * (19 + 46);
			end
			v26 = v26 + v265;
			v267 = v77(v26.X);
			v26 = Vector2.new(v26.X - v267, v26.Y);
			v254 = 24 - 19;
		end
	end
end
v14.Conns[#v14.Conns + 1] = v1.RenderStepped:Connect(function()
	local v269 = 1163 - (671 + 492);
	local v270;
	local v271;
	local v272;
	while true do
		if (v269 == (0 + 0)) then
			if not v14.Running then
				return;
			end
			v270 = v5.CurrentCamera;
			v269 = 1;
		end
		if (1 == v269) then
			if not v270 then
				return;
			end
			v271 = v14.Flags.ShowFOV;
			v269 = 1217 - (369 + 846);
		end
		if (v269 == (1 + 2)) then
			v272 = v76(v270);
			if not v272 then
				local v810 = 0;
				while true do
					if (v810 == (0 + 0)) then
						v26 = Vector2.zero;
						v27 = nil;
						v810 = 1946 - (1036 + 909);
					end
					if (v810 == (1 + 0)) then
						return;
					end
				end
			end
			v269 = 4;
		end
		if (2 == v269) then
			if v14.Drawings.fovFrame then
				local v811 = v14.Drawings.fovFrame;
				v811.Visible = v271;
				if v271 then
					local v881 = 0 - 0;
					while true do
						if (v881 == (203 - (11 + 192))) then
							v811.Position = UDim2.fromScale(0.5 + 0, 0.5);
							v811.Size = UDim2.fromOffset(v14.Flags.FOV * (177 - (135 + 40)), v14.Flags.FOV * (4 - 2));
							break;
						end
					end
				end
			end
			if not v40() then
				local v813 = 0 + 0;
				while true do
					if (v813 == (0 - 0)) then
						v26 = Vector2.zero;
						v27 = nil;
						v813 = 1 - 0;
					end
					if (v813 == (177 - (50 + 126))) then
						return;
					end
				end
			end
			v269 = 8 - 5;
		end
		if (v269 == (1 + 3)) then
			v27 = v272.player;
			v80(v270, v272);
			break;
		end
	end
end);
v14.Conns[#v14.Conns + 1] = v2.InputBegan:Connect(function(v273, v274)
	if v274 then
		return;
	end
	local v275 = (v273.KeyCode == v24) or ((v35 ~= nil) and (v273.UserInputType == v35));
	if (v275 and (v14.Flags.AimMode == "กดสลับ")) then
		local v513 = 1413 - (1233 + 180);
		while true do
			if (v513 == (969 - (522 + 447))) then
				v25 = not v25;
				v26 = Vector2.zero;
				v513 = 1422 - (107 + 1314);
			end
			if (v513 == (1 + 0)) then
				v27 = nil;
				break;
			end
		end
	end
end);
v14.Conns[#v14.Conns + (2 - 1)] = v0.PlayerRemoving:Connect(function(v276)
	local v277 = 0 + 0;
	local v278;
	while true do
		if (v277 == 0) then
			v278 = v14.ESP[v276];
			if v278 then
				local v815 = 0 - 0;
				while true do
					if (v815 == (3 - 2)) then
						if v278.boxFrame then
							pcall(function()
								v278.boxFrame:Destroy();
							end);
						end
						v14.ESP[v276] = nil;
						break;
					end
					if (v815 == 0) then
						pcall(function()
							v278.hl:Destroy();
						end);
						pcall(function()
							v278.bb:Destroy();
						end);
						v815 = 1911 - (716 + 1194);
					end
				end
			end
			break;
		end
	end
end);
local v82 = nil;
local function v83(v279)
	local v280 = 0 + 0;
	local v281;
	local v282;
	local v283;
	while true do
		if (1 == v280) then
			v283 = (v279 and v281) or v282;
			if v14.Drawings.fovGui then
				pcall(function()
					v14.Drawings.fovGui.Parent = v283;
				end);
			end
			v280 = 1 + 1;
		end
		if (v280 == (505 - (74 + 429))) then
			if v43 then
				pcall(function()
					v43.Parent = v283;
				end);
			end
			if v46 then
				pcall(function()
					v46.Parent = v283;
				end);
			end
			v280 = 5 - 2;
		end
		if (v280 == 3) then
			if v62 then
				pcall(function()
					v62.Parent = v283;
				end);
			end
			for v703, v704 in ipairs(v14.ManagedGuis) do
				if (v704 and v704.Parent) then
					pcall(function()
						v704.Parent = v283;
					end);
				end
			end
			break;
		end
		if (0 == v280) then
			v281 = ((type(gethui) == "function") and gethui()) or game:GetService("CoreGui");
			v282 = game:GetService("CoreGui");
			v280 = 1 + 0;
		end
	end
end
task.defer(function()
	v83(v14.Flags.Streamproof);
end);
local function v84()
	local v284 = 0;
	local v285;
	while true do
		if ((0 - 0) == v284) then
			v14.Flags.PanicState = not v14.Flags.PanicState;
			v285 = v14.Flags.PanicState;
			v284 = 1 + 0;
		end
		if (v284 == 1) then
			if v285 then
				local v816 = 0 - 0;
				while true do
					if (v816 == (4 - 2)) then
						if v14.Drawings.fovFrame then
							v14.Drawings.fovFrame.Visible = false;
						end
						for v963, v964 in pairs(v14.ESP) do
							pcall(function()
								local v999 = 433 - (279 + 154);
								while true do
									if (v999 == (778 - (454 + 324))) then
										v964.hl.Enabled = false;
										v964.bb.Enabled = false;
										v999 = 1 + 0;
									end
									if (v999 == (18 - (12 + 5))) then
										if v964.boxFrame then
											v964.boxFrame.Visible = false;
										end
										break;
									end
								end
							end);
						end
						for v965, v966 in pairs(v14.NpcESP) do
							pcall(function()
								v966.hl.Enabled = false;
								v966.bb.Enabled = false;
							end);
						end
						for v967, v968 in ipairs(v14.ManagedGuis) do
							if (v968 and v968.Parent) then
								pcall(function()
									v968.Enabled = false;
								end);
							end
						end
						break;
					end
					if (v816 == 1) then
						v14.Flags.NpcESP = false;
						v14.Flags.BossESP = false;
						v14.Flags.WalkSpeed = 9 + 7;
						v14.Flags.InfStamina = false;
						v816 = 2;
					end
					if (v816 == (0 - 0)) then
						v82 = {Aimbot=v14.Flags.Aimbot,ShowFOV=v14.Flags.ShowFOV,ESP=v14.Flags.ESP,NpcESP=v14.Flags.NpcESP,BossESP=v14.Flags.BossESP,WalkSpeed=v14.Flags.WalkSpeed,InfStamina=v14.Flags.InfStamina};
						v14.Flags.Aimbot = false;
						v14.Flags.ShowFOV = false;
						v14.Flags.ESP = false;
						v816 = 1;
					end
				end
			else
				if v82 then
					local v883 = 0;
					while true do
						if ((0 + 0) == v883) then
							for v1007, v1008 in pairs(v82) do
								v14.Flags[v1007] = v1008;
							end
							v82 = nil;
							break;
						end
					end
				end
				for v849, v850 in ipairs(v14.ManagedGuis) do
					if (v850 and v850.Parent) then
						pcall(function()
							v850.Enabled = true;
						end);
					end
				end
			end
			break;
		end
	end
end
v14.Conns[#v14.Conns + (1094 - (277 + 816))] = v2.InputBegan:Connect(function(v286, v287)
	local v288 = 0;
	while true do
		if (v288 == (0 - 0)) then
			if v287 then
				return;
			end
			if (v286.KeyCode == Enum.KeyCode.End) then
				v84();
			end
			break;
		end
	end
end);
v14.Conns[#v14.Conns + (1184 - (1058 + 125))] = v6.Idled:Connect(function()
	local v289 = 0 + 0;
	while true do
		if ((975 - (815 + 160)) == v289) then
			if (not v14.Running or not v14.Flags.AntiAFK) then
				return;
			end
			pcall(function()
				local v705 = 0;
				local v706;
				while true do
					if (v705 == 1) then
						v706:ClickButton2(Vector2.new());
						break;
					end
					if (v705 == (0 - 0)) then
						v706 = game:GetService("VirtualUser");
						v706:CaptureController();
						v705 = 2 - 1;
					end
				end
			end);
			break;
		end
	end
end);
v7[v9] = function()
	local v290 = 0 + 0;
	while true do
		if (v290 == 3) then
			for v707, v708 in ipairs(v14.ManagedGuis) do
				if (v708 and v708.Parent) then
					pcall(function()
						v708:Destroy();
					end);
				end
			end
			table.clear(v14.ManagedGuis);
			break;
		end
		if ((0 - 0) == v290) then
			v14.Running = false;
			for v709, v710 in ipairs(v14.Conns) do
				pcall(function()
					v710:Disconnect();
				end);
			end
			v290 = 1899 - (41 + 1857);
		end
		if ((1895 - (1222 + 671)) == v290) then
			if v43 then
				pcall(function()
					v43:Destroy();
				end);
			end
			if v46 then
				pcall(function()
					v46:Destroy();
				end);
			end
			v290 = 7 - 4;
		end
		if (v290 == (1 - 0)) then
			table.clear(v14.Conns);
			if v14.Drawings.fovGui then
				pcall(function()
					v14.Drawings.fovGui:Destroy();
				end);
			end
			v290 = 2;
		end
	end
end;
task.spawn(function()
	while v14.Running do
		local v412 = 0;
		while true do
			if (v412 == (1183 - (229 + 953))) then
				task.wait(1774.05 - (1111 + 663));
				break;
			end
			if ((1579 - (874 + 705)) == v412) then
				pcall(v61);
				pcall(v66);
				v412 = 1 + 0;
			end
		end
	end
end);
v14.Conns[#v14.Conns + 1 + 0] = v1.Heartbeat:Connect(function(v291)
	local v292 = 0;
	local v293;
	local v294;
	local v295;
	while true do
		if (1 == v292) then
			v293 = v6.Character;
			v294 = v293 and v293:FindFirstChildOfClass("Humanoid");
			v292 = 2;
		end
		if (v292 == (3 - 1)) then
			v295 = v293 and v293:FindFirstChild("HumanoidRootPart");
			if (v294 and v295 and (v294.MoveDirection.Magnitude > 0)) then
				local v817 = math.clamp((v14.Flags.WalkSpeed - (1 + 15)) * 0.08, 679 - (642 + 37), 1.2 + 0);
				v295.CFrame = v295.CFrame + (v294.MoveDirection * v817 * v291);
			end
			break;
		end
		if ((0 + 0) == v292) then
			if not v14.Running then
				return;
			end
			if (v14.Flags.WalkSpeed <= 16) then
				return;
			end
			v292 = 2 - 1;
		end
	end
end);
local v89 = {};
local function v90()
	local v296 = 0;
	while true do
		if (v296 == 1) then
			for v711, v712 in ipairs(getgc(false)) do
				if ((type(v712) == "function") and (not iscclosure or not iscclosure(v712))) then
					local v851 = 0;
					local v852;
					local v853;
					while true do
						if ((454 - (233 + 221)) == v851) then
							v852 = debug.getinfo and debug.getinfo(v712, "S");
							v853 = (v852 and v852.short_src) or "";
							v851 = 2 - 1;
						end
						if (v851 == (1 + 0)) then
							if (v853:find("MovementController", 1542 - (718 + 823), true) or v853:find("SoundController", 1 + 0, true)) then
								local v1010 = 805 - (266 + 539);
								local v1011;
								local v1012;
								while true do
									if ((0 - 0) == v1010) then
										v1011, v1012 = pcall(debug.getupvalues, v712);
										if (v1011 and (type(v1012) == "table")) then
											for v1113, v1114 in pairs(v1012) do
												if ((type(v1114) == "number") and (v1114 >= 0) and (v1114 <= 100) and ((v1113 == (1226 - (636 + 589))) or (v1113 == (4 - 2)))) then
													v89[#v89 + (1 - 0)] = {fn=v712,idx=v1113};
												end
											end
										end
										break;
									end
								end
							end
							break;
						end
					end
				end
			end
			break;
		end
		if (0 == v296) then
			table.clear(v89);
			if ((type(getgc) ~= "function") or (type(debug) ~= "table") or (type(debug.getupvalues) ~= "function")) then
				return;
			end
			v296 = 1 + 0;
		end
	end
end
task.spawn(function()
	while v14.Running do
		local v413 = 0 + 0;
		while true do
			if (v413 == (1015 - (657 + 358))) then
				if v14.Flags.InfStamina then
					pcall(v90);
				end
				task.wait(15 - 9);
				break;
			end
		end
	end
end);
task.spawn(function()
	while v14.Running do
		local v414 = 0 - 0;
		while true do
			if (v414 == 0) then
				if (v14.Flags.InfStamina and (type(debug) == "table") and (type(debug.setupvalue) == "function")) then
					for v884, v885 in ipairs(v89) do
						local v886, v887 = pcall(debug.getupvalue, v885.fn, v885.idx);
						if (v886 and (type(v887) == "number") and (v887 < 100)) then
							pcall(debug.setupvalue, v885.fn, v885.idx, 1287 - (1151 + 36));
						end
					end
				end
				task.wait(0.15 + 0);
				break;
			end
		end
	end
end);
local v91 = {"med","kit","bandage","heal","potion","drink","soda","water","food","bean","pain","pill","syringe","morphine","antibiotic","ยา","ผ้าพันแผล","น้ำ","อาหาร","กล่องพยาบาล"};
local function v92()
	local v297 = 0 - 0;
	local v298;
	local v299;
	while true do
		if (v297 == (1932 - (1813 + 118))) then
			if not v298 then
				return nil;
			end
			for v713, v714 in ipairs(v298:GetChildren()) do
				if v714:IsA("Tool") then
					local v854 = 0;
					local v855;
					while true do
						if (v854 == (0 + 0)) then
							v855 = v714.Name:lower();
							for v1002, v1003 in ipairs(v91) do
								if v855:find(v1003, 1218 - (841 + 376), true) then
									return v714, true;
								end
							end
							break;
						end
					end
				end
			end
			v297 = 2 - 0;
		end
		if (v297 == (1 + 1)) then
			if v299 then
				for v856, v857 in ipairs(v299:GetChildren()) do
					if v857:IsA("Tool") then
						local v949 = v857.Name:lower();
						for v970, v971 in ipairs(v91) do
							if v949:find(v971, 2 - 1, true) then
								return v857, false;
							end
						end
					end
				end
			end
			return nil;
		end
		if ((859 - (464 + 395)) == v297) then
			v298 = v6.Character;
			v299 = v6:FindFirstChildOfClass("Backpack");
			v297 = 2 - 1;
		end
	end
end
task.spawn(function()
	local v300 = 0 + 0;
	local v301;
	local v302;
	while true do
		if (v300 == (838 - (467 + 370))) then
			while v14.Running do
				local v715 = 0;
				while true do
					if (v715 == 0) then
						if v14.Flags.AutoAction then
							local v972 = 0 - 0;
							local v973;
							local v974;
							while true do
								if (v972 == 1) then
									if (v974 and (v974.Health > (0 + 0)) and (v974.MaxHealth > (0 - 0))) then
										local v1100 = 0 + 0;
										local v1101;
										while true do
											if (v1100 == (0 - 0)) then
												v1101 = (v974.Health / v974.MaxHealth) * 100;
												if ((v1101 <= v14.Flags.ActionThreshold) and ((os.clock() - v302) >= v14.Flags.HealCooldown)) then
													local v1121 = 520 - (150 + 370);
													local v1122;
													local v1123;
													while true do
														if (v1121 == 1) then
															v1122, v1123 = v92();
															if v1122 then
																local v1134 = 1282 - (74 + 1208);
																local v1135;
																while true do
																	if (v1134 == (0 - 0)) then
																		v1135 = v973:FindFirstChildOfClass("Tool");
																		if not v1123 then
																			local v1139 = 0 - 0;
																			while true do
																				if (v1139 == 0) then
																					v974:EquipTool(v1122);
																					task.wait(0.15 + 0);
																					break;
																				end
																			end
																		end
																		v1134 = 1;
																	end
																	if (v1134 == 1) then
																		if (v1122.Parent == v973) then
																			local v1140 = 390 - (14 + 376);
																			while true do
																				if (v1140 == (0 - 0)) then
																					pcall(function()
																						v1122:Activate();
																					end);
																					task.wait(0.25 + 0);
																					break;
																				end
																			end
																		end
																		if (v1135 and (v1135.Parent == v6:FindFirstChildOfClass("Backpack"))) then
																			v974:EquipTool(v1135);
																		end
																		break;
																	end
																end
															end
															break;
														end
														if (v1121 == 0) then
															v302 = os.clock();
															if (v14.Flags.AutoHealKey and (v14.Flags.AutoHealKey ~= "None")) then
																local v1136 = 0 + 0;
																local v1137;
																local v1138;
																while true do
																	if ((0 + 0) == v1136) then
																		v1137, v1138 = pcall(function()
																			return Enum.KeyCode[v14.Flags.AutoHealKey];
																		end);
																		if (v1137 and v1138) then
																			pcall(function()
																				local v1141 = 0 - 0;
																				while true do
																					if (v1141 == (0 + 0)) then
																						v301:SendKeyEvent(true, v1138, false, game);
																						task.wait(78.05 - (23 + 55));
																						v1141 = 1;
																					end
																					if (v1141 == (2 - 1)) then
																						v301:SendKeyEvent(false, v1138, false, game);
																						break;
																					end
																				end
																			end);
																		end
																		break;
																	end
																end
															end
															v1121 = 1;
														end
													end
												end
												break;
											end
										end
									end
									break;
								end
								if (v972 == 0) then
									v973 = v6.Character;
									v974 = v973 and v973:FindFirstChildOfClass("Humanoid");
									v972 = 1 + 0;
								end
							end
						end
						task.wait(0.2 + 0);
						break;
					end
				end
			end
			break;
		end
		if ((0 - 0) == v300) then
			v301 = game:GetService("VirtualInputManager");
			v302 = 0 + 0;
			v300 = 1;
		end
	end
end);
v14.NpcTargets = {};
local function v94()
	local v303 = 0;
	local v304;
	local v305;
	while true do
		if (v303 == (901 - (652 + 249))) then
			v304 = {};
			for v716, v717 in ipairs(v5:GetDescendants()) do
				if (v717:IsA("Model") and (v717 ~= v6.Character)) then
					local v858 = v717:GetAttribute("Variant");
					local v859 = v717:GetAttribute("WarZZombieId");
					local v860 = v717:GetAttribute("WarZZombiePlacement");
					local v861 = v717:GetAttribute("StatId");
					if ((v859 ~= nil) or (v860 == true) or (v858 == "SuperZombie") or (v861 == 20207)) then
						v304[#v304 + (2 - 1)] = {model=v717,boss=((v858 == "SuperZombie") or (v861 == (22075 - (708 + 1160))))};
					end
				end
			end
			v303 = 2 - 1;
		end
		if (v303 == (3 - 1)) then
			return v304;
		end
		if (v303 == 1) then
			v305 = v5:FindFirstChild("WarZBossHitProxies");
			if v305 then
				for v862, v863 in ipairs(v305:GetChildren()) do
					if v863:IsA("BasePart") then
						v304[#v304 + (28 - (10 + 17))] = {part=v863,boss=true};
					end
				end
			end
			v303 = 2;
		end
	end
end
task.spawn(function()
	while v14.Running do
		if (v14.Flags.NpcESP or v14.Flags.BossESP) then
			local v674 = 0 + 0;
			local v675;
			local v676;
			while true do
				if (v674 == 0) then
					v675, v676 = pcall(v94);
					if v675 then
						v14.NpcTargets = v676;
					end
					break;
				end
			end
		end
		task.wait(1732.5 - (1400 + 332));
	end
end);
local function v95(v306, v307, v308)
	local v309 = 0;
	local v310;
	local v311;
	local v312;
	local v313;
	local v314;
	while true do
		if (v309 == (5 - 2)) then
			warn("[ZYROX] widget " .. v307 .. " ล้มเหลว: " .. tostring(v312));
			return nil;
		end
		if (v309 == (1908 - (242 + 1666))) then
			v310 = v306 and v306[v307];
			if (type(v310) ~= "function") then
				return nil;
			end
			v309 = 1 + 0;
		end
		if (v309 == (1 + 1)) then
			v313, v314 = pcall(v310, v306, v308.Name or v308.Text or v307, v308);
			if v313 then
				return v314;
			end
			v309 = 3 + 0;
		end
		if (v309 == (941 - (850 + 90))) then
			v311, v312 = pcall(v310, v306, v308);
			if (v311 and (v312 ~= nil)) then
				return v312;
			end
			v309 = 3 - 1;
		end
	end
end
local function v96(v315, v316, ...)
	local v317 = 0;
	local v318;
	local v319;
	while true do
		if (v317 == (1390 - (360 + 1030))) then
			v318, v319 = pcall(v316, ...);
			if not v318 then
				local v819 = 0;
				while true do
					if (v819 == 0) then
						warn("[ZYROX SHOP] " .. v315 .. ": " .. tostring(v319));
						v18(v315 .. " ล้มเหลว: " .. tostring(v319));
						break;
					end
				end
			end
			v317 = 1;
		end
		if (v317 == (1 + 0)) then
			return v318;
		end
	end
end
local v97 = {};
local v98, v99, v100 = 0, 0 - 0, os.clock();
local v101;
local function v102()
	local v320, v321 = pcall(identifyexecutor);
	return (v320 and (type(v321) == "string") and v321) or "Unknown";
end
local function v103()
	local v322 = 0;
	local v323;
	local v324;
	while true do
		if (0 == v322) then
			v323, v324 = pcall(function()
				return v3.Network.ServerStatsItem["Data Ping"]:GetValue();
			end);
			return (v323 and math.floor(v324)) or 0;
		end
	end
end
local function v104()
	if not (v97.Character and v97.Server) then
		return;
	end
	local v325 = v6.Character;
	local v326 = v325 and v325:FindFirstChildOfClass("Humanoid");
	local v327 = v325 and v325:FindFirstChild("HumanoidRootPart");
	local v328;
	if (v326 and v327) then
		local v514 = 0 - 0;
		local v515;
		local v516;
		while true do
			if (v514 == (1662 - (909 + 752))) then
				v328 = {("%s: %d / %d"):format("Health / เลือด", math.floor(v326.Health), math.floor(v326.MaxHealth)),("%s: %d"):format("Speed / ความเร็ว", math.floor(v326.WalkSpeed)),("%s: %d"):format("Jump / กระโดด", math.floor(v516)),("%s: %d, %d, %d"):format("Position / ตำแหน่ง", math.floor(v515.X), math.floor(v515.Y), math.floor(v515.Z)),("%s: %s"):format("State / สถานะ", v326:GetState().Name)};
				break;
			end
			if ((0 + 0) == v514) then
				v515 = v327.Position;
				v516 = (v326.UseJumpPower and v326.JumpPower) or v326.JumpHeight;
				v514 = 1 + 0;
			end
		end
	else
		v328 = {"No character (respawning) / ไม่มีตัวละคร"};
	end
	v97.Character:SetContent(table.concat(v328, "\n"));
	v97.Server:SetContent(table.concat({("FPS: %d"):format(v99),("Ping: %d ms"):format(v103()),("%s: %d / %d"):format("Players / ผู้เล่น", #v0:GetPlayers(), v0.MaxPlayers),("%s: %s"):format("Team / ทีม", (v6.Team and v6.Team.Name) or "-")}, "\n"));
end
local function v105(v329)
	local v330 = 0;
	local v331;
	while true do
		if (v330 == (0 + 0)) then
			v331 = v329:AddLeftGroupbox(v22("Account", "บัญชี"), "star");
			v331:AddParagraph({Title=(v6.DisplayName .. " (@" .. v6.Name .. ")"),Content=table.concat({("UserId: " .. tostring(v6.UserId)),("Account age / อายุบัญชี: " .. tostring(v6.AccountAge) .. " days / วัน"),("Membership / สมาชิก: " .. v6.MembershipType.Name),("Executor / ตัวรัน: " .. v102())}, "\n")});
			v330 = 408 - (174 + 233);
		end
		if (v330 == (2 - 1)) then
			for v718, v719 in ipairs({"Expand","Open","SetOpen","SetExpanded"}) do
				if (type(v331[v719]) == "function") then
					if pcall(v331[v719], v331, true) then
						break;
					end
				end
			end
			pcall(function()
				v331.Collapsed = false;
			end);
			break;
		end
	end
end
local function v106(v332)
	local v333 = 0 + 0;
	local v334;
	while true do
		if (v333 == 0) then
			v334 = v332:AddLeftGroupbox(v22("Character", "ตัวละคร"), "star");
			v97.Character = v334:AddParagraph({Title=v22("Live", "สด"),Content="-"});
			break;
		end
	end
end
local function v107(v335)
	local v336 = v335:AddRightGroupbox(v22("Server", "เซิร์ฟเวอร์"), "eye");
	local v337 = v336:AddParagraph({Title=("Place " .. tostring(game.PlaceId)),Content=table.concat({("PlaceId: " .. tostring(game.PlaceId)),("GameId: " .. tostring(game.GameId)),("JobId: " .. (((game.JobId ~= "") and game.JobId) or "-"))}, "\n")});
	v97.Server = v336:AddParagraph({Title=v22("Live", "สด"),Content="-"});
	task.spawn(function()
		local v415, v416 = pcall(function()
			return v4:GetProductInfo(game.PlaceId);
		end);
		if (v415 and v416 and v416.Name and v337.SetTitle) then
			pcall(v337.SetTitle, v337, v416.Name);
		end
	end);
end
local function v108(v339)
	local v340 = v339:AddTab(v22("Mode", "กระสุนดูดหัว"), "star", v22("Mode & Target Settings", "ตั้งค่าโหมดและเป้าหมาย"));
	local v341 = v340:AddLeftGroupbox(v22("Target Mode", "กระสุนดูดหัว"), "star");
	local v342 = v340:AddRightGroupbox(v22("Options", "ตัวเลือกเพิ่มเติม"), "eye");
	local v343 = {"ปกติ","โหมด 1 ค่า0.3-0.5","โหมด 2 ค่า0.7-1.0"};
	v95(v341, "AddDropdown", {Name=v22("Operation Mode", "โหมดการทำงาน"),Text=v22("Operation Mode", "โหมดการทำงาน"),Options=v343,Values=v343,Default=v14.Flags.GameMode,Callback=function(v417)
		local v418 = 0;
		while true do
			if (v418 == (0 - 0)) then
				v14.Flags.GameMode = v417;
				if tostring(v417):find("โหมด 1", 1, true) then
					local v864 = 0;
					while true do
						if (v864 == (1 + 0)) then
							v14.Flags.CameraLerp = 0.4 - 0;
							break;
						end
						if (v864 == 0) then
							v14.Flags.Aimbot = true;
							v14.Flags.Smooth = 0.4;
							v864 = 1 + 0;
						end
					end
				elseif tostring(v417):find("โหมด 2", 1 + 0, true) then
					v14.Flags.Aimbot = true;
					v14.Flags.Smooth = 0.85;
					v14.Flags.CameraLerp = 722.85 - (478 + 244);
				end
				break;
			end
		end
	end});
	v95(v341, "AddToggle", {Name=v22("Players", "ผู้เล่น (Players)"),Text=v22("Players", "ผู้เล่น (Players)"),Default=v14.Flags.TargetPlayers,Callback=function(v419)
		v14.Flags.TargetPlayers = v419;
	end});
	v95(v341, "AddToggle", {Name=v22("NPC / Monsters", "มอนสเตอร์ทั่วไป"),Text=v22("NPC / Monsters", "มอนสเตอร์ทั่วไป"),Default=v14.Flags.TargetNPC,Callback=function(v421)
		v14.Flags.TargetNPC = v421;
	end});
	v95(v341, "AddToggle", {Name=v22("Bosses", "บอส (Bosses)"),Text=v22("Bosses", "บอส (Bosses)"),Default=v14.Flags.TargetBoss,Callback=function(v423)
		v14.Flags.TargetBoss = v423;
	end});
	v95(v342, "AddToggle", {Name=v22("Ignore Shield", "ข้ามส่วนที่เป็นโล่"),Text=v22("Ignore Shield", "ข้ามส่วนที่เป็นโล่"),Default=v14.Flags.IgnoreShield,Callback=function(v425)
		v14.Flags.IgnoreShield = v425;
	end});
	v95(v342, "AddToggle", {Name=v22("Team Check", "เช็กทีมเดียวกัน"),Text=v22("Team Check", "เช็กทีมเดียวกัน"),Default=v14.Flags.TeamCheck,Callback=function(v427)
		v14.Flags.TeamCheck = v427;
	end});
end
local function v109(v344)
	local v345 = v344:AddTab(v22("Aimbot", "ล็อคหัว"), "star", v22("Aim assist & FOV", "ช่วยเล็งและวง FOV"));
	local v346 = v345:AddLeftGroupbox(v22("Aim", "ตั้งค่าการล็อคเป้า"), "star");
	local v347 = v345:AddRightGroupbox(v22("Accuracy", "ความแม่นยำ"), "eye");
	v95(v346, "AddToggle", {Name=v22("Enable Aimbot", "เปิดใช้งานล็อคหัว"),Text=v22("Enable Aimbot", "เปิดใช้งานล็อคหัว"),Description="เล็งเป้าอัตโนมัติเข้าไปที่จุดที่เลือก",Desc="เล็งเป้าอัตโนมัติเข้าไปที่จุดที่เลือก",Default=false,Callback=function(v429)
		v14.Flags.Aimbot = v429;
	end});
	v95(v346, "AddDropdown", {Name=v22("Mode", "โหมดการทำงาน"),Text=v22("Mode", "โหมดการทำงาน"),Description="กดค้าง = ต้องกดปุ่มค้างไว้ / กดสลับ = กดครั้งเดียวเปิด-ปิด",Desc="กดค้าง = ต้องกดปุ่มค้างไว้ / กดสลับ = กดครั้งเดียวเปิด-ปิด",Options={"กดค้าง","กดสลับ"},Values={"กดค้าง","กดสลับ"},Default="กดค้าง",Callback=function(v431)
		local v432 = 0;
		while true do
			if (v432 == (1 + 0)) then
				v26 = Vector2.zero;
				break;
			end
			if (v432 == (0 - 0)) then
				v14.Flags.AimMode = v431;
				v25 = false;
				v432 = 1557 - (655 + 901);
			end
		end
	end});
	v95(v346, "AddDropdown", {Name=v22("Aim Button", "ปุ่มที่ใช้ล็อค"),Text=v22("Aim Button", "ปุ่มที่ใช้ล็อค"),Description="คลิกซ้าย / คลิกขวา / ปุ่มกลาง / ปุ่มข้างเมาส์",Desc="คลิกซ้าย / คลิกขวา / ปุ่มกลาง / ปุ่มข้างเมาส์",Options=v33,Values=v33,Default="คลิกขวา",Callback=function(v433)
		v14.Flags.Button = v433;
		v36();
		v25 = false;
		v26 = Vector2.zero;
	end});
	v95(v346, "AddKeybind", {Name=v22("Backup Key", "ปุ่มสำรอง (คีย์บอร์ด)"),Text=v22("Backup Key", "ปุ่มสำรอง (คีย์บอร์ด)"),Description="ใช้ได้ตลอดเวลาแม้เลือกปุ่มเมาส์",Desc="ใช้ได้ตลอดเวลาแม้เลือกปุ่มเมาส์",Default=Enum.KeyCode.E,Callback=function(v436)
		if ((typeof(v436) == "EnumItem") and (v436.EnumType == Enum.KeyCode)) then
			v24 = v436;
		elseif ((typeof(v436) == "string") and Enum.KeyCode[v436]) then
			v24 = Enum.KeyCode[v436];
		end
		v25 = false;
	end});
	v95(v346, "AddToggle", {Name=v22("Show FOV Circle", "แสดงวง FOV"),Text=v22("Show FOV Circle", "แสดงวง FOV"),Description="เปิด-ปิดการแสดงวง FOV อิสระ",Desc="เปิด-ปิดการแสดงวง FOV อิสระ",Default=true,Callback=function(v437)
		v14.Flags.ShowFOV = v437;
	end});
	v95(v347, "AddSlider", {Name=v22("FOV Radius", "รัศมีวง FOV"),Text=v22("FOV Radius", "รัศมีวง FOV"),Min=20,Max=400,Step=(1 + 4),Rounding=(0 + 0),Default=(109 + 51),Suffix=" px",Callback=function(v439)
		v14.Flags.FOV = v439;
	end});
	v95(v347, "AddSlider", {Name=v22("Aim Speed", "ความเร็วเล็ง"),Text=v22("Aim Speed", "ความเร็วเล็ง"),Description="ยิ่งสูงยิ่งเร็ว แต่ถ้าสูงเกินจะแกว่ง",Desc="ยิ่งสูงยิ่งเร็ว แต่ถ้าสูงเกินจะแกว่ง",Min=0.1,Max=1,Step=(0.05 - 0),Rounding=(1447 - (695 + 750)),Default=0.85,Callback=function(v441)
		v14.Flags.Smooth = v441;
	end});
	v95(v347, "AddSlider", {Name=v22("Max Distance", "ระยะเล็งสูงสุด"),Text=v22("Max Distance", "ระยะเล็งสูงสุด"),Min=(170 - 120),Max=(2314 - 814),Step=(100 - 75),Rounding=(351 - (285 + 66)),Default=600,Suffix=" studs",Callback=function(v443)
		v14.Flags.MaxDist = v443;
	end});
	v95(v347, "AddDropdown", {Name=v22("Target Part", "จุดเล็ง"),Text=v22("Target Part", "จุดเล็ง"),Description="หัว = แม่นที่สุด (เล็งกลางหัว)",Desc="หัว = แม่นที่สุด (เล็งกลางหัว)",Options={"หัว","คอ","อก"},Values={"หัว","คอ","อก"},Default="หัว",Callback=function(v445)
		v14.Flags.Part = v445;
	end});
	v95(v347, "AddSlider", {Name=v22("Height Offset", "ปรับความสูงจุดเล็ง"),Text=v22("Height Offset", "ปรับความสูงจุดเล็ง"),Description="ค่าบวก = เล็งสูงขึ้น / ค่าลบ = เล็งต่ำลง",Desc="ค่าบวก = เล็งสูงขึ้น / ค่าลบ = เล็งต่ำลง",Min=-1,Max=(1 + 1),Step=(299.05 - (176 + 123)),Rounding=2,Default=(0 + 0),Callback=function(v447)
		v14.Flags.HeightOffset = v447;
	end});
	v95(v347, "AddToggle", {Name=v22("Wall Check", "เช็คกำแพง"),Text=v22("Wall Check", "เช็คกำแพง"),Description="ไม่เล็งทะลุกำแพง",Desc="ไม่เล็งทะลุกำแพง",Default=true,Callback=function(v449)
		v14.Flags.WallCheck = v449;
	end});
	v95(v347, "AddToggle", {Name=v22("Prediction", "คำนวณล่วงหน้า"),Text=v22("Prediction", "คำนวณล่วงหน้า"),Description="นำเป้าตามความเร็วของเป้าหมาย",Desc="นำเป้าตามความเร็วของเป้าหมาย",Default=true,Callback=function(v451)
		v14.Flags.Prediction = v451;
	end});
	v95(v347, "AddSlider", {Name=v22("Bullet Speed", "ความเร็วกระสุน"),Text=v22("Bullet Speed", "ความเร็วกระสุน"),Min=(73 + 27),Max=3000,Step=(319 - (239 + 30)),Rounding=(0 + 0),Default=(866 + 34),Callback=function(v453)
		v14.Flags.BulletSpeed = v453;
	end});
	v95(v347, "AddToggle", {Name=v22("Sticky Target", "ล็อคเป้าเดิม"),Text=v22("Sticky Target", "ล็อคเป้าเดิม"),Description="ไม่สลับไปเป้าอื่นระหว่างเล็ง",Desc="ไม่สลับไปเป้าอื่นระหว่างเล็ง",Default=true,Callback=function(v455)
		v14.Flags.Sticky = v455;
	end});
	v95(v346, "AddToggle", {Name=v22("Mobile Mode", "โหมดมือถือ (หมุนกล้อง)"),Text=v22("Mobile Mode", "โหมดมือถือ (หมุนกล้อง)"),Default=v14.Flags.MobileMode,Callback=function(v457)
		v14.Flags.MobileMode = v457;
	end});
	v95(v346, "AddDropdown", {Name=v22("Mobile Trigger", "รูปแบบการทำงานมือถือ"),Text=v22("Mobile Trigger", "รูปแบบการทำงานมือถือ"),Options={"แตะหน้าจอค้าง","เปิดตลอดเวลา","กดซูมเพื่อล็อค"},Values={"แตะหน้าจอค้าง","เปิดตลอดเวลา","กดซูมเพื่อล็อค"},Default=v14.Flags.MobileTrigger,Callback=function(v459)
		v14.Flags.MobileTrigger = v459;
	end});
	v95(v347, "AddSlider", {Name=v22("Camera Smoothness", "ความนุ่มนวลกล้อง (มือถือ)"),Text=v22("Camera Smoothness", "ความนุ่มนวลกล้อง (มือถือ)"),Min=(0.05 + 0),Max=(1 + 0),Step=(0.05 + 0),Rounding=(5 - 3),Default=v14.Flags.CameraLerp,Callback=function(v461)
		v14.Flags.CameraLerp = v461;
	end});
end
local function v110(v348)
	local v349 = 1375 - (1140 + 235);
	local v350;
	local v351;
	local v352;
	local v353;
	while true do
		if (v349 == (2 + 0)) then
			v95(v351, "AddSlider", {Name=v22("Max ESP Distance", "ระยะ ESP สูงสุด"),Text=v22("Max ESP Distance", "ระยะ ESP สูงสุด"),Min=(92 + 8),Max=2000,Step=(13 + 37),Rounding=(52 - (33 + 19)),Default=800,Suffix=" studs",Callback=function(v724)
				v14.Flags.ESPMaxDist = v724;
			end});
			v95(v352, "AddParagraph", {Title=v22("ESP", "ESP"),Content="แสดงชื่อ ระยะทาง หลอดเลือด และกล่องรอบตัวผู้เล่นที่ยังมีชีวิต\nESP shows name, distance, health bar and box for alive players."});
			v353 = v350:AddRightGroupbox(v22("2D Radar", "เรด้ารอบตัว (2D Radar)"), "eye");
			v95(v353, "AddToggle", {Name=v22("Enable Radar", "เปิดเรด้ารอบตัว"),Text=v22("Enable Radar", "เปิดเรด้ารอบตัว"),Default=v14.Flags.Radar,Callback=function(v726)
				v14.Flags.Radar = v726;
			end});
			v349 = 2 + 1;
		end
		if (v349 == (0 - 0)) then
			v350 = v348:AddTab(v22("ESP", "ESP"), "eye", v22("Player ESP", "มองเห็นผู้เล่น"));
			v351 = v350:AddLeftGroupbox(v22("Players", "มองเห็นผู้เล่น"), "eye");
			v352 = v350:AddRightGroupbox(v22("Info", "ข้อมูล"), "star");
			v95(v351, "AddToggle", {Name=v22("Enable ESP", "เปิด ESP ผู้เล่น"),Text=v22("Enable ESP", "เปิด ESP ผู้เล่น"),Default=true,Callback=function(v728)
				v14.Flags.ESP = v728;
			end});
			v349 = 1;
		end
		if (v349 == 3) then
			v95(v353, "AddToggle", {Name=v22("Show Players on Radar", "แสดงผู้เล่นบนเรดาร์ (สีแดง)"),Text=v22("Show Players on Radar", "แสดงผู้เล่นบนเรดาร์ (สีแดง)"),Default=v14.Flags.RadarPlayers,Callback=function(v730)
				v14.Flags.RadarPlayers = v730;
			end});
			v95(v353, "AddToggle", {Name=v22("Show NPC / Boss on Radar", "แสดงซอมบี้ & บอส (เขียว/ทอง)"),Text=v22("Show NPC / Boss on Radar", "แสดงซอมบี้ & บอส (เขียว/ทอง)"),Default=v14.Flags.RadarNpc,Callback=function(v732)
				v14.Flags.RadarNpc = v732;
			end});
			v95(v353, "AddSlider", {Name=v22("Radar Range", "ระยะสแกนเรดาร์ (ม.)"),Text=v22("Radar Range", "ระยะสแกนเรดาร์ (ม.)"),Min=100,Max=1000,Step=(23 + 27),Rounding=(0 - 0),Default=v14.Flags.RadarRange,Callback=function(v734)
				v14.Flags.RadarRange = v734;
			end});
			v95(v353, "AddSlider", {Name=v22("Radar Size", "ขนาดวงเรดาร์บนจอ"),Text=v22("Radar Size", "ขนาดวงเรดาร์บนจอ"),Min=100,Max=(244 + 16),Step=10,Rounding=0,Default=v14.Flags.RadarSize,Callback=function(v736)
				v14.Flags.RadarSize = v736;
			end});
			break;
		end
		if (v349 == 1) then
			v95(v351, "AddToggle", {Name=v22("Box", "กล่องรอบตัว"),Text=v22("Box", "กล่องรอบตัว"),Default=true,Callback=function(v738)
				v14.Flags.ESPBox = v738;
			end});
			v95(v351, "AddToggle", {Name=v22("Name", "ชื่อผู้เล่น"),Text=v22("Name", "ชื่อผู้เล่น"),Default=true,Callback=function(v740)
				v14.Flags.ESPName = v740;
			end});
			v95(v351, "AddToggle", {Name=v22("Health", "หลอดเลือด"),Text=v22("Health", "หลอดเลือด"),Default=true,Callback=function(v742)
				v14.Flags.ESPHealth = v742;
			end});
			v95(v351, "AddToggle", {Name=v22("Distance", "ระยะทาง"),Text=v22("Distance", "ระยะทาง"),Default=true,Callback=function(v744)
				v14.Flags.ESPDist = v744;
			end});
			v349 = 691 - (586 + 103);
		end
	end
end
local function v111(v354)
	local v355 = 0;
	local v356;
	local v357;
	local v358;
	while true do
		if (v355 == (0 + 0)) then
			v356 = v354:AddTab(v22("NPC & Boss", "มอนสเตอร์ & บอส"), "eye", v22("NPC & Boss Detection", "ตรวจจับมอนสเตอร์และบอส"));
			v357 = v356:AddLeftGroupbox(v22("Detection", "การตรวจจับ"), "eye");
			v355 = 2 - 1;
		end
		if ((1492 - (1309 + 179)) == v355) then
			v95(v358, "AddSlider", {Name=v22("NPC / Boss ESP Distance", "ระยะมองซอมบี้ / บอส (ม.)"),Text=v22("NPC / Boss ESP Distance", "ระยะมองซอมบี้ / บอส (ม.)"),Min=50,Max=2000,Step=(90 - 40),Rounding=(0 + 0),Default=v14.Flags.NpcMaxDist,Callback=function(v746)
				v14.Flags.NpcMaxDist = v746;
			end});
			break;
		end
		if (1 == v355) then
			v358 = v356:AddRightGroupbox(v22("Display", "การแสดงผล"), "star");
			v95(v357, "AddToggle", {Name=v22("NPC / Zombie", "ตรวจจับซอมบี้ / มอนสเตอร์"),Text=v22("NPC / Zombie", "ตรวจจับซอมบี้ / มอนสเตอร์"),Default=false,Callback=function(v748)
				v14.Flags.NpcESP = v748;
			end});
			v355 = 5 - 3;
		end
		if (v355 == (2 + 0)) then
			v95(v357, "AddToggle", {Name=v22("Boss", "ตรวจจับบอส"),Text=v22("Boss", "ตรวจจับบอส"),Default=false,Callback=function(v750)
				v14.Flags.BossESP = v750;
			end});
			v95(v358, "AddToggle", {Name=v22("Show HP", "แสดงหลอดเลือด"),Text=v22("Show HP", "แสดงหลอดเลือด"),Default=false,Callback=function(v752)
				v14.Flags.NpcShowHP = v752;
			end});
			v355 = 5 - 2;
		end
		if (v355 == 3) then
			v95(v358, "AddToggle", {Name=v22("Show Distance", "แสดงระยะทาง"),Text=v22("Show Distance", "แสดงระยะทาง"),Default=false,Callback=function(v754)
				v14.Flags.NpcShowDist = v754;
			end});
			v95(v358, "AddToggle", {Name=v22("Show Name", "แสดงชื่อ"),Text=v22("Show Name", "แสดงชื่อ"),Default=false,Callback=function(v756)
				v14.Flags.NpcShowName = v756;
			end});
			v355 = 4;
		end
	end
end
local function v112(v359)
	local v360 = v359:AddTab(v22("Move & Auto", "ฟังชั่นเพิ่มเติม"), "star", v22("Speed & Auto Trigger", "ความเร็วและระบบอัตโนมัติ"));
	local v361 = v360:AddLeftGroupbox(v22("Movement", "ฟังชั่นเพิ่มเติม"), "star");
	local v362 = v360:AddRightGroupbox(v22("Auto Action", "ระบบอัตโนมัติ"), "eye");
	v95(v361, "AddSlider", {Name=v22("WalkSpeed [Risky]", "ความเร็วเดิน [เสี่ยงแบน]"),Text=v22("WalkSpeed [Risky]", "ความเร็วเดิน [เสี่ยงแบน]"),Description="ค่าเกิน 22 อาจถูกระบบเช็กพิกัดของเซิร์ฟเวอร์แบน",Desc="ค่าเกิน 22 อาจถูกระบบเช็กพิกัดของเซิร์ฟเวอร์แบน",Min=(31 - 15),Max=(641 - (295 + 314)),Step=1,Rounding=0,Default=(39 - 23),Callback=function(v463)
		v14.Flags.WalkSpeed = v463;
	end});
	v95(v361, "AddToggle", {Name=v22("Infinite Stamina [Risky]", "วิ่งได้ไม่จำกัด [เสี่ยงแบน]"),Text=v22("Infinite Stamina [Risky]", "วิ่งได้ไม่จำกัด [เสี่ยงแบน]"),Description="เจาะค่า Stamina ในหน่วยความจำ (มีความเสี่ยงถูกตรวจจับ)",Desc="เจาะค่า Stamina ในหน่วยความจำ (มีความเสี่ยงถูกตรวจจับ)",Default=v14.Flags.InfStamina,Callback=function(v465)
		v14.Flags.InfStamina = v465;
	end});
	v95(v361, "AddToggle", {Name=v22("Streamproof (Hide UI on OBS)", "โหมดซ่อนหน้าจอ (Streamproof)"),Text=v22("Streamproof (Hide UI on OBS)", "โหมดซ่อนหน้าจอ (Streamproof)"),Default=v14.Flags.Streamproof,Callback=function(v467)
		local v468 = 1962 - (1300 + 662);
		while true do
			if (v468 == (0 - 0)) then
				v14.Flags.Streamproof = v467;
				v83(v467);
				break;
			end
		end
	end});
	v95(v361, "AddToggle", {Name=v22("Anti-AFK Protection", "กันหลุดเวลาไม่อยู่หน้าจอ (Anti-AFK)"),Text=v22("Anti-AFK Protection", "กันหลุดเวลาไม่อยู่หน้าจอ (Anti-AFK)"),Default=v14.Flags.AntiAFK,Callback=function(v469)
		v14.Flags.AntiAFK = v469;
	end});
	v95(v361, "AddButton", {Name=v22("Panic Hide [End Key]", "ซ่อนทุกอย่างฉุกเฉิน (ปุ่ม End)"),Text=v22("Panic Hide [End Key]", "ซ่อนทุกอย่างฉุกเฉิน (ปุ่ม End)"),Callback=function()
		v84();
	end});
	v95(v361, "AddToggle", {Name=v22("Anti-Detect & Anti-Kick", "ระบบป้องกันการตรวจจับ / กันเตะ"),Text=v22("Anti-Detect & Anti-Kick", "ระบบป้องกันการตรวจจับ / กันเตะ"),Description="ปลอมค่า WalkSpeed, กันคำสั่ง Kick ฝั่ง Client และปิด Error Log",Desc="ปลอมค่า WalkSpeed, กันคำสั่ง Kick ฝั่ง Client และปิด Error Log",Default=v14.Flags.AntiDetect,Callback=function(v471)
		v14.Flags.AntiDetect = v471;
	end});
	v95(v361, "AddButton", {Name=v22("Unload Script", "ปิดและล้างสคริปต์ออกจากเกม"),Text=v22("Unload Script", "ปิดและล้างสคริปต์ออกจากเกม"),Callback=function()
		if (type(v7[v9]) == "function") then
			pcall(v7[v9]);
		end
	end});
	v95(v362, "AddToggle", {Name=v22("Enable Auto", "เปิดระบบอัตโนมัติ"),Text=v22("Enable Auto", "เปิดระบบอัตโนมัติ"),Default=false,Callback=function(v473)
		v14.Flags.AutoAction = v473;
	end});
	v95(v362, "AddSlider", {Name=v22("HP Threshold", "ทำงานเมื่อเลือดต่ำกว่า"),Text=v22("HP Threshold", "ทำงานเมื่อเลือดต่ำกว่า"),Min=(1765 - (1178 + 577)),Max=(50 + 45),Step=5,Rounding=(0 - 0),Default=(1435 - (851 + 554)),Suffix="%",Callback=function(v475)
		v14.Flags.ActionThreshold = v475;
	end});
	v95(v362, "AddDropdown", {Name=v22("Heal Keybind", "ปุ่มลัดกดยา (ถ้ามี)"),Text=v22("Heal Keybind", "ปุ่มลัดกดยา (ถ้ามี)"),Options={"None","One","Two","Three","Four","Five","H","X","Z"},Values={"None","One","Two","Three","Four","Five","H","X","Z"},Default="None",Callback=function(v477)
		v14.Flags.AutoHealKey = v477;
	end});
	local v363 = v360:AddRightGroupbox(v22("No Recoil / No Spread", "ลดแรงดีด & ลดกระสุนกระจาย"), "star");
	v95(v363, "AddToggle", {Name=v22("No Recoil (WarZ)", "ลดแรงดีดปืน (No Recoil)"),Text=v22("No Recoil (WarZ)", "ลดแรงดีดปืน (No Recoil)"),Description="ตัดแรงดีด WarZRecoilKick ที่กล้องรับ",Desc="ตัดแรงดีด WarZRecoilKick ที่กล้องรับ",Default=v14.Flags.NoRecoil,Callback=function(v479)
		v14.Flags.NoRecoil = v479;
	end});
	v95(v363, "AddSlider", {Name=v22("Recoil Scale", "ตัวคูณแรงดีด (0 = นิ่งสนิท)"),Text=v22("Recoil Scale", "ตัวคูณแรงดีด (0 = นิ่งสนิท)"),Min=(0 - 0),Max=(359 - (237 + 121)),Step=(897.05 - (525 + 372)),Rounding=(3 - 1),Default=v14.Flags.RecoilScale,Callback=function(v481)
		v14.Flags.RecoilScale = v481;
	end});
	v95(v363, "AddToggle", {Name=v22("No Spread (Ballistics)", "ลดกระสุนกระจาย (No Spread)"),Text=v22("No Spread (Ballistics)", "ลดกระสุนกระจาย (No Spread)"),Description="ล็อคกลุ่มกระสุนไม่ให้บาน",Desc="ล็อคกลุ่มกระสุนไม่ให้บาน",Default=v14.Flags.NoSpread,Callback=function(v483)
		v14.Flags.NoSpread = v483;
	end});
	v95(v363, "AddSlider", {Name=v22("Spread Scale", "ตัวคูณการกระจาย (0 = ยิงตรงจุด)"),Text=v22("Spread Scale", "ตัวคูณการกระจาย (0 = ยิงตรงจุด)"),Min=(0 - 0),Max=1,Step=(142.05 - (96 + 46)),Rounding=(779 - (643 + 134)),Default=v14.Flags.SpreadScale,Callback=function(v485)
		v14.Flags.SpreadScale = v485;
	end});
	v95(v363, "AddToggle", {Name=v22("Deep ItemCatalog Patch", "แก้ค่าปืนใน ItemCatalog (ลึก)"),Text=v22("Deep ItemCatalog Patch", "แก้ค่าปืนใน ItemCatalog (ลึก)"),Description="ปรับค่า recoil/spread ในคลังไอเทมเป็น 0",Desc="ปรับค่า recoil/spread ในคลังไอเทมเป็น 0",Default=v14.Flags.CatalogPatch,Callback=function(v487)
		pcall(v72, v487);
	end});
	v95(v363, "AddButton", {Name=v22("Reset Recoil / Spread Scale", "รีเซ็ตตัวคูณเป็น 0"),Text=v22("Reset Recoil / Spread Scale", "รีเซ็ตตัวคูณเป็น 0"),Callback=function()
		local v488 = 0 + 0;
		while true do
			if (v488 == (0 - 0)) then
				v14.Flags.RecoilScale = 0;
				v14.Flags.SpreadScale = 0;
				v488 = 1;
			end
			if (v488 == (3 - 2)) then
				v18("รีเซ็ตค่า Recoil / Spread เป็น 0 แล้ว");
				break;
			end
		end
	end});
end
local function v113()
	local v364 = 0 + 0;
	local v365;
	local v366;
	while true do
		if (v364 == 0) then
			v365 = v21.Window;
			v365:AddTabSection(v22("Main", "หลัก"));
			v366 = v365:AddTab(v22("Home", "หน้าหลัก"), "mushroom", v22("Account & character", "บัญชีและตัวละคร"));
			v364 = 1 - 0;
		end
		if (v364 == 4) then
			v365:AddTabSection(v22("Other", "อื่นๆ"));
			v96("Settings", v365.AddSettingsTab, v365);
			v96("Refresh", v104);
			v364 = 5;
		end
		if (v364 == (10 - 5)) then
			v96("Refresh timer", function()
				v21:Every(v15.InfoInterval, v104);
			end);
			break;
		end
		if (2 == v364) then
			v365:AddTabSection(v22("Cheats", "ฟังก์ชัน"));
			v96("Aimbot", v109, v365);
			v96("Mode", v108, v365);
			v364 = 3;
		end
		if (v364 == 3) then
			v96("MoveAuto", v112, v365);
			v96("ESP", v110, v365);
			v96("Npc", v111, v365);
			v364 = 723 - (316 + 403);
		end
		if (v364 == 1) then
			v96("Account", v105, v366);
			v96("Character", v106, v366);
			v96("Server", v107, v366);
			v364 = 2 + 0;
		end
	end
end
local v114 = {};
for v367, v368 in ipairs(v20()) do
	for v489, v490 in ipairs(v368:GetChildren()) do
		v114[v490] = true;
	end
end
v21:CreateWindow({Title=v15.HubName,SubTitle=v15.SubTitle,MenuKey=v15.MenuKey,ConfigFolder=v15.SaveFolder,Language="Auto",Theme="Overworld",Intro=false,OnUnlocked=v113});
local function v115(v369, v370)
	local v371 = workspace.CurrentCamera;
	local v372 = (v371 and v371.ViewportSize) or Vector2.new(5278 - 3358, 391 + 689);
	local v373, v374 = nil, 0 - 0;
	for v492, v493 in ipairs(v369:GetDescendants()) do
		if v493:IsA("Frame") then
			local v679 = 0 + 0;
			local v680;
			while true do
				if ((0 + 0) == v679) then
					v680 = v493.AbsoluteSize;
					if ((v680.X < (v372.X * (0.95 - 0))) and ((v680.X * v680.Y) > v374)) then
						v373, v374 = v493, v680.X * v680.Y;
					end
					break;
				end
			end
		end
	end
	if not v373 then
		return false;
	end
	local v375, v376 = v373.AbsolutePosition, v373.AbsoluteSize;
	local v377 = false;
	for v494, v495 in ipairs(v369:GetDescendants()) do
		if ((v495:IsA("ImageLabel") or v495:IsA("ImageButton")) and (v495.Image ~= "")) then
			local v681 = 0;
			local v682;
			local v683;
			local v684;
			local v685;
			local v686;
			while true do
				if (v681 == (9 - 7)) then
					if (v684 and v685 and v686) then
						local v956 = 0;
						while true do
							if (v956 == (1 - 0)) then
								v495.BackgroundTransparency = 1 + 0;
								v495.Visible = true;
								v956 = 3 - 1;
							end
							if (v956 == (1 + 1)) then
								v377 = true;
								break;
							end
							if (v956 == 0) then
								v495.Image = v370;
								v495.ScaleType = Enum.ScaleType.Fit;
								v956 = 1;
							end
						end
					end
					break;
				end
				if (1 == v681) then
					v685 = (v682.X - v375.X) <= (v376.X * (0.25 - 0));
					v686 = (v683.X >= (33 - (12 + 5))) and (v683.X <= 120) and (v683.Y >= (62 - 46)) and (v683.Y <= 120);
					v681 = 3 - 1;
				end
				if (v681 == 0) then
					v682, v683 = v495.AbsolutePosition, v495.AbsoluteSize;
					v684 = (v682.Y >= (v375.Y - 20)) and ((v682.Y - v375.Y) <= (v376.Y * (0.22 - 0)));
					v681 = 2 - 1;
				end
			end
		end
	end
	return v377;
end
local v116, v117 = {}, false;
task.spawn(function()
	local v378 = v17();
	for v496 = 1 + 0, 2033 - (1656 + 317) do
		local v497 = 0 + 0;
		while true do
			if ((0 + 0) == v497) then
				for v822, v823 in ipairs(v20()) do
					for v868, v869 in ipairs(v823:GetChildren()) do
						if (not v114[v869] and v869:IsA("ScreenGui") and not v116[v869]) then
							local v957 = 0 - 0;
							local v958;
							while true do
								if (v957 == 0) then
									v116[v869] = true;
									v869.Name = v8("PlayerList_");
									v957 = 4 - 3;
								end
								if (v957 == (355 - (5 + 349))) then
									table.insert(v14.ManagedGuis, v869);
									v958 = Instance.new("UIScale");
									v957 = 9 - 7;
								end
								if (v957 == (1273 - (266 + 1005))) then
									v958.Name = v8("UIScale_");
									v958.Scale = v15.UiScale;
									v957 = 3;
								end
								if (v957 == 3) then
									v958.Parent = v869;
									break;
								end
							end
						end
					end
				end
				if (v378 and not v117) then
					for v888 in pairs(v116) do
						if (v888.Parent and v115(v888, v378)) then
							v117 = true;
							break;
						end
					end
				end
				v497 = 1 + 0;
			end
			if (v497 == (3 - 2)) then
				task.wait(0.5 - 0);
				break;
			end
		end
	end
end);
v101 = v1.Heartbeat:Connect(function()
	v98 += 1
	local v379 = os.clock();
	if ((v379 - v100) >= (1697 - (561 + 1135))) then
		local v517 = 0;
		while true do
			if (v517 == (0 - 0)) then
				v99 = math.floor((v98 / (v379 - v100)) + (0.5 - 0));
				v98, v100 = 1066 - (507 + 559), v379;
				break;
			end
		end
	end
end);
local function v118()
	local v380 = 0;
	while true do
		if (v380 == (4 - 2)) then
			pcall(function()
				v43:Destroy();
			end);
			pcall(function()
				v46:Destroy();
			end);
			if v7[v10] then
				pcall(v7[v10]);
			end
			for v761, v762 in ipairs(v14.ManagedGuis) do
				if (v762 and v762.Parent) then
					pcall(function()
						v762:Destroy();
					end);
				end
			end
			v380 = 9 - 6;
		end
		if ((391 - (212 + 176)) == v380) then
			table.clear(v14.ManagedGuis);
			if v67 then
				pcall(function()
					local v870 = 905 - (250 + 655);
					while true do
						if (v870 == (2 - 1)) then
							if v70 then
								v67.getSpread = v70;
							end
							break;
						end
						if ((0 - 0) == v870) then
							if v68 then
								v67.spread = v68;
							end
							if v69 then
								v67.rotateSpread = v69;
							end
							v870 = 1;
						end
					end
				end);
			end
			pcall(v72, false);
			if v62 then
				pcall(function()
					v62:Destroy();
				end);
			end
			v380 = 5 - 1;
		end
		if (v380 == 4) then
			table.clear(v64);
			for v763, v764 in pairs(v14.Drawings) do
				pcall(function()
					v764:Remove();
				end);
				pcall(function()
					v764:Destroy();
				end);
			end
			v14.Drawings = {};
			if ((type(isfile) == "function") and (type(delfile) == "function") and isfile(v13)) then
				pcall(delfile, v13);
			end
			break;
		end
		if (v380 == (1956 - (1869 + 87))) then
			v14.Running = false;
			pcall(function()
				local v765 = v6.Character and v6.Character:FindFirstChildOfClass("Humanoid");
				if v765 then
					v765.WalkSpeed = 55 - 39;
				end
			end);
			if (v7[v9] == v118) then
				v7[v9] = nil;
			end
			if v101 then
				local v825 = 0;
				while true do
					if (v825 == 0) then
						v101:Disconnect();
						v101 = nil;
						break;
					end
				end
			end
			v380 = 1;
		end
		if ((1902 - (484 + 1417)) == v380) then
			for v766, v767 in ipairs(v14.Conns) do
				pcall(function()
					v767:Disconnect();
				end);
			end
			v14.Conns = {};
			for v768, v769 in pairs(v14.ESP) do
				local v770 = 0 - 0;
				while true do
					if (v770 == (0 - 0)) then
						pcall(function()
							v769.hl:Destroy();
						end);
						pcall(function()
							v769.bb:Destroy();
						end);
						v770 = 774 - (48 + 725);
					end
					if (v770 == 1) then
						if v769.boxFrame then
							pcall(function()
								v769.boxFrame:Destroy();
							end);
						end
						if v769.lines then
							for v1004, v1005 in ipairs(v769.lines) do
								pcall(function()
									v1005:Remove();
								end);
							end
						end
						break;
					end
				end
			end
			v14.ESP = {};
			v380 = 2;
		end
	end
end
v21:OnUnload(v118);
v7[v9] = function()
	if (v21 and not v21.Unloaded) then
		v21:Unload();
	else
		v118();
	end
end;