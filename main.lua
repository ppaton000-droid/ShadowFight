-- SHADOW FIGHT 2 GUI
-- Demo menu for your own Roblox game

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ShadowFightGUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(330, 350)
main.Position = UDim2.new(0.5, -165, 0.5, -175)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 23)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(150, 50, 255)
outline.Thickness = 2
outline.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = Color3.fromRGB(35, 20, 55)
header.Parent = main

Instance.new("UICorner", header).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -85, 1, 0)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "SHADOW FIGHT 2"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 19
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -42, 0, 7)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(130, 35, 65)
close.Font = Enum.Font.GothamBold
close.Parent = header

Instance.new("UICorner", close)

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(12, 65)
content.Size = UDim2.new(1, -24, 1, -77)
content.BackgroundTransparency = 1
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.Parent = content

local function createToggle(name)
    local enabled = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 43)
    button.BackgroundColor3 = Color3.fromRGB(40, 30, 55)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 15
    button.Text = name .. " : OFF"
    button.Parent = content

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 9)

    button.MouseButton1Click:Connect(function()
        enabled = not enabled

        button.Text = name .. (enabled and " : ON" or " : OFF")

        TweenService:Create(button, TweenInfo.new(0.2), {
            BackgroundColor3 = enabled
                and Color3.fromRGB(115, 40, 190)
                or Color3.fromRGB(40, 30, 55)
        }):Play()

        print(name, enabled)
    end)
end

createToggle("Combat Training")
createToggle("Auto Block Demo")
createToggle("Farm Training")
createToggle("Speed Training")

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 35)
minimize.Position = UDim2.new(1, -82, 0, 7)
minimize.Text = "-"
minimize.TextSize = 22
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.BackgroundColor3 = Color3.fromRGB(90, 40, 140)
minimize.Parent = header

Instance.new("UICorner", minimize)

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized

    TweenService:Create(main, TweenInfo.new(0.25), {
        Size = minimized
            and UDim2.fromOffset(330, 50)
            or UDim2.fromOffset(330, 350)
    }):Play()
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Window dragging
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging then
        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

            local delta = input.Position - dragStart

            main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("Shadow Fight GUI loaded!")
