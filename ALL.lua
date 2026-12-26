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
local function v8(v118)
	local v119 = 1900 - (106 + 1794);
	local v120;
	local v121;
	local v122;
	while true do
		if (v119 == (0 + 0)) then
			v120 = Random.new((os.clock() * (26746 + 73254)) + math.random(1, 999999));
			v121 = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
			v119 = 1 + 0;
		end
		if (v119 == (1 + 0)) then
			v122 = table.create(35 - 23);
			for v739 = 2 - 1, 126 - (4 + 110) do
				local v740 = v120:NextInteger(585 - (57 + 527), #v121);
				v122[v739] = v121:sub(v740, v740);
			end
			v119 = 1429 - (41 + 1386);
		end
		if (v119 == (105 - (17 + 86))) then
			return (v118 or "CorePackages_") .. table.concat(v122);
		end
	end
end
local v9 = "_rbx_ui_slot_" .. tostring(game.PlaceId);
local v10 = "_rbx_esp_slot_" .. tostring(game.PlaceId);
if (type(v7[v9]) == "function") then
	pcall(v7[v9]);
end
local function v11(v123)
	local v124 = 0 + 0;
	local v125;
	while true do
		if (v124 == (0 + 0)) then
			v125 = table.create(#v123);
			for v742 = 1 + 0, #v123 do
				v125[v742] = string.char(v123[v742] - (956 - (783 + 168)));
			end
			v124 = 1;
		end
		if (v124 == (1 - 0)) then
			return table.concat(v125);
		end
	end
end
local v12 = v8("Cache_");
local v13 = v8("tex_") .. ".dat";
local v14 = {Running=true,Flags={},Conns={},ESP={},NpcESP={},Drawings={},ManagedGuis={}};
pcall(function()
	local v126 = checkcaller or function()
		return false;
	end;
	pcall(function()
		local v425 = 0 - 0;
		local v426;
		while true do
			if (v425 == (166 - (122 + 44))) then
				v426 = game:GetService("ScriptContext");
				if (type(getconnections) == "function") then
					for v871, v872 in ipairs(getconnections(v426.Error)) do
						pcall(function()
							v872:Disable();
						end);
					end
				end
				break;
			end
		end
	end);
	if ((type(hookmetamethod) == "function") and (type(getnamecallmethod) == "function")) then
		local v569 = 0 - 0;
		local v570;
		local v571;
		while true do
			if (v569 == (3 - 2)) then
				v571 = hookmetamethod(game, "__namecall", function(v849, ...)
					local v850 = 0 + 0;
					local v851;
					while true do
						if (v850 == (1 + 1)) then
							return v571(v849, ...);
						end
						if (v850 == (1213 - (1090 + 122))) then
							if ((v851 == "SetAttribute") and not v126() and v14 and v14.Flags and v14.Flags.NoRecoil) then
								local v993 = table.pack(...);
								if ((v993.n >= (3 - 1)) and (type(v993[1 + 0]) == "string")) then
									local v1043 = 0;
									local v1044;
									while true do
										if (v1043 == (65 - (30 + 35))) then
											v1044 = v993[1 + 0]:lower();
											if (v1044:find("recoil", 1, true) or v1044:find("kick", 1258 - (1043 + 214), true)) then
												local v1100 = v993[7 - 5];
												local v1101 = v14.Flags.RecoilScale or (1212 - (323 + 889));
												if ((typeof(v1100) == "Vector2") or (typeof(v1100) == "Vector3") or (type(v1100) == "number")) then
													local v1107 = 0 - 0;
													while true do
														if ((580 - (361 + 219)) == v1107) then
															v993[322 - (53 + 267)] = v1100 * v1101;
															return v571(v849, table.unpack(v993, 1 + 0, v993.n));
														end
													end
												end
											end
											break;
										end
									end
								end
							end
							if (not v126() and ((v851 == "FireServer") or (v851 == "InvokeServer")) and (typeof(v849) == "Instance")) then
								local v994 = 0 - 0;
								local v995;
								while true do
									if (v994 == (413 - (15 + 398))) then
										v995 = v849.Name:lower();
										for v1077, v1078 in ipairs(v570) do
											if v995:find(v1078, 1, true) then
												return nil;
											end
										end
										break;
									end
								end
							end
							v850 = 984 - (18 + 964);
						end
						if (v850 == (0 - 0)) then
							v851 = getnamecallmethod();
							if (not v126() and (v849 == v6) and ((v851 == "Kick") or (v851 == "kick"))) then
								if (not v14 or not v14.Flags or (v14.Flags.AntiDetect ~= false)) then
									return nil;
								end
							end
							v850 = 1 + 0;
						end
					end
				end);
				break;
			end
			if (v569 == 0) then
				v570 = {"log","report","anticheat","ac_","detect","ban","kick","flag","telemetry","security","cheat","exploit"};
				v571 = nil;
				v569 = 2 - 1;
			end
		end
	end
	if (type(hookmetamethod) == "function") then
		local v572;
		v572 = hookmetamethod(game, "__index", function(v607, v608)
			local v609 = 0 - 0;
			while true do
				if (v609 == (1551 - (1126 + 425))) then
					if (not v126() and (type(v608) == "string") and ((v608 == "WalkSpeed") or (v608 == "JumpPower"))) then
						if (v14 and v14.Flags and (v14.Flags.AntiDetect ~= false) and (typeof(v607) == "Instance")) then
							if (v607.ClassName == "Humanoid") then
								local v1011 = 405 - (118 + 287);
								local v1012;
								while true do
									if (v1011 == (0 - 0)) then
										v1012 = v6.Character;
										if (v1012 and (v607.Parent == v1012)) then
											return ((v608 == "WalkSpeed") and (1137 - (118 + 1003))) or 50;
										end
										break;
									end
								end
							end
						end
					end
					return v572(v607, v608);
				end
			end
		end);
		local v573;
		v573 = hookmetamethod(game, "__newindex", function(v610, v611, v612)
			local v613 = 0 - 0;
			while true do
				if (v613 == (0 - 0)) then
					if (not v126() and (v611 == "WalkSpeed")) then
						if (v14 and v14.Flags and (v14.Flags.AntiDetect ~= false) and (typeof(v610) == "Instance")) then
							if (v610.ClassName == "Humanoid") then
								local v1013 = v6.Character;
								if (v1013 and (v610.Parent == v1013) and ((v14.Flags.WalkSpeed or (393 - (142 + 235))) > (72 - 56))) then
									return;
								end
							end
						end
					end
					return v573(v610, v611, v612);
				end
			end
		end);
	end
end);
local v15 = {UiSource="https://raw.githubusercontent.com/xDTaraZz/Roblox-Scripts/refs/heads/main/ui.lua",HubName=v11({(1072 - (553 + 424)),(83 + 11),(51 + 36),(48 + 36),(864 - (720 + 51)),(82 - 45),(425 - 337),(38 + 39),84,(1414 - (797 + 532))}),SubTitle="Aimbot & ESP",SaveFolder=v12,MenuKey=Enum.KeyCode.LeftControl,UiScale=(0.85 + 0),LogoUrl="https://media.discordapp.net/attachments/1568800731438518362/1585453294938103808/IMG_8593.png?ex=6b2db7f1&is=6b2c6671&hm=8eac6afee1b9c5b420e933de392d80244bf7c0eb7b49eea44d9dbb56cfa132b9&format=webp&quality=lossless&width=738&height=696",LogoFile=v13,InfoInterval=(1 + 0)};
local function v16(v127)
	local v128 = 0 - 0;
	local v129;
	local v130;
	local v131;
	while true do
		if (v128 == 0) then
			v129, v130 = pcall(function()
				return game:HttpGet(v127);
			end);
			if (v129 and (type(v130) == "string")) then
				return v130;
			end
			v128 = 801 - (24 + 776);
		end
		if (v128 == (1204 - (373 + 829))) then
			return nil;
		end
		if (v128 == (732 - (476 + 255))) then
			v131 = (syn and syn.request) or (http and http.request) or http_request or request;
			if v131 then
				local v799 = 1130 - (369 + 761);
				local v800;
				local v801;
				while true do
					if (v799 == (0 + 0)) then
						v800, v801 = pcall(v131, {Url=v127,Method="GET"});
						if (v800 and (type(v801) == "table") and (tonumber(v801.StatusCode) == (363 - 163))) then
							return v801.Body;
						end
						break;
					end
				end
			end
			v128 = 3 - 1;
		end
	end
end
local function v17()
	if (type(getcustomasset) ~= "function") then
		return nil;
	end
	if ((type(isfile) == "function") and isfile(v15.LogoFile)) then
		local v574 = 238 - (64 + 174);
		local v575;
		local v576;
		while true do
			if (v574 == 0) then
				v575, v576 = pcall(getcustomasset, v15.LogoFile);
				if (v575 and v576) then
					return v576;
				end
				break;
			end
		end
	end
	if (v15.LogoUrl and v15.LogoUrl:find("^https?://") and (type(writefile) == "function")) then
		local v577 = 0 + 0;
		local v578;
		while true do
			if (v577 == (0 - 0)) then
				v578 = v16(v15.LogoUrl);
				if (v578 and (#v578 > (436 - (144 + 192)))) then
					pcall(writefile, v15.LogoFile, v578);
					local v873, v874 = pcall(getcustomasset, v15.LogoFile);
					if (v873 and v874) then
						return v874;
					end
				end
				break;
			end
		end
	end
	return nil;
end
local function v18(v132)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {Title=v15.HubName,Text=v132,Duration=(224 - (42 + 174))});
	end);
end
local function v19()
	local v133 = v16(v15.UiSource);
	if not v133 then
		local v579 = 0;
		while true do
			if (v579 == (0 + 0)) then
				v18("โหลดเมนูไม่สำเร็จ ตรวจสอบอินเทอร์เน็ต");
				return nil;
			end
		end
	end
	local v134, v135 = loadstring(v133);
	if not v134 then
		v18("โหลดเมนูไม่สำเร็จ: " .. tostring(v135));
		return nil;
	end
	local v136, v137 = pcall(v134);
	if (not v136 or (type(v137) ~= "table")) then
		v18("โหลดเมนูไม่สำเร็จ: " .. tostring(v137));
		return nil;
	end
	return v137;
end
local function v20()
	local v138 = 0 - 0;
	local v139;
	local v140;
	local v141;
	local v142;
	while true do
		if ((3 + 0) == v138) then
			return v139;
		end
		if (v138 == (0 + 0)) then
			v139 = {};
			v140, v141 = pcall(function()
				return gethui();
			end);
			v138 = 1 + 0;
		end
		if ((1505 - (363 + 1141)) == v138) then
			if (v140 and (typeof(v141) == "Instance")) then
				table.insert(v139, v141);
			end
			pcall(function()
				table.insert(v139, game:GetService("CoreGui"));
			end);
			v138 = 1582 - (1183 + 397);
		end
		if (v138 == 2) then
			v142 = v6:FindFirstChildOfClass("PlayerGui");
			if v142 then
				table.insert(v139, v142);
			end
			v138 = 8 - 5;
		end
	end
end
local v21 = v19();
if not v21 then
	return;
end
local v22 = function(v143, v144)
	return v21:T(v143, v144);
end;
v14.Flags = {Aimbot=false,AimMode="กดค้าง",Button="คลิกขวา",FOV=(437 - 277),Smooth=0.45,MaxDist=(747 - 247),Part="หัว",HeightOffset=(0 + 0),WallCheck=true,Prediction=true,BulletSpeed=(673 + 227),Sticky=true,ShowFOV=true,ESP=true,ESPBox=false,ESPName=true,ESPHealth=true,ESPDist=true,ESPMaxDist=(2575 - (1913 + 62)),MobileMode=false,MobileTrigger="แตะหน้าจอค้าง",CameraLerp=(0.25 + 0),GameMode="ปกติ",TargetPlayers=true,TargetNPC=false,TargetBoss=false,IgnoreShield=false,TeamCheck=true,NpcESP=false,BossESP=false,NpcShowHP=false,NpcShowDist=false,NpcShowName=false,NpcMaxDist=(794 - 494),AutoAction=false,ActionThreshold=(1963 - (565 + 1368)),AutoHealKey="None",HealCooldown=(3.5 - 2),InfStamina=false,WalkSpeed=(1677 - (1477 + 184)),Streamproof=true,AntiAFK=true,PanicState=false,NoRecoil=false,RecoilScale=(0.2 - 0),NoSpread=false,SpreadScale=(0.2 + 0),CatalogPatch=false,AntiDetect=true,Radar=false,RadarRange=(1156 - (564 + 292)),RadarSize=(41 + 109),RadarPlayers=true,RadarNpc=false};
local v24 = Enum.KeyCode.E;
local v25 = false;
local v26 = Vector2.zero;
local v27 = nil;
local v28 = false;
v14.Conns[#v14.Conns + 1] = v2.TouchStarted:Connect(function(v145, v146)
	if not v146 then
		v28 = true;
	end
end);
v14.Conns[#v14.Conns + (1 - 0)] = v2.TouchEnded:Connect(function()
	v28 = false;
end);
local v31 = ((type(mousemoverel) == "function") and mousemoverel) or function()
end;
local v32 = {["หัว"]="Bip01_Head",["คอ"]="Bip01_Neck",["อก"]="Bip01_Spine2"};
local v33 = {"คลิกซ้าย","คลิกขวา","ปุ่มกลาง (สกรอลล์)","ปุ่มข้างเมาส์ 4","ปุ่มข้างเมาส์ 5","คีย์บอร์ด (ปุ่มที่ตั้ง)"};
local v34 = {["คลิกซ้าย"]="MouseButton1",["คลิกขวา"]="MouseButton2",["ปุ่มกลาง (สกรอลล์)"]="MouseButton3",["ปุ่มข้างเมาส์ 4"]="MouseButton4",["ปุ่มข้างเมาส์ 5"]="MouseButton5"};
local v35 = nil;
local function v36()
	v35 = nil;
	local v147 = v34[v14.Flags.Button];
	if not v147 then
		return;
	end
	local v148, v149 = pcall(function()
		return Enum.UserInputType[v147];
	end);
	if (v148 and (v149 ~= nil)) then
		v35 = v149;
	end
end
v36();
local function v37()
	if not v35 then
		return false;
	end
	local v150, v151 = pcall(function()
		return v2:IsMouseButtonPressed(v35);
	end);
	return v150 and (v151 == true);
end
local v38 = 951 - (581 + 300);
local function v39()
	local v152 = 0 + 0;
	local v153;
	while true do
		if (v152 == (477 - (41 + 435))) then
			if ((v153.FieldOfView >= (1069 - (938 + 63))) and (v153.FieldOfView <= (93 + 27))) then
				v38 = v153.FieldOfView;
			end
			return v153.FieldOfView < (v38 - (1129 - (936 + 189)));
		end
		if (v152 == (1235 - (1030 + 205))) then
			v153 = v5.CurrentCamera;
			if not v153 then
				return false;
			end
			v152 = 1 + 0;
		end
	end
end
local function v40()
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
	local v154 = ((typeof(v24) == "EnumItem") and (v24.EnumType == Enum.KeyCode) and v2:IsKeyDown(v24)) or false;
	if (v14.Flags.AimMode == "กดสลับ") then
		return v25 or v154;
	end
	if (v14.Flags.AimMode == "กดซูมเพื่อล็อค") then
		return v39() or v154;
	end
	return ((v35 ~= nil) and v37()) or v154;
end
local v41 = false;
pcall(function()
	local v155 = 0 + 0;
	local v156;
	while true do
		if (v155 == (0 + 0)) then
			v156 = Drawing.new("Line");
			if v156 then
				local v803 = 1613 - (1565 + 48);
				while true do
					if (v803 == (0 + 0)) then
						v41 = true;
						v156:Remove();
						break;
					end
				end
			end
			break;
		end
	end
end);
local function v42()
	local v157 = 1138 - (782 + 356);
	local v158;
	local v159;
	local v160;
	while true do
		if ((267 - (176 + 91)) == v157) then
			v158 = {"CorePackages_","RobloxGui_","PlayerList_","BubbleChat_","RbxAnalytics_"};
			v159 = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
			v157 = 1876 - (157 + 1718);
		end
		if (1 == v157) then
			v160 = v158[math.random(1 + 0, #v158)];
			for v744 = 3 - 2, 49 - 39 do
				local v745 = math.random(1164 - (671 + 492), #v159);
				v160 = v160 .. v159:sub(v745, v745);
			end
			v157 = 2;
		end
		if ((6 - 4) == v157) then
			return v160;
		end
	end
end
do
	local v161 = Instance.new("ScreenGui");
	v161.Name = v42();
	v161.ResetOnSpawn = false;
	v161.IgnoreGuiInset = true;
	v161.Parent = (gethui and gethui()) or game:GetService("CoreGui");
	local v166 = Instance.new("Frame");
	v166.BackgroundTransparency = 1;
	v166.AnchorPoint = Vector2.new(0.5, 1215.5 - (369 + 846));
	v166.Position = UDim2.fromScale(1018.5 - (697 + 321), 0.5);
	v166.Size = UDim2.fromOffset(v14.Flags.FOV * (2 + 0), v14.Flags.FOV * (1947 - (1036 + 909)));
	v166.Visible = false;
	local v172 = Instance.new("UICorner");
	v172.CornerRadius = UDim.new(1, 0 - 0);
	v172.Parent = v166;
	local v175 = Instance.new("UIStroke");
	v175.Thickness = 1.5 - 0;
	v175.Color = Color3.fromRGB(587 - 332, 100 + 155, 129 + 126);
	v175.Transparency = 175.1 - (135 + 40);
	v175.Parent = v166;
	v166.Parent = v161;
	v14.Drawings.fovGui = v161;
	v14.Drawings.fovFrame = v166;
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
	pcall(function()
		v43:Destroy();
	end);
	pcall(function()
		v46:Destroy();
	end);
end;
local function v52(v183, v184)
	local v185 = 0 - 0;
	local v186;
	local v187;
	local v188;
	local v189;
	local v190;
	local v191;
	local v192;
	local v193;
	local v194;
	while true do
		if (v185 == (21 - 13)) then
			v186.boxFrame = v193;
			return v186;
		end
		if (v185 == (1234 - (322 + 905))) then
			v193.BorderSizePixel = 611 - (602 + 9);
			v193.Visible = false;
			v193.Parent = v46;
			v194 = Instance.new("UIStroke");
			v194.Thickness = 1190.5 - (449 + 740);
			v194.Color = Color3.fromRGB(1127 - (826 + 46), 1202 - (245 + 702), 57 + 198);
			v194.Transparency = 0;
			v194.Parent = v193;
			v185 = 1421 - (1233 + 180);
		end
		if (v185 == (12 - 8)) then
			v190.Position = UDim2.new(0 + 0, 1898 - (260 + 1638), 0 + 0, 452 - (382 + 58));
			v190.BackgroundTransparency = 3 - 2;
			v190.Font = Enum.Font.GothamMedium;
			v190.TextSize = 8 + 1;
			v190.TextColor3 = Color3.fromRGB(423 - 218, 205, 609 - 404);
			v190.TextStrokeTransparency = 1910.4 - (716 + 1194);
			v190.Text = "";
			v190.Parent = v188;
			v185 = 1210 - (902 + 303);
		end
		if (v185 == (3 - 1)) then
			v188.MaxDistance = 3003 - (74 + 429);
			v188.Enabled = false;
			v188.Parent = v43;
			v186.bb = v188;
			v189 = Instance.new("TextLabel");
			v189.Size = UDim2.new(2 - 1, 0 + 0, 0, 6 + 6);
			v189.BackgroundTransparency = 1691 - (1121 + 569);
			v189.Font = Enum.Font.GothamBold;
			v185 = 217 - (22 + 192);
		end
		if (v185 == (689 - (483 + 200))) then
			v192 = Instance.new("Frame");
			v192.Size = UDim2.new(1464 - (1404 + 59), 0 - 0, 2 - 1, 0);
			v192.BackgroundColor3 = Color3.fromRGB(107 - 27, 998 - (454 + 324), 90);
			v192.BorderSizePixel = 765 - (468 + 297);
			v192.Parent = v191;
			v186.hpFill = v192;
			v193 = Instance.new("Frame");
			v193.BackgroundTransparency = 563 - (334 + 228);
			v185 = 4 + 3;
		end
		if (v185 == (12 - 7)) then
			v186.distLbl = v190;
			v191 = Instance.new("Frame");
			v191.Size = UDim2.new(0 - 0, 21 + 35, 0 - 0, 5 - 2);
			v191.Position = UDim2.new(0.5 + 0, -(264 - (141 + 95)), 0 + 0, 998 - (815 + 160));
			v191.BackgroundColor3 = Color3.fromRGB(77 - 47, 72 - 42, 8 + 22);
			v191.BorderSizePixel = 0 - 0;
			v191.Parent = v188;
			v186.hpBack = v191;
			v185 = 5 + 1;
		end
		if (v185 == (2 + 1)) then
			v189.TextSize = 14 - 4;
			v189.TextColor3 = Color3.fromRGB(745 - 490, 151 + 104, 418 - (92 + 71));
			v189.TextStrokeTransparency = 0 + 0;
			v189.Text = v184;
			v189.Parent = v188;
			v186.nameLbl = v189;
			v190 = Instance.new("TextLabel");
			v190.Size = UDim2.new(1 - 0, 765 - (574 + 191), 0 + 0, 25 - 15);
			v185 = 3 + 1;
		end
		if ((849 - (254 + 595)) == v185) then
			v186 = {};
			v187 = Instance.new("Highlight");
			v187.Name = v42();
			v187.FillColor = Color3.fromRGB(381 - (55 + 71), 92 - 22, 1860 - (573 + 1217));
			v187.OutlineColor = Color3.fromRGB(174 + 81, 530 - 275, 8 + 247);
			v187.FillTransparency = 0.72 - 0;
			v187.OutlineTransparency = 0 + 0;
			v187.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
			v185 = 1 + 0;
		end
		if (v185 == (1 + 0)) then
			v187.Enabled = false;
			v187.Parent = v43;
			v186.hl = v187;
			v188 = Instance.new("BillboardGui");
			v188.Name = v42();
			v188.Size = UDim2.fromOffset(564 - (233 + 221), 64 - 36);
			v188.StudsOffset = Vector3.new(0 + 0, 1543.6 - (718 + 823), 0 - 0);
			v188.AlwaysOnTop = true;
			v185 = 807 - (266 + 539);
		end
	end
end
local function v53(v195)
	if (v195 and v195.lines) then
		for v675, v676 in ipairs(v195.lines) do
			pcall(function()
				v676.Visible = false;
			end);
		end
	end
end
local v54 = RaycastParams.new();
v54.FilterType = Enum.RaycastFilterType.Exclude;
v54.IgnoreWater = true;
local v58, v59, v60 = {}, {}, 939 - (714 + 225);
local function v61()
	for v427, v428 in pairs(v14.ESP) do
		if v428.boxFrame then
			v428.boxFrame.Visible = false;
		end
		if (not v427 or not v427.Parent) then
			local v678 = 0;
			while true do
				if (v678 == (2 - 1)) then
					if v428.boxFrame then
						pcall(function()
							v428.boxFrame:Destroy();
						end);
					end
					v14.ESP[v427] = nil;
					break;
				end
				if (v678 == (0 - 0)) then
					pcall(function()
						v428.hl:Destroy();
					end);
					pcall(function()
						v428.bb:Destroy();
					end);
					v678 = 1226 - (636 + 589);
				end
			end
		end
	end
	local v196 = v5.CurrentCamera;
	if not v196 then
		return;
	end
	local v197 = v14.Flags.ESP;
	local v198 = os.clock();
	if ((v198 - v60) >= (1 + 0)) then
		v60 = v198;
		local v580 = {v6.Character};
		for v679, v680 in ipairs(v0:GetPlayers()) do
			if ((v680 ~= v6) and v680.Character) then
				v580[#v580 + (807 - (118 + 688))] = v680.Character;
			end
		end
		v54.FilterDescendantsInstances = v580;
	end
	for v429, v430 in ipairs(v0:GetPlayers()) do
		if (v430 ~= v6) then
			local v681 = 48 - (25 + 23);
			local v682;
			local v683;
			local v684;
			local v685;
			while true do
				if (v681 == (1 + 0)) then
					v684 = v14.ESP[v430];
					v685 = (v682 ~= nil) and (v683 ~= nil) and (v683.Health > (1886 - (927 + 959)));
					v681 = 6 - 4;
				end
				if (v681 == (734 - (16 + 716))) then
					if (v685 and v197) then
						if not v684 then
							local v966 = 0 - 0;
							while true do
								if (v966 == 0) then
									v684 = v52(v430, v430.DisplayName);
									v14.ESP[v430] = v684;
									break;
								end
							end
						end
						local v894 = v682:FindFirstChild("Head");
						local v895 = v682:FindFirstChild("HumanoidRootPart");
						local v896 = v894 or v895;
						local v897 = (v895 and (v895.Position - v196.CFrame.Position).Magnitude) or 9999;
						local v898 = v897 <= v14.Flags.ESPMaxDist;
						local v899 = false;
						if (v898 and v896 and (v897 <= 250)) then
							if ((v198 - (v58[v430] or (1187 - (1151 + 36)))) >= (97.25 - (11 + 86))) then
								local v1014 = 0 + 0;
								local v1015;
								while true do
									if (v1014 == (1 + 0)) then
										v59[v430] = v1015 == nil;
										break;
									end
									if (v1014 == (0 - 0)) then
										v58[v430] = v198;
										v1015 = v5:Raycast(v196.CFrame.Position, v896.Position - v196.CFrame.Position, v54);
										v1014 = 1833 - (1552 + 280);
									end
								end
							end
							v899 = v59[v430] or false;
						end
						local v900 = (v899 and Color3.fromRGB(621 - 366, 55, 889 - (64 + 770))) or Color3.fromRGB(540 - (175 + 110), 374 - 209, 0 - 0);
						local v901 = (v899 and Color3.fromRGB(46 + 209, 1257 - 1002, 510 - 255)) or Color3.fromRGB(2051 - (503 + 1293), 558 - 358, 58 + 22);
						local v902 = (v899 and Color3.fromRGB(1316 - (810 + 251), 507 - 252, 177 + 78)) or Color3.fromRGB(79 + 176, 210, 109 + 11);
						v684.hl.FillColor = v900;
						v684.hl.OutlineColor = v901;
						v684.hl.FillTransparency = (v899 and (0.65 - 0)) or (533.78 - (43 + 490));
						v684.nameLbl.TextColor3 = v902;
						v684.hl.Adornee = v682;
						v684.hl.Enabled = v898;
						v684.bb.Adornee = v894;
						v684.bb.Enabled = v898 and (v14.Flags.ESPName or v14.Flags.ESPHealth or v14.Flags.ESPDist);
						v684.nameLbl.Visible = v14.Flags.ESPName;
						v684.distLbl.Visible = v14.Flags.ESPDist;
						v684.hpBack.Visible = v14.Flags.ESPHealth;
						v684.distLbl.Text = string.format("%d ม.", math.floor(v897));
						local v918 = math.clamp(v683.Health / math.max(v683.MaxHealth, 734 - (711 + 22)), 859 - (464 + 395), 2 - 1);
						v684.hpFill.Size = UDim2.new(v918, 0, 3 - 2, 859 - (240 + 619));
						v684.hpFill.BackgroundColor3 = Color3.fromRGB(math.floor((1092 - (467 + 370)) - ((43 + 132) * v918)), math.floor(45 + 15 + ((548 - 388) * v918)), 143 - 53);
						if v684.boxFrame then
							local v967 = v684.boxFrame:FindFirstChildOfClass("UIStroke");
							if v967 then
								v967.Color = v901;
							end
							local v968 = (v894 ~= nil) and (v895 ~= nil) and v682:IsDescendantOf(v5);
							if (v898 and v14.Flags.ESPBox and v968 and (v895.Position.Y > -(34 + 466))) then
								local v1017, v1018 = v196:WorldToViewportPoint(v894.Position + Vector3.new(1744 - (1344 + 400), 0.75, 405 - (255 + 150)));
								local v1019, v1020 = v196:WorldToViewportPoint(v895.Position - Vector3.new(0 + 0, 2 + 1, 0 - 0));
								local v1021 = v196.ViewportSize;
								if ((v1017.Z > (0 - 0)) and (v1019.Z > (0 - 0)) and v1018 and v1020 and (v1021.X > 0) and (v1021.Y > (1739 - (404 + 1335)))) then
									local v1050 = 406 - (183 + 223);
									local v1051;
									local v1052;
									local v1053;
									while true do
										if (v1050 == (0 - 0)) then
											v1051 = math.min(v1017.Y, v1019.Y);
											v1052 = math.max(v1017.Y, v1019.Y);
											v1050 = 1 + 0;
										end
										if (v1050 == (1 + 0)) then
											v1053 = v1052 - v1051;
											if ((v1053 >= (8 + 4)) and (v1053 <= (v1021.Y * (337.9 - (10 + 327))))) then
												local v1103 = 0 + 0;
												local v1104;
												local v1105;
												while true do
													if (v1103 == (0 - 0)) then
														v1104 = v1053 * (0.55 + 0);
														v1105 = (v1017.X + v1019.X) * (338.5 - (118 + 220));
														v1103 = 79 - (23 + 55);
													end
													if ((2 - 1) == v1103) then
														v684.boxFrame.Position = UDim2.fromScale((v1105 - (v1104 * (0.5 + 0))) / v1021.X, v1051 / v1021.Y);
														v684.boxFrame.Size = UDim2.fromScale(v1104 / v1021.X, v1053 / v1021.Y);
														v1103 = 451 - (108 + 341);
													end
													if (v1103 == 2) then
														v684.boxFrame.Visible = true;
														break;
													end
												end
											else
												v684.boxFrame.Visible = false;
											end
											break;
										end
									end
								else
									v684.boxFrame.Visible = false;
								end
							else
								v684.boxFrame.Visible = false;
							end
						end
					elseif v684 then
						local v969 = 0 + 0;
						while true do
							if (v969 == (0 - 0)) then
								v684.hl.Enabled = false;
								v684.bb.Enabled = false;
								v969 = 902 - (652 + 249);
							end
							if (v969 == (1494 - (711 + 782))) then
								if v684.boxFrame then
									v684.boxFrame.Visible = false;
								end
								break;
							end
						end
					end
					break;
				end
				if (v681 == (0 - 0)) then
					v682 = v430.Character;
					v683 = v682 and v682:FindFirstChildOfClass("Humanoid");
					v681 = 2 - 1;
				end
			end
		end
	end
	local v199 = {};
	if (v14.Flags.NpcESP or v14.Flags.BossESP or (v14.Flags.Radar and v14.Flags.RadarNpc)) then
		for v686, v687 in ipairs(v14.NpcTargets or {}) do
			local v688 = 0 - 0;
			local v689;
			local v690;
			while true do
				if (v688 == 1) then
					if (v689 and v689.Parent and v690) then
						local v921, v922, v923, v924;
						if v687.model then
							v923 = v687.model:FindFirstChildOfClass("Humanoid");
							v922 = v687.model:FindFirstChild("Head");
							v921 = v687.model:FindFirstChild("HumanoidRootPart") or v922 or v687.model.PrimaryPart or v687.model:FindFirstChildWhichIsA("BasePart");
							v924 = v687.model.Name;
						else
							local v971 = 27 - (10 + 17);
							while true do
								if (v971 == (469 - (270 + 199))) then
									v921 = v687.part;
									v924 = v687.part.Name;
									break;
								end
							end
						end
						local v925 = (v923 == nil) or (v923.Health > (1732 - (1400 + 332)));
						if (v925 and v921) then
							local v972 = (v921.Position - v196.CFrame.Position).Magnitude;
							if (v972 <= v14.Flags.NpcMaxDist) then
								v199[v689] = true;
								local v1024 = v14.NpcESP[v689];
								if not v1024 then
									local v1055 = 0;
									while true do
										if (v1055 == (0 + 0)) then
											v1024 = v52(v689, v924);
											v14.NpcESP[v689] = v1024;
											break;
										end
									end
								end
								if v687.boss then
									local v1056 = 1908 - (242 + 1666);
									while true do
										if (v1056 == (1820 - (580 + 1239))) then
											v1024.nameLbl.Size = UDim2.new(1 + 0, 0 - 0, 0 + 0, 1 + 13);
											v1024.nameLbl.TextSize = 6 + 6;
											v1024.nameLbl.TextColor3 = Color3.fromRGB(665 - 410, 191 + 24, 0 + 0);
											v1024.distLbl.Position = UDim2.new(1167 - (645 + 522), 1790 - (1010 + 780), 0 + 0, 66 - 52);
											v1056 = 5 - 3;
										end
										if ((1836 - (1045 + 791)) == v1056) then
											v1024.hl.FillColor = Color3.fromRGB(645 - 390, 68 - 23, 550 - (351 + 154));
											v1024.hl.OutlineColor = Color3.fromRGB(161 + 94, 174 + 41, 1574 - (1281 + 293));
											v1024.hl.FillTransparency = 266.55 - (28 + 238);
											v1024.bb.Size = UDim2.fromOffset(253 - 108, 75 - 41);
											v1056 = 1560 - (1381 + 178);
										end
										if ((2 + 0) == v1056) then
											v1024.distLbl.TextSize = 1 + 9;
											v1024.hpBack.Size = UDim2.new(0, 66 + 8, 0, 4 + 0);
											v1024.hpBack.Position = UDim2.new(0.5 + 0, -(444 - (174 + 233)), 0 - 0, 26);
											break;
										end
									end
								else
									v1024.hl.FillColor = Color3.fromRGB(32 + 28, 690 - (381 + 89), 89 + 11);
									v1024.hl.OutlineColor = Color3.fromRGB(173 + 82, 436 - 181, 1411 - (1074 + 82));
									v1024.hl.FillTransparency = 0.78;
									v1024.bb.Size = UDim2.fromOffset(241 - 131, 28);
									v1024.nameLbl.Size = UDim2.new(1785 - (214 + 1570), 1455 - (990 + 465), 0 + 0, 6 + 6);
									v1024.nameLbl.TextSize = 10 + 0;
									v1024.nameLbl.TextColor3 = Color3.fromRGB(550 - 410, 1981 - (1668 + 58), 77 + 83);
									v1024.distLbl.Position = UDim2.new(626 - (512 + 114), 0, 0, 31 - 19);
									v1024.distLbl.TextSize = 18 - 9;
									v1024.hpBack.Size = UDim2.new(0 + 0, 194 - 138, 0 + 0, 1 + 2);
									v1024.hpBack.Position = UDim2.new(0.5 + 0, -(94 - 66), 1994 - (109 + 1885), 23);
								end
								v1024.hl.Adornee = v689;
								v1024.hl.Enabled = true;
								v1024.bb.Adornee = v922 or v921;
								v1024.bb.Enabled = v14.Flags.NpcShowName or v14.Flags.NpcShowHP or v14.Flags.NpcShowDist;
								v1024.nameLbl.Visible = v14.Flags.NpcShowName;
								v1024.nameLbl.Text = (v687.boss and ("★ [BOSS] " .. v924)) or v924;
								if v923 then
									local v1068 = 1469 - (1269 + 200);
									local v1069;
									while true do
										if (v1068 == 0) then
											v1024.hpBack.Visible = v14.Flags.NpcShowHP;
											v1069 = math.clamp(v923.Health / math.max(v923.MaxHealth, 1 - 0), 815 - (98 + 717), 827 - (802 + 24));
											v1068 = 1;
										end
										if (v1068 == (1 - 0)) then
											v1024.hpFill.Size = UDim2.new(v1069, 0 + 0, 1 + 0, 0 - 0);
											break;
										end
									end
								else
									v1024.hpBack.Visible = false;
								end
							end
						end
					end
					break;
				end
				if ((0 + 0) == v688) then
					v689 = v687.model or v687.part;
					v690 = (v687.boss and v14.Flags.BossESP) or (not v687.boss and v14.Flags.NpcESP);
					v688 = 1 + 0;
				end
			end
		end
	end
	for v431, v432 in pairs(v14.NpcESP) do
		if not v199[v431] then
			local v691 = 0 + 0;
			while true do
				if (v691 == (0 + 0)) then
					pcall(function()
						v432.hl:Destroy();
					end);
					pcall(function()
						v432.bb:Destroy();
					end);
					v691 = 1;
				end
				if (v691 == (2 - 1)) then
					v14.NpcESP[v431] = nil;
					break;
				end
			end
		end
	end
end
local v62, v63;
local v64 = {};
do
	local v200 = Instance.new("ScreenGui");
	v200.Name = v42();
	v200.ResetOnSpawn = false;
	v200.IgnoreGuiInset = true;
	v200.Parent = (gethui and gethui()) or game:GetService("CoreGui");
	local v205 = Instance.new("Frame");
	v205.Name = v42();
	v205.AnchorPoint = Vector2.new(0 - 0, 0 + 0);
	v205.Position = UDim2.new(0 - 0, 10 + 14, 0 + 0, 66 + 24);
	v205.Size = UDim2.fromOffset(v14.Flags.RadarSize, v14.Flags.RadarSize);
	v205.BackgroundColor3 = Color3.fromRGB(8 + 7, 1451 - (797 + 636), 116 - 92);
	v205.BackgroundTransparency = 1619.35 - (1427 + 192);
	v205.BorderSizePixel = 0 + 0;
	v205.ClipsDescendants = true;
	v205.Visible = false;
	v205.Parent = v200;
	local v216 = Instance.new("UICorner");
	v216.CornerRadius = UDim.new(2 - 1, 0 + 0);
	v216.Parent = v205;
	local v219 = Instance.new("UIStroke");
	v219.Thickness = 1.5 + 0;
	v219.Color = Color3.fromRGB(581 - (192 + 134), 1531 - (316 + 960), 255);
	v219.Transparency = 0.35 + 0;
	v219.Parent = v205;
	local v224 = Instance.new("Frame");
	v224.Size = UDim2.new(1 + 0, 0 + 0, 0 - 0, 552 - (83 + 468));
	v224.Position = UDim2.fromScale(0 - 0, 1806.5 - (1202 + 604));
	v224.BackgroundColor3 = Color3.fromRGB(1190 - 935, 424 - 169, 45 + 210);
	v224.BackgroundTransparency = 0.82;
	v224.BorderSizePixel = 0 + 0;
	v224.Parent = v205;
	local v231 = Instance.new("Frame");
	v231.Size = UDim2.new(0 - 0, 326 - (45 + 280), 1, 0 + 0);
	v231.Position = UDim2.fromScale(0.5, 0 + 0);
	v231.BackgroundColor3 = Color3.fromRGB(94 + 161, 234 + 21, 142 + 113);
	v231.BackgroundTransparency = 0.82 + 0;
	v231.BorderSizePixel = 52 - (33 + 19);
	v231.Parent = v205;
	local v238 = Instance.new("Frame");
	v238.Size = UDim2.fromOffset(3 + 3, 17 - 11);
	v238.AnchorPoint = Vector2.new(0.5 + 0, 0.5 - 0);
	v238.Position = UDim2.fromScale(0.5, 0.5 - 0);
	v238.BackgroundColor3 = Color3.fromRGB(2166 - (340 + 1571), 944 - (586 + 103), 101 + 154);
	v238.BorderSizePixel = 0 - 0;
	v238.ZIndex = 1777 - (1733 + 39);
	v238.Parent = v205;
	local v246 = Instance.new("UICorner");
	v246.CornerRadius = UDim.new(2 - 1, 1034 - (125 + 909));
	v246.Parent = v238;
	v62 = v200;
	v63 = v205;
	v14.Drawings.radarGui = v200;
end
local function v65(v250, v251, v252)
	local v253 = 0;
	local v254;
	while true do
		if (v253 == 2) then
			return v254;
		end
		if ((0 + 0) == v253) then
			v254 = v64[v250];
			if (not v254 or not v254.Parent) then
				v254 = Instance.new("Frame");
				v254.AnchorPoint = Vector2.new(0.5 - 0, 0.5 + 0);
				v254.BorderSizePixel = 1948 - (1096 + 852);
				v254.ZIndex = 2 + 1;
				v254.Parent = v63;
				local v810 = Instance.new("UICorner");
				v810.CornerRadius = UDim.new(1 - 0, 0 - 0);
				v810.Parent = v254;
				v64[v250] = v254;
			end
			v253 = 2 - 1;
		end
		if (v253 == (1 + 0)) then
			v254.Size = UDim2.fromOffset(v252, v252);
			v254.BackgroundColor3 = v251;
			v253 = 514 - (409 + 103);
		end
	end
end
local function v66()
	if not v63 then
		return;
	end
	if (not v14.Running or not v14.Flags.Radar or v14.Flags.PanicState) then
		v63.Visible = false;
		return;
	end
	local v255 = v5.CurrentCamera;
	local v256 = v6.Character;
	local v257 = v256 and v256:FindFirstChild("HumanoidRootPart");
	if (not v255 or not v257) then
		v63.Visible = false;
		return;
	end
	v63.Visible = true;
	v63.Size = UDim2.fromOffset(v14.Flags.RadarSize, v14.Flags.RadarSize);
	local v260 = v255.CFrame.LookVector;
	local v261 = math.atan2(-v260.X, -v260.Z);
	local v262 = math.cos(v261);
	local v263 = math.sin(v261);
	local v264 = v257.Position;
	local v265 = math.max(v14.Flags.RadarRange, 246 - (46 + 190));
	local v266 = {};
	local function v267(v433, v434, v435, v436)
		local v437 = v434.X - v264.X;
		local v438 = v434.Z - v264.Z;
		local v439 = math.sqrt((v437 * v437) + (v438 * v438));
		if (v439 > v265) then
			return;
		end
		local v440 = ((v437 * v262) - (v438 * v263)) / v265;
		local v441 = ((v437 * v263) + (v438 * v262)) / v265;
		local v442 = math.clamp((95.5 - (51 + 44)) + (v440 * (0.46 + 0)), 1317.04 - (1114 + 203), 726.96 - (228 + 498));
		local v443 = math.clamp(0.5 + 0 + (v441 * (0.46 + 0)), 663.04 - (174 + 489), 0.96 - 0);
		local v444 = v65(v433, v435, v436);
		v444.Position = UDim2.fromScale(v442, v443);
		v444.Visible = true;
		v266[v433] = true;
	end
	if v14.Flags.RadarPlayers then
		for v695, v696 in ipairs(v0:GetPlayers()) do
			if (v696 ~= v6) then
				local v814 = 0 - 0;
				local v815;
				local v816;
				local v817;
				while true do
					if (v814 == (302 - (115 + 187))) then
						v815 = v696.Character;
						v816 = v815 and v815:FindFirstChildOfClass("Humanoid");
						v814 = 2 - 1;
					end
					if (v814 == 1) then
						v817 = v815 and v815:FindFirstChild("HumanoidRootPart");
						if (v815 and v816 and (v816.Health > (1905 - (830 + 1075))) and v817) then
							local v973 = v14.Flags.TeamCheck and (v6.Team ~= nil) and (v696.Team == v6.Team);
							local v974 = (v973 and Color3.fromRGB(604 - (303 + 221), 1341 - (160 + 1001), 224 + 31)) or Color3.fromRGB(1524 - (231 + 1038), 45 + 20, 55 + 10);
							v267(v696, v817.Position, v974, 364 - (237 + 121));
						end
						break;
					end
				end
			end
		end
	end
	if v14.Flags.RadarNpc then
		for v697, v698 in ipairs(v14.NpcTargets or {}) do
			local v699 = v698.model or v698.part;
			if (v699 and v699.Parent) then
				local v818 = 897 - (525 + 372);
				local v819;
				local v820;
				while true do
					if (v818 == (1162 - (171 + 991))) then
						v819 = (v698.model and (v698.model:FindFirstChild("HumanoidRootPart") or v698.model.PrimaryPart or v698.model:FindFirstChildWhichIsA("BasePart"))) or v698.part;
						v820 = v698.model and v698.model:FindFirstChildOfClass("Humanoid");
						v818 = 4 - 3;
					end
					if (v818 == (2 - 1)) then
						if (v819 and ((v820 == nil) or (v820.Health > 0))) then
							local v975 = (v698.boss and Color3.fromRGB(837 - 582, 536 - 321, 0)) or Color3.fromRGB(57 + 13, 806 - 576, 317 - 207);
							local v976 = (v698.boss and 8) or (5 - 1);
							v267(v699, v819.Position, v975, v976);
						end
						break;
					end
				end
			end
		end
	end
	for v448, v449 in pairs(v64) do
		if not v266[v448] then
			if (not v448 or not v448.Parent) then
				local v821 = 0;
				while true do
					if (v821 == (0 - 0)) then
						pcall(function()
							v449:Destroy();
						end);
						v64[v448] = nil;
						break;
					end
				end
			else
				v449.Visible = false;
			end
		end
	end
end
local v67, v68, v69, v70;
local v71 = {};
do
	local v268, v269 = pcall(function()
		return require(game:GetService("ReplicatedStorage").WarZSession.Ballistics);
	end);
	if (v268 and (type(v269) == "table")) then
		v67 = v269;
		v68 = v269.spread;
		v69 = v269.rotateSpread;
		v70 = v269.getSpread;
		if (type(v68) == "function") then
			v269.spread = function(...)
				local v823 = v68(...);
				if (v14.Running and v14.Flags.NoSpread) then
					local v875 = 0;
					local v876;
					while true do
						if ((1248 - (111 + 1137)) == v875) then
							v876 = v14.Flags.SpreadScale or (158 - (91 + 67));
							if ((typeof(v823) == "Vector2") or (typeof(v823) == "Vector3") or (type(v823) == "number")) then
								return v823 * v876;
							end
							break;
						end
					end
				end
				return v823;
			end;
		end
		if (type(v70) == "function") then
			v269.getSpread = function(...)
				local v824 = v70(...);
				if (v14.Running and v14.Flags.NoSpread and (type(v824) == "number")) then
					return v824 * (v14.Flags.SpreadScale or (0 - 0));
				end
				return v824;
			end;
		end
		if (type(v69) == "function") then
			v269.rotateSpread = function(v825, v826, v827, v828, ...)
				if (v14.Running and v14.Flags.NoSpread) then
					local v877 = 0;
					local v878;
					while true do
						if (v877 == (0 - 0)) then
							v878 = v14.Flags.SpreadScale or (0 + 0);
							return v69(v825, (v826 or (523 - (423 + 100))) * v878, (v827 or 0) * v878, (v828 or (0 + 0)) * v878, ...);
						end
					end
				end
				return v69(v825, v826, v827, v828, ...);
			end;
		end
	end
end
local function v72(v270)
	v14.Flags.CatalogPatch = v270;
	local v272, v273 = pcall(function()
		return require(game:GetService("ReplicatedStorage").WarZSession.ItemCatalog);
	end);
	if (not v272 or (type(v273) ~= "table")) then
		return;
	end
	if v270 then
		local v587 = 0 + 0;
		local v588;
		local v589;
		while true do
			if (v587 == (0 - 0)) then
				if (#v71 > 0) then
					return;
				end
				v588 = {};
				v587 = 1 + 0;
			end
			if ((1 + 0) == v587) then
				v589 = nil;
				function v589(v856, v857)
					local v858 = 771 - (326 + 445);
					while true do
						if (v858 == (0 - 0)) then
							if ((type(v856) ~= "table") or (v857 > (12 - 6)) or v588[v856]) then
								return;
							end
							v588[v856] = true;
							v858 = 2 - 1;
						end
						if (v858 == (712 - (530 + 181))) then
							for v977, v978 in pairs(v856) do
								if (type(v978) == "number") then
									local v1032 = 881 - (614 + 267);
									local v1033;
									while true do
										if (v1032 == (32 - (19 + 13))) then
											v1033 = string.lower(tostring(v977));
											if (v1033:find("recoil", 1 - 0, true) or v1033:find("spread", 3 - 2, true) or v1033:find("bloom", 2 - 1, true)) then
												local v1099 = 0 - 0;
												while true do
													if (v1099 == 0) then
														v71[#v71 + (2 - 1)] = {t=v856,k=v977,v=v978};
														v856[v977] = 0 - 0;
														break;
													end
												end
											end
											break;
										end
									end
								elseif (type(v978) == "table") then
									v589(v978, v857 + 1 + 0);
								end
							end
							break;
						end
					end
				end
				v587 = 3 - 1;
			end
			if (v587 == (3 - 1)) then
				v589(v273, 1812 - (1293 + 519));
				break;
			end
		end
	else
		for v700, v701 in ipairs(v71) do
			pcall(function()
				v701.t[v701.k] = v701.v;
			end);
		end
		table.clear(v71);
	end
end
local function v73(v274)
	local v275 = 0 - 0;
	local v276;
	while true do
		if (v275 == (4 - 3)) then
			if (v276:find("shield") or v276:find("armor") or v276:find("riot") or v276:find("block")) then
				return true;
			end
			if (v274:GetAttribute("IsShield") == true) then
				return true;
			end
			v275 = 3 - 1;
		end
		if (v275 == (0 - 0)) then
			if not v274 then
				return false;
			end
			v276 = v274.Name:lower();
			v275 = 1 - 0;
		end
		if (v275 == (8 - 6)) then
			return false;
		end
	end
end
local function v74(v277)
	local v278 = 0 - 0;
	local v279;
	local v280;
	local v281;
	while true do
		if (v278 == 4) then
			return v281;
		end
		if ((1 + 0) == v278) then
			v279 = v277:FindFirstChild("WarZDamageVolumes69");
			if v279 then
				local v829 = v279:FindFirstChild(v32[v14.Flags.Part] or "Bip01_Head");
				if (v829 and (not v14.Flags.IgnoreShield or not v73(v829))) then
					return v829;
				end
			end
			v278 = 2;
		end
		if (v278 == (1 + 2)) then
			if not v281 then
				for v859, v860 in ipairs(v277:GetDescendants()) do
					if (v860:IsA("BasePart") and (not v14.Flags.IgnoreShield or not v73(v860))) then
						v281 = v860;
						break;
					end
				end
			end
			if (v281 and v14.Flags.IgnoreShield and v73(v281)) then
				return nil;
			end
			v278 = 13 - 9;
		end
		if (v278 == (0 - 0)) then
			if not v277 then
				return nil;
			end
			if v277:IsA("BasePart") then
				local v830 = 0 + 0;
				while true do
					if ((0 - 0) == v830) then
						if (v14.Flags.IgnoreShield and v73(v277)) then
							return nil;
						end
						return v277;
					end
				end
			end
			v278 = 3 - 2;
		end
		if ((1 + 1) == v278) then
			v280 = ((v14.Flags.Part == "หัว") and "Head") or ((v14.Flags.Part == "คอ") and "UpperTorso") or "HumanoidRootPart";
			v281 = v277:FindFirstChild(v280) or v277:FindFirstChild("Head") or v277:FindFirstChild("HumanoidRootPart") or v277.PrimaryPart;
			v278 = 1069 - (507 + 559);
		end
	end
end
local function v75(v282)
	local v283 = 0 - 0;
	local v284;
	local v285;
	while true do
		if (v283 == (2 + 0)) then
			if ((v284 ~= nil) and (v284 ~= "") and (v284 == v285)) then
				return true;
			end
			return false;
		end
		if (v283 == (1096 - (709 + 387))) then
			if not v14.Flags.TeamCheck then
				return false;
			end
			if ((v6.Team ~= nil) and (v282.Team ~= nil) and (v6.Team == v282.Team)) then
				return true;
			end
			v283 = 1859 - (673 + 1185);
		end
		if ((389 - (212 + 176)) == v283) then
			v284 = v6:GetAttribute("SquadId") or v6:GetAttribute("PartyId") or v6:GetAttribute("ClanId");
			v285 = v282:GetAttribute("SquadId") or v282:GetAttribute("PartyId") or v282:GetAttribute("ClanId");
			v283 = 5 - 3;
		end
	end
end
local function v76(v286)
	local v287 = v286.ViewportSize * (0.5 - 0);
	local v288 = v14.Flags.FOV;
	local v289 = v286.CFrame.Position;
	local v290 = RaycastParams.new();
	v290.FilterType = Enum.RaycastFilterType.Exclude;
	v290.IgnoreWater = true;
	local v294 = {};
	if v6.Character then
		table.insert(v294, v6.Character);
	end
	for v450, v451 in ipairs(v0:GetPlayers()) do
		if ((v451 ~= v6) and v451.Character) then
			table.insert(v294, v451.Character);
		end
	end
	for v452, v453 in ipairs(v14.NpcTargets or {}) do
		local v454 = v453.model or v453.part;
		if v454 then
			table.insert(v294, v454);
		end
	end
	v290.FilterDescendantsInstances = v294;
	local v296 = {};
	if v14.Flags.TargetPlayers then
		for v702, v703 in ipairs(v0:GetPlayers()) do
			if ((v703 ~= v6) and not v75(v703)) then
				local v831 = v703.Character;
				local v832 = v831 and v831:FindFirstChildOfClass("Humanoid");
				if (v831 and v832 and (v832.Health > (0 - 0))) then
					v296[#v296 + (1 - 0)] = {key=v703,obj=v831};
				end
			end
		end
	end
	if (v14.Flags.TargetNPC or v14.Flags.TargetBoss) then
		local v590 = v14.NpcTargets;
		if (not v590 or (#v590 == 0)) then
			local v752 = 1956 - (1869 + 87);
			local v753;
			local v754;
			while true do
				if ((0 + 0) == v752) then
					v753, v754 = pcall(collectNpcTargets);
					if v753 then
						local v951 = 1901 - (484 + 1417);
						while true do
							if (v951 == (0 + 0)) then
								v590 = v754;
								v14.NpcTargets = v754;
								break;
							end
						end
					end
					break;
				end
			end
		end
		for v704, v705 in ipairs(v590 or {}) do
			local v706 = v705.model or v705.part;
			local v707 = (v705.boss and v14.Flags.TargetBoss) or (not v705.boss and v14.Flags.TargetNPC);
			if (v706 and v706.Parent and v707) then
				local v833 = 0 - 0;
				local v834;
				while true do
					if (0 == v833) then
						v834 = v705.model and v705.model:FindFirstChildOfClass("Humanoid");
						if ((v834 == nil) or (v834.Health > (0 + 0))) then
							v296[#v296 + (1 - 0)] = {key=v706,obj=v706};
						end
						break;
					end
				end
			end
		end
	end
	local v297, v298 = nil, math.huge;
	for v455, v456 in ipairs(v296) do
		local v457 = v74(v456.obj);
		if v457 then
			local v708 = v457.Position + Vector3.new(0 - 0, v14.Flags.HeightOffset, 0 - 0);
			local v709 = (v708 - v289).Magnitude;
			if (v709 <= v14.Flags.MaxDist) then
				local v835 = 1880 - (446 + 1434);
				local v836;
				local v837;
				while true do
					if ((1283 - (1040 + 243)) == v835) then
						if v14.Flags.Prediction then
							local v980 = (v456.obj:IsA("Model") and (v456.obj:FindFirstChild("HumanoidRootPart") or v457)) or v457;
							local v981 = v457.AssemblyLinearVelocity;
							if ((v981.Magnitude < 0.05) and v980) then
								v981 = v980.AssemblyLinearVelocity;
							end
							local v982 = v709 / math.max(v14.Flags.BulletSpeed, 2 - 1);
							v708 = v708 + (v981 * v982);
						end
						v836, v837 = v286:WorldToViewportPoint(v708);
						v835 = 1848 - (559 + 1288);
					end
					if ((1932 - (609 + 1322)) == v835) then
						if (v837 and (v836.Z > (454 - (13 + 441)))) then
							local v983 = Vector2.new(v836.X, v836.Y);
							local v984 = (v983 - v287).Magnitude;
							local v985 = v14.Flags.Sticky and (v27 == v456.key);
							local v986 = (v985 and (v288 * (3.35 - 2))) or v288;
							if (v984 <= v986) then
								local v1036 = true;
								if v14.Flags.WallCheck then
									local v1071 = v5:Raycast(v289, v708 - v289, v290);
									v1036 = v1071 == nil;
								end
								if v1036 then
									local v1072 = 0 - 0;
									local v1073;
									while true do
										if (v1072 == (0 - 0)) then
											v1073 = (v985 and (v984 - (37235 + 962765))) or v984;
											if (v1073 < v298) then
												v298 = v1073;
												v297 = {player=v456.key,screen=v983,worldPos=v708,err=v984};
											end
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
		end
	end
	return v297;
end
local function v77(v299)
	if (math.abs(v299) < (3 - 2)) then
		return 0 + 0;
	end
	local v300 = math.floor(math.abs(v299));
	return (function()
		if (v299 > (895 - (557 + 338))) then
			return v300;
		else
			return -v300;
		end
	end)();
end
local v78 = 0 + 0;
local v79 = os.clock();
local function v80(v301, v302)
	local v303 = os.clock();
	local v304 = math.clamp(v303 - v79, (2 - 1) / (712 - 472), (1 + 0) / (36 - 16));
	v79 = v303;
	local v305 = tostring(v14.Flags.GameMode or "ปกติ");
	local v306 = math.clamp(v14.Flags.Smooth, 0.05 + 0, 867 - (39 + 827));
	if v305:find("โหมด 1", 2 - 1, true) then
		v306 = math.clamp(v14.Flags.Smooth, 0.3 + 0, 0.5 + 0);
	elseif v305:find("โหมด 2", 1 + 0, true) then
		v306 = math.clamp(v14.Flags.Smooth, 0.7 - 0, 1);
	end
	if (v14.Flags.MobileMode and v302.worldPos) then
		local v591 = v301.CFrame.Position;
		local v592 = CFrame.lookAt(v591, v302.worldPos);
		local v593 = ((v14.Flags.GameMode == "ปกติ") and math.clamp(v14.Flags.CameraLerp, 0.05 + 0, 434 - (153 + 280))) or v306;
		local v594 = (17 - 11) + (v593 * (4 + 18));
		local v595 = (1 + 0) - math.exp(-v594 * v304);
		v301.CFrame = v301.CFrame:Lerp(v592, math.clamp(v595, 0.04 + 0, 104.65 - (103 + 1)));
		return;
	end
	local v307 = v301.ViewportSize * (0.5 + 0);
	local v308 = v302.screen - v307;
	local v309 = v308.Magnitude;
	if (v309 <= (0.8 + 0)) then
		local v597 = 0 + 0;
		while true do
			if (v597 == 0) then
				v26 = Vector2.zero;
				return;
			end
		end
	end
	local v310 = 5 + (v306 * (27 - 9));
	local v311 = math.clamp(v309 / (28 + 17), 667.45 - (89 + 578), 1);
	local v312 = (1 + 0) - math.exp(-(v310 * v311) * v304);
	local v313 = v308 * math.clamp(v312, 0.05 - 0, 1049.55 - (572 + 477));
	local v314 = v313.Magnitude;
	if (v314 > (9 + 56)) then
		v313 = v313.Unit * (40 + 25);
	end
	v26 = v26 + v313;
	local v315 = v77(v26.X);
	v26 = Vector2.new(v26.X - v315, v26.Y);
	local v316 = v77(v26.Y);
	v26 = Vector2.new(v26.X, v26.Y - v316);
	if ((v315 ~= (0 + 0)) or (v316 ~= (86 - (84 + 2)))) then
		v31(v315, v316);
	end
end
v14.Conns[#v14.Conns + 1] = v1.RenderStepped:Connect(function()
	if not v14.Running then
		return;
	end
	local v317 = v5.CurrentCamera;
	if not v317 then
		return;
	end
	local v318 = v14.Flags.ShowFOV;
	if v14.Drawings.fovFrame then
		local v598 = v14.Drawings.fovFrame;
		v598.Visible = v318;
		if v318 then
			local v755 = 1204 - (7 + 1197);
			while true do
				if (v755 == (0 + 0)) then
					v598.Position = UDim2.fromScale(0.5 - 0, 0.5 + 0);
					v598.Size = UDim2.fromOffset(v14.Flags.FOV * (844 - (497 + 345)), v14.Flags.FOV * (1 + 1));
					break;
				end
			end
		end
	end
	if not v40() then
		local v600 = 0 + 0;
		while true do
			if (v600 == (1333 - (605 + 728))) then
				v26 = Vector2.zero;
				v27 = nil;
				v600 = 1 + 0;
			end
			if (v600 == (1 - 0)) then
				return;
			end
		end
	end
	local v319 = v76(v317);
	if not v319 then
		v26 = Vector2.zero;
		v27 = nil;
		return;
	end
	v27 = v319.player;
	v80(v317, v319);
end);
v14.Conns[#v14.Conns + 1 + 0] = v2.InputBegan:Connect(function(v321, v322)
	local v323 = 0 - 0;
	local v324;
	while true do
		if (v323 == (0 + 0)) then
			if v322 then
				return;
			end
			v324 = (v321.KeyCode == v24) or ((v35 ~= nil) and (v321.UserInputType == v35));
			v323 = 2 - 1;
		end
		if (v323 == (1 + 0)) then
			if (v324 and (v14.Flags.AimMode == "กดสลับ")) then
				local v840 = 0 - 0;
				while true do
					if (v840 == (489 - (457 + 32))) then
						v25 = not v25;
						v26 = Vector2.zero;
						v840 = 1 + 0;
					end
					if (v840 == (1 + 0)) then
						v27 = nil;
						break;
					end
				end
			end
			break;
		end
	end
end);
v14.Conns[#v14.Conns + (1403 - (832 + 570))] = v0.PlayerRemoving:Connect(function(v325)
	local v326 = 0 + 0;
	local v327;
	while true do
		if (v326 == (0 - 0)) then
			v327 = v14.ESP[v325];
			if v327 then
				pcall(function()
					v327.hl:Destroy();
				end);
				pcall(function()
					v327.bb:Destroy();
				end);
				if v327.boxFrame then
					pcall(function()
						v327.boxFrame:Destroy();
					end);
				end
				v14.ESP[v325] = nil;
			end
			break;
		end
	end
end);
local v83 = nil;
local function v84(v328)
	local v329 = ((type(gethui) == "function") and gethui()) or game:GetService("CoreGui");
	local v330 = game:GetService("CoreGui");
	local v331 = (v328 and v329) or v330;
	if v14.Drawings.fovGui then
		pcall(function()
			v14.Drawings.fovGui.Parent = v331;
		end);
	end
	if v43 then
		pcall(function()
			v43.Parent = v331;
		end);
	end
	if v46 then
		pcall(function()
			v46.Parent = v331;
		end);
	end
	if v62 then
		pcall(function()
			v62.Parent = v331;
		end);
	end
	for v458, v459 in ipairs(v14.ManagedGuis) do
		if (v459 and v459.Parent) then
			pcall(function()
				v459.Parent = v331;
			end);
		end
	end
end
task.defer(function()
	v84(v14.Flags.Streamproof);
end);
local function v85()
	local v332 = 0 + 0;
	local v333;
	while true do
		if (v332 == (1 + 0)) then
			if v333 then
				local v842 = 0;
				while true do
					if (v842 == (6 - 4)) then
						if v14.Drawings.fovFrame then
							v14.Drawings.fovFrame.Visible = false;
						end
						for v952, v953 in pairs(v14.ESP) do
							pcall(function()
								v953.hl.Enabled = false;
								v953.bb.Enabled = false;
								if v953.boxFrame then
									v953.boxFrame.Visible = false;
								end
							end);
						end
						for v954, v955 in pairs(v14.NpcESP) do
							pcall(function()
								v955.hl.Enabled = false;
								v955.bb.Enabled = false;
							end);
						end
						for v956, v957 in ipairs(v14.ManagedGuis) do
							if (v957 and v957.Parent) then
								pcall(function()
									v957.Enabled = false;
								end);
							end
						end
						break;
					end
					if (v842 == (0 + 0)) then
						v83 = {Aimbot=v14.Flags.Aimbot,ShowFOV=v14.Flags.ShowFOV,ESP=v14.Flags.ESP,NpcESP=v14.Flags.NpcESP,BossESP=v14.Flags.BossESP,WalkSpeed=v14.Flags.WalkSpeed,InfStamina=v14.Flags.InfStamina};
						v14.Flags.Aimbot = false;
						v14.Flags.ShowFOV = false;
						v14.Flags.ESP = false;
						v842 = 1;
					end
					if (v842 == (797 - (588 + 208))) then
						v14.Flags.NpcESP = false;
						v14.Flags.BossESP = false;
						v14.Flags.WalkSpeed = 43 - 27;
						v14.Flags.InfStamina = false;
						v842 = 1802 - (884 + 916);
					end
				end
			else
				if v83 then
					local v882 = 0 - 0;
					while true do
						if (v882 == (0 - 0)) then
							for v996, v997 in pairs(v83) do
								v14.Flags[v996] = v997;
							end
							v83 = nil;
							break;
						end
					end
				end
				for v861, v862 in ipairs(v14.ManagedGuis) do
					if (v862 and v862.Parent) then
						pcall(function()
							v862.Enabled = true;
						end);
					end
				end
			end
			break;
		end
		if (v332 == (0 - 0)) then
			v14.Flags.PanicState = not v14.Flags.PanicState;
			v333 = v14.Flags.PanicState;
			v332 = 1 + 0;
		end
	end
end
v14.Conns[#v14.Conns + 1 + 0] = v2.InputBegan:Connect(function(v334, v335)
	if v335 then
		return;
	end
	if (v334.KeyCode == Enum.KeyCode.End) then
		v85();
	end
end);
v14.Conns[#v14.Conns + 1] = v6.Idled:Connect(function()
	if (not v14.Running or not v14.Flags.AntiAFK) then
		return;
	end
	pcall(function()
		local v460 = game:GetService("VirtualUser");
		v460:CaptureController();
		v460:ClickButton2(Vector2.new());
	end);
end);
v7[v9] = function()
	local v336 = 0;
	while true do
		if (v336 == 1) then
			table.clear(v14.Conns);
			if v14.Drawings.fovGui then
				pcall(function()
					v14.Drawings.fovGui:Destroy();
				end);
			end
			v336 = 655 - (232 + 421);
		end
		if (v336 == (1892 - (1569 + 320))) then
			for v757, v758 in ipairs(v14.ManagedGuis) do
				if (v758 and v758.Parent) then
					pcall(function()
						v758:Destroy();
					end);
				end
			end
			table.clear(v14.ManagedGuis);
			break;
		end
		if (v336 == (1 + 1)) then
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
			v336 = 6 - 3;
		end
		if (v336 == (0 + 0)) then
			v14.Running = false;
			for v759, v760 in ipairs(v14.Conns) do
				pcall(function()
					v760:Disconnect();
				end);
			end
			v336 = 2 - 1;
		end
	end
end;
task.spawn(function()
	while v14.Running do
		pcall(v61);
		pcall(v66);
		task.wait(0.05 - 0);
	end
end);
v14.Conns[#v14.Conns + (606 - (316 + 289))] = v1.Heartbeat:Connect(function(v337)
	if not v14.Running then
		return;
	end
	if (v14.Flags.WalkSpeed <= (41 - 25)) then
		return;
	end
	local v338 = v6.Character;
	local v339 = v338 and v338:FindFirstChildOfClass("Humanoid");
	local v340 = v338 and v338:FindFirstChild("HumanoidRootPart");
	if (v339 and v340 and (v339.MoveDirection.Magnitude > 0)) then
		local v602 = 0 + 0;
		local v603;
		while true do
			if (v602 == (1453 - (666 + 787))) then
				v603 = math.clamp((v14.Flags.WalkSpeed - (441 - (360 + 65))) * (0.08 + 0), 254 - (79 + 175), 1.2 - 0);
				v340.CFrame = v340.CFrame + (v339.MoveDirection * v603 * v337);
				break;
			end
		end
	end
end);
local v88 = {};
local function v89()
	local v341 = 0 + 0;
	while true do
		if (v341 == (0 - 0)) then
			table.clear(v88);
			if ((type(getgc) ~= "function") or (type(debug) ~= "table") or (type(debug.getupvalues) ~= "function")) then
				return;
			end
			v341 = 1;
		end
		if ((1888 - (687 + 1200)) == v341) then
			for v761, v762 in ipairs(getgc(false)) do
				if ((type(v762) == "function") and (not iscclosure or not iscclosure(v762))) then
					local v863 = 0 - 0;
					local v864;
					local v865;
					while true do
						if (v863 == (900 - (503 + 396))) then
							if (v865:find("MovementController", 1, true) or v865:find("SoundController", 1711 - (556 + 1154), true)) then
								local v999, v1000 = pcall(debug.getupvalues, v762);
								if (v999 and (type(v1000) == "table")) then
									for v1074, v1075 in pairs(v1000) do
										if ((type(v1075) == "number") and (v1075 >= (181 - (92 + 89))) and (v1075 <= (193 - 93)) and ((v1074 == (1 + 0)) or (v1074 == (2 + 0)))) then
											v88[#v88 + (3 - 2)] = {fn=v762,idx=v1074};
										end
									end
								end
							end
							break;
						end
						if (v863 == (0 + 0)) then
							v864 = debug.getinfo and debug.getinfo(v762, "S");
							v865 = (v864 and v864.short_src) or "";
							v863 = 2 - 1;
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
		local v461 = 0 + 0;
		while true do
			if (v461 == (64 - (29 + 35))) then
				if v14.Flags.InfStamina then
					pcall(v89);
				end
				task.wait(6);
				break;
			end
		end
	end
end);
task.spawn(function()
	while v14.Running do
		local v462 = 0 + 0;
		while true do
			if (v462 == 0) then
				if (v14.Flags.InfStamina and (type(debug) == "table") and (type(debug.setupvalue) == "function")) then
					for v883, v884 in ipairs(v88) do
						local v885, v886 = pcall(debug.getupvalue, v884.fn, v884.idx);
						if (v885 and (type(v886) == "number") and (v886 < (298 - 198))) then
							pcall(debug.setupvalue, v884.fn, v884.idx, 48 + 52);
						end
					end
				end
				task.wait(0.15 - 0);
				break;
			end
		end
	end
end);
local v90 = {"med","kit","bandage","heal","potion","drink","soda","water","food","bean","pain","pill","syringe","morphine","antibiotic","ยา","ผ้าพันแผล","น้ำ","อาหาร","กล่องพยาบาล"};
local function v91()
	local v342 = 789 - (766 + 23);
	local v343;
	local v344;
	while true do
		if ((9 - 7) == v342) then
			if v344 then
				for v866, v867 in ipairs(v344:GetChildren()) do
					if v867:IsA("Tool") then
						local v936 = v867.Name:lower();
						for v959, v960 in ipairs(v90) do
							if v936:find(v960, 53 - (51 + 1), true) then
								return v867, false;
							end
						end
					end
				end
			end
			return nil;
		end
		if (v342 == (1 - 0)) then
			if not v343 then
				return nil;
			end
			for v763, v764 in ipairs(v343:GetChildren()) do
				if v764:IsA("Tool") then
					local v868 = v764.Name:lower();
					for v887, v888 in ipairs(v90) do
						if v868:find(v888, 1 - 0, true) then
							return v764, true;
						end
					end
				end
			end
			v342 = 2;
		end
		if (v342 == (0 - 0)) then
			v343 = v6.Character;
			v344 = v6:FindFirstChildOfClass("Backpack");
			v342 = 1 + 0;
		end
	end
end
task.spawn(function()
	local v345 = game:GetService("VirtualInputManager");
	local v346 = 0 - 0;
	while v14.Running do
		if v14.Flags.AutoAction then
			local v718 = v6.Character;
			local v719 = v718 and v718:FindFirstChildOfClass("Humanoid");
			if (v719 and (v719.Health > (1073 - (1036 + 37))) and (v719.MaxHealth > (0 + 0))) then
				local v844 = (v719.Health / v719.MaxHealth) * (194 - 94);
				if ((v844 <= v14.Flags.ActionThreshold) and ((os.clock() - v346) >= v14.Flags.HealCooldown)) then
					local v889 = 0 + 0;
					local v890;
					local v891;
					while true do
						if (v889 == (1480 - (641 + 839))) then
							v346 = os.clock();
							if (v14.Flags.AutoHealKey and (v14.Flags.AutoHealKey ~= "None")) then
								local v1039 = 1443 - (496 + 947);
								local v1040;
								local v1041;
								while true do
									if ((913 - (910 + 3)) == v1039) then
										v1040, v1041 = pcall(function()
											return Enum.KeyCode[v14.Flags.AutoHealKey];
										end);
										if (v1040 and v1041) then
											pcall(function()
												local v1102 = 0 - 0;
												while true do
													if (v1102 == (1685 - (1466 + 218))) then
														v345:SendKeyEvent(false, v1041, false, game);
														break;
													end
													if (v1102 == (0 + 0)) then
														v345:SendKeyEvent(true, v1041, false, game);
														task.wait(1148.05 - (556 + 592));
														v1102 = 1 + 0;
													end
												end
											end);
										end
										break;
									end
								end
							end
							v889 = 809 - (329 + 479);
						end
						if (v889 == (855 - (174 + 680))) then
							v890, v891 = v91();
							if v890 then
								local v1042 = v718:FindFirstChildOfClass("Tool");
								if not v891 then
									local v1076 = 0 - 0;
									while true do
										if (v1076 == (0 - 0)) then
											v719:EquipTool(v890);
											task.wait(0.15 + 0);
											break;
										end
									end
								end
								if (v890.Parent == v718) then
									pcall(function()
										v890:Activate();
									end);
									task.wait(739.25 - (396 + 343));
								end
								if (v1042 and (v1042.Parent == v6:FindFirstChildOfClass("Backpack"))) then
									v719:EquipTool(v1042);
								end
							end
							break;
						end
					end
				end
			end
		end
		task.wait(0.2 + 0);
	end
end);
v14.NpcTargets = {};
local function v93()
	local v347 = {};
	for v463, v464 in ipairs(v5:GetDescendants()) do
		if (v464:IsA("Model") and (v464 ~= v6.Character)) then
			local v720 = 1477 - (29 + 1448);
			local v721;
			local v722;
			local v723;
			local v724;
			while true do
				if (v720 == (1391 - (135 + 1254))) then
					if ((v722 ~= nil) or (v723 == true) or (v721 == "SuperZombie") or (v724 == (29797 - 9590))) then
						v347[#v347 + (3 - 2)] = {model=v464,boss=((v721 == "SuperZombie") or (v724 == (94348 - 74141)))};
					end
					break;
				end
				if (v720 == (183 - (156 + 26))) then
					v723 = v464:GetAttribute("WarZZombiePlacement");
					v724 = v464:GetAttribute("StatId");
					v720 = 2;
				end
				if (v720 == (0 + 0)) then
					v721 = v464:GetAttribute("Variant");
					v722 = v464:GetAttribute("WarZZombieId");
					v720 = 1 + 0;
				end
			end
		end
	end
	local v348 = v5:FindFirstChild("WarZBossHitProxies");
	if v348 then
		for v725, v726 in ipairs(v348:GetChildren()) do
			if v726:IsA("BasePart") then
				v347[#v347 + (1528 - (389 + 1138))] = {part=v726,boss=true};
			end
		end
	end
	return v347;
end
task.spawn(function()
	while v14.Running do
		if (v14.Flags.NpcESP or v14.Flags.BossESP) then
			local v727, v728 = pcall(v93);
			if v727 then
				v14.NpcTargets = v728;
			end
		end
		task.wait(574.5 - (102 + 472));
	end
end);
local function v94(v349, v350, v351)
	local v352 = v349 and v349[v350];
	if (type(v352) ~= "function") then
		return nil;
	end
	local v353, v354 = pcall(v352, v349, v351);
	if (v353 and (v354 ~= nil)) then
		return v354;
	end
	local v355, v356 = pcall(v352, v349, v351.Name or v351.Text or v350, v351);
	if v355 then
		return v356;
	end
	warn("[ZYROX] widget " .. v350 .. " ล้มเหลว: " .. tostring(v354));
	return nil;
end
local function v95(v357, v358, ...)
	local v359 = 0;
	local v360;
	local v361;
	while true do
		if (v359 == (0 + 0)) then
			v360, v361 = pcall(v358, ...);
			if not v360 then
				warn("[ZYROX SHOP] " .. v357 .. ": " .. tostring(v361));
				v18(v357 .. " ล้มเหลว: " .. tostring(v361));
			end
			v359 = 1 + 0;
		end
		if (v359 == (1 + 0)) then
			return v360;
		end
	end
end
local v96 = {};
local v97, v98, v99 = 1545 - (320 + 1225), 0 - 0, os.clock();
local v100;
local function v101()
	local v362, v363 = pcall(identifyexecutor);
	return (v362 and (type(v363) == "string") and v363) or "Unknown";
end
local function v102()
	local v364, v365 = pcall(function()
		return v3.Network.ServerStatsItem["Data Ping"]:GetValue();
	end);
	return (v364 and math.floor(v365)) or (0 + 0);
end
local function v103()
	if not (v96.Character and v96.Server) then
		return;
	end
	local v366 = v6.Character;
	local v367 = v366 and v366:FindFirstChildOfClass("Humanoid");
	local v368 = v366 and v366:FindFirstChild("HumanoidRootPart");
	local v369;
	if (v367 and v368) then
		local v604 = v368.Position;
		local v605 = (v367.UseJumpPower and v367.JumpPower) or v367.JumpHeight;
		v369 = {("%s: %d / %d"):format("Health / เลือด", math.floor(v367.Health), math.floor(v367.MaxHealth)),("%s: %d"):format("Speed / ความเร็ว", math.floor(v367.WalkSpeed)),("%s: %d"):format("Jump / กระโดด", math.floor(v605)),("%s: %d, %d, %d"):format("Position / ตำแหน่ง", math.floor(v604.X), math.floor(v604.Y), math.floor(v604.Z)),("%s: %s"):format("State / สถานะ", v367:GetState().Name)};
	else
		v369 = {"No character (respawning) / ไม่มีตัวละคร"};
	end
	v96.Character:SetContent(table.concat(v369, "\n"));
	v96.Server:SetContent(table.concat({("FPS: %d"):format(v98),("Ping: %d ms"):format(v102()),("%s: %d / %d"):format("Players / ผู้เล่น", #v0:GetPlayers(), v0.MaxPlayers),("%s: %s"):format("Team / ทีม", (v6.Team and v6.Team.Name) or "-")}, "\n"));
end
local function v104(v370)
	local v371 = 0 - 0;
	local v372;
	while true do
		if (v371 == (1027 - (834 + 192))) then
			for v765, v766 in ipairs({"Expand","Open","SetOpen","SetExpanded"}) do
				if (type(v372[v766]) == "function") then
					if pcall(v372[v766], v372, true) then
						break;
					end
				end
			end
			pcall(function()
				v372.Collapsed = false;
			end);
			break;
		end
		if (v371 == (304 - (300 + 4))) then
			v372 = v370:AddLeftGroupbox(v22("Account", "บัญชี"), "star");
			v372:AddParagraph({Title=(v6.DisplayName .. " (@" .. v6.Name .. ")"),Content=table.concat({("UserId: " .. tostring(v6.UserId)),("Account age / อายุบัญชี: " .. tostring(v6.AccountAge) .. " days / วัน"),("Membership / สมาชิก: " .. v6.MembershipType.Name),("Executor / ตัวรัน: " .. v101())}, "\n")});
			v371 = 2 - 1;
		end
	end
end
local function v105(v373)
	local v374 = v373:AddLeftGroupbox(v22("Character", "ตัวละคร"), "star");
	v96.Character = v374:AddParagraph({Title=v22("Live", "สด"),Content="-"});
end
local function v106(v376)
	local v377 = 0 - 0;
	local v378;
	local v379;
	while true do
		if (v377 == (0 - 0)) then
			v378 = v376:AddRightGroupbox(v22("Server", "เซิร์ฟเวอร์"), "eye");
			v379 = v378:AddParagraph({Title=("Place " .. tostring(game.PlaceId)),Content=table.concat({("PlaceId: " .. tostring(game.PlaceId)),("GameId: " .. tostring(game.GameId)),("JobId: " .. (((game.JobId ~= "") and game.JobId) or "-"))}, "\n")});
			v377 = 1 + 0;
		end
		if (v377 == (2 - 1)) then
			v96.Server = v378:AddParagraph({Title=v22("Live", "สด"),Content="-"});
			task.spawn(function()
				local v768 = 0 + 0;
				local v769;
				local v770;
				while true do
					if (v768 == (0 + 0)) then
						v769, v770 = pcall(function()
							return v4:GetProductInfo(game.PlaceId);
						end);
						if (v769 and v770 and v770.Name and v379.SetTitle) then
							pcall(v379.SetTitle, v379, v770.Name);
						end
						break;
					end
				end
			end);
			break;
		end
	end
end
local function v107(v380)
	local v381 = v380:AddTab(v22("Mode", "กระสุนดูดหัว"), "star", v22("Mode & Target Settings", "ตั้งค่าโหมดและเป้าหมาย"));
	local v382 = v381:AddLeftGroupbox(v22("Target Mode", "กระสุนดูดหัว"), "star");
	local v383 = v381:AddRightGroupbox(v22("Options", "ตัวเลือกเพิ่มเติม"), "eye");
	local v384 = {"ปกติ","โหมด 1 ค่า0.3-0.5","โหมด 2 ค่า0.7-1.0"};
	v94(v382, "AddDropdown", {Name=v22("Operation Mode", "โหมดการทำงาน"),Text=v22("Operation Mode", "โหมดการทำงาน"),Options=v384,Values=v384,Default=v14.Flags.GameMode,Callback=function(v465)
		local v466 = 1414 - (1001 + 413);
		while true do
			if (v466 == (0 - 0)) then
				v14.Flags.GameMode = v465;
				if tostring(v465):find("โหมด 1", 883 - (244 + 638), true) then
					local v869 = 693 - (627 + 66);
					while true do
						if (v869 == (2 - 1)) then
							v14.Flags.CameraLerp = 602.4 - (512 + 90);
							break;
						end
						if (v869 == (1906 - (1665 + 241))) then
							v14.Flags.Aimbot = true;
							v14.Flags.Smooth = 0.4 + 0;
							v869 = 718 - (373 + 344);
						end
					end
				elseif tostring(v465):find("โหมด 2", 1 + 0, true) then
					local v938 = 0 + 0;
					while true do
						if (v938 == (1 + 0)) then
							v14.Flags.CameraLerp = 0.85 - 0;
							break;
						end
						if (v938 == (0 - 0)) then
							v14.Flags.Aimbot = true;
							v14.Flags.Smooth = 0.85 + 0;
							v938 = 1100 - (35 + 1064);
						end
					end
				end
				break;
			end
		end
	end});
	v94(v382, "AddToggle", {Name=v22("Players", "ผู้เล่น (Players)"),Text=v22("Players", "ผู้เล่น (Players)"),Default=v14.Flags.TargetPlayers,Callback=function(v467)
		v14.Flags.TargetPlayers = v467;
	end});
	v94(v382, "AddToggle", {Name=v22("NPC / Monsters", "มอนสเตอร์ทั่วไป"),Text=v22("NPC / Monsters", "มอนสเตอร์ทั่วไป"),Default=v14.Flags.TargetNPC,Callback=function(v469)
		v14.Flags.TargetNPC = v469;
	end});
	v94(v382, "AddToggle", {Name=v22("Bosses", "บอส (Bosses)"),Text=v22("Bosses", "บอส (Bosses)"),Default=v14.Flags.TargetBoss,Callback=function(v471)
		v14.Flags.TargetBoss = v471;
	end});
	v94(v383, "AddToggle", {Name=v22("Ignore Shield", "ข้ามส่วนที่เป็นโล่"),Text=v22("Ignore Shield", "ข้ามส่วนที่เป็นโล่"),Default=v14.Flags.IgnoreShield,Callback=function(v473)
		v14.Flags.IgnoreShield = v473;
	end});
	v94(v383, "AddToggle", {Name=v22("Team Check", "เช็กทีมเดียวกัน"),Text=v22("Team Check", "เช็กทีมเดียวกัน"),Default=v14.Flags.TeamCheck,Callback=function(v475)
		v14.Flags.TeamCheck = v475;
	end});
end
local function v108(v385)
	local v386 = v385:AddTab(v22("Aimbot", "ล็อคหัว"), "star", v22("Aim assist & FOV", "ช่วยเล็งและวง FOV"));
	local v387 = v386:AddLeftGroupbox(v22("Aim", "ตั้งค่าการล็อคเป้า"), "star");
	local v388 = v386:AddRightGroupbox(v22("Accuracy", "ความแม่นยำ"), "eye");
	v94(v387, "AddToggle", {Name=v22("Enable Aimbot", "เปิดใช้งานล็อคหัว"),Text=v22("Enable Aimbot", "เปิดใช้งานล็อคหัว"),Description="เล็งเป้าอัตโนมัติเข้าไปที่จุดที่เลือก",Desc="เล็งเป้าอัตโนมัติเข้าไปที่จุดที่เลือก",Default=false,Callback=function(v477)
		v14.Flags.Aimbot = v477;
	end});
	v94(v387, "AddDropdown", {Name=v22("Mode", "โหมดการทำงาน"),Text=v22("Mode", "โหมดการทำงาน"),Description="กดค้าง = ต้องกดปุ่มค้างไว้ / กดสลับ = กดครั้งเดียวเปิด-ปิด",Desc="กดค้าง = ต้องกดปุ่มค้างไว้ / กดสลับ = กดครั้งเดียวเปิด-ปิด",Options={"กดค้าง","กดสลับ"},Values={"กดค้าง","กดสลับ"},Default="กดค้าง",Callback=function(v479)
		v14.Flags.AimMode = v479;
		v25 = false;
		v26 = Vector2.zero;
	end});
	v94(v387, "AddDropdown", {Name=v22("Aim Button", "ปุ่มที่ใช้ล็อค"),Text=v22("Aim Button", "ปุ่มที่ใช้ล็อค"),Description="คลิกซ้าย / คลิกขวา / ปุ่มกลาง / ปุ่มข้างเมาส์",Desc="คลิกซ้าย / คลิกขวา / ปุ่มกลาง / ปุ่มข้างเมาส์",Options=v33,Values=v33,Default="คลิกขวา",Callback=function(v482)
		v14.Flags.Button = v482;
		v36();
		v25 = false;
		v26 = Vector2.zero;
	end});
	v94(v387, "AddKeybind", {Name=v22("Backup Key", "ปุ่มสำรอง (คีย์บอร์ด)"),Text=v22("Backup Key", "ปุ่มสำรอง (คีย์บอร์ด)"),Description="ใช้ได้ตลอดเวลาแม้เลือกปุ่มเมาส์",Desc="ใช้ได้ตลอดเวลาแม้เลือกปุ่มเมาส์",Default=Enum.KeyCode.E,Callback=function(v485)
		local v486 = 0 - 0;
		while true do
			if (v486 == (0 + 0)) then
				if ((typeof(v485) == "EnumItem") and (v485.EnumType == Enum.KeyCode)) then
					v24 = v485;
				elseif ((typeof(v485) == "string") and Enum.KeyCode[v485]) then
					v24 = Enum.KeyCode[v485];
				end
				v25 = false;
				break;
			end
		end
	end});
	v94(v387, "AddToggle", {Name=v22("Show FOV Circle", "แสดงวง FOV"),Text=v22("Show FOV Circle", "แสดงวง FOV"),Description="เปิด-ปิดการแสดงวง FOV อิสระ",Desc="เปิด-ปิดการแสดงวง FOV อิสระ",Default=true,Callback=function(v487)
		v14.Flags.ShowFOV = v487;
	end});
	v94(v388, "AddSlider", {Name=v22("FOV Radius", "รัศมีวง FOV"),Text=v22("FOV Radius", "รัศมีวง FOV"),Min=(273 - (236 + 17)),Max=(1636 - (298 + 938)),Step=5,Rounding=(1259 - (233 + 1026)),Default=(125 + 35),Suffix=" px",Callback=function(v489)
		v14.Flags.FOV = v489;
	end});
	v94(v388, "AddSlider", {Name=v22("Aim Speed", "ความเร็วเล็ง"),Text=v22("Aim Speed", "ความเร็วเล็ง"),Description="ยิ่งสูงยิ่งเร็ว แต่ถ้าสูงเกินจะแกว่ง",Desc="ยิ่งสูงยิ่งเร็ว แต่ถ้าสูงเกินจะแกว่ง",Min=(1666.1 - (636 + 1030)),Max=(4 - 3),Step=(0.05 + 0),Rounding=2,Default=(0.85 + 0),Callback=function(v491)
		v14.Flags.Smooth = v491;
	end});
	v94(v388, "AddSlider", {Name=v22("Max Distance", "ระยะเล็งสูงสุด"),Text=v22("Max Distance", "ระยะเล็งสูงสุด"),Min=(15 + 35),Max=(102 + 1398),Step=25,Rounding=(221 - (55 + 166)),Default=(117 + 483),Suffix=" studs",Callback=function(v493)
		v14.Flags.MaxDist = v493;
	end});
	v94(v388, "AddDropdown", {Name=v22("Target Part", "จุดเล็ง"),Text=v22("Target Part", "จุดเล็ง"),Description="หัว = แม่นที่สุด (เล็งกลางหัว)",Desc="หัว = แม่นที่สุด (เล็งกลางหัว)",Options={"หัว","คอ","อก"},Values={"หัว","คอ","อก"},Default="หัว",Callback=function(v495)
		v14.Flags.Part = v495;
	end});
	v94(v388, "AddSlider", {Name=v22("Height Offset", "ปรับความสูงจุดเล็ง"),Text=v22("Height Offset", "ปรับความสูงจุดเล็ง"),Description="ค่าบวก = เล็งสูงขึ้น / ค่าลบ = เล็งต่ำลง",Desc="ค่าบวก = เล็งสูงขึ้น / ค่าลบ = เล็งต่ำลง",Min=-(1369 - (34 + 1334)),Max=(1 + 1),Step=(0.05 + 0),Rounding=(1285 - (1035 + 248)),Default=(21 - (20 + 1)),Callback=function(v497)
		v14.Flags.HeightOffset = v497;
	end});
	v94(v388, "AddToggle", {Name=v22("Wall Check", "เช็คกำแพง"),Text=v22("Wall Check", "เช็คกำแพง"),Description="ไม่เล็งทะลุกำแพง",Desc="ไม่เล็งทะลุกำแพง",Default=true,Callback=function(v499)
		v14.Flags.WallCheck = v499;
	end});
	v94(v388, "AddToggle", {Name=v22("Prediction", "คำนวณล่วงหน้า"),Text=v22("Prediction", "คำนวณล่วงหน้า"),Description="นำเป้าตามความเร็วของเป้าหมาย",Desc="นำเป้าตามความเร็วของเป้าหมาย",Default=true,Callback=function(v501)
		v14.Flags.Prediction = v501;
	end});
	v94(v388, "AddSlider", {Name=v22("Bullet Speed", "ความเร็วกระสุน"),Text=v22("Bullet Speed", "ความเร็วกระสุน"),Min=100,Max=(1563 + 1437),Step=(670 - (47 + 573)),Rounding=(0 + 0),Default=(3822 - 2922),Callback=function(v503)
		v14.Flags.BulletSpeed = v503;
	end});
	v94(v388, "AddToggle", {Name=v22("Sticky Target", "ล็อคเป้าเดิม"),Text=v22("Sticky Target", "ล็อคเป้าเดิม"),Description="ไม่สลับไปเป้าอื่นระหว่างเล็ง",Desc="ไม่สลับไปเป้าอื่นระหว่างเล็ง",Default=true,Callback=function(v505)
		v14.Flags.Sticky = v505;
	end});
	v94(v387, "AddToggle", {Name=v22("Mobile Mode", "โหมดมือถือ (หมุนกล้อง)"),Text=v22("Mobile Mode", "โหมดมือถือ (หมุนกล้อง)"),Default=v14.Flags.MobileMode,Callback=function(v507)
		v14.Flags.MobileMode = v507;
	end});
	v94(v387, "AddDropdown", {Name=v22("Mobile Trigger", "รูปแบบการทำงานมือถือ"),Text=v22("Mobile Trigger", "รูปแบบการทำงานมือถือ"),Options={"แตะหน้าจอค้าง","เปิดตลอดเวลา","กดซูมเพื่อล็อค"},Values={"แตะหน้าจอค้าง","เปิดตลอดเวลา","กดซูมเพื่อล็อค"},Default=v14.Flags.MobileTrigger,Callback=function(v509)
		v14.Flags.MobileTrigger = v509;
	end});
	v94(v388, "AddSlider", {Name=v22("Camera Smoothness", "ความนุ่มนวลกล้อง (มือถือ)"),Text=v22("Camera Smoothness", "ความนุ่มนวลกล้อง (มือถือ)"),Min=(0.05 - 0),Max=(969 - (478 + 490)),Step=(0.05 - 0),Rounding=(2 + 0),Default=v14.Flags.CameraLerp,Callback=function(v511)
		v14.Flags.CameraLerp = v511;
	end});
end
local function v109(v389)
	local v390 = 1172 - (786 + 386);
	local v391;
	local v392;
	local v393;
	local v394;
	while true do
		if (v390 == 3) then
			v94(v393, "AddParagraph", {Title=v22("ESP", "ESP"),Content="แสดงชื่อ ระยะทาง หลอดเลือด และกล่องรอบตัวผู้เล่นที่ยังมีชีวิต\nESP shows name, distance, health bar and box for alive players."});
			v394 = v391:AddRightGroupbox(v22("2D Radar", "เรด้ารอบตัว (2D Radar)"), "eye");
			v94(v394, "AddToggle", {Name=v22("Enable Radar", "เปิดเรด้ารอบตัว"),Text=v22("Enable Radar", "เปิดเรด้ารอบตัว"),Default=v14.Flags.Radar,Callback=function(v772)
				v14.Flags.Radar = v772;
			end});
			v390 = 12 - 8;
		end
		if (v390 == (1383 - (1055 + 324))) then
			v94(v394, "AddToggle", {Name=v22("Show Players on Radar", "แสดงผู้เล่นบนเรดาร์ (สีแดง)"),Text=v22("Show Players on Radar", "แสดงผู้เล่นบนเรดาร์ (สีแดง)"),Default=v14.Flags.RadarPlayers,Callback=function(v774)
				v14.Flags.RadarPlayers = v774;
			end});
			v94(v394, "AddToggle", {Name=v22("Show NPC / Boss on Radar", "แสดงซอมบี้ & บอส (เขียว/ทอง)"),Text=v22("Show NPC / Boss on Radar", "แสดงซอมบี้ & บอส (เขียว/ทอง)"),Default=v14.Flags.RadarNpc,Callback=function(v776)
				v14.Flags.RadarNpc = v776;
			end});
			v94(v394, "AddSlider", {Name=v22("Radar Range", "ระยะสแกนเรดาร์ (ม.)"),Text=v22("Radar Range", "ระยะสแกนเรดาร์ (ม.)"),Min=(1440 - (1093 + 247)),Max=(889 + 111),Step=(22 + 28),Rounding=(0 + 0),Default=v14.Flags.RadarRange,Callback=function(v778)
				v14.Flags.RadarRange = v778;
			end});
			v390 = 1822 - (772 + 1045);
		end
		if (v390 == (1 + 0)) then
			v94(v392, "AddToggle", {Name=v22("Enable ESP", "เปิด ESP ผู้เล่น"),Text=v22("Enable ESP", "เปิด ESP ผู้เล่น"),Default=true,Callback=function(v780)
				v14.Flags.ESP = v780;
			end});
			v94(v392, "AddToggle", {Name=v22("Box", "กล่องรอบตัว"),Text=v22("Box", "กล่องรอบตัว"),Default=true,Callback=function(v782)
				v14.Flags.ESPBox = v782;
			end});
			v94(v392, "AddToggle", {Name=v22("Name", "ชื่อผู้เล่น"),Text=v22("Name", "ชื่อผู้เล่น"),Default=true,Callback=function(v784)
				v14.Flags.ESPName = v784;
			end});
			v390 = 7 - 5;
		end
		if (v390 == (0 - 0)) then
			v391 = v389:AddTab(v22("ESP", "ESP"), "eye", v22("Player ESP", "มองเห็นผู้เล่น"));
			v392 = v391:AddLeftGroupbox(v22("Players", "มองเห็นผู้เล่น"), "eye");
			v393 = v391:AddRightGroupbox(v22("Info", "ข้อมูล"), "star");
			v390 = 1;
		end
		if ((5 - 3) == v390) then
			v94(v392, "AddToggle", {Name=v22("Health", "หลอดเลือด"),Text=v22("Health", "หลอดเลือด"),Default=true,Callback=function(v786)
				v14.Flags.ESPHealth = v786;
			end});
			v94(v392, "AddToggle", {Name=v22("Distance", "ระยะทาง"),Text=v22("Distance", "ระยะทาง"),Default=true,Callback=function(v788)
				v14.Flags.ESPDist = v788;
			end});
			v94(v392, "AddSlider", {Name=v22("Max ESP Distance", "ระยะ ESP สูงสุด"),Text=v22("Max ESP Distance", "ระยะ ESP สูงสุด"),Min=(251 - 151),Max=(712 + 1288),Step=(192 - 142),Rounding=(0 - 0),Default=(604 + 196),Suffix=" studs",Callback=function(v790)
				v14.Flags.ESPMaxDist = v790;
			end});
			v390 = 7 - 4;
		end
		if (v390 == (693 - (364 + 324))) then
			v94(v394, "AddSlider", {Name=v22("Radar Size", "ขนาดวงเรดาร์บนจอ"),Text=v22("Radar Size", "ขนาดวงเรดาร์บนจอ"),Min=(274 - 174),Max=(1104 - 844),Step=(23 - 13),Rounding=(0 + 0),Default=v14.Flags.RadarSize,Callback=function(v792)
				v14.Flags.RadarSize = v792;
			end});
			break;
		end
	end
end
local function v110(v395)
	local v396 = v395:AddTab(v22("NPC & Boss", "มอนสเตอร์ & บอส"), "eye", v22("NPC & Boss Detection", "ตรวจจับมอนสเตอร์และบอส"));
	local v397 = v396:AddLeftGroupbox(v22("Detection", "การตรวจจับ"), "eye");
	local v398 = v396:AddRightGroupbox(v22("Display", "การแสดงผล"), "star");
	v94(v397, "AddToggle", {Name=v22("NPC / Zombie", "ตรวจจับซอมบี้ / มอนสเตอร์"),Text=v22("NPC / Zombie", "ตรวจจับซอมบี้ / มอนสเตอร์"),Default=false,Callback=function(v513)
		v14.Flags.NpcESP = v513;
	end});
	v94(v397, "AddToggle", {Name=v22("Boss", "ตรวจจับบอส"),Text=v22("Boss", "ตรวจจับบอส"),Default=false,Callback=function(v515)
		v14.Flags.BossESP = v515;
	end});
	v94(v398, "AddToggle", {Name=v22("Show HP", "แสดงหลอดเลือด"),Text=v22("Show HP", "แสดงหลอดเลือด"),Default=false,Callback=function(v517)
		v14.Flags.NpcShowHP = v517;
	end});
	v94(v398, "AddToggle", {Name=v22("Show Distance", "แสดงระยะทาง"),Text=v22("Show Distance", "แสดงระยะทาง"),Default=false,Callback=function(v519)
		v14.Flags.NpcShowDist = v519;
	end});
	v94(v398, "AddToggle", {Name=v22("Show Name", "แสดงชื่อ"),Text=v22("Show Name", "แสดงชื่อ"),Default=false,Callback=function(v521)
		v14.Flags.NpcShowName = v521;
	end});
	v94(v398, "AddSlider", {Name=v22("NPC / Boss ESP Distance", "ระยะมองซอมบี้ / บอส (ม.)"),Text=v22("NPC / Boss ESP Distance", "ระยะมองซอมบี้ / บอส (ม.)"),Min=(17 + 33),Max=(8368 - 6368),Step=(80 - 30),Rounding=(1604 - (240 + 1364)),Default=v14.Flags.NpcMaxDist,Callback=function(v523)
		v14.Flags.NpcMaxDist = v523;
	end});
end
local function v111(v399)
	local v400 = v399:AddTab(v22("Move & Auto", "ฟังชั่นเพิ่มเติม"), "star", v22("Speed & Auto Trigger", "ความเร็วและระบบอัตโนมัติ"));
	local v401 = v400:AddLeftGroupbox(v22("Movement", "ฟังชั่นเพิ่มเติม"), "star");
	local v402 = v400:AddRightGroupbox(v22("Auto Action", "ระบบอัตโนมัติ"), "eye");
	v94(v401, "AddSlider", {Name=v22("WalkSpeed [Risky]", "ความเร็วเดิน [เสี่ยงแบน]"),Text=v22("WalkSpeed [Risky]", "ความเร็วเดิน [เสี่ยงแบน]"),Description="ค่าเกิน 22 อาจถูกระบบเช็กพิกัดของเซิร์ฟเวอร์แบน",Desc="ค่าเกิน 22 อาจถูกระบบเช็กพิกัดของเซิร์ฟเวอร์แบน",Min=(1098 - (1050 + 32)),Max=(114 - 82),Step=(2 - 1),Rounding=(1268 - (1249 + 19)),Default=(15 + 1),Callback=function(v525)
		v14.Flags.WalkSpeed = v525;
	end});
	v94(v401, "AddToggle", {Name=v22("Infinite Stamina [Risky]", "วิ่งได้ไม่จำกัด [เสี่ยงแบน]"),Text=v22("Infinite Stamina [Risky]", "วิ่งได้ไม่จำกัด [เสี่ยงแบน]"),Description="เจาะค่า Stamina ในหน่วยความจำ (มีความเสี่ยงถูกตรวจจับ)",Desc="เจาะค่า Stamina ในหน่วยความจำ (มีความเสี่ยงถูกตรวจจับ)",Default=v14.Flags.InfStamina,Callback=function(v527)
		v14.Flags.InfStamina = v527;
	end});
	v94(v401, "AddToggle", {Name=v22("Streamproof (Hide UI on OBS)", "โหมดซ่อนหน้าจอ (Streamproof)"),Text=v22("Streamproof (Hide UI on OBS)", "โหมดซ่อนหน้าจอ (Streamproof)"),Default=v14.Flags.Streamproof,Callback=function(v529)
		local v530 = 0 + 0;
		while true do
			if (v530 == (0 - 0)) then
				v14.Flags.Streamproof = v529;
				v84(v529);
				break;
			end
		end
	end});
	v94(v401, "AddToggle", {Name=v22("Anti-AFK Protection", "กันหลุดเวลาไม่อยู่หน้าจอ (Anti-AFK)"),Text=v22("Anti-AFK Protection", "กันหลุดเวลาไม่อยู่หน้าจอ (Anti-AFK)"),Default=v14.Flags.AntiAFK,Callback=function(v531)
		v14.Flags.AntiAFK = v531;
	end});
	v94(v401, "AddButton", {Name=v22("Panic Hide [End Key]", "ซ่อนทุกอย่างฉุกเฉิน (ปุ่ม End)"),Text=v22("Panic Hide [End Key]", "ซ่อนทุกอย่างฉุกเฉิน (ปุ่ม End)"),Callback=function()
		v85();
	end});
	v94(v401, "AddToggle", {Name=v22("Anti-Detect & Anti-Kick", "ระบบป้องกันการตรวจจับ / กันเตะ"),Text=v22("Anti-Detect & Anti-Kick", "ระบบป้องกันการตรวจจับ / กันเตะ"),Description="ปลอมค่า WalkSpeed, กันคำสั่ง Kick ฝั่ง Client และปิด Error Log",Desc="ปลอมค่า WalkSpeed, กันคำสั่ง Kick ฝั่ง Client และปิด Error Log",Default=v14.Flags.AntiDetect,Callback=function(v533)
		v14.Flags.AntiDetect = v533;
	end});
	v94(v401, "AddButton", {Name=v22("Unload Script", "ปิดและล้างสคริปต์ออกจากเกม"),Text=v22("Unload Script", "ปิดและล้างสคริปต์ออกจากเกม"),Callback=function()
		if (type(v7[v9]) == "function") then
			pcall(v7[v9]);
		end
	end});
	v94(v402, "AddToggle", {Name=v22("Enable Auto", "เปิดระบบอัตโนมัติ"),Text=v22("Enable Auto", "เปิดระบบอัตโนมัติ"),Default=false,Callback=function(v535)
		v14.Flags.AutoAction = v535;
	end});
	v94(v402, "AddSlider", {Name=v22("HP Threshold", "ทำงานเมื่อเลือดต่ำกว่า"),Text=v22("HP Threshold", "ทำงานเมื่อเลือดต่ำกว่า"),Min=(1096 - (686 + 400)),Max=(820 - (267 + 458)),Step=(4 + 1),Rounding=(229 - (73 + 156)),Default=(1 + 29),Suffix="%",Callback=function(v537)
		v14.Flags.ActionThreshold = v537;
	end});
	v94(v402, "AddDropdown", {Name=v22("Heal Keybind", "ปุ่มลัดกดยา (ถ้ามี)"),Text=v22("Heal Keybind", "ปุ่มลัดกดยา (ถ้ามี)"),Options={"None","One","Two","Three","Four","Five","H","X","Z"},Values={"None","One","Two","Three","Four","Five","H","X","Z"},Default="None",Callback=function(v539)
		v14.Flags.AutoHealKey = v539;
	end});
	local v403 = v400:AddRightGroupbox(v22("No Recoil / No Spread", "ลดแรงดีด & ลดกระสุนกระจาย"), "star");
	v94(v403, "AddToggle", {Name=v22("No Recoil (WarZ)", "ลดแรงดีดปืน (No Recoil)"),Text=v22("No Recoil (WarZ)", "ลดแรงดีดปืน (No Recoil)"),Description="ตัดแรงดีด WarZRecoilKick ที่กล้องรับ",Desc="ตัดแรงดีด WarZRecoilKick ที่กล้องรับ",Default=v14.Flags.NoRecoil,Callback=function(v541)
		v14.Flags.NoRecoil = v541;
	end});
	v94(v403, "AddSlider", {Name=v22("Recoil Scale", "ตัวคูณแรงดีด (0 = นิ่งสนิท)"),Text=v22("Recoil Scale", "ตัวคูณแรงดีด (0 = นิ่งสนิท)"),Min=(513 - (203 + 310)),Max=(1 + 0),Step=(0.05 - 0),Rounding=(1995 - (1238 + 755)),Default=v14.Flags.RecoilScale,Callback=function(v543)
		v14.Flags.RecoilScale = v543;
	end});
	v94(v403, "AddToggle", {Name=v22("No Spread (Ballistics)", "ลดกระสุนกระจาย (No Spread)"),Text=v22("No Spread (Ballistics)", "ลดกระสุนกระจาย (No Spread)"),Description="ล็อคกลุ่มกระสุนไม่ให้บาน",Desc="ล็อคกลุ่มกระสุนไม่ให้บาน",Default=v14.Flags.NoSpread,Callback=function(v545)
		v14.Flags.NoSpread = v545;
	end});
	v94(v403, "AddSlider", {Name=v22("Spread Scale", "ตัวคูณการกระจาย (0 = ยิงตรงจุด)"),Text=v22("Spread Scale", "ตัวคูณการกระจาย (0 = ยิงตรงจุด)"),Min=(1766 - (459 + 1307)),Max=(1 + 0),Step=(1534.05 - (709 + 825)),Rounding=(3 - 1),Default=v14.Flags.SpreadScale,Callback=function(v547)
		v14.Flags.SpreadScale = v547;
	end});
	v94(v403, "AddToggle", {Name=v22("Deep ItemCatalog Patch", "แก้ค่าปืนใน ItemCatalog (ลึก)"),Text=v22("Deep ItemCatalog Patch", "แก้ค่าปืนใน ItemCatalog (ลึก)"),Description="ปรับค่า recoil/spread ในคลังไอเทมเป็น 0",Desc="ปรับค่า recoil/spread ในคลังไอเทมเป็น 0",Default=v14.Flags.CatalogPatch,Callback=function(v549)
		pcall(v72, v549);
	end});
	v94(v403, "AddButton", {Name=v22("Reset Recoil / Spread Scale", "รีเซ็ตตัวคูณเป็น 0"),Text=v22("Reset Recoil / Spread Scale", "รีเซ็ตตัวคูณเป็น 0"),Callback=function()
		local v550 = 0 + 0;
		while true do
			if (v550 == (0 - 0)) then
				v14.Flags.RecoilScale = 0 - 0;
				v14.Flags.SpreadScale = 864 - (196 + 668);
				v550 = 3 - 2;
			end
			if (v550 == (1 - 0)) then
				v18("รีเซ็ตค่า Recoil / Spread เป็น 0 แล้ว");
				break;
			end
		end
	end});
end
local function v112()
	local v404 = v21.Window;
	v404:AddTabSection(v22("Main", "หลัก"));
	local v405 = v404:AddTab(v22("Home", "หน้าหลัก"), "mushroom", v22("Account & character", "บัญชีและตัวละคร"));
	v95("Account", v104, v405);
	v95("Character", v105, v405);
	v95("Server", v106, v405);
	v404:AddTabSection(v22("Cheats", "ฟังก์ชัน"));
	v95("Aimbot", v108, v404);
	v95("Mode", v107, v404);
	v95("MoveAuto", v111, v404);
	v95("ESP", v109, v404);
	v95("Npc", v110, v404);
	v404:AddTabSection(v22("Other", "อื่นๆ"));
	v95("Settings", v404.AddSettingsTab, v404);
	v95("Refresh", v103);
	v95("Refresh timer", function()
		v21:Every(v15.InfoInterval, v103);
	end);
end
local v113 = {};
for v406, v407 in ipairs(v20()) do
	for v551, v552 in ipairs(v407:GetChildren()) do
		v113[v552] = true;
	end
end
v21:CreateWindow({Title=v15.HubName,SubTitle=v15.SubTitle,MenuKey=v15.MenuKey,ConfigFolder=v15.SaveFolder,Language="Auto",Theme="Overworld",Intro=false,OnUnlocked=v112});
local function v114(v408, v409)
	local v410 = workspace.CurrentCamera;
	local v411 = (v410 and v410.ViewportSize) or Vector2.new(2753 - (171 + 662), 1173 - (4 + 89));
	local v412, v413 = nil, 0 - 0;
	for v554, v555 in ipairs(v408:GetDescendants()) do
		if v555:IsA("Frame") then
			local v730 = 1419 - (374 + 1045);
			local v731;
			while true do
				if (v730 == (0 + 0)) then
					v731 = v555.AbsoluteSize;
					if ((v731.X < (v411.X * 0.95)) and ((v731.X * v731.Y) > v413)) then
						v412, v413 = v555, v731.X * v731.Y;
					end
					break;
				end
			end
		end
	end
	if not v412 then
		return false;
	end
	local v414, v415 = v412.AbsolutePosition, v412.AbsoluteSize;
	local v416 = false;
	for v556, v557 in ipairs(v408:GetDescendants()) do
		if ((v557:IsA("ImageLabel") or v557:IsA("ImageButton")) and (v557.Image ~= "")) then
			local v732, v733 = v557.AbsolutePosition, v557.AbsoluteSize;
			local v734 = (v732.Y >= (v414.Y - (62 - 42))) and ((v732.Y - v414.Y) <= (v415.Y * (0.22 + 0)));
			local v735 = (v732.X - v414.X) <= (v415.X * (0.25 - 0));
			local v736 = (v733.X >= (7 + 9)) and (v733.X <= (1606 - (35 + 1451))) and (v733.Y >= (61 - 45)) and (v733.Y <= (372 - 252));
			if (v734 and v735 and v736) then
				local v847 = 0;
				while true do
					if ((1454 - (28 + 1425)) == v847) then
						v557.BackgroundTransparency = 1994 - (941 + 1052);
						v557.Visible = true;
						v847 = 2 + 0;
					end
					if (v847 == (0 - 0)) then
						v557.Image = v409;
						v557.ScaleType = Enum.ScaleType.Fit;
						v847 = 1515 - (822 + 692);
					end
					if (v847 == (2 - 0)) then
						v416 = true;
						break;
					end
				end
			end
		end
	end
	return v416;
end
local v115, v116 = {}, false;
task.spawn(function()
	local v417 = 683 - (232 + 451);
	local v418;
	while true do
		if (v417 == (0 + 0)) then
			v418 = v17();
			for v797 = 298 - (45 + 252), 60 + 0 do
				local v798 = 0 + 0;
				while true do
					if (v798 == (2 - 1)) then
						task.wait(36.5 - (13 + 23));
						break;
					end
					if ((433 - (114 + 319)) == v798) then
						for v945, v946 in ipairs(v20()) do
							for v964, v965 in ipairs(v946:GetChildren()) do
								if (not v113[v965] and v965:IsA("ScreenGui") and not v115[v965]) then
									v115[v965] = true;
									v965.Name = v8("PlayerList_");
									table.insert(v14.ManagedGuis, v965);
									local v1006 = Instance.new("UIScale");
									v1006.Name = v8("UIScale_");
									v1006.Scale = v15.UiScale;
									v1006.Parent = v965;
								end
							end
						end
						if (v418 and not v116) then
							for v992 in pairs(v115) do
								if (v992.Parent and v114(v992, v418)) then
									v116 = true;
									break;
								end
							end
						end
						v798 = 1 - 0;
					end
				end
			end
			break;
		end
	end
end);
v100 = v1.Heartbeat:Connect(function()
	local v419 = 0 - 0;
	local v420;
	while true do
		if (v419 == (1 - 0)) then
			if ((v420 - v99) >= (1089 - (830 + 258))) then
				local v848 = 0 + 0;
				while true do
					if ((0 - 0) == v848) then
						v98 = math.floor((v97 / (v420 - v99)) + 0.5 + 0);
						v97, v99 = 0 + 0, v420;
						break;
					end
				end
			end
			break;
		end
		if (v419 == (1441 - (860 + 581))) then
			v97 += 1
			v420 = os.clock();
			v419 = 1 - 0;
		end
	end
end);
local function v117()
	v14.Running = false;
	pcall(function()
		local v558 = v6.Character and v6.Character:FindFirstChildOfClass("Humanoid");
		if v558 then
			v558.WalkSpeed = 1979 - (556 + 1407);
		end
	end);
	if (v7[v9] == v117) then
		v7[v9] = nil;
	end
	if v100 then
		v100:Disconnect();
		v100 = nil;
	end
	for v559, v560 in ipairs(v14.Conns) do
		pcall(function()
			v560:Disconnect();
		end);
	end
	v14.Conns = {};
	for v561, v562 in pairs(v14.ESP) do
		local v563 = 1206 - (741 + 465);
		while true do
			if (v563 == (466 - (170 + 295))) then
				if v562.boxFrame then
					pcall(function()
						v562.boxFrame:Destroy();
					end);
				end
				if v562.lines then
					for v892, v893 in ipairs(v562.lines) do
						pcall(function()
							v893:Remove();
						end);
					end
				end
				break;
			end
			if (v563 == (0 + 0)) then
				pcall(function()
					v562.hl:Destroy();
				end);
				pcall(function()
					v562.bb:Destroy();
				end);
				v563 = 1 + 0;
			end
		end
	end
	v14.ESP = {};
	pcall(function()
		v43:Destroy();
	end);
	pcall(function()
		v46:Destroy();
	end);
	if v7[v10] then
		pcall(v7[v10]);
	end
	for v564, v565 in ipairs(v14.ManagedGuis) do
		if (v565 and v565.Parent) then
			pcall(function()
				v565:Destroy();
			end);
		end
	end
	table.clear(v14.ManagedGuis);
	if v67 then
		pcall(function()
			local v738 = 0 - 0;
			while true do
				if (v738 == (2 - 1)) then
					if v70 then
						v67.getSpread = v70;
					end
					break;
				end
				if (v738 == (0 + 0)) then
					if v68 then
						v67.spread = v68;
					end
					if v69 then
						v67.rotateSpread = v69;
					end
					v738 = 1;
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
	table.clear(v64);
	for v566, v567 in pairs(v14.Drawings) do
		local v568 = 0 + 0;
		while true do
			if ((0 + 0) == v568) then
				pcall(function()
					v567:Remove();
				end);
				pcall(function()
					v567:Destroy();
				end);
				break;
			end
		end
	end
	v14.Drawings = {};
	if ((type(isfile) == "function") and (type(delfile) == "function") and isfile(v13)) then
		pcall(delfile, v13);
	end
end
v21:OnUnload(v117);
v7[v9] = function()
	if (v21 and not v21.Unloaded) then
		v21:Unload();
	else
		v117();
	end
end;