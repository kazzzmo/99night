task.spawn(function()
local gEnv = (type(getgenv) == "function" and getgenv()) or _G
if gEnv.__AURA_HOP_PRELOAD_LOADED then
return
end
gEnv.__AURA_HOP_PRELOAD_LOADED = true
local SCAN_URL = "https://auradt.site/hop/passive_scan.luau"
local CACHE_DIR = "AuraHop"
local CACHE_FILE = "AuraHop/aura_scan.luau"
local src = nil
for _ = 1, 3 do
local ok, body = pcall(function()
return game:HttpGet(SCAN_URL)
end)
if ok and type(body) == "string" and #body > 200 then
src = body
break
end
task.wait(1.5)
end
if src then
pcall(function()
if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder(CACHE_DIR) then
makefolder(CACHE_DIR)
end
if type(writefile) == "function" then
writefile(CACHE_FILE, src)
end
end)
elseif type(isfile) == "function" and type(readfile) == "function" then
pcall(function()
if isfile(CACHE_FILE) then
local cached = readfile(CACHE_FILE)
if type(cached) == "string" and #cached > 200 then
src = cached
end
end
end)
end
if src then
local fn = loadstring(src)
if type(fn) == "function" then
pcall(fn)
end
end
end)
local SCRIPT_NAME = "blackhub"
local PRIMARY_SERVER_URL = "https://auradt.site"
local BACKUP_SERVER_URL = ""
local BASE_GET_KEY_URL = "https://link4sub.com/zvbEPicCpT"
local LOAD_URL = "https://auradt.site/api/autokey/load?script=blackhub"
local VERIFY_URL = "https://auradt.site/api/autokey/verify?script=blackhub"
local CREATE_LINK_URL = "https://auradt.site/api/autokey/create-link?script=blackhub"
local SAVE_FILE_NAME = "AURAHUB.TXT"
local LEGACY_SAVE_FILE = "AuraHubKey_blackhub.txt"
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
pcall(function()
LocalPlayer = Players.PlayerAdded:Wait()
end)
if not LocalPlayer then
LocalPlayer = Players.LocalPlayer
end
end
local SCREEN_NOTICE_ENABLED = false
local SCREEN_NOTICE_MSG = ""
local function ShowScreenNotice()
if not SCREEN_NOTICE_ENABLED or not SCREEN_NOTICE_MSG or SCREEN_NOTICE_MSG == "" then
return
end
task.spawn(function()
pcall(function()
print("[AURA HUB THONG BAO]: " .. SCREEN_NOTICE_MSG)
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "📢 THONG BAO - " .. SCRIPT_NAME:upper(),
Text = SCREEN_NOTICE_MSG,
Duration = 10
})
end)
pcall(function()
local noticeGuiName = "AuraHub_ScreenNotice_" .. SCRIPT_NAME
local pGui = nil
pcall(function() if gethui then pGui = gethui() end end)
if not pGui then
pcall(function()
local t = Instance.new("Folder")
t.Parent = CoreGui
t:Destroy()
pGui = CoreGui
end)
end
if not pGui and LocalPlayer then
pcall(function()
pGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 3)
end)
end
if not pGui then pGui = CoreGui end
if not pGui then return end
if pGui:FindFirstChild(noticeGuiName) then
pcall(function() pGui[noticeGuiName]:Destroy() end)
end
local nGui = Instance.new("ScreenGui")
nGui.Name = noticeGuiName
nGui.ResetOnSpawn = false
nGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local banner = Instance.new("Frame")
banner.Name = "NoticeBanner"
banner.AnchorPoint = Vector2.new(0.5, 0)
banner.Position = UDim2.new(0.5, 0, 0, 18)
banner.Size = UDim2.new(0, 360, 0, 0)
banner.AutomaticSize = Enum.AutomaticSize.Y
banner.BackgroundColor3 = Color3.fromRGB(15, 17, 26)
banner.BorderSizePixel = 0
banner.Parent = nGui
local bCorner = Instance.new("UICorner")
bCorner.CornerRadius = UDim.new(0, 10)
bCorner.Parent = banner
local bStroke = Instance.new("UIStroke")
bStroke.Color = Color3.fromRGB(245, 158, 11)
bStroke.Thickness = 1.5
bStroke.Parent = banner
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 10)
pad.PaddingBottom = UDim.new(0, 12)
pad.PaddingLeft = UDim.new(0, 14)
pad.PaddingRight = UDim.new(0, 14)
pad.Parent = banner
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 24)
header.BackgroundTransparency = 1
header.Parent = banner
local iconTitle = Instance.new("TextLabel")
iconTitle.Size = UDim2.new(1, -30, 1, 0)
iconTitle.BackgroundTransparency = 1
iconTitle.Font = Enum.Font.GothamBold
iconTitle.Text = "📢 THONG BAO HE THONG"
iconTitle.TextColor3 = Color3.fromRGB(251, 191, 36)
iconTitle.TextSize = 13
iconTitle.TextXAlignment = Enum.TextXAlignment.Left
iconTitle.Parent = header
local closeX = Instance.new("TextButton")
closeX.Size = UDim2.new(0, 22, 0, 22)
closeX.Position = UDim2.new(1, -22, 0, 1)
closeX.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
closeX.Font = Enum.Font.GothamBold
closeX.Text = "X"
closeX.TextColor3 = Color3.fromRGB(255, 255, 255)
closeX.TextSize = 11
closeX.Parent = header
local xCorner = Instance.new("UICorner")
xCorner.CornerRadius = UDim.new(0, 6)
xCorner.Parent = closeX
closeX.MouseButton1Click:Connect(function()
pcall(function() nGui:Destroy() end)
end)
local bodyMsg = Instance.new("TextLabel")
bodyMsg.Position = UDim2.new(0, 0, 0, 30)
bodyMsg.Size = UDim2.new(1, 0, 0, 0)
bodyMsg.AutomaticSize = Enum.AutomaticSize.Y
bodyMsg.BackgroundTransparency = 1
bodyMsg.Font = Enum.Font.GothamMedium
bodyMsg.Text = SCREEN_NOTICE_MSG
bodyMsg.TextColor3 = Color3.fromRGB(240, 240, 240)
bodyMsg.TextSize = 12
bodyMsg.TextWrapped = true
bodyMsg.TextXAlignment = Enum.TextXAlignment.Left
bodyMsg.Parent = banner
nGui.Parent = pGui
task.delay(15, function()
pcall(function()
if nGui and nGui.Parent then
TweenService:Create(banner, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
task.wait(0.5)
nGui:Destroy()
end
end)
end)
end)
end)
end
ShowScreenNotice()
local function GetDeviceHWID()
local hwid = ""
pcall(function()
if gethwid then
hwid = tostring(gethwid())
elseif identifyexecutor and getgenv and getgenv().gethwid then
hwid = tostring(getgenv().gethwid())
elseif game:GetService("RbxAnalyticsService") and pcall(function() return game:GetService("RbxAnalyticsService"):GetClientId() end) then
hwid = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
elseif LocalPlayer and LocalPlayer.UserId then
hwid = tostring(LocalPlayer.UserId)
end
end)
if not hwid or hwid == "" or hwid == "nil" then
pcall(function()
hwid = tostring((LocalPlayer and LocalPlayer.UserId) or "UNKNOWN_DEVICE")
end)
end
return hwid or "UNKNOWN_DEVICE"
end
local function RawHttpRequest(url)
local reqFn = (syn and syn.request) or (http and http.request) or http_request or request
if reqFn then
local success, res = pcall(function()
return reqFn({
Url = url,
url = url,
Method = "GET",
method = "GET",
Headers = { ["User-Agent"] = "AuraHub-RobloxClient/2.0" }
})
end)
if success and res then
local body = res.Body or res.body
local statusCode = res.StatusCode or res.status_code or 200
if body and body ~= "" then
return true, body, statusCode
end
end
end
local success, body = pcall(function()
return game:HttpGet(url)
end)
return success, body, (success and 200 or 0)
end
local function SafeHttpRequest(url)
local ok, body, code = RawHttpRequest(url)
local isCloudflare = false
if ok and body then
if string.find(body, "challenges.cloudflare.com") or string.find(body, "<title>Just a moment...") or string.find(body, "cf%-mitigated") or (code == 403 and string.find(body, "<html")) then
isCloudflare = true
end
elseif not ok or code == 403 then
isCloudflare = true
end
if isCloudflare and BACKUP_SERVER_URL and BACKUP_SERVER_URL ~= "" and PRIMARY_SERVER_URL and PRIMARY_SERVER_URL ~= "" then
local backupUrl = string.gsub(url, PRIMARY_SERVER_URL, BACKUP_SERVER_URL)
if backupUrl ~= url then
local bOk, bBody, bCode = RawHttpRequest(backupUrl)
if bOk and bBody and not string.find(bBody, "<title>Just a moment...") then
return bOk, bBody, bCode
end
end
end
return ok, body, code
end
local function CopyToClipboard(text)
if setclipboard then
setclipboard(text)
return true
elseif toclipboard then
toclipboard(text)
return true
elseif Clipboard and Clipboard.set then
Clipboard.set(text)
return true
end
return false
end
local function ParseSavedKeyForScript(fileContent, targetScript)
if not fileContent or fileContent == "" then return nil end
local target = string.lower(string.gsub(targetScript or "", "^%s*(.-)%s*$", "%1"))
local singleKeyFallback = nil
for line in string.gmatch(fileContent, "[^\r\n]+") do
local trimmed = string.gsub(line, "^%s*(.-)%s*$", "%1")
if trimmed ~= "" and string.sub(trimmed, 1, 2) ~= "--" and string.sub(trimmed, 1, 1) ~= "#" then
local cleanLine = string.gsub(trimmed, "[:=]", " ")
local parts = {}
for token in string.gmatch(cleanLine, "%S+") do
table.insert(parts, token)
end
if #parts >= 2 then
if string.lower(parts[2]) == target then
return parts[1]
elseif string.lower(parts[1]) == target then
return parts[2]
end
elseif #parts == 1 then
if not singleKeyFallback then
singleKeyFallback = parts[1]
end
end
end
end
return singleKeyFallback
end
local function SaveKeyToDevice(keyStr, targetScript)
if not writefile then return false end
local cleanKey = string.gsub(keyStr or "", "^%s*(.-)%s*$", "%1")
if cleanKey == "" then return false end
local target = string.lower(string.gsub(targetScript or "", "^%s*(.-)%s*$", "%1"))
local newEntry = cleanKey .. " " .. target
local lines = {}
local replaced = false
if readfile and isfile and isfile(SAVE_FILE_NAME) then
local readOk, oldContent = pcall(function() return readfile(SAVE_FILE_NAME) end)
if readOk and oldContent and oldContent ~= "" then
for line in string.gmatch(oldContent, "[^\r\n]+") do
local trimmed = string.gsub(line, "^%s*(.-)%s*$", "%1")
if trimmed ~= "" and string.sub(trimmed, 1, 2) ~= "--" and string.sub(trimmed, 1, 1) ~= "#" then
local cleanLine = string.gsub(trimmed, "[:=]", " ")
local parts = {}
for token in string.gmatch(cleanLine, "%S+") do
table.insert(parts, token)
end
if #parts >= 2 and (string.lower(parts[1]) == target or string.lower(parts[2]) == target) then
table.insert(lines, newEntry)
replaced = true
elseif #parts == 1 and string.lower(parts[1]) == string.lower(cleanKey) then
table.insert(lines, newEntry)
replaced = true
else
table.insert(lines, trimmed)
end
end
end
end
end
if not replaced then
table.insert(lines, newEntry)
end
local finalContent = table.concat(lines, "\n") .. "\n"
pcall(function()
writefile(SAVE_FILE_NAME, finalContent)
end)
pcall(function()
if writefile and LEGACY_SAVE_FILE then
writefile(LEGACY_SAVE_FILE, cleanKey)
end
end)
return true
end
local function DecryptSessionPayload(hexStr, keyStr)
local keyBytes = {}
for i = 1, #keyStr do
table.insert(keyBytes, string.byte(keyStr, i))
end
if #keyBytes == 0 then return hexStr end
local S = {}
for i = 0, 255 do S[i] = i end
local j = 0
local kLen = #keyBytes
for i = 0, 255 do
j = (j + S[i] + keyBytes[(i % kLen) + 1]) % 256
local temp = S[i]
S[i] = S[j]
S[j] = temp
end
local si, sj = 0, 0
local chunks = {}
local buf = {}
local bufLen = 0
local hexLen = #hexStr
for i = 1, hexLen, 2 do
local hexPair = string.sub(hexStr, i, i + 1)
local encByte = tonumber(hexPair, 16) or 0
si = (si + 1) % 256
sj = (sj + S[si]) % 256
local temp = S[si]
S[si] = S[sj]
S[sj] = temp
local kByte = S[(S[si] + S[sj]) % 256]
local decByte = (encByte - kByte) % 256
bufLen = bufLen + 1
buf[bufLen] = string.char(decByte)
if bufLen >= 2048 then
table.insert(chunks, table.concat(buf))
buf = {}
bufLen = 0
end
end
if bufLen > 0 then
table.insert(chunks, table.concat(buf))
end
return table.concat(chunks)
end
local function LaunchProtectedScript(keyStr, sessionToken, sessionKey, onStatusChange)
if type(sessionToken) == "function" and not onStatusChange then
onStatusChange = sessionToken
sessionToken = nil
sessionKey = nil
end
task.spawn(function()
local cleanKey = string.gsub(keyStr or "", "^%s*(.-)%s*$", "%1")
local hwid = GetDeviceHWID()
local requestUrl = LOAD_URL .. "&key=" .. HttpService:UrlEncode(cleanKey) .. "&hwid=" .. HttpService:UrlEncode(hwid)
if sessionToken and sessionToken ~= "" then
requestUrl = LOAD_URL .. "&session=" .. HttpService:UrlEncode(sessionToken) .. "&hwid=" .. HttpService:UrlEncode(hwid)
elseif sessionKey and sessionKey ~= "" then
requestUrl = requestUrl .. "&session_key=" .. HttpService:UrlEncode(sessionKey)
end
if onStatusChange then onStatusChange("loading", "Đang load script vui lòng chờ | pls wait") end
local ok, payload, code = SafeHttpRequest(requestUrl)
if not ok or not payload or string.len(payload) == 0 then
local errMsg = "Không thể kết nối đến máy chủ!"
warn("[AuraHub Error]: " .. errMsg)
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "❌ AuraHub Lỗi",
Text = errMsg,
Duration = 6
})
end)
if onStatusChange then onStatusChange("error", errMsg) end
return false
end
local isJson, res = pcall(function()
return HttpService:JSONDecode(payload)
end)
if isJson and res and res.valid == false then
local errMsg = tostring(res.message or "Key không hợp lệ hoặc đã hết hạn!")
warn("[AuraHub Error]: " .. errMsg)
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "❌ AuraHub Lỗi",
Text = errMsg,
Duration = 6
})
end)
if onStatusChange then onStatusChange("error", errMsg) end
return false
end
if code and code ~= 200 and (code < 200 or code >= 300) then
local errMsg = "Máy chủ trả về mã lỗi HTTP " .. tostring(code)
warn("[AuraHub Error]: " .. errMsg)
if onStatusChange then onStatusChange("error", errMsg) end
return false
end
if string.sub(payload, 1, 6) == "AHENC:" and sessionKey and sessionKey ~= "" then
local hexCipher = string.sub(payload, 7)
local decOk, decCode = pcall(function()
return DecryptSessionPayload(hexCipher, sessionKey)
end)
if decOk and decCode and string.len(decCode) > 0 then
payload = decCode
else
local errMsg = "Lỗi giải mã session payload!"
warn("[AuraHub Error]: " .. errMsg)
if onStatusChange then onStatusChange("error", errMsg) end
return false
end
end
local loadOk, fnOrErr = pcall(function()
return loadstring(payload)
end)
if not loadOk or not fnOrErr or type(fnOrErr) ~= "function" then
local errMsg = "Lỗi khởi chạy: " .. tostring(fnOrErr or "loadstring thất bại")
warn("[AuraHub Error]: " .. errMsg)
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "❌ AuraHub Lỗi",
Text = "Lỗi khởi chạy script!",
Duration = 6
})
end)
if onStatusChange then onStatusChange("error", errMsg) end
return false
end
if onStatusChange then onStatusChange("success", "Đang khởi chạy...") end
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "⚡ AuraHub",
Text = "Khởi chạy script " .. SCRIPT_NAME .. " thành công!",
Duration = 4
})
end)
local runOk, runErr = pcall(fnOrErr)
if not runOk then
warn("[AuraHub Error]: Lỗi khi chạy script: " .. tostring(runErr))
end
return runOk
end)
end
local function VerifyKeyWithServer(keyStr)
if not keyStr or keyStr == "" then
return false, { message = "Vui long nhap ma Key!" }
end
local cleanKey = string.gsub(keyStr, "^%s*(.-)%s*$", "%1")
local hwid = GetDeviceHWID()
local requestUrl = VERIFY_URL .. "&key=" .. HttpService:UrlEncode(cleanKey) .. "&hwid=" .. HttpService:UrlEncode(hwid)
local ok, response, code = SafeHttpRequest(requestUrl)
if ok and response and response ~= "" then
local jsonOk, data = pcall(function()
return HttpService:JSONDecode(response)
end)
if jsonOk and data then
if data.valid then
return true, data
else
return false, data
end
end
end
if code == 403 or (response and string.find(string.lower(tostring(response)), "403")) then
return false, { message = "Key da duoc khoa cho thiet bi khac hoac script khac!" }
elseif code == 400 or (response and string.find(string.lower(tostring(response)), "400")) then
return false, { message = "Key da het han 24 gio hoac khong ton tai!" }
end
return false, { message = "Khong the ket noi den server AuraHub!" }
end
local REQUIRE_KEY = false
if not REQUIRE_KEY then
local ephemeralKey = "nk" .. tostring(math.random(100000, 999999)) .. tostring(math.floor((os and os.clock and os.clock() or 1) * 1000))
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "⚡ AuraHub",
Text = "Đang load script vui lòng chờ | pls wait",
Duration = 4
})
end)
LaunchProtectedScript("FREE_NO_KEY", "", ephemeralKey, function(state, msg)
if state == "error" then
warn("[AuraHub Error]: " .. tostring(msg))
end
end)
return
end