-- -Vanzz- Mobile Hack Δ 2026 V6 FINAL - WalkSpeed Anti-Error + Semua Fitur Persistent
-- WalkSpeed loop anti-reset, mobil bisa dinaikin & dikemudi

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

-- Persistent settings
getgenv().VanzSettings = {
    WalkSpeed = 16,
    InfiniteJump = false,
    Noclip = false,
    Fly = false,
    ESP = false,
    KillAura = false,
    Fullbright = false,
}

local espGuis = {}
local espConnection
local flyAlignPos, flyAlignOri, flyConnection
local walkspeedLoop

-- ScreenGui (sama kayak sebelumnya)
local sg = Instance.new("ScreenGui")
sg.Name = "VanzV6Final"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.Parent = game:GetService("CoreGui")

-- Main Frame (sama)
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0.85, 0)
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -mainFrame.AbsoluteSize.Y/2)
mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = Color3.fromRGB(255, 80, 80)
mainFrame.Parent = sg

-- Title Bar
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 45)
titleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
titleBar.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -60, 1, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "-Vanzz- V6 FINAL Δ - WalkSpeed Fix"
titleLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextSize = 18
titleLabel.Parent = titleBar

local minButton = Instance.new("TextButton")
minButton.Size = UDim2.new(0, 40, 0, 40)
minButton.Position = UDim2.new(1, -45, 0, 2)
minButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
minButton.Text = "-"
minButton.TextColor3 = Color3.new(1,1,1)
minButton.Font = Enum.Font.GothamBold
minButton.TextSize = 26
minButton.Parent = titleBar

-- Logo minimize (sama)
local logoIcon = Instance.new("TextButton")
logoIcon.Size = UDim2.new(0, 55, 0, 55)
logoIcon.Position = UDim2.new(0, 8, 0, 8)
logoIcon.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
logoIcon.Text = "VΔ"
logoIcon.TextColor3 = Color3.new(1,1,1)
logoIcon.Font = Enum.Font.GothamBlack
logoIcon.TextSize = 32
logoIcon.Visible = false
logoIcon.Parent = sg

-- Minimize logic (sama)
local isMinimized = false
minButton.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    mainFrame.Visible = not isMinimized
    logoIcon.Visible = isMinimized
end)

logoIcon.MouseButton1Click:Connect(function()
    isMinimized = false
    mainFrame.Visible = true
    logoIcon.Visible = false
end)

-- Drag + clamp (sama)
local dragging, dragStart, startPos
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        local newPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        local screen = sg.AbsoluteSize
        local fSize = mainFrame.AbsoluteSize
        local x = math.clamp(newPos.X.Offset, 0, screen.X - fSize.X)
        local y = math.clamp(newPos.Y.Offset, 0, screen.Y - fSize.Y)
        mainFrame.Position = UDim2.new(0, x, 0, y)
    end
end)

-- ScrollingFrame
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1, -10, 1, -55)
scrollFrame.Position = UDim2.new(0, 5, 0, 50)
scrollFrame.BackgroundTransparency = 1
scrollFrame.ScrollBarThickness = 6
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 1800)
scrollFrame.Parent = mainFrame

local uiList = Instance.new("UIListLayout")
uiList.Padding = UDim.new(0, 10)
uiList.SortOrder = Enum.SortOrder.LayoutOrder
uiList.Parent = scrollFrame

-- Fungsi toggle & button (sama)
local function addToggle(name, callback)
    local tog = Instance.new("Frame")
    tog.Size = UDim2.new(1, -10, 0, 55)
    tog.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    tog.Parent = scrollFrame
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.65, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = Color3.new(1,1,1)
    lbl.TextSize = 16
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = tog
    
    local togBtn = Instance.new("TextButton")
    togBtn.Size = UDim2.new(0, 70, 0, 40)
    togBtn.Position = UDim2.new(1, -80, 0.5, -20)
    togBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    togBtn.Text = "OFF"
    togBtn.TextColor3 = Color3.new(1,0,0)
    togBtn.Font = Enum.Font.GothamBold
    togBtn.TextSize = 18
    togBtn.Parent = tog
    
    local state = false
    togBtn.MouseButton1Click:Connect(function()
        state = not state
        togBtn.Text = state and "ON" or "OFF"
        togBtn.BackgroundColor3 = state and Color3.fromRGB(0, 220, 0) or Color3.fromRGB(80, 80, 80)
        togBtn.TextColor3 = state and Color3.new(0,0,0) or Color3.new(1,0,0)
        callback(state)
    end)
end

local function addButton(name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 60)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    btn.Text = name
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 18
    btn.Parent = scrollFrame
    btn.MouseButton1Click:Connect(callback)
end

-- WalkSpeed Anti-Error (loop force + connection)
addToggle("WalkSpeed 160", function(state)
    VanzSettings.WalkSpeed = state and 160 or 16
end)

-- Loop force WalkSpeed tiap 0.1 detik (anti-reset game)
walkspeedLoop = RunService.Heartbeat:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        local hum = LocalPlayer.Character.Humanoid
        if hum.WalkSpeed ~= VanzSettings.WalkSpeed then
            hum.WalkSpeed = VanzSettings.WalkSpeed
        end
    end
end)

-- Apply ulang pas respawn
LocalPlayer.CharacterAdded:Connect(function(char)
    wait(0.5)
    local hum = char:WaitForChild("Humanoid")
    hum.WalkSpeed = VanzSettings.WalkSpeed
    
    -- Noclip kalau aktif
    if VanzSettings.Noclip then
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

-- Infinite Jump
addToggle("Infinite Jump", function(state)
    VanzSettings.InfiniteJump = state
end)

UserInputService.JumpRequest:Connect(function()
    if VanzSettings.InfiniteJump and LocalPlayer.Character then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

-- Noclip
addToggle("Noclip", function(state)
    VanzSettings.Noclip = state
end)

RunService.Stepped:Connect(function()
    if VanzSettings.Noclip and LocalPlayer.Character then
        for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

-- Fly V2
addToggle("Fly V2", function(state)
    VanzSettings.Fly = state
    if state then
        local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        flyAlignPos = Instance.new("AlignPosition")
        flyAlignPos.MaxForce = 1e9
        flyAlignPos.Responsiveness = 200
        flyAlignPos.Parent = root
        
        flyAlignOri = Instance.new("AlignOrientation")
        flyAlignOri.MaxTorque = 1e9
        flyAlignOri.Responsiveness = 200
        flyAlignOri.Parent = root
        
        flyConnection = RunService.RenderStepped:Connect(function()
            if not VanzSettings.Fly then
                flyAlignPos:Destroy()
                flyAlignOri:Destroy()
                if flyConnection then flyConnection:Disconnect() end
                return
            end
            
            local cam = workspace.CurrentCamera
            local moveDir = Vector3.new(0,0,0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0,1,0) end
            
            flyAlignPos.Position = root.Position + moveDir * 80
            flyAlignOri.CFrame = cam.CFrame
        end)
    end
end)

-- ESP
addToggle("ESP + HP", function(state)
    VanzSettings.ESP = state
    if state then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                local bb = Instance.new("BillboardGui")
                bb.Adornee = p.Character.Head
                bb.Size = UDim2.new(0, 100, 0, 30)
                bb.StudsOffset = Vector3.new(0,3,0)
                bb.AlwaysOnTop = true
                bb.Parent = p.Character.Head
                
                local txt = Instance.new("TextLabel", bb)
                txt.Size = UDim2.new(1,0,1,0)
                txt.BackgroundTransparency = 1
                txt.TextScaled = true
                txt.TextColor3 = Color3.fromRGB(255,0,0)
                txt.Font = Enum.Font.GothamBold
                
                local function updateHP()
                    if p.Character and p.Character:FindFirstChild("Humanoid") then
                        txt.Text = p.Name .. " | " .. math.floor(p.Character.Humanoid.Health)
                    else
                        txt.Text = p.Name .. " | DEAD"
                    end
                end
                updateHP()
                p.Character.Humanoid.HealthChanged:Connect(updateHP)
                
                table.insert(espGuis, bb)
            end
        end
        
        espConnection = Players.PlayerAdded:Connect(function(p)
            p.CharacterAdded:Connect(function(char)
                wait(1)
                if char:FindFirstChild("Head") then
                    local bb = Instance.new("BillboardGui")
                    bb.Adornee = char.Head
                    bb.Size = UDim2.new(0, 100, 0, 30)
                    bb.StudsOffset = Vector3.new(0,3,0)
                    bb.AlwaysOnTop = true
                    bb.Parent = char.Head
                    
                    local txt = Instance.new("TextLabel", bb)
                    txt.Size = UDim2.new(1,0,1,0)
                    txt.BackgroundTransparency = 1
                    txt.TextScaled = true
                    txt.TextColor3 = Color3.fromRGB(255,0,0)
                    txt.Font = Enum.Font.GothamBold
                    txt.Text = p.Name .. " | " .. math.floor(p.Character.Humanoid.Health or 100)
                    
                    table.insert(espGuis, bb)
                end
            end)
        end)
    else
        for _, gui in pairs(espGuis) do
            if gui then gui:Destroy() end
        end
        espGuis = {}
        if espConnection then espConnection:Disconnect() end
    end
end)

-- Kill Aura
addToggle("Kill Aura Radius 28", function(state)
    VanzSettings.KillAura = state
end)

spawn(function()
    while true do
        task.wait(0.1)
        if VanzSettings.KillAura and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local dist = (LocalPlayer.Character.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude
                    if dist <= 28 then
                        p.Character.Humanoid.Health = 0
                    end
                end
            end
        end
    end
end)

-- Fullbright
addToggle("Fullbright", function(state)
    VanzSettings.Fullbright = state
    Lighting.Brightness = state and 18 or 1
    Lighting.GlobalShadows = not state
end)

-- Spawn Mobil V5 (bisa dinaikin & dikemudi)
addButton("Spawn Mobil & Naik Otomatis", function()
    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not root then print("[-Vanzz-] Karakter ga ada!") return end
    
    local car = Instance.new("Model")
    car.Name = "VanzCarV6"
    car.Parent = workspace
    
    local body = Instance.new("Part")
    body.Name = "Body"
    body.Size = Vector3.new(8, 3, 14)
    body.Position = root.Position + Vector3.new(0, 5, -10)
    body.Anchored = false
    body.CanCollide = true
    body.CustomPhysicalProperties = PhysicalProperties.new(5, 0.3, 0.5, 1, 1)
    body.Color = Color3.fromRGB(200, 0, 0)
    body.Material = Enum.Material.Neon
    body.Parent = car
    
    local seat = Instance.new("VehicleSeat")
    seat.Name = "DriverSeat"
    seat.Size = Vector3.new(2, 1, 2)
    seat.Position = body.Position + Vector3.new(0, 1.5, 2)
    seat.Orientation = Vector3.new(0, 180, 0)
    seat.Anchored = false
    seat.MaxSpeed = 120
    seat.Torque = 30000
    seat.TurnSpeed = 20
    seat.Parent = car
    
    local weldSeat = Instance.new("WeldConstraint")
    weldSeat.Part0 = body
    weldSeat.Part1 = seat
    weldSeat.Parent = seat
    
    local wheelPositions = {
        Vector3.new(-4, -1.5, 5),
        Vector3.new(4, -1.5, 5),
        Vector3.new(-4, -1.5, -5),
        Vector3.new(4, -1.5, -5)
    }
    
    for i, pos in ipairs(wheelPositions) do
        local wheel = Instance.new("Part")
        wheel.Name = "Wheel" .. i
        wheel.Size = Vector3.new(2.5, 2.5, 1)
        wheel.Shape = Enum.PartType.Cylinder
        wheel.Orientation = Vector3.new(0, 0, 90)
        wheel.Color = Color3.fromRGB(20, 20, 20)
        wheel.Material = Enum.Material.Metal
        wheel.CanCollide = true
        wheel.CustomPhysicalProperties = PhysicalProperties.new(1, 0.7, 0.5, 1, 1)
        wheel.Position = body.Position + pos
        wheel.Parent = car
        
        local weldWheel = Instance.new("WeldConstraint")
        weldWheel.Part0 = body
        weldWheel.Part1 = wheel
        weldWheel.Parent = wheel
    end
    
    wait(0.3)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.Sit = true
        seat:Sit(LocalPlayer.Character.Humanoid)
        print("[-Vanzz-] Mobil V6 spawned! Naik otomatis. Gas W, rem S, belok A/D. Kalau ga gerak, coba duduk manual di seat.")
    end
end)

print("[-Vanzz-] V6 FINAL Loaded! WalkSpeed sekarang anti-error (loop force), semua fitur ga ilang lagi, mobil bisa dinaikin & dikemudi bro!")

-- Anti-lag
spawn(function()
    while task.wait(12) do collectgarbage("collect") end
end)