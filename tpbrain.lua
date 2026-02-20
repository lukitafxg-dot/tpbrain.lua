local player = game.Players.LocalPlayer
local userInputService = game:GetService("UserInputService")
local screenGui = Instance.new("ScreenGui")
local mainFrame = Instance.new("Frame")
local titleBar = Instance.new("Frame")
local titleText = Instance.new("TextLabel")
local minimizeButton = Instance.new("TextButton")
local currentPosFrame = Instance.new("Frame")
local currentPosLabel = Instance.new("TextLabel")
local posXLabel = Instance.new("TextLabel")
local posYLabel = Instance.new("TextLabel")
local posZLabel = Instance.new("TextLabel")
local saveButton = Instance.new("TextButton")
local savedTitle = Instance.new("TextLabel")
local container = Instance.new("ScrollingFrame")
local layout = Instance.new("UIListLayout")
local waypointNameBox = Instance.new("TextBox")

screenGui.Name = "WaypointSystem"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 280, 0, 400)
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -200)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.Position = UDim2.new(0, 0, 0, 0)
titleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

titleText.Name = "TitleText"
titleText.Size = UDim2.new(1, -40, 1, 0) 
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "Teleport"
titleText.TextColor3 = Color3.fromRGB(200, 200, 200)
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Font = Enum.Font.SourceSans
titleText.TextSize = 18
titleText.Parent = titleBar

minimizeButton.Name = "MinimizeButton"
minimizeButton.Size = UDim2.new(0, 30, 1, 0)
minimizeButton.Position = UDim2.new(1, -30, 0, 0)
minimizeButton.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
minimizeButton.Text = "-"
minimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255) 
minimizeButton.TextSize = 20
minimizeButton.Font = Enum.Font.SourceSansBold
minimizeButton.BorderSizePixel = 0
minimizeButton.Parent = titleBar 

currentPosFrame.Name = "CurrentPosFrame"
currentPosFrame.Size = UDim2.new(1, -20, 0, 80)
currentPosFrame.Position = UDim2.new(0, 10, 0, 40)
currentPosFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
currentPosFrame.BorderSizePixel = 0
currentPosFrame.Parent = mainFrame

currentPosLabel.Name = "CurrentPosLabel"
currentPosLabel.Size = UDim2.new(1, -20, 0, 20)
currentPosLabel.Position = UDim2.new(0, 10, 0, 5)
currentPosLabel.BackgroundTransparency = 1
currentPosLabel.Text = "Posición actual:"
currentPosLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
currentPosLabel.TextXAlignment = Enum.TextXAlignment.Left
currentPosLabel.Font = Enum.Font.SourceSans
currentPosLabel.TextSize = 14
currentPosLabel.Parent = currentPosFrame

posXLabel.Name = "PosXLabel"
posXLabel.Size = UDim2.new(0.3, -5, 0, 20)
posXLabel.Position = UDim2.new(0, 10, 0, 30)
posXLabel.BackgroundTransparency = 1
posXLabel.Text = "X: 0.00"
posXLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
posXLabel.TextXAlignment = Enum.TextXAlignment.Left
posXLabel.Font = Enum.Font.SourceSans
posXLabel.TextSize = 14
posXLabel.Parent = currentPosFrame

posYLabel.Name = "PosYLabel"
posYLabel.Size = UDim2.new(0.3, -5, 0, 20)
posYLabel.Position = UDim2.new(0.33, 0, 0, 30)
posYLabel.BackgroundTransparency = 1
posYLabel.Text = "Y: 0.00"
posYLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
posYLabel.TextXAlignment = Enum.TextXAlignment.Left
posYLabel.Font = Enum.Font.SourceSans
posYLabel.TextSize = 14
posYLabel.Parent = currentPosFrame

posZLabel.Name = "PosZLabel"
posZLabel.Size = UDim2.new(0.3, -5, 0, 20)
posZLabel.Position = UDim2.new(0.66, 0, 0, 30)
posZLabel.BackgroundTransparency = 1
posZLabel.Text = "Z: 0.00"
posZLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
posZLabel.TextXAlignment = Enum.TextXAlignment.Left
posZLabel.Font = Enum.Font.SourceSans
posZLabel.TextSize = 14
posZLabel.Parent = currentPosFrame

saveButton.Name = "SaveButton"
saveButton.Size = UDim2.new(1, -20, 0, 30)
saveButton.Position = UDim2.new(0, 10, 0, 125)
saveButton.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
saveButton.Text = "GUARDAR POSICIÓN"
saveButton.TextColor3 = Color3.fromRGB(200, 200, 200)
saveButton.Font = Enum.Font.SourceSansBold
saveButton.TextSize = 14
saveButton.BorderSizePixel = 0
saveButton.Parent = mainFrame

savedTitle.Name = "SavedTitle"
savedTitle.Size = UDim2.new(1, -20, 0, 20)
savedTitle.Position = UDim2.new(0, 10, 0, 165)
savedTitle.BackgroundTransparency = 1
savedTitle.Text = "Posiciones guardadas"
savedTitle.TextColor3 = Color3.fromRGB(150, 150, 150)
savedTitle.TextXAlignment = Enum.TextXAlignment.Left
savedTitle.Font = Enum.Font.SourceSans
savedTitle.TextSize = 14
savedTitle.Parent = mainFrame

waypointNameBox.Name = "WaypointNameBox"
waypointNameBox.Size = UDim2.new(1, -20, 0, 25)
waypointNameBox.Position = UDim2.new(0, 10, 0, 190)
waypointNameBox.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
waypointNameBox.BorderSizePixel = 0
waypointNameBox.PlaceholderText = "Nombre del punto..."
waypointNameBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
waypointNameBox.Text = ""
waypointNameBox.TextColor3 = Color3.fromRGB(200, 200, 200)
waypointNameBox.Font = Enum.Font.SourceSans
waypointNameBox.TextSize = 14
waypointNameBox.ClearTextOnFocus = false
waypointNameBox.Parent = mainFrame

container.Name = "Container"
container.Size = UDim2.new(1, -20, 0, 150)
container.Position = UDim2.new(0, 10, 0, 220)
container.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
container.BorderSizePixel = 0
container.CanvasSize = UDim2.new(0, 0, 0, 0)
container.ScrollBarThickness = 4
container.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 80)
container.AutomaticCanvasSize = Enum.AutomaticSize.Y
container.Parent = mainFrame

layout.Name = "Layout"
layout.Padding = UDim.new(0, 2)
layout.FillDirection = Enum.FillDirection.Vertical
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = container

local waypoints = {}
local isMinimized = false
local fullSize = mainFrame.Size
local allContents = {currentPosFrame, saveButton, savedTitle, waypointNameBox, container}

game:GetService("RunService").Heartbeat:Connect(function()
    local character = player.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        local pos = character.HumanoidRootPart.Position
        posXLabel.Text = string.format("X: %.2f", pos.X)
        posYLabel.Text = string.format("Y: %.2f", pos.Y)
        posZLabel.Text = string.format("Z: %.2f", pos.Z)
    end
end)

local function createWaypointButton(data)
    local waypointId = #waypoints
    
    local frame = Instance.new("Frame")
    local nameLabel = Instance.new("TextLabel")
    local tpButton = Instance.new("TextButton")
    local coordsLabel = Instance.new("TextLabel")
    
    frame.Name = "Waypoint_" .. waypointId
    frame.Size = UDim2.new(1, -5, 0, 45)
    frame.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    frame.BorderSizePixel = 0
    frame.Parent = container
    
    nameLabel.Name = "NameLabel"
    nameLabel.Size = UDim2.new(1, -50, 0, 20)
    nameLabel.Position = UDim2.new(0, 5, 0, 2)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = data.name
    nameLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Font = Enum.Font.SourceSans
    nameLabel.TextSize = 14
    nameLabel.Parent = frame
    
    coordsLabel.Name = "CoordsLabel"
    coordsLabel.Size = UDim2.new(1, -50, 0, 15)
    coordsLabel.Position = UDim2.new(0, 5, 0, 22)
    coordsLabel.BackgroundTransparency = 1
    coordsLabel.Text = string.format("X:%.1f Y:%.1f Z:%.1f", data.position.X, data.position.Y, data.position.Z)
    coordsLabel.TextColor3 = Color3.fromRGB(120, 120, 120)
    coordsLabel.TextXAlignment = Enum.TextXAlignment.Left
    coordsLabel.Font = Enum.Font.SourceSans
    coordsLabel.TextSize = 11
    coordsLabel.Parent = frame
    
    tpButton.Name = "TPButton"
    tpButton.Size = UDim2.new(0, 40, 0, 25)
    tpButton.Position = UDim2.new(1, -45, 0.5, -12)
    tpButton.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    tpButton.Text = "TP"
    tpButton.TextColor3 = Color3.fromRGB(180, 180, 180)
    tpButton.Font = Enum.Font.SourceSansBold
    tpButton.TextSize = 12
    tpButton.BorderSizePixel = 0
    tpButton.Parent = frame
    
    tpButton.MouseButton1Click:Connect(function()
        local character = player.Character
        if character and character:FindFirstChild("HumanoidRootPart") then
            character.HumanoidRootPart.CFrame = CFrame.new(data.position)
        end
    end)
    
    return frame
end

local function refreshWaypointList()
    for _, child in pairs(container:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    for i, wp in ipairs(waypoints) do
        createWaypointButton(wp)
    end
end

saveButton.MouseButton1Click:Connect(function()
    local name = waypointNameBox.Text
    if name == "" then
        name = "Punto " .. #waypoints + 1
    end
    
    local character = player.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        local position = character.HumanoidRootPart.Position
        table.insert(waypoints, {name = name, position = position})
        refreshWaypointList()
        waypointNameBox.Text = ""
    end
end)

userInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.S and userInputService:IsKeyDown(Enum.KeyCode.LeftAlt) then
        local character = player.Character
        if character and character:FindFirstChild("HumanoidRootPart") then
            local position = character.HumanoidRootPart.Position
            table.insert(waypoints, {name = "Rápido " .. #waypoints + 1, position = position})
            refreshWaypointList()
        end
    end
end)

minimizeButton.MouseButton1Click:Connect(function()
    if isMinimized then
        mainFrame.Size = fullSize
        for _, element in ipairs(allContents) do
            element.Visible = true
        end
        minimizeButton.Text = "-"
        isMinimized = false
    else
        fullSize = mainFrame.Size
        mainFrame.Size = UDim2.new(0, 280, 0, 30)
        for _, element in ipairs(allContents) do
            element.Visible = false
        end
        minimizeButton.Text = "+"
        isMinimized = true
    end
end)
