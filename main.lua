local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local switchDelay = 0.08
local enabled = false
local maxDistance = 3000
local startPosition = nil

local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 126, 0, 56)
toggleButton.Position = UDim2.new(0.5, -63, 0, 40)
toggleButton.Text = "OFF"
toggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
toggleButton.TextColor3 = Color3.new(1, 1, 1)
toggleButton.TextScaled = true
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = toggleButton

toggleButton.MouseButton1Click:Connect(function()
    enabled = not enabled
    if enabled then
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            startPosition = hrp.Position
            toggleButton.Text = "Kill All"
            toggleButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        else
            enabled = false
        end
    else
        startPosition = nil
        toggleButton.Text = "OFF"
        toggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    end
end)

task.spawn(function()
    while true do
        if enabled and startPosition then
            local otherPlayers = {}
            
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local targetHRP = plr.Character:FindFirstChild("HumanoidRootPart")
                    local targetHum = plr.Character:FindFirstChild("Humanoid")
                    
                    if targetHRP and targetHum and targetHum.Health > 0 then
                        local dist = (targetHRP.Position - startPosition).Magnitude
                        if dist <= maxDistance then
                            table.insert(otherPlayers, plr)
                        end
                    end
                end
            end
            
            if #otherPlayers > 0 then
                local target = otherPlayers[math.random(1, #otherPlayers)]
                local myChar = LocalPlayer.Character
                local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
                
                if myHRP and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                    myHRP.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0.8, 6.0)
                end
            end
            task.wait(switchDelay)
        else
            task.wait(0.1)
        end
    end
end)
