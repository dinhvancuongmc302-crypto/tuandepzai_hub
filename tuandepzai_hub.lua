-- tuandepzai hub v5 (Bản Tiếng Việt 100% - Đầy đủ nút thu hồi)
local LogoID = "rbxassetid://13846233202" -- Thay dãy số này bằng ID ảnh của bạn

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("TuandepzaiVietV5") then
    PlayerGui.TuandepzaiVietV5:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TuandepzaiVietV5"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local BgColor = Color3.fromRGB(16, 16, 20)
local SidebarColor = Color3.fromRGB(22, 22, 28)
local CardColor = Color3.fromRGB(28, 28, 35)
local AccentRed = Color3.fromRGB(220, 38, 38)

-- Hàm hiển thị thông báo nổi tiếng Việt ở góc màn hình
local function ThongBao(tieuDe, noiDung)
    local NotifFrame = Instance.new("Frame", ScreenGui)
    NotifFrame.BackgroundColor3 = SidebarColor
    NotifFrame.Position = UDim2.new(1, 10, 1, -75)
    NotifFrame.Size = UDim2.new(0, 240, 0, 58)
    Instance.new("UICorner", NotifFrame).CornerRadius = UDim.new(0, 8)
    
    local stroke = Instance.new("UIStroke", NotifFrame)
    stroke.Color = AccentRed
    stroke.Thickness = 1.5

    local nTitle = Instance.new("TextLabel", NotifFrame)
    nTitle.BackgroundTransparency = 1
    nTitle.Position = UDim2.new(0, 10, 0, 4)
    nTitle.Size = UDim2.new(1, -20, 0, 20)
    nTitle.Font = Enum.Font.GothamBold
    nTitle.Text = tieuDe
    nTitle.TextColor3 = AccentRed
    nTitle.TextSize = 13
    nTitle.TextXAlignment = Enum.TextXAlignment.Left

    local nDesc = Instance.new("TextLabel", NotifFrame)
    nDesc.BackgroundTransparency = 1
    nDesc.Position = UDim2.new(0, 10, 0, 24)
    nDesc.Size = UDim2.new(1, -20, 0, 28)
    nDesc.Font = Enum.Font.Gotham
    nDesc.Text = noiDung
    nDesc.TextColor3 = Color3.fromRGB(235, 235, 240)
    nDesc.TextSize = 12
    nDesc.TextXAlignment = Enum.TextXAlignment.Left

    TweenService:Create(NotifFrame, TweenInfo.new(0.35), {Position = UDim2.new(1, -255, 1, -75)}):Play()
    task.delay(3, function()
        if NotifFrame then
            TweenService:Create(NotifFrame, TweenInfo.new(0.35), {Position = UDim2.new(1, 10, 1, -75)}):Play()
            task.wait(0.4)
            NotifFrame:Destroy()
        end
    end)
end

-- Nút logo ảnh thu hồi/mở lại menu bên ngoài màn hình
local ToggleIcon = Instance.new("ImageButton", ScreenGui)
ToggleIcon.BackgroundColor3 = BgColor
ToggleIcon.Position = UDim2.new(0.04, 0, 0.22, 0)
ToggleIcon.Size = UDim2.new(0, 50, 0, 50)
ToggleIcon.Image = LogoID
ToggleIcon.Active = true
ToggleIcon.Draggable = true
Instance.new("UICorner", ToggleIcon).CornerRadius = UDim.new(0, 10)
local IconStroke = Instance.new("UIStroke", ToggleIcon)
IconStroke.Color = AccentRed
IconStroke.Thickness = 2

-- Khung menu chính
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.BackgroundColor3 = BgColor
MainFrame.Position = UDim2.new(0.24, 0, 0.18, 0)
MainFrame.Size = UDim2.new(0, 380, 0, 250)
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = AccentRed
MainStroke.Thickness = 1.5

ToggleIcon.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- Thanh tiêu đề trên cùng
local TopBar = Instance.new("Frame", MainFrame)
TopBar.BackgroundColor3 = SidebarColor
TopBar.Size = UDim2.new(1, 0, 0, 34)
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel", TopBar)
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 12, 0, 0)
Title.Size = UDim2.new(0.75, 0, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "tuandepzai hub | Tiếng Việt"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Nút dấu "-" thu hồi ngay góc trên bên phải menu
local MinBtn = Instance.new("TextButton", TopBar)
MinBtn.BackgroundColor3 = CardColor
MinBtn.Position = UDim2.new(1, -32, 0.5, -12)
MinBtn.Size = UDim2.new(0, 24, 0, 24)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "-"
MinBtn.TextColor3 = AccentRed
MinBtn.TextSize = 18
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

MinBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    ThongBao("tuandepzai hub", "Đã thu gọn! Bấm vào ảnh logo để mở lại.")
end)

-- Cột chứa các Tab bên trái
local TabColumn = Instance.new("ScrollingFrame", MainFrame)
TabColumn.BackgroundColor3 = SidebarColor
TabColumn.BorderSizePixel = 0
TabColumn.Position = UDim2.new(0, 6, 0, 40)
TabColumn.Size = UDim2.new(0, 105, 1, -46)
TabColumn.ScrollBarThickness = 2
Instance.new("UICorner", TabColumn).CornerRadius = UDim.new(0, 8)
local TabLayout = Instance.new("UIListLayout", TabColumn)
TabLayout.Padding = UDim.new(0, 5)
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
Instance.new("UIPadding", TabColumn).PaddingTop = UDim.new(0, 6)

local function TaoTrang()
    local page = Instance.new("ScrollingFrame", MainFrame)
    page.BackgroundTransparency = 1
    page.Position = UDim2.new(0, 118, 0, 40)
    page.Size = UDim2.new(1, -124, 1, -46)
    page.CanvasSize = UDim2.new(0, 0, 0, 320)
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = AccentRed
    page.Visible = false
    Instance.new("UIListLayout", page).Padding = UDim.new(0, 6)
    return page
end

local TrangChinh = TaoTrang()
TrangChinh.Visible = true
local TrangNhanVat = TaoTrang()
local TrangCaiDat = TaoTrang()

local DanhSachTab = {}
local function ThemTab(tenTab, trang)
    local btn = Instance.new("TextButton", TabColumn)
    btn.Size = UDim2.new(1, -12, 0, 30)
    btn.BackgroundColor3 = CardColor
    btn.Font = Enum.Font.GothamSemibold
    btn.Text = tenTab
    btn.TextColor3 = Color3.fromRGB(200, 200, 210)
    btn.TextSize = 13
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    table.insert(DanhSachTab, {Btn = btn, Page = trang})
    btn.MouseButton1Click:Connect(function()
        for _, t in ipairs(DanhSachTab) do
            t.Page.Visible = false
            t.Btn.BackgroundColor3 = CardColor
            t.Btn.TextColor3 = Color3.fromRGB(200, 200, 210)
        end
        trang.Visible = true
        btn.BackgroundColor3 = AccentRed
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
    return btn
end

local T1 = ThemTab("Trang chủ", TrangChinh)
T1.BackgroundColor3 = AccentRed
T1.TextColor3 = Color3.fromRGB(255, 255, 255)
ThemTab("Nhân vật", TrangNhanVat)
ThemTab("Cài đặt", TrangCaiDat)

-- Hàm tạo công tắc gạt Bật/Tắt
local function ThemCongTac(parent, tenNut, hamXuLy)
    local trangThai = false
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, -6, 0, 36)
    row.BackgroundColor3 = CardColor
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel", row)
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.Size = UDim2.new(0.72, 0, 1, 0)
    lbl.Font = Enum.Font.GothamMedium
    lbl.Text = tenNut
    lbl.TextColor3 = Color3.fromRGB(240, 240, 245)
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local switchBg = Instance.new("TextButton", row)
    switchBg.Position = UDim2.new(1, -48, 0.5, -10)
    switchBg.Size = UDim2.new(0, 38, 0, 20)
    switchBg.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    switchBg.Text = ""
    Instance.new("UICorner", switchBg).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", switchBg)
    knob.Position = UDim2.new(0, 2, 0.5, -8)
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    switchBg.MouseButton1Click:Connect(function()
        trangThai = not trangThai
        switchBg.BackgroundColor3 = trangThai and AccentRed or Color3.fromRGB(50, 50, 60)
        knob.Position = trangThai and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        if hamXuLy then hamXuLy(trangThai) end
    end)
end

-- Hàm tạo nút tăng/giảm thông số (+ / -)
local function ThemBoChinhSo(parent, tenThongSo, minVal, maxVal, buocNhay, macDinh, hamXuLy)
    local giaTri = macDinh
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, -6, 0, 38)
    row.BackgroundColor3 = CardColor
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel", row)
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.Size = UDim2.new(0.55, 0, 1, 0)
    lbl.Font = Enum.Font.GothamMedium
    lbl.Text = tenThongSo .. ": " .. giaTri
    lbl.TextColor3 = Color3.fromRGB(240, 240, 245)
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local minusBtn = Instance.new("TextButton", row)
    minusBtn.Position = UDim2.new(1, -76, 0.5, -12)
    minusBtn.Size = UDim2.new(0, 30, 0, 24)
    minusBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    minusBtn.Font = Enum.Font.GothamBold
    minusBtn.Text = "-"
    minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    minusBtn.TextSize = 15
    Instance.new("UICorner", minusBtn).CornerRadius = UDim.new(0, 5)

    local plusBtn = Instance.new("TextButton", row)
    plusBtn.Position = UDim2.new(1, -40, 0.5, -12)
    plusBtn.Size = UDim2.new(0, 30, 0, 24)
    plusBtn.BackgroundColor3 = AccentRed
    plusBtn.Font = Enum.Font.GothamBold
    plusBtn.Text = "+"
    plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    plusBtn.TextSize = 15
    Instance.new("UICorner", plusBtn).CornerRadius = UDim.new(0, 5)

    minusBtn.MouseButton1Click:Connect(function()
        giaTri = math.max(minVal, giaTri - buocNhay)
        lbl.Text = tenThongSo .. ": " .. giaTri
        if hamXuLy then hamXuLy(giaTri) end
    end)

    plusBtn.MouseButton1Click:Connect(function()
