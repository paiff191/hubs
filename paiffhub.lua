-- PAIFF HUB |

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer

-- CONFIG
local DISTANCIA_SPEED = 28
local SPEED_EXTRA = 8

-- ESTADOS
local espAtivo = false
local speedAtivo = false
local rgbAtivo = false
local cursorAtivo = false
local minimizado = false

-- CORES
local guiColor = Color3.fromRGB(25,25,25)
local textColor = Color3.fromRGB(220,220,220)

local highlights = {}

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "PaiffHub"
gui.ResetOnSpawn = false

-- ===================== MAIN MENU =====================
local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(260,210)
main.Position = UDim2.fromScale(0.05,0.4)
main.BackgroundColor3 = guiColor
main.Active = true
main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0,16)

local tamanhoNormal = main.Size

-- TÍTULO
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,-60,0,40)
title.Position = UDim2.fromOffset(10,0)
title.Text = "PAIFF HUB"
title.TextColor3 = textColor
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left

-- MINIMIZAR
local btnMin = Instance.new("TextButton", main)
btnMin.Size = UDim2.fromOffset(30,30)
btnMin.Position = UDim2.fromOffset(220,5)
btnMin.Text = "-"
btnMin.BackgroundColor3 = Color3.fromRGB(80,80,80)
btnMin.TextColor3 = textColor
Instance.new("UICorner", btnMin).CornerRadius = UDim.new(1,0)

-- FUNÇÃO BOTÃO
local function mkButton(txt,y)
	local b = Instance.new("TextButton", main)
	b.Size = UDim2.fromOffset(230,36)
	b.Position = UDim2.fromOffset(15,y)
	b.Text = txt
	b.BackgroundColor3 = Color3.fromRGB(60,60,60)
	b.TextColor3 = textColor
	b.Font = Enum.Font.Gotham
	b.TextSize = 14
	Instance.new("UICorner", b).CornerRadius = UDim.new(0,12)
	return b
end

local btnESP = mkButton("ESP: OFF",45)
local btnSpeed = mkButton("Speed: OFF",85)

-- ===================== CONFIG MENU =====================
local config = Instance.new("Frame", gui)
config.Size = UDim2.fromOffset(220,180)
config.Position = UDim2.fromScale(0.05,0.7)
config.BackgroundColor3 = guiColor
config.Visible = false
config.Active = true
config.Draggable = true
Instance.new("UICorner", config).CornerRadius = UDim.new(0,16)

local function cfgBtn(txt,y)
	local b = Instance.new("TextButton", config)
	b.Size = UDim2.fromOffset(190,28)
	b.Position = UDim2.fromOffset(15,y)
	b.Text = txt
	b.BackgroundColor3 = Color3.fromRGB(70,70,70)
	b.TextColor3 = textColor
	b.Font = Enum.Font.Gotham
	b.TextSize = 13
	Instance.new("UICorner", b).CornerRadius = UDim.new(0,10)
	return b
end

local btnGuiCor = cfgBtn("Cor do GUI",20)
local btnTextCor = cfgBtn("Cor do Texto",55)
local btnRGB = cfgBtn("RGB: OFF",90)
local btnCloseCfg = cfgBtn("Fechar",125)

-- ===================== BOLINHA ÚNICA =====================
local bubble = Instance.new("TextButton", gui)
bubble.Size = UDim2.fromOffset(75,75)
bubble.Position = UDim2.fromScale(0.85,0.7)
bubble.BackgroundColor3 = Color3.fromRGB(200,60,60)
bubble.Text = ""
bubble.Visible = false
bubble.Active = true
bubble.Draggable = true
Instance.new("UICorner", bubble).CornerRadius = UDim.new(1,0)

-- ÍCONE DA BOLINHA
local icon = Instance.new("ImageLabel", bubble)
icon.Size = UDim2.fromScale(0.7,0.7)
icon.Position = UDim2.fromScale(0.15,0.15)
icon.BackgroundTransparency = 1
icon.Image = "rbxassetid://7733964719"
icon.ImageColor3 = Color3.new(1,1,1)

-- ===================== SONS =====================
local clickSound = Instance.new("Sound", SoundService)
clickSound.SoundId = "rbxassetid://12221967"
clickSound.Volume = 0.6

local openSound = Instance.new("Sound", SoundService)
openSound.SoundId = "rbxassetid://9118823101"
openSound.Volume = 0.7

local closeSound = Instance.new("Sound", SoundService)
closeSound.SoundId = "rbxassetid://9118824710"
closeSound.Volume = 0.7

-- ===================== FUNÇÕES =====================
local function animateOpen(f)
	f.Visible = true
	f.Size = UDim2.fromScale(0,0)
	openSound:Play()
	TweenService:Create(f,TweenInfo.new(0.35,Enum.EasingStyle.Back),{Size = tamanhoNormal}):Play()
end

local function animateClose(f)
	closeSound:Play()
	local t = TweenService:Create(f,TweenInfo.new(0.25),{Size = UDim2.fromScale(0,0)})
	t:Play()
	t.Completed:Wait()
	f.Visible = false
end

-- ===================== MINIMIZAR =====================
btnMin.MouseButton1Click:Connect(function()
	clickSound:Play()
	minimizado = true

	TweenService:Create(main,TweenInfo.new(0.25),{Size = UDim2.fromScale(0,0)}):Play()
	task.wait(0.25)
	main.Visible = false

	bubble.Visible = true
	bubble.Size = UDim2.fromScale(0,0)
	TweenService:Create(
		bubble,
		TweenInfo.new(0.3,Enum.EasingStyle.Back),
		{Size = UDim2.fromOffset(75,75)}
	):Play()
end)

bubble.MouseButton1Click:Connect(function()
	clickSound:Play()
	bubble.Visible = false
	main.Visible = true
	main.Size = UDim2.fromScale(0,0)

	TweenService:Create(
		main,
		TweenInfo.new(0.35,Enum.EasingStyle.Back),
		{Size = tamanhoNormal}
	):Play()

	minimizado = false
end)

-- ===================== ESP =====================
RunService.RenderStepped:Connect(function()
	if not espAtivo then return end
	for _,p in pairs(Players:GetPlayers()) do
		if p ~= player and p.Character then
			if not highlights[p] then
				highlights[p] = Instance.new("Highlight", p.Character)
				highlights[p].DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			end
			highlights[p].FillColor =
				p:GetAttribute("Role") == "Assassino"
				and Color3.fromRGB(255,0,0)
				or Color3.fromRGB(0,255,0)
		end
	end
end)

-- ===================== SPEED =====================
RunService.Heartbeat:Connect(function()
	if not speedAtivo then return end
	local char = player.Character
	if not char then return end
	local hum = char:FindFirstChild("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum or not root then return end

	hum.WalkSpeed = 16

	for _,p in pairs(Players:GetPlayers()) do
		if p ~= player and p:GetAttribute("Role") == "Assassino" then
			local hrp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
			if hrp and (root.Position - hrp.Position).Magnitude < DISTANCIA_SPEED then
				hum.WalkSpeed = 16 + SPEED_EXTRA
			end
		end
	end
end)

-- ===================== BOTÕES =====================
btnESP.MouseButton1Click:Connect(function()
	clickSound:Play()
	espAtivo = not espAtivo
	btnESP.Text = espAtivo and "ESP: ON" or "ESP: OFF"
end)

btnSpeed.MouseButton1Click:Connect(function()
	clickSound:Play()
	speedAtivo = not speedAtivo
	btnSpeed.Text = speedAtivo and "Speed: ON" or "Speed: OFF"
end)

btnGuiCor.MouseButton1Click:Connect(function()
	clickSound:Play()
	guiColor = Color3.fromRGB(math.random(50,255),math.random(50,255),math.random(50,255))
	main.BackgroundColor3 = guiColor
	config.BackgroundColor3 = guiColor
end)

btnTextCor.MouseButton1Click:Connect(function()
	clickSound:Play()
	textColor = Color3.fromRGB(math.random(50,255),math.random(50,255),math.random(50,255))
	for _,v in pairs(gui:GetDescendants()) do
		if v:IsA("TextButton") or v:IsA("TextLabel") then
			v.TextColor3 = textColor
		end
	end
end)

btnRGB.MouseButton1Click:Connect(function()
	clickSound:Play()
	rgbAtivo = not rgbAtivo
	btnRGB.Text = rgbAtivo and "RGB: ON" or "RGB: OFF"
end)

btnCloseCfg.MouseButton1Click:Connect(function()
	clickSound:Play()
	animateClose(config)
end)

-- ===================== RGB =====================
RunService.RenderStepped:Connect(function()
	if rgbAtivo then
		local c = Color3.fromHSV((tick()%5)/5,1,1)
		main.BackgroundColor3 = c
		config.BackgroundColor3 = c
	end
end)
