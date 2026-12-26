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
local function v8(v110)
	local v111 = Random.new((os.clock() * (293605 - 193605)) + math.random(1 + 0, 996545 + 3454));
	local v112 = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
	local v113 = table.create(12 + 0);
	for v484 = 1, 12 do
		local v485 = 0 + 0;
		local v486;
		while true do
			if (v485 == (126 - (116 + 10))) then
				v486 = v111:NextInteger(1 + 0, #v112);
				v113[v484] = v112:sub(v486, v486);
				break;
			end
		end
	end
	return (v110 or "CorePackages_") .. table.concat(v113);
end
local v9 = "_rbx_ui_slot_" .. tostring(game.PlaceId);
local v10 = "_rbx_esp_slot_" .. tostring(game.PlaceId);
if (type(v7[v9]) == "function") then
	pcall(v7[v9]);
end
local function v11(v114)
	local v115 = table.create(#v114);
	for v487 = 739 - (542 + 196), #v114 do
		v115[v487] = string.char(v114[v487] - 5);
	end
	return table.concat(v115);
end
local v12 = v8("Cache_");
local v13 = v8("tex_") .. ".dat";
local v14 = {Running=true,Flags={},Conns={},ESP={},NpcESP={},Drawings={},ManagedGuis={}};
pcall(function()
	local v116 = checkcaller or function()
		return false;
	end;
	pcall(function()
		local v489 = game:GetService("ScriptContext");
		if (type(getconnections) == "function") then
			for v751, v752 in ipairs(getconnections(v489.Error)) do
				pcall(function()
					v752:Disable();
				end);
			end
		end
	end);
	if ((type(hookmetamethod) == "function") and (type(getnamecallmethod) == "function")) then
		local v657 = 0 - 0;
		local v658;
		local v659;
		while true do
			if (v657 == 1) then
				v659 = hookmetamethod(game, "__namecall", function(v838, ...)
					local v839 = 0;
					local v840;
					while true do
						if (v839 == (1 + 0)) then
							if ((v840 == "SetAttribute") and not v116() and v14 and v14.Flags and v14.Flags.NoRecoil) then
								local v1010 = 0 + 0;
								local v1011;
								while true do
									if (v1010 == 0) then
										v1011 = table.pack(...);
										if ((v1011.n >= (1 + 1)) and (type(v1011[1]) == "string")) then
											local v1076 = v1011[2 - 1]:lower();
											if (v1076:find("recoil", 2 - 1, true) or v1076:find("kick", 1552 - (1126 + 425), true)) then
												local v1108 = v1011[407 - (118 + 287)];
												local v1109 = v14.Flags.RecoilScale or 0;
												if ((typeof(v1108) == "Vector2") or (typeof(v1108) == "Vector3") or (type(v1108) == "number")) then
													local v1116 = 0 - 0;
													while true do
														if (v1116 == (1121 - (118 + 1003))) then
															v1011[5 - 3] = v1108 * v1109;
															return v659(v838, table.unpack(v1011, 378 - (142 + 235), v1011.n));
														end
													end
												end
											end
										end
										break;
									end
								end
							end
							if (not v116() and ((v840 == "FireServer") or (v840 == "InvokeServer")) and (typeof(v838) == "Instance")) then
								local v1012 = v838.Name:lower();
								for v1027, v1028 in ipairs(v658) do
									if v1012:find(v1028, 4 - 3, true) then
										return nil;
									end
								end
							end
							v839 = 1 + 1;
						end
						if (v839 == (977 - (553 + 424))) then
							v840 = getnamecallmethod();
							if (not v116() and (v838 == v6) and ((v840 == "Kick") or (v840 == "kick"))) then
								if (not v14 or not v14.Flags or (v14.Flags.AntiDetect ~= false)) then
									return nil;
								end
							end
							v839 = 1 - 0;
						end
						if (v839 == 2) then
							return v659(v838, ...);
						end
					end
				end);
				break;
			end
			if (v657 == 0) then
				v658 = {"log","report","anticheat","ac_","detect","ban","kick","flag","telemetry","security","cheat","exploit"};
				v659 = nil;
				v657 = 2 - 1;
			end
		end
	end
	if (type(hookmetamethod) == "function") then
		local v660 = 0 + 0;
		local v661;
		local v662;
		while true do
			if (v660 == (4 - 3)) then
				v662 = nil;
				v662 = hookmetamethod(game, "__newindex", function(v841, v842, v843)
					if (not v116() and (v842 == "WalkSpeed")) then
						if (v14 and v14.Flags and (v14.Flags.AntiDetect ~= false) and (typeof(v841) == "Instance")) then
							if (v841.ClassName == "Humanoid") then
								local v1029 = 753 - (239 + 514);
								local v1030;
								while true do
									if (v1029 == (0 + 0)) then
										v1030 = v6.Character;
										if (v1030 and (v841.Parent == v1030) and ((v14.Flags.WalkSpeed or (1345 - (797 + 532))) > (12 + 4))) then
											return;
										end
										break;
									end
								end
							end
						end
					end
					return v662(v841, v842, v843);
				end);
				break;
			end
			if ((0 + 0) == v660) then
				v661 = nil;
				v661 = hookmetamethod(game, "__index", function(v844, v845)
					if (not v116() and (type(v845) == "string") and ((v845 == "WalkSpeed") or (v845 == "JumpPower"))) then
						if (v14 and v14.Flags and (v14.Flags.AntiDetect ~= false) and (typeof(v844) == "Instance")) then
							if (v844.ClassName == "Humanoid") then
								local v1031 = 0 - 0;
								local v1032;
								while true do
									if (v1031 == (1202 - (373 + 829))) then
										v1032 = v6.Character;
										if (v1032 and (v844.Parent == v1032)) then
											return ((v845 == "WalkSpeed") and (747 - (476 + 255))) or (1180 - (369 + 761));
										end
										break;
									end
								end
							end
						end
					end
					return v661(v844, v845);
				end);
				v660 = 1;
			end
		end
	end
end);
local v15 = {UiSource="https://raw.githubusercontent.com/xDTaraZz/Roblox-Scripts/refs/heads/main/ui.lua",HubName=v11({95,94,87,(322 - (64 + 174)),(14 + 79),(54 - 17),(304 - (42 + 174)),(58 + 19),(70 + 14),(1589 - (363 + 1141))}),SubTitle="Aimbot & ESP",SaveFolder=v12,MenuKey=Enum.KeyCode.LeftControl,UiScale=0.85,LogoUrl="https://media.discordapp.net/attachments/1568800731438518362/1585453294938103808/IMG_8593.png?ex=6b2db7f1&is=6b2c6671&hm=8eac6afee1b9c5b420e933de392d80244bf7c0eb7b49eea44d9dbb56cfa132b9&format=webp&quality=lossless&width=738&height=696",LogoFile=v13,InfoInterval=(1581 - (1183 + 397))};
local function v16(v117)
	local v118 = 0 - 0;
	local v119;
	local v120;
	local v121;
	while true do
		if (v118 == (1 + 0)) then
			v121 = (syn and syn.request) or (http and http.request) or http_request or request;
			if v121 then
				local v785, v786 = pcall(v121, {Url=v117,Method="GET"});
				if (v785 and (type(v786) == "table") and (tonumber(v786.StatusCode) == 200)) then
					return v786.Body;
				end
			end
			v118 = 2;
		end
		if ((0 + 0) == v118) then
			v119, v120 = pcall(function()
				return game:HttpGet(v117);
			end);
			if (v119 and (type(v120) == "string")) then
				return v120;
			end
			v118 = 1976 - (1913 + 62);
		end
		if (v118 == (2 + 0)) then
			return nil;
		end
	end
end
local function v17()
	if (type(getcustomasset) ~= "function") then
		return nil;
	end
	if ((type(isfile) == "function") and isfile(v15.LogoFile)) then
		local v663, v664 = pcall(getcustomasset, v15.LogoFile);
		if (v663 and v664) then
			return v664;
		end
	end
	if (v15.LogoUrl and v15.LogoUrl:find("^https?://") and (type(writefile) == "function")) then
		local v665 = 0 - 0;
		local v666;
		while true do
			if (v665 == 0) then
				v666 = v16(v15.LogoUrl);
				if (v666 and (#v666 > (2033 - (565 + 1368)))) then
					pcall(writefile, v15.LogoFile, v666);
					local v884, v885 = pcall(getcustomasset, v15.LogoFile);
					if (v884 and v885) then
						return v885;
					end
				end
				break;
			end
		end
	end
	return nil;
end
local function v18(v122)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {Title=v15.HubName,Text=v122,Duration=(30 - 22)});
	end);
end
local function v19()
	local v123 = 0;
	local v124;
	local v125;
	local v126;
	local v127;
	local v128;
	while true do
		if (v123 == 0) then
			v124 = v16(v15.UiSource);
			if not v124 then
				local v787 = 1661 - (1477 + 184);
				while true do
					if (v787 == (0 - 0)) then
						v18("โหลดเมนูไม่สำเร็จ ตรวจสอบอินเทอร์เน็ต");
						return nil;
					end
				end
			end
			v123 = 1 + 0;
		end
		if (v123 == (859 - (564 + 292))) then
			return v128;
		end
		if (v123 == 2) then
			v127, v128 = pcall(v125);
			if (not v127 or (type(v128) ~= "table")) then
				local v788 = 0 - 0;
				while true do
					if (v788 == (0 - 0)) then
						v18("โหลดเมนูไม่สำเร็จ: " .. tostring(v128));
						return nil;
					end
				end
			end
			v123 = 3;
		end
		if (v123 == (305 - (244 + 60))) then
			v125, v126 = loadstring(v124);
			if not v125 then
				v18("โหลดเมนูไม่สำเร็จ: " .. tostring(v126));
				return nil;
			end
			v123 = 2 + 0;
		end
	end
end
local function v20()
	local v129 = 476 - (41 + 435);
	local v130;
	local v131;
	local v132;
	local v133;
	while true do
		if (v129 == 2) then
			v133 = v6:FindFirstChildOfClass("PlayerGui");
			if v133 then
				table.insert(v130, v133);
			end
			v129 = 3;
		end
		if (v129 == 3) then
			return v130;
		end
		if (v129 == (1001 - (938 + 63))) then
			v130 = {};
			v131, v132 = pcall(function()
				return gethui();
			end);
			v129 = 1 + 0;
		end
		if (v129 == 1) then
			if (v131 and (typeof(v132) == "Instance")) then
				table.insert(v130, v132);
			end
			pcall(function()
				table.insert(v130, game:GetService("CoreGui"));
			end);
			v129 = 1127 - (936 + 189);
		end
	end
end
local v21 = v19();
if not v21 then
	return;
end
local v22 = function(v134, v135)
	return v21:T(v134, v135);
end;
v14.Flags = {Aimbot=false,AimMode="กดค้าง",Button="คลิกขวา",FOV=(53 + 107),Smooth=(1613.45 - (1565 + 48)),MaxDist=(309 + 191),Part="หัว",HeightOffset=(1138 - (782 + 356)),WallCheck=true,Prediction=true,BulletSpeed=(1167 - (176 + 91)),Sticky=true,ShowFOV=true,ESP=true,ESPBox=false,ESPName=true,ESPHealth=true,ESPDist=true,ESPMaxDist=600,MobileMode=false,MobileTrigger="แตะหน้าจอค้าง",CameraLerp=0.25,GameMode="ปกติ",TargetPlayers=true,TargetNPC=false,TargetBoss=false,IgnoreShield=false,TeamCheck=true,NpcESP=false,BossESP=false,NpcShowHP=false,NpcShowDist=false,NpcShowName=false,NpcMaxDist=(781 - 481),AutoAction=false,ActionThreshold=30,AutoHealKey="None",HealCooldown=1.5,InfStamina=false,WalkSpeed=(23 - 7),Streamproof=true,AntiAFK=true,PanicState=false,NoRecoil=false,RecoilScale=0.2,NoSpread=false,SpreadScale=(1092.2 - (975 + 117)),CatalogPatch=false,AntiDetect=true,Radar=false,RadarRange=(2175 - (157 + 1718)),RadarSize=150,RadarPlayers=true,RadarNpc=false};
local v24 = Enum.KeyCode.E;
local v25 = false;
local v26 = Vector2.zero;
local v27 = nil;
local v28 = false;
v14.Conns[#v14.Conns + 1 + 0] = v2.TouchStarted:Connect(function(v136, v137)
	if not v137 then
		v28 = true;
	end
end);
v14.Conns[#v14.Conns + (3 - 2)] = v2.TouchEnded:Connect(function()
	v28 = false;
end);
local v31 = ((type(mousemoverel) == "function") and mousemoverel) or function()
end;
local v32 = {["หัว"]="Bip01_Head",["คอ"]="Bip01_Neck",["อก"]="Bip01_Spine2"};
local v33 = {"คลิกซ้าย","คลิกขวา","ปุ่มกลาง (สกรอลล์)","ปุ่มข้างเมาส์ 4","ปุ่มข้างเมาส์ 5","คีย์บอร์ด (ปุ่มที่ตั้ง)"};
local v34 = {["คลิกซ้าย"]="MouseButton1",["คลิกขวา"]="MouseButton2",["ปุ่มกลาง (สกรอลล์)"]="MouseButton3",["ปุ่มข้างเมาส์ 4"]="MouseButton4",["ปุ่มข้างเมาส์ 5"]="MouseButton5"};
local v35 = nil;
local function v36()
	local v138 = 0 - 0;
	local v139;
	local v140;
	local v141;
	while true do
		if (v138 == (5 - 3)) then
			if (v140 and (v141 ~= nil)) then
				v35 = v141;
			end
			break;
		end
		if ((1228 - (322 + 905)) == v138) then
			if not v139 then
				return;
			end
			v140, v141 = pcall(function()
				return Enum.UserInputType[v139];
			end);
			v138 = 613 - (602 + 9);
		end
		if (v138 == (1189 - (449 + 740))) then
			v35 = nil;
			v139 = v34[v14.Flags.Button];
			v138 = 1;
		end
	end
end
v36();
local function v37()
	local v142 = 0;
	local v143;
	local v144;
	while true do
		if (v142 == 1) then
			return v143 and (v144 == true);
		end
		if (v142 == (872 - (826 + 46))) then
			if not v35 then
				return false;
			end
			v143, v144 = pcall(function()
				return v2:IsMouseButtonPressed(v35);
			end);
			v142 = 948 - (245 + 702);
		end
	end
end
local v38 = 221 - 151;
local function v39()
	local v145 = v5.CurrentCamera;
	if not v145 then
		return false;
	end
	if ((v145.FieldOfView >= (22 + 46)) and (v145.FieldOfView <= 120)) then
		v38 = v145.FieldOfView;
	end
	return v145.FieldOfView < (v38 - (1902 - (260 + 1638)));
end
local function v40()
	local v146 = 440 - (382 + 58);
	local v147;
	while true do
		if (1 == v146) then
			v147 = ((typeof(v24) == "EnumItem") and (v24.EnumType == Enum.KeyCode) and v2:IsKeyDown(v24)) or false;
			if (v14.Flags.AimMode == "กดสลับ") then
				return v25 or v147;
			end
			v146 = 6 - 4;
		end
		if (0 == v146) then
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
			v146 = 1 + 0;
		end
		if (v146 == (3 - 1)) then
			if (v14.Flags.AimMode == "กดซูมเพื่อล็อค") then
				return v39() or v147;
			end
			return ((v35 ~= nil) and v37()) or v147;
		end
	end
end
local v41 = false;
pcall(function()
	local v148 = 0 - 0;
	local v149;
	while true do
		if (v148 == 0) then
			v149 = Drawing.new("Line");
			if v149 then
				local v789 = 1205 - (902 + 303);
				while true do
					if (v789 == 0) then
						v41 = true;
						v149:Remove();
						break;
					end
				end
			end
			break;
		end
	end
end);
local function v42()
	local v150 = {"CorePackages_","RobloxGui_","PlayerList_","BubbleChat_","RbxAnalytics_"};
	local v151 = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
	local v152 = v150[math.random(1691 - (1121 + 569), #v150)];
	for v490 = 215 - (22 + 192), 693 - (483 + 200) do
		local v491 = math.random(1464 - (1404 + 59), #v151);
		v152 = v152 .. v151:sub(v491, v491);
	end
	return v152;
end
do
	local v153 = Instance.new("ScreenGui");
	v153.Name = v42();
	v153.ResetOnSpawn = false;
	v153.IgnoreGuiInset = true;
	v153.Parent = (gethui and gethui()) or game:GetService("CoreGui");
	local v158 = Instance.new("Frame");
	v158.BackgroundTransparency = 1;
	v158.AnchorPoint = Vector2.new(0.5, 0.5 - 0);
	v158.Position = UDim2.fromScale(0.5 - 0, 0.5);
	v158.Size = UDim2.fromOffset(v14.Flags.FOV * (767 - (468 + 297)), v14.Flags.FOV * (564 - (334 + 228)));
	v158.Visible = false;
	local v164 = Instance.new("UICorner");
	v164.CornerRadius = UDim.new(3 - 2, 0);
	v164.Parent = v158;
	local v167 = Instance.new("UIStroke");
	v167.Thickness = 2.5 - 1;
	v167.Color = Color3.fromRGB(255, 462 - 207, 73 + 182);
	v167.Transparency = 0.1;
	v167.Parent = v158;
	v158.Parent = v153;
	v14.Drawings.fovGui = v153;
	v14.Drawings.fovFrame = v158;
end
if v7._rbx_esp_slot then
	pcall(v7._rbx_esp_slot);
end
end
local v43 = Instance.new("Folder");
v43.Name = v42();
v43.Parent = (gethui and gethui()) or game:GetService("CoreGui");
local v46 = Instance.new("ScreenGui");
v46.Name = v42();
v46.ResetOnSpawn = false;
v46.IgnoreGuiInset = true;
v46.Parent = (gethui and gethui()) or game:GetService("CoreGui");
v7._rbx_esp_slot = function()
	local v175 = 236 - (141 + 95);
	while true do
		if (0 == v175) then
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
local function v52(v176, v177)
	local v178 = {};
	local v179 = Instance.new("Highlight");
	v179.Name = v42();
	v179.FillColor = Color3.fromRGB(255, 69 + 1, 70);
	v179.OutlineColor = Color3.fromRGB(656 - 401, 612 - 357, 60 + 195);
	v179.FillTransparency = 0.72 - 0;
	v179.OutlineTransparency = 0;
	v179.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
	v179.Enabled = false;
	v179.Parent = v43;
	v178.hl = v179;
	local v190 = Instance.new("BillboardGui");
	v190.Name = v42();
	v190.Size = UDim2.fromOffset(78 + 32, 15 + 13);
	v190.StudsOffset = Vector3.new(0 - 0, 2.6, 0 + 0);
	v190.AlwaysOnTop = true;
	v190.MaxDistance = 2500;
	v190.Enabled = false;
	v190.Parent = v43;
	v178.bb = v190;
	local v199 = Instance.new("TextLabel");
	v199.Size = UDim2.new(164 - (92 + 71), 0, 0 + 0, 19 - 7);
	v199.BackgroundTransparency = 1;
	v199.Font = Enum.Font.GothamBold;
	v199.TextSize = 10;
	v199.TextColor3 = Color3.fromRGB(255, 255, 1020 - (574 + 191));
	v199.TextStrokeTransparency = 0 + 0;
	v199.Text = v177;
	v199.Parent = v190;
	v178.nameLbl = v199;
	local v210 = Instance.new("TextLabel");
	v210.Size = UDim2.new(2 - 1, 0, 0 + 0, 10);
	v210.Position = UDim2.new(849 - (254 + 595), 0, 0, 138 - (55 + 71));
	v210.BackgroundTransparency = 1 - 0;
	v210.Font = Enum.Font.GothamMedium;
	v210.TextSize = 1799 - (573 + 1217);
	v210.TextColor3 = Color3.fromRGB(567 - 362, 16 + 189, 330 - 125);
	v210.TextStrokeTransparency = 939.4 - (714 + 225);
	v210.Text = "";
	v210.Parent = v190;
	v178.distLbl = v210;
	local v222 = Instance.new("Frame");
	v222.Size = UDim2.new(0, 163 - 107, 0 - 0, 1 + 2);
	v222.Position = UDim2.new(0.5 - 0, -(834 - (118 + 688)), 48 - (25 + 23), 5 + 18);
	v222.BackgroundColor3 = Color3.fromRGB(30, 30, 1916 - (927 + 959));
	v222.BorderSizePixel = 0 - 0;
	v222.Parent = v190;
	v178.hpBack = v222;
	local v229 = Instance.new("Frame");
	v229.Size = UDim2.new(733 - (16 + 716), 0 - 0, 98 - (11 + 86), 0);
	v229.BackgroundColor3 = Color3.fromRGB(80, 536 - 316, 375 - (175 + 110));
	v229.BorderSizePixel = 0 - 0;
	v229.Parent = v222;
	v178.hpFill = v229;
	local v235 = Instance.new("Frame");
	v235.BackgroundTransparency = 4 - 3;
	v235.BorderSizePixel = 1796 - (503 + 1293);
	v235.Visible = false;
	v235.Parent = v46;
	local v240 = Instance.new("UIStroke");
	v240.Thickness = 2.5 - 1;
	v240.Color = Color3.fromRGB(185 + 70, 1316 - (810 + 251), 177 + 78);
	v240.Transparency = 0;
	v240.Parent = v235;
	v178.boxFrame = v235;
	return v178;
end
local function v53(v246)
	if (v246 and v246.lines) then
		for v680, v681 in ipairs(v246.lines) do
			pcall(function()
				v681.Visible = false;
			end);
		end
	end
end
local function v54()
	for v492, v493 in pairs(v14.ESP) do
		if v493.boxFrame then
			v493.boxFrame.Visible = false;
		end
		if (not v492 or not v492.Parent) then
			local v683 = 0 + 0;
			while true do
				if (v683 == (1 + 0)) then
					if v493.boxFrame then
						pcall(function()
							v493.boxFrame:Destroy();
						end);
					end
					v14.ESP[v492] = nil;
					break;
				end
				if (v683 == 0) then
					pcall(function()
						v493.hl:Destroy();
					end);
					pcall(function()
						v493.bb:Destroy();
					end);
					v683 = 1;
				end
			end
		end
	end
	local v247 = v5.CurrentCamera;
	if not v247 then
		return;
	end
	local v248 = v14.Flags.ESP;
	local v249 = RaycastParams.new();
	v249.FilterType = Enum.RaycastFilterType.Exclude;
	v249.IgnoreWater = true;
	local v253 = {};
	if v6.Character then
		table.insert(v253, v6.Character);
	end
	for v494, v495 in ipairs(v0:GetPlayers()) do
		if ((v495 ~= v6) and v495.Character) then
			table.insert(v253, v495.Character);
		end
	end
	for v496, v497 in ipairs(v14.NpcTargets or {}) do
		local v498 = 0;
		local v499;
		while true do
			if (v498 == (533 - (43 + 490))) then
				v499 = v497.model or v497.part;
				if v499 then
					table.insert(v253, v499);
				end
				break;
			end
		end
	end
	v249.FilterDescendantsInstances = v253;
	for v500, v501 in ipairs(v0:GetPlayers()) do
		if (v501 ~= v6) then
			local v684 = 733 - (711 + 22);
			local v685;
			local v686;
			local v687;
			local v688;
			while true do
				if (v684 == 0) then
					v685 = v501.Character;
					v686 = v685 and v685:FindFirstChildOfClass("Humanoid");
					v684 = 1;
				end
				if (v684 == (3 - 2)) then
					v687 = v14.ESP[v501];
					v688 = (v685 ~= nil) and (v686 ~= nil) and (v686.Health > 0);
					v684 = 861 - (240 + 619);
				end
				if (v684 == (1 + 1)) then
					if (v688 and v248) then
						if not v687 then
							v687 = v52(v501, v501.DisplayName);
							v14.ESP[v501] = v687;
						end
						local v906 = v685:FindFirstChild("Head");
						local v907 = v685:FindFirstChild("HumanoidRootPart");
						local v908 = v906 or v907;
						local v909 = (v907 and (v907.Position - v247.CFrame.Position).Magnitude) or (15904 - 5905);
						local v910 = v909 <= v14.Flags.ESPMaxDist;
						local v911 = false;
						if (v910 and v908) then
							local v986 = 0 + 0;
							local v987;
							while true do
								if (v986 == (1744 - (1344 + 400))) then
									v987 = v5:Raycast(v247.CFrame.Position, v908.Position - v247.CFrame.Position, v249);
									v911 = v987 == nil;
									break;
								end
							end
						end
						local v912 = (v911 and Color3.fromRGB(660 - (255 + 150), 44 + 11, 30 + 25)) or Color3.fromRGB(1089 - 834, 532 - 367, 1739 - (404 + 1335));
						local v913 = (v911 and Color3.fromRGB(661 - (183 + 223), 310 - 55, 169 + 86)) or Color3.fromRGB(92 + 163, 537 - (10 + 327), 56 + 24);
						local v914 = (v911 and Color3.fromRGB(593 - (118 + 220), 85 + 170, 255)) or Color3.fromRGB(704 - (108 + 341), 95 + 115, 507 - 387);
						v687.hl.FillColor = v912;
						v687.hl.OutlineColor = v913;
						v687.hl.FillTransparency = (v911 and (1493.65 - (711 + 782))) or (0.78 - 0);
						v687.nameLbl.TextColor3 = v914;
						v687.hl.Adornee = v685;
						v687.hl.Enabled = v910;
						v687.bb.Adornee = v906;
						v687.bb.Enabled = v910 and (v14.Flags.ESPName or v14.Flags.ESPHealth or v14.Flags.ESPDist);
						v687.nameLbl.Visible = v14.Flags.ESPName;
						v687.distLbl.Visible = v14.Flags.ESPDist;
						v687.hpBack.Visible = v14.Flags.ESPHealth;
						v687.distLbl.Text = string.format("%d ม.", math.floor(v909));
						local v930 = math.clamp(v686.Health / math.max(v686.MaxHealth, 470 - (270 + 199)), 0, 1 + 0);
						v687.hpFill.Size = UDim2.new(v930, 1819 - (580 + 1239), 2 - 1, 0);
						v687.hpFill.BackgroundColor3 = Color3.fromRGB(math.floor((244 + 11) - (175 * v930)), math.floor(3 + 57 + (160 * v930)), 90);
						if v687.boxFrame then
							local v988 = v687.boxFrame:FindFirstChildOfClass("UIStroke");
							if v988 then
								v988.Color = v913;
							end
							local v989 = (v906 ~= nil) and (v907 ~= nil) and v685:IsDescendantOf(v5);
							if (v910 and v14.Flags.ESPBox and v989 and (v907.Position.Y > -500)) then
								local v1034 = 0 + 0;
								local v1035;
								local v1036;
								local v1037;
								local v1038;
								local v1039;
								while true do
									if (v1034 == 1) then
										v1039 = v247.ViewportSize;
										if ((v1035.Z > (0 - 0)) and (v1037.Z > (0 + 0)) and v1036 and v1038 and (v1039.X > (1167 - (645 + 522))) and (v1039.Y > (1790 - (1010 + 780)))) then
											local v1077 = math.min(v1035.Y, v1037.Y);
											local v1078 = math.max(v1035.Y, v1037.Y);
											local v1079 = v1078 - v1077;
											if ((v1079 >= 12) and (v1079 <= (v1039.Y * (0.9 + 0)))) then
												local v1110 = 0 - 0;
												local v1111;
												local v1112;
												while true do
													if (v1110 == (5 - 3)) then
														v687.boxFrame.Visible = true;
														break;
													end
													if (v1110 == (1836 - (1045 + 791))) then
														v1111 = v1079 * (0.55 - 0);
														v1112 = (v1035.X + v1037.X) * 0.5;
														v1110 = 1 - 0;
													end
													if (1 == v1110) then
														v687.boxFrame.Position = UDim2.fromScale((v1112 - (v1111 * 0.5)) / v1039.X, v1077 / v1039.Y);
														v687.boxFrame.Size = UDim2.fromScale(v1111 / v1039.X, v1079 / v1039.Y);
														v1110 = 507 - (351 + 154);
													end
												end
											else
												v687.boxFrame.Visible = false;
											end
										else
											v687.boxFrame.Visible = false;
										end
										break;
									end
									if (v1034 == 0) then
										v1035, v1036 = v247:WorldToViewportPoint(v906.Position + Vector3.new(0, 0.75, 1574 - (1281 + 293)));
										v1037, v1038 = v247:WorldToViewportPoint(v907.Position - Vector3.new(0, 269 - (28 + 238), 0 - 0));
										v1034 = 1560 - (1381 + 178);
									end
								end
							else
								v687.boxFrame.Visible = false;
							end
						end
					elseif v687 then
						local v990 = 0 + 0;
						while true do
							if (v990 == (1 + 0)) then
								if v687.boxFrame then
									v687.boxFrame.Visible = false;
								end
								break;
							end
							if ((0 + 0) == v990) then
								v687.hl.Enabled = false;
								v687.bb.Enabled = false;
								v990 = 3 - 2;
							end
						end
					end
					break;
				end
			end
		end
	end
	local v255 = {};
	if (v14.Flags.NpcESP or v14.Flags.BossESP or (v14.Flags.Radar and v14.Flags.RadarNpc)) then
		for v689, v690 in ipairs(v14.NpcTargets or {}) do
			local v691 = 0 + 0;
			local v692;
			local v693;
			while true do
				if (v691 == 0) then
					v692 = v690.model or v690.part;
					v693 = (v690.boss and v14.Flags.BossESP) or (not v690.boss and v14.Flags.NpcESP);
					v691 = 471 - (381 + 89);
				end
				if (v691 == (1 + 0)) then
					if (v692 and v692.Parent and v693) then
						local v933, v934, v935, v936;
						if v690.model then
							v935 = v690.model:FindFirstChildOfClass("Humanoid");
							v934 = v690.model:FindFirstChild("Head");
							v933 = v690.model:FindFirstChild("HumanoidRootPart") or v934 or v690.model.PrimaryPart or v690.model:FindFirstChildWhichIsA("BasePart");
							v936 = v690.model.Name;
						else
							local v992 = 0;
							while true do
								if (v992 == (0 + 0)) then
									v933 = v690.part;
									v936 = v690.part.Name;
									break;
								end
							end
						end
						local v937 = (v935 == nil) or (v935.Health > (0 - 0));
						if (v937 and v933) then
							local v993 = (v933.Position - v247.CFrame.Position).Magnitude;
							if (v993 <= v14.Flags.NpcMaxDist) then
								v255[v692] = true;
								local v1042 = v14.NpcESP[v692];
								if not v1042 then
									v1042 = v52(v692, v936);
									v14.NpcESP[v692] = v1042;
								end
								if v690.boss then
									local v1064 = 1156 - (1074 + 82);
									while true do
										if (v1064 == (0 - 0)) then
											v1042.hl.FillColor = Color3.fromRGB(2039 - (214 + 1570), 45, 45);
											v1042.hl.OutlineColor = Color3.fromRGB(1710 - (990 + 465), 215, 0 + 0);
											v1042.hl.FillTransparency = 0.55 + 0;
											v1064 = 1;
										end
										if (v1064 == 1) then
											v1042.bb.Size = UDim2.fromOffset(142 + 3, 133 - 99);
											v1042.nameLbl.Size = UDim2.new(1, 1726 - (1668 + 58), 626 - (512 + 114), 36 - 22);
											v1042.nameLbl.TextSize = 12;
											v1064 = 3 - 1;
										end
										if (v1064 == 3) then
											v1042.hpBack.Size = UDim2.new(0 - 0, 35 + 39, 0 + 0, 4 + 0);
											v1042.hpBack.Position = UDim2.new(0.5 - 0, -(2031 - (109 + 1885)), 1469 - (1269 + 200), 49 - 23);
											break;
										end
										if (v1064 == (817 - (98 + 717))) then
											v1042.nameLbl.TextColor3 = Color3.fromRGB(1081 - (802 + 24), 370 - 155, 0 - 0);
											v1042.distLbl.Position = UDim2.new(0, 0 + 0, 0, 14);
											v1042.distLbl.TextSize = 10;
											v1064 = 3 + 0;
										end
									end
								else
									local v1065 = 0 + 0;
									while true do
										if (v1065 == (1 + 2)) then
											v1042.hpBack.Size = UDim2.new(0 - 0, 186 - 130, 0 + 0, 3);
											v1042.hpBack.Position = UDim2.new(0.5 + 0, -(24 + 4), 0 + 0, 23);
											break;
										end
										if (v1065 == (1 + 0)) then
											v1042.bb.Size = UDim2.fromOffset(110, 1461 - (797 + 636));
											v1042.nameLbl.Size = UDim2.new(4 - 3, 1619 - (1427 + 192), 0, 12);
											v1042.nameLbl.TextSize = 4 + 6;
											v1065 = 4 - 2;
										end
										if ((2 + 0) == v1065) then
											v1042.nameLbl.TextColor3 = Color3.fromRGB(140, 116 + 139, 160);
											v1042.distLbl.Position = UDim2.new(326 - (192 + 134), 1276 - (316 + 960), 0, 7 + 5);
											v1042.distLbl.TextSize = 7 + 2;
											v1065 = 3;
										end
										if ((0 + 0) == v1065) then
											v1042.hl.FillColor = Color3.fromRGB(60, 841 - 621, 651 - (83 + 468));
											v1042.hl.OutlineColor = Color3.fromRGB(2061 - (1202 + 604), 1190 - 935, 424 - 169);
											v1042.hl.FillTransparency = 0.78 - 0;
											v1065 = 1;
										end
									end
								end
								v1042.hl.Adornee = v692;
								v1042.hl.Enabled = true;
								v1042.bb.Adornee = v934 or v933;
								v1042.bb.Enabled = v14.Flags.NpcShowName or v14.Flags.NpcShowHP or v14.Flags.NpcShowDist;
								v1042.nameLbl.Visible = v14.Flags.NpcShowName;
								v1042.nameLbl.Text = (v690.boss and ("★ [BOSS] " .. v936)) or v936;
								if v935 then
									local v1066 = 325 - (45 + 280);
									local v1067;
									while true do
										if (v1066 == (0 + 0)) then
											v1042.hpBack.Visible = v14.Flags.NpcShowHP;
											v1067 = math.clamp(v935.Health / math.max(v935.MaxHealth, 1 + 0), 0 + 0, 1 + 0);
											v1066 = 1 + 0;
										end
										if (v1066 == 1) then
											v1042.hpFill.Size = UDim2.new(v1067, 0 - 0, 1, 0);
											break;
										end
									end
								else
									v1042.hpBack.Visible = false;
								end
							end
						end
					end
					break;
				end
			end
		end
	end
	for v502, v503 in pairs(v14.NpcESP) do
		if not v255[v502] then
			pcall(function()
				v503.hl:Destroy();
			end);
			pcall(function()
				v503.bb:Destroy();
			end);
			v14.NpcESP[v502] = nil;
		end
	end
end
local v55, v56;
local v57 = {};
do
	local v256 = Instance.new("ScreenGui");
	v256.Name = v42();
	v256.ResetOnSpawn = false;
	v256.IgnoreGuiInset = true;
	v256.Parent = (gethui and gethui()) or game:GetService("CoreGui");
	local v261 = Instance.new("Frame");
	v261.Name = v42();
	v261.AnchorPoint = Vector2.new(1911 - (340 + 1571), 0 + 0);
	v261.Position = UDim2.new(1772 - (1733 + 39), 65 - 41, 0, 1124 - (125 + 909));
	v261.Size = UDim2.fromOffset(v14.Flags.RadarSize, v14.Flags.RadarSize);
	v261.BackgroundColor3 = Color3.fromRGB(1963 - (1096 + 852), 9 + 9, 34 - 10);
	v261.BackgroundTransparency = 0.35 + 0;
	v261.BorderSizePixel = 0;
	v261.ClipsDescendants = true;
	v261.Visible = false;
	v261.Parent = v256;
	local v272 = Instance.new("UICorner");
	v272.CornerRadius = UDim.new(1, 512 - (409 + 103));
	v272.Parent = v261;
	local v275 = Instance.new("UIStroke");
	v275.Thickness = 237.5 - (46 + 190);
	v275.Color = Color3.fromRGB(350 - (51 + 44), 72 + 183, 255);
	v275.Transparency = 0.35;
	v275.Parent = v261;
	local v280 = Instance.new("Frame");
	v280.Size = UDim2.new(1318 - (1114 + 203), 726 - (228 + 498), 0, 1 + 0);
	v280.Position = UDim2.fromScale(0 + 0, 663.5 - (174 + 489));
	v280.BackgroundColor3 = Color3.fromRGB(255, 255, 664 - 409);
	v280.BackgroundTransparency = 1905.82 - (830 + 1075);
	v280.BorderSizePixel = 524 - (303 + 221);
	v280.Parent = v261;
	local v287 = Instance.new("Frame");
	v287.Size = UDim2.new(1269 - (231 + 1038), 1 + 0, 1163 - (171 + 991), 0);
	v287.Position = UDim2.fromScale(0.5, 0 - 0);
	v287.BackgroundColor3 = Color3.fromRGB(684 - 429, 636 - 381, 205 + 50);
	v287.BackgroundTransparency = 0.82 - 0;
	v287.BorderSizePixel = 0;
	v287.Parent = v261;
	local v294 = Instance.new("Frame");
	v294.Size = UDim2.fromOffset(17 - 11, 9 - 3);
	v294.AnchorPoint = Vector2.new(0.5 - 0, 0.5);
	v294.Position = UDim2.fromScale(1248.5 - (111 + 1137), 158.5 - (91 + 67));
	v294.BackgroundColor3 = Color3.fromRGB(255, 255, 758 - 503);
	v294.BorderSizePixel = 0;
	v294.ZIndex = 5;
	v294.Parent = v261;
	local v302 = Instance.new("UICorner");
	v302.CornerRadius = UDim.new(1 + 0, 523 - (423 + 100));
	v302.Parent = v294;
	v55 = v256;
	v56 = v261;
	v14.Drawings.radarGui = v256;
end
local function v58(v306, v307, v308)
	local v309 = 0;
	local v310;
	while true do
		if (v309 == (1 + 1)) then
			return v310;
		end
		if ((0 - 0) == v309) then
			v310 = v57[v306];
			if (not v310 or not v310.Parent) then
				local v790 = 0 + 0;
				local v791;
				while true do
					if (v790 == (775 - (326 + 445))) then
						v57[v306] = v310;
						break;
					end
					if ((13 - 10) == v790) then
						v791.CornerRadius = UDim.new(2 - 1, 0 - 0);
						v791.Parent = v310;
						v790 = 715 - (530 + 181);
					end
					if (v790 == (883 - (614 + 267))) then
						v310.Parent = v56;
						v791 = Instance.new("UICorner");
						v790 = 35 - (19 + 13);
					end
					if (v790 == 0) then
						v310 = Instance.new("Frame");
						v310.AnchorPoint = Vector2.new(0.5 - 0, 0.5 - 0);
						v790 = 2 - 1;
					end
					if ((1 + 0) == v790) then
						v310.BorderSizePixel = 0 - 0;
						v310.ZIndex = 6 - 3;
						v790 = 2;
					end
				end
			end
			v309 = 1813 - (1293 + 519);
		end
		if (v309 == (1 - 0)) then
			v310.Size = UDim2.fromOffset(v308, v308);
			v310.BackgroundColor3 = v307;
			v309 = 4 - 2;
		end
	end
end
local function v59()
	if not v56 then
		return;
	end
	if (not v14.Running or not v14.Flags.Radar or v14.Flags.PanicState) then
		local v668 = 0 - 0;
		while true do
			if ((0 - 0) == v668) then
				v56.Visible = false;
				return;
			end
		end
	end
	local v311 = v5.CurrentCamera;
	local v312 = v6.Character;
	local v313 = v312 and v312:FindFirstChild("HumanoidRootPart");
	if (not v311 or not v313) then
		v56.Visible = false;
		return;
	end
	v56.Visible = true;
	v56.Size = UDim2.fromOffset(v14.Flags.RadarSize, v14.Flags.RadarSize);
	local v316 = v311.CFrame.LookVector;
	local v317 = math.atan2(-v316.X, -v316.Z);
	local v318 = math.cos(v317);
	local v319 = math.sin(v317);
	local v320 = v313.Position;
	local v321 = math.max(v14.Flags.RadarRange, 10);
	local v322 = {};
	local function v323(v504, v505, v506, v507)
		local v508 = v505.X - v320.X;
		local v509 = v505.Z - v320.Z;
		local v510 = math.sqrt((v508 * v508) + (v509 * v509));
		if (v510 > v321) then
			return;
		end
		local v511 = ((v508 * v318) - (v509 * v319)) / v321;
		local v512 = ((v508 * v319) + (v509 * v318)) / v321;
		local v513 = math.clamp((0.5 - 0) + (v511 * (0.46 + 0)), 0.04, 0.96);
		local v514 = math.clamp(0.5 + (v512 * (0.46 + 0)), 0.04, 0.96 - 0);
		local v515 = v58(v504, v506, v507);
		v515.Position = UDim2.fromScale(v513, v514);
		v515.Visible = true;
		v322[v504] = true;
	end
	if v14.Flags.RadarPlayers then
		for v698, v699 in ipairs(v0:GetPlayers()) do
			if (v699 ~= v6) then
				local v793 = 0;
				local v794;
				local v795;
				local v796;
				while true do
					if (v793 == 0) then
						v794 = v699.Character;
						v795 = v794 and v794:FindFirstChildOfClass("Humanoid");
						v793 = 1;
					end
					if (v793 == (1 + 0)) then
						v796 = v794 and v794:FindFirstChild("HumanoidRootPart");
						if (v794 and v795 and (v795.Health > (0 + 0)) and v796) then
							local v994 = v14.Flags.TeamCheck and (v6.Team ~= nil) and (v699.Team == v6.Team);
							local v995 = (v994 and Color3.fromRGB(80, 180, 160 + 95)) or Color3.fromRGB(255, 1161 - (709 + 387), 65);
							v323(v699, v796.Position, v995, 1864 - (673 + 1185));
						end
						break;
					end
				end
			end
		end
	end
	if v14.Flags.RadarNpc then
		for v700, v701 in ipairs(v14.NpcTargets or {}) do
			local v702 = 0 - 0;
			local v703;
			while true do
				if (v702 == 0) then
					v703 = v701.model or v701.part;
					if (v703 and v703.Parent) then
						local v946 = 0;
						local v947;
						local v948;
						while true do
							if ((3 - 2) == v946) then
								if (v947 and ((v948 == nil) or (v948.Health > (0 - 0)))) then
									local v1059 = (v701.boss and Color3.fromRGB(183 + 72, 161 + 54, 0)) or Color3.fromRGB(70, 310 - 80, 110);
									local v1060 = (v701.boss and 8) or (1 + 3);
									v323(v703, v947.Position, v1059, v1060);
								end
								break;
							end
							if (v946 == (0 - 0)) then
								v947 = (v701.model and (v701.model:FindFirstChild("HumanoidRootPart") or v701.model.PrimaryPart or v701.model:FindFirstChildWhichIsA("BasePart"))) or v701.part;
								v948 = v701.model and v701.model:FindFirstChildOfClass("Humanoid");
								v946 = 1;
							end
						end
					end
					break;
				end
			end
		end
	end
	for v519, v520 in pairs(v57) do
		if not v322[v519] then
			if (not v519 or not v519.Parent) then
				pcall(function()
					v520:Destroy();
				end);
				v57[v519] = nil;
			else
				v520.Visible = false;
			end
		end
	end
end
local v60, v61, v62, v63;
local v64 = {};
do
	local v324, v325 = pcall(function()
		return require(game:GetService("ReplicatedStorage").WarZSession.Ballistics);
	end);
	if (v324 and (type(v325) == "table")) then
		local v670 = 0 - 0;
		while true do
			if (v670 == 3) then
				if (type(v62) == "function") then
					v325.rotateSpread = function(v949, v950, v951, v952, ...)
						local v953 = 0;
						while true do
							if (v953 == 0) then
								if (v14.Running and v14.Flags.NoSpread) then
									local v1061 = 0;
									local v1062;
									while true do
										if (v1061 == (1880 - (446 + 1434))) then
											v1062 = v14.Flags.SpreadScale or (1283 - (1040 + 243));
											return v62(v949, (v950 or (0 - 0)) * v1062, (v951 or (1847 - (559 + 1288))) * v1062, (v952 or (1931 - (609 + 1322))) * v1062, ...);
										end
									end
								end
								return v62(v949, v950, v951, v952, ...);
							end
						end
					end;
				end
				break;
			end
			if (1 == v670) then
				v62 = v325.rotateSpread;
				v63 = v325.getSpread;
				v670 = 2;
			end
			if (v670 == (456 - (13 + 441))) then
				if (type(v61) == "function") then
					v325.spread = function(...)
						local v954 = v61(...);
						if (v14.Running and v14.Flags.NoSpread) then
							local v996 = 0;
							local v997;
							while true do
								if (v996 == (0 - 0)) then
									v997 = v14.Flags.SpreadScale or 0;
									if ((typeof(v954) == "Vector2") or (typeof(v954) == "Vector3") or (type(v954) == "number")) then
										return v954 * v997;
									end
									break;
								end
							end
						end
						return v954;
					end;
				end
				if (type(v63) == "function") then
					v325.getSpread = function(...)
						local v955 = v63(...);
						if (v14.Running and v14.Flags.NoSpread and (type(v955) == "number")) then
							return v955 * (v14.Flags.SpreadScale or (0 - 0));
						end
						return v955;
					end;
				end
				v670 = 14 - 11;
			end
			if ((0 + 0) == v670) then
				v60 = v325;
				v61 = v325.spread;
				v670 = 3 - 2;
			end
		end
	end
end
local function v65(v326)
	v14.Flags.CatalogPatch = v326;
	local v328, v329 = pcall(function()
		return require(game:GetService("ReplicatedStorage").WarZSession.ItemCatalog);
	end);
	if (not v328 or (type(v329) ~= "table")) then
		return;
	end
	if v326 then
		if (#v64 > 0) then
			return;
		end
		local v671 = {};
		local function v672(v704, v705)
			local v706 = 0;
			while true do
				if (v706 == (0 + 0)) then
					if ((type(v704) ~= "table") or (v705 > (3 + 3)) or v671[v704]) then
						return;
					end
					v671[v704] = true;
					v706 = 2 - 1;
				end
				if (v706 == 1) then
					for v889, v890 in pairs(v704) do
						if (type(v890) == "number") then
							local v979 = string.lower(tostring(v889));
							if (v979:find("recoil", 1 + 0, true) or v979:find("spread", 1 - 0, true) or v979:find("bloom", 1 + 0, true)) then
								v64[#v64 + 1 + 0] = {t=v704,k=v889,v=v890};
								v704[v889] = 0 + 0;
							end
						elseif (type(v890) == "table") then
							v672(v890, v705 + 1 + 0);
						end
					end
					break;
				end
			end
		end
		v672(v329, 0 + 0);
	else
		for v707, v708 in ipairs(v64) do
			pcall(function()
				v708.t[v708.k] = v708.v;
			end);
		end
		table.clear(v64);
	end
end
local function v66(v330)
	if not v330 then
		return false;
	end
	local v331 = v330.Name:lower();
	if (v331:find("shield") or v331:find("armor") or v331:find("riot") or v331:find("block")) then
		return true;
	end
	if (v330:GetAttribute("IsShield") == true) then
		return true;
	end
	return false;
end
local function v67(v332)
	local v333 = 0;
	local v334;
	local v335;
	local v336;
	while true do
		if ((437 - (153 + 280)) == v333) then
			return v336;
		end
		if (1 == v333) then
			v334 = v332:FindFirstChild("WarZDamageVolumes69");
			if v334 then
				local v802 = v334:FindFirstChild(v32[v14.Flags.Part] or "Bip01_Head");
				if (v802 and (not v14.Flags.IgnoreShield or not v66(v802))) then
					return v802;
				end
			end
			v333 = 2;
		end
		if (v333 == (8 - 5)) then
			if not v336 then
				for v850, v851 in ipairs(v332:GetDescendants()) do
					if (v851:IsA("BasePart") and (not v14.Flags.IgnoreShield or not v66(v851))) then
						v336 = v851;
						break;
					end
				end
			end
			if (v336 and v14.Flags.IgnoreShield and v66(v336)) then
				return nil;
			end
			v333 = 4;
		end
		if (v333 == (0 + 0)) then
			if not v332 then
				return nil;
			end
			if v332:IsA("BasePart") then
				local v803 = 0;
				while true do
					if (v803 == 0) then
						if (v14.Flags.IgnoreShield and v66(v332)) then
							return nil;
						end
						return v332;
					end
				end
			end
			v333 = 1 + 0;
		end
		if (2 == v333) then
			v335 = ((v14.Flags.Part == "หัว") and "Head") or ((v14.Flags.Part == "คอ") and "UpperTorso") or "HumanoidRootPart";
			v336 = v332:FindFirstChild(v335) or v332:FindFirstChild("Head") or v332:FindFirstChild("HumanoidRootPart") or v332.PrimaryPart;
			v333 = 2 + 1;
		end
	end
end
local function v68(v337)
	local v338 = 0;
	local v339;
	local v340;
	while true do
		if ((1 + 0) == v338) then
			v339 = v6:GetAttribute("SquadId") or v6:GetAttribute("PartyId") or v6:GetAttribute("ClanId");
			v340 = v337:GetAttribute("SquadId") or v337:GetAttribute("PartyId") or v337:GetAttribute("ClanId");
			v338 = 2 + 0;
		end
		if (v338 == (2 - 0)) then
			if ((v339 ~= nil) and (v339 ~= "") and (v339 == v340)) then
				return true;
			end
			return false;
		end
		if (v338 == (0 + 0)) then
			if not v14.Flags.TeamCheck then
				return false;
			end
			if ((v6.Team ~= nil) and (v337.Team ~= nil) and (v6.Team == v337.Team)) then
				return true;
			end
			v338 = 668 - (89 + 578);
		end
	end
end
local function v69(v341)
	local v342 = v341.ViewportSize * (0.5 + 0);
	local v343 = v14.Flags.FOV;
	local v344 = v341.CFrame.Position;
	local v345 = RaycastParams.new();
	v345.FilterType = Enum.RaycastFilterType.Exclude;
	v345.IgnoreWater = true;
	local v349 = {};
	if v6.Character then
		table.insert(v349, v6.Character);
	end
	for v521, v522 in ipairs(v0:GetPlayers()) do
		if ((v522 ~= v6) and v522.Character) then
			table.insert(v349, v522.Character);
		end
	end
	for v523, v524 in ipairs(v14.NpcTargets or {}) do
		local v525 = 0 - 0;
		local v526;
		while true do
			if (v525 == (1049 - (572 + 477))) then
				v526 = v524.model or v524.part;
				if v526 then
					table.insert(v349, v526);
				end
				break;
			end
		end
	end
	v345.FilterDescendantsInstances = v349;
	local v351 = {};
	if v14.Flags.TargetPlayers then
		for v709, v710 in ipairs(v0:GetPlayers()) do
			if ((v710 ~= v6) and not v68(v710)) then
				local v804 = v710.Character;
				local v805 = v804 and v804:FindFirstChildOfClass("Humanoid");
				if (v804 and v805 and (v805.Health > (0 + 0))) then
					v351[#v351 + 1 + 0] = {key=v710,obj=v804};
				end
			end
		end
	end
	if (v14.Flags.TargetNPC or v14.Flags.TargetBoss) then
		local v673 = v14.NpcTargets;
		if (not v673 or (#v673 == (0 + 0))) then
			local v756, v757 = pcall(collectNpcTargets);
			if v756 then
				v673 = v757;
				v14.NpcTargets = v757;
			end
		end
		for v711, v712 in ipairs(v673 or {}) do
			local v713 = v712.model or v712.part;
			local v714 = (v712.boss and v14.Flags.TargetBoss) or (not v712.boss and v14.Flags.TargetNPC);
			if (v713 and v713.Parent and v714) then
				local v806 = 86 - (84 + 2);
				local v807;
				while true do
					if (0 == v806) then
						v807 = v712.model and v712.model:FindFirstChildOfClass("Humanoid");
						if ((v807 == nil) or (v807.Health > (0 - 0))) then
							v351[#v351 + 1 + 0] = {key=v713,obj=v713};
						end
						break;
					end
				end
			end
		end
	end
	local v352, v353 = nil, math.huge;
	for v527, v528 in ipairs(v351) do
		local v529 = v67(v528.obj);
		if v529 then
			local v715 = v529.Position + Vector3.new(842 - (497 + 345), v14.Flags.HeightOffset, 0);
			local v716 = (v715 - v344).Magnitude;
			if (v716 <= v14.Flags.MaxDist) then
				if v14.Flags.Prediction then
					local v892 = 0 + 0;
					local v893;
					local v894;
					local v895;
					while true do
						if (v892 == 0) then
							v893 = (v528.obj:IsA("Model") and (v528.obj:FindFirstChild("HumanoidRootPart") or v529)) or v529;
							v894 = v529.AssemblyLinearVelocity;
							v892 = 1 + 0;
						end
						if (v892 == (1335 - (605 + 728))) then
							v715 = v715 + (v894 * v895);
							break;
						end
						if (v892 == (1 + 0)) then
							if ((v894.Magnitude < (0.05 - 0)) and v893) then
								v894 = v893.AssemblyLinearVelocity;
							end
							v895 = v716 / math.max(v14.Flags.BulletSpeed, 1);
							v892 = 2;
						end
					end
				end
				local v808, v809 = v341:WorldToViewportPoint(v715);
				if (v809 and (v808.Z > (0 + 0))) then
					local v896 = 0;
					local v897;
					local v898;
					local v899;
					local v900;
					while true do
						if (v896 == 0) then
							v897 = Vector2.new(v808.X, v808.Y);
							v898 = (v897 - v342).Magnitude;
							v896 = 1;
						end
						if (v896 == (3 - 2)) then
							v899 = v14.Flags.Sticky and (v27 == v528.key);
							v900 = (v899 and (v343 * (1.35 + 0))) or v343;
							v896 = 5 - 3;
						end
						if (v896 == (2 + 0)) then
							if (v898 <= v900) then
								local v1051 = true;
								if v14.Flags.WallCheck then
									local v1069 = v5:Raycast(v344, v715 - v344, v345);
									v1051 = v1069 == nil;
								end
								if v1051 then
									local v1070 = 0;
									local v1071;
									while true do
										if (v1070 == 0) then
											v1071 = (v899 and (v898 - 1000000)) or v898;
											if (v1071 < v353) then
												local v1114 = 0;
												while true do
													if (v1114 == (489 - (457 + 32))) then
														v353 = v1071;
														v352 = {player=v528.key,screen=v897,worldPos=v715,err=v898};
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
					end
				end
			end
		end
	end
	return v352;
end
local function v70(v354)
	local v355 = 0 + 0;
	local v356;
	while true do
		if (v355 == (1403 - (832 + 570))) then
			return function()
				if (v354 > (0 + 0)) then
					return v356;
				else
					return -v356;
				end
			end();
		end
		if (v355 == 0) then
			if (math.abs(v354) < (1 + 0)) then
				return 0;
			end
			v356 = math.floor(math.abs(v354));
			v355 = 3 - 2;
		end
	end
end
local v71 = 0 + 0;
local v72 = os.clock();
local function v73(v357, v358)
	local v359 = 0;
	local v360;
	local v361;
	local v362;
	local v363;
	local v364;
	local v365;
	local v366;
	local v367;
	local v368;
	local v369;
	local v370;
	local v371;
	local v372;
	local v373;
	while true do
		if (v359 == (801 - (588 + 208))) then
			v371 = v370.Magnitude;
			if (v371 > (175 - 110)) then
				v370 = v370.Unit * (1865 - (884 + 916));
			end
			v26 = v26 + v370;
			v359 = 6;
		end
		if (v359 == (1 - 0)) then
			v362 = tostring(v14.Flags.GameMode or "ปกติ");
			v363 = math.clamp(v14.Flags.Smooth, 0.05 + 0, 654 - (232 + 421));
			if v362:find("โหมด 1", 1890 - (1569 + 320), true) then
				v363 = math.clamp(v14.Flags.Smooth, 0.3 + 0, 0.5 + 0);
			elseif v362:find("โหมด 2", 3 - 2, true) then
				v363 = math.clamp(v14.Flags.Smooth, 0.7, 1);
			end
			v359 = 2;
		end
		if (v359 == (609 - (316 + 289))) then
			v368 = math.clamp(v366 / (117 - 72), 0.45 + 0, 1);
			v369 = (1454 - (666 + 787)) - math.exp(-(v367 * v368) * v361);
			v370 = v365 * math.clamp(v369, 0.05, 425.55 - (360 + 65));
			v359 = 5 + 0;
		end
		if (v359 == 7) then
			v26 = Vector2.new(v26.X, v26.Y - v373);
			if ((v372 ~= 0) or (v373 ~= (254 - (79 + 175)))) then
				v31(v372, v373);
			end
			break;
		end
		if (v359 == 6) then
			v372 = v70(v26.X);
			v26 = Vector2.new(v26.X - v372, v26.Y);
			v373 = v70(v26.Y);
			v359 = 7;
		end
		if (v359 == (2 - 0)) then
			if (v14.Flags.MobileMode and v358.worldPos) then
				local v810 = v357.CFrame.Position;
				local v811 = CFrame.lookAt(v810, v358.worldPos);
				local v812 = ((v14.Flags.GameMode == "ปกติ") and math.clamp(v14.Flags.CameraLerp, 0.05 + 0, 2 - 1)) or v363;
				local v813 = (11 - 5) + (v812 * (921 - (503 + 396)));
				local v814 = (182 - (92 + 89)) - math.exp(-v813 * v361);
				v357.CFrame = v357.CFrame:Lerp(v811, math.clamp(v814, 0.04 - 0, 0.65 + 0));
				return;
			end
			v364 = v357.ViewportSize * (0.5 + 0);
			v365 = v358.screen - v364;
			v359 = 3;
		end
		if (v359 == 0) then
			v360 = os.clock();
			v361 = math.clamp(v360 - v72, 1 / (939 - 699), (1 + 0) / (45 - 25));
			v72 = v360;
			v359 = 1 + 0;
		end
		if ((2 + 1) == v359) then
			v366 = v365.Magnitude;
			if (v366 <= 0.8) then
				local v816 = 0;
				while true do
					if (v816 == 0) then
						v26 = Vector2.zero;
						return;
					end
				end
			end
			v367 = (15 - 10) + (v363 * (3 + 15));
			v359 = 5 - 1;
		end
	end
end
v14.Conns[#v14.Conns + 1] = v1.RenderStepped:Connect(function()
	local v374 = 1244 - (485 + 759);
	local v375;
	local v376;
	local v377;
	while true do
		if (v374 == (6 - 3)) then
			v377 = v69(v375);
			if not v377 then
				v26 = Vector2.zero;
				v27 = nil;
				return;
			end
			v374 = 1193 - (442 + 747);
		end
		if (v374 == 1) then
			if not v375 then
				return;
			end
			v376 = v14.Flags.ShowFOV;
			v374 = 2;
		end
		if (v374 == (1137 - (832 + 303))) then
			if v14.Drawings.fovFrame then
				local v818 = 946 - (88 + 858);
				local v819;
				while true do
					if (v818 == (0 + 0)) then
						v819 = v14.Drawings.fovFrame;
						v819.Visible = v376;
						v818 = 1 + 0;
					end
					if (v818 == (1 + 0)) then
						if v376 then
							v819.Position = UDim2.fromScale(0.5, 789.5 - (766 + 23));
							v819.Size = UDim2.fromOffset(v14.Flags.FOV * (9 - 7), v14.Flags.FOV * 2);
						end
						break;
					end
				end
			end
			if not v40() then
				local v820 = 0;
				while true do
					if (v820 == (0 - 0)) then
						v26 = Vector2.zero;
						v27 = nil;
						v820 = 1;
					end
					if (v820 == (2 - 1)) then
						return;
					end
				end
			end
			v374 = 3;
		end
		if (v374 == (0 - 0)) then
			if not v14.Running then
				return;
			end
			v375 = v5.CurrentCamera;
			v374 = 1074 - (1036 + 37);
		end
		if (v374 == (3 + 1)) then
			v27 = v377.player;
			v73(v375, v377);
			break;
		end
	end
end);
v14.Conns[#v14.Conns + (1 - 0)] = v2.InputBegan:Connect(function(v378, v379)
	if v379 then
		return;
	end
	local v380 = (v378.KeyCode == v24) or ((v35 ~= nil) and (v378.UserInputType == v35));
	if (v380 and (v14.Flags.AimMode == "กดสลับ")) then
		v25 = not v25;
		v26 = Vector2.zero;
		v27 = nil;
	end
end);
v14.Conns[#v14.Conns + 1] = v0.PlayerRemoving:Connect(function(v381)
	local v382 = 0 + 0;
	local v383;
	while true do
		if (v382 == (1480 - (641 + 839))) then
			v383 = v14.ESP[v381];
			if v383 then
				local v821 = 0;
				while true do
					if ((913 - (910 + 3)) == v821) then
						pcall(function()
							v383.hl:Destroy();
						end);
						pcall(function()
							v383.bb:Destroy();
						end);
						v821 = 2 - 1;
					end
					if (1 == v821) then
						if v383.boxFrame then
							pcall(function()
								v383.boxFrame:Destroy();
							end);
						end
						v14.ESP[v381] = nil;
						break;
					end
				end
			end
			break;
		end
	end
end);
local v76 = nil;
local function v77(v384)
	local v385 = 0;
	local v386;
	local v387;
	local v388;
	while true do
		if (v385 == 3) then
			if v55 then
				pcall(function()
					v55.Parent = v388;
				end);
			end
			for v758, v759 in ipairs(v14.ManagedGuis) do
				if (v759 and v759.Parent) then
					pcall(function()
						v759.Parent = v388;
					end);
				end
			end
			break;
		end
		if (v385 == (1684 - (1466 + 218))) then
			v386 = ((type(gethui) == "function") and gethui()) or game:GetService("CoreGui");
			v387 = game:GetService("CoreGui");
			v385 = 1 + 0;
		end
		if (v385 == (1150 - (556 + 592))) then
			if v43 then
				pcall(function()
					v43.Parent = v388;
				end);
			end
			if v46 then
				pcall(function()
					v46.Parent = v388;
				end);
			end
			v385 = 2 + 1;
		end
		if (v385 == 1) then
			v388 = (v384 and v386) or v387;
			if v14.Drawings.fovGui then
				pcall(function()
					v14.Drawings.fovGui.Parent = v388;
				end);
			end
			v385 = 810 - (329 + 479);
		end
	end
end
task.defer(function()
	v77(v14.Flags.Streamproof);
end);
local function v78()
	v14.Flags.PanicState = not v14.Flags.PanicState;
	local v390 = v14.Flags.PanicState;
	if v390 then
		local v675 = 854 - (174 + 680);
		while true do
			if (v675 == (6 - 4)) then
				if v14.Drawings.fovFrame then
					v14.Drawings.fovFrame.Visible = false;
				end
				for v857, v858 in pairs(v14.ESP) do
					pcall(function()
						v858.hl.Enabled = false;
						v858.bb.Enabled = false;
						if v858.boxFrame then
							v858.boxFrame.Visible = false;
						end
					end);
				end
				for v859, v860 in pairs(v14.NpcESP) do
					pcall(function()
						local v905 = 0 - 0;
						while true do
							if (v905 == (0 + 0)) then
								v860.hl.Enabled = false;
								v860.bb.Enabled = false;
								break;
							end
						end
					end);
				end
				for v861, v862 in ipairs(v14.ManagedGuis) do
					if (v862 and v862.Parent) then
						pcall(function()
							v862.Enabled = false;
						end);
					end
				end
				break;
			end
			if (v675 == (739 - (396 + 343))) then
				v76 = {Aimbot=v14.Flags.Aimbot,ShowFOV=v14.Flags.ShowFOV,ESP=v14.Flags.ESP,NpcESP=v14.Flags.NpcESP,BossESP=v14.Flags.BossESP,WalkSpeed=v14.Flags.WalkSpeed,InfStamina=v14.Flags.InfStamina};
				v14.Flags.Aimbot = false;
				v14.Flags.ShowFOV = false;
				v14.Flags.ESP = false;
				v675 = 1;
			end
			if ((1 + 0) == v675) then
				v14.Flags.NpcESP = false;
				v14.Flags.BossESP = false;
				v14.Flags.WalkSpeed = 16;
				v14.Flags.InfStamina = false;
				v675 = 2;
			end
		end
	else
		local v676 = 0;
		while true do
			if ((1477 - (29 + 1448)) == v676) then
				if v76 then
					for v961, v962 in pairs(v76) do
						v14.Flags[v961] = v962;
					end
					v76 = nil;
				end
				for v863, v864 in ipairs(v14.ManagedGuis) do
					if (v864 and v864.Parent) then
						pcall(function()
							v864.Enabled = true;
						end);
					end
				end
				break;
			end
		end
	end
end
v14.Conns[#v14.Conns + 1] = v2.InputBegan:Connect(function(v391, v392)
	local v393 = 0;
	while true do
		if (v393 == (1389 - (135 + 1254))) then
			if v392 then
				return;
			end
			if (v391.KeyCode == Enum.KeyCode.End) then
				v78();
			end
			break;
		end
	end
end);
v14.Conns[#v14.Conns + (3 - 2)] = v6.Idled:Connect(function()
	if (not v14.Running or not v14.Flags.AntiAFK) then
		return;
	end
	pcall(function()
		local v530 = 0 - 0;
		local v531;
		while true do
			if (v530 == (0 + 0)) then
				v531 = game:GetService("VirtualUser");
				v531:CaptureController();
				v530 = 1528 - (389 + 1138);
			end
			if (v530 == (575 - (102 + 472))) then
				v531:ClickButton2(Vector2.new());
				break;
			end
		end
	end);
end);
v7[v9] = function()
	v14.Running = false;
	for v532, v533 in ipairs(v14.Conns) do
		pcall(function()
			v533:Disconnect();
		end);
	end
	table.clear(v14.Conns);
	if v14.Drawings.fovGui then
		pcall(function()
			v14.Drawings.fovGui:Destroy();
		end);
	end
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
	for v534, v535 in ipairs(v14.ManagedGuis) do
		if (v535 and v535.Parent) then
			pcall(function()
				v535:Destroy();
			end);
		end
	end
	table.clear(v14.ManagedGuis);
end;
task.spawn(function()
	while v14.Running do
		local v536 = 0 + 0;
		while true do
			if (v536 == 1) then
				task.wait(0.05 + 0);
				break;
			end
			if ((0 + 0) == v536) then
				pcall(v54);
				pcall(v59);
				v536 = 1546 - (320 + 1225);
			end
		end
	end
end);
v14.Conns[#v14.Conns + (1 - 0)] = v1.Heartbeat:Connect(function(v395)
	if not v14.Running then
		return;
	end
	if (v14.Flags.WalkSpeed <= 16) then
		return;
	end
	local v396 = v6.Character;
	local v397 = v396 and v396:FindFirstChildOfClass("Humanoid");
	local v398 = v396 and v396:FindFirstChild("HumanoidRootPart");
	if (v397 and v398 and (v397.MoveDirection.Magnitude > 0)) then
		local v677 = 0;
		local v678;
		while true do
			if (v677 == (0 + 0)) then
				v678 = math.clamp((v14.Flags.WalkSpeed - (1480 - (157 + 1307))) * 0.08, 0, 1860.2 - (821 + 1038));
				v398.CFrame = v398.CFrame + (v397.MoveDirection * v678 * v395);
				break;
			end
		end
	end
end);
local v80 = {};
local function v81()
	local v399 = 0 - 0;
	while true do
		if (v399 == (0 + 0)) then
			table.clear(v80);
			if ((type(getgc) ~= "function") or (type(debug) ~= "table") or (type(debug.getupvalues) ~= "function")) then
				return;
			end
			v399 = 1 - 0;
		end
		if (v399 == (1 + 0)) then
			for v760, v761 in ipairs(getgc(false)) do
				if ((type(v761) == "function") and (not iscclosure or not iscclosure(v761))) then
					local v865 = 0 - 0;
					local v866;
					local v867;
					while true do
						if (v865 == (1027 - (834 + 192))) then
							if (v867:find("MovementController", 1 + 0, true) or v867:find("SoundController", 1 + 0, true)) then
								local v1015 = 0 + 0;
								local v1016;
								local v1017;
								while true do
									if (v1015 == (0 - 0)) then
										v1016, v1017 = pcall(debug.getupvalues, v761);
										if (v1016 and (type(v1017) == "table")) then
											for v1106, v1107 in pairs(v1017) do
												if ((type(v1107) == "number") and (v1107 >= (304 - (300 + 4))) and (v1107 <= (27 + 73)) and ((v1106 == 1) or (v1106 == (5 - 3)))) then
													v80[#v80 + (363 - (112 + 250))] = {fn=v761,idx=v1106};
												end
											end
										end
										break;
									end
								end
							end
							break;
						end
						if (v865 == (0 + 0)) then
							v866 = debug.getinfo and debug.getinfo(v761, "S");
							v867 = (v866 and v866.short_src) or "";
							v865 = 2 - 1;
						end
					end
				end
			end
			break;
		end
	end
end
task.spawn(function()
	while v14.Running do
		local v537 = 0 + 0;
		while true do
			if (v537 == 0) then
				if v14.Flags.InfStamina then
					pcall(v81);
				end
				task.wait(4 + 2);
				break;
			end
		end
	end
end);
v14.Conns[#v14.Conns + 1 + 0] = v1.RenderStepped:Connect(function()
	if (not v14.Running or not v14.Flags.InfStamina) then
		return;
	end
	if ((type(debug) == "table") and (type(debug.setupvalue) == "function")) then
		for v723, v724 in ipairs(v80) do
			local v725 = 0;
			local v726;
			local v727;
			while true do
				if (v725 == (0 + 0)) then
					v726, v727 = pcall(debug.getupvalue, v724.fn, v724.idx);
					if (v726 and (type(v727) == "number") and (v727 < (75 + 25))) then
						pcall(debug.setupvalue, v724.fn, v724.idx, 1514 - (1001 + 413));
					end
					break;
				end
			end
		end
	end
end);
local v82 = {"med","kit","bandage","heal","potion","drink","soda","water","food","bean","pain","pill","syringe","morphine","antibiotic","ยา","ผ้าพันแผล","น้ำ","อาหาร","กล่องพยาบาล"};
local function v83()
	local v400 = v6.Character;
	local v401 = v6:FindFirstChildOfClass("Backpack");
	if not v400 then
		return nil;
	end
	for v538, v539 in ipairs(v400:GetChildren()) do
		if v539:IsA("Tool") then
			local v728 = v539.Name:lower();
			for v762, v763 in ipairs(v82) do
				if v728:find(v763, 1, true) then
					return v539, true;
				end
			end
		end
	end
	if v401 then
		for v729, v730 in ipairs(v401:GetChildren()) do
			if v730:IsA("Tool") then
				local v830 = v730.Name:lower();
				for v868, v869 in ipairs(v82) do
					if v830:find(v869, 1, true) then
						return v730, false;
					end
				end
			end
		end
	end
	return nil;
end
task.spawn(function()
	local v402 = game:GetService("VirtualInputManager");
	local v403 = 0;
	while v14.Running do
		if v14.Flags.AutoAction then
			local v731 = 1236 - (298 + 938);
			local v732;
			local v733;
			while true do
				if (v731 == (1259 - (233 + 1026))) then
					v732 = v6.Character;
					v733 = v732 and v732:FindFirstChildOfClass("Humanoid");
					v731 = 1667 - (636 + 1030);
				end
				if (v731 == (1 + 0)) then
					if (v733 and (v733.Health > (0 + 0)) and (v733.MaxHealth > 0)) then
						local v964 = (v733.Health / v733.MaxHealth) * (30 + 70);
						if ((v964 <= v14.Flags.ActionThreshold) and ((os.clock() - v403) >= v14.Flags.HealCooldown)) then
							v403 = os.clock();
							if (v14.Flags.AutoHealKey and (v14.Flags.AutoHealKey ~= "None")) then
								local v1052, v1053 = pcall(function()
									return Enum.KeyCode[v14.Flags.AutoHealKey];
								end);
								if (v1052 and v1053) then
									pcall(function()
										v402:SendKeyEvent(true, v1053, false, game);
										task.wait(0.05 + 0);
										v402:SendKeyEvent(false, v1053, false, game);
									end);
								end
							end
							local v1005, v1006 = v83();
							if v1005 then
								local v1054 = v732:FindFirstChildOfClass("Tool");
								if not v1006 then
									v733:EquipTool(v1005);
									task.wait(221.15 - (55 + 166));
								end
								if (v1005.Parent == v732) then
									pcall(function()
										v1005:Activate();
									end);
									task.wait(0.25 + 0);
								end
								if (v1054 and (v1054.Parent == v6:FindFirstChildOfClass("Backpack"))) then
									v733:EquipTool(v1054);
								end
							end
						end
					end
					break;
				end
			end
		end
		task.wait(0.2 + 0);
	end
end);
v14.NpcTargets = {};
local function v85()
	local v404 = 0 - 0;
	local v405;
	local v406;
	while true do
		if (v404 == (298 - (36 + 261))) then
			v406 = v5:FindFirstChild("WarZBossHitProxies");
			if v406 then
				for v871, v872 in ipairs(v406:GetChildren()) do
					if v872:IsA("BasePart") then
						v405[#v405 + (1 - 0)] = {part=v872,boss=true};
					end
				end
			end
			v404 = 1370 - (34 + 1334);
		end
		if (v404 == (1 + 1)) then
			return v405;
		end
		if (v404 == (0 + 0)) then
			v405 = {};
			for v764, v765 in ipairs(v5:GetDescendants()) do
				if (v765:IsA("Model") and (v765 ~= v6.Character)) then
					local v873 = 1283 - (1035 + 248);
					local v874;
					local v875;
					local v876;
					local v877;
					while true do
						if (1 == v873) then
							v876 = v765:GetAttribute("WarZZombiePlacement");
							v877 = v765:GetAttribute("StatId");
							v873 = 23 - (20 + 1);
						end
						if (v873 == (2 + 0)) then
							if ((v875 ~= nil) or (v876 == true) or (v874 == "SuperZombie") or (v877 == (20526 - (134 + 185)))) then
								v405[#v405 + 1] = {model=v765,boss=((v874 == "SuperZombie") or (v877 == 20207))};
							end
							break;
						end
						if (v873 == 0) then
							v874 = v765:GetAttribute("Variant");
							v875 = v765:GetAttribute("WarZZombieId");
							v873 = 1134 - (549 + 584);
						end
					end
				end
			end
			v404 = 686 - (314 + 371);
		end
	end
end
task.spawn(function()
	while v14.Running do
		local v540 = 0 - 0;
		while true do
			if (v540 == (968 - (478 + 490))) then
				if (v14.Flags.NpcESP or v14.Flags.BossESP) then
					local v878 = 0;
					local v879;
					local v880;
					while true do
						if (v878 == 0) then
							v879, v880 = pcall(v85);
							if v879 then
								v14.NpcTargets = v880;
							end
							break;
						end
					end
				end
				task.wait(0.5 + 0);
				break;
			end
		end
	end
end);
local function v86(v407, v408, v409)
	local v410 = 0;
	local v411;
	local v412;
	local v413;
	local v414;
	local v415;
	while true do
		if (v410 == (1172 - (786 + 386))) then
			v411 = v407 and v407[v408];
			if (type(v411) ~= "function") then
				return nil;
			end
			v410 = 3 - 2;
		end
		if ((1382 - (1055 + 324)) == v410) then
			warn("[ClientUI] widget " .. v408 .. " ล้มเหลว: " .. tostring(v413));
			return nil;
		end
		if (v410 == (1341 - (1093 + 247))) then
			v412, v413 = pcall(v411, v407, v409);
			if (v412 and (v413 ~= nil)) then
				return v413;
			end
			v410 = 2;
		end
		if (2 == v410) then
			v414, v415 = pcall(v411, v407, v409.Name or v409.Text or v408, v409);
			if v414 then
				return v415;
			end
			v410 = 3 + 0;
		end
	end
end
local function v87(v416, v417, ...)
	local v418 = 0 + 0;
	local v419;
	local v420;
	while true do
		if (v418 == 1) then
			return v419;
		end
		if (v418 == 0) then
			v419, v420 = pcall(v417, ...);
			if not v419 then
				warn("[ClientUI] " .. v416 .. ": " .. tostring(v420));
				v18(v416 .. " ล้มเหลว: " .. tostring(v420));
			end
			v418 = 3 - 2;
		end
	end
end
local v88 = {};
local v89, v90, v91 = 0, 0, os.clock();
local v92;
local function v93()
	local v421 = 0 - 0;
	local v422;
	local v423;
	while true do
		if (v421 == (0 - 0)) then
			v422, v423 = pcall(identifyexecutor);
			return (v422 and (type(v423) == "string") and v423) or "Unknown";
		end
	end
end
local function v94()
	local v424 = 0 - 0;
	local v425;
	local v426;
	while true do
		if (v424 == (0 + 0)) then
			v425, v426 = pcall(function()
				return v3.Network.ServerStatsItem["Data Ping"]:GetValue();
			end);
			return (v425 and math.floor(v426)) or (0 - 0);
		end
	end
end
local function v95()
	local v427 = 0 - 0;
	local v428;
	local v429;
	local v430;
	local v431;
	while true do
		if (v427 == 2) then
			v431 = nil;
			if (v429 and v430) then
				local v831 = v430.Position;
				local v832 = (v429.UseJumpPower and v429.JumpPower) or v429.JumpHeight;
				v431 = {("%s: %d / %d"):format("Health / เลือด", math.floor(v429.Health), math.floor(v429.MaxHealth)),("%s: %d"):format("Speed / ความเร็ว", math.floor(v429.WalkSpeed)),("%s: %d"):format("Jump / กระโดด", math.floor(v832)),("%s: %d, %d, %d"):format("Position / ตำแหน่ง", math.floor(v831.X), math.floor(v831.Y), math.floor(v831.Z)),("%s: %s"):format("State / สถานะ", v429:GetState().Name)};
			else
				v431 = {"No character (respawning) / ไม่มีตัวละคร"};
			end
			v427 = 1 + 2;
		end
		if (v427 == (12 - 9)) then
			v88.Character:SetContent(table.concat(v431, "\n"));
			v88.Server:SetContent(table.concat({("FPS: %d"):format(v90),("Ping: %d ms"):format(v94()),("%s: %d / %d"):format("Players / ผู้เล่น", #v0:GetPlayers(), v0.MaxPlayers),("%s: %s"):format("Team / ทีม", (v6.Team and v6.Team.Name) or "-")}, "\n"));
			break;
		end
		if (v427 == (1268 - (1249 + 19))) then
			if not (v88.Character and v88.Server) then
				return;
			end
			v428 = v6.Character;
			v427 = 1;
		end
		if (v427 == (1 + 0)) then
			v429 = v428 and v428:FindFirstChildOfClass("Humanoid");
			v430 = v428 and v428:FindFirstChild("HumanoidRootPart");
			v427 = 2;
		end
	end
end
local function v96(v432)
	local v433 = 0 - 0;
	local v434;
	while true do
		if (v433 == 1) then
			for v766, v767 in ipairs({"Expand","Open","SetOpen","SetExpanded"}) do
				if (type(v434[v767]) == "function") then
					if pcall(v434[v767], v434, true) then
						break;
					end
				end
			end
			pcall(function()
				v434.Collapsed = false;
			end);
			break;
		end
		if ((0 + 0) == v433) then
			v434 = v432:AddLeftGroupbox(v22("Account", "บัญชี"), "star");
			v434:AddParagraph({Title=(v6.DisplayName .. " (@" .. v6.Name .. ")"),Content=table.concat({("UserId: " .. tostring(v6.UserId)),("Account age / อายุบัญชี: " .. tostring(v6.AccountAge) .. " days / วัน"),("Membership / สมาชิก: " .. v6.MembershipType.Name),("Executor / ตัวรัน: " .. v93())}, "\n")});
			v433 = 1;
		end
	end
end
local function v97(v435)
	local v436 = v435:AddLeftGroupbox(v22("Character", "ตัวละคร"), "star");
	v88.Character = v436:AddParagraph({Title=v22("Live", "สด"),Content="-"});
end
local function v98(v438)
	local v439 = v438:AddRightGroupbox(v22("Server", "เซิร์ฟเวอร์"), "eye");
	local v440 = v439:AddParagraph({Title=("Place " .. tostring(game.PlaceId)),Content=table.concat({("PlaceId: " .. tostring(game.PlaceId)),("GameId: " .. tostring(game.GameId)),("JobId: " .. (((game.JobId ~= "") and game.JobId) or "-"))}, "\n")});
	v88.Server = v439:AddParagraph({Title=v22("Live", "สด"),Content="-"});
	task.spawn(function()
		local v541 = 0 - 0;
		local v542;
		local v543;
		while true do
			if (v541 == (0 - 0)) then
				v542, v543 = pcall(function()
					return v4:GetProductInfo(game.PlaceId);
				end);
				if (v542 and v543 and v543.Name and v440.SetTitle) then
					pcall(v440.SetTitle, v440, v543.Name);
				end
				break;
			end
		end
	end);
end
local function v99(v442)
	local v443 = v442:AddTab(v22("Mode", "กระสุนดูดหัว"), "star", v22("Mode & Target Settings", "ตั้งค่าโหมดและเป้าหมาย"));
	local v444 = v443:AddLeftGroupbox(v22("Target Mode", "กระสุนดูดหัว"), "star");
	local v445 = v443:AddRightGroupbox(v22("Options", "ตัวเลือกเพิ่มเติม"), "eye");
	local v446 = {"ปกติ","โหมด 1 ค่า0.3-0.5","โหมด 2 ค่า0.7-1.0"};
	v86(v444, "AddDropdown", {Name=v22("Operation Mode", "โหมดการทำงาน"),Text=v22("Operation Mode", "โหมดการทำงาน"),Options=v446,Values=v446,Default=v14.Flags.GameMode,Callback=function(v544)
		v14.Flags.GameMode = v544;
		if tostring(v544):find("โหมด 1", 1 + 0, true) then
			v14.Flags.Aimbot = true;
			v14.Flags.Smooth = 0.4 - 0;
			v14.Flags.CameraLerp = 0.4;
		elseif tostring(v544):find("โหมด 2", 3 - 2, true) then
			local v833 = 513 - (203 + 310);
			while true do
				if (v833 == (1993 - (1238 + 755))) then
					v14.Flags.Aimbot = true;
					v14.Flags.Smooth = 0.85 + 0;
					v833 = 1;
				end
				if (v833 == (1535 - (709 + 825))) then
					v14.Flags.CameraLerp = 0.85 - 0;
					break;
				end
			end
		end
	end});
	v86(v444, "AddToggle", {Name=v22("Players", "ผู้เล่น (Players)"),Text=v22("Players", "ผู้เล่น (Players)"),Default=v14.Flags.TargetPlayers,Callback=function(v546)
		v14.Flags.TargetPlayers = v546;
	end});
	v86(v444, "AddToggle", {Name=v22("NPC / Monsters", "มอนสเตอร์ทั่วไป"),Text=v22("NPC / Monsters", "มอนสเตอร์ทั่วไป"),Default=v14.Flags.TargetNPC,Callback=function(v548)
		v14.Flags.TargetNPC = v548;
	end});
	v86(v444, "AddToggle", {Name=v22("Bosses", "บอส (Bosses)"),Text=v22("Bosses", "บอส (Bosses)"),Default=v14.Flags.TargetBoss,Callback=function(v550)
		v14.Flags.TargetBoss = v550;
	end});
	v86(v445, "AddToggle", {Name=v22("Ignore Shield", "ข้ามส่วนที่เป็นโล่"),Text=v22("Ignore Shield", "ข้ามส่วนที่เป็นโล่"),Default=v14.Flags.IgnoreShield,Callback=function(v552)
		v14.Flags.IgnoreShield = v552;
	end});
	v86(v445, "AddToggle", {Name=v22("Team Check", "เช็กทีมเดียวกัน"),Text=v22("Team Check", "เช็กทีมเดียวกัน"),Default=v14.Flags.TeamCheck,Callback=function(v554)
		v14.Flags.TeamCheck = v554;
	end});
end
local function v100(v447)
	local v448 = v447:AddTab(v22("Aimbot", "ล็อคหัว"), "star", v22("Aim assist & FOV", "ช่วยเล็งและวง FOV"));
	local v449 = v448:AddLeftGroupbox(v22("Aim", "ตั้งค่าการล็อคเป้า"), "star");
	local v450 = v448:AddRightGroupbox(v22("Accuracy", "ความแม่นยำ"), "eye");
	v86(v449, "AddToggle", {Name=v22("Enable Aimbot", "เปิดใช้งานล็อคหัว"),Text=v22("Enable Aimbot", "เปิดใช้งานล็อคหัว"),Description="เล็งเป้าอัตโนมัติเข้าไปที่จุดที่เลือก",Desc="เล็งเป้าอัตโนมัติเข้าไปที่จุดที่เลือก",Default=false,Callback=function(v556)
		v14.Flags.Aimbot = v556;
	end});
	v86(v449, "AddDropdown", {Name=v22("Mode", "โหมดการทำงาน"),Text=v22("Mode", "โหมดการทำงาน"),Description="กดค้าง = ต้องกดปุ่มค้างไว้ / กดสลับ = กดครั้งเดียวเปิด-ปิด",Desc="กดค้าง = ต้องกดปุ่มค้างไว้ / กดสลับ = กดครั้งเดียวเปิด-ปิด",Options={"กดค้าง","กดสลับ"},Values={"กดค้าง","กดสลับ"},Default="กดค้าง",Callback=function(v558)
		v14.Flags.AimMode = v558;
		v25 = false;
		v26 = Vector2.zero;
	end});
	v86(v449, "AddDropdown", {Name=v22("Aim Button", "ปุ่มที่ใช้ล็อค"),Text=v22("Aim Button", "ปุ่มที่ใช้ล็อค"),Description="คลิกซ้าย / คลิกขวา / ปุ่มกลาง / ปุ่มข้างเมาส์",Desc="คลิกซ้าย / คลิกขวา / ปุ่มกลาง / ปุ่มข้างเมาส์",Options=v33,Values=v33,Default="คลิกขวา",Callback=function(v561)
		local v562 = 0;
		while true do
			if (v562 == (864 - (196 + 668))) then
				v14.Flags.Button = v561;
				v36();
				v562 = 3 - 2;
			end
			if (v562 == (1 - 0)) then
				v25 = false;
				v26 = Vector2.zero;
				break;
			end
		end
	end});
	v86(v449, "AddKeybind", {Name=v22("Backup Key", "ปุ่มสำรอง (คีย์บอร์ด)"),Text=v22("Backup Key", "ปุ่มสำรอง (คีย์บอร์ด)"),Description="ใช้ได้ตลอดเวลาแม้เลือกปุ่มเมาส์",Desc="ใช้ได้ตลอดเวลาแม้เลือกปุ่มเมาส์",Default=Enum.KeyCode.E,Callback=function(v563)
		if ((typeof(v563) == "EnumItem") and (v563.EnumType == Enum.KeyCode)) then
			v24 = v563;
		elseif ((typeof(v563) == "string") and Enum.KeyCode[v563]) then
			v24 = Enum.KeyCode[v563];
		end
		v25 = false;
	end});
	v86(v449, "AddToggle", {Name=v22("Show FOV Circle", "แสดงวง FOV"),Text=v22("Show FOV Circle", "แสดงวง FOV"),Description="เปิด-ปิดการแสดงวง FOV อิสระ",Desc="เปิด-ปิดการแสดงวง FOV อิสระ",Default=true,Callback=function(v564)
		v14.Flags.ShowFOV = v564;
	end});
	v86(v450, "AddSlider", {Name=v22("FOV Radius", "รัศมีวง FOV"),Text=v22("FOV Radius", "รัศมีวง FOV"),Min=20,Max=(1233 - (171 + 662)),Step=5,Rounding=0,Default=(253 - (4 + 89)),Suffix=" px",Callback=function(v566)
		v14.Flags.FOV = v566;
	end});
	v86(v450, "AddSlider", {Name=v22("Aim Speed", "ความเร็วเล็ง"),Text=v22("Aim Speed", "ความเร็วเล็ง"),Description="ยิ่งสูงยิ่งเร็ว แต่ถ้าสูงเกินจะแกว่ง",Desc="ยิ่งสูงยิ่งเร็ว แต่ถ้าสูงเกินจะแกว่ง",Min=0.1,Max=(3 - 2),Step=0.05,Rounding=(1 + 1),Default=(0.85 - 0),Callback=function(v568)
		v14.Flags.Smooth = v568;
	end});
	v86(v450, "AddSlider", {Name=v22("Max Distance", "ระยะเล็งสูงสุด"),Text=v22("Max Distance", "ระยะเล็งสูงสุด"),Min=50,Max=(589 + 911),Step=(1511 - (35 + 1451)),Rounding=(1453 - (28 + 1425)),Default=(2593 - (941 + 1052)),Suffix=" studs",Callback=function(v570)
		v14.Flags.MaxDist = v570;
	end});
	v86(v450, "AddDropdown", {Name=v22("Target Part", "จุดเล็ง"),Text=v22("Target Part", "จุดเล็ง"),Description="หัว = แม่นที่สุด (เล็งกลางหัว)",Desc="หัว = แม่นที่สุด (เล็งกลางหัว)",Options={"หัว","คอ","อก"},Values={"หัว","คอ","อก"},Default="หัว",Callback=function(v572)
		v14.Flags.Part = v572;
	end});
	v86(v450, "AddSlider", {Name=v22("Height Offset", "ปรับความสูงจุดเล็ง"),Text=v22("Height Offset", "ปรับความสูงจุดเล็ง"),Description="ค่าบวก = เล็งสูงขึ้น / ค่าลบ = เล็งต่ำลง",Desc="ค่าบวก = เล็งสูงขึ้น / ค่าลบ = เล็งต่ำลง",Min=-1,Max=(2 - 0),Step=(0.05 + 0),Rounding=2,Default=(297 - (45 + 252)),Callback=function(v574)
		v14.Flags.HeightOffset = v574;
	end});
	v86(v450, "AddToggle", {Name=v22("Wall Check", "เช็คกำแพง"),Text=v22("Wall Check", "เช็คกำแพง"),Description="ไม่เล็งทะลุกำแพง",Desc="ไม่เล็งทะลุกำแพง",Default=true,Callback=function(v576)
		v14.Flags.WallCheck = v576;
	end});
	v86(v450, "AddToggle", {Name=v22("Prediction", "คำนวณล่วงหน้า"),Text=v22("Prediction", "คำนวณล่วงหน้า"),Description="นำเป้าตามความเร็วของเป้าหมาย",Desc="นำเป้าตามความเร็วของเป้าหมาย",Default=true,Callback=function(v578)
		v14.Flags.Prediction = v578;
	end});
	v86(v450, "AddSlider", {Name=v22("Bullet Speed", "ความเร็วกระสุน"),Text=v22("Bullet Speed", "ความเร็วกระสุน"),Min=100,Max=(2969 + 31),Step=50,Rounding=(0 + 0),Default=900,Callback=function(v580)
		v14.Flags.BulletSpeed = v580;
	end});
	v86(v450, "AddToggle", {Name=v22("Sticky Target", "ล็อคเป้าเดิม"),Text=v22("Sticky Target", "ล็อคเป้าเดิม"),Description="ไม่สลับไปเป้าอื่นระหว่างเล็ง",Desc="ไม่สลับไปเป้าอื่นระหว่างเล็ง",Default=true,Callback=function(v582)
		v14.Flags.Sticky = v582;
	end});
	v86(v449, "AddToggle", {Name=v22("Mobile Mode", "โหมดมือถือ (หมุนกล้อง)"),Text=v22("Mobile Mode", "โหมดมือถือ (หมุนกล้อง)"),Default=v14.Flags.MobileMode,Callback=function(v584)
		v14.Flags.MobileMode = v584;
	end});
	v86(v449, "AddDropdown", {Name=v22("Mobile Trigger", "รูปแบบการทำงานมือถือ"),Text=v22("Mobile Trigger", "รูปแบบการทำงานมือถือ"),Options={"แตะหน้าจอค้าง","เปิดตลอดเวลา","กดซูมเพื่อล็อค"},Values={"แตะหน้าจอค้าง","เปิดตลอดเวลา","กดซูมเพื่อล็อค"},Default=v14.Flags.MobileTrigger,Callback=function(v586)
		v14.Flags.MobileTrigger = v586;
	end});
	v86(v450, "AddSlider", {Name=v22("Camera Smoothness", "ความนุ่มนวลกล้อง (มือถือ)"),Text=v22("Camera Smoothness", "ความนุ่มนวลกล้อง (มือถือ)"),Min=0.05,Max=(1 - 0),Step=(0.05 - 0),Rounding=(1965 - (556 + 1407)),Default=v14.Flags.CameraLerp,Callback=function(v588)
		v14.Flags.CameraLerp = v588;
	end});
end
local function v101(v451)
	local v452 = v451:AddTab(v22("ESP", "ESP"), "eye", v22("Player ESP", "มองเห็นผู้เล่น"));
	local v453 = v452:AddLeftGroupbox(v22("Players", "มองเห็นผู้เล่น"), "eye");
	local v454 = v452:AddRightGroupbox(v22("Info", "ข้อมูล"), "star");
	v86(v453, "AddToggle", {Name=v22("Enable ESP", "เปิด ESP ผู้เล่น"),Text=v22("Enable ESP", "เปิด ESP ผู้เล่น"),Default=true,Callback=function(v590)
		v14.Flags.ESP = v590;
	end});
	v86(v453, "AddToggle", {Name=v22("Box", "กล่องรอบตัว"),Text=v22("Box", "กล่องรอบตัว"),Default=true,Callback=function(v592)
		v14.Flags.ESPBox = v592;
	end});
	v86(v453, "AddToggle", {Name=v22("Name", "ชื่อผู้เล่น"),Text=v22("Name", "ชื่อผู้เล่น"),Default=true,Callback=function(v594)
		v14.Flags.ESPName = v594;
	end});
	v86(v453, "AddToggle", {Name=v22("Health", "หลอดเลือด"),Text=v22("Health", "หลอดเลือด"),Default=true,Callback=function(v596)
		v14.Flags.ESPHealth = v596;
	end});
	v86(v453, "AddToggle", {Name=v22("Distance", "ระยะทาง"),Text=v22("Distance", "ระยะทาง"),Default=true,Callback=function(v598)
		v14.Flags.ESPDist = v598;
	end});
	v86(v453, "AddSlider", {Name=v22("Max ESP Distance", "ระยะ ESP สูงสุด"),Text=v22("Max ESP Distance", "ระยะ ESP สูงสุด"),Min=(1306 - (741 + 465)),Max=2000,Step=50,Rounding=(465 - (170 + 295)),Default=(422 + 378),Suffix=" studs",Callback=function(v600)
		v14.Flags.ESPMaxDist = v600;
	end});
	v86(v454, "AddParagraph", {Title=v22("ESP", "ESP"),Content="แสดงชื่อ ระยะทาง หลอดเลือด และกล่องรอบตัวผู้เล่นที่ยังมีชีวิต\nESP shows name, distance, health bar and box for alive players."});
	local v455 = v452:AddRightGroupbox(v22("2D Radar", "เรด้ารอบตัว (2D Radar)"), "eye");
	v86(v455, "AddToggle", {Name=v22("Enable Radar", "เปิดเรด้ารอบตัว"),Text=v22("Enable Radar", "เปิดเรด้ารอบตัว"),Default=v14.Flags.Radar,Callback=function(v602)
		v14.Flags.Radar = v602;
	end});
	v86(v455, "AddToggle", {Name=v22("Show Players on Radar", "แสดงผู้เล่นบนเรดาร์ (สีแดง)"),Text=v22("Show Players on Radar", "แสดงผู้เล่นบนเรดาร์ (สีแดง)"),Default=v14.Flags.RadarPlayers,Callback=function(v604)
		v14.Flags.RadarPlayers = v604;
	end});
	v86(v455, "AddToggle", {Name=v22("Show NPC / Boss on Radar", "แสดงซอมบี้ & บอส (เขียว/ทอง)"),Text=v22("Show NPC / Boss on Radar", "แสดงซอมบี้ & บอส (เขียว/ทอง)"),Default=v14.Flags.RadarNpc,Callback=function(v606)
		v14.Flags.RadarNpc = v606;
	end});
	v86(v455, "AddSlider", {Name=v22("Radar Range", "ระยะสแกนเรดาร์ (ม.)"),Text=v22("Radar Range", "ระยะสแกนเรดาร์ (ม.)"),Min=(92 + 8),Max=(2462 - 1462),Step=(42 + 8),Rounding=(0 + 0),Default=v14.Flags.RadarRange,Callback=function(v608)
		v14.Flags.RadarRange = v608;
	end});
	v86(v455, "AddSlider", {Name=v22("Radar Size", "ขนาดวงเรดาร์บนจอ"),Text=v22("Radar Size", "ขนาดวงเรดาร์บนจอ"),Min=100,Max=(148 + 112),Step=(1240 - (957 + 273)),Rounding=0,Default=v14.Flags.RadarSize,Callback=function(v610)
		v14.Flags.RadarSize = v610;
	end});
end
local function v102(v456)
	local v457 = v456:AddTab(v22("NPC & Boss", "มอนสเตอร์ & บอส"), "eye", v22("NPC & Boss Detection", "ตรวจจับมอนสเตอร์และบอส"));
	local v458 = v457:AddLeftGroupbox(v22("Detection", "การตรวจจับ"), "eye");
	local v459 = v457:AddRightGroupbox(v22("Display", "การแสดงผล"), "star");
	v86(v458, "AddToggle", {Name=v22("NPC / Zombie", "ตรวจจับซอมบี้ / มอนสเตอร์"),Text=v22("NPC / Zombie", "ตรวจจับซอมบี้ / มอนสเตอร์"),Default=false,Callback=function(v612)
		v14.Flags.NpcESP = v612;
	end});
	v86(v458, "AddToggle", {Name=v22("Boss", "ตรวจจับบอส"),Text=v22("Boss", "ตรวจจับบอส"),Default=false,Callback=function(v614)
		v14.Flags.BossESP = v614;
	end});
	v86(v459, "AddToggle", {Name=v22("Show HP", "แสดงหลอดเลือด"),Text=v22("Show HP", "แสดงหลอดเลือด"),Default=false,Callback=function(v616)
		v14.Flags.NpcShowHP = v616;
	end});
	v86(v459, "AddToggle", {Name=v22("Show Distance", "แสดงระยะทาง"),Text=v22("Show Distance", "แสดงระยะทาง"),Default=false,Callback=function(v618)
		v14.Flags.NpcShowDist = v618;
	end});
	v86(v459, "AddToggle", {Name=v22("Show Name", "แสดงชื่อ"),Text=v22("Show Name", "แสดงชื่อ"),Default=false,Callback=function(v620)
		v14.Flags.NpcShowName = v620;
	end});
	v86(v459, "AddSlider", {Name=v22("NPC / Boss ESP Distance", "ระยะมองซอมบี้ / บอส (ม.)"),Text=v22("NPC / Boss ESP Distance", "ระยะมองซอมบี้ / บอส (ม.)"),Min=(14 + 36),Max=2000,Step=(21 + 29),Rounding=0,Default=v14.Flags.NpcMaxDist,Callback=function(v622)
		v14.Flags.NpcMaxDist = v622;
	end});
end
local function v103(v460)
	local v461 = v460:AddTab(v22("Move & Auto", "ฟังชั่นเพิ่มเติม"), "star", v22("Speed & Auto Trigger", "ความเร็วและระบบอัตโนมัติ"));
	local v462 = v461:AddLeftGroupbox(v22("Movement", "ฟังชั่นเพิ่มเติม"), "star");
	local v463 = v461:AddRightGroupbox(v22("Auto Action", "ระบบอัตโนมัติ"), "eye");
	v86(v462, "AddSlider", {Name=v22("WalkSpeed [Risky]", "ความเร็วเดิน [เสี่ยงแบน]"),Text=v22("WalkSpeed [Risky]", "ความเร็วเดิน [เสี่ยงแบน]"),Description="ค่าเกิน 22 อาจถูกระบบเช็กพิกัดของเซิร์ฟเวอร์แบน",Desc="ค่าเกิน 22 อาจถูกระบบเช็กพิกัดของเซิร์ฟเวอร์แบน",Min=(60 - 44),Max=(84 - 52),Step=1,Rounding=(0 - 0),Default=(79 - 63),Callback=function(v624)
		v14.Flags.WalkSpeed = v624;
	end});
	v86(v462, "AddToggle", {Name=v22("Infinite Stamina [Risky]", "วิ่งได้ไม่จำกัด [เสี่ยงแบน]"),Text=v22("Infinite Stamina [Risky]", "วิ่งได้ไม่จำกัด [เสี่ยงแบน]"),Description="เจาะค่า Stamina ในหน่วยความจำ (มีความเสี่ยงถูกตรวจจับ)",Desc="เจาะค่า Stamina ในหน่วยความจำ (มีความเสี่ยงถูกตรวจจับ)",Default=v14.Flags.InfStamina,Callback=function(v626)
		v14.Flags.InfStamina = v626;
	end});
	v86(v462, "AddToggle", {Name=v22("Streamproof (Hide UI on OBS)", "โหมดซ่อนหน้าจอ (Streamproof)"),Text=v22("Streamproof (Hide UI on OBS)", "โหมดซ่อนหน้าจอ (Streamproof)"),Default=v14.Flags.Streamproof,Callback=function(v628)
		v14.Flags.Streamproof = v628;
		v77(v628);
	end});
	v86(v462, "AddToggle", {Name=v22("Anti-AFK Protection", "กันหลุดเวลาไม่อยู่หน้าจอ (Anti-AFK)"),Text=v22("Anti-AFK Protection", "กันหลุดเวลาไม่อยู่หน้าจอ (Anti-AFK)"),Default=v14.Flags.AntiAFK,Callback=function(v630)
		v14.Flags.AntiAFK = v630;
	end});
	v86(v462, "AddButton", {Name=v22("Panic Hide [End Key]", "ซ่อนทุกอย่างฉุกเฉิน (ปุ่ม End)"),Text=v22("Panic Hide [End Key]", "ซ่อนทุกอย่างฉุกเฉิน (ปุ่ม End)"),Callback=function()
		v78();
	end});
	v86(v462, "AddToggle", {Name=v22("Anti-Detect & Anti-Kick", "ระบบป้องกันการตรวจจับ / กันเตะ"),Text=v22("Anti-Detect & Anti-Kick", "ระบบป้องกันการตรวจจับ / กันเตะ"),Description="ปลอมค่า WalkSpeed, กันคำสั่ง Kick ฝั่ง Client และปิด Error Log",Desc="ปลอมค่า WalkSpeed, กันคำสั่ง Kick ฝั่ง Client และปิด Error Log",Default=v14.Flags.AntiDetect,Callback=function(v632)
		v14.Flags.AntiDetect = v632;
	end});
	v86(v462, "AddButton", {Name=v22("Unload Script", "ปิดและล้างสคริปต์ออกจากเกม"),Text=v22("Unload Script", "ปิดและล้างสคริปต์ออกจากเกม"),Callback=function()
		if (type(v7[v9]) == "function") then
			pcall(v7[v9]);
		end
	end});
	v86(v463, "AddToggle", {Name=v22("Enable Auto", "เปิดระบบอัตโนมัติ"),Text=v22("Enable Auto", "เปิดระบบอัตโนมัติ"),Default=false,Callback=function(v634)
		v14.Flags.AutoAction = v634;
	end});
	v86(v463, "AddSlider", {Name=v22("HP Threshold", "ทำงานเมื่อเลือดต่ำกว่า"),Text=v22("HP Threshold", "ทำงานเมื่อเลือดต่ำกว่า"),Min=(1790 - (389 + 1391)),Max=(60 + 35),Step=5,Rounding=(0 + 0),Default=(68 - 38),Suffix="%",Callback=function(v636)
		v14.Flags.ActionThreshold = v636;
	end});
	v86(v463, "AddDropdown", {Name=v22("Heal Keybind", "ปุ่มลัดกดยา (ถ้ามี)"),Text=v22("Heal Keybind", "ปุ่มลัดกดยา (ถ้ามี)"),Options={"None","One","Two","Three","Four","Five","H","X","Z"},Values={"None","One","Two","Three","Four","Five","H","X","Z"},Default="None",Callback=function(v638)
		v14.Flags.AutoHealKey = v638;
	end});
	local v464 = v461:AddRightGroupbox(v22("No Recoil / No Spread", "ลดแรงดีด & ลดกระสุนกระจาย"), "star");
	v86(v464, "AddToggle", {Name=v22("No Recoil (WarZ)", "ลดแรงดีดปืน (No Recoil)"),Text=v22("No Recoil (WarZ)", "ลดแรงดีดปืน (No Recoil)"),Description="ตัดแรงดีด WarZRecoilKick ที่กล้องรับ",Desc="ตัดแรงดีด WarZRecoilKick ที่กล้องรับ",Default=v14.Flags.NoRecoil,Callback=function(v640)
		v14.Flags.NoRecoil = v640;
	end});
	v86(v464, "AddSlider", {Name=v22("Recoil Scale", "ตัวคูณแรงดีด (0 = นิ่งสนิท)"),Text=v22("Recoil Scale", "ตัวคูณแรงดีด (0 = นิ่งสนิท)"),Min=0,Max=(4 - 3),Step=(774.05 - (431 + 343)),Rounding=(3 - 1),Default=v14.Flags.RecoilScale,Callback=function(v642)
		v14.Flags.RecoilScale = v642;
	end});
	v86(v464, "AddToggle", {Name=v22("No Spread (Ballistics)", "ลดกระสุนกระจาย (No Spread)"),Text=v22("No Spread (Ballistics)", "ลดกระสุนกระจาย (No Spread)"),Description="ล็อคกลุ่มกระสุนไม่ให้บาน",Desc="ล็อคกลุ่มกระสุนไม่ให้บาน",Default=v14.Flags.NoSpread,Callback=function(v644)
		v14.Flags.NoSpread = v644;
	end});
	v86(v464, "AddSlider", {Name=v22("Spread Scale", "ตัวคูณการกระจาย (0 = ยิงตรงจุด)"),Text=v22("Spread Scale", "ตัวคูณการกระจาย (0 = ยิงตรงจุด)"),Min=(0 - 0),Max=(1 + 0),Step=(0.05 + 0),Rounding=(1697 - (556 + 1139)),Default=v14.Flags.SpreadScale,Callback=function(v646)
		v14.Flags.SpreadScale = v646;
	end});
	v86(v464, "AddToggle", {Name=v22("Deep ItemCatalog Patch", "แก้ค่าปืนใน ItemCatalog (ลึก)"),Text=v22("Deep ItemCatalog Patch", "แก้ค่าปืนใน ItemCatalog (ลึก)"),Description="ปรับค่า recoil/spread ในคลังไอเทมเป็น 0",Desc="ปรับค่า recoil/spread ในคลังไอเทมเป็น 0",Default=v14.Flags.CatalogPatch,Callback=function(v648)
		pcall(v65, v648);
	end});
	v86(v464, "AddButton", {Name=v22("Reset Recoil / Spread Scale", "รีเซ็ตตัวคูณเป็น 0"),Text=v22("Reset Recoil / Spread Scale", "รีเซ็ตตัวคูณเป็น 0"),Callback=function()
		local v649 = 15 - (6 + 9);
		while true do
			if (0 == v649) then
				v14.Flags.RecoilScale = 0 + 0;
				v14.Flags.SpreadScale = 0;
				v649 = 1 + 0;
			end
			if (1 == v649) then
				v18("รีเซ็ตค่า Recoil / Spread เป็น 0 แล้ว");
				break;
			end
		end
	end});
end
local function v104()
	local v465 = 0;
	local v466;
	local v467;
	while true do
		if (v465 == (174 - (28 + 141))) then
			v87("Refresh timer", function()
				v21:Every(v15.InfoInterval, v95);
			end);
			break;
		end
		if (v465 == 2) then
			v466:AddTabSection(v22("Cheats", "ฟังก์ชัน"));
			v87("Aimbot", v100, v466);
			v87("Mode", v99, v466);
			v465 = 2 + 1;
		end
		if (v465 == (3 - 0)) then
			v87("MoveAuto", v103, v466);
			v87("ESP", v101, v466);
			v87("Npc", v102, v466);
			v465 = 3 + 1;
		end
		if (v465 == (1321 - (486 + 831))) then
			v466:AddTabSection(v22("Other", "อื่นๆ"));
			v87("Settings", v466.AddSettingsTab, v466);
			v87("Refresh", v95);
			v465 = 12 - 7;
		end
		if (v465 == 0) then
			v466 = v21.Window;
			v466:AddTabSection(v22("Main", "หลัก"));
			v467 = v466:AddTab(v22("Home", "หน้าหลัก"), "mushroom", v22("Account & character", "บัญชีและตัวละคร"));
			v465 = 3 - 2;
		end
		if (v465 == 1) then
			v87("Account", v96, v467);
			v87("Character", v97, v467);
			v87("Server", v98, v467);
			v465 = 2;
		end
	end
end
local v105 = {};
for v468, v469 in ipairs(v20()) do
	for v650, v651 in ipairs(v469:GetChildren()) do
		v105[v651] = true;
	end
end
v21:CreateWindow({Title=v15.HubName,SubTitle=v15.SubTitle,MenuKey=v15.MenuKey,ConfigFolder=v15.SaveFolder,Language="Auto",Theme="Overworld",Intro=false,OnUnlocked=v104});
local function v106(v470, v471)
	local v472 = workspace.CurrentCamera;
	local v473 = (v472 and v472.ViewportSize) or Vector2.new(363 + 1557, 1080);
	local v474, v475 = nil, 0 - 0;
	for v653, v654 in ipairs(v470:GetDescendants()) do
		if v654:IsA("Frame") then
			local v739 = v654.AbsoluteSize;
			if ((v739.X < (v473.X * 0.95)) and ((v739.X * v739.Y) > v475)) then
				v474, v475 = v654, v739.X * v739.Y;
			end
		end
	end
	if not v474 then
		return false;
	end
	local v476, v477 = v474.AbsolutePosition, v474.AbsoluteSize;
	local v478 = false;
	for v655, v656 in ipairs(v470:GetDescendants()) do
		if ((v656:IsA("ImageLabel") or v656:IsA("ImageButton")) and (v656.Image ~= "")) then
			local v740 = 1263 - (668 + 595);
			local v741;
			local v742;
			local v743;
			local v744;
			local v745;
			while true do
				if (v740 == (1 + 0)) then
					v744 = (v741.X - v476.X) <= (v477.X * (0.25 + 0));
					v745 = (v742.X >= 16) and (v742.X <= (327 - 207)) and (v742.Y >= (306 - (23 + 267))) and (v742.Y <= 120);
					v740 = 2;
				end
				if (v740 == (1944 - (1129 + 815))) then
					v741, v742 = v656.AbsolutePosition, v656.AbsoluteSize;
					v743 = (v741.Y >= (v476.Y - (407 - (371 + 16)))) and ((v741.Y - v476.Y) <= (v477.Y * (1750.22 - (1326 + 424))));
					v740 = 1;
				end
				if ((3 - 1) == v740) then
					if (v743 and v744 and v745) then
						v656.Image = v471;
						v656.ScaleType = Enum.ScaleType.Fit;
						v656.BackgroundTransparency = 1;
						v656.Visible = true;
						v478 = true;
					end
					break;
				end
			end
		end
	end
	return v478;
end
local v107, v108 = {}, false;
task.spawn(function()
	local v479 = 0 - 0;
	local v480;
	while true do
		if (v479 == (118 - (88 + 30))) then
			v480 = v17();
			for v773 = 1, 831 - (720 + 51) do
				local v774 = 0;
				while true do
					if (v774 == 1) then
						task.wait(0.5);
						break;
					end
					if (0 == v774) then
						for v974, v975 in ipairs(v20()) do
							for v983, v984 in ipairs(v975:GetChildren()) do
								if (not v105[v984] and v984:IsA("ScreenGui") and not v107[v984]) then
									v107[v984] = true;
									v984.Name = v8("PlayerList_");
									table.insert(v14.ManagedGuis, v984);
									local v1022 = Instance.new("UIScale");
									v1022.Name = v8("UIScale_");
									v1022.Scale = v15.UiScale;
									v1022.Parent = v984;
								end
							end
						end
						if (v480 and not v108) then
							for v1007 in pairs(v107) do
								if (v1007.Parent and v106(v1007, v480)) then
									v108 = true;
									break;
								end
							end
						end
						v774 = 2 - 1;
					end
				end
			end
			break;
		end
	end
end);
v92 = v1.Heartbeat:Connect(function()
	local v481 = 1776 - (421 + 1355);
	local v482;
	while true do
		if (v481 == (0 - 0)) then
			v89 += 1
			v482 = os.clock();
			v481 = 1 + 0;
		end
		if (v481 == 1) then
			if ((v482 - v91) >= 1) then
				local v835 = 1083 - (286 + 797);
				while true do
					if (v835 == (0 - 0)) then
						v90 = math.floor((v89 / (v482 - v91)) + 0.5);
						v89, v91 = 0, v482;
						break;
					end
				end
			end
			break;
		end
	end
end);
local function v109()
	local v483 = 0;
	while true do
		if (v483 == (2 - 0)) then
			for v775, v776 in pairs(v14.ESP) do
				local v777 = 439 - (397 + 42);
				while true do
					if (v777 == (1 + 0)) then
						if v776.boxFrame then
							pcall(function()
								v776.boxFrame:Destroy();
							end);
						end
						if v776.lines then
							for v1008, v1009 in ipairs(v776.lines) do
								pcall(function()
									v1009:Remove();
								end);
							end
						end
						break;
					end
					if (0 == v777) then
						pcall(function()
							v776.hl:Destroy();
						end);
						pcall(function()
							v776.bb:Destroy();
						end);
						v777 = 801 - (24 + 776);
					end
				end
			end
			v14.ESP = {};
			pcall(function()
				v43:Destroy();
			end);
			v483 = 4 - 1;
		end
		if (v483 == (789 - (222 + 563))) then
			table.clear(v14.ManagedGuis);
			if v60 then
				pcall(function()
					if v61 then
						v60.spread = v61;
					end
					if v62 then
						v60.rotateSpread = v62;
					end
					if v63 then
						v60.getSpread = v63;
					end
				end);
			end
			pcall(v65, false);
			v483 = 11 - 6;
		end
		if (v483 == (4 + 1)) then
			if v55 then
				pcall(function()
					v55:Destroy();
				end);
			end
			table.clear(v57);
			for v778, v779 in pairs(v14.Drawings) do
				pcall(function()
					v779:Remove();
				end);
				pcall(function()
					v779:Destroy();
				end);
			end
			v483 = 196 - (23 + 167);
		end
		if (v483 == (1798 - (690 + 1108))) then
			v14.Running = false;
			pcall(function()
				local v780 = v6.Character and v6.Character:FindFirstChildOfClass("Humanoid");
				if v780 then
					v780.WalkSpeed = 6 + 10;
				end
			end);
			if (v7[v9] == v109) then
				v7[v9] = nil;
			end
			v483 = 1 + 0;
		end
		if (v483 == (849 - (40 + 808))) then
			if v92 then
				local v837 = 0 + 0;
				while true do
					if (v837 == 0) then
						v92:Disconnect();
						v92 = nil;
						break;
					end
				end
			end
			for v781, v782 in ipairs(v14.Conns) do
				pcall(function()
					v782:Disconnect();
				end);
			end
			v14.Conns = {};
			v483 = 2;
		end
		if (v483 == (11 - 8)) then
			pcall(function()
				v46:Destroy();
			end);
			if v7[v10] then
				pcall(v7[v10]);
			end
			for v783, v784 in ipairs(v14.ManagedGuis) do
				if (v784 and v784.Parent) then
					pcall(function()
						v784:Destroy();
					end);
				end
			end
			v483 = 4 + 0;
		end
		if (v483 == (4 + 2)) then
			v14.Drawings = {};
			if ((type(isfile) == "function") and (type(delfile) == "function") and isfile(v13)) then
				pcall(delfile, v13);
			end
			break;
		end
	end
end
v21:OnUnload(v109);
v7[v9] = function()
	if (v21 and not v21.Unloaded) then
		v21:Unload();
	else
		v109();
	end
end;