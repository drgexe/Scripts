local MM2_LATEST = "https://raw.githubusercontent.com/drgexe/Scripts/refs/heads/main/MM2.lua"
local MM2_BETA   = "https://raw.githubusercontent.com/drgexe/Scripts/refs/heads/main/MM2-Beta.lua"
local FAST_ROB   = "https://raw.githubusercontent.com/drgexe/Scripts/refs/heads/main/FastRob.lua"

local Games = {
    [66654135]    = "MM2",
    [10786819919] = FAST_ROB,
}

local PlaceOverrides = {
    [142823291]       = "MM2",
    [111106904841845] = FAST_ROB,
}

local function runScript(url)
    local ok, err = pcall(function()
        loadstring(game:HttpGet(url))()
    end)
    if not ok then
        warn("[DRG] Load failed:", err)
    end
end

local function showMM2Selector()
    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")
    local lp = Players.LocalPlayer

    local parentGui = nil
    if type(gethui) == "function" then
        local ok, hui = pcall(gethui)
        if ok and hui then parentGui = hui end
    end
    if not parentGui then
        local ok, cg = pcall(function() return game:GetService("CoreGui") end)
        if ok and cg then parentGui = cg end
    end
    if not parentGui and lp then
        parentGui = lp:WaitForChild("PlayerGui")
    end

    local old = parentGui:FindFirstChild("DRG_LoaderPrompt")
    if old then old:Destroy() end

    local sg = Instance.new("ScreenGui")
    sg.Name = "DRG_LoaderPrompt"
    sg.IgnoreGuiInset = true
    sg.ResetOnSpawn = false
    sg.DisplayOrder = 999
    sg.Parent = parentGui

    local card = Instance.new("Frame")
    card.Size = UDim2.fromOffset(356, 176)
    card.Position = UDim2.fromScale(0.5, 0.5)
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.BackgroundColor3 = Color3.fromRGB(12, 15, 12)
    card.BorderSizePixel = 0
    card.BackgroundTransparency = 1
    card.Parent = sg
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(33, 54, 33)
    stroke.Thickness = 1
    stroke.Transparency = 1
    stroke.Parent = card

    local dot = Instance.new("Frame")
    dot.Size = UDim2.fromOffset(8, 8)
    dot.Position = UDim2.fromOffset(18, 20)
    dot.BackgroundColor3 = Color3.fromRGB(124, 255, 43)
    dot.BorderSizePixel = 0
    dot.Parent = card
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.fromOffset(220, 20)
    title.Position = UDim2.fromOffset(34, 14)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 15
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextColor3 = Color3.fromRGB(242, 250, 240)
    title.Text = "DRG"
    title.Parent = card

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.fromOffset(220, 16)
    sub.Position = UDim2.fromOffset(34, 33)
    sub.BackgroundTransparency = 1
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 12
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.TextColor3 = Color3.fromRGB(124, 145, 122)
    sub.Text = "Murder Mystery 2"
    sub.Parent = card

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(26, 26)
    closeBtn.Position = UDim2.new(1, -38, 0, 14)
    closeBtn.BackgroundColor3 = Color3.fromRGB(20, 26, 20)
    closeBtn.BorderSizePixel = 0
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 13
    closeBtn.TextColor3 = Color3.fromRGB(150, 168, 148)
    closeBtn.Text = "X"
    closeBtn.AutoButtonColor = false
    closeBtn.Parent = card
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(1, -36, 0, 1)
    divider.Position = UDim2.fromOffset(18, 60)
    divider.BackgroundColor3 = Color3.fromRGB(26, 38, 26)
    divider.BorderSizePixel = 0
    divider.Parent = card

    local promptLbl = Instance.new("TextLabel")
    promptLbl.Size = UDim2.new(1, -36, 0, 20)
    promptLbl.Position = UDim2.fromOffset(18, 72)
    promptLbl.BackgroundTransparency = 1
    promptLbl.Font = Enum.Font.GothamMedium
    promptLbl.TextSize = 13
    promptLbl.TextXAlignment = Enum.TextXAlignment.Left
    promptLbl.TextColor3 = Color3.fromRGB(202, 218, 200)
    promptLbl.Text = "Which version do you want to execute?"
    promptLbl.Parent = card

    local function makeBtn(text, xOffset, isPrimary)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.fromOffset(154, 44)
        btn.Position = UDim2.fromOffset(xOffset, 110)
        btn.BorderSizePixel = 0
        btn.AutoButtonColor = false
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 14
        btn.Text = text
        btn.Parent = card
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

        if isPrimary then
            btn.BackgroundColor3 = Color3.fromRGB(124, 255, 43)
            btn.TextColor3 = Color3.fromRGB(10, 14, 10)
        else
            btn.BackgroundColor3 = Color3.fromRGB(20, 28, 20)
            btn.TextColor3 = Color3.fromRGB(226, 245, 224)
            local bs = Instance.new("UIStroke")
            bs.Color = Color3.fromRGB(36, 58, 36)
            bs.Thickness = 1
            bs.Parent = btn
        end

        local baseCol = btn.BackgroundColor3
        local hoverCol = isPrimary and Color3.fromRGB(145, 255, 75) or Color3.fromRGB(28, 40, 28)
        btn.MouseEnter:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.12), { BackgroundColor3 = hoverCol }):Play()
        end)
        btn.MouseLeave:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.12), { BackgroundColor3 = baseCol }):Play()
        end)
        return btn
    end

    local latestBtn = makeBtn("Latest", 18, true)
    local betaBtn   = makeBtn("Beta", 184, false)

    TweenService:Create(card, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0 }):Play()
    TweenService:Create(stroke, TweenInfo.new(0.18), { Transparency = 0 }):Play()

    local chosen = false
    local function pick(url)
        if chosen then return end
        chosen = true
        sg:Destroy()
        if url then
            task.spawn(runScript, url)
        end
    end

    latestBtn.MouseButton1Click:Connect(function() pick(MM2_LATEST) end)
    betaBtn.MouseButton1Click:Connect(function() pick(MM2_BETA) end)
    closeBtn.MouseButton1Click:Connect(function() pick(nil) end)
end

local target = Games[game.GameId] or PlaceOverrides[game.PlaceId]

if not target then
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "DRG",
        Text = "This game is not supported! (GameId: " .. tostring(game.GameId) .. ")",
        Duration = 5
    })
    return
end

if target == "MM2" then
    showMM2Selector()
else
    runScript(target)
end
