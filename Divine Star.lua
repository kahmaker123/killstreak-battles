-- Divine Star Toggle UI Script
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Variables
local gspam = false
local spamConnection = nil

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DivineStarToggle"
screenGui.Parent = playerGui

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 200, 0, 100)
mainFrame.Position = UDim2.new(0, 50, 0, 50)
mainFrame.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
mainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.BorderSizePixel = 2
mainFrame.Parent = screenGui

-- Add corner rounding
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

-- Title Label
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 25)
titleLabel.Position = UDim2.new(0, 0, 0, 5)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "DIVINE STAR"
titleLabel.TextColor3 = Color3.fromRGB(153, 153, 153)
titleLabel.TextSize = 14
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = mainFrame

-- Toggle Button Frame
local toggleFrame = Instance.new("Frame")
toggleFrame.Name = "ToggleFrame"
toggleFrame.Size = UDim2.new(0, 120, 0, 40)
toggleFrame.Position = UDim2.new(0.5, -60, 0, 40)
toggleFrame.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
toggleFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
toggleFrame.BorderSizePixel = 3
toggleFrame.Parent = mainFrame

-- Add corner rounding to toggle
local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 20)
toggleCorner.Parent = toggleFrame

-- Toggle Slider
local toggleSlider = Instance.new("Frame")
toggleSlider.Name = "ToggleSlider"
toggleSlider.Size = UDim2.new(0, 30, 0, 30)
toggleSlider.Position = UDim2.new(0, 5, 0, 5)
toggleSlider.BackgroundColor3 = Color3.fromRGB(102, 102, 102)
toggleSlider.BorderColor3 = Color3.fromRGB(0, 0, 0)
toggleSlider.BorderSizePixel = 2
toggleSlider.Parent = toggleFrame

-- Add corner rounding to slider
local sliderCorner = Instance.new("UICorner")
sliderCorner.CornerRadius = UDim.new(0, 15)
sliderCorner.Parent = toggleSlider

-- Status Label
local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "StatusLabel"
statusLabel.Size = UDim2.new(1, 0, 0, 15)
statusLabel.Position = UDim2.new(0, 0, 1, -20)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "OFF"
statusLabel.TextColor3 = Color3.fromRGB(102, 102, 102)
statusLabel.TextSize = 12
statusLabel.Font = Enum.Font.GothamBold
statusLabel.Parent = mainFrame

-- Make frame draggable
local dragging = false
local dragStart = nil
local startPos = nil

mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

mainFrame.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

mainFrame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Tween configurations
local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

-- Toggle function
local function toggleDivineStar()
    gspam = not gspam
    
    if gspam then
        -- Turn ON
        local sliderTween = TweenService:Create(toggleSlider, tweenInfo, {
            Position = UDim2.new(0, 85, 0, 5),
            BackgroundColor3 = Color3.fromRGB(136, 136, 136)
        })
        
        local frameTween = TweenService:Create(toggleFrame, tweenInfo, {
            BackgroundColor3 = Color3.fromRGB(74, 74, 74)
        })
        
        local statusTween = TweenService:Create(statusLabel, tweenInfo, {
            TextColor3 = Color3.fromRGB(204, 204, 204)
        })
        
        sliderTween:Play()
        frameTween:Play()
        statusTween:Play()
        
        statusLabel.Text = "ON"
        
        -- Start the Divine Star spam
        spamConnection = RunService.Heartbeat:Connect(function()
            if gspam and player.Character and player.Character:FindFirstChild("Divine Star") then
                local divineStarTool = player.Character:FindFirstChild("Divine Star")
                if divineStarTool and divineStarTool:FindFirstChild("ClickClient") then
                    divineStarTool.ClickClient:FireServer()
                end
            end
        end)
        
    else
        -- Turn OFF
        local sliderTween = TweenService:Create(toggleSlider, tweenInfo, {
            Position = UDim2.new(0, 5, 0, 5),
            BackgroundColor3 = Color3.fromRGB(102, 102, 102)
        })
        
        local frameTween = TweenService:Create(toggleFrame, tweenInfo, {
            BackgroundColor3 = Color3.fromRGB(42, 42, 42)
        })
        
        local statusTween = TweenService:Create(statusLabel, tweenInfo, {
            TextColor3 = Color3.fromRGB(102, 102, 102)
        })
        
        sliderTween:Play()
        frameTween:Play()
        statusTween:Play()
        
        statusLabel.Text = "OFF"
        
        -- Stop the Divine Star spam
        if spamConnection then
            spamConnection:Disconnect()
            spamConnection = nil
        end
    end
end

-- Connect toggle button click
toggleFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        toggleDivineStar()
    end
end)

-- Add hover effects
toggleFrame.MouseEnter:Connect(function()
    local hoverTween = TweenService:Create(toggleFrame, TweenInfo.new(0.2), {
        Size = UDim2.new(0, 122, 0, 42)
    })
    hoverTween:Play()
end)

toggleFrame.MouseLeave:Connect(function()
    local hoverTween = TweenService:Create(toggleFrame, TweenInfo.new(0.2), {
        Size = UDim2.new(0, 120, 0, 40)
    })
    hoverTween:Play()
end)

-- Cleanup when player leaves
Players.PlayerRemoving:Connect(function(leavingPlayer)
    if leavingPlayer == player then
        gspam = false
        if spamConnection then
            spamConnection:Disconnect()
        end
    end
end)
