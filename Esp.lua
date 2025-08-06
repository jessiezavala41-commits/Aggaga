local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- Create Key Input GUI
local keyGui = Instance.new("ScreenGui", game.CoreGui)
keyGui.Name = "KeyGui"
keyGui.ResetOnSpawn = false

local frame = Instance.new("Frame", keyGui)
frame.Size = UDim2.new(0, 300, 0, 150)
frame.Position = UDim2.new(0.5, -150, 0.5, -75)
frame.BackgroundColor3 = Color3.fromRGB(35,35,35)
frame.BorderSizePixel = 0

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0,0,0,0)
title.Text = "Enter Key"
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 22

local input = Instance.new("TextBox", frame)
input.Size = UDim2.new(1, -20, 0, 40)
input.Position = UDim2.new(0, 10, 0, 40)
input.PlaceholderText = "••••••"
input.Text = ""
input.Font = Enum.Font.Gotham
input.TextSize = 18
input.TextColor3 = Color3.new(1,1,1)
input.BackgroundColor3 = Color3.fromRGB(50,50,50)
input.TextXAlignment = Enum.TextXAlignment.Center

local button = Instance.new("TextButton", frame)
button.Size = UDim2.new(0.5, -15, 0, 35)
button.Position = UDim2.new(0.25, 0, 0, 90)
button.Text = "Submit"
button.Font = Enum.Font.Gotham
button.TextSize = 18
button.TextColor3 = Color3.new(1,1,1)
button.BackgroundColor3 = Color3.fromRGB(60,130,200)

button.MouseButton1Click:Connect(function()
	if input.Text == "fusion" then
		keyGui:Destroy()
		loadEspGui()
	else
		title.Text = "Wrong Key!"
		wait(1)
		title.Text = "Enter Key"
		input.Text = ""
	end
end)

-- Function to load ESP GUI after correct key
function loadEspGui()
	local espGui = Instance.new("ScreenGui", game.CoreGui)
	espGui.Name = "EspGui"

	local btn = Instance.new("TextButton", espGui)
	btn.Size = UDim2.new(0, 140, 0, 40)
	btn.Position = UDim2.new(0.5, -70, 0.5, -20)
	btn.Text = "Enable ESP"
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 18
	btn.TextColor3 = Color3.new(1,1,1)
	btn.BackgroundColor3 = Color3.fromRGB(60,60,60)

	local espOn = false
	local highlights = {}

	local function espToggle()
		espOn = not espOn
		btn.Text = espOn and "ESP: ON" or "ESP: OFF"
		if espOn then
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= lp then createHighlight(p) end
			end
			Players.PlayerAdded:Connect(createHighlight)
			Players.PlayerRemoving:Connect(removeHighlight)
		else
			for _, hl in pairs(highlights) do hl:Destroy() end
			highlights = {}
		end
	end

	function createHighlight(plr)
		if plr == lp or highlights[plr] then return end
		local ch = plr.Character
		if not ch then return end
		local hrp = ch:FindFirstChild("HumanoidRootPart")
		if not hrp then return end

		local hl = Instance.new("Highlight")
		hl.Adornee = hrp
		hl.FillColor = Color3.fromRGB(255,0,0)
		hl.OutlineColor = Color3.new(1,1,1)
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Parent = hrp
		highlights[plr] = hl
	end

	function removeHighlight(plr)
		if highlights[plr] then highlights[plr]:Destroy() end
	end

	btn.MouseButton1Click:Connect(espToggle)
end
