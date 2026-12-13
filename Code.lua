-- LocalScript: Tung Tung Sahur Item ESP (@chimxanh.jr)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Xóa GUI cũ nếu chạy lại
if playerGui:FindFirstChild("TungTungSahurESP_UI") then
	playerGui.TungTungSahurESP_UI:Destroy()
end

-- Màu sắc & phong cách Tung Tung Sahur (gỗ gõ / gỗ trầm / vàng sáng)
local WOOD_DARK = Color3.fromRGB(46, 24, 10)
local WOOD_MID = Color3.fromRGB(92, 48, 20)
local WOOD_LIGHT = Color3.fromRGB(148, 84, 38)
local GOLD_ACCENT = Color3.fromRGB(255, 204, 77)
local CREAM_TEXT = Color3.fromRGB(255, 246, 224)

local espEnabled = true
local panelOpen = true
local espRegistry = {} -- [instance] = { billboard = ..., highlight = ... }

-- Tạo ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TungTungSahurESP_UI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- ================= NÚT HOME KIỂU IPHONE (CẠNH DƯỚI) =================
local homeBar = Instance.new("TextButton")
homeBar.Name = "IphoneHomeBar"
homeBar.Size = UDim2.new(0, 148, 0, 10)
homeBar.Position = UDim2.new(0.5, -74, 1, -18)
homeBar.BackgroundColor3 = Color3.fromRGB(245, 245, 247)
homeBar.BackgroundTransparency = 0.12
homeBar.Text = ""
homeBar.AutoButtonColor = false
homeBar.ZIndex = 20
homeBar.Parent = screenGui

local homeCorner = Instance.new("UICorner")
homeCorner.CornerRadius = UDim.new(1, 0)
homeCorner.Parent = homeBar

local homeStroke = Instance.new("UIStroke")
homeStroke.Color = Color3.fromRGB(20, 20, 20)
homeStroke.Thickness = 1.5
homeStroke.Transparency = 0.35
homeStroke.Parent = homeBar

-- ================= BẢNG GIAO DIỆN TUNG TUNG SAHUR =================
local mainFrame = Instance.new("Frame")
mainFrame.Name = "SahurPanel"
mainFrame.Size = UDim2.new(0, 270, 0, 175)
mainFrame.Position = UDim2.new(0.5, -135, 1, -206)
mainFrame.BackgroundColor3 = WOOD_DARK
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.ZIndex = 10
mainFrame.Parent = screenGui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 16)
panelCorner.Parent = mainFrame

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = GOLD_ACCENT
panelStroke.Thickness = 3
panelStroke.Parent = mainFrame

-- Thanh tiêu đề kiểu thanh gỗ gõ
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, -16, 0, 44)
header.Position = UDim2.new(0, 8, 0, 8)
header.BackgroundColor3 = WOOD_MID
header.BorderSizePixel = 0
header.ZIndex = 11
header.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 12)
headerCorner.Parent = header

local headerStroke = Instance.new("UIStroke")
headerStroke.Color = WOOD_LIGHT
headerStroke.Thickness = 2
headerStroke.Parent = header

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -12, 0, 24)
titleLabel.Position = UDim2.new(0, 6, 0, 2)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.FredokaOne
titleLabel.Text = "🪵 TUNG TUNG SAHUR ESP"
titleLabel.TextColor3 = GOLD_ACCENT
titleLabel.TextSize = 17
titleLabel.ZIndex = 12
titleLabel.Parent = header

local authorLabel = Instance.new("TextLabel")
authorLabel.Size = UDim2.new(1, -12, 0, 16)
authorLabel.Position = UDim2.new(0, 6, 0, 24)
authorLabel.BackgroundTransparency = 1
authorLabel.Font = Enum.Font.GothamBold
authorLabel.Text = "Tác giả: @chimxanh.jr"
authorLabel.TextColor3 = CREAM_TEXT
authorLabel.TextSize = 11
authorLabel.ZIndex = 12
authorLabel.Parent = header

-- Nút bật / tắt ESP
local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "ToggleESPButton"
toggleBtn.Size = UDim2.new(1, -24, 0, 46)
toggleBtn.Position = UDim2.new(0, 12, 0, 66)
toggleBtn.BackgroundColor3 = Color3.fromRGB(56, 158, 72)
toggleBtn.BorderSizePixel = 0
toggleBtn.Font = Enum.Font.FredokaOne
toggleBtn.Text = "BẬT / TẮT ESP: ĐANG BẬT"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.TextSize = 16
toggleBtn.ZIndex = 12
toggleBtn.Parent = mainFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 12)
btnCorner.Parent = toggleBtn

local btnStroke = Instance.new("UIStroke")
btnStroke.Color = Color3.fromRGB(28, 86, 38)
btnStroke.Thickness = 2.5
btnStroke.Parent = toggleBtn

-- Nhãn trạng thái đếm vật phẩm
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -24, 0, 40)
statusLabel.Position = UDim2.new(0, 12, 0, 120)
statusLabel.BackgroundColor3 = WOOD_MID
statusLabel.BorderSizePixel = 0
statusLabel.Font = Enum.Font.GothamBold
statusLabel.Text = "Vật phẩm tìm thấy: 0 | Nhấn Home để ẩn/hiện"
statusLabel.TextColor3 = CREAM_TEXT
statusLabel.TextSize = 11
statusLabel.ZIndex = 11
statusLabel.Parent = mainFrame

local statusCorner = Instance.new("UICorner")
statusCorner.CornerRadius = UDim.new(0, 10)
statusCorner.Parent = statusLabel

-- ================= LOGIC ĐỊNH VỊ VẬT PHẨM NHẶT ĐƯỢC =================
local function getTargetPart(obj)
	if obj:IsA("Tool") then
		if obj:FindFirstChild("Handle") and obj.Handle:IsA("BasePart") then
			return obj.Handle
		end
		return obj:FindFirstChildWhichIsA("BasePart", true)
	elseif obj:IsA("BasePart") then
		if obj:FindFirstChildWhichIsA("ProximityPrompt", true) or obj:FindFirstChildWhichIsA("ClickDetector", true) then
			return obj
		end
	end
	return nil
end

local function isPickupItem(obj)
	if not obj or not obj.Parent then
		return false
	end
	-- Bỏ qua nếu vật phẩm đang nằm trong người chơi nào đó
	if obj:FindFirstAncestorOfClass("Model") and Players:GetPlayerFromCharacter(obj:FindFirstAncestorOfClass("Model")) then
		return false
	end
	if obj:IsA("Tool") and obj:IsDescendantOf(workspace) then
		return getTargetPart(obj) ~= nil
	end
	if obj:IsA("BasePart") and obj:IsDescendantOf(workspace) then
		return getTargetPart(obj) ~= nil
	end
	return false
end

local function removeESP(obj)
	local data = espRegistry[obj]
	if data then
		if data.billboard then data.billboard:Destroy() end
		if data.highlight then data.highlight:Destroy() end
		espRegistry[obj] = nil
	end
end

local function createESP(obj)
	if espRegistry[obj] then return end
	local adorneePart = getTargetPart(obj)
	if not adorneePart then return end

	local highlight = Instance.new("Highlight")
	highlight.Name = "SahurHighlight"
	highlight.Adornee = obj:IsA("Model") or obj:IsA("Tool") and obj or adorneePart
	highlight.FillColor = GOLD_ACCENT
	highlight.OutlineColor = Color3.fromRGB(255, 115, 29)
	highlight.FillTransparency = 0.55
	highlight.OutlineTransparency = 0
	highlight.Enabled = espEnabled
	highlight.Parent = screenGui

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "SahurTag"
	billboard.Adornee = adorneePart
	billboard.Size = UDim2.new(0, 155, 0, 42)
	billboard.StudsOffset = Vector3.new(0, 2.2, 0)
	billboard.AlwaysOnTop = true
	billboard.Enabled = espEnabled
	billboard.Parent = screenGui

	local tagFrame = Instance.new("Frame")
	tagFrame.Size = UDim2.new(1, 0, 1, 0)
	tagFrame.BackgroundColor3 = WOOD_DARK
	tagFrame.BackgroundTransparency = 0.15
	tagFrame.BorderSizePixel = 0
	tagFrame.Parent = billboard

	local tagCorner = Instance.new("UICorner")
	tagCorner.CornerRadius = UDim.new(0, 8)
	tagCorner.Parent = tagFrame

	local tagStroke = Instance.new("UIStroke")
	tagStroke.Color = GOLD_ACCENT
	tagStroke.Thickness = 2
	tagStroke.Parent = tagFrame

	local nameText = Instance.new("TextLabel")
	nameText.Name = "ItemName"
	nameText.Size = UDim2.new(1, -6, 0, 20)
	nameText.Position = UDim2.new(0, 3, 0, 2)
	nameText.BackgroundTransparency = 1
	nameText.Font = Enum.Font.FredokaOne
	nameText.Text = "🪵 " .. obj.Name
	nameText.TextColor3 = GOLD_ACCENT
	nameText.TextSize = 13
	nameText.TextTruncate = Enum.TextTruncate.AtEnd
	nameText.Parent = tagFrame

	local distText = Instance.new("TextLabel")
	distText.Name = "Distance"
	distText.Size = UDim2.new(1, -6, 0, 16)
	distText.Position = UDim2.new(0, 3, 0, 21)
	distText.BackgroundTransparency = 1
	distText.Font = Enum.Font.GothamBold
	distText.Text = "0m"
	distText.TextColor3 = CREAM_TEXT
	distText.TextSize = 11
	distText.Parent = tagFrame

	espRegistry[obj] = {
		billboard = billboard,
		highlight = highlight,
		part = adorneePart,
		distLabel = distText
	}
end

local function scanWorkspace()
	for _, desc in ipairs(workspace:GetDescendants()) do
		if isPickupItem(desc) then
			createESP(desc)
		end
	end
end

workspace.DescendantAdded:Connect(function(desc)
	task.wait(0.05)
	if isPickupItem(desc) then
		createESP(desc)
	elseif desc.Parent and isPickupItem(desc.Parent) then
		createESP(desc.Parent)
	end
end)

workspace.DescendantRemoving:Connect(function(desc)
	removeESP(desc)
end)

-- Cập nhật trạng thái bật/tắt ESP
local function updateToggleVisual()
	if espEnabled then
		toggleBtn.Text = "BẬT / TẮT ESP: ĐANG BẬT"
		toggleBtn.BackgroundColor3 = Color3.fromRGB(56, 158, 72)
		btnStroke.Color = Color3.fromRGB(28, 86, 38)
	else
		toggleBtn.Text = "BẬT / TẮT ESP: ĐÃ TẮT"
		toggleBtn.BackgroundColor3 = Color3.fromRGB(168, 46, 38)
		btnStroke.Color = Color3.fromRGB(92, 20, 16)
	end

	for obj, data in pairs(espRegistry) do
		if obj and obj.Parent then
			data.billboard.Enabled = espEnabled
			data.highlight.Enabled = espEnabled
		else
			removeESP(obj)
		end
	end
end

toggleBtn.MouseButton1Click:Connect(function()
	espEnabled = not espEnabled
	updateToggleVisual()
end)

-- ================= NÚT HOME KIỂU IPHONE (ẨN / HIỆN PANEL) =================
local function togglePanel()
	panelOpen = not panelOpen
	if panelOpen then
		mainFrame.Visible = true
		TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Position = UDim2.new(0.5, -135, 1, -206)
		}):Play()
		TweenService:Create(homeBar, TweenInfo.new(0.2), {
			Size = UDim2.new(0, 148, 0, 10),
			BackgroundTransparency = 0.12
		}):Play()
	else
		local tween = TweenService:Create(mainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			Position = UDim2.new(0.5, -135, 1, 20)
		})
		tween:Play()
		tween.Completed:Once(function()
			if not panelOpen then
				mainFrame.Visible = false
			end
		end)
		TweenService:Create(homeBar, TweenInfo.new(0.2), {
			Size = UDim2.new(0, 120, 0, 8),
			BackgroundTransparency = 0.35
		}):Play()
	end
end

homeBar.MouseButton1Click:Connect(togglePanel)

-- Hỗ trợ bấm phím Home trên bàn phím PC nếu muốn
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Enum.KeyCode.Home then
		togglePanel()
	end
end)

-- Vòng lặp cập nhật khoảng cách & số lượng vật phẩm
scanWorkspace()
RunService.RenderStepped:Connect(function()
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local count = 0

	for obj, data in pairs(espRegistry) do
		if not isPickupItem(obj) or not data.part or not data.part.Parent then
			removeESP(obj)
		else
			count += 1
			if espEnabled and root then
				local studs = math.floor((data.part.Position - root.Position).Magnitude)
				data.distLabel.Text = string.format("📍 %d studs", studs)
			end
		end
	end

	statusLabel.Text = string.format("Vật phẩm nhặt được: %d | Bấm thanh Home để thu gọn", count)
end)
