local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

-- [[ CẤU HÌNH ]] --
local KeyChuan = "3636123123!%%"
local LinkRentry = "https://rentry.co/gsgtto8s" -- Link bạn đã tạo

-- [[ CỬA SỔ NHẬP KEY ]] --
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

-- [[ HÀM CHẠY LOADING TROLL ]] --
function BatDauLoading()
    local MainWin = OrionLib:MakeWindow({Name = "LOADING SCRIPT...", HidePremium = true})
    local LoadTab = MainWin:MakeTab({Name = "Tiến trình", Icon = "rbxassetid://4483345998"})
    
    local StatusLabel = LoadTab:AddLabel("Đang tải dữ liệu: 0.00%")
    
    task.spawn(function()
        local startTime = tick()
        local totalDuration = 25 -- 25 giây theo yêu cầu
        
        while true do
            local elapsed = tick() - startTime
            local progress
            
            if elapsed < totalDuration then
                -- Công thức giảm tốc độ: Chạy nhanh lúc đầu, bò lúc sau
                progress = min(99.99, 99.99 * (1 - (0.5 ^ (elapsed / (totalDuration / 5)))))
            else
                progress = 99.99
            end
            
            StatusLabel:Set(string.format("Đang tải dữ liệu: %.2f%%", progress))
            
            if progress >= 99.99 then
                StatusLabel:Set("Đang tải dữ liệu: 99.99% (Lỗi kết nối máy chủ...)")
                break 
            end
            
            task.wait(0.05)
        end
    end)
    
    OrionLib:Init()
end

-- Hàm hỗ trợ toán học
function min(a, b)
    if a < b then return a else return b end
end

-- [[ GIAO DIỆN NHẬP KEY ]] --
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
            Window:Destroy() -- Đóng bảng nhập Key
            BatDauLoading()  -- Mở bảng Loading Troll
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
    Name = "Copy Link Get Key (Rentry)",
    Callback = function()
        setclipboard(LinkRentry) -- Copy link Rentry của bạn
        OrionLib:MakeNotification({
            Name = "Hệ thống",
            Content = "Đã copy link! Hãy dán vào trình duyệt.",
            Time = 5
        })
    end    
})

OrionLib:Init()