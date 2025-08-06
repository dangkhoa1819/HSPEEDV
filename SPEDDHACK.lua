-- VHACK GUI by LongNoob92
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local RunService = game:GetService("RunService")

-- GUI Container
local gui = Instance.new("ScreenGui", PlayerGui)
gui.Name = "VHACK_GUI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Toggle Button
local toggleBtn = Instance.new("TextButton", gui)
toggleBtn.Text = "VHACK"
toggleBtn.Size = UDim2.new(0, 80, 0, 40)
toggleBtn.Position = UDim2.new(0, 20, 0.5, -20)
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
toggleBtn.TextColor3 = Color3.new(1, 1, 1)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 20
toggleBtn.AutoButtonColor = true
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", toggleBtn).Color = Color3.new(1, 1, 1)

-- Main Frame
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 300, 0, 250)
frame.Position = UDim2.new(0.5, -150, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
frame.Visible = false
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", frame).Color = Color3.new(1, 1, 1)

-- Close Button
local closeBtn = Instance.new("TextButton", frame)
closeBtn.Text = "X"
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 20
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)

-- Tab Buttons
local tabs = {"Yourself", "Others"}
local currentTab = "Yourself"
local tabButtons = {}

for i, name in ipairs(tabs) do
	local btn = Instance.new("TextButton", frame)
	btn.Size = UDim2.new(0, 100, 0, 30)
	btn.Position = UDim2.new(0, 10 + (i - 1) * 110, 0, 45)
	btn.Text = name
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 14
	btn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
	btn.TextColor3 = Color3.new(1, 1, 1)
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	tabButtons[name] = btn
end

-- Your Tab Content
local yourFrame = Instance.new("Frame", frame)
yourFrame.Size = UDim2.new(1, -20, 1, -90)
yourFrame.Position = UDim2.new(0, 10, 0, 85)
yourFrame.BackgroundTransparency = 1

local speedLabel = Instance.new("TextLabel", yourFrame)
speedLabel.Text = "Speed: 16"
speedLabel.Position = UDim2.new(0, 0, 0, 0)
speedLabel.Size = UDim2.new(0, 150, 0, 25)
speedLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextSize = 16
speedLabel.BackgroundTransparency = 1

local speedDown = Instance.new("TextButton", yourFrame)
speedDown.Text = "-"
speedDown.Position = UDim2.new(0, 160, 0, 0)
speedDown.Size = UDim2.new(0, 30, 0, 25)
speedDown.Font = Enum.Font.GothamBold
speedDown.TextSize = 18
speedDown.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
speedDown.TextColor3 = Color3.new(1, 1, 1)

local speedUp = speedDown:Clone()
speedUp.Text = "+"
speedUp.Position = UDim2.new(0, 200, 0, 0)
speedUp.Parent = yourFrame

local flyToggle = Instance.new("TextButton", yourFrame)
flyToggle.Text = "Fly: OFF"
flyToggle.Size = UDim2.new(0, 120, 0, 30)
flyToggle.Position = UDim2.new(0, 0, 0, 40)
flyToggle.Font = Enum.Font.GothamBold
flyToggle.TextSize = 16
flyToggle.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
flyToggle.TextColor3 = Color3.new(1, 1, 1)

-- Other Tab Content
local otherFrame = yourFrame:Clone()
otherFrame.Parent = frame
otherFrame.Visible = false

local nameBox = Instance.new("TextBox", otherFrame)
nameBox.PlaceholderText = "Enter username"
nameBox.Size = UDim2.new(0, 200, 0, 25)
nameBox.Position = UDim2.new(0, 0, 0, 0)
nameBox.TextSize = 14
nameBox.Text = ""
nameBox.BackgroundColor3 = Color3.fromRGB(90, 90, 90)
nameBox.TextColor3 = Color3.new(1, 1, 1)

local confirmBtn = Instance.new("TextButton", otherFrame)
confirmBtn.Text = "OK"
confirmBtn.Size = UDim2.new(0, 40, 0, 25)
confirmBtn.Position = UDim2.new(0, 210, 0, 0)
confirmBtn.Visible = false
confirmBtn.Font = Enum.Font.GothamBold
confirmBtn.TextSize = 14
confirmBtn.BackgroundColor3 = Color3.fromRGB(70, 255, 70)
confirmBtn.TextColor3 = Color3.new(0, 0, 0)

local otherSpeedLabel = speedLabel:Clone()
otherSpeedLabel.Text = "Speed: 0"
otherSpeedLabel.Position = UDim2.new(0, 0, 0, 40)
otherSpeedLabel.Parent = otherFrame

local otherSpeedDown = speedDown:Clone()
otherSpeedDown.Position = UDim2.new(0, 160, 0, 40)
otherSpeedDown.Parent = otherFrame
otherSpeedDown.Visible = false

local otherSpeedUp = speedUp:Clone()
otherSpeedUp.Position = UDim2.new(0, 200, 0, 40)
otherSpeedUp.Parent = otherFrame
otherSpeedUp.Visible = false

-- Logic

local currentSpeed = 16
local flyEnabled = false

speedUp.MouseButton1Click:Connect(function()
	currentSpeed += 5
	LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = currentSpeed
	speedLabel.Text = "Speed: " .. currentSpeed
end)

speedDown.MouseButton1Click:Connect(function()
	currentSpeed = math.max(0, currentSpeed - 5)
	LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = currentSpeed
	speedLabel.Text = "Speed: " .. currentSpeed
end)

flyToggle.MouseButton1Click:Connect(function()
	flyEnabled = not flyEnabled
	flyToggle.Text = "Fly: " .. (flyEnabled and "ON" or "OFF")
end)

RunService.RenderStepped:Connect(function()
	if flyEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
		LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0, 20, 0)
	end
end)

nameBox:GetPropertyChangedSignal("Text"):Connect(function()
	local found = Players:FindFirstChild(nameBox.Text)
	confirmBtn.Visible = found ~= nil
	otherSpeedDown.Visible = found ~= nil
	otherSpeedUp.Visible = found ~= nil
end)

confirmBtn.MouseButton1Click:Connect(function()
	local target = Players:FindFirstChild(nameBox.Text)
	if target and target.Character then
		local hum = target.Character:FindFirstChildOfClass("Humanoid")
		if hum then
			otherSpeedDown.MouseButton1Click:Connect(function()
				hum.WalkSpeed = math.max(0, hum.WalkSpeed - 5)
				otherSpeedLabel.Text = "Speed: " .. math.floor(hum.WalkSpeed)
			end)
			otherSpeedUp.MouseButton1Click:Connect(function()
				hum.WalkSpeed = hum.WalkSpeed + 5
				otherSpeedLabel.Text = "Speed: " .. math.floor(hum.WalkSpeed)
			end)
		end
	end
end)

-- Tab switch
for name, btn in pairs(tabButtons) do
	btn.MouseButton1Click:Connect(function()
		currentTab = name
		yourFrame.Visible = name == "Yourself"
		otherFrame.Visible = name == "Others"
	end)
end

-- Animation
toggleBtn.MouseButton1Click:Connect(function()
	toggleBtn.Visible = false
	frame.Visible = true
	frame.Position = UDim2.new(0.5, -150, 0.5, -300)
	TweenService:Create(frame, TweenInfo.new(0.4), {
		Position = UDim2.new(0.5, -150, 0.5, -125)
	}):Play()
end)

closeBtn.MouseButton1Click:Connect(function()
	TweenService:Create(frame, TweenInfo.new(0.4), {
		Position = UDim2.new(0.5, -150, 0.5, -300)
	}):Play()
	task.wait(0.4)
	frame.Visible = false
	toggleBtn.Visible = true
end)