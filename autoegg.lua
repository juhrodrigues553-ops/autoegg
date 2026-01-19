-- 🥚 Auto Open Egg Menu (Tudo movível)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

-- Proteção
if game.CoreGui:FindFirstChild("AutoEggGui") then
	game.CoreGui.AutoEggGui:Destroy()
end

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AutoEggGui"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false


local ToggleButton = Instance.new("TextButton")
ToggleButton.Parent = ScreenGui
ToggleButton.Size = UDim2.new(0,150,0,40)
ToggleButton.Position = UDim2.new(0.05,0,0.05,0)
ToggleButton.Text = "🥚 Auto Egg"
ToggleButton.BackgroundColor3 = Color3.fromRGB(60,60,90)
ToggleButton.TextColor3 = Color3.fromRGB(255,255,255)
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextSize = 18
ToggleButton.BorderSizePixel = 0
Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(0,8)


local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0,260,0,150)
Frame.Position = UDim2.new(0.05,0,0.15,0)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
Frame.Visible = false
Frame.BorderSizePixel = 0
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0,10)

-- Título (drag do menu)
local Title = Instance.new("TextLabel")
Title.Parent = Frame
Title.Size = UDim2.new(1,0,0,35)
Title.BackgroundTransparency = 1
Title.Text = "Auto Open Egg"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18

-- Botão Auto
local AutoButton = Instance.new("TextButton")
AutoButton.Parent = Frame
AutoButton.Size = UDim2.new(1,-20,0,40)
AutoButton.Position = UDim2.new(0,10,0,60)
AutoButton.Text = "Auto Open Egg: OFF"
AutoButton.BackgroundColor3 = Color3.fromRGB(80,80,80)
AutoButton.TextColor3 = Color3.fromRGB(255,255,255)
AutoButton.Font = Enum.Font.SourceSansBold
AutoButton.TextSize = 16
AutoButton.BorderSizePixel = 0
Instance.new("UICorner", AutoButton).CornerRadius = UDim.new(0,8)


ToggleButton.Activated:Connect(function()
	Frame.Visible = not Frame.Visible
end)


local autoOpen = false

local function buyEgg()
	local args = {
		"Buy",
		"Eggs",
		"Christmas Tier 4",
		false
	}
	workspace:WaitForChild("__REMOTES")
		:WaitForChild("Game")
		:WaitForChild("Shop")
		:InvokeServer(unpack(args))
end

AutoButton.Activated:Connect(function()
	autoOpen = not autoOpen
	AutoButton.Text = "Auto Open Egg: " .. (autoOpen and "ON" or "OFF")

	if autoOpen then
		task.spawn(function()
			while autoOpen do
				pcall(buyEgg)
				task.wait(1)
			end
		end)
	end
end)


local function makeDraggable(gui, dragPart)
	local dragging = false
	local dragStart, startPos

	dragPart.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = gui.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	dragPart.InputChanged:Connect(function(input)
		if dragging and (
			input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch
		) then
			local delta = input.Position - dragStart
			gui.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end


makeDraggable(Frame, Title)         -- arrasta o menu pelo título
makeDraggable(ToggleButton, ToggleButton) -- arrasta o botão
