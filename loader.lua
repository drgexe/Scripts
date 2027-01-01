local Games = {
    [66654135]    = "https://raw.githubusercontent.com/drgexe/Scripts/refs/heads/main/MM2.lua",     -- Murder Mystery 2
    [10786819919] = "https://raw.githubusercontent.com/drgexe/Scripts/refs/heads/main/FastRob.lua", -- Fast Rob
}

local PlaceOverrides = {
    [142823291]       = "https://raw.githubusercontent.com/drgexe/Scripts/refs/heads/main/MM2.lua",
    [111106904841845] = "https://raw.githubusercontent.com/drgexe/Scripts/refs/heads/main/FastRob.lua",
}

local url = Games[game.GameId] or PlaceOverrides[game.PlaceId]

if not url then
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "DRG",
        Text = "This game is not supported! (GameId: " .. tostring(game.GameId) .. ")",
        Duration = 5
    })
    return
end

local ok, err = pcall(function()
    loadstring(game:HttpGet(url))()
end)

if not ok then
    warn("[DRG] Load failed:", err)
end
