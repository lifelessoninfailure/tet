local TweenService = game:GetService("TweenService")

local Player = game.Players.LocalPlayer

local Gui = Instance.new("ScreenGui")
Gui.IgnoreGuiInset = true
Gui.Name = "CleanNotif"
Gui.Parent = Player:WaitForChild("PlayerGui")

local Container = Instance.new("Frame")
Container.AnchorPoint = Vector2.new(1, 0)
Container.Position = UDim2.new(1, -20, 0, 20)
Container.Size = UDim2.new(0, 320, 1, 0)
Container.BackgroundTransparency = 1
Container.Parent = Gui

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 8)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Container

local function Notify(title, desc, duration)
    duration = duration or 3

    local Root = Instance.new("Frame")
    Root.Size = UDim2.new(1, 0, 0, 70)
    Root.BackgroundTransparency = 1
    Root.ClipsDescendants = true
    Root.Parent = Container

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.Position = UDim2.new(1, 40, 0, 0)
    Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    Frame.BackgroundTransparency = 0.2
    Frame.Parent = Root

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 10)
    Corner.Parent = Frame

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(90, 90, 255)
    Stroke.Transparency = 1
    Stroke.Thickness = 1.2
    Stroke.Parent = Frame

    local Title = Instance.new("TextLabel")
    Title.Text = title
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 15
    Title.TextColor3 = Color3.fromRGB(255,255,255)
    Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0, 12, 0, 6)
    Title.Size = UDim2.new(1, -20, 0, 20)
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.TextTransparency = 1
    Title.Parent = Frame

    local Desc = Instance.new("TextLabel")
    Desc.Text = desc
    Desc.Font = Enum.Font.Gotham
    Desc.TextSize = 13
    Desc.TextColor3 = Color3.fromRGB(200,200,200)
    Desc.BackgroundTransparency = 1
    Desc.Position = UDim2.new(0, 12, 0, 28)
    Desc.Size = UDim2.new(1, -20, 0, 20)
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.TextTransparency = 1
    Desc.Parent = Frame

    -- 🔥 ENTER (SMOOTH)
    TweenService:Create(Frame, TweenInfo.new(
        0.45,
        Enum.EasingStyle.Exponential,
        Enum.EasingDirection.Out
    ), {
        Position = UDim2.new(0, 0, 0, 0)
    }):Play()

    TweenService:Create(Stroke, TweenInfo.new(
        0.4,
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.Out
    ), {
        Transparency = 0.4
    }):Play()

    TweenService:Create(Title, TweenInfo.new(
        0.35,
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.Out
    ), {
        TextTransparency = 0
    }):Play()

    task.delay(0.05, function() -- slight delay = nicer layering
        TweenService:Create(Desc, TweenInfo.new(
            0.4,
            Enum.EasingStyle.Sine,
            Enum.EasingDirection.Out
        ), {
            TextTransparency = 0
        }):Play()
    end)

    -- ⏳ EXIT
    task.delay(duration, function()
        local t1 = TweenService:Create(Frame, TweenInfo.new(
            0.35,
            Enum.EasingStyle.Circular,
            Enum.EasingDirection.In
        ), {
            Position = UDim2.new(1, 40, 0, 0)
        })

        local t2 = TweenService:Create(Title, TweenInfo.new(
            0.25,
            Enum.EasingStyle.Sine,
            Enum.EasingDirection.In
        ), {
            TextTransparency = 1
        })

        local t3 = TweenService:Create(Desc, TweenInfo.new(
            0.25,
            Enum.EasingStyle.Sine,
            Enum.EasingDirection.In
        ), {
            TextTransparency = 1
        })

        t1:Play()
        t2:Play()
        t3:Play()

        t1.Completed:Wait()
        Root:Destroy()
    end)
end

Notify("WaitingHybridScriptsJob", "Setting up the Exploit", 3)
task.wait(1)
Notify("WaitingHybridScriptsJob", "Soda.lol 0.0.1")
task.wait(0.4)
Notify("WaitingHybridScriptsJob", "WaitingHybridScriptsJob is ready!", 4)
