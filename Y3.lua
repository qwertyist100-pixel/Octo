-- [[ FANTOM GAME EXPLORER FOR DELTA ]] --
local Workspace = game:GetService("Workspace")
local LocalPlayer = game:GetService("Players").LocalPlayer

-- Удаляем старое окно, если оно зависло
if LocalPlayer.PlayerGui:FindFirstChild("FantomExplorer") then
    LocalPlayer.PlayerGui.FantomExplorer:Destroy()
end

-- Создаем контейнер интерфейса
local Screen = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
Screen.Name = "FantomExplorer"

-- Главное фоновое окно
local MainFrame = Instance.new("Frame", Screen)
MainFrame.Size = UDim2.new(0, 260, 0, 320)
MainFrame.Position = UDim2.new(0.05, 0, 0.2, 0) -- Слева на экране, чтобы не мешать обзору
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.BorderSizePixel = 1
MainFrame.Active = true
MainFrame.Draggable = true

-- Заголовок
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 25)
Title.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
Title.Text = "📁 Проводник файлов игры (Workspace)"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 14

-- Область прокрутки для списка файлов
local Scroll = Instance.new("ScrollingFrame", MainFrame)
Scroll.Size = UDim2.new(1, -10, 1, -35)
Scroll.Position = UDim2.new(0, 5, 0, 30)
Scroll.BackgroundTransparency = 1
Scroll.CanvasSize = UDim2.new(0, 0, 10, 0) -- Длинный скролл под сотни объектов
Scroll.ScrollBarThickness = 5

-- Функция для вывода объектов на экран
local currentY = 0
local function AddItemToMenu(name, isFolder)
    local TextBtn = Instance.new("TextButton", Scroll)
    TextBtn.Size = UDim2.new(1, 0, 0, 22)
    TextBtn.Position = UDim2.new(0, 0, 0, currentY)
    TextBtn.BackgroundTransparency = 0.9
    TextBtn.BackgroundColor3 = isFolder and Color3.fromRGB(0, 255, 255) or Color3.fromRGB(255, 255, 255)
    
    -- Добавляем иконку папки или файла для наглядности
    local prefix = isFolder and "📂 " or "📄 "
    TextBtn.Text = "  " .. prefix .. name
    TextBtn.TextColor3 = isFolder and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(255, 255, 255)
    TextBtn.TextXAlignment = Enum.TextXAlignment.Left
    TextBtn.Font = Enum.Font.SourceSans
    TextBtn.TextSize = 14
    
    currentY = currentY + 24
end

-- Сканируем первый уровень Workspace (основные папки игры)
for _, child in pairs(Workspace:GetChildren()) do
    -- Показываем только папки, крупные модели и важные хранилища
    if child:IsA("Folder") or child:IsA("Model") then
        local hasChildren = #child:GetChildren() > 0
        AddItemToMenu(child.Name, hasChildren)
    end
end
