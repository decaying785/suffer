-- Headless & Korblox GUI Script
-- Place in LocalScript

local player = game:GetService("Players").LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local tweenService = game:GetService("TweenService")
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "HeadlessKorbloxGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Blur Effect
local blur = Instance.new("BlurEffect")
blur.Size = 0
blur.Parent = game:GetService("Lighting")

-- Initial blur animation
local blurTween = tweenService:Create(blur, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {Size = 24})
blurTween:Play()

-- SUFFER Text
local sufferText = Instance.new("TextLabel")
sufferText.Name = "SufferText"
sufferText.Size = UDim2.new(0, 400, 0, 100)
sufferText.Position = UDim2.new(0.5, -200, 0.5, -50)
sufferText.BackgroundTransparency = 1
sufferText.Text = "SUFFER"
sufferText.TextColor3 = Color3.fromRGB(139, 0, 0) -- Dark red
sufferText.TextStrokeTransparency = 0
sufferText.TextStrokeColor3 = Color3.fromRGB(50, 0, 0)
sufferText.Font = Enum.Font.GothamBold
sufferText.TextSize = 72
sufferText.TextTransparency = 1
sufferText.Parent = screenGui

-- Elegant fade in for SUFFER
local textTween = tweenService:Create(sufferText, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0})
textTween:Play()

-- Wait then fade out
task.wait(2)
local textFadeOut = tweenService:Create(sufferText, TweenInfo.new(0.8), {TextTransparency = 1})
textFadeOut:Play()
textFadeOut.Completed:Wait()
sufferText:Destroy()

-- Remove blur
local blurOut = tweenService:Create(blur, TweenInfo.new(0.5), {Size = 0})
blurOut:Play()
blurOut.Completed:Connect(function()
    blur:Destroy()
end)

-- Main Frame (Dark Red)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 200)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
mainFrame.BorderSizePixel = 0
mainFrame.BackgroundTransparency = 1
mainFrame.Parent = screenGui

-- Corner radius
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

-- Stroke/Glow
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(139, 0, 0)
stroke.Thickness = 2
stroke.Parent = mainFrame

-- Shadow
local shadow = Instance.new("ImageLabel")
shadow.Name = "Shadow"
shadow.AnchorPoint = Vector2.new(0.5, 0.5)
shadow.BackgroundTransparency = 1
shadow.Position = UDim2.new(0.5, 0, 0.5, 4)
shadow.Size = UDim2.new(1, 24, 1, 24)
shadow.ZIndex = -1
shadow.Image = "rbxassetid://1316045217"
shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
shadow.ImageTransparency = 0.6
shadow.Parent = mainFrame

-- Title
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 10)
title.BackgroundTransparency = 1
title.Text = "Avatar Editor"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 24
title.Parent = mainFrame

-- Headless Button
local headlessBtn = Instance.new("TextButton")
headlessBtn.Name = "HeadlessBtn"
headlessBtn.Size = UDim2.new(0.8, 0, 0, 45)
headlessBtn.Position = UDim2.new(0.1, 0, 0.35, 0)
headlessBtn.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
headlessBtn.Text = "Headless"
headlessBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
headlessBtn.Font = Enum.Font.GothamSemibold
headlessBtn.TextSize = 18
headlessBtn.BorderSizePixel = 0
headlessBtn.Parent = mainFrame

local headlessCorner = Instance.new("UICorner")
headlessCorner.CornerRadius = UDim.new(0, 8)
headlessCorner.Parent = headlessBtn

-- Korblox Button
local korbloxBtn = Instance.new("TextButton")
korbloxBtn.Name = "KorbloxBtn"
korbloxBtn.Size = UDim2.new(0.8, 0, 0, 45)
korbloxBtn.Position = UDim2.new(0.1, 0, 0.65, 0)
korbloxBtn.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
korbloxBtn.Text = "Korblox"
korbloxBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
korbloxBtn.Font = Enum.Font.GothamSemibold
korbloxBtn.TextSize = 18)
korbloxBtn.BorderSizePixel = 0
korbloxBtn.Parent = mainFrame

local korbloxCorner = Instance.new("UICorner")
korbloxCorner.CornerRadius = UDim.new(0, 8)
korbloxCorner.Parent = korbloxBtn

-- Hover effects
local function setupButtonHover(btn)
    btn.MouseEnter:Connect(function()
        tweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(139, 0, 0)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        tweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(100, 0, 0)}):Play()
    end)
end

setupButtonHover(headlessBtn)
setupButtonHover(korbloxBtn)

-- Fade in main frame
tweenService:Create(mainFrame, TweenInfo.new(0.5), {BackgroundTransparency = 0.1}):Play()

-- Functions
local function makeHeadless(character)
    local head = character:WaitForChild("Head")
    head.Transparency = 1
    local face = head:FindFirstChild("face")
    if face then face.Transparency = 1 end
end

local function applyKorblox(character)
    local leftLeg = character:FindFirstChild("Left Leg") or character:FindFirstChild("LeftLeg")
    if leftLeg then
        leftLeft:Destroy()
    end
    
    -- Create Korblox leg
    local korbloxLeg = Instance.new("Part")
    korbloxLeg.Name = "KorbloxLeftLeg"
    korbloxLeg.Size = Vector3.new(1, 2, 1)
    korbloxLeg.CFrame = character:WaitForChild("HumanoidRootPart").CFrame * CFrame.new(-0.5, -1.5, 0)
    korbloxLeg.Anchored = false
    korbloxLeg.CanCollide = false
    korbloxLeg.Parent = character
    
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshId = "rbxassetid://5596948381" -- Korblox mesh
    mesh.TextureId = "rbxassetid://5596949115"
    mesh.Scale = Vector3.new(1.05, 1.05, 1.05)
    mesh.Parent = korbloxLeg
    
    local weld = Instance.new("Weld")
    weld.Part0 = character:WaitForChild("HumanoidRootPart")
    weld.Part1 = korbloxLeg
    weld.C0 = CFrame.new(-0.5, -1.5, 0)
    weld.Parent = korbloxLeg
    end

-- Button connections
headlessBtn.MouseButton1Click:Connect(function()
    if player.Character then
        makeHeadless(player.Character)
    end
    player.CharacterAdded:Connect(makeHeadless)
end)

korbloxBtn.MouseButton1Click:Connect(function()
    if player.Character then
        applyKorblox(player.Character)
    end
    player.CharacterAdded:Connect(applyKorblox)
end)

-- Toggle GUI with LeftCtrl
local guiVisible = true
userInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.LeftControl and not gameProcessed then
        guiVisible = not guiVisible
        mainFrame.Visible = guiVisible
    end
end)

-- Apply to current character if exists
if player.Character then
    -- Apply both
end
