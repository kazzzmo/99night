-- Orca Silver + Bu Skin Blox Lite | Một file, hai giao diện độc lập
-- B để mở tủ đồ, giữ và kéo để đổi vị trí. Dấu trừ để thu gọn.
-- Máy chủ / Shop Roblox → chọn mẫu → kéo xoay → Áp dụng. Đồ gốc để hoàn tác.
-- Chỉ máy bạn thấy lớp trang phục. Hồi sinh tự trả về đồ gốc.
-- Đổi thành true nếu muốn mở tủ đồ ngay khi chạy.
local OPEN_SKIN_ON_START = false
local WARDROBE_GUI = "RubuWardrobeLocal_V1"
local OUTFIT_GUI = "BuSkinOverlay"
local disposeSkin
-- Orca Hub | Blox Fruits | VI / EN · Silver
-- UI translation layer. The external loader runs separately and can change.
-- Use TARGET_GUI_NAME only if you know the exact name of the hub's ScreenGui.
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local env = getgenv and getgenv() or _G
-- Retire only our own previous V5 interface if the user switches mid-session.
if playerGui:FindFirstChild("AchaoticLanguageSwitch") and type(env.AchaoticLanguageCleanup)=="function" then
    pcall(env.AchaoticLanguageCleanup)
end
local CLEANUP = "OrcaSilverLanguageCleanup"
if type(env[CLEANUP]) == "function" then pcall(env[CLEANUP]) end
-- Optional: set this to the exact ScreenGui name if auto-detection misses it.
local TARGET_GUI_NAME = ""
local roots = {playerGui}
local function addRoot(root)
    if typeof(root) ~= "Instance" then return end
    for _, old in ipairs(roots) do if old == root then return end end
    table.insert(roots, root)
end
pcall(function() addRoot(game:GetService("CoreGui")) end)
if type(gethui) == "function" then pcall(function() addRoot(gethui()) end) end
local dict = {
['Info And Status']='Thông tin và trạng thái', ['Farming']='Cày cuốc', ['Setting']='Cài đặt', ['Fishing']='Câu cá', ['Quest And Item']='Nhiệm vụ và vật phẩm', ['Sea Event']='Sự kiện biển', ['Volcano Event']='Sự kiện núi lửa', ['Mirage And Race']='Đảo bí ẩn và tộc', ['Stats And Esp']='Chỉ số và ESP', ['Fruit And Raid']='Trái ác quỷ và Raid', ['Local Player']='Nhân vật', ['Teleport']='Dịch chuyển', ['Shopping']='Cửa hàng', ['Miscellaneous']='Khác', ['Dojo']='Võ đường', ['Droco Trial']='Thử thách Draco', ['Volcano Crafting']='Chế tạo núi lửa', ['Prehistoric Island']='Đảo tiền sử', ['Mirage Island']='Đảo bí ẩn', ['FullMoon Status']='Trạng thái trăng tròn', ['Races V2 And V3']='Tộc V2 và V3', ['Trial Race V4']='Thử thách tộc V4', ['Stats']='Chỉ số', ['Stats Value']='Số điểm cộng', ['Fruit']='Trái ác quỷ', ['Stock Fruit']='Trái đang bán', ['Advance Fruit Stock']='Kho trái nâng cao', ['Normal Fruit Stock']='Kho trái thường', ['Error while retrieving data.']='Lỗi khi lấy dữ liệu.', ['Raid']='Đột kích', ['Dungeon']='Hầm ngục', ['Combat']='Chiến đấu', ['Quest Player']='Nhiệm vụ người chơi', ['Local Player Setting']='Cài đặt nhân vật', ['Sea']='Biển', ['Island']='Đảo', ['Portal']='Cổng', ['Shop']='Cửa hàng', ['Fighting Style']='Võ thuật', ['Accessories']='Phụ kiện', ['Weapon']='Vũ khí', ['Fragment']='Mảnh vỡ', ['Server']='Máy chủ', ['GUI']='Giao diện', ['Boost FPS']='Tăng FPS', ['Other']='Khác', ['ChangeBusoStage']='Đổi cấp Haki vũ trang', ['Turn on Time']='Bật thời gian đã chọn', ['Turn on increase Boats']='Bật tăng tốc thuyền', ['Turn on Low CPU']='Giảm tải CPU', ['Turn on Fast Mode']='Bật chế độ nhanh', ['Turn on RTX Mode']='Bật chế độ RTX', ['Turn on Full Bright']='Bật sáng tối đa', ['Remove Sky Fog']='Xóa sương mù', ['Rain Fruits (Client)']='Mưa trái ác quỷ (hiển thị cục bộ)', ['Set Pirate Team']='Chọn phe hải tặc', ['Set Marine Team']='Chọn phe hải quân', ['Unlock All Portals']='Mở tất cả cổng', ['Select Haki States']='Chọn cấp Haki', ['Turn on Walk on Water']='Bật đi trên nước', ['Turn on Ice Walk']='Bật đi trên băng', ['Disable Leader Board GUI']='Ẩn bảng xếp hạng', ['Redeem All Codes']='Nhập tất cả code', ['Rejoin Server']='Vào lại máy chủ', ['Hop Server']='Đổi máy chủ', ['Hop to Lowest Players']='Đổi sang máy chủ ít người nhất', ['Hop to Lowest Pings Server']='Đổi sang máy chủ ping thấp nhất', ['Input Job Id']='Nhập Job ID', ['Copy Job ID']='Sao chép Job ID', ['Open Awakenings Expert']='Mở chuyên gia thức tỉnh', ['Open Title Selection']='Mở chọn danh hiệu', ['Dash No Cooldown']='Lướt không hồi chiêu', ['Enable Fly']='Bật bay', ['Speed Fly Mode']='Tốc độ bay', ['Ignore Same Teams']='Bỏ qua cùng phe', ['Accept Allies']='Chấp nhận đồng minh', ['Get Fruit In Inventory Below 1M']='Lấy trái dưới 1 triệu trong kho', ['Kill Aura']='Tự diệt quái xung quanh', ['Change Transparency can see']='Điều chỉnh độ trong suốt để dễ nhìn', ['Swap Drago Race']='Đổi tộc Draco', ['Look Moon + Auto V3']='Nhìn trăng và tự bật V3', ['Talk With Stone']='Nói chuyện với phiến đá', ['All Players On Server']='Tất cả người chơi trong máy chủ', ['Aimbot Status']='Trạng thái tự ngắm', ['Aimbot Method Skills']='Tự ngắm kỹ năng', ['Aimbot Camera Closet Players']='Tự ngắm người gần camera', ['Instance Energy [ INF ]']='Năng lượng vô hạn', ['Instance Soru [ INF ]']='Soru vô hạn', ['Instance Mink V3 [ INF ]']='Mink V3 vô hạn', ['Instance Observation Range [ INF ]']='Tầm quan sát vô hạn',
}
local phrases = {
{'Prehistoric Island','Đảo tiền sử'}, {'Mirage Island','Đảo bí ẩn'}, {'Dragon Eggs','trứng rồng'}, {'Dino Bones','xương khủng long'}, {'Volcanic Magnet','nam châm núi lửa'}, {'Volcano Event','sự kiện núi lửa'}, {'Dragon Dojo','võ đường rồng'}, {'Advanced Fruit Dealer','đại lý trái nâng cao'}, {'Highest Point','điểm cao nhất'}, {'Mirage Chest','rương đảo bí ẩn'}, {'Race Doors','cửa tộc'}, {'Temple of Time','đền thời gian'}, {'Ancient Clock','đồng hồ cổ'}, {'Ancient One','người cổ đại'}, {'Legendary Sword','kiếm huyền thoại'}, {'Haki Color','màu Haki'}, {'Sea Event Island','đảo sự kiện biển'}, {'Advanced Dealer','đại lý nâng cao'}, {'Player Quest','nhiệm vụ người chơi'}, {'Select Players','người chơi đã chọn'}, {'Blox Fruit','trái ác quỷ'}, {'Refund Stats','đặt lại chỉ số'}, {'Reroll Race','đổi tộc ngẫu nhiên'}, {'Safe Mode','chế độ an toàn'}, {'Next Island','đảo tiếp theo'}, {'Raid Chip','chip Raid'}, {'Microchip Law','chip Law'}, {'Tween To','di chuyển đến'}, {'Tween to','di chuyển đến'}, {'Teleport To','dịch chuyển đến'}, {'Teleport to','dịch chuyển đến'}, {'Auto','Tự động'}, {'Select','Chọn'}, {'Upgrade','nâng cấp'}, {'Collect','thu thập'}, {'Find','tìm'}, {'Start','bắt đầu'}, {'Complete','hoàn thành'}, {'Train','luyện'}, {'Craft','chế tạo'}, {'Buy','mua'}, {'Kill','tiêu diệt'}, {'Store','cất'}, {'Drop','thả'}, {'Random','quay ngẫu nhiên'}, {'Travel','đến'}, {'Teleport','dịch chuyển'}, {'Tween','di chuyển'}, {'Status','trạng thái'}, {'Esp','ESP'}, {'Player','người chơi'}, {'Chest','rương'}, {'Fruit','trái ác quỷ'}, {'Flower','hoa'}, {'Berry','quả mọng'}, {'Island','đảo'}, {'Melee','võ thuật'}, {'Swords','kiếm'}, {'Sword','kiếm'}, {'Gun','súng'}, {'Defense','phòng thủ'}, {'Gear','bánh răng'}, {'Pull Lever','kéo cần gạt'}, {'Look At Moon','nhìn trăng'}, {'Awakening','thức tỉnh'}, {'Enable','bật'}, {'Get','lấy'}, {'Reset','đặt lại'}, {'False','Không'}, {'True','Có'}, {'Moon','Trăng'}, {'Next Night','Đêm tiếp theo'}, {'Sea','Biển'}, {'Exit','lối thoát'}, {'Spectate','quan sát'}, {'Aim Method','cách ngắm'}, {'Time','thời gian'}, {'Open','mở'}, {'Farm','cày'}, {'Boss','boss'}, {'Mastery','thông thạo'}, {'Level','cấp độ'}, {'Attack','tấn công'}, {'Skill','kỹ năng'}, {'Skills','kỹ năng'}, {'Fast','nhanh'}, {'Speed','tốc độ'}, {'Boat','thuyền'}, {'Fishing','câu cá'}, {'Quest','nhiệm vụ'}, {'Material','nguyên liệu'}, {'Chest','rương'}, {'Hop','đổi máy chủ'}, {'Health','máu'}, {'Distance','khoảng cách'}, {'Weapon','vũ khí'}, {'Refresh','làm mới'}, {'Stop','dừng'}, {'Enable','bật'}, {'Disable','tắt'}, {'Patch','vá'}, {'After','sau'}, {'When','khi'}, {'All','tất cả'}, {'Method','phương thức'}, {'Human','người'}, {'Angel','thiên thần'}, {'FishMan','người cá'}, {'Black Leg','Hắc Cước'}, {'ElectricClaw','Vuốt Điện'}, {'DragonTalon','Long Trảo'}, {'Fishman Karate','Karate Người Cá'}, {'Buso','Haki vũ trang'}, {'Ken','Haki quan sát'}, {'Geppo','nhảy trên không'}, {'Soru','lướt nhanh'},
}

-- Common UI labels and alternative spellings.
local extra = {
    ["Main"]="Chính", ["General"]="Chung", ["Settings"]="Cài đặt",
    ["Information"]="Thông tin", ["Info"]="Thông tin", ["Home"]="Trang chủ",
    ["Farm"]="Cày cuốc", ["Auto Farm"]="Tự động cày", ["Auto Farm Level"]="Tự động cày cấp",
    ["Auto Farm Nearest"]="Tự động cày quái gần nhất", ["Select Weapon"]="Chọn vũ khí",
    ["Select Mob"]="Chọn quái", ["Select Boss"]="Chọn boss", ["Select Material"]="Chọn nguyên liệu",
    ["Select Island"]="Chọn đảo", ["Auto Farm Chest"]="Tự động cày rương",
    ["Auto Farm Boss"]="Tự động cày boss", ["Auto Farm Material"]="Tự động cày nguyên liệu",
    ["Fast Attack"]="Đánh nhanh", ["Bring Mobs"]="Gom quái", ["Accept Quests"]="Nhận nhiệm vụ",
    ["UI Scale"]="Kích thước giao diện", ["Normal"]="Bình thường", ["Small"]="Nhỏ", ["Large"]="Lớn",
    ["Sea Events"]="Sự kiện biển", ["Race"]="Tộc", ["Races"]="Các tộc", ["Quests"]="Nhiệm vụ",
    ["Items"]="Vật phẩm", ["Materials"]="Nguyên liệu", ["Players"]="Người chơi",
    ["Fruits"]="Trái ác quỷ", ["Misc"]="Khác", ["Miscellaneous"]="Khác", ["Visuals"]="Hiển thị",
    ["Enabled"]="Đã bật", ["Disabled"]="Đã tắt", ["On"]="Bật", ["Off"]="Tắt",
    ["Search"]="Tìm kiếm", ["Search..."]="Tìm kiếm...", ["Close"]="Đóng", ["Cancel"]="Hủy",
    ["Confirm"]="Xác nhận", ["Save"]="Lưu", ["Loading..."]="Đang tải...", ["Refresh"]="Làm mới",
    ["Select"]="Chọn", ["None"]="Không có", ["Not Found"]="Không tìm thấy", ["Found"]="Đã tìm thấy",
    ["Status"]="Trạng thái", ["Full Moon"]="Trăng tròn", ["Kitsune Island"]="Đảo Kitsune",
    ["Frozen Dimension"]="Không gian băng giá", ["Auto Fishing"]="Tự động câu cá",
    ["Auto Sell Fish"]="Tự động bán cá", ["Select Fishing Rod"]="Chọn cần câu",
    ["Select Bait"]="Chọn mồi câu", ["Auto Buy Bait"]="Tự động mua mồi",
    ["Auto Random Fruit"]="Tự động quay trái", ["Auto Store Fruit"]="Tự động cất trái",
    ["Auto Collect Fruit"]="Tự động nhặt trái", ["Auto Start Raid"]="Tự động bắt đầu Raid",
    ["Auto Awakening"]="Tự động thức tỉnh", ["Auto Train V4"]="Tự động luyện V4",
    ["Auto Pull Lever"]="Tự động kéo cần gạt", ["Auto Complete Trial Race"]="Tự động hoàn thành thử thách tộc",
    ["Server Hop"]="Đổi máy chủ", ["Rejoin"]="Vào lại", ["Copy"]="Sao chép", ["Discord"]="Discord",
    ["Language"]="Ngôn ngữ", ["Theme"]="Giao diện", ["Notifications"]="Thông báo"
}
for k,v in pairs(extra) do dict[k]=v end
local legacyStatusLabels={
    ["Status And Server"]="Trạng thái và máy chủ",
    ["Live world status and server diagnostics"]="Trạng thái thế giới và thông tin máy chủ",
    ["Farm Setup"]="Cài đặt cày cuốc", ["Skill Setup"]="Cài đặt kỹ năng",
    ["MOON PHASE"]="Giai đoạn mặt trăng", ["NEXT NIGHT"]="Đêm tiếp theo",
    ["WORLD"]="Thế giới", ["ELITE HUNTER"]="Thợ săn tinh anh",
    ["TYRANT EYES"]="Mắt Tyrant", ["BOSSES NEARBY"]="Boss gần đây",
    ["NONE VISIBLE"]="Không thấy", ["NOT VISIBLE"]="Không thấy",
    ["NOT FOUND"]="Không tìm thấy", ["WORLD TIMER"]="Thời gian thế giới",
    ["SERVER TIMER"]="Thời gian máy chủ", ["NEXT CHALICE / FIST"]="Chén thánh / Nắm đấm tiếp theo",
    ["Online"]="Trực tuyến", ["Offline"]="Ngoại tuyến", ["Idle"]="Chờ",
    ["BLOX FRUIT · V2"]="BLOX FRUIT · V2"
}
for k,v in pairs(legacyStatusLabels) do dict[k]=v end
local legacyFarmLabels={
 ["Level, Targets & Materials"]="Cấp độ, mục tiêu và nguyên liệu",
 ["Quest, Bring & Positioning"]="Nhiệm vụ, gom quái và vị trí",
 ["Active: Idle"]="Hoạt động: Đang chờ",
 ["Level & Mastery Farm"]="Cày cấp và thông thạo",
 ["Farm Method"]="Phương thức cày", ["Quest Farm..."]="Cày nhiệm vụ...",
 ["Double Quest"]="Nhiệm vụ kép", ["Nearest Distance"]="Khoảng cách gần nhất",
 ["Auto Mastery Farm"]="Tự động cày thông thạo", ["Mastery Health %"]="Ngưỡng máu để cày thông thạo %",
 ["Quest & Enemy Bring"]="Nhiệm vụ và gom quái",
 ["Quest Accept..."]="Nhận nhiệm vụ...", ["Walk to NPC"]="Đi tới NPC",
 ["Auto Set Spawn Point"]="Tự động đặt điểm hồi sinh", ["Bring Enemies"]="Gom quái",
 ["Bring Radius"]="Bán kính gom quái", ["Movement & Positioning"]="Di chuyển và vị trí",
 ["Tween Speed"]="Tốc độ di chuyển", ["Teleport Method"]="Phương thức dịch chuyển",
 ["Use Portal Teleport"]="Dùng cổng dịch chuyển", ["World"]="Thế giới",
 ["Bosses"]="Boss", ["Dragon"]="Rồng", ["Quest"]="Nhiệm vụ", ["Quest Farm"]="Cày nhiệm vụ",
 ["Level, Targets and Materials"]="Cấp độ, mục tiêu và nguyên liệu"
}
for k,v in pairs(legacyFarmLabels) do dict[k]=v end
-- Exact captions have priority over individual words.
local orcaLabels={
    ["Orca Hub"]="Orca Hub", ["Blox Fruits"]="Blox Fruits", ["Idle"]="Đang chờ",
    ["Home"]="Trang chủ", ["Farming"]="Cày cuốc", ["Shop"]="Cửa hàng",
    ["Travel"]="Di chuyển", ["Fruit & Raid"]="Trái & Raid", ["Sea Event"]="Sự kiện biển",
    ["Automated level, material, boss & chest farming"]="Tự cày cấp, kiếm nguyên liệu, săn boss và nhặt rương",
    ["Automated level, material, boss and chest farming"]="Tự cày cấp, kiếm nguyên liệu, săn boss và nhặt rương",
    ["Main Farming"]="Cày cuốc chính", ["Auto Farm Level"]="Tự động cày cấp",
    ["Quest progression & nearest mob"]="Theo nhiệm vụ và quái gần nhất",
    ["Auto Farm Cake Prince"]="Tự săn Cake Prince",
    ["Cake Land mobs & Mirror Dimension"]="Quái ở Đảo Bánh và Thế Giới Gương",
    ["Auto Farm Bone"]="Tự farm xương", ["Auto Farm Bones"]="Tự farm xương",
    ["Haunted Castle nearest mob rotation"]="Luân phiên đánh quái gần nhất ở Lâu Đài Ma",
    ["Auto Farm Tyrant of the Skies"]="Tự săn Tyrant of the Skies",
    ["Tiki Outpost mobs & Eagle Boss"]="Quái ở Tiền Đồn Tiki và boss Đại Bàng",
    ["Auto Farm Materials"]="Tự kiếm nguyên liệu", ["Auto Farm Chests"]="Tự nhặt rương",
    ["Auto Farm Bosses"]="Tự săn boss", ["Auto Farm Nearest Mob"]="Tự đánh quái gần nhất",
    ["Boss Farming"]="Săn boss", ["Chest Farming"]="Nhặt rương",
    ["Material Farming"]="Kiếm nguyên liệu", ["Mastery Farming"]="Cày thông thạo",
    ["Fruit & Raids"]="Trái & Raid", ["Nearest Mob"]="Quái gần nhất",
    ["Search..."]="Tìm kiếm...", ["Search…"]="Tìm kiếm…", ["Search features..."]="Tìm chức năng...",
    ["Search features"]="Tìm chức năng", ["No results found"]="Không tìm thấy kết quả",
    ["Configuration"]="Cấu hình", ["Save Config"]="Lưu cấu hình",
    ["Load Config"]="Tải cấu hình", ["Reset Config"]="Đặt lại cấu hình"
}
for k,v in pairs(orcaLabels) do dict[k]=v end
-- Longest phrases first, so e.g. Skills is handled before Skill.
table.sort(phrases,function(a,b) return #a[1]>#b[1] end)
-- Reuse Lua patterns for changing counters and status strings.
for _,pair in ipairs(phrases) do
    local pat=pair[1]:gsub("([^%w])","%%%1")
    pair[3]="%f[%w]"..pat.."%f[%W]"
end
local lowerDict={}
for k,v in pairs(dict) do lowerDict[string.lower(k)]=v end
local cache,cacheCount={},0
local function translatePlain(s)
    if s=="" then return s end
    if cache[s] then return cache[s] end
    local out=dict[s] or lowerDict[string.lower(s)]
    if not out then
        out=s:match("^Full Moon in (.+) · read%-only world status$")
        if out then out="Trăng tròn sau "..out.." · trạng thái thế giới" end
    end
    if not out then
        out=s
        for _,p in ipairs(phrases) do
            if out:find(p[1],1,true) then out=out:gsub(p[3],p[2]) end
        end
    end
    if cacheCount>=1200 then table.clear(cache); cacheCount=0 end
    cache[s]=out; cacheCount=cacheCount+1
    return out
end
-- Preserve whitespace and markup. Never translate user-entered text.
local function translate(s,rich)
    if not s:find("%a") then return s end
    local function span(value)
        local trimmed=value:match("^%s*(.-)%s*$")
        if trimmed=="" then return value end
        local normal=trimmed:gsub("%s+"," ")
        local out=lowerDict[normal:lower()] or translatePlain(trimmed)
        return value:match("^%s*")..out..value:match("%s*$")
    end
    if not rich or not s:find("<",1,true) then return span(s) end
    local chunks,pos={},1
    for left,tag,right in s:gmatch("()(<[^>]+>)()") do
        chunks[#chunks+1]=span(s:sub(pos,left-1))
        chunks[#chunks+1]=tag
        pos=right
    end
    chunks[#chunks+1]=span(s:sub(pos))
    return table.concat(chunks)
end
local active,vietnamese=true,true
local tracked,targets,connections,pending={},{},{},{}
local onHubReady -- set after the loading popup has been built
local function connect(signal,fn)
    local c=signal:Connect(fn); table.insert(connections,c); return c
end
local function isText(o) return o:IsA("TextLabel") or o:IsA("TextButton") end
local function textProperty(o)
    if isText(o) then return "Text" end
    if o:IsA("TextBox") then return "PlaceholderText" end
end
local function apply(o,r)
    if not active or not o.Parent then return end
    local v=vietnamese and translate(r.original,r.key=="Text" and o.RichText) or r.original
    r.shown=v
    if o[r.key]~=v then r.writing=true; o[r.key]=v; r.writing=false end
end
local function untrack(o)
    local r=tracked[o]; if not r then return end
    if r.connection then r.connection:Disconnect() end
    tracked[o]=nil
    if o.Parent and o[r.key]~=r.original then o[r.key]=r.original end
end
local function track(o)
    local key=textProperty(o)
    if not active or not key or tracked[o] then return end
    local r={key=key,original=o[key]}; tracked[o]=r
    r.connection=o:GetPropertyChangedSignal(key):Connect(function()
        if not active or r.writing or tracked[o]~=r then return end
        if o[r.key]==r.shown then return end
        r.original=o[r.key]; apply(o,r)
    end)
    apply(o,r)
end
local gui=Instance.new("ScreenGui")
gui.Name="OrcaSilverLanguage"
gui.ResetOnSpawn=false
gui.IgnoreGuiInset=false
gui.DisplayOrder=1000
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Parent=playerGui

-- Match the Orca panel by its title, or a combination of its distinctive captions.
local anchors={
    ["main farming"]=true, ["auto farm cake prince"]=true, ["auto farm bone"]=true,
    ["auto farm tyrant of the skies"]=true, ["quest progression & nearest mob"]=true,
    ["cake land mobs & mirror dimension"]=true, ["haunted castle nearest mob rotation"]=true,
    ["automated level, material, boss & chest farming"]=true, ["tiki outpost mobs & eagle boss"]=true
}
local function plain(s)
    return (s:gsub("<[^>]+>",""):gsub("%s+"," "):match("^%s*(.-)%s*$")):lower()
end
local function brand(s)
    local clean=plain(s):gsub("[%s_%-%|%.]","")
    return clean=="orca" or clean=="orcagui" or clean=="orcaui" or clean=="orcahub"
        or clean=="orcahubgui" or clean=="orcahubui" or clean:match("^orcahubv?%d")~=nil
        or clean:match("^orcahubbloxfruits")~=nil
end
local function attach(root)
    if not active or root==gui or targets[root] then return end
    targets[root]=true
    connect(root.DescendantAdded,function(o)
        track(o)
        if onHubReady and isText(o) then onHubReady(root) end
    end)
    connect(root.DescendantRemoving,untrack)
    connect(root.Destroying,function() targets[root]=nil end)
    for _,o in ipairs(root:GetDescendants()) do track(o) end
    if onHubReady then onHubReady(root) end
end
local function ownedUI(root)
    return root==gui or root.Name==WARDROBE_GUI or root.Name==OUTFIT_GUI
end
local function inspect(root)
    if not active or not root.Parent or ownedUI(root) or targets[root] then return end
    if TARGET_GUI_NAME~="" then
        if root.Name==TARGET_GUI_NAME then attach(root) end
        return
    end
    if brand(root.Name) then attach(root); return end
    if root.Name=="RobloxGui" then return end
    local seen,count={},0
    local title,nav=false,false
    for _,o in ipairs(root:GetDescendants()) do
        if isText(o) then
            local s=plain(o.Text)
            if brand(s) or s=="rca hub" then title=true end
            if s=="farming" or s=="fruit & raid" or s=="blox fruits" or s=="sea event" then nav=true end
            if anchors[s] and not seen[s] then
                seen[s]=true
                count=count+1
            end
            if count>=2 or (title and (nav or count>0)) then attach(root); return end
        end
    end
end
local function schedule(root)
    if not active or not root or ownedUI(root) or targets[root] or pending[root] then return end
    pending[root]=true
    task.delay(.16,function()
        pending[root]=nil
        if active and root.Parent then pcall(inspect,root) end
    end)
end
local function observe(o)
    if o:IsA("ScreenGui") then schedule(o)
    elseif isText(o) then schedule(o:FindFirstAncestorWhichIsA("ScreenGui")) end
end

local rgb=Color3.fromRGB
local dark=rgb(23,25,28)
local white=rgb(242,244,247)
local silver=rgb(203,211,221)
local muted=rgb(175,182,194)
local ink=rgb(22,25,30)

local function round(o,n) local c=Instance.new("UICorner",o); c.CornerRadius=UDim.new(0,n) end
local function frame(parent,x,y,w,h,color,r)
    local f=Instance.new("Frame",parent); f.Position=UDim2.fromOffset(x,y); f.Size=UDim2.fromOffset(w,h); f.BackgroundColor3=color; f.BorderSizePixel=0; round(f,r); return f
end
local function label(parent,value,x,y,w,h,size)
    local t=Instance.new("TextLabel",parent); t.BackgroundTransparency=1; t.Position=UDim2.fromOffset(x,y); t.Size=UDim2.fromOffset(w,h); t.Text=value; t.TextColor3=white; t.TextSize=size; t.Font=Enum.Font.GothamMedium; return t
end
local function button(parent,value,x,y,w,h,color)
    local b=Instance.new("TextButton",parent); b.Position=UDim2.fromOffset(x,y); b.Size=UDim2.fromOffset(w,h); b.BackgroundColor3=color; b.BorderSizePixel=0; b.Text=value; b.Font=Enum.Font.GothamBold; b.TextColor3=white; b.TextSize=13; b.AutoButtonColor=false; round(b,8); return b
end
local running={}
local function animate(o,d,props,style)
    if running[o] then running[o]:Cancel() end
    local t=TweenService:Create(o,TweenInfo.new(d,style or Enum.EasingStyle.Quart,Enum.EasingDirection.Out),props)
    running[o]=t; t:Play()
end
local function cancelAnimations() for _,t in pairs(running) do t:Cancel() end; table.clear(running) end
-- Upper left, below Roblox controls. A stable hit area during all animations.
local function edge(obj,color,alpha)
    local line=Instance.new("UIStroke",obj)
    line.Color=color
    line.Thickness=1
    line.Transparency=alpha
    return line
end
local function gradient(obj,top,bottom)
    local g=Instance.new("UIGradient",obj)
    g.Color=ColorSequence.new(top,bottom)
    g.Rotation=90
    return g
end
local shell=frame(gui,10,8,104,40,dark,20)
shell.Name="LanguageSwitch"
shell.BackgroundTransparency=1
local shadow=frame(shell,0,2,104,38,rgb(0,0,0),19)
shadow.BackgroundTransparency=.65
local trackBar=frame(shell,0,1,104,38,rgb(255,255,255),19)
trackBar.Name="Charcoal"
gradient(trackBar,rgb(48,51,56),rgb(18,20,23))
local rim=edge(trackBar,silver,.69)
local thumb=frame(trackBar,28,19,48,30,rgb(255,255,255),15)
thumb.Name="Silver"
thumb.AnchorPoint=Vector2.new(.5,.5)
gradient(thumb,rgb(245,247,249),rgb(172,182,194))
edge(thumb,white,.52)
local compression=Instance.new("UIScale",thumb)
-- The glint follows the pill once per change. Nothing animates while idle.
local glint=frame(thumb,0,0,48,30,rgb(255,255,255),15)
glint.Name="Reflection"
local gleam=Instance.new("UIGradient",glint)
gleam.Rotation=22
gleam.Transparency=NumberSequence.new({
    NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.24,1),
    NumberSequenceKeypoint.new(.48,.35),NumberSequenceKeypoint.new(.72,1),
    NumberSequenceKeypoint.new(1,1)
})
gleam.Offset=Vector2.new(-1.3,0)
local vi=button(shell,"VI",0,0,52,40,dark)
local en=button(shell,"EN",52,0,52,40,dark)
for _,b in ipairs({vi,en}) do
    b.Name=b.Text
    b.ZIndex=4
    b.BackgroundTransparency=1
    b.TextSize=14
    b.TextColor3=b==vi and ink or muted
end
local motion=0
local function reflect(left)
    local dir=left and -1 or 1
    if running[gleam] then running[gleam]:Cancel(); running[gleam]=nil end
    gleam.Offset=Vector2.new(-dir*1.3,0)
    animate(gleam,.43,{Offset=Vector2.new(dir*1.3,0)},Enum.EasingStyle.Sine)
end
local function selectLanguage(value)
    if not active or value==vietnamese then return end
    vietnamese=value
    motion=motion+1
    local ticket=motion
    animate(thumb,.27,{Position=UDim2.fromOffset(value and 28 or 76,19)},Enum.EasingStyle.Quint)
    animate(compression,.065,{Scale=.89},Enum.EasingStyle.Quad)
    animate(rim,.085,{Transparency=.25})
    animate(vi,.13,{TextColor3=value and ink or muted})
    animate(en,.13,{TextColor3=value and muted or ink})
    task.delay(.07,function()
        if not active or ticket~=motion or not shell.Parent then return end
        animate(compression,.27,{Scale=1},Enum.EasingStyle.Back)
        animate(rim,.32,{Transparency=.69},Enum.EasingStyle.Sine)
        reflect(value)
    end)
    -- Read pending external updates before restoring English, even with deferred signals.
    for o,r in pairs(tracked) do
        if o.Parent then
            if r.shown and o[r.key]~=r.shown then r.original=o[r.key] end
            apply(o,r)
        end
    end
end
connect(vi.Activated,function() selectLanguage(true) end)
connect(en.Activated,function() selectLanguage(false) end)
shell.Position=UDim2.fromOffset(-115,8)
animate(shell,.35,{Position=UDim2.fromOffset(10,8)},Enum.EasingStyle.Quint)
reflect(true)

-- Non-modal startup card. Timer counts down a fallback, not download progress.
local notice=frame(gui,0,0,328,144,rgb(255,255,255),18)
notice.Name="LoadingNotice"
notice.AnchorPoint=Vector2.new(.5,.5)
notice.Position=UDim2.fromScale(.5,.5)
notice.ZIndex=10
gradient(notice,rgb(42,45,50),rgb(23,25,29))
edge(notice,silver,.63)
local zoom=Instance.new("UIScale",notice)
local function fitNotice()
    local w,h=gui.AbsoluteSize.X,gui.AbsoluteSize.Y
    if w>0 and h>0 then zoom.Scale=math.min(1,(w-16)/328,(h-12)/144) end
end
fitNotice()
local resize=connect(gui:GetPropertyChangedSignal("AbsoluteSize"),fitNotice)
local heading=label(notice,"Vui lòng chờ tải menu",16,14,296,27,18)
heading.Font=Enum.Font.GothamBold
local subtitle=label(notice,"Orca Hub  •  Khoảng 15 giây",16,43,296,22,13)
subtitle.TextColor3=muted
local progressBg=frame(notice,18,76,292,6,rgb(64,68,76),3)
local progressFill=frame(progressBg,0,0,0,6,silver,3)
local countdown=label(notice,"15 s",18,93,90,36,13)
countdown.TextColor3=silver
countdown.TextXAlignment=Enum.TextXAlignment.Left
local dismiss=button(notice,"Đóng  ×",224,93,86,36,rgb(59,63,71))
dismiss.Name="Dismiss"
local closedNotice=false
local function closeNotice()
    if not active or closedNotice then return end
    closedNotice=true
    onHubReady=nil
    resize:Disconnect()
    if running[progressFill] then running[progressFill]:Cancel(); running[progressFill]=nil end
    animate(zoom,.125,{Scale=zoom.Scale*.93},Enum.EasingStyle.Quad)
    task.delay(.13,function()
        running[zoom]=nil
        if notice.Parent then notice:Destroy() end
    end)
end
connect(dismiss.Activated,closeNotice)
local function visible(o,root)
    if not root.Parent or not root.Enabled or o.AbsoluteSize.X<=0 or o.AbsoluteSize.Y<=0 then return false end
    while o and o~=root do
        if o:IsA("GuiObject") and not o.Visible then return false end
        o=o.Parent
    end
    return o==root
end
local checking=false
onHubReady=function()
    if checking or closedNotice or not active then return end
    checking=true
    task.defer(function()
        checking=false
        if not active or closedNotice then return end
        local counts={}
        for o,r in pairs(tracked) do
            if r.key=="Text" and r.original~="" and o.Parent then
                local root=o:FindFirstAncestorWhichIsA("ScreenGui")
                if root and targets[root] and visible(o,root) then
                    counts[root]=(counts[root] or 0)+1
                    if counts[root]>=3 then closeNotice(); return end
                end
            end
        end
    end)
end
animate(progressFill,15,{Size=UDim2.fromScale(1,1)},Enum.EasingStyle.Linear)
for seconds=1,15 do
    local left=15-seconds
    task.delay(seconds,function()
        if closedNotice or not active then return end
        countdown.Text=tostring(left).." s"
        if left==0 then closeNotice()
        elseif onHubReady and next(targets) then onHubReady() end
    end)
end

for _,root in ipairs(roots) do
    pcall(function()
        connect(root.DescendantAdded,observe)
        if root:IsA("ScreenGui") then schedule(root) end
        for _,o in ipairs(root:GetDescendants()) do if o:IsA("ScreenGui") then schedule(o) end end
    end)
end
env[CLEANUP]=function()
    if not active then return end
    active=false; onHubReady=nil; cancelAnimations()
    if disposeSkin then pcall(disposeSkin); disposeSkin=nil end
    for _,c in ipairs(connections) do c:Disconnect() end
    for o,r in pairs(tracked) do
        if r.connection then r.connection:Disconnect() end
        pcall(function() if o.Parent and o[r.key]~=r.original then o[r.key]=r.original end end)
    end
    table.clear(tracked); gui:Destroy(); env[CLEANUP]=nil
end
-- Bu Skin Blox Lite | giao diện cục bộ, tải theo nhu cầu
local function installWardrobe()
local Tween=TweenService
local Input=game:GetService("UserInputService")
local me=Players.LocalPlayer
local pg=playerGui
local guiName=WARDROBE_GUI
local old = pg:FindFirstChild(guiName)
if old then
    local stop = old:FindFirstChild("StopWardrobe")
    if stop and stop:IsA("BindableEvent") then
        stop:Fire()
        task.wait()
    end
    if old.Parent then old:Destroy() end
end
if not active then return end
local gui=Instance.new("ScreenGui")
gui.Name=guiName
gui.ResetOnSpawn=false
gui.DisplayOrder=1001
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
local shutdown=Instance.new("BindableEvent")
shutdown.Name="StopWardrobe"
shutdown.Parent=gui
local alive=true
local links={}
local function listen(event,fn)
    table.insert(links,event:Connect(fn))
end
local Lcleanup
local function dispose()
    if not alive then return end
    alive=false
    if Lcleanup then
        local ok,err=pcall(Lcleanup)
        if not ok then warn("[Bu Lite] Dọn tủ đồ",err) end
    end
    for _,conn in ipairs(links) do conn:Disconnect() end
    table.clear(links)
end
local function stopWardrobe()
    dispose()
    if gui.Parent then gui:Destroy() end
end
disposeSkin=stopWardrobe
shutdown.Event:Connect(stopWardrobe)
gui.Destroying:Connect(dispose)
gui.Parent=pg
local rgb = Color3.fromRGB
local px = UDim2.fromOffset
local center = Vector2.new(0.5,0.5)
local full = UDim2.fromScale(1,1)
local c = {
    bg=rgb(16,18,27), tile=rgb(29,33,47), edge=rgb(52,58,79), text=rgb(243,246,255),
    dim=rgb(175,183,209), mint=rgb(103,242,204), ink=rgb(9,39,38),
    active=rgb(29,63,66), bad=rgb(255,165,146), lavender=rgb(189,175,255)
}
local function make(class,parent,props)
    local obj = Instance.new(class)
    for k,v in pairs(props or {}) do obj[k]=v end
    obj.Parent=parent
    return obj
end
local function round(obj,r)
    make("UICorner",obj,{CornerRadius=UDim.new(0,r or 12)})
    return obj
end
local function outline(obj,color)
    return make("UIStroke",obj,{Color=color or c.edge,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
end
local function frame(parent,color,r)
    local f = make("Frame",parent,{BackgroundColor3=color,BorderSizePixel=0})
    return round(f,r)
end
local function label(parent,str,size,color,bold)
    return make("TextLabel",parent,{BackgroundTransparency=1,Text=str,TextSize=size,
        TextColor3=color,Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd})
end
local function place(o,x,y,w,h)
    o.Position=px(x,y)
    o.Size=px(w,h)
end
local function tween(o,props,duration)
    local t=Tween:Create(o,TweenInfo.new(duration or 0.18,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),props)
    t:Play()
    return t
end
local function button(parent,text,bg,fg,size)
    return round(make("TextButton",parent,{Text=text,Font=Enum.Font.GothamBold,TextSize=size or 15,
        BackgroundColor3=bg,TextColor3=fg,BorderSizePixel=0,AutoButtonColor=true}),10)
end
local function tint(o,a,b,r)
    make("UIGradient",o,{Color=ColorSequence.new(a,b),Rotation=r})
end
local function centered(p,text,size,color)
    local x=label(p,text,size,color,true)
    x.TextXAlignment=Enum.TextXAlignment.Center
    x.Size=full
    return x
end
local L={open=false,scale=1,mode=1,cat=1,query={"",""},items={},rows={},pool={},scroll={0,0},
    rev=0,shopRev=0,loading=0,templates={},angle=0}
local root=make("Frame",gui,{BackgroundTransparency=1,Size=full})
local bubble=button(root,"",c.bg,c.text)
bubble.Name="BuSkinButton"
bubble.AnchorPoint=center bubble.Size=px(52,52) bubble.Visible=true
bubble:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(0,17)
local rim=outline(bubble,c.mint) rim.Thickness=1.6
local chip=frame(bubble,rgb(255,255,255),11)
place(chip,8,8,36,36) tint(chip,c.mint,c.lavender,48)
centered(chip,"B",22,c.ink)
local function pointer(i)
    return i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1
end
local function moving(i,who)
    return who and (i==who or (who.UserInputType==Enum.UserInputType.MouseButton1
        and i.UserInputType==Enum.UserInputType.MouseMovement))
end
local function floatAt(x,y)
    local sz=root.AbsoluteSize
    x=math.clamp(x,29,math.max(29,sz.X-29))
    y=math.clamp(y,29,math.max(29,sz.Y-29))
    bubble.Position=px(x,y)
    L.fx,L.fy=x/math.max(sz.X,1),y/math.max(sz.Y,1)
end

-- Only subscribe to global input while someone is actually dragging.
local moved,ended
local function releasePointer()
    if moved then moved:Disconnect(); moved=nil end
    if ended then ended:Disconnect(); ended=nil end
    L.drag=nil
end
local function capture(who,onMove,onEnd)
    if not alive or moved or not pointer(who) then return end
    L.drag=who
    moved=Input.InputChanged:Connect(function(i)
        if alive and moving(i,who) then onMove(i) end
    end)
    ended=Input.InputEnded:Connect(function(i)
        if i~=who then return end
        releasePointer()
        if alive and onEnd then onEnd() end
    end)
end
local function reposition()
    if not alive then return end
    local sz=root.AbsoluteSize
    if sz.X>=58 and sz.Y>=58 then
        floatAt(sz.X*(L.fx or .91),sz.Y*(L.fy or .37))
    end
end
reposition()
listen(root:GetPropertyChangedSignal("AbsoluteSize"),reposition)
listen(Input.WindowFocusReleased,releasePointer)
Lcleanup=releasePointer

-- No shop calls, ViewportFrame, character clones or pose loop until the first tap.
local function buildPanel()
local Run=game:GetService("RunService")
local AES=game:GetService("AvatarEditorService")
local groups={
    {"Tất cả",{}},
    {"Áo",{"Shirt","TShirt","ShirtAccessory","TShirtAccessory","JacketAccessory","SweaterAccessory"}},
    {"Quần",{"Pants","PantsAccessory","ShortsAccessory","DressSkirtAccessory"}},
    {"Tóc",{"HairAccessory"}},
    {"Mũ",{"Hat"}},
    {"Phụ kiện",{"FaceAccessory","NeckAccessory","ShoulderAccessory","FrontAccessory","BackAccessory","WaistAccessory"}}
}
local typesByKey={}
for i=2,#groups do
    for _,k in ipairs(groups[i][2]) do
        local ok,t=pcall(function() return Enum.AvatarAssetType[k] end)
        if ok and t then
            typesByKey[t.Name]=t
            typesByKey[t.Value]=t
            table.insert(groups[1][2],k)
        end
    end
end
pcall(function()
    local face=Enum.AvatarAssetType.Face
    if face then typesByKey[face.Value]=face typesByKey.Face=face end
end)
local panel=frame(root,c.bg,21)
panel.Name="BuSkinPanel" panel.Visible=false
panel.AnchorPoint=center panel.Position=UDim2.fromScale(0.5,0.5) panel.Active=true
outline(panel,c.edge)
local scale=make("UIScale",panel,{Scale=1})
local mark=frame(panel,rgb(255,255,255),10)
tint(mark,c.mint,c.lavender,50)
place(mark,14,10,33,33)
centered(mark,"B",21,c.ink)
place(label(panel,"Bu Skin Blox",20,c.text,true),57,8,141,37)
local badge=frame(panel,c.active,7)
place(badge,198,15,46,23)
centered(badge,"LITE",11,c.mint)
local close=button(panel,"−",c.tile,c.text,25)
local status=label(panel,"Chọn người chơi để xem thử.",13,c.dim,false)
status.TextWrapped=true status.TextTruncate=Enum.TextTruncate.None
local function note(str,err)
    if not alive then return end
    status.Text=str status.TextColor3=err and c.bad or c.dim
end
local tabs={button(panel,"Máy chủ",c.active,c.mint,14),button(panel,"Shop Roblox",c.tile,c.dim,14)}
local field=frame(panel,c.tile,10)
local input=make("TextBox",field,{Text="",Font=Enum.Font.Gotham,TextSize=14,TextColor3=c.text,
    PlaceholderColor3=c.dim,ClearTextOnFocus=false,BackgroundTransparency=1,
    TextXAlignment=Enum.TextXAlignment.Left,Size=UDim2.new(1,-22,1,0),Position=px(11,0)})
local search=button(panel,"Tìm",c.active,c.mint,14)
local chips=make("Frame",panel,{BackgroundTransparency=1,Visible=false})
local filters={}
for i,g in ipairs(groups) do filters[i]=button(chips,g[1],c.tile,c.dim,12) end
local list=make("ScrollingFrame",panel,{BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,
    ScrollBarImageColor3=c.edge,CanvasSize=px(0,0),ScrollingDirection=Enum.ScrollingDirection.Y,
    ElasticBehavior=Enum.ElasticBehavior.WhenScrollable})
local more=button(list,"Xem thêm",c.active,c.mint,13)
more.Visible=false
local empty=centered(panel,"",14,c.dim)
empty.TextWrapped=true empty.TextTruncate=Enum.TextTruncate.None
local stage=frame(panel,rgb(255,255,255),16)
stage.ClipsDescendants=true
tint(stage,rgb(53,49,85),rgb(19,51,55),55)
local modelName=label(stage,"Xem trước",15,c.text,true)
local rigBadge=label(stage,"3D",13,c.mint,true)
rigBadge.TextXAlignment=Enum.TextXAlignment.Right
local view=make("ViewportFrame",stage,{BackgroundTransparency=1,Active=true,Ambient=rgb(196,199,216),
    LightColor=rgb(255,248,234),LightDirection=Vector3.new(-0.5,-0.8,0.8)})
local world=make("WorldModel",view)
local camera=make("Camera",view,{FieldOfView=32})
view.CurrentCamera=camera
local hint=centered(stage,"Chọn một mẫu",15,c.dim)
local thumb=make("ImageLabel",stage,{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,Visible=false})
local turn=centered(stage,"",12,c.dim)
local apply=button(panel,"Áp dụng",c.tile,c.dim,16)
local restore=button(panel,"Đồ gốc",c.tile,c.text,15)
local function orbit()
    local size=L.bounds
    if not size or view.AbsoluteSize.Y<1 then return end
    local aspect=math.max(0.1,view.AbsoluteSize.X/view.AbsoluteSize.Y)
    local r=math.sqrt(size.X^2+size.Z^2)*0.5
    local d=math.max(size.Y*0.54,r/aspect)/math.tan(math.rad(16))+r*0.7
    camera.CFrame=CFrame.lookAt(L.focus+Vector3.new(math.sin(L.angle)*d,0,-math.cos(L.angle)*d),L.focus)
end
local function layout()
    if not alive or not L.open then return end
    local sz=root.AbsoluteSize
    if sz.X<20 or sz.Y<20 then return end
    local tall=sz.Y>sz.X*1.06
    local small=not tall and sz.Y<425
    local W=tall and 378 or small and 652 or 756
    local H=tall and 680 or small and 358 or 456
    local w=tall and W-28 or math.floor(W*0.485)-14
    local x,y=tall and 14 or w+28,tall and 339 or 54
    local bottom=H-40
    local right,sh=W-14-x,bottom-y-52
    L.W,L.H=W,H
    panel.Size=px(W,H)
    L.scale=math.min((sz.X-10)/W,(sz.Y-10)/H,1.18)
    if L.motion then L.motion:Cancel() L.motion=nil end
    scale.Scale=L.scale panel.Visible=L.open bubble.Visible=not L.open
    place(close,W-54,8,40,36)
    local shop=L.mode==2
    for i,b in ipairs(tabs) do
        place(b,14+(i-1)*(w+6)/2,54,(w-6)/2,36)
        b.BackgroundColor3=L.mode==i and c.active or c.tile
        b.TextColor3=L.mode==i and c.mint or c.dim
    end
    place(field,14,97,w-(shop and 67 or 0),38)
    place(search,14+w-61,97,61,38)
    search.Visible=shop chips.Visible=shop
    place(chips,14,142,w,32)
    local at=0
    for i,b in ipairs(filters) do
        local width=(w-20)*({0.19,0.12,0.17,0.14,0.13,0.25})[i]
        place(b,at,0,width,31) at=at+width+4
    end
    local top=shop and 180 or 143
    L.height=(tall and y-10 or bottom)-top
    place(list,14,top,w,L.height)
    empty.Size=list.Size empty.Position=list.Position
    place(stage,x,y,right,sh)
    place(modelName,12,4,right-70,25)
    place(rigBadge,right-53,4,41,25)
    place(view,2,28,right-4,sh-53)
    thumb.Size=view.Size thumb.Position=view.Position
    place(turn,0,sh-25,right,21)
    local a=math.floor(right*0.61)
    place(apply,x,bottom-44,a,44)
    place(restore,x+a+7,bottom-44,right-a-7,44)
    place(status,16,H-38,W-32,34)
    if L.paint then L.paint(true) end
    orbit()
end
local function toggle(on)
    if not active or not alive or L.open==on then return end
    L.open=on
    if L.motion then L.motion:Cancel(); L.motion=nil end
    if on then
        L.onOpen()
        scale.Scale=L.scale*.94
    else
        input:ReleaseFocus(false)
        releasePointer()
        L.onClose()
    end
    bubble.Visible=not on
    panel.Visible=true
    local anim=tween(scale,{Scale=L.scale*(on and 1 or .94)},.14)
    L.motion=anim
    anim.Completed:Once(function()
        if alive and L.motion==anim then L.motion=nil; panel.Visible=L.open end
    end)
end
close.Activated:Connect(function() toggle(false) end)
view.InputBegan:Connect(function(i)
    if not L.open or not pointer(i) then return end
    local x,angle=i.Position.X,L.angle
    capture(i,function(point)
        if L.open then L.angle=angle+(point.Position.X-x)*.018; orbit() end
    end)
end)
root:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
view:GetPropertyChangedSignal("AbsoluteSize"):Connect(orbit)

local worn
local Fast={}
-- Chỉ thay LocalTransparencyModifier của phần thân và phụ kiện trên máy này.
local function restoreLocal()
    local state=worn
    worn=nil
    if not state then return end
    if state.frame then state.frame:Disconnect() end
    if state.add then state.add:Disconnect() end
    if state.remove then state.remove:Disconnect() end
    for part,previous in pairs(state.hidden) do
        if part.Parent then part.LocalTransparencyModifier=previous end
    end
    state.screen:Destroy()
end

local function attachment(part,name)
    local a=part:FindFirstChild(name)
    if a and a:IsA("Attachment") then return a.CFrame end
end
local function partOf(model,name)
    local part=model:FindFirstChild(name)
    if part and part:IsA("BasePart") then return part end
end
-- Duyệt từ gốc ra các chi. Góc mỗi khớp lấy từ tư thế thực trên máy.
local chains={
    {"HumanoidRootPart","LowerTorso","Root"},{"LowerTorso","UpperTorso","Waist"},
    {"UpperTorso","Head","Neck"}
}
for _,side in ipairs({"Left","Right"}) do
    for _,entry in ipairs({
        {"UpperTorso",side.."UpperArm","Shoulder"},{side.."UpperArm",side.."LowerArm","Elbow"},
        {side.."LowerArm",side.."Hand","Wrist"},{"LowerTorso",side.."UpperLeg","Hip"},
        {side.."UpperLeg",side.."LowerLeg","Knee"},{side.."LowerLeg",side.."Foot","Ankle"}
    }) do
        entry[3]=side..entry[3]
        table.insert(chains,entry)
    end
end

-- Lấy hình học đã hiện trong máy để thử cả bộ. Không bật Archivable trên nhân vật.
-- Chỉ sao chép từng bộ phận được phép, bỏ mọi liên kết cũ trước khi đưa vào bản mẫu.
Fast.r6={
    {"HumanoidRootPart","Torso","RootJoint"},{"Torso","Head","Neck"},
    {"Torso","Left Arm","Left Shoulder"},{"Torso","Right Arm","Right Shoulder"},
    {"Torso","Left Leg","Left Hip"},{"Torso","Right Leg","Right Hip"}
}
Fast.visual={Attachment=true,Bone=true,SpecialMesh=true,BlockMesh=true,CylinderMesh=true,
    SurfaceAppearance=true,Decal=true,Texture=true,FaceControls=true,WrapTarget=true,WrapLayer=true,
    NumberValue=true,Vector3Value=true,StringValue=true}
function Fast.piece(src,isAccessory)
    local item=assert(src:Clone())
    local handle=isAccessory and item:FindFirstChild("Handle") or nil
    for _,child in ipairs(item:GetDescendants()) do
        if child~=handle and not Fast.visual[child.ClassName] then child:Destroy()
        elseif child:IsA("Decal") then child.LocalTransparencyModifier=0
        elseif child:IsA("Bone") then child.Transform=CFrame.new() end
    end
    local part=handle or (item:IsA("BasePart") and item)
    if part then
        part.LocalTransparencyModifier=0
        part.Anchored=true part.CanCollide=false part.CanQuery=false part.CanTouch=false
    end
    return item
end
function Fast.live(char,rig,snap)
    if not char then return end
    local h=char:FindFirstChildOfClass("Humanoid")
    if not h or not h.Archivable or h.Health<=0 or h.RigType.Name~=rig then return end
    local mannequin=Instance.new("Model")
    local ok=pcall(function()
        local r6=rig=="R6"
        local edges=r6 and Fast.r6 or chains
        local cosmetics,hats,seen={}, {}, {}
        local classic={Shirt="Shirt",Pants="Pants",ShirtGraphic="GraphicTShirt"}
        for _,v in ipairs(char:GetChildren()) do
            local slot=classic[v.ClassName]
            if slot then
                assert(not seen[slot] and (snap[slot] or 0)>0)
                seen[slot]=true
                cosmetics[#cosmetics+1]=v
            elseif v:IsA("BodyColors") or v:IsA("CharacterMesh") then
                cosmetics[#cosmetics+1]=v
            elseif v:IsA("Accessory") then
                hats[#hats+1]=v
            end
        end
        for _,k in pairs(classic) do assert((snap[k] or 0)==0 or seen[k]) end
        assert(#hats==#snap:GetAccessories(true) and #hats<=30)
        local mapped={}
        local function copyPart(name)
            local src=assert(partOf(char,name))
            local piece=Fast.piece(src)
            mapped[src]=piece
            piece.Parent=mannequin
            return src,piece
        end
        local _,rootPart=copyPart("HumanoidRootPart")
        rootPart.CFrame=CFrame.new()
        rootPart.Transparency=1
        mannequin.PrimaryPart=rootPart
        for _,edge in ipairs(edges) do
            local origin=assert(partOf(char,edge[1]))
            local a=assert(mapped[origin])
            local src,b=copyPart(edge[2])
            local c0,c1
            if r6 then
                local motor=origin:FindFirstChild(edge[3]) or src:FindFirstChild(edge[3])
                assert(motor and motor:IsA("Motor6D") and motor.Part0==origin and motor.Part1==src)
                c0,c1=motor.C0,motor.C1
            else
                local name=edge[3].."RigAttachment"
                c0,c1=assert(attachment(a,name)),assert(attachment(b,name))
            end
            b.CFrame=a.CFrame*c0*c1:Inverse()
            make("Motor6D",r6 and a or b,{Name=edge[3],C0=c0,C1=c1,Part0=a,Part1=b})
        end
        local torso=assert(partOf(mannequin,r6 and "Torso" or "UpperTorso"))
        assert(torso.Transparency<1)
        for _,src in ipairs(cosmetics) do Fast.piece(src).Parent=mannequin end
        for _,src in ipairs(hats) do
            local old=assert(partOf(src,"Handle"))
            local weld=assert(old:FindFirstChild("AccessoryWeld"))
            local base,c0,c1
            if weld:IsA("Weld") then
                if weld.Part0==old then base,c0,c1=mapped[weld.Part1],weld.C0,weld.C1
                elseif weld.Part1==old then base,c0,c1=mapped[weld.Part0],weld.C1,weld.C0 end
            elseif weld:IsA("RigidConstraint") then
                local x,y=weld.Attachment0,weld.Attachment1
                if y.Parent==old then x,y=y,x end
                if x.Parent==old then base,c0,c1=mapped[y.Parent],x.CFrame,y.CFrame end
            end
            assert(base)
            local hat=Fast.piece(src,true)
            local handle=assert(partOf(hat,"Handle"))
            handle.CFrame=base.CFrame*c1*c0:Inverse()
            make("Weld",handle,{Name="AccessoryWeld",Part0=handle,Part1=base,C0=c0,C1=c1})
            hat.Parent=mannequin
        end
        local newH=Fast.piece(h)
        newH.RequiresNeck=false newH.BreakJointsOnDeath=false newH.AutoRotate=false
        newH.EvaluateStateMachine=false newH.AutomaticScalingEnabled=false
        newH.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
        newH.Parent=mannequin
        local _,sz=mannequin:GetBoundingBox()
        assert(sz.Magnitude>0.1 and sz.Magnitude<90)
    end)
    if ok then return mannequin end
    mannequin:Destroy()
    -- Thiếu một phần avatar hoặc rig tùy chỉnh thì dùng cách dựng chuẩn.
end

local function configure(state,char)
    local model=state.model
    local rootPart=partOf(char,"HumanoidRootPart")
    local targetRoot=partOf(model,"HumanoidRootPart")
    local head=partOf(char,"Head")
    local h=model:FindFirstChildOfClass("Humanoid")
    local actual=char:FindFirstChildOfClass("Humanoid")
    assert(head and rootPart and targetRoot and h and actual and h.RigType==actual.RigType)
    h.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
    h.RequiresNeck=false
    h.AutoRotate=false
    h.EvaluateStateMachine=false
    h.BreakJointsOnDeath=false
    local bodies,clothes,steps,seen,parts={},{},{},{},{}
    local pieces=model:GetDescendants()
    for _,v in ipairs(pieces) do
        if v:IsA("BasePart") then
            v.Anchored=true
            v.CanCollide=false
            v.CanTouch=false
            v.CanQuery=false
            v.CastShadow=false
            table.insert(parts,v)
            if v.Parent==model then
                local src=partOf(char,v.Name)
                assert(src,"Thiếu bộ phận "..v.Name)
                bodies[v]=src
            end
        elseif v:IsA("Decal") then
            table.insert(parts,v)
        end
    end
    seen[targetRoot]=true
    if h.RigType==Enum.HumanoidRigType.R15 then
        for _,edge in ipairs(chains) do
            local a,b=partOf(model,edge[1]),partOf(model,edge[2])
            if a and b then
                local sa,sb=bodies[a],bodies[b]
                local key=edge[3].."RigAttachment"
                local pa,pb=attachment(a,key),attachment(b,key)
                local qa,qb=attachment(sa,key),attachment(sb,key)
                if pa and pb and qa and qb then
                    table.insert(steps,{parent=a,part=b,from=sa,to=sb,
                        left=pa*qa:Inverse(),right=qb*pb:Inverse()})
                    seen[b]=true
                end
            end
        end
    end
    -- Xác định vị trí gắn phụ kiện theo khớp của mẫu.
    local supports={}
    for _,joint in ipairs(pieces) do
        local a,b
        if joint:IsA("Weld") or joint:IsA("WeldConstraint") then
            a,b=joint.Part0,joint.Part1
        elseif joint:IsA("RigidConstraint") and joint.Attachment0 and joint.Attachment1 then
            a,b=joint.Attachment0.Parent,joint.Attachment1.Parent
        end
        if a and b then
            if bodies[a] and not bodies[b] then supports[b]=a end
            if bodies[b] and not bodies[a] then supports[a]=b end
        end
    end
    for _,part in ipairs(parts) do
        if part:IsA("BasePart") and not bodies[part] then
            local base=supports[part]
            if not base then
                for _,a in ipairs(part:GetChildren()) do
                    if a:IsA("Attachment") then
                        for body in pairs(bodies) do
                            if attachment(body,a.Name) then base=body break end
                        end
                    end
                    if base then break end
                end
            end
            base=base or partOf(model,"Head")
            table.insert(clothes,{part=part,body=base,offset=base.CFrame:ToObjectSpace(part.CFrame)})
        end
    end
    -- Mẫu có camera riêng. Chỉ ĐỌC tư thế nhân vật trong game.
    local direct={}
    for part,src in pairs(bodies) do
        if not seen[part] then direct[#direct+1]={part=part,src=src} end
    end
    targetRoot.CFrame=CFrame.new()
    local test=RaycastParams.new()
    test.FilterType=Enum.RaycastFilterType.Exclude
    test.FilterDescendantsInstances={char}
    test.IgnoreWater=true
    local function track(v)
        if not (v:IsA("BasePart") or v:IsA("Decal")) or v:FindFirstAncestorOfClass("Tool") then return end
        local body=v:IsA("Decal") and v.Parent or v
        if (body and body.Parent==char and partOf(model,body.Name)) or v:FindFirstAncestorOfClass("Accessory") then
            if state.hidden[v]==nil then state.hidden[v]=v.LocalTransparencyModifier end
        end
    end
    state.track=track
    local showing=false
    local function display(on)
        if on or showing then
            for part,oldValue in pairs(state.hidden) do
                local value=on and 1 or oldValue
                if part.Parent and part.LocalTransparencyModifier~=value then part.LocalTransparencyModifier=value end
            end
        end
        if showing~=on then state.screen.Enabled=on end
        showing=on
    end
    state.alignCamera=function(cam,origin)
        local pose=origin:ToObjectSpace(cam.CFrame)
        if pose~=state.lastCamera then
            state.camera.CFrame=pose
            state.lastCamera=pose
        end
        if state.camera.FieldOfView~=cam.FieldOfView then state.camera.FieldOfView=cam.FieldOfView end
    end
    state.between=function()
        if not showing or not rootPart.Parent then return end
        local cam=workspace.CurrentCamera
        if cam then state.alignCamera(cam,rootPart.CFrame) end
    end
    state.update=function()
        if not alive or not gui.Parent or me.Character~=char or not rootPart.Parent or not head.Parent
            or actual.Health<=0 or not model.Parent or not state.screen.Parent then restoreLocal() return end
        local cam=workspace.CurrentCamera
        if not cam or (cam.CFrame.Position-head.Position).Magnitude<1.05 then display(false) return end
        local eye=cam.CFrame.Position
        local hit=workspace:Raycast(eye,rootPart.Position-eye,test)
        if hit and not (hit.Instance:IsA("BasePart") and hit.Instance.Transparency>=0.95) then
            display(false)
            return
        end
        local origin=rootPart.CFrame
        state.alignCamera(cam,origin)
        for _,item in ipairs(direct) do
            local pose=origin:ToObjectSpace(item.src.CFrame)
            if pose~=item.prev then item.part.CFrame=pose; item.prev=pose end
        end
        for _,link in ipairs(steps) do
            local motion=link.from.CFrame:ToObjectSpace(link.to.CFrame)
            local pose=link.parent.CFrame*link.left*motion*link.right
            if pose~=link.prev then link.part.CFrame=pose; link.prev=pose end
        end
        for _,item in ipairs(clothes) do
            local bodyPose=item.body.CFrame
            if bodyPose~=item.prev then
                item.part.CFrame=bodyPose*item.offset
                item.prev=bodyPose
            end
        end
        display(true)
    end
end
local function wear(preview)
    local char=me.Character
    if not char or not preview or preview.Parent~=world then return false end
    local state={hidden={},model=preview:Clone()}
    local ok,err=pcall(function()
        state.model.Name="BuSkinLocalOutfit"
        state.screen=make("ScreenGui",nil,{Name=OUTFIT_GUI,ResetOnSpawn=false,
            ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,Enabled=false,DisplayOrder=-30})
        local layer=make("ViewportFrame",state.screen,{Name="Outfit",Size=full,BackgroundTransparency=1,
            Active=false,Selectable=false,Ambient=rgb(189,189,196),LightColor=rgb(245,241,231),
            LightDirection=Vector3.new(-0.4,-1,0.45)})
        state.camera=make("Camera",layer)
        layer.CurrentCamera=state.camera
        local scene=make("WorldModel",layer)
        state.model.Parent=scene
        configure(state,char)
        restoreLocal()
        worn=state
        state.screen.Parent=pg
        for _,o in ipairs(char:GetDescendants()) do state.track(o) end
        state.add=char.DescendantAdded:Connect(state.track)
        state.remove=char.DescendantRemoving:Connect(function(o)
            local v=state.hidden[o]
            if v~=nil then o.LocalTransparencyModifier=v state.hidden[o]=nil end
        end)
        state.update()
        assert(worn==state)
        local elapsed=0
        state.frame=Run.RenderStepped:Connect(function(dt)
            if worn~=state then return end
            elapsed=elapsed+(dt or 1/30)
            local fullStep=elapsed+.00001>=1/30
            if fullStep then elapsed=math.max(0,elapsed-1/30)%(1/30) end
            local good,why=pcall(fullStep and state.update or state.between)
            if not good then
                restoreLocal()
                warn("[Bu Lite] Pose:",why)
                note("Đã trả về đồ gốc do lỗi hiển thị.",true)
            end
        end)
    end)
    if not ok then
        if worn==state then restoreLocal()
        else
            if state.screen then state.screen:Destroy() end
            state.model:Destroy()
        end
        warn("[Bu Lite] Wear:",err)
    end
    return ok
end

-- Chỉ giữ mẫu hiện tại, một mẫu trước và tối đa 12 đường dẫn ảnh quần áo.
local clothing={Shirt={"Shirt","ShirtTemplate"},Pants={"Pants","PantsTemplate"},TShirt={"GraphicTShirt","Graphic"}}
local fields={"Shirt","Pants","GraphicTShirt","Face","Head","Torso","LeftArm","RightArm","LeftLeg","RightLeg",
    "HeadScale","HeightScale","WidthScale","DepthScale","BodyTypeScale","ProportionScale"}
local function keyOf(d,rig)
    local t={rig.Name}
    for _,k in ipairs(fields) do t[#t+1]=tostring(d[k]) end
    for _,k in ipairs({"HeadColor","TorsoColor","LeftArmColor","RightArmColor","LeftLegColor","RightLegColor"}) do
        local v=d[k]
        if v then t[#t+1]=tostring(v.R)..","..tostring(v.G)..","..tostring(v.B) else t[#t+1]="-" end
    end
    local ids={}
    for _,v in ipairs(d:GetAccessories(true)) do
        ids[#ids+1]=table.concat({tostring(v.AssetId),tostring(v.AccessoryType),tostring(v.IsLayered==true),
            tostring(v.Order),tostring(v.Puffiness),tostring(v.Position),tostring(v.Rotation),tostring(v.Scale)},"/")
    end
    table.sort(ids)
    return table.concat(t,"|").."|"..table.concat(ids,"|")
end
local function rememberClothes(m,d)
    for kind,v in pairs(clothing) do
        local id=d[v[1]]
        if id and id>0 then
            local obj=m:FindFirstChildOfClass(kind=="TShirt" and "ShirtGraphic" or kind)
            local tex=obj and obj[v[2]]
            if type(tex)=="string" and tex~="" then
                for i,e in ipairs(L.templates) do if e.id==id then table.remove(L.templates,i) break end end
                table.insert(L.templates,1,{id=id,tex=tex})
                if #L.templates>12 then table.remove(L.templates) end
            end
        end
    end
end
local function quickClothes(item)
    local kind=item.asset.Name
    local v=clothing[kind]
    if not v then return end
    for _,e in ipairs(L.templates) do
        if e.id==item.id then
            local m=L.current.m:Clone()
            local class=kind=="TShirt" and "ShirtGraphic" or kind
            local o=m:FindFirstChildOfClass(class) or Instance.new(class)
            o[v[2]]=e.tex o.Parent=m
            return m
        end
    end
end
local function tidy(m)
    for _,o in ipairs(m:GetDescendants()) do
        if o:IsA("BaseScript") or o:IsA("ModuleScript") or o:IsA("Sound") then o:Destroy() end
    end
    local rootPart=partOf(m,"HumanoidRootPart")
    if not rootPart then m:Destroy() error("Rig") end
    rootPart.Anchored=true
    m:PivotTo(CFrame.new())
    return m
end
local function same(h,key)
    local d=h:GetAppliedDescription()
    local k=keyOf(d,h.RigType)
    d:Destroy()
    return k==key
end
-- Cập nhật riêng bản sao trong một WorldModel ẩn. Nếu không tương thích, dựng theo mô tả.
local function refit(d,key)
    local cur=L.current
    if not cur or not cur.native or (L.retry or 0)>os.clock() then return end
    local m,buffer,started
    local ok=pcall(function()
        m=cur.m:Clone()
        local h=m:FindFirstChildOfClass("Humanoid")
        if not h.ApplyDescriptionAsync or not same(h,cur.key) then cur.native=false error("Rig") end
        buffer=make("ViewportFrame",gui,{Visible=false,Size=px(1,1),Name="BuFitBuffer"})
        m.Parent=make("WorldModel",buffer)
        started=true
        h:ApplyDescriptionAsync(d,Enum.AssetTypeVerification.Always)
        assert(alive and same(h,key))
        local n=0
        for _,child in ipairs(m:GetChildren()) do
            if child:IsA("Accessory") then
                local handle=assert(partOf(child,"Handle"))
                assert(handle:FindFirstChild("AccessoryWeld") or handle:FindFirstChildOfClass("WrapLayer"))
                n=n+1
            end
        end
        assert(n==#d:GetAccessories(true) and partOf(m,"Head"))
        for kind,v in pairs(clothing) do
            if (d[v[1]] or 0)>0 then
                local o=assert(m:FindFirstChildOfClass(kind=="TShirt" and "ShirtGraphic" or kind))
                assert(o[v[2]]~="")
            end
        end
        m.Parent=nil
        tidy(m)
    end)
    if buffer then buffer:Destroy() end
    if ok then return m end
    if m then m:Destroy() end
    if started then L.retry=os.clock()+18 end
end
local function sourceLook(p)
    local char=p.Character
    local h=char and char:FindFirstChildOfClass("Humanoid")
    if h and h.Health>0 then
        local ok,d=pcall(function() return h:GetAppliedDescription() end)
        if ok and d then return d,char end
    end
    return Players:GetHumanoidDescriptionFromUserIdAsync(p.UserId),nil,true
end
local function isLayered(t) return t.Value>=64 and t.Value<=72 end
local function tryItem(item,h)
    if isLayered(item.asset) and h.RigType==Enum.HumanoidRigType.R6 then error("R15_ONLY") end
    local d=L.current and L.current.d:Clone() or sourceLook(me)
    local ok,err=pcall(function()
        local simple=clothing[item.asset.Name]
        if simple then d[simple[1]]=item.id return end
        if item.asset.Name=="Face" then d.Face=item.id return end
        local kind=AES:GetAccessoryType(item.asset)
        assert(kind and kind~=Enum.AccessoryType.Unknown)
        local keep,order={},0
        for _,v in ipairs(d:GetAccessories(true)) do
            if v.AccessoryType~=kind and v.AssetId~=item.id then
                keep[#keep+1]=v order=math.max(order,v.Order or 0)
            end
        end
        local a={AssetId=item.id,AccessoryType=kind,IsLayered=isLayered(item.asset)}
        if a.IsLayered then a.Order=order+1 end
        keep[#keep+1]=a d:SetAccessories(keep,true)
    end)
    if not ok then d:Destroy() error(err) end
    return d
end
function L.discard()
    if L.last then L.last.m:Destroy() L.last=nil end
end
local function dropAll()
    L.discard()
    if L.current then L.current.m:Destroy() L.current.d:Destroy() L.current=nil end
    L.bounds,L.spin,L.selected=nil,nil,nil
end
local function controls()
    local ready=L.current and not L.pending
    apply.BackgroundColor3=ready and c.mint or c.tile
    apply.TextColor3=ready and c.ink or c.dim
    apply.Text=L.pending and "Đang tải…" or "Áp dụng"
    local current=L.current
    local pending=L.pending
    modelName.Text=(current or pending or {}).title or "Xem trước"
    rigBadge.Text=current and current.rig.Name or "3D"
    thumb.Visible=not current and pending~=nil
    thumb.Image=thumb.Visible and pending.image or ""
    hint.Visible=not current and not pending
    turn.Text=pending and "Đang tải mẫu 3D…" or current and "Kéo để xoay 360°" or ""
    if L.paint then L.paint(true) end
end
local function cancel()
    L.rev=L.rev+1 L.pending=nil L.next=nil
end
local function commit(job,data)
    if L.current then
        local prev=L.current
        prev.d:Destroy()
        if data.m~=prev.m then
            L.discard()
            if L.open then
                prev.m.Parent=nil
                L.last={m=prev.m,key=prev.key,native=prev.native}
            else prev.m:Destroy() end
        end
    end
    L.current=data L.pending=nil L.selected=job.key
    data.m.Parent=world
    rememberClothes(data.m,data.d)
    L.bounds,L.focus=data.size,data.pos
    orbit() controls()
    if data.profile then note("Đang xem avatar hồ sơ vì mẫu trong game chưa tải đủ.")
    elseif job.own then note("Chọn người chơi hoặc mở Shop để thử đồ.")
    else note("Xem thử xong. Nhấn Áp dụng để mặc trên máy bạn.") end
end
local function execute(job)
    local data={title=job.title}
    local function stale() return not alive or job.rev~=L.rev or me.Character~=job.char end
    local ok,err=pcall(function()
        local h=job.char and job.char:FindFirstChildOfClass("Humanoid")
        assert(h and h.Health>0,"CHAR")
        local from
        data.rig=h.RigType
        if job.asset then data.d=tryItem(job,h)
        else
            local p=job.own and me or Players:GetPlayerByUserId(job.id)
            assert(p,"LEFT")
            data.d,from,data.profile=sourceLook(p)
        end
        if stale() then return end
        data.key=keyOf(data.d,data.rig)
        local cur=L.current
        if cur and cur.key==data.key then
            data.m,data.native=cur.m,cur.native
        elseif L.last and L.last.key==data.key then
            data.m,data.native=L.last.m,L.last.native L.last=nil
        elseif from then
            data.m=Fast.live(from,data.rig.Name,data.d)
        elseif job.asset and cur and cur.rig==data.rig then
            data.m=quickClothes(job)
            if not data.m then data.m=refit(data.d,data.key) data.native=data.m~=nil end
        end
        if stale() then return end
        if not data.m then
            data.m=tidy(Players:CreateHumanoidModelFromDescriptionAsync(data.d,data.rig,Enum.AssetTypeVerification.Always))
            data.native=true
        end
        if stale() then return end
        local box,size=data.m:GetBoundingBox()
        assert(size.Magnitude>0.01)
        data.pos,data.size=box.Position,size
    end)
    if ok and not stale() then commit(job,data) return end
    if data.d then data.d:Destroy() end
    if data.m and (not L.current or L.current.m~=data.m) then data.m:Destroy() end
    if alive and job.rev==L.rev then
        L.pending=nil controls()
        local msg=tostring(err)
        if msg:find("R15_ONLY",1,true) then note("Đồ nhiều lớp cần R15. Hãy chọn áo hoặc quần 2D.",true)
        elseif msg:find("LEFT",1,true) then note("Người chơi đã rời máy chủ.",true)
        elseif msg:find("CHAR",1,true) then note("Đợi nhân vật xuất hiện rồi chọn lại.",true)
        else note("Chưa tải được mẫu. Chạm để thử lại hoặc chọn món khác.",true) end
    end
end
-- Hai lượt tối đa. Nếu bấm liên tục thì chỉ giữ lựa chọn mới nhất đang đợi.
local function pump()
    if not alive or not L.open or L.loading>=2 or not L.next then return end
    local job=L.next L.next=nil
    if L.rev~=job.rev then return end
    L.loading=L.loading+1
    local ok,err=pcall(execute,job)
    L.loading=L.loading-1
    if not ok and alive and job.rev==L.rev then
        L.pending=nil controls() note("Lỗi xem thử. Chọn lại mẫu.",true)
        warn("[Bu Lite]",err)
    end
    if L.next and not L.queued then task.defer(pump) end
end
function L.pick(row)
    if not alive or not L.open or (L.pending and L.pending.key==row.key) then return end
    cancel()
    local job={rev=L.rev,key=row.key,id=row.id,asset=row.asset,title=row.title,
        image=row.image,own=row.own,char=me.Character}
    L.pending=job L.next=job
    controls()
    note("Đang thử "..row.title.."…")
    -- Coalesce bursts of taps and keep the newest waiting selection.
    if not L.queued then
        L.queued=true
        task.delay(L.loading>0 and .055 or 0,function()
            L.queued=false
            pump()
        end)
    end
end
apply.Activated:Connect(function()
    if not alive or not L.open or L.pending or not L.current then return end
    local ok,applied=pcall(wear,L.current.m)
    if ok and applied then note("Đã áp dụng trên máy bạn. Nhấn Đồ gốc để gỡ.")
    else note("Mẫu không phù hợp với nhân vật hiện tại.",true) end
end)

local function picture(kind,id)
    return "rbxthumb://type="..kind.."&id="..id.."&w=150&h=150"
end
local function playerInfo(p)
    return {key="p"..p.UserId,id=p.UserId,own=p==me,title=p.DisplayName..(p==me and "  ·  Bạn" or ""),
        match=(p.DisplayName.." "..p.Name.." "..p.UserId):lower(),sort=p.Name:lower(),
        sub="@"..p.Name,image=picture("Avatar",p.UserId)}
end
-- Dùng lại hàng đã tạo, chỉ lấy ảnh ở trong và sát khung nhìn.
local origin=make("Frame",list,{Size=px(1,1),Position=px(0,0),BackgroundTransparency=1})
local function newRow()
    local b=button(list,"",c.tile,c.text)
    b.Size=UDim2.new(1,-7,0,57)
    local box=frame(b,rgb(47,53,75),9)
    place(box,5,5,47,47)
    local r={box=b,img=make("ImageLabel",box,{Image="",BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,Size=full}),
        name=label(b,"",14,c.text,true),sub=label(b,"",12,c.dim,false),dot=frame(b,c.mint,6)}
    r.name.Position=px(63,6) r.name.Size=UDim2.new(1,-90,0,22)
    r.sub.Position=px(63,29) r.sub.Size=UDim2.new(1,-90,0,21)
    r.dot.Position=UDim2.new(1,-21,0,24) r.dot.Size=px(9,9)
    b.InputBegan:Connect(function(i) if pointer(i) then r.pressed=r.item end end)
    b.Activated:Connect(function()
        if r.item and (not r.pressed or r.pressed==r.item) then L.pick(r.item) end
        r.pressed=nil
    end)
    return r
end
function L.paint(force)
    if not alive or not L.open or not L.height or L.batching then return end
    local y=list.CanvasPosition.Y/L.scale
    if origin.AbsolutePosition and list.AbsolutePosition then
        y=(list.AbsolutePosition.Y-origin.AbsolutePosition.Y)/L.scale
    end
    local start=math.max(1,math.floor(y/63)+1)
    if not force and start==L.first then return end
    L.first=start
    local count=math.ceil(L.height/63)+1
    for i=start,start+count-1 do
        local slot=1+(i-1)%count
        local r=L.pool[slot]
        local entry=L.rows[i]
        if entry and not r then r=newRow() L.pool[slot]=r end
        if r then
            if r.item~=entry then
                r.item=entry
                r.img.Image=entry and entry.image or ""
                if entry then r.name.Text=entry.title r.sub.Text=entry.sub end
            end
            r.box.Visible=entry~=nil
            if entry then
                r.box.Position=px(0,(i-1)*63)
                local pending=L.pending and L.pending.key==entry.key
                local on=entry.key==L.selected
                r.dot.Visible=pending or on
                r.dot.BackgroundColor3=pending and c.lavender or c.mint
                r.box.BackgroundColor3=on and c.active or c.tile
            end
        end
    end
    for i=count+1,#L.pool do
        local r=L.pool[i]
        r.box.Visible=false r.item=nil r.img.Image=""
    end
end
local function scrollChanged()
    if not alive or not L.open or L.paintQueued then return end
    L.paintQueued=true
    task.defer(function() L.paintQueued=false; L.paint(false) end)
end
list:GetPropertyChangedSignal("CanvasPosition"):Connect(scrollChanged)
origin:GetPropertyChangedSignal("AbsolutePosition"):Connect(scrollChanged)
local function draw(keep,excluding)
    if not alive then return end
    if not L.open then return end
    local shop=L.mode==2
    if shop then
        L.rows=L.items
        for i,b in ipairs(filters) do
            b.BackgroundColor3=L.cat==i and c.mint or c.tile
            b.TextColor3=L.cat==i and c.ink or c.dim
        end
        empty.Text=L.fetching and "Đang tìm trên Shop…" or L.shopError and "Shop bận. Nhấn Tìm để thử lại." or "Không có món phù hợp."
    else
        local q=L.query[1]:lower():gsub("^@","")
        if not L.roster then
            local sorted={}
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=excluding then sorted[#sorted+1]=playerInfo(p) end
            end
            table.sort(sorted,function(a,b)
                if a.own~=b.own then return not a.own end
                return a.sort<b.sort
            end)
            L.roster=sorted
        end
        if q=="" then L.rows=L.roster
        else
            local rows={}
            for _,item in ipairs(L.roster) do
                if item.match:find(q,1,true) then rows[#rows+1]=item end
            end
            L.rows=rows
        end
        empty.Text="Không tìm thấy người chơi."
    end
    local canExpand=shop and L.pages~=nil and not L.pages.IsFinished
    more.Visible=canExpand
    more.Text=L.fetching and "Đang tải…" or L.shopError and "Thử lại" or "Xem thêm"
    more.Position=px(0,#L.rows*63)
    more.Size=UDim2.new(1,-7,0,39)
    empty.Visible=#L.rows==0 and not canExpand
    list.CanvasSize=px(0,#L.rows*63+(canExpand and 43 or 0))
    if not keep then list.CanvasPosition=Vector2.new(0,0) end
    L.paint(true)
end
local function parse(v)
    local id=tonumber(v.Id or v.AssetId)
    local kind=v.AssetType or v.AssetTypeId
    if typeof(kind)=="EnumItem" then kind=kind.Name end
    if type(kind)=="string" then kind=tonumber(kind) or kind:match("([%w_]+)$") end
    local asset=typesByKey[kind] or typesByKey[tonumber(v.AssetTypeId)]
    if not asset or not id or id<=0 or id>=9007199254740992 or id%1~=0 then return end
    local price=tonumber(v.Price or v.PriceInRobux)
    local name=({Shirt="Áo",Pants="Quần",TShirt="Áo thun",Hat="Mũ",HairAccessory="Tóc",Face="Mặt"})[asset.Name]
    name=name or (isLayered(asset) and "Đồ 3D · R15" or "Phụ kiện")
    local text=price and (price==0 and "Miễn phí" or price.." R$") or "#"..id
    return {key="s"..id,title=v.Name or tostring(id),id=id,asset=asset,sub=name.."  ·  "..text,image=picture("Asset",id)}
end
local function fetch(query,cat,pages)
    if pages then
        pages:AdvanceToNextPageAsync()
        return pages,pages:GetCurrentPage()
    end
    local id=query:match("^%d+$") or query:match("/catalog/(%d+)")
    if id then
        id=tonumber(id) assert(id and id>0 and id<9007199254740992)
        local info=game:GetService("MarketplaceService"):GetProductInfoAsync(id,Enum.InfoType.Asset)
        return nil,{{Id=id,Name=info.Name,AssetTypeId=info.AssetTypeId,Price=info.PriceInRobux}}
    end
    local params=CatalogSearchParams.new()
    local types={}
    for _,key in ipairs(groups[cat][2]) do types[#types+1]=typesByKey[key] end
    params.AssetTypes=types
    if query~="" then params.SearchKeyword=query end
    local result=AES:SearchCatalogAsync(params)
    return result,result:GetCurrentPage()
end
-- Keep up to three recent small searches. Manual search always refreshes.
L.saved={}
local function takePage(key)
    local now=os.clock()
    local result
    for i=#L.saved,1,-1 do
        local e=L.saved[i]
        if e.key==key or e.untilTime<=now then
            table.remove(L.saved,i)
            if e.key==key and e.untilTime>now then result=e end
        end
    end
    return result
end
local function savePage(key)
    if #L.items==0 or #L.items>120 then return end
    takePage(key)
    table.insert(L.saved,1,{key=key,pages=L.pages,items=L.items,ids=L.ids,untilTime=os.clock()+25})
    if #L.saved>3 then table.remove(L.saved) end
end
local function browse(extend,refresh)
    if not alive or not L.open or L.mode~=2 or (extend and (L.fetching or not L.pages or L.pages.IsFinished)) then return end
    local page=extend and L.pages or nil
    local q=L.query[2]:match("^%s*(.-)%s*$")
    local key=extend and L.pageKey or (tostring(L.cat).."|"..q)
    if not extend and L.fetching and key==L.pageKey then return end
    L.shopRev=L.shopRev+1
    local ticket,cat=L.shopRev,L.cat
    if not extend then
        L.items={} L.ids={} L.pages=nil L.scroll[2]=0
        if L.pending and L.pending.asset then cancel() controls() end
    end
    L.pageKey=key
    L.shopError=false L.started=true
    local cached=takePage(key)
    if not extend and not refresh and cached then
        table.insert(L.saved,1,cached)
        L.pages,L.items,L.ids=cached.pages,cached.items,cached.ids
        L.fetching=false
        draw(false)
        if not L.pending then note("Chạm từng món để phối. Bấm Áp dụng khi đã chọn xong.") end
        return
    end
    L.fetching=true
    draw(extend)
    if not L.pending then note("Đang tìm trên Shop Roblox…") end
    task.delay(extend and 0 or .065,function()
        if not alive or L.shopRev~=ticket then return end
        if not L.open or L.mode~=2 then
            L.fetching=false
            if not extend then L.started=false end
            return
        end
        local ok,pages,result=pcall(fetch,q,cat,page)
        if not alive or L.shopRev~=ticket then return end
        L.fetching=false
        if ok and type(result)=="table" then
            L.pages=pages
            for _,raw in ipairs(result) do
                local item=parse(raw)
                if item and not L.ids[item.id] then L.ids[item.id]=true L.items[#L.items+1]=item end
            end
            savePage(key)
        else L.shopError=true end
        if L.open and L.mode==2 then
            draw(extend)
            if L.pending then return end
            if L.shopError then note("Không tải được Shop. Thử lại hoặc nhập ID món đồ.",true)
            else note("Chạm từng món để phối. Bấm Áp dụng khi đã chọn xong.") end
        end
    end)
end
local function searchNow()
    if alive and L.open and L.mode==2 then
        L.query[2]=input.Text
        if input.Text:match("^%d+$") or input.Text:find("/catalog/",1,true) then L.cat=1 end
        browse(false,true)
    end
end
local function switch(i)
    if not alive or not L.open then return end
    if L.mode~=i then
        L.scroll[L.mode]=list.CanvasPosition.Y
        if L.pending and not L.pending.own then cancel() end
        L.mode=i L.typing=true input.Text=L.query[i] L.typing=false
    end
    input.PlaceholderText=i==1 and "Tên người chơi hoặc @username" or "Tên món, ID hoặc link Catalog"
    L.batching=true
    layout() draw(true) controls()
    list.CanvasPosition=Vector2.new(0,L.scroll[i])
    L.batching=false
    L.paint(true)
    if i==2 and not L.started then browse(false)
    elseif not L.pending then
        note(i==1 and "Chọn một người để xem skin trong máy chủ." or "Chọn từng món để phối trên mẫu 3D.")
    end
end
for i,b in ipairs(tabs) do b.Activated:Connect(function() if L.mode~=i then switch(i) end end) end
for i,b in ipairs(filters) do b.Activated:Connect(function()
    L.cat=i
    if input.Text:match("^%d+$") or input.Text:find("/catalog/",1,true) then input.Text="" end
    L.query[2]=input.Text browse(false)
end) end
more.Activated:Connect(function() browse(true) end)
search.Activated:Connect(searchNow)
input.FocusLost:Connect(function(enter) if enter then searchNow() end end)
input:GetPropertyChangedSignal("Text"):Connect(function()
    if L.typing or not alive or not L.open then return end
    L.query[L.mode]=input.Text
    if L.open and L.mode==1 and not L.textQueued then
        L.textQueued=true
        task.defer(function()
            L.textQueued=false
            if alive and L.open and L.mode==1 then draw(false) end
        end)
    end
end)
listen(Players.PlayerAdded,function()
    L.roster=nil
    if L.open and L.mode==1 then draw(true) end
end)
listen(Players.PlayerRemoving,function(p)
    if L.pending and not L.pending.asset and L.pending.id==p.UserId then
        cancel() controls() note("Người chơi đã rời máy chủ.",true)
    end
    if L.resume and not L.resume.asset and L.resume.id==p.UserId then L.resume=nil end
    L.roster=nil
    if L.open and L.mode==1 then draw(true,p) end
end)
local function reset()
    L.resume=nil
    cancel() restoreLocal() dropAll() controls()
end
restore.Activated:Connect(function()
    if not alive or not L.open then return end
    reset()
    if me.Character then L.pick(playerInfo(me)) end
    note("Đã trả về đồ gốc trên máy bạn.")
end)
listen(me.CharacterRemoving,function()
    reset() note("Đợi nhân vật hồi sinh…")
end)
local function start(char)
    if not alive or not L.open then return end
    local ticket=L.rev
    task.spawn(function()
        local h=char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid",8)
        if alive and L.open and ticket==L.rev and me.Character==char and h and h.Health>0 then
            L.pick(playerInfo(me))
        end
    end)
end
listen(me.CharacterAdded,start)
L.onOpen=function()
    if L.current then L.current.m.Parent=world end
    L.roster=nil
    switch(L.mode)
    local resume=L.resume
    L.resume=nil
    if resume and resume.char==me.Character then L.pick(resume)
    elseif not L.current and not L.pending and me.Character then start(me.Character) end
end
L.onClose=function()
    L.scroll[L.mode]=list.CanvasPosition.Y
    L.resume=L.pending
    cancel()
    L.discard()
    L.roster=nil
    -- Preserve the applied outfit independently of the preview.
    if L.current then L.current.m.Parent=nil end
end
Lcleanup=function()
    releasePointer()
    if L.motion then L.motion:Cancel(); L.motion=nil end
    cancel()
    restoreLocal()
    dropAll()
    L.shopRev=L.shopRev+1
    L.pages,L.resume,L.roster=nil,nil,nil
    L.items,L.rows,L.pool,L.templates,L.saved={},{},{},{},{}
end
return toggle
end

local togglePanel
local function openPanel()
    if not active or not alive or L.open then return end
    if not togglePanel then
        local ok,panelToggle=pcall(buildPanel)
        if not ok then
            warn("[Bu Lite] Không mở được tủ đồ",panelToggle)
            stopWardrobe()
            return
        end
        togglePanel=panelToggle
    end
    togglePanel(true)
end
bubble.InputBegan:Connect(function(i)
    if not alive or L.open or not pointer(i) or L.drag then return end
    local x,y=i.Position.X,i.Position.Y
    local ox,oy=bubble.Position.X.Offset,bubble.Position.Y.Offset
    local shifted=false
    capture(i,function(point)
        local dx,dy=point.Position.X-x,point.Position.Y-y
        if shifted or dx*dx+dy*dy>64 then
            shifted=true
            floatAt(ox+dx,oy+dy)
        end
    end,function() if not shifted then openPanel() end end)
end)
bubble.Activated:Connect(function(input)
    if not input or not pointer(input) then openPanel() end
end)
if OPEN_SKIN_ON_START then openPanel() end
end

-- Keep the two initializations independent even if a network request yields.
task.defer(function()
    if not active then return end
    local ok,err=pcall(installWardrobe)
    if not ok then
        if disposeSkin then pcall(disposeSkin) end
        warn("[Bu Lite]",err)
    end
end)
-- Original URL provided by the user. No other download is performed by this wrapper.
local success,err=pcall(function()
    loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/25a433929d4457bcd83beaa3576d07d7.lua"))()
end)
if not success and active then
    warn("Orca Hub: "..tostring(err))
    if not closedNotice and notice.Parent then
        heading.Text="Chưa tải được menu"
        subtitle.Text="Kiểm tra kết nối hoặc xem lỗi trong console."
        if running[progressFill] then running[progressFill]:Cancel() end
    end
end

