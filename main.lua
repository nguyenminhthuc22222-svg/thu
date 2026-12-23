
-- MINI FRUIT HUB | VIETNAMESE
-- Đặt LocalScript trong StarterPlayerScripts
-- Trong Workspace, gắn tag "FruitPickup" cho trái cây
-- Gắn tag "CollectedFruit" cho trái đã thu thập

local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "MiniFruitHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310, 350)
main.Position = UDim2.new(0.5, -155, 0.5, -175)
main.BackgroundColor3 = Color3.fromRGB(9, 14, 27)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 15)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(0, 180, 255)
stroke.Thickness = 2

local function label(text, y, height)
    local obj = Instance.new("TextLabel")
    obj.Size = UDim2.new(1, -24, 0, height)
    obj.Position = UDim2.fromOffset(12, y)
    obj.BackgroundTransparency = 1
    obj.Text = text
    obj.TextColor3 = Color3.fromRGB(225, 240, 255)
    obj.TextSize = 15
    obj.Font = Enum.Font.Gotham
    obj.TextXAlignment = Enum.TextXAlignment.Left
    obj.Parent = main
    return obj
end

local title = label("⚡ MINI FRUIT HUB", 12, 35)
title.TextColor3 = Color3.fromRGB(0, 200, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 21

local status = label("Trạng thái: Đang sẵn sàng", 55, 28)
local fruitInfo = label("Trái đang xuất hiện: 0", 90, 25)
local storageInfo = label("Trái đã thu thập: 0", 120, 25)

local list = label("DANH SÁCH TRÁI CÂY", 158, 25)
list.TextColor3 = Color3.fromRGB(0, 200, 255)

local fruitList = label("Chưa có dữ liệu", 188, 65)
fruitList.TextYAlignment = Enum.TextYAlignment.Top
fruitList.TextWrapped = true

local function button(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -24, 0, 38)
    b.Position = UDim2.fromOffset(12, y)
    b.BackgroundColor3 = Color3.fromRGB(0, 100, 160)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = text
    b.TextSize = 14
    b.Font = Enum.Font.GothamBold
    b.Parent = main
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(callback)
end

local function refresh()
    local fruits = CollectionService:GetTagged("FruitPickup")
    local stored = CollectionService:GetTagged("CollectedFruit")

    fruitInfo.Text = "Trái đang xuất hiện: " .. #fruits
    storageInfo.Text = "Trái đã thu thập: " .. #stored

    local names = {}
    for i, fruit in ipairs(fruits) do
        if i > 5 then break end
        table.insert(names, fruit.Name)
    end

    fruitList.Text = #names > 0
        and table.concat(names, "\n")
        or "Không tìm thấy trái cây"

    status.Text = "Trạng thái: Đã cập nhật"
end

button("🔄 LÀM MỚI DANH SÁCH", 265, refresh)

button("❌ ĐÓNG HUB", 309, function()
    gui:Destroy()
end)

refresh()

player.CharacterAdded:Connect(function()
    task.wait(1)
    if gui.Parent then
        refresh()
    end
end)
