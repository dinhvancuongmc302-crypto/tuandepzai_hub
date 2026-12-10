local Library = loadstring(game:HttpGet("https://githubusercontent.com"))()
local Window = Library.CreateLib("tuandepzai hub", "DarkTheme")

local PlayerTab = Window:NewTab("Nhân vật")
local PlayerSection = PlayerTab:NewSection("Chỉ số cơ bản")

PlayerSection:NewSlider("Tốc độ chạy (WalkSpeed)", "Mặc định là 16", 250, 16, function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end)

PlayerSection:NewSlider("Sức bật nhảy (JumpPower)", "Mặc định là 50", 300, 50, function(s)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
end)

PlayerSection:NewButton("Đặt lại mặc định", "Trả tốc độ và nhảy về bình thường", function()
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50
end)

local MiscTab = Window:NewTab("Tiện ích")
local MiscSection = MiscTab:NewSection("Hỗ trợ chung")

local InfJumpEnabled = false
MiscSection:NewToggle("Nhảy vô hạn (Inf Jump)", "Nhảy liên tục trên không trung", function(state)
    InfJumpEnabled = state
end)

game:GetService("UserInputService").JumpRequest:Connect(function()
    if InfJumpEnabled then
        game:GetService("Players").LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

MiscSection:NewButton("Kiểm tra Script", "Gửi thông báo xác nhận", function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "tuandepzai hub";
        Text = "Script đã kích hoạt thành công!";
        Duration = 5;
    })
end)
