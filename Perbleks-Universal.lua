-- Perbleks Universal v0.1
-- By Pebleks Scripter

local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local camera = workspace.CurrentCamera

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PerbleksHub"
ScreenGui.Parent = player:WaitForChild("PlayerGui")

-- ==============================
-- MAIN GUI
-- ==============================
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 460, 0, 300)
Main.Position = UDim2.new(0.5, -230, 0.5, -150)
Main.BackgroundColor3 = Color3.fromRGB(0,0,0)
Main.BackgroundTransparency = 0.15
Main.BorderColor3 = Color3.new(1,1,1)
Main.BorderSizePixel = 2
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner", Main)
MainCorner.CornerRadius = UDim.new(0,12)

-- CLOSE BUTTON DENTRO DO MAIN
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0,25,0,25)
Close.Position = UDim2.new(1,-30,0,5)
Close.BackgroundColor3 = Color3.fromRGB(0,0,0)
Close.BorderColor3 = Color3.new(1,1,1)
Close.BorderSizePixel = 2
Close.Text = "X"
Close.TextColor3 = Color3.new(1,1,1)
Close.Font = Enum.Font.GothamBold
Close.TextScaled = true
Close.Parent = Main

local CloseCorner = Instance.new("UICorner", Close)
CloseCorner.CornerRadius = UDim.new(1,0)

-- OPEN BUTTON FORA DO MAIN
local OpenButton = Instance.new("TextButton")
OpenButton.Size = UDim2.new(0,30,0,30)
OpenButton.Position = UDim2.new(1,-40,0,10)
OpenButton.BackgroundColor3 = Color3.fromRGB(0,0,0)
OpenButton.BorderColor3 = Color3.new(1,1,1)
OpenButton.BorderSizePixel = 2
OpenButton.Text = "▶"
OpenButton.Font = Enum.Font.GothamBold
OpenButton.TextScaled = true
OpenButton.Parent = ScreenGui

local OpenCorner = Instance.new("UICorner", OpenButton)
OpenCorner.CornerRadius = UDim.new(1,0)

-- Começa escondido
OpenButton.Visible = false

-- Eventos Open/Close
Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    OpenButton.Visible = true
end)

OpenButton.MouseButton1Click:Connect(function()
    Main.Visible = true
    OpenButton.Visible = false
end)

-- ==============================
-- TOP BAR
-- ==============================
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1,0,0,60)
TopBar.BackgroundTransparency = 1
TopBar.BorderColor3 = Color3.new(1,1,1)
TopBar.BorderSizePixel = 1
TopBar.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,25)
Title.Position = UDim2.new(0,0,0,5)
Title.BackgroundTransparency = 1
Title.Text = "Perbleks Universal"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true
Title.Parent = TopBar

local Sub = Instance.new("TextLabel")
Sub.Size = UDim2.new(1,0,0,20)
Sub.Position = UDim2.new(0,0,0,30)
Sub.BackgroundTransparency = 1
Sub.Text = "By Pebleks Scripter | v0.1"
Sub.TextColor3 = Color3.new(1,1,1)
Sub.Font = Enum.Font.Gotham
Sub.TextScaled = true
Sub.Parent = TopBar

-- ==============================
-- SIDEBAR
-- ==============================
local SideBar = Instance.new("ScrollingFrame")
SideBar.Size = UDim2.new(0,120,1,-60)
SideBar.Position = UDim2.new(0,0,0,60)
SideBar.CanvasSize = UDim2.new(0,0,0,0)
SideBar.ScrollBarThickness = 4
SideBar.BackgroundTransparency = 1
SideBar.BorderSizePixel = 0
SideBar.Parent = Main

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0,4)
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList.Parent = SideBar

UIList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    SideBar.CanvasSize = UDim2.new(0,0,0,UIList.AbsoluteContentSize.Y + 10)
end)

-- ==============================
-- PAGES
-- ==============================
local Pages = Instance.new("ScrollingFrame")
Pages.Size = UDim2.new(1,-120,1,-60)
Pages.Position = UDim2.new(0,120,0,60)
Pages.CanvasSize = UDim2.new(0,0,0,0)
Pages.ScrollBarThickness = 4
Pages.BackgroundTransparency = 1
Pages.BorderSizePixel = 0
Pages.Parent = Main

local PagesLayout = Instance.new("UIListLayout")
PagesLayout.Parent = Pages
PagesLayout.Padding = UDim.new(0,10)

PagesLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Pages.CanvasSize = UDim2.new(0,0,0,PagesLayout.AbsoluteContentSize.Y + 10)
end)

local function CreatePage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.new(1,0,0,300)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = Pages
    return page
end

local Home = CreatePage("Home")
local MainTab = CreatePage("Main")
local Fling = CreatePage("Fling")
local Teleport = CreatePage("Teleport")
local PlayerTab = CreatePage("Player")
local Visual = CreatePage("Visual")
local Scripts = CreatePage("Scripts")
Home.Visible = true

local function CreateTab(text, page)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.9,0,0,24)
    button.BackgroundColor3 = Color3.fromRGB(0,0,0)
    button.BorderColor3 = Color3.new(1,1,1)
    button.BorderSizePixel = 2
    button.Text = text
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamBold
    button.TextScaled = true
    button.Parent = SideBar

    local corner = Instance.new("UICorner", button)
    corner.CornerRadius = UDim.new(0,8)

    button.MouseButton1Click:Connect(function()
        for _,v in pairs(Pages:GetChildren()) do
            if v:IsA("Frame") then
                v.Visible = false
            end
        end
        page.Visible = true
    end)
end

CreateTab("Home", Home)
CreateTab("Main", MainTab)
CreateTab("Fling", Fling)
CreateTab("Teleport", Teleport)
CreateTab("Player", PlayerTab)
CreateTab("Visual", Visual)
CreateTab("Scripts", Scripts)

-- ==============================
-- PLAYER TAB - SPEED SYSTEM
-- ==============================

local SpeedFrame = Instance.new("Frame")
SpeedFrame.Size = UDim2.new(0, 320, 0, 90)
SpeedFrame.Position = UDim2.new(0.5, 0, 0.05, 0)
SpeedFrame.AnchorPoint = Vector2.new(0.5,0)
SpeedFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
SpeedFrame.BorderColor3 = Color3.fromRGB(255,255,255)
SpeedFrame.BorderSizePixel = 2
SpeedFrame.Parent = PlayerTab

Instance.new("UICorner", SpeedFrame).CornerRadius = UDim.new(0,10)

-- Speed Box
local SpeedBox = Instance.new("TextBox")
SpeedBox.Size = UDim2.new(0.9,0,0,30)
SpeedBox.Position = UDim2.new(0.05,0,0.08,0)
SpeedBox.BackgroundColor3 = Color3.fromRGB(0,0,0)
SpeedBox.BorderColor3 = Color3.fromRGB(255,255,255)
SpeedBox.BorderSizePixel = 2
SpeedBox.PlaceholderText = "WalkSpeed"
SpeedBox.TextColor3 = Color3.new(1,1,1)
SpeedBox.Font = Enum.Font.GothamBold
SpeedBox.TextScaled = true
SpeedBox.ClearTextOnFocus = true
SpeedBox.Parent = SpeedFrame

Instance.new("UICorner", SpeedBox).CornerRadius = UDim.new(0,8)

-- Speed Button
local SpeedButton = Instance.new("TextButton")
SpeedButton.Size = UDim2.new(0.9,0,0,30)
SpeedButton.Position = UDim2.new(0.05,0,0.55,0)
SpeedButton.BackgroundColor3 = Color3.fromRGB(70,70,70)
SpeedButton.BorderColor3 = Color3.fromRGB(255,255,255)
SpeedButton.BorderSizePixel = 2
SpeedButton.TextColor3 = Color3.new(1,1,1)
SpeedButton.Font = Enum.Font.GothamBold
SpeedButton.TextScaled = true
SpeedButton.Text = "Enter WalkSpeed"
SpeedButton.Parent = SpeedFrame

Instance.new("UICorner", SpeedButton).CornerRadius = UDim.new(0,8)

SpeedButton.MouseButton1Click:Connect(function()
    local speedNumber = tonumber(SpeedBox.Text)
    if not speedNumber then return end

    if speedNumber > 10000 then
        SpeedBox.Text = "Error! Max is 10000"
        SpeedBox.TextColor3 = Color3.fromRGB(255,0,0)
        task.wait(1.5)
        SpeedBox.Text = ""
        SpeedBox.TextColor3 = Color3.new(1,1,1)
        return
    end

    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")
    humanoid.WalkSpeed = speedNumber

    SpeedBox.Text = "Applied"
    SpeedBox.TextColor3 = Color3.fromRGB(0,255,0)

    task.wait(1)

    SpeedBox.Text = ""
    SpeedBox.TextColor3 = Color3.new(1,1,1)
end)

-- ==============================
-- PLAYER TAB - JUMPPOWER SYSTEM
-- ==============================

local JumpFrame = Instance.new("Frame")
JumpFrame.Size = UDim2.new(0, 320, 0, 74)
JumpFrame.Position = UDim2.new(0.5, 0, 0, 120)
JumpFrame.AnchorPoint = Vector2.new(0.5,0)
JumpFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
JumpFrame.BorderSizePixel = 0
JumpFrame.Parent = PlayerTab

local JumpFrameCorner = Instance.new("UICorner")
JumpFrameCorner.CornerRadius = UDim.new(0,10)
JumpFrameCorner.Parent = JumpFrame

local FrameStroke = Instance.new("UIStroke")
FrameStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
FrameStroke.Color = Color3.fromRGB(255,255,255)
FrameStroke.Thickness = 2
FrameStroke.Parent = JumpFrame

-- Jump Box (agora centralizada corretamente)
local JumpBox = Instance.new("TextBox")
JumpBox.Size = UDim2.new(0.45,0,0,25)
JumpBox.Position = UDim2.new(0.5,0,0,18) -- 8 pixels do topo
JumpBox.AnchorPoint = Vector2.new(0.5,0.5)
JumpBox.BackgroundColor3 = Color3.fromRGB(70,70,70)
JumpBox.BorderSizePixel = 0
JumpBox.PlaceholderText = "JumpPower"
JumpBox.PlaceholderColor3 = Color3.fromRGB(180,180,180)
JumpBox.Text = ""
JumpBox.TextColor3 = Color3.new(1,1,1)
JumpBox.Font = Enum.Font.GothamBold
JumpBox.TextSize = 14
JumpBox.ClearTextOnFocus = true
JumpBox.TextXAlignment = Enum.TextXAlignment.Center
JumpBox.TextYAlignment = Enum.TextYAlignment.Center
JumpBox.TextStrokeTransparency = 1
JumpBox.Parent = JumpFrame

local JumpBoxCorner = Instance.new("UICorner")
JumpBoxCorner.CornerRadius = UDim.new(0,8)
JumpBoxCorner.Parent = JumpBox

local BoxStroke = Instance.new("UIStroke")
BoxStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
BoxStroke.Color = Color3.fromRGB(255,255,255)
BoxStroke.Thickness = 2
BoxStroke.Parent = JumpBox


-- Jump Button
local JumpButton = Instance.new("TextButton")
JumpButton.Size = UDim2.new(0.9,0,0,28)
JumpButton.Position = UDim2.new(0.5,0,0,38) -- posição alinhada abaixo da box
JumpButton.AnchorPoint = Vector2.new(0.5,0)
JumpButton.BackgroundColor3 = Color3.fromRGB(70,70,70)
JumpButton.BorderSizePixel = 0
JumpButton.TextColor3 = Color3.new(1,1,1)
JumpButton.Font = Enum.Font.GothamBold
JumpButton.TextSize = 15
JumpButton.Text = "Enter JumpPower"
JumpButton.TextStrokeTransparency = 1
JumpButton.Parent = JumpFrame

local JumpButtonCorner = Instance.new("UICorner")
JumpButtonCorner.CornerRadius = UDim.new(0,8)
JumpButtonCorner.Parent = JumpButton

local ButtonStroke = Instance.new("UIStroke")
ButtonStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
ButtonStroke.Color = Color3.fromRGB(255,255,255)
ButtonStroke.Thickness = 2
ButtonStroke.Parent = JumpButton


-- FUNÇÃO
JumpButton.MouseButton1Click:Connect(function()

    local jumpNumber = tonumber(JumpBox.Text)

    if not jumpNumber then
        JumpBox.Text = "Invalid Number"
        JumpBox.TextColor3 = Color3.fromRGB(255,0,0)
        task.wait(1.2)
        JumpBox.Text = ""
        JumpBox.TextColor3 = Color3.new(1,1,1)
        return
    end

    if jumpNumber > 10000 then
        JumpBox.Text = "Error! Max is 10000"
        JumpBox.TextColor3 = Color3.fromRGB(255,0,0)
        task.wait(1.5)
        JumpBox.Text = ""
        JumpBox.TextColor3 = Color3.new(1,1,1)
        return
    end

    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")
    humanoid.UseJumpPower = true
    humanoid.JumpPower = jumpNumber

    JumpBox.Text = "Applied"
    JumpBox.TextColor3 = Color3.fromRGB(0,255,0)

    task.wait(1)

    JumpBox.Text = ""
    JumpBox.TextColor3 = Color3.new(1,1,1)
end)

-- ==============================
-- DRAG SYSTEM
-- ==============================
local dragging = false
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    Main.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        camera.CameraType = Enum.CameraType.Scriptable

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                camera.CameraType = Enum.CameraType.Custom
            end
        end)
    end
end)

TopBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or
       input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)