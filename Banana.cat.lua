--// 🍌 BananaCat Hub - Unlimited Key System
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local KEY = "BananaCat-Loader.lua.hub.prem🍌 🍌🔑"
local LOADER = "https://raw.githubusercontent.com/ArisVy/Aris-Hub/refs/heads/main/BananaCat-Loader.lua"

local gui = Instance.new("ScreenGui")
gui.Name = "BananaCatKey"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 430, 0, 235)
main.Position = UDim2.new(0.5, -215, 0.5, -117)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 18)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 190, 45)
stroke.Thickness = 2
stroke.Parent = main

--// Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -30, 0, 45)
title.Position = UDim2.new(0, 15, 0, 15)
title.BackgroundTransparency = 1
title.Text = "🍌 BananaCat Hub"
title.TextColor3 = Color3.fromRGB(255, 205, 65)
title.TextSize = 25
title.Font = Enum.Font.GothamBold
title.Parent = main

--// Subtitle
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -30, 0, 25)
subtitle.Position = UDim2.new(0, 15, 0, 53)
subtitle.BackgroundTransparency = 1
subtitle.Text = "🔑 Enter your premium key"
subtitle.TextColor3 = Color3.fromRGB(175, 175, 185)
subtitle.TextSize = 13
subtitle.Font = Enum.Font.Gotham
subtitle.Parent = main

--// Input
local input = Instance.new("TextBox")
input.Size = UDim2.new(1, -40, 0, 48)
input.Position = UDim2.new(0, 20, 0, 88)
input.BackgroundColor3 = Color3.fromRGB(40, 40, 47)
input.PlaceholderText = "Nhập key..."
input.PlaceholderColor3 = Color3.fromRGB(125, 125, 135)
input.Text = ""
input.TextColor3 = Color3.fromRGB(255, 255, 255)
input.TextSize = 13
input.Font = Enum.Font.Gotham
input.ClearTextOnFocus = false
input.Parent = main

Instance.new("UICorner", input).CornerRadius = UDim.new(0, 11)

--// Đồng ý
local accept = Instance.new("TextButton")
accept.Size = UDim2.new(1, -40, 0, 45)
accept.Position = UDim2.new(0, 20, 0, 147)
accept.BackgroundColor3 = Color3.fromRGB(55, 190, 105)
accept.Text = "✓ ĐỒNG Ý"
accept.TextColor3 = Color3.fromRGB(255, 255, 255)
accept.TextSize = 15
accept.Font = Enum.Font.GothamBold
accept.Parent = main

Instance.new("UICorner", accept).CornerRadius = UDim.new(0, 11)

--// Status
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -30, 0, 25)
status.Position = UDim2.new(0, 15, 0, 198)
status.BackgroundTransparency = 1
status.Text = "● Vui lòng nhập key"
status.TextColor3 = Color3.fromRGB(160, 160, 170)
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.Parent = main

--// Hover
accept.MouseEnter:Connect(function()
	TweenService:Create(
		accept,
		TweenInfo.new(0.15),
		{BackgroundColor3 = Color3.fromRGB(70, 215, 120)}
	):Play()
end)

accept.MouseLeave:Connect(function()
	TweenService:Create(
		accept,
		TweenInfo.new(0.15),
		{BackgroundColor3 = Color3.fromRGB(55, 190, 105)}
	):Play()
end)

--// Verify
accept.MouseButton1Click:Connect(function()
	if input.Text == KEY then

		status.Text = "✓ Key hợp lệ!"
		status.TextColor3 = Color3.fromRGB(80, 220, 120)

		task.wait(0.5)

		gui:Destroy()

		--// Load BananaCat
		loadstring(game:HttpGet(LOADER))()

	else

		status.Text = "✕ Key không hợp lệ!"
		status.TextColor3 = Color3.fromRGB(255, 80, 80)

		input.Text = ""

	end
end)
