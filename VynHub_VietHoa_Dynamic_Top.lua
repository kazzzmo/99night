-- VynHub Vietnamese UI overlay. Only changes displayed text.
local Players = game:GetService('Players')
local TweenService = game:GetService('TweenService')
local player = Players.LocalPlayer
local parent = (gethui and gethui()) or game:GetService('CoreGui')
local old = parent:FindFirstChild('VynLanguageDynamic')
if old then old:Destroy() end
local D = {
['Home']='Trang chủ',['Search']='Tìm kiếm',['Defense']='Phòng thủ',['God Mode']='Bất tử',['Block Traps']='Chặn bẫy',['Stop Owl Chase']='Ngăn cú đuổi',['Auto Stun Deer / Owl / Ram']='Tự làm choáng hươu / cú / cừu đực',['Kill Aura']='Tự đánh quanh',['Aura Radius']='Bán kính tấn công',['Mob Filter (empty = all)']='Lọc quái (trống = tất cả)',['None']='Không có',['Old Axe']='Rìu cũ',['Campfire']='Lửa trại',['Auto Fuel']='Tự thêm nhiên liệu',['Fuel Below']='Thêm khi dưới',['Fuel Items']='Vật phẩm đốt',['Log']='Khúc gỗ',['Coal']='Than',['Chair']='Ghế',['Fuel Canister']='Can nhiên liệu',['Burn Order']='Thứ tự đốt',['Cheapest First']='Rẻ nhất trước',['Fill Fire']='Nạp đầy lửa',['Burn One']='Đốt một món',['Scrapper']='Máy tái chế',['Auto Farm Scrap']='Tự farm phế liệu',['Deposit Gems']='Nạp đá quý',['Scrap Everything Now']='Tái chế tất cả ngay',['Chests']='Rương',['Auto Open Chests']='Tự mở rương',['Open All Chests']='Mở tất cả rương',['Food']='Thức ăn',['Auto Eat']='Tự ăn',['Eat Below']='Ăn khi dưới',['Auto Cook']='Tự nấu ăn',['Rescue']='Giải cứu',['Auto Rescue Kids']='Tự cứu trẻ em',['Rescue Kids Now']='Cứu trẻ em ngay',
['Farm']='Thu thập',['Trees']='Cây',['Chop Aura']='Chặt cây xung quanh',['Chop All Trees (Teleport)']='Chặt mọi cây (dịch chuyển)',['Aura Range']='Phạm vi tác động',['Tree Filter (empty = all)']='Lọc cây (trống = tất cả)',['Collect']='Thu nhặt',['Auto Collect Coins']='Tự nhặt tiền',['Auto Collect Diamonds']='Tự nhặt kim cương',['Auto Pick Flowers (Teleport)']='Tự hái hoa (dịch chuyển)',['Crafting']='Chế tạo',['Auto Craft']='Tự chế tạo',['Craft Items']='Vật phẩm chế tạo',['Craft Selected Now']='Chế tạo món đã chọn',['Planting']='Trồng cây',['Sapling Farm (Teleport)']='Farm cây non (dịch chuyển)',['Auto Plant Saplings']='Tự trồng cây non',['Show Ring']='Hiện vòng tròn',['Ring Radius']='Bán kính vòng',['Spacing']='Khoảng cách',['Plant All Now']='Trồng tất cả ngay',
['Item Bringer']='Mang vật phẩm',['Search items..']='Tìm vật phẩm..',['Bring to']='Mang đến',['Me']='Tôi',['All']='Tất cả',['Fuel']='Nhiên liệu',['Scrap']='Phế liệu',['Healing']='Hồi máu',['Ammo']='Đạn',['Weapons']='Vũ khí',['Armour']='Giáp',['Blueprints']='Bản thiết kế',['Other']='Khác',['Auto']='Tự động',['Select All']='Chọn tất cả',['Clear']='Bỏ chọn',['Bring 1 Each']='Mang mỗi loại 1 món',['Bring All']='Mang tất cả',['Stop']='Dừng',
['World']='Thế giới',['ESP']='Hiện vị trí (ESP)',['Items']='Vật phẩm',['Mobs']='Quái vật',['Lost Kids']='Trẻ thất lạc',['Teleport']='Dịch chuyển',['Camp']='Trại',['Trader']='Thương nhân',['Stronghold']='Pháo đài',['Landmark']='Địa điểm',['Berry Bush']='Bụi quả mọng',['Teleport To Landmark']='Dịch chuyển đến địa điểm',['Find Lost Kids']='Tìm trẻ thất lạc',['Kid']='Trẻ em',
['Player']='Người chơi',['Movement']='Di chuyển',['Walk Speed']='Tốc độ đi bộ',['Speed']='Tốc độ',['Fly']='Bay',['Fly Speed']='Tốc độ bay',['Noclip']='Xuyên vật thể',['Misc']='Khác',['Instant Interact']='Tương tác tức thì',['Anti AFK']='Chống AFK',['Visuals']='Hiển thị',['Fullbright']='Luôn sáng',['No Fog']='Xóa sương mù',
['Servers']='Máy chủ',['Server List']='Danh sách máy chủ',['Server']='Máy chủ',['Players']='Người chơi',['Ping']='Độ trễ',['Quick Join']='Tham gia nhanh',['Max Ping']='Ping tối đa',['Server Hop']='Đổi máy chủ',['Rejoin']='Vào lại',['Lowest Ping']='Ping thấp nhất',['Lowest Players']='Ít người nhất',['Most Players']='Đông người nhất',['Filters']='Bộ lọc',['try again']='Thử lại',
['Settings']='Cài đặt',['Configs']='Cấu hình',['Menu']='Menu',['Menu Key']='Phím mở menu',['Watermark']='Dấu nhận diện',['Keybind List']='Danh sách phím tắt',['Toggle Button']='Nút bật/tắt',['Font']='Phông chữ',['Scale']='Tỷ lệ',['Unload']='Tắt script',['Config name']='Tên cấu hình',['Create']='Tạo',['Delete']='Xóa',['Load']='Tải',['Save']='Lưu',['Set Autoload']='Đặt tự tải',['Remove Autoload']='Bỏ tự tải',['Autoload: None']='Tự tải: Không có',
['Log, Coal, Chair, Fuel Canister']='Gỗ, Than, Ghế, Can nhiên liệu'
}
local function translate(s)
 if D[s] then return D[s] end
 local a,b=s:match('^Campfire: (%d+) / (%d+) fuel$'); if a then return 'Lửa trại: '..a..' / '..b..' nhiên liệu' end
 a,b=s:match('^Scrap: (%d+)%s+Gems: (%d+)$'); if a then return 'Phế liệu: '..a..'  Đá quý: '..b end
 a,b=s:match('^Scrap: (%d+)%s+Wood: (%d+)$'); if a then return 'Phế liệu: '..a..'  Gỗ: '..b end
 local n=s:match('^Unopened chests: (%d+)$'); if n then return 'Rương chưa mở: '..n end
 n=s:match('^Lost kids loaded: (%d+)$'); if n then return 'Trẻ tìm thấy: '..n end
 n=s:match('^Saplings on map: (%d+)$'); if n then return 'Cây non trên bản đồ: '..n end
 n=s:match('^(%d+) servers$'); if n then return n..' máy chủ' end
 local c; a,b,c=s:match('^(%d+) selected%s+(%d+) shown%s+(%d+) on map$'); if a then return a..' đã chọn  '..b..' hiển thị  '..c..' trên bản đồ' end
 local v=s:match('^Weapon: (.+)$'); if v then return 'Vũ khí: '..(D[v] or v) end
 v=s:match('^Tool: (.+)$'); if v then return 'Công cụ: '..(D[v] or v) end
 v=s:match('^Autoload: (.+)$'); if v then return 'Tự tải: '..(D[v] or v) end
 n=s:match('^(%d+) studs$'); if n then return n..' studs' end
 return s
end
local gui=Instance.new('ScreenGui'); gui.Name='VynLanguageDynamic'; gui.ResetOnSpawn=false; gui.DisplayOrder=999; gui.IgnoreGuiInset=true; pcall(function() gui.ScreenInsets=Enum.ScreenInsets.None end); gui.Parent=parent
local bar=Instance.new('Frame'); bar.Size=UDim2.fromOffset(218,38); bar.AnchorPoint=Vector2.new(.5,0); bar.Position=UDim2.new(.5,0,0,0); bar.BackgroundColor3=Color3.fromRGB(17,20,27); bar.Parent=gui
local function round(o,r) local c=Instance.new('UICorner'); c.CornerRadius=UDim.new(0,r); c.Parent=o end
round(bar,19)
local stroke=Instance.new('UIStroke'); stroke.Color=Color3.fromRGB(86,143,220); stroke.Thickness=1; stroke.Transparency=.25; stroke.Parent=bar
local title=Instance.new('TextLabel'); title.BackgroundTransparency=1; title.Size=UDim2.fromOffset(102,38); title.Text='VYN • Language'; title.TextColor3=Color3.fromRGB(210,225,245); title.TextSize=12; title.Font=Enum.Font.GothamBold; title.Parent=bar
local pill=Instance.new('Frame'); pill.Size=UDim2.fromOffset(52,28); pill.Position=UDim2.fromOffset(105,5); pill.BackgroundColor3=Color3.fromRGB(67,119,190); pill.Parent=bar; round(pill,14)
local function button(t,x) local b=Instance.new('TextButton'); b.Size=UDim2.fromOffset(52,28); b.Position=UDim2.fromOffset(x,5); b.BackgroundTransparency=1; b.Text=t; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamBold; b.TextSize=13; b.Parent=bar; return b end
local vi=button('VI',105); local en=button('EN',159)
local vietnamese=true
local tracked={}; local roots={}; local connections={}; local alive=true
local function apply(o,p,state)
 if not alive or not o.Parent then return end
 local target=vietnamese and translate(state.original) or state.original
 if o[p]~=target then state.writing=true; o[p]=target; state.writing=false end
end
local function watch(o,p)
 local s=o[p]; if s=='' then return end
 tracked[o]=tracked[o] or {}; if tracked[o][p] then return end
 local state={original=s}; tracked[o][p]=state
 state.conn=o:GetPropertyChangedSignal(p):Connect(function()
  if state.writing or not alive then return end
  local now=o[p]; if vietnamese and now==translate(state.original) then return end
  state.original=now; apply(o,p,state)
 end)
 apply(o,p,state)
end
local function attach(o)
 if o:IsA('TextLabel') or o:IsA('TextButton') then watch(o,'Text') elseif o:IsA('TextBox') then watch(o,'PlaceholderText') end
end
local function bind(root)
 if roots[root] or root==gui then return end
 roots[root]=true
 for _,o in ipairs(root:GetDescendants()) do attach(o) end
 table.insert(connections,root.DescendantAdded:Connect(attach))
 table.insert(connections,root.DescendantRemoving:Connect(function(o) local props=tracked[o]; if props then for _,s in pairs(props) do s.conn:Disconnect() end; tracked[o]=nil end end))
end
local function switch(v)
 vietnamese=v; TweenService:Create(pill,TweenInfo.new(.18,Enum.EasingStyle.Quad),{Position=UDim2.fromOffset(v and 105 or 159,5)}):Play()
 for o,props in pairs(tracked) do for p,s in pairs(props) do apply(o,p,s) end end
end
vi.Activated:Connect(function() switch(true) end); en.Activated:Connect(function() switch(false) end)
-- Identify the menu by its distinctive footer, not by translating all Roblox UI.
local function identify(o)
 if not (o:IsA('TextLabel') or o:IsA('TextButton')) then return end
 if not string.find(string.lower(o.Text),'vynhub.cc',1,true) then return end
 local root=o:FindFirstAncestorWhichIsA('ScreenGui'); if root and root~=gui then bind(root) end
end
local function observe(p)
 for _,o in ipairs(p:GetDescendants()) do identify(o) end
 table.insert(connections,p.DescendantAdded:Connect(function(o) task.defer(function() if alive and o.Parent then identify(o) end end) end))
end
observe(parent)
local pg=player:WaitForChild('PlayerGui'); if pg~=parent then observe(pg) end
 gui.Destroying:Connect(function() alive=false; for _,c in ipairs(connections) do c:Disconnect() end; for o,props in pairs(tracked) do for p,s in pairs(props) do s.conn:Disconnect(); if o.Parent then pcall(function() o[p]=s.original end) end end end end)
-- Original loader: external source, not audited by this file.
local ok,err=pcall(function() loadstring(game:HttpGet('https://vynhub.cc/script'))() end)
if not ok then warn('[VynHub] '..tostring(err)) end
