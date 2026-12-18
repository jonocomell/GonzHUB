--[[
    GonzHUB — Multi Loader
    Author: GonzStur
]]

local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local pg     = player:WaitForChild("PlayerGui")

-- ==========================================
-- DAFTAR SCRIPT
-- ==========================================
local SCRIPTS = {
    {
        name = "Bait Friend For Animals",
        desc = "Throw • Equip • Upgrade • Sell",
        url  = "https://gist.githubusercontent.com/jonocomell/dec30103b9e1cad4379779ba2000f2be/raw/943b20ff943b980ac9a26657ac19884d68a3899c/BaitFriendForAnimals",
        tag  = "BFFA",
        placeId = 95331262345655
    },
    {
        name = "Eggs It 2",
        desc = "Fishing • Auto Catch • Train",
        url  = "https://gist.githubusercontent.com/jonocomell/60cde02b6db028c8fa0634cbb6993b3f/raw/9dd0751723fd58f37718a9a883b47b8652ad9e2f/EggsIt2",
        tag  = "ET2",
        placeId = 76083588546574
    },
    {
        name = "Flush For Animals",
        desc = "Throw • Train • Auto Sell",
        url  = "https://gist.githubusercontent.com/jonocomell/10e9538527afdcb6bd43225797daedd1/raw/78bc04a13cd4152875b89c49d623097a4043156c/FlushForAnimal",
        tag  = "FFA",
        placeId = 99624483903243
    },
    {
        name = "Climb The Leaderboard",
        desc = "Tap • Rebirth • Upgrade • Quest",
        url  = "https://gist.githubusercontent.com/jonocomell/0680c88d85f84593728e4dac09b2af87/raw/b3631a298bbd7285d95b172420e4e11098b4a6c6/ClimbTheLeaderboard",
        tag  = "CTLB",
        placeId = 76208781432953
    },
    {
        name = "Throw Bait For Fish",
        desc = "Throw • Bait • Fish",
        url  = "https://gist.githubusercontent.com/jonocomell/3857101b680f536245d0c715d800e5c1/raw/e1c1d7069fed829ea7526172dd3649d3ff9b2650/ThrowBaitForFish!",
        tag  = "TBFF",
        placeId = 95115821342337
    }
}

-- ==========================================
-- COLOR PALETTE
-- ==========================================
local COLORS = {
    bgVoid      = Color3.fromRGB(8, 4, 6),
    bgDark      = Color3.fromRGB(14, 8, 11),
    bgPanel     = Color3.fromRGB(22, 12, 16),
    bgCard      = Color3.fromRGB(26, 13, 19),
    bgCardHover = Color3.fromRGB(42, 18, 26),
    border      = Color3.fromRGB(80, 22, 32),
    crimson     = Color3.fromRGB(225, 32, 52),
    crimsonDim  = Color3.fromRGB(160, 35, 45),
    neonPink    = Color3.fromRGB(255, 45, 125),
    neonCyan    = Color3.fromRGB(0, 240, 255),
    green       = Color3.fromRGB(100, 235, 135),
    textLight   = Color3.fromRGB(245, 235, 240),
    textMuted   = Color3.fromRGB(155, 118, 128),
}

local WINDOW_W, WINDOW_H = 460, 340
local FLOAT_SIZE         = 52

-- ==========================================
-- ACCESS DENIED UI (NO OUTER GLOW, CLEAN BORDER, GH BADGE)
-- ==========================================
local function showAccessDenied(titleText, descText, duration)
    titleText = titleText or "ACCESS DENIED"
    descText  = descText  or "This script is restricted to specific games only!"
    duration  = duration  or 3.5

    local parentGui = player:WaitForChild("PlayerGui")
    local okCore, coreGui = pcall(function() return game:GetService("CoreGui") end)
    if okCore and coreGui then parentGui = coreGui end

    local old = parentGui:FindFirstChild("GonzHUB_Lock")
    if old then old:Destroy() end

    local lockGui = Instance.new("ScreenGui")
    lockGui.Name           = "GonzHUB_Lock"
    lockGui.IgnoreGuiInset = true
    lockGui.DisplayOrder   = 2147483647
    lockGui.Parent         = parentGui

    local overlay = Instance.new("Frame")
    overlay.Size                   = UDim2.new(1, 0, 1, 0)
    overlay.BackgroundColor3       = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = 1
    overlay.BorderSizePixel        = 0
    overlay.Parent                 = lockGui

    local mainFrame = Instance.new("Frame")
    mainFrame.Size                   = UDim2.new(0, 400, 0, 152)
    mainFrame.Position               = UDim2.new(0.5, -200, 0.5, -40)
    mainFrame.AnchorPoint            = Vector2.new(0, 0)
    mainFrame.BackgroundColor3       = Color3.fromRGB(20, 10, 15)
    mainFrame.BackgroundTransparency = 1
    mainFrame.BorderSizePixel        = 0
    mainFrame.ClipsDescendants       = false
    mainFrame.Parent                 = overlay
    Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

    local frameGrad = Instance.new("UIGradient")
    frameGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 12, 20)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 10, 15)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 6, 10)),
    })
    frameGrad.Rotation = 90
    frameGrad.Parent   = mainFrame

    -- Border tipis (menggantikan glow merah melebar)
    local stroke = Instance.new("UIStroke")
    stroke.Color           = Color3.fromRGB(180, 40, 50)
    stroke.Thickness       = 1.5
    stroke.Transparency    = 1
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent          = mainFrame

    -- GH badge
    local logoBadge = Instance.new("Frame")
    logoBadge.Size                   = UDim2.new(0, 54, 0, 54)
    logoBadge.Position               = UDim2.new(0, 18, 0, 34)
    logoBadge.BackgroundColor3       = Color3.fromRGB(32, 32, 40)
    logoBadge.BackgroundTransparency = 1
    logoBadge.BorderSizePixel        = 0
    logoBadge.ZIndex                 = 2
    logoBadge.Parent                 = mainFrame
    Instance.new("UICorner", logoBadge).CornerRadius = UDim.new(0, 12)

    local badgeGrad = Instance.new("UIGradient")
    badgeGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(58, 58, 70)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34, 34, 42)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 26)),
    })
    badgeGrad.Rotation = 90
    badgeGrad.Parent   = logoBadge

    local logoStroke = Instance.new("UIStroke")
    logoStroke.Color        = Color3.fromRGB(92, 92, 108)
    logoStroke.Thickness    = 1
    logoStroke.Transparency = 1
    logoStroke.Parent       = logoBadge

    local innerHighlight = Instance.new("Frame")
    innerHighlight.Size                   = UDim2.new(1, -8, 0, 1)
    innerHighlight.Position               = UDim2.new(0, 4, 0, 3)
    innerHighlight.BackgroundColor3       = Color3.fromRGB(120, 120, 140)
    innerHighlight.BackgroundTransparency = 1
    innerHighlight.BorderSizePixel        = 0
    innerHighlight.ZIndex                 = 3
    innerHighlight.Parent                 = logoBadge
    Instance.new("UICorner", innerHighlight).CornerRadius = UDim.new(1, 0)

    local logoShadow = Instance.new("TextLabel")
    logoShadow.Size                   = UDim2.new(1, 0, 1, 0)
    logoShadow.Position               = UDim2.new(0, 1, 0, 2)
    logoShadow.BackgroundTransparency = 1
    logoShadow.RichText               = true
    logoShadow.Text                   = "<font color='#000000'>G</font><font color='#000000'>H</font>"
    logoShadow.TextTransparency       = 1
    logoShadow.Font                   = Enum.Font.GothamBlack
    logoShadow.TextSize               = 26
    logoShadow.ZIndex                 = 3
    logoShadow.Parent                 = logoBadge

    local logoText = Instance.new("TextLabel")
    logoText.Size                   = UDim2.new(1, 0, 1, 0)
    logoText.BackgroundTransparency = 1
    logoText.RichText               = true
    logoText.Text                   = "<font color='#FFFFFF'>G</font><font color='#FF1E32'>H</font>"
    logoText.TextColor3             = Color3.fromRGB(255, 255, 255)
    logoText.TextTransparency       = 1
    logoText.Font                   = Enum.Font.GothamBlack
    logoText.TextSize               = 26
    logoText.ZIndex                 = 4
    logoText.Parent                 = logoBadge

    local title = Instance.new("TextLabel")
    title.Size                   = UDim2.new(1, -96, 0, 30)
    title.Position               = UDim2.new(0, 86, 0, 30)
    title.BackgroundTransparency = 1
    title.Text                   = titleText
    title.TextColor3             = Color3.fromRGB(255, 100, 100)
    title.TextTransparency       = 1
    title.Font                   = Enum.Font.FredokaOne
    title.TextSize               = 22
    title.TextXAlignment         = Enum.TextXAlignment.Left
    title.ZIndex                 = 2
    title.Parent                 = mainFrame

    local desc = Instance.new("TextLabel")
    desc.Size                   = UDim2.new(1, -100, 0, 36)
    desc.Position               = UDim2.new(0, 86, 0, 62)
    desc.BackgroundTransparency = 1
    desc.Text                   = descText
    desc.TextColor3             = Color3.fromRGB(200, 200, 200)
    desc.TextTransparency       = 1
    desc.Font                   = Enum.Font.GothamMedium
    desc.TextSize               = 13
    desc.TextXAlignment         = Enum.TextXAlignment.Left
    desc.TextWrapped            = true
    desc.ZIndex                 = 2
    desc.Parent                 = mainFrame

    local progressBg = Instance.new("Frame")
    progressBg.Size                   = UDim2.new(1, -40, 0, 5)
    progressBg.Position               = UDim2.new(0, 20, 1, -30)
    progressBg.BackgroundColor3       = Color3.fromRGB(45, 15, 20)
    progressBg.BackgroundTransparency = 1
    progressBg.BorderSizePixel        = 0
    progressBg.ZIndex                 = 2
    progressBg.Parent                 = mainFrame
    Instance.new("UICorner", progressBg).CornerRadius = UDim.new(1, 0)

    local progressBgStroke = Instance.new("UIStroke")
    progressBgStroke.Color        = Color3.fromRGB(90, 30, 40)
    progressBgStroke.Thickness    = 1
    progressBgStroke.Transparency = 1
    progressBgStroke.Parent       = progressBg

    local progressFill = Instance.new("Frame")
    progressFill.Size             = UDim2.new(1, 0, 1, 0)
    progressFill.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    progressFill.BorderSizePixel  = 0
    progressFill.ZIndex           = 3
    progressFill.ClipsDescendants = false
    progressFill.Parent           = progressBg
    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)

    local fillGrad = Instance.new("UIGradient")
    fillGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 30, 50)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 80, 130)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 50, 70)),
    })
    fillGrad.Parent = progressFill

    local glowHead = Instance.new("Frame")
    glowHead.Size             = UDim2.new(0, 10, 0, 10)
    glowHead.Position         = UDim2.new(1, -5, 0.5, -5)
    glowHead.BackgroundColor3 = Color3.fromRGB(255, 200, 220)
    glowHead.BorderSizePixel  = 0
    glowHead.ZIndex           = 4
    glowHead.Parent           = progressFill
    Instance.new("UICorner", glowHead).CornerRadius = UDim.new(1, 0)

    local footer = Instance.new("TextLabel")
    footer.Size                   = UDim2.new(1, -40, 0, 12)
    footer.Position               = UDim2.new(0, 20, 1, -16)
    footer.BackgroundTransparency = 1
    footer.Text                   = "GonzHUB"
    footer.TextColor3             = Color3.fromRGB(120, 100, 110)
    footer.TextTransparency       = 1
    footer.Font                   = Enum.Font.Code
    footer.TextSize               = 10
    footer.TextXAlignment         = Enum.TextXAlignment.Left
    footer.ZIndex                 = 2
    footer.Parent                 = mainFrame

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size                   = UDim2.new(0, 22, 0, 22)
    closeBtn.Position               = UDim2.new(1, -30, 0, 8)
    closeBtn.BackgroundColor3       = Color3.fromRGB(40, 15, 20)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Text                   = "×"
    closeBtn.TextColor3             = Color3.fromRGB(180, 100, 110)
    closeBtn.TextTransparency       = 1
    closeBtn.Font                   = Enum.Font.GothamBold
    closeBtn.TextSize               = 16
    closeBtn.BorderSizePixel        = 0
    closeBtn.ZIndex                 = 10
    closeBtn.Parent                 = mainFrame
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

    local particles = Instance.new("Frame")
    particles.Size                   = UDim2.new(1, 0, 1, 0)
    particles.BackgroundTransparency = 1
    particles.ZIndex                 = 5
    particles.ClipsDescendants       = false
    particles.Parent                 = mainFrame

    local running = true

    local function spawnSparks()
        if not running then return end
        for i = 1, 10 do
            if not running then break end
            local spark = Instance.new("Frame")
            spark.Size             = UDim2.new(0, math.random(8, 16), 0, 1)
            spark.BackgroundColor3 = Color3.fromRGB(255, math.random(120, 220), math.random(120, 200))
            spark.BorderSizePixel  = 0
            spark.ZIndex           = 6
            spark.AnchorPoint      = Vector2.new(0.5, 0.5)

            local side = math.random(1, 4)
            local startPos, endPos, angle
            if side == 1 then
                startPos = UDim2.new(math.random(), 0, 0, -5)
                endPos   = UDim2.new(math.random(), 0, -0.15, 0)
                angle    = math.random(-40, 40)
            elseif side == 2 then
                startPos = UDim2.new(math.random(), 0, 1, 5)
                endPos   = UDim2.new(math.random(), 0, 1.15, 0)
                angle    = math.random(140, 220)
            elseif side == 3 then
                startPos = UDim2.new(0, -5, math.random(), 0)
                endPos   = UDim2.new(-0.08, 0, math.random(), 0)
                angle    = math.random(50, 130)
            else
                startPos = UDim2.new(1, 5, math.random(), 0)
                endPos   = UDim2.new(1.08, 0, math.random(), 0)
                angle    = math.random(-130, -50)
            end

            spark.Position = startPos
            spark.Rotation = angle
            spark.Parent   = particles
            Instance.new("UICorner", spark).CornerRadius = UDim.new(1, 0)

            TweenService:Create(spark, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = endPos,
                BackgroundTransparency = 1,
                Size = UDim2.new(0, 30, 0, 1)
            }):Play()
            task.delay(0.8, function() spark:Destroy() end)
        end
        task.delay(0.4, function() if running then spawnSparks() end end)
    end

    local function spawnRing()
        if not running then return end
        local ring = Instance.new("Frame")
        ring.Size                   = UDim2.new(1, 0, 1, 0)
        ring.Position               = UDim2.new(0.5, 0, 0.5, 0)
        ring.AnchorPoint            = Vector2.new(0.5, 0.5)
        ring.BackgroundTransparency = 1
        ring.ZIndex                 = 4
        ring.Parent                 = particles
        Instance.new("UICorner", ring).CornerRadius = UDim.new(0, 14)

        local ringStroke = Instance.new("UIStroke")
        ringStroke.Color        = Color3.fromRGB(255, 50, 80)
        ringStroke.Thickness    = 1.5
        ringStroke.Transparency = 0.3
        ringStroke.Parent       = ring

        TweenService:Create(ring, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(1.35, 0, 1.6, 0)
        }):Play()
        TweenService:Create(ringStroke, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1,
            Thickness = 0.5
        }):Play()
        task.delay(1.5, function() ring:Destroy() end)
        task.delay(0.9, function() if running then spawnRing() end end)
    end

    local function spawnEmber()
        if not running then return end
        local ember = Instance.new("Frame")
        local s = math.random(2, 4)
        ember.Size                   = UDim2.new(0, s, 0, s)
        ember.BackgroundColor3       = Color3.fromRGB(255, math.random(120, 200), 100)
        ember.BorderSizePixel        = 0
        ember.ZIndex                 = 7
        ember.AnchorPoint            = Vector2.new(0.5, 0.5)
        ember.Position               = UDim2.new(math.random(), 0, 1, math.random(0, 10))
        ember.Parent                 = particles
        Instance.new("UICorner", ember).CornerRadius = UDim.new(1, 0)

        TweenService:Create(ember, TweenInfo.new(math.random(1.2, 1.8), Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Position = UDim2.new(ember.Position.X.Scale + math.random(-10, 10)/100, 0, -0.15, 0),
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 0, 0, 0)
        }):Play()
        task.delay(2, function() ember:Destroy() end)
        task.delay(0.25, function() if running then spawnEmber() end end)
    end

    TweenService:Create(overlay, TweenInfo.new(0.35, Enum.EasingStyle.Quad), { BackgroundTransparency = 0.45 }):Play()

    task.spawn(function()
        local flash = Instance.new("Frame")
        flash.Size                   = UDim2.new(1, 0, 1, 0)
        flash.BackgroundColor3       = Color3.fromRGB(255, 40, 60)
        flash.BackgroundTransparency = 0.85
        flash.BorderSizePixel        = 0
        flash.ZIndex                 = 1
        flash.Parent                 = lockGui
        TweenService:Create(flash, TweenInfo.new(0.25, Enum.EasingStyle.Quad), { BackgroundTransparency = 1 }):Play()
        task.delay(0.3, function() flash:Destroy() end)
    end)

    TweenService:Create(mainFrame, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, -200, 0.5, -76),
        BackgroundTransparency = 0.1
    }):Play()

    TweenService:Create(stroke, TweenInfo.new(0.45), { Transparency = 0.3 }):Play()

    TweenService:Create(logoBadge, TweenInfo.new(0.35), { BackgroundTransparency = 0.05 }):Play()
    TweenService:Create(logoStroke, TweenInfo.new(0.35), { Transparency = 0.1 }):Play()
    TweenService:Create(innerHighlight, TweenInfo.new(0.35), { BackgroundTransparency = 0.6 }):Play()

    task.delay(0.15, function()
        if not logoText or not logoText.Parent then return end
        TweenService:Create(logoText, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
        TweenService:Create(logoShadow, TweenInfo.new(0.3), { TextTransparency = 0.5 }):Play()
        TweenService:Create(closeBtn, TweenInfo.new(0.3), { BackgroundTransparency = 0.3, TextTransparency = 0.2 }):Play()
    end)

    task.delay(0.2, function()
        if not title or not title.Parent then return end
        TweenService:Create(title, TweenInfo.new(0.35), { TextTransparency = 0 }):Play()
    end)
    task.delay(0.3, function()
        if not desc or not desc.Parent then return end
        TweenService:Create(desc, TweenInfo.new(0.35), { TextTransparency = 0 }):Play()
    end)
    task.delay(0.4, function()
        if not progressBg or not progressBg.Parent then return end
        TweenService:Create(progressBg, TweenInfo.new(0.3), { BackgroundTransparency = 0.1 }):Play()
        TweenService:Create(progressBgStroke, TweenInfo.new(0.3), { Transparency = 0.4 }):Play()
        TweenService:Create(footer, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
    end)

    task.delay(0.2, function()
        task.spawn(spawnSparks)
        task.spawn(spawnRing)
        task.spawn(spawnEmber)
    end)

    task.delay(0.5, function()
        if not progressFill or not progressFill.Parent then return end
        TweenService:Create(progressFill, TweenInfo.new(duration - 0.5, Enum.EasingStyle.Linear), {
            Size = UDim2.new(0, 0, 1, 0)
        }):Play()
    end)

    local finished = false
    local function finishNow()
        if finished then return end
        finished = true
        running = false
        lockGui:Destroy()
    end

    closeBtn.MouseButton1Click:Connect(finishNow)

    task.wait(duration)
    finishNow()
end

-- ==========================================
-- CLEAN OLD UI
-- ==========================================
local old = pg:FindFirstChild("GonzMultiLoader")
if old then old:Destroy() end

-- ==========================================
-- SCREEN GUI
-- ==========================================
local gui = Instance.new("ScreenGui")
gui.Name           = "GonzMultiLoader"
gui.ResetOnSpawn   = false
gui.IgnoreGuiInset = true
gui.DisplayOrder   = 100
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent         = pg

-- ==========================================
-- FULL SCREEN INPUT BLOCKER
-- ==========================================
local inputBlocker = Instance.new("TextButton")
inputBlocker.Name             = "InputBlocker"
inputBlocker.Size             = UDim2.new(1, 0, 1, 0)
inputBlocker.BackgroundTransparency = 1
inputBlocker.Text             = ""
inputBlocker.AutoButtonColor  = false
inputBlocker.Active           = false
inputBlocker.Visible          = false
inputBlocker.ZIndex           = 999
inputBlocker.Modal            = true
inputBlocker.Parent           = gui

local function blockInput(v)
    inputBlocker.Visible = v
    inputBlocker.Active  = v
end

-- ==========================================
-- MAIN WINDOW (460 x 340)
-- ==========================================
local root = Instance.new("Frame")
root.Name             = "Window"
root.Size             = UDim2.fromOffset(WINDOW_W, WINDOW_H)
root.Position         = UDim2.new(0.5, -WINDOW_W/2, 0.5, -WINDOW_H/2)
root.BackgroundColor3 = COLORS.bgDark
root.BorderSizePixel  = 0
root.Active           = true
root.ClipsDescendants = false
root.Visible          = true
root.ZIndex           = 5
root.Parent           = gui
Instance.new("UICorner", root).CornerRadius = UDim.new(0, 10)

local dropShadow = Instance.new("ImageLabel")
dropShadow.Name                = "DropShadow"
dropShadow.Size                = UDim2.new(1, 24, 1, 24)
dropShadow.Position            = UDim2.new(0, -12, 0, -12)
dropShadow.BackgroundTransparency = 1
dropShadow.Image               = "rbxassetid://5028857472"
dropShadow.ImageColor3         = Color3.fromRGB(0, 0, 0)
dropShadow.ImageTransparency   = 0.45
dropShadow.ScaleType           = Enum.ScaleType.Slice
dropShadow.SliceCenter         = Rect.new(24, 24, 276, 276)
dropShadow.ZIndex              = 4
dropShadow.Parent              = root

local outerStroke = Instance.new("UIStroke")
outerStroke.Color           = COLORS.crimsonDim
outerStroke.Thickness       = 1
outerStroke.Transparency    = 0.25
outerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
outerStroke.Parent          = root

local outerGrad = Instance.new("UIGradient")
outerGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, COLORS.crimson),
    ColorSequenceKeypoint.new(0.5, COLORS.neonPink),
    ColorSequenceKeypoint.new(1, COLORS.crimson),
})
outerGrad.Parent = outerStroke

local topHighlight = Instance.new("Frame")
topHighlight.Size                   = UDim2.new(1, -12, 0, 1)
topHighlight.Position               = UDim2.new(0, 6, 0, 0)
topHighlight.BackgroundColor3       = Color3.fromRGB(255, 120, 140)
topHighlight.BackgroundTransparency = 0.75
topHighlight.BorderSizePixel        = 0
topHighlight.ZIndex                 = 6
topHighlight.Parent                 = root

-- ==========================================
-- RUNNING NEON
-- ==========================================
local function makeRunningNeon(parent, yPos)
    local container = Instance.new("Frame")
    container.Size                   = UDim2.new(1, -16, 0, 2)
    container.Position               = UDim2.new(0, 8, 0, yPos)
    container.BackgroundTransparency = 1
    container.ClipsDescendants       = true
    container.ZIndex                 = 8
    container.Parent                 = parent

    local base = Instance.new("Frame")
    base.Size                   = UDim2.new(1, 0, 1, 0)
    base.BackgroundColor3       = COLORS.crimson
    base.BackgroundTransparency = 0.88
    base.BorderSizePixel        = 0
    base.Parent                 = container
    Instance.new("UICorner", base).CornerRadius = UDim.new(1, 0)

    local glow = Instance.new("Frame")
    glow.Size             = UDim2.new(0, 60, 1, 0)
    glow.Position         = UDim2.new(0, -60, 0, 0)
    glow.BackgroundColor3 = COLORS.neonPink
    glow.BorderSizePixel  = 0
    glow.Parent           = container
    Instance.new("UICorner", glow).CornerRadius = UDim.new(1, 0)

    local glowGrad = Instance.new("UIGradient")
    glowGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 1),
    })
    glowGrad.Parent = glow

    local glowCore = Instance.new("Frame")
    glowCore.Size             = UDim2.new(0, 14, 1, 0)
    glowCore.Position         = UDim2.new(0, 23, 0, 0)
    glowCore.BackgroundColor3 = COLORS.neonCyan
    glowCore.BorderSizePixel  = 0
    glowCore.Parent           = glow
    Instance.new("UICorner", glowCore).CornerRadius = UDim.new(1, 0)

    task.spawn(function()
        while container.Parent do
            glow.Position = UDim2.new(0, -60, 0, 0)
            local t = TweenService:Create(glow, TweenInfo.new(1.7, Enum.EasingStyle.Linear), { Position = UDim2.new(1, 0, 0, 0) })
            t:Play()
            t.Completed:Wait()
            if not container.Parent then break end
            task.wait(0.08)
        end
    end)
end

makeRunningNeon(root, 0)
makeRunningNeon(root, -2)

-- ==========================================
-- HEADER
-- ==========================================
local header = Instance.new("Frame")
header.Name                   = "MainContent"
header.Size                   = UDim2.new(1, 0, 0, 48)
header.Position               = UDim2.new(0, 0, 0, 8)
header.BackgroundTransparency = 1
header.ZIndex                 = 9
header.Parent                 = root

local iconBox = Instance.new("Frame")
iconBox.Size             = UDim2.new(0, 34, 0, 34)
iconBox.Position         = UDim2.new(0, 14, 0, 7)
iconBox.BackgroundColor3 = COLORS.bgPanel
iconBox.BorderSizePixel  = 0
iconBox.ZIndex           = 10
iconBox.Parent           = header
Instance.new("UICorner", iconBox).CornerRadius = UDim.new(0, 8)

local iconStroke = Instance.new("UIStroke")
iconStroke.Color           = COLORS.crimson
iconStroke.Thickness       = 1
iconStroke.Transparency    = 0.15
iconStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
iconStroke.Parent          = iconBox

local ghInBox = Instance.new("TextLabel")
ghInBox.Size                   = UDim2.new(1, 0, 1, 0)
ghInBox.BackgroundTransparency = 1
ghInBox.RichText               = true
ghInBox.Text                   = "<font color='#FFFFFF'>G</font><font color='#E12034'>H</font>"
ghInBox.Font                   = Enum.Font.GothamBlack
ghInBox.TextSize               = 18
ghInBox.TextXAlignment         = Enum.TextXAlignment.Center
ghInBox.TextYAlignment         = Enum.TextYAlignment.Center
ghInBox.TextColor3             = COLORS.textLight
ghInBox.ZIndex                 = 11
ghInBox.Parent                 = iconBox

local title = Instance.new("TextLabel")
title.Size                   = UDim2.new(0, 240, 0, 20)
title.Position               = UDim2.new(0, 56, 0, 6)
title.BackgroundTransparency = 1
title.RichText               = true
title.Text                   = "<font color='#FF2038'>GONZ</font><font color='#FFFFFF'>HUB</font> <font color='#FF6B8A'>LOADER</font>"
title.Font                   = Enum.Font.GothamBlack
title.TextSize               = 16
title.TextXAlignment         = Enum.TextXAlignment.Left
title.TextColor3             = COLORS.textLight
title.ZIndex                 = 10
title.Parent                 = header

local subWrap = Instance.new("Frame")
subWrap.Size                   = UDim2.new(0, 240, 0, 14)
subWrap.Position               = UDim2.new(0, 57, 0, 28)
subWrap.BackgroundTransparency = 1
subWrap.ZIndex                 = 10
subWrap.Parent                 = header

local dot = Instance.new("Frame")
dot.Size             = UDim2.new(0, 5, 0, 5)
dot.Position         = UDim2.new(0, 0, 0.5, -2.5)
dot.BackgroundColor3 = COLORS.green
dot.BorderSizePixel  = 0
dot.ZIndex           = 11
dot.Parent           = subWrap
Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

task.spawn(function()
    while dot.Parent do
        TweenService:Create(dot, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            BackgroundTransparency = 0.5
        }):Play()
        task.wait(1.4)
    end
end)

local subTitle = Instance.new("TextLabel")
subTitle.Size                   = UDim2.new(0, 220, 0, 14)
subTitle.Position               = UDim2.new(0, 12, 0, 0)
subTitle.BackgroundTransparency = 1
subTitle.Text                   = "BETA • " .. #SCRIPTS .. " scripts"
subTitle.TextColor3             = COLORS.textMuted
subTitle.Font                   = Enum.Font.Gotham
subTitle.TextSize               = 10
subTitle.TextXAlignment         = Enum.TextXAlignment.Left
subTitle.ZIndex                 = 10
subTitle.Parent                 = subWrap

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size                = UDim2.new(0, 24, 0, 24)
minimizeBtn.Position            = UDim2.new(1, -36, 0, 12)
minimizeBtn.BackgroundColor3    = COLORS.bgPanel
minimizeBtn.BorderSizePixel     = 0
minimizeBtn.Text                = "—"
minimizeBtn.TextColor3          = COLORS.textMuted
minimizeBtn.Font                = Enum.Font.GothamBold
minimizeBtn.TextSize            = 14
minimizeBtn.AutoButtonColor     = false
minimizeBtn.ZIndex              = 11
minimizeBtn.Parent              = header
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 5)

local minStroke = Instance.new("UIStroke")
minStroke.Color        = COLORS.border
minStroke.Thickness    = 1
minStroke.Transparency = 0.4
minStroke.Parent       = minimizeBtn

minimizeBtn.MouseEnter:Connect(function()
    TweenService:Create(minStroke, TweenInfo.new(0.1), { Color = COLORS.crimson, Transparency = 0 }):Play()
    TweenService:Create(minimizeBtn, TweenInfo.new(0.1), { TextColor3 = COLORS.textLight }):Play()
end)
minimizeBtn.MouseLeave:Connect(function()
    TweenService:Create(minStroke, TweenInfo.new(0.1), { Color = COLORS.border, Transparency = 0.4 }):Play()
    TweenService:Create(minimizeBtn, TweenInfo.new(0.1), { TextColor3 = COLORS.textMuted }):Play()
end)

-- ==========================================
-- DIVIDER
-- ==========================================
local divider = Instance.new("Frame")
divider.Name                   = "MainContent"
divider.Size                   = UDim2.new(1, -24, 0, 1)
divider.Position               = UDim2.new(0, 12, 0, 60)
divider.BackgroundColor3       = COLORS.border
divider.BackgroundTransparency = 0.3
divider.BorderSizePixel        = 0
divider.ZIndex                 = 9
divider.Parent                 = root

-- ==========================================
-- SCRIPT LIST (SCROLLING)
-- ==========================================
local listFrame = Instance.new("ScrollingFrame")
listFrame.Name                   = "MainContent"
listFrame.Size                   = UDim2.new(1, -24, 1, -100)
listFrame.Position               = UDim2.new(0, 12, 0, 68)
listFrame.BackgroundTransparency = 1
listFrame.BorderSizePixel        = 0
listFrame.ScrollBarThickness     = 4
listFrame.ScrollBarImageColor3   = COLORS.crimson
listFrame.ScrollBarImageTransparency = 0.15
listFrame.CanvasSize             = UDim2.new(0, 0, 0, 0)
listFrame.ScrollingDirection     = Enum.ScrollingDirection.Y
listFrame.ElasticBehavior        = Enum.ElasticBehavior.WhenScrollable
listFrame.ZIndex                 = 9
listFrame.Active                 = true
listFrame.ClipsDescendants       = true
listFrame.Parent                 = root

local listLayout = Instance.new("UIListLayout")
listLayout.Padding   = UDim.new(0, 8)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent    = listFrame

local listPad = Instance.new("UIPadding")
listPad.PaddingRight  = UDim.new(0, 6)
listPad.PaddingBottom = UDim.new(0, 8)
listPad.Parent        = listFrame

-- ==========================================
-- STATUS BAR
-- ==========================================
local statusWrap = Instance.new("Frame")
statusWrap.Name                   = "MainContent"
statusWrap.Size                   = UDim2.new(1, -24, 0, 18)
statusWrap.Position               = UDim2.new(0, 12, 1, -26)
statusWrap.BackgroundTransparency = 1
statusWrap.ZIndex                 = 9
statusWrap.Parent                 = root

local statusDot = Instance.new("Frame")
statusDot.Size             = UDim2.new(0, 5, 0, 5)
statusDot.Position         = UDim2.new(0, 0, 0.5, -2.5)
statusDot.BackgroundColor3 = COLORS.crimson
statusDot.BorderSizePixel  = 0
statusDot.ZIndex           = 10
statusDot.Parent           = statusWrap
Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)

local status = Instance.new("TextLabel")
status.Size                   = UDim2.new(1, -16, 0, 14)
status.Position               = UDim2.new(0, 12, 0, 2)
status.BackgroundTransparency = 1
status.Text                   = "Ready."
status.TextColor3             = COLORS.textMuted
status.Font                   = Enum.Font.Gotham
status.TextSize               = 10
status.TextXAlignment         = Enum.TextXAlignment.Left
status.Parent                 = statusWrap

local versionLabel = Instance.new("TextLabel")
versionLabel.Name                   = "MainContent"
versionLabel.Size                   = UDim2.new(0, 110, 0, 14)
versionLabel.Position               = UDim2.new(1, -122, 1, -24)
versionLabel.BackgroundTransparency = 1
versionLabel.Text                   = "v1.0 BETA • GONZ"
versionLabel.TextColor3             = COLORS.textMuted
versionLabel.Font                   = Enum.Font.Code
versionLabel.TextSize               = 9
versionLabel.TextXAlignment         = Enum.TextXAlignment.Right
versionLabel.Parent                 = root

-- ==========================================
-- LOADING OVERLAY
-- ==========================================
local loadingOverlay = Instance.new("Frame")
loadingOverlay.Size                   = UDim2.new(1, 0, 1, 0)
loadingOverlay.BackgroundColor3       = COLORS.bgDark
loadingOverlay.BackgroundTransparency = 0.02
loadingOverlay.BorderSizePixel        = 0
loadingOverlay.Visible                = false
loadingOverlay.ZIndex                 = 20
loadingOverlay.Parent                 = root
Instance.new("UICorner", loadingOverlay).CornerRadius = UDim.new(0, 10)

local ringHolder = Instance.new("Frame")
ringHolder.Size                   = UDim2.new(0, 60, 0, 60)
ringHolder.Position               = UDim2.new(0.5, -30, 0, 50)
ringHolder.BackgroundTransparency = 1
ringHolder.Parent                 = loadingOverlay

local ring = Instance.new("ImageLabel")
ring.Size                   = UDim2.new(1, 0, 1, 0)
ring.BackgroundTransparency = 1
ring.Image                  = "rbxassetid://5028857472"
ring.ImageColor3            = COLORS.crimson
ring.ImageTransparency      = 0.35
ring.Parent                 = ringHolder

local ring2 = Instance.new("ImageLabel")
ring2.Size                   = UDim2.new(0, 34, 0, 34)
ring2.Position               = UDim2.new(0.5, -17, 0.5, -17)
ring2.BackgroundTransparency = 1
ring2.Image                  = "rbxassetid://10723343037"
ring2.ImageColor3            = COLORS.neonPink
ring2.Parent                 = ringHolder

task.spawn(function()
    while ringHolder.Parent do
        if loadingOverlay.Visible then
            ring.Rotation = 0
            TweenService:Create(ring, TweenInfo.new(1.2, Enum.EasingStyle.Linear), { Rotation = 360 }):Play()
        end
        task.wait(1.2)
    end
end)

task.spawn(function()
    while ringHolder.Parent do
        TweenService:Create(ringHolder, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Size = UDim2.new(0, 66, 0, 66),
            Position = UDim2.new(0.5, -33, 0, 47),
        }):Play()
        task.wait(1.8)
    end
end)

local loadingTitle = Instance.new("TextLabel")
loadingTitle.Size                   = UDim2.new(1, -40, 0, 20)
loadingTitle.Position               = UDim2.new(0, 20, 0, 130)
loadingTitle.BackgroundTransparency = 1
loadingTitle.Text                   = "Executing..."
loadingTitle.TextColor3             = COLORS.textLight
loadingTitle.Font                   = Enum.Font.GothamBold
loadingTitle.TextSize               = 14
loadingTitle.Parent                 = loadingOverlay

local loadingSub = Instance.new("TextLabel")
loadingSub.Size                   = UDim2.new(1, -70, 0, 14)
loadingSub.Position               = UDim2.new(0, 20, 0, 152)
loadingSub.BackgroundTransparency = 1
loadingSub.Text                   = "Initializing..."
loadingSub.TextColor3             = COLORS.textMuted
loadingSub.Font                   = Enum.Font.Gotham
loadingSub.TextSize               = 10
loadingSub.TextXAlignment         = Enum.TextXAlignment.Left
loadingSub.Parent                 = loadingOverlay

local percentText = Instance.new("TextLabel")
percentText.Size                   = UDim2.new(0, 50, 0, 14)
percentText.Position               = UDim2.new(1, -70, 0, 152)
percentText.BackgroundTransparency = 1
percentText.Text                   = "0%"
percentText.TextColor3             = COLORS.neonCyan
percentText.Font                   = Enum.Font.Code
percentText.TextSize               = 11
percentText.TextXAlignment         = Enum.TextXAlignment.Right
percentText.Parent                 = loadingOverlay

local loadingBarBg = Instance.new("Frame")
loadingBarBg.Size                   = UDim2.new(1, -40, 0, 8)
loadingBarBg.Position               = UDim2.new(0, 20, 0, 180)
loadingBarBg.BackgroundColor3       = COLORS.border
loadingBarBg.BackgroundTransparency = 0.4
loadingBarBg.BorderSizePixel        = 0
loadingBarBg.Parent                 = loadingOverlay
Instance.new("UICorner", loadingBarBg).CornerRadius = UDim.new(1, 0)

local loadingBarFill = Instance.new("Frame")
loadingBarFill.Size             = UDim2.new(0, 0, 1, 0)
loadingBarFill.BackgroundColor3 = COLORS.crimson
loadingBarFill.BorderSizePixel  = 0
loadingBarFill.Parent           = loadingBarBg
Instance.new("UICorner", loadingBarFill).CornerRadius = UDim.new(1, 0)

local loadingBarGrad = Instance.new("UIGradient")
loadingBarGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, COLORS.crimson),
    ColorSequenceKeypoint.new(0.5, COLORS.neonPink),
    ColorSequenceKeypoint.new(1, COLORS.crimson),
})
loadingBarGrad.Parent = loadingBarFill

local shimmer = Instance.new("Frame")
shimmer.Size                   = UDim2.new(0, 60, 1, 0)
shimmer.Position               = UDim2.new(0, -60, 0, 0)
shimmer.BackgroundColor3       = Color3.fromRGB(255, 255, 255)
shimmer.BackgroundTransparency = 0.65
shimmer.BorderSizePixel        = 0
shimmer.Parent                 = loadingBarFill

local shimmerGrad = Instance.new("UIGradient")
shimmerGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(1, 1),
})
shimmerGrad.Parent = shimmer

task.spawn(function()
    while shimmer.Parent do
        if loadingOverlay.Visible then
            shimmer.Position = UDim2.new(0, -60, 0, 0)
            local t = TweenService:Create(shimmer, TweenInfo.new(1.1, Enum.EasingStyle.Linear), {
                Position = UDim2.new(1, 60, 0, 0)
            })
            t:Play()
            t.Completed:Wait()
        end
        task.wait(0.15)
    end
end)

-- ==========================================
-- FLOATING MINIMIZED BUTTON
-- ==========================================
local floatBtn = Instance.new("TextButton")
floatBtn.Name             = "FloatButton"
floatBtn.Size             = UDim2.fromOffset(FLOAT_SIZE, FLOAT_SIZE)
floatBtn.BackgroundColor3 = COLORS.bgDark
floatBtn.BorderSizePixel  = 0
floatBtn.Text             = ""
floatBtn.AutoButtonColor  = false
floatBtn.Active           = true
floatBtn.Visible          = false
floatBtn.ZIndex           = 300
floatBtn.Parent           = gui
Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(0, 12)

local floatStroke = Instance.new("UIStroke")
floatStroke.Color           = COLORS.crimsonDim
floatStroke.Thickness       = 1
floatStroke.Transparency    = 0.25
floatStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
floatStroke.Parent          = floatBtn

local floatGH = Instance.new("TextLabel")
floatGH.Size                   = UDim2.new(1, 0, 1, 0)
floatGH.BackgroundTransparency = 1
floatGH.RichText               = true
floatGH.Text                   = "<font color='#FFFFFF'>G</font><font color='#E12034'>H</font>"
floatGH.Font                   = Enum.Font.GothamBlack
floatGH.TextSize               = 22
floatGH.TextXAlignment         = Enum.TextXAlignment.Center
floatGH.TextYAlignment         = Enum.TextYAlignment.Center
floatGH.TextColor3             = COLORS.textLight
floatGH.ZIndex                 = 302
floatGH.Parent                 = floatBtn

-- ==========================================
-- STATE
-- ==========================================
local minimized = false
local restoring  = false
local executing  = false

local function setCardsActive(v)
    for _, obj in ipairs(listFrame:GetChildren()) do
        if obj:IsA("TextButton") then
            obj.Active = v
        end
    end
end

-- ==========================================
-- MINIMIZE / RESTORE
-- ==========================================
local function minimizeToFloat()
    if minimized or restoring then return end
    minimized = true

    blockInput(true)
    setCardsActive(false)

    local absX = root.AbsolutePosition.X
    local absY = root.AbsolutePosition.Y
    local cam  = workspace.CurrentCamera
    local vp   = cam.ViewportSize

    local fx = math.clamp(absX + WINDOW_W - FLOAT_SIZE, 8, vp.X - FLOAT_SIZE - 8)
    local fy = math.clamp(absY, 8, vp.Y - FLOAT_SIZE - 8)

    root.Visible = false
    loadingOverlay.Visible = false

    floatBtn.Position = UDim2.fromOffset(fx, fy)
    floatBtn.Size = UDim2.fromOffset(0, 0)
    floatBtn.Visible = true
    TweenService:Create(floatBtn, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(FLOAT_SIZE, FLOAT_SIZE),
    }):Play()

    task.delay(0.3, function()
        blockInput(false)
    end)
end

local function restoreFromFloat()
    if not minimized or restoring then return end
    restoring = true
    minimized = false

    blockInput(true)

    local fx = floatBtn.Position.X.Offset
    local fy = floatBtn.Position.Y.Offset

    floatBtn.Visible = false

    local cam = workspace.CurrentCamera
    local vp  = cam.ViewportSize
    local targetX = math.clamp(fx, 8, vp.X - WINDOW_W - 8)
    local targetY = math.clamp(fy, 8, vp.Y - WINDOW_H - 8)

    root.Position = UDim2.fromOffset(targetX, targetY)
    root.Size     = UDim2.fromOffset(WINDOW_W, WINDOW_H)
    root.Visible  = true

    task.delay(0.5, function()
        setCardsActive(true)
        restoring = false
        blockInput(false)
    end)
end

minimizeBtn.MouseButton1Click:Connect(minimizeToFloat)
floatBtn.MouseButton1Click:Connect(restoreFromFloat)

floatBtn.MouseEnter:Connect(function()
    TweenService:Create(floatStroke, TweenInfo.new(0.12), { Color = COLORS.crimson, Transparency = 0, Thickness = 1.2 }):Play()
    TweenService:Create(floatBtn, TweenInfo.new(0.12), { BackgroundColor3 = COLORS.bgPanel }):Play()
end)
floatBtn.MouseLeave:Connect(function()
    TweenService:Create(floatStroke, TweenInfo.new(0.12), { Color = COLORS.crimsonDim, Transparency = 0.25, Thickness = 1 }):Play()
    TweenService:Create(floatBtn, TweenInfo.new(0.12), { BackgroundColor3 = COLORS.bgDark }):Play()
end)

local fdragging, fdragStart, fstartPos = false, nil, nil
floatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        fdragging = true
        fdragStart = input.Position
        fstartPos = floatBtn.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if fdragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - fdragStart
        floatBtn.Position = UDim2.new(fstartPos.X.Scale, fstartPos.X.Offset + d.X, fstartPos.Y.Scale, fstartPos.Y.Offset + d.Y)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if fdragging then
            local cam = workspace.CurrentCamera
            local vp  = cam.ViewportSize
            local x = math.clamp(floatBtn.Position.X.Offset, 8, vp.X - FLOAT_SIZE - 8)
            local y = math.clamp(floatBtn.Position.Y.Offset, 8, vp.Y - FLOAT_SIZE - 8)
            TweenService:Create(floatBtn, TweenInfo.new(0.15), { Position = UDim2.fromOffset(x, y) }):Play()
        end
        fdragging = false
    end
end)

-- ==========================================
-- HIDE/SHOW MAIN CONTENT
-- ==========================================
local function setMainContentVisible(v)
    for _, obj in ipairs(root:GetChildren()) do
        if obj.Name == "MainContent" then
            obj.Visible = v
        end
    end
end

-- ==========================================
-- PROGRESS + EXECUTION
-- ==========================================
local function animateProgress(from, to, duration, subText)
    if subText then loadingSub.Text = subText end
    local steps = to - from
    if steps <= 0 then return end
    local interval = duration / steps
    for i = from, to do
        loadingBarFill.Size = UDim2.new(i / 100, 0, 1, 0)
        percentText.Text = i .. "%"
        task.wait(interval)
    end
end

local function shakeRoot()
    local original = root.Position
    for i = 1, 6 do
        local offset = (i % 2 == 0) and 4 or -4
        root.Position = original + UDim2.new(0, offset, 0, 0)
        task.wait(0.03)
    end
    root.Position = original
end

local function showError(titleText, subText)
    loadingTitle.Text = titleText or "Error"
    loadingTitle.TextColor3 = COLORS.crimson
    loadingSub.Text = subText or "Unknown error"
    loadingSub.TextColor3 = COLORS.crimson
    percentText.TextColor3 = COLORS.crimson
    task.spawn(shakeRoot)
    task.wait(1.9)
    loadingTitle.TextColor3 = COLORS.textLight
    loadingSub.TextColor3 = COLORS.textMuted
    percentText.TextColor3 = COLORS.neonCyan
    loadingOverlay.Visible = false
    setMainContentVisible(true)
    status.Text = "Error: " .. tostring(subText)
    status.TextColor3 = COLORS.crimson
    statusDot.BackgroundColor3 = COLORS.crimson
end

local function runScript(scriptObj)
    if executing or restoring or minimized then return end

    if scriptObj.placeId and game.PlaceId ~= scriptObj.placeId then
        local currentName = "Unknown"
        for _, s in ipairs(SCRIPTS) do
            if s.placeId == game.PlaceId then
                currentName = s.name
                break
            end
        end

        showAccessDenied(
            "ACCESS DENIED",
            "This script is for " .. scriptObj.name .. ", but you're currently in " .. currentName .. ".",
            3.5
        )
        return
    end

    executing = true
    setMainContentVisible(false)
    loadingOverlay.Visible = true

    loadingTitle.Text = "Executing " .. scriptObj.name
    loadingSub.Text = "Fetching script..."
    percentText.Text = "0%"
    loadingBarFill.Size = UDim2.new(0, 0, 1, 0)

    task.spawn(function()
        local fetchDone = false
        local src, ok, err

        task.spawn(function()
            ok, err = pcall(function()
                src = game:HttpGet(scriptObj.url)
                if not src or #src < 10 then error("Empty response") end
            end)
            fetchDone = true
        end)

        animateProgress(0, 30, 0.6, "Fetching script...")
        while not fetchDone do task.wait(0.05) end

        if not ok then
            showError("Fetch Error", tostring(err))
            executing = false
            return
        end

        animateProgress(30, 60, 0.4, "Compiling...")
        task.wait(0.2)

        local fn, loadErr = loadstring(src)
        if not fn then
            showError("Compile Error", tostring(loadErr))
            executing = false
            return
        end

        animateProgress(60, 92, 0.5, "Injecting...")
        task.wait(0.15)

        local runOk, runErr = pcall(fn)
        if not runOk then
            showError("Runtime Error", tostring(runErr))
            executing = false
            return
        end

        animateProgress(92, 100, 0.3, "Finishing...")
        loadingTitle.Text = "Success!"
        loadingTitle.TextColor3 = COLORS.green
        loadingSub.Text = scriptObj.name .. " loaded."
        loadingSub.TextColor3 = COLORS.green
        loadingBarFill.BackgroundColor3 = COLORS.green
        loadingBarGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, COLORS.green),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 255, 200)),
        })
        percentText.TextColor3 = COLORS.green

        task.wait(0.8)
        gui:Destroy()
    end)
end

-- ==========================================
-- SCRIPT CARDS
-- ==========================================
local cardOrder = 0
local function createCard(scriptObj)
    cardOrder += 1

    local card = Instance.new("TextButton")
    card.Size             = UDim2.new(1, 0, 0, 64)
    card.BackgroundColor3 = COLORS.bgCard
    card.BorderSizePixel  = 0
    card.Text             = ""
    card.AutoButtonColor  = false
    card.LayoutOrder      = cardOrder
    card.ClipsDescendants = true
    card.Active           = true
    card.ZIndex           = 10
    card.Parent           = listFrame
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

    local cardStroke = Instance.new("UIStroke")
    cardStroke.Color           = COLORS.border
    cardStroke.Thickness       = 1
    cardStroke.Transparency    = 0.3
    cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    cardStroke.Parent          = card

    local cardGrad = Instance.new("UIGradient")
    cardGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, COLORS.bgCard),
        ColorSequenceKeypoint.new(1, COLORS.bgPanel),
    })
    cardGrad.Rotation = 35
    cardGrad.Parent   = card

    local neonStrip = Instance.new("Frame")
    neonStrip.Size             = UDim2.new(0, 3, 1, -12)
    neonStrip.Position         = UDim2.new(0, 0, 0, 6)
    neonStrip.BackgroundColor3 = COLORS.crimson
    neonStrip.BorderSizePixel  = 0
    neonStrip.ZIndex           = 12
    neonStrip.Parent           = card
    Instance.new("UICorner", neonStrip).CornerRadius = UDim.new(1, 0)

    local stripGrad = Instance.new("UIGradient")
    stripGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, COLORS.crimson),
        ColorSequenceKeypoint.new(1, COLORS.neonPink),
    })
    stripGrad.Rotation = 90
    stripGrad.Parent = neonStrip

    local tagText = Instance.new("TextLabel")
    tagText.Size                   = UDim2.new(0, 52, 0, 14)
    tagText.Position               = UDim2.new(0, 10, 0, 10)
    tagText.BackgroundTransparency = 1
    tagText.Text                   = scriptObj.tag
    tagText.TextColor3             = COLORS.crimson
    tagText.Font                   = Enum.Font.GothamBlack
    tagText.TextSize               = 10
    tagText.TextXAlignment         = Enum.TextXAlignment.Left
    tagText.ZIndex                 = 12
    tagText.Parent                 = card

    local statusPill = Instance.new("Frame")
    statusPill.Size                   = UDim2.new(0, 54, 0, 14)
    statusPill.Position               = UDim2.new(0, 64, 0, 10)
    statusPill.BackgroundColor3       = COLORS.bgDark
    statusPill.BackgroundTransparency = 0.3
    statusPill.BorderSizePixel        = 0
    statusPill.ZIndex                 = 12
    statusPill.Parent                 = card
    Instance.new("UICorner", statusPill).CornerRadius = UDim.new(1, 0)

    local pillLabel = Instance.new("TextLabel")
    pillLabel.Size                   = UDim2.new(1, 0, 1, 0)
    pillLabel.BackgroundTransparency = 1
    pillLabel.Text                   = "READY"
    pillLabel.TextColor3             = COLORS.green
    pillLabel.Font                   = Enum.Font.GothamBold
    pillLabel.TextSize               = 8
    pillLabel.ZIndex                 = 13
    pillLabel.Parent                 = statusPill

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size                   = UDim2.new(1, -50, 0, 18)
    nameLabel.Position               = UDim2.new(0, 10, 0, 26)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text                   = scriptObj.name
    nameLabel.TextColor3             = COLORS.textLight
    nameLabel.Font                   = Enum.Font.GothamBold
    nameLabel.TextSize               = 13
    nameLabel.TextXAlignment         = Enum.TextXAlignment.Left
    nameLabel.ZIndex                 = 12
    nameLabel.Parent                 = card

    local descLabel = Instance.new("TextLabel")
    descLabel.Size                   = UDim2.new(1, -56, 0, 12)
    descLabel.Position               = UDim2.new(0, 10, 1, -20)
    descLabel.BackgroundTransparency = 1
    descLabel.Text                   = scriptObj.desc
    descLabel.TextColor3             = COLORS.textMuted
    descLabel.Font                   = Enum.Font.Gotham
    descLabel.TextSize               = 10
    descLabel.TextXAlignment         = Enum.TextXAlignment.Left
    descLabel.ZIndex                 = 12
    descLabel.Parent                 = card

    local arrow = Instance.new("TextLabel")
    arrow.Size                   = UDim2.new(0, 24, 0, 24)
    arrow.Position               = UDim2.new(1, -32, 0.5, -12)
    arrow.BackgroundTransparency = 1
    arrow.Text                   = "›"
    arrow.TextColor3             = COLORS.crimson
    arrow.Font                   = Enum.Font.GothamBlack
    arrow.TextSize               = 22
    arrow.ZIndex                 = 12
    arrow.Parent                 = card

    local shine = Instance.new("Frame")
    shine.Size                   = UDim2.new(0, 60, 1, 0)
    shine.Position               = UDim2.new(0, -60, 0, 0)
    shine.BackgroundColor3       = Color3.fromRGB(255, 255, 255)
    shine.BackgroundTransparency = 0.85
    shine.BorderSizePixel        = 0
    shine.ZIndex                 = 13
    shine.Rotation               = 20
    shine.Parent                 = card

    local shineGrad = Instance.new("UIGradient")
    shineGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.2),
        NumberSequenceKeypoint.new(1, 1),
    })
    shineGrad.Parent = shine

    card.MouseEnter:Connect(function()
        if restoring or minimized then return end
        TweenService:Create(card, TweenInfo.new(0.12), { BackgroundColor3 = COLORS.bgCardHover }):Play()
        TweenService:Create(cardStroke, TweenInfo.new(0.12), { Color = COLORS.crimson, Transparency = 0 }):Play()
        TweenService:Create(arrow, TweenInfo.new(0.12), { Position = UDim2.new(1, -26, 0.5, -12), TextColor3 = COLORS.neonPink }):Play()
        TweenService:Create(neonStrip, TweenInfo.new(0.12), { Size = UDim2.new(0, 4, 1, -8), Position = UDim2.new(0, 0, 0, 4) }):Play()

        shine.Position = UDim2.new(0, -70, 0, 0)
        TweenService:Create(shine, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(1, 70, 0, 0)
        }):Play()
    end)

    card.MouseLeave:Connect(function()
        TweenService:Create(card, TweenInfo.new(0.12), { BackgroundColor3 = COLORS.bgCard }):Play()
        TweenService:Create(cardStroke, TweenInfo.new(0.12), { Color = COLORS.border, Transparency = 0.3 }):Play()
        TweenService:Create(arrow, TweenInfo.new(0.12), { Position = UDim2.new(1, -32, 0.5, -12), TextColor3 = COLORS.crimson }):Play()
        TweenService:Create(neonStrip, TweenInfo.new(0.12), { Size = UDim2.new(0, 3, 1, -12), Position = UDim2.new(0, 0, 0, 6) }):Play()
    end)

    card.MouseButton1Down:Connect(function()
        if restoring or minimized then return end
        TweenService:Create(card, TweenInfo.new(0.08), { Size = UDim2.new(0.98, 0, 0, 62) }):Play()
    end)
    card.MouseButton1Up:Connect(function()
        if restoring or minimized then return end
        TweenService:Create(card, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(1, 0, 0, 64)
        }):Play()
    end)

    card.MouseButton1Click:Connect(function()
        if executing or restoring or minimized then return end
        pillLabel.Text = "RUNNING"
        pillLabel.TextColor3 = COLORS.neonPink
        runScript(scriptObj)
    end)
end

for _, s in ipairs(SCRIPTS) do
    createCard(s)
end

-- ==========================================
-- MANUAL CANVAS UPDATE
-- ==========================================
local function updateCanvas()
    local contentH = listLayout.AbsoluteContentSize.Y
    listFrame.CanvasSize = UDim2.new(0, 0, 0, contentH + 18)
end

listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvas)
task.defer(updateCanvas)

task.spawn(function()
    while listFrame.Parent do
        updateCanvas()
        task.wait(0.5)
    end
end)

-- ==========================================
-- DRAG WINDOW
-- ==========================================
local dragging, dragStart, startPos = false, nil, nil
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if minimizeBtn:IsAncestorOf(input) then return end
        dragging = true
        dragStart = input.Position
        startPos = root.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - dragStart
        root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- ==========================================
-- INTRO
-- ==========================================
root.Size = UDim2.fromOffset(0, 0)
root.BackgroundTransparency = 1
TweenService:Create(root, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.fromOffset(WINDOW_W, WINDOW_H),
    BackgroundTransparency = 0,
}):Play()

print("[GonzMultiLoader] v1.0 BETA loaded. " .. #SCRIPTS .. " scripts ready.")
