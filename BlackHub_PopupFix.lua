-- UI-only fix: removes the named promotional popup in the current session.
-- Run on each new game session. Does not load BlackHub or change authentication.
local popupName = "BlackHub_TikTok_Popup"
local watched = {}
local function removePopup(obj)
    if obj.Name == popupName and obj:IsA("ScreenGui") then
        pcall(function() obj:Destroy() end)
    end
end
local function watch(root)
    if not root or watched[root] then return end
    local ok = pcall(function()
        root.ChildAdded:Connect(removePopup)
        for _, obj in ipairs(root:GetChildren()) do
            removePopup(obj)
        end
    end)
    if ok then watched[root] = true end
end
pcall(function() watch(game:GetService("CoreGui")) end)
pcall(function()
    if type(gethui) == "function" then watch(gethui()) end
end)
local players = game:GetService("Players")
local function watchPlayer(player)
    if not player then return end
    player.ChildAdded:Connect(function(obj)
        if obj:IsA("PlayerGui") then watch(obj) end
    end)
    watch(player:FindFirstChildOfClass("PlayerGui"))
end
if players.LocalPlayer then
    watchPlayer(players.LocalPlayer)
else
    players:GetPropertyChangedSignal("LocalPlayer"):Connect(function()
        watchPlayer(players.LocalPlayer)
    end)
    watchPlayer(players.LocalPlayer)
end
