local NguoiChoi = game:GetService("Players").LocalPlayer
local Camera = workspace.CurrentCamera
local VongLap = game:GetService("RunService")
--Gui mẫu
task.spawn(function()
    local pg = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    local sg = Instance.new("ScreenGui", pg)
    sg.Name = "StatusGUI" sg.ResetOnSpawn = false
    local lb = Instance.new("TextLabel", sg)
    lb.Size = UDim2.new(0, 200, 0, 40) lb.Position = UDim2.new(0.5, -100, 0.05, 0)
    lb.BackgroundColor3 = Color3.fromRGB(0, 0, 0) lb.BackgroundTransparency = 0.5
    lb.BorderSizePixel = 0 lb.Font = Enum.Font.GothamBold lb.TextSize = 16
    lb.TextColor3 = Color3.fromRGB(0, 255, 0) lb.Text = "SCRIPT CREATOR: T7qT7"
    Instance.new("UICorner", lb).CornerRadius = UDim.new(0, 8)
end)

local lucDay, ketNoi

game:GetService("UserInputService").TouchTapInWorld:Connect(function()
	local Than = NguoiChoi.Character and NguoiChoi.Character:FindFirstChild("HumanoidRootPart")
	if not Than then return end

	if lucDay then 
		lucDay, ketNoi = lucDay:Destroy(), ketNoi:Disconnect()
	else 
		lucDay = Instance.new("BodyVelocity", Than)
		lucDay.MaxForce = Vector3.one * math.huge
		ketNoi = VongLap.RenderStepped:Connect(function()
			lucDay.Velocity = Camera.CFrame.LookVector * 50
		end)
	end
end)
