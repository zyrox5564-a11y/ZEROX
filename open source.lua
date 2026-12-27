--[[
    Open Source Low-Player Server Hopper
    License: MIT
]]

local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")

local PlaceId = game.PlaceId
local JobId = game.JobId

-- ตั้งค่าจำนวนผู้เล่นสูงสุดที่ยอมรับได้ในเซิร์ฟเวอร์เป้าหมาย (เช่น ไม่เกิน 3 คน)
local MAX_PLAYERS_ALLOWED = 3 

local function FindLowPlayerServer()
    local cursor = ""
    local lowestPlayerCount = math.huge
    local targetServerId = nil

    -- วนลูปดึงข้อมูลเซิร์ฟเวอร์จาก API ทีละหน้า (สูงสุดหน้าละ 100 เซิร์ฟเวอร์)
    repeat
        local url = string.format(
            "https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100&cursor=%s",
            PlaceId,
            cursor
        )

        local success, response = pcall(function()
            return game:HttpGet(url)
        end)

        if success and response then
            local data = HttpService:JSONDecode(response)
            
            if data and data.data then
                for _, server in ipairs(data.data) do
                    -- ตรวจสอบว่าไม่ใช่เซิร์ฟเวอร์ปัจจุบัน, ยังมีที่ว่าง และมีคนเล่นอยู่จริง (> 0)
                    if server.id ~= JobId and server.playing < server.maxPlayers and server.playing > 0 then
                        if server.playing <= MAX_PLAYERS_ALLOWED and server.playing < lowestPlayerCount then
                            lowestPlayerCount = server.playing
                            targetServerId = server.id
                        end
                    end
                end
            end

            -- อัปเดต cursor เพื่อไปหน้าถัดไป (หากพบเซิร์ฟเวอร์ที่ตรงเงื่อนไขแล้วสามารถหยุดหาได้ทันที)
            cursor = data.nextPageCursor
            if targetServerId and lowestPlayerCount == 1 then
                break
            end
        else
            warn("ไม่สามารถดึงข้อมูลเซิร์ฟเวอร์ได้ หรือติด Rate Limit (HTTP 429)")
            task.wait(2)
        end

        task.wait(0.2) -- หน่วงเวลาเล็กน้อยเพื่อลดโอกาสโดนบล็อกจาก API
    until not cursor or cursor == ""

    return targetServerId, lowestPlayerCount
end

-- เริ่มการทำงาน
print("กำลังค้นหาเซิร์ฟเวอร์คนน้อย...")
local serverId, playerCount = FindLowPlayerServer()

if serverId then
    print(string.format("พบเซิร์ฟเวอร์เป้าหมาย! (ผู้เล่น: %d คน) กำลังย้ายเซิร์ฟเวอร์...", playerCount))
    TeleportService:TeleportToPlaceInstance(PlaceId, serverId, Players.LocalPlayer)
else
    warn("ไม่พบเซิร์ฟเวอร์ที่ตรงตามเงื่อนไข ลองเพิ่มค่า MAX_PLAYERS_ALLOWED")
end
