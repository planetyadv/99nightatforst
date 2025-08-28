-- ESP
local logs, coals, scraps = {}, {}, {}

for _, obj in pairs(workspace:GetDescendants()) do
	if obj:IsA("Model") then
		if obj.Name == "log" or obj.Name == "Log" then
			table.insert(logs, obj)
		elseif obj.Name == "coal" or obj.Name == "Coal" then
			table.insert(coals, obj)
		elseif obj.Name == "bolt" or obj.Name == "Bolt" then
			table.insert(scraps, obj)
		end
	end
end

-- UI
local ui = Instance.new("ScreenGui")
ui.Name = "SDsdsfsegfdyg_122_DNFfFHG_1914"
ui.Parent = game.Players.LocalPlayer.PlayerGui

local Frame = Instance.new("Frame")
Frame.Name = "Frame_Ghdskfssfhjf8wufu"
Frame.Parent = ui
Frame.Size = UDim2.new(0, 272, 0, 208)
Frame.Position = UDim2.new(0.566, -45, 0.047, 14)
Frame.BackgroundColor3 = Color3.fromRGB(89, 89, 89)

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 12)
FrameCorner.Parent = Frame

local Button = Instance.new("TextButton")
Button.Parent = Frame
Button.Text = "Xray ресурсов"
Button.Size = UDim2.new(0, 200, 0, 50)
Button.Position = UDim2.new(0.132, 0, 0.063, 0)
Button.Name = "Button123"
Button.BackgroundColor3 = Color3.fromRGB(212, 212, 212)

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = Button
-- Interactive ESP
Button.MouseButton1Click:Connect(function()
	local allObjects = {}
	for _, obj in pairs(logs) do table.insert(allObjects, obj) end
	for _, obj in pairs(coals) do table.insert(allObjects, obj) end
	for _, obj in pairs(scraps) do table.insert(allObjects, obj) end

	for _, obj in pairs(allObjects) do
		for _, part in pairs(obj:GetDescendants()) do
			if part:IsA("BasePart") then
				local highlight = Instance.new("Highlight")
				highlight.Adornee = part
				highlight.Parent = part
				highlight.FillColor = Color3.fromRGB(255, 255, 255)
				highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
				highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

				spawn(function()
					while true do
						for i = 0, 1, 0.01 do
							highlight.FillColor = Color3.fromHSV(i, 1, 1)
							wait(0.03)
						end
					end
				end)
			end
		end
	end
end)

