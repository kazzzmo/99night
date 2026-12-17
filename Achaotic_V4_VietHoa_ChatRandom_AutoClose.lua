-- Achaotic V4 | Vietnamese / English UI localization + offline simulated chat
-- UI only. Does not modify gameplay logic. Remote loader is not audited.
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local env = getgenv and getgenv() or _G
local CLEANUP = "AchaoticLanguageCleanup"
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
local traprealLabels={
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
    ["BLOX FRUIT · V2"]="BLOX FRUIT · V2", ["TRAPREAL HUB"]="TRAPREAL HUB"
}
for k,v in pairs(traprealLabels) do dict[k]=v end
local achaoticLabels={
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
for k,v in pairs(achaoticLabels) do dict[k]=v end
-- Longest phrases first, so e.g. Skills is handled before Skill.
table.sort(phrases,function(a,b) return #a[1]>#b[1] end)
local lowerDict={}
for k,v in pairs(dict) do lowerDict[string.lower(k)]=v end
local cache,cacheCount={},0
local function translate(s)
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
            local pat=p[1]:gsub("([^%w])","%%%1")
            out=out:gsub("%f[%w]"..pat.."%f[%W]",function() return p[2] end)
        end
    end
    if cacheCount>=1200 then table.clear(cache); cacheCount=0 end
    cache[s]=out; cacheCount=cacheCount+1
    return out
end
local active,vietnamese=true,true
local tracked,targets,connections,pending={},{},{},{}
local onHubReady -- set after the loading popup has been built
local function connect(signal,fn)
    local c=signal:Connect(fn); table.insert(connections,c); return c
end
local function isText(o) return o:IsA("TextLabel") or o:IsA("TextButton") end
local function apply(o,r)
    if not active or not o.Parent then return end
    local v=vietnamese and translate(r.original) or r.original
    if o.Text~=v then r.writing=true; o.Text=v; r.writing=false end
end
local function untrack(o)
    local r=tracked[o]; if not r then return end
    if r.connection then r.connection:Disconnect() end
    tracked[o]=nil
end
local function track(o)
    if not active or not isText(o) or tracked[o] then return end
    local r={original=o.Text}; tracked[o]=r
    r.connection=o:GetPropertyChangedSignal("Text"):Connect(function()
        if not active or r.writing then return end
        local expected=vietnamese and translate(r.original) or r.original
        if o.Text==expected then return end
        r.original=o.Text; apply(o,r)
    end)
    apply(o,r)
end
local function attach(root)
    if not active or targets[root] then return end
    targets[root]=true
    connect(root.DescendantAdded,track)
    connect(root.DescendantRemoving,untrack)
    for _,o in ipairs(root:GetDescendants()) do track(o) end
    if onHubReady then onHubReady(root) end
end
local anchors={
    ["level, targets & materials"]=true,["quest, bring & positioning"]=true,["farm method"]=true,["auto farm level"]=true,["select weapon"]=true,["sea event"]=true,
    ["fruit and raid"]=true,["quest and item"]=true,["auto farm"]=true,
    ["auto mastery"]=true,["auto farm boss"]=true,["auto farm chest"]=true,
    ["auto random fruit"]=true,["mirage and race"]=true,["stats and esp"]=true
}
local function branded(s)
    s=string.lower(s)
    return s:find("achaotic",1,true)~=nil
end
local gui=Instance.new("ScreenGui")
gui.Name="AchaoticLanguageSwitch"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=false; gui.DisplayOrder=1000
-- Respect Roblox's top bar and the device safe area.
gui.Parent=playerGui
local function inspect(root)
    if not active or not root.Parent or root==gui or targets[root] then return end
    if TARGET_GUI_NAME~="" then
        if root.Name==TARGET_GUI_NAME then attach(root) end
        return
    end
    if branded(root.Name) then attach(root); return end
    local seen,count={},0
    for _,o in ipairs(root:GetDescendants()) do
        if isText(o) then
            if branded(o.Text) then attach(root); return end
            local s=string.lower(o.Text)
            if anchors[s] and not seen[s] then seen[s]=true; count=count+1 end
        end
    end
    if count>=3 then attach(root) end
end
local function schedule(root)
    if not root or root==gui or targets[root] or pending[root] then return end
    pending[root]=true
    task.delay(.35,function() pending[root]=nil; inspect(root) end)
end
local function observe(o)
    if o:IsA("ScreenGui") then schedule(o)
    elseif isText(o) then schedule(o:FindFirstAncestorWhichIsA("ScreenGui")) end
end
-- Compact lime segmented language switch and optional shared chat.
local lime=Color3.fromRGB(173,216,63)
local dark=Color3.fromRGB(24,25,24)
local white=Color3.fromRGB(239,242,234)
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
local shell=frame(gui,10,8,104,36,dark,12)
local stroke=Instance.new("UIStroke",shell); stroke.Color=lime; stroke.Transparency=.35
local indicator=frame(shell,4,4,48,28,lime,9)
local vi=button(shell,"VI",4,4,48,28,dark); vi.BackgroundTransparency=1; vi.TextColor3=dark
local en=button(shell,"EN",52,4,48,28,dark); en.BackgroundTransparency=1
local function selectLanguage(value)
    if not active or value==vietnamese then return end
    vietnamese=value
    animate(indicator,.24,{Position=UDim2.fromOffset(value and 4 or 52,4)})
    animate(vi,.19,{TextColor3=value and dark or white})
    animate(en,.19,{TextColor3=not value and dark or white})
    for o,r in pairs(tracked) do apply(o,r) end
end
connect(vi.Activated,function() selectLanguage(true) end)
connect(en.Activated,function() selectLanguage(false) end)


-- Startup notice. Closes on detected Hub UI readiness, manual close, or 15s fallback.
local overlay=Instance.new("Frame",gui)
overlay.Name="AchaoticLoadingOverlay"
overlay.Size=UDim2.fromScale(1,1)
overlay.BackgroundColor3=Color3.fromRGB(3,9,5)
overlay.BackgroundTransparency=.44
overlay.BorderSizePixel=0
overlay.ZIndex=80
local notice=Instance.new("Frame",overlay)
notice.Name="LoadingNotice"
notice.AnchorPoint=Vector2.new(.5,.5)
notice.Position=UDim2.fromScale(.5,.5)
notice.Size=UDim2.new(0,370,0,164)
notice.BackgroundColor3=Color3.fromRGB(17,29,17)
notice.BorderSizePixel=0
notice.ZIndex=81
round(notice,18)
local ns=Instance.new("UIStroke",notice)
ns.Color=lime; ns.Thickness=2; ns.Transparency=.15
local size=Instance.new("UISizeConstraint",notice)
size.MaxSize=Vector2.new(370,164)
local heading=label(notice,"VUI LÒNG CHỜ LOAD MENU",24,20,318,35,19)
heading.TextColor3=lime; heading.Font=Enum.Font.GothamBold; heading.ZIndex=82
local subtitle=label(notice,"Khoảng 15 giây",24,56,318,24,14)
subtitle.ZIndex=82
local progressBg=frame(notice,24,98,322,9,Color3.fromRGB(52,62,45),6)
progressBg.ZIndex=82
local progressFill=frame(progressBg,0,0,0,9,lime,6)
progressFill.ZIndex=83
local dismiss=button(notice,"Đóng ×",267,122,78,30,Color3.fromRGB(52,68,45))
dismiss.ZIndex=83
local countdown=label(notice,"15s",24,123,90,28,12)
countdown.TextColor3=lime; countdown.ZIndex=82
local closedNotice=false
local function closeNotice()
    if closedNotice then return end
    closedNotice=true
    animate(overlay,.2,{BackgroundTransparency=1})
    animate(notice,.2,{BackgroundTransparency=1})
    task.delay(.21,function() if overlay and overlay.Parent then overlay:Destroy() end end)
end
connect(dismiss.Activated,closeNotice)
-- A successfully identified, visible Achaotic ScreenGui is a practical UI-ready
-- signal. This does not claim that every background feature finished loading.
local function hubVisible(root)
    if not active or not root or not root.Parent or root==gui then return false end
    if not root:IsA("ScreenGui") or not root.Enabled then return false end
    local count=0
    for _,item in ipairs(root:GetDescendants()) do
        if item:IsA("GuiObject") and item.Visible then
            count=count+1
            if count>=4 then return true end
        end
    end
    return false
end
onHubReady=function(root)
    if closedNotice then return end
    if hubVisible(root) then
        subtitle.Text="Menu đã hiển thị!"
        closeNotice()
    else
        local c
        c=root:GetPropertyChangedSignal("Enabled"):Connect(function()
            if root.Enabled and hubVisible(root) then
                if c then c:Disconnect() end
                if onHubReady then onHubReady(root) end
            end
        end)
        table.insert(connections,c)
    end
end
for root in pairs(targets) do onHubReady(root) end
animate(progressFill,15,{Size=UDim2.new(1,0,1,0)},Enum.EasingStyle.Linear)
for seconds=1,15 do
    task.delay(seconds,function()
        if closedNotice or not active then return end
        countdown.Text=tostring(15-seconds).."s"
        if seconds==15 then closeNotice() end
    end)
end

-- Local simulated chat (offline); no network calls or real users.
local chatBtn=button(gui,"●  Chat Demo",0,8,116,36,dark)
chatBtn.AnchorPoint=Vector2.new(1,0); chatBtn.Position=UDim2.new(1,-10,0,8); chatBtn.TextColor3=lime
local panel=frame(gui,0,52,290,270,dark,12)
panel.AnchorPoint=Vector2.new(1,0); panel.Position=UDim2.new(1,-10,0,52); panel.Visible=false
local panelStroke=Instance.new("UIStroke",panel); panelStroke.Color=lime; panelStroke.Transparency=.45
local scale=Instance.new("UIScale",panel)
label(panel,"CHAT MÔ PHỎNG",12,4,210,28,14).TextXAlignment=Enum.TextXAlignment.Left
local close=button(panel,"×",248,5,30,27,Color3.fromRGB(43,45,40))
local status=label(panel,"MÔ PHỎNG OFFLINE • không kết nối người chơi khác",12,32,266,26,10)
status.TextWrapped=true; status.TextColor3=lime
local scroll=Instance.new("ScrollingFrame",panel)
scroll.Position=UDim2.fromOffset(10,62); scroll.Size=UDim2.fromOffset(270,150)
scroll.BackgroundColor3=Color3.fromRGB(16,17,16); scroll.BorderSizePixel=0
scroll.ScrollBarThickness=4; scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
scroll.CanvasSize=UDim2.fromOffset(0,0); round(scroll,7)
local layout=Instance.new("UIListLayout",scroll); layout.Padding=UDim.new(0,4); layout.SortOrder=Enum.SortOrder.LayoutOrder
local input=Instance.new("TextBox",panel); input.Position=UDim2.fromOffset(10,221); input.Size=UDim2.fromOffset(192,36)
input.BackgroundColor3=Color3.fromRGB(43,45,40); input.BorderSizePixel=0; input.Text=""
input.PlaceholderText="Nhập tin nhắn cục bộ..."; input.ClearTextOnFocus=false
input.TextColor3=white; input.TextSize=12; input.Font=Enum.Font.Gotham
input.TextXAlignment=Enum.TextXAlignment.Left; round(input,7)
local send=button(panel,"Gửi",208,221,72,36,lime); send.TextColor3=dark
local samples={
    {"Kiro","Achaotic mới load xong, menu nhìn gọn ghê."},
    {"Mochi","Có ai dùng Auto Farm ở Sea 3 chưa?"},
    {"Lumi","Mình đang thử Farm Method: Quest."},
    {"Nova","Đổi VI sang EN khá tiện đó."},
    {"Rin","Hôm nay thử farm Mastery trái ác quỷ."},
    {"Sora","Làm quest lên level nhanh hơn nhỉ?"},
    {"Kai","Đang chọn vũ khí Melee để farm."},
    {"Mika","Có mục Bring Enemies trong phần farm."},
    {"Neko","Blox Fruits nhiều boss quá trời!"},
    {"Yuki","Mình đang ở Sea 2 kiếm nguyên liệu."},
    {"Zen","Đảo Mirage xuất hiện ở đâu vậy?"},
    {"Haru","Mình đang canh Full Moon."},
    {"Raven","Ai đang nâng tộc V4 không?"},
    {"Aki","Farm Elite Hunter thử xem nào."},
    {"Kuro","Mình thích phần tự chọn nhiệm vụ."},
    {"Tomo","Có ai đã mở Godhuman chưa?"},
    {"Nami","Farm Bone ở Haunted Castle vui ghê."},
    {"Jin","Đang gom Fragment để thức tỉnh."},
    {"Mochi","Phần Auto Raid có nhiều tùy chọn."},
    {"Lumi","Tìm kiếm boss bằng menu khá nhanh."},
    {"Nova","Đang luyện Mastery cho kiếm."},
    {"Rin","Kitsune Island có khó tìm không?"},
    {"Sora","Tui đang tìm Prehistoric Island."},
    {"Kai","Nãy mới gặp Sea Beast ngoài biển."},
    {"Mika","Thử chỉnh Tween Speed xem sao."},
    {"Neko","Nhiều mục farm quá, nhìn hoa mắt :D"},
    {"Yuki","Auto Set Spawn Point có trong menu."},
    {"Zen","Còn ai chơi Blox Fruits giờ này?"},
    {"Haru","Tui đang săn nguyên liệu chế tạo."},
    {"Raven","Mình muốn lên Dragon Talon."},
    {"Aki","Có ai farm tiền mua trái không?"},
    {"Kuro","Bật Fast Attack thì nhớ theo dõi game nhé."},
    {"Tomo","Đang xem mục Stats và điểm cộng."},
    {"Nami","Mình thích giao diện tối và điểm nhấn xanh lá."},
    {"Jin","Quest boss nào kiếm EXP ổn vậy?"},
    {"Kiro","Hôm nay làm thử nhiệm vụ Soul Guitar."},
    {"Mochi","Đang tìm kiếm thanh kiếm Tushita."},
    {"Lumi","Mình thử Auto Fishing trong script khác rồi."},
    {"Nova","Ai biết cách lên Race V3 không?"},
    {"Rin","Đang ở Sea 1 giúp bạn mới chơi."},
}
local rng=Random.new()
-- Unique, randomly generated display names for simulated participants.
-- Keep the session-wide set so names do not repeat as chat messages cycle.
local nameHeads={"Kiro","Mochi","Lumi","Nova","Rin","Sora","Kai","Mika","Neko","Yuki","Zen","Haru","Raven","Aki","Kuro","Tomo","Nami","Jin","Shiro","Kuma","Draco","Kitsune","Akira","Ryuu","Mizu","Riku","Tora","Hoshi","Yoru","Lynx"}
local nameTails={"Wave","Fox","Blade","Storm","Frost","Spark","Sea","Moon","V4","Farm","Raid","Dragon","Ninja","Hunter","Mochi","Sky","Tiger","Aqua","Flame","Aura"}
local usedNames={}
local nameSerial=0
local function uniqueChatName()
    for _=1,80 do
        local n=nameHeads[rng:NextInteger(1,#nameHeads)]..nameTails[rng:NextInteger(1,#nameTails)]..tostring(rng:NextInteger(10,9999))
        if not usedNames[n] then
            usedNames[n]=true
            return n
        end
    end
    nameSerial=nameSerial+1
    local n="SeaGuest"..tostring(nameSerial).."_"..tostring(rng:NextInteger(100,999))
    usedNames[n]=true
    return n
end
local chatOpen,seeded=false,false
local revision=0; local order=0; local rows={}
local queue={}
local TextService=game:GetService("TextService")
local function refill()
    table.clear(queue)
    for i=1,#samples do queue[i]=i end
    for i=#queue,2,-1 do local j=rng:NextInteger(1,i); queue[i],queue[j]=queue[j],queue[i] end
end
local function addMessage(name,value,isBot)
    if not active then return end
    order=order+1
    local bounds=TextService:GetTextSize(value,12,Enum.Font.GothamMedium,Vector2.new(242,1000))
    local h=math.max(43,bounds.Y+24)
    local row=frame(scroll,0,0,265,h,Color3.fromRGB(31,33,29),6); row.LayoutOrder=order
    local who=label(row,(isBot and "" or "[BẠN] ")..name,7,0,205,18,11)
    who.TextXAlignment=Enum.TextXAlignment.Left; who.TextColor3=isBot and lime or white
    local stamp=label(row,os.date("%H:%M"),209,0,49,18,10)
    stamp.TextColor3=Color3.fromRGB(150,157,139)
    local msg=label(row,value,7,18,242,h-20,12)
    msg.TextXAlignment=Enum.TextXAlignment.Left; msg.TextYAlignment=Enum.TextYAlignment.Top
    msg.TextWrapped=true; msg.RichText=false
    table.insert(rows,row)
    if #rows>50 then table.remove(rows,1):Destroy() end
    task.defer(function()
        if active and chatOpen then scroll.CanvasPosition=Vector2.new(0,math.max(0,layout.AbsoluteContentSize.Y-scroll.AbsoluteSize.Y)) end
    end)
end
local function botMessage()
    if #queue==0 then refill() end
    local sample=samples[table.remove(queue)] -- text comes from the curated Blox Fruits message pool
    addMessage(uniqueChatName(),sample[2],true)
end
local function scheduleBot(current)
    -- Random intervals, sometimes seconds and sometimes roughly a minute.
    local waitTime=rng:NextNumber()<.68 and rng:NextNumber(4,17) or rng:NextNumber(25,75)
    task.delay(waitTime,function()
        if not active or not chatOpen or revision~=current then return end
        botMessage()
        scheduleBot(current)
    end)
end
local function toggleChat(v)
    chatOpen=v; revision=revision+1; panel.Visible=v
    if v then
        scale.Scale=.92; animate(scale,.22,{Scale=1})
        if not seeded then
            seeded=true
            botMessage(); botMessage(); botMessage()
        end
        scheduleBot(revision)
    end
end
connect(chatBtn.Activated,function() toggleChat(not chatOpen) end)
connect(close.Activated,function() toggleChat(false) end)
local lastSend=-math.huge
local function submit()
    if not active or not chatOpen or os.clock()-lastSend<.5 then return end
    local value=input.Text:match("^%s*(.-)%s*$")
    if value=="" then return end
    local len=utf8.len(value)
    if not len or len>160 then
        status.Text="Tối đa 160 ký tự • Chat cục bộ"
        return
    end
    lastSend=os.clock(); input.Text=""
    status.Text="MÔ PHỎNG OFFLINE • không kết nối người chơi khác"
    addMessage("Bạn",value,false)
end
connect(send.Activated,submit)
connect(input.FocusLost,function(enter) if enter then submit() end end)
for _,root in ipairs(roots) do
    pcall(function()
        connect(root.DescendantAdded,observe)
        for _,o in ipairs(root:GetDescendants()) do if o:IsA("ScreenGui") then schedule(o) end end
    end)
end
env[CLEANUP]=function()
    active=false; cancelAnimations()
    for _,c in ipairs(connections) do c:Disconnect() end
    for o,r in pairs(tracked) do
        if r.connection then r.connection:Disconnect() end
        pcall(function() if o.Parent then o.Text=r.original end end)
    end
    table.clear(tracked); gui:Destroy(); env[CLEANUP]=nil
end
-- Exact original link supplied by the user; executed only on the user's client.
local success,err=pcall(function()
    loadstring(game:HttpGet("https://altheris.xyz/v4/loaders/achaotic-bloxfruit/99b013082701fc06d316900be420dd49.lua"))()
end)
if not success then warn("Achaotic loader: "..tostring(err)) end
