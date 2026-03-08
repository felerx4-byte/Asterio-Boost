-- Asterios Speed GUI - Versión Mejorada para Steal a Brainrot (2026 Bypass con LinearVelocity)
-- LocalScript - Usa en executor como Delta, Fluxus, etc.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AsteriosSpeedGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Frame principal negro con bordes
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 250, 0, 300)
mainFrame.Position = UDim2.new(0.5, -125, 0.5, -150)
mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = mainFrame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(160, 160, 190)
stroke.Thickness = 2.5
stroke.Transparency = 0.3
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
stroke.Parent = mainFrame

-- Título bar (draggable)
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 45)
titleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 16)
titleCorner.Parent = titleBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -70, 1, 0)
titleLabel.Position = UDim2.new(0, 16, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Asterios Speed"
titleLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
titleLabel.TextSize = 20
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = titleBar

-- Minimizar btn
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 38, 0, 38)
minimizeBtn.Position = UDim2.new(1, -46, 0, 4)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(180, 180, 240)
minimizeBtn.TextSize = 28
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = titleBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 10)
minCorner.Parent = minimizeBtn

-- Contenido
local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, 0, 1, -55)
contentFrame.Position = UDim2.new(0, 0, 0, 55)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

-- Toggle Speed Boost
local speedButton = Instance.new("TextButton")
speedButton.Size = UDim2.new(0.9, 0, 0, 58)
speedButton.Position = UDim2.new(0.05, 0, 0.03, 0)
speedButton.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
speedButton.Text = "Speed Boost: OFF"
speedButton.TextColor3 = Color3.fromRGB(180, 180, 180)
speedButton.TextSize = 18
speedButton.Font = Enum.Font.GothamSemibold
speedButton.Parent = contentFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 12)
btnCorner.Parent = speedButton

local btnStroke = Instance.new("UIStroke")
btnStroke.Color = Color3.fromRGB(80, 80, 220)
btnStroke.Thickness = 2
btnStroke.Transparency = 0.5
btnStroke.Parent = speedButton

-- Input velocidad
local speedInput = Instance.new("TextBox")
speedInput.Size = UDim2.new(0.9, 0, 0, 50)
speedInput.Position = UDim2.new(0.05, 0, 0.30, 0)
speedInput.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
speedInput.TextColor3 = Color3.fromRGB(200, 200, 255)
speedInput.PlaceholderText = "Velocidad (20-75 recomendado)"
speedInput.Text = "50"  -- valor seguro y efectivo
speedInput.TextSize = 17
speedInput.Font = Enum.Font.Gotham
speedInput.ClearTextOnFocus = false
speedInput.Parent = contentFrame

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 12)
inputCorner.Parent = speedInput

-- Variables
local boostEnabled = false
local targetSpeed = 50
local velocityInstance = nil
local connection = nil

-- Crear LinearVelocity para bypass
local function createVelocity(humanoidRootPart)
    if velocityInstance then velocityInstance:Destroy() end
    velocityInstance = Instance.new("LinearVelocity")
    velocityInstance.VectorVelocity = Vector3.new(0, 0, 0)
    velocityInstance.MaxForce = math.huge
    velocityInstance.Attachment0 = Instance.new("Attachment", humanoidRootPart)
    velocityInstance.Parent = humanoidRootPart
    velocityInstance.Enabled = false
end

-- Actualizar velocidad con LinearVelocity (mejor bypass)
local function updateVelocity()
    if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then return end
    local hrp = player.Character.HumanoidRootPart
    
    if not velocityInstance or velocityInstance.Parent ~= hrp then
        createVelocity(hrp)
    end
    
    if boostEnabled then
        velocityInstance.Enabled = true
        -- Dirección basada en movimiento del jugador (para que siga natural)
        RunService.RenderStepped:Connect(function()
            if boostEnabled and hrp then
                local moveDir = player.Character.Humanoid.MoveDirection
                velocityInstance.VectorVelocity = moveDir * targetSpeed
            end
        end)
    else
        if velocityInstance then
            velocityInstance.Enabled = false
            velocityInstance.VectorVelocity = Vector3.new(0,0,0)
        end
    end
end

-- Toggle
speedButton.MouseButton1Click:Connect(function()
    boostEnabled = not boostEnabled
    
    if boostEnabled then
        speedButton.Text = "Speed Boost: ON"
        speedButton.BackgroundColor3 = Color3.fromRGB(40, 60, 160)
        btnStroke.Color = Color3.fromRGB(100, 150, 255)
        btnStroke.Transparency = 0.2
        updateVelocity()
    else
        speedButton.Text = "Speed Boost: OFF"
        speedButton.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
        btnStroke.Color = Color3.fromRGB(80, 80, 220)
        btnStroke.Transparency = 0.5
        if velocityInstance then velocityInstance.Enabled = false end
    end
end)

-- Cambiar valor
speedInput.FocusLost:Connect(function(enter)
    if enter then
        local num = tonumber(speedInput.Text)
        if num and num >= 20 and num <= 100 then
            targetSpeed = num
            if boostEnabled then updateVelocity() end
        else
            speedInput.Text = tostring(targetSpeed)
        end
    end
end)

-- Respawn / character added
player.CharacterAdded:Connect(function(char)
    char:WaitForChild("HumanoidRootPart", 10)
    task.wait(0.6)
    if boostEnabled then
        updateVelocity()
    end
end)

-- Minimizar
local minimized = false
minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        minimizeBtn.Text = "+"
        TweenService:Create(mainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {Size = UDim2.new(0, 250, 0, 45)}):Play()
    else
        minimizeBtn.Text = "-"
        TweenService:Create(mainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {Size = UDim2.new(0, 250, 0, 300)}):Play()
    end
end)

-- Dragging
local dragging, dragInput, dragStart, startPos
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)

titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Inicial
if player.Character then
    task.spawn(function()
        player.Character:WaitForChild("HumanoidRootPart", 10)
        task.wait(0.8)
        if boostEnabled then updateVelocity() end
    end)
end

print("Asterios Speed - Bypass LinearVelocity para Steal a Brainrot cargado! (usa 40-60 para safe)")
