-- Template Script dành cho việc Host loadstring
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Jujutsu shenanigans Script Auto Click R",
    LoadingTitle = "Chủ sỡ hữu là: Tài lộc quá lớn 2k12",
    LoadingSubtitle = "Tài lộc quá lớn 2k12",
    ConfigurationSaving = { Enabled = false },
})

local Tab = Window:CreateTab("Main", nil)
local Toggle = Tab:CreateToggle({
    Name = "Auto R Spam",
    CurrentValue = false,
    Callback = function(Value)
        getgenv().AutoR = Value
    end,
})

local TimeLabel = Tab:CreateLabel("Thời Gian Hoạt Động: 0.00s")

-- Vòng lặp logic
spawn(function()
    local activeTime = 0
    local lastTick = tick()
    
    while true do
        if getgenv().AutoR then
            local start = tick()
            
            -- Thực hiện thao tác
            game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.R, false, game)
            task.wait(0.01)
            game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.R, false, game)
            
            -- Tính thời gian hoạt động
            activeTime = activeTime + (tick() - start) + 0.35
            TimeLabel:Set("Active Time: " .. string.format("%.2fs", activeTime))
            
            task.wait(0.35)
        else
            activeTime = 0
            TimeLabel:Set("Active Time: 0.00s")
            task.wait(0.1)
        end
    end
end)