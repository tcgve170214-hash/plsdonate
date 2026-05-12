local OrionLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()

local KeyChuan = "3636123123!%%"
local LinkRentry = "https://rentry.co/gsgtto8s"

local Window = OrionLib:MakeWindow({
    Name = "HỆ THỐNG XÁC THỰC (LUA)",
    HidePremium = true,
    SaveConfig = false,
    IntroText = "Đang kiểm tra dữ liệu..."
})

local KeyTab = Window:MakeTab({
    Name = "Nhập Key",
    Icon = "rbxassetid://4483345998"
})

function BatDauLoading()
    local MainWin = OrionLib:MakeWindow({Name = "LOADING SCRIPT...", HidePremium = true})
    local LoadTab = MainWin:MakeTab({Name = "Tiến trình", Icon = "rbxassetid://4483345998"})
    local StatusLabel = LoadTab:AddLabel("Đang tải dữ liệu: 0.00%")

    task.spawn(function()
        local startTime = tick()
        local totalDuration = 25
        while true do
            local elapsed = tick() - startTime
            local progress = math.min((elapsed / totalDuration) * 100, 99.99)
            StatusLabel:Set("Đang tải dữ liệu: " .. string.format("%.2f", progress) .. "%")
            if progress >= 99.99 then
                StatusLabel:Set("Đang tải dữ liệu: 99.99% (Lỗi kết nối máy chủ...)")
                break
            end
            task.wait(0.05)
        end
    end)
    OrionLib:Init()
end

KeyTab:AddTextbox({
    Name = "Dán Key vào đây:",
    Default = "",
    TextDisappear = true,
    Callback = function(Value)
        if Value == KeyChuan then
            OrionLib:MakeNotification({
                Name = "Thành công",
                Content = "Mã đúng! Đang khởi chạy...",
                Time = 3
            })
            task.wait(1)
            Window:Destroy()
            BatDauLoading()
        else
            OrionLib:MakeNotification({
                Name = "Thất bại",
                Content = "Mã xác thực không chính xác!",
                Time = 5
            })
        end
    end
})

KeyTab:AddButton({
    Name = "Copy Link Get Key",
    Callback = function()
        setclipboard(LinkRentry)
        OrionLib:MakeNotification({
            Name = "Thông báo",
            Content = "Đã copy link lấy Key!",
            Time = 5
        })
    end
})

OrionLib:Init()