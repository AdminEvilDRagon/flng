-- Instances:

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TextButton = Instance.new("TextButton")
local TextLabel = Instance.new("TextLabel")
local UICorner_Frame = Instance.new("UICorner")
local UICorner_Button = Instance.new("UICorner")
local UIStroke_Frame = Instance.new("UIStroke")
local UIStroke_Button = Instance.new("UIStroke")

--Properties:

ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BackgroundTransparency = 0.25
Frame.BorderSizePixel = 0
Frame.Position = UDim2.new(0.35, 0, 0.38, 0)
Frame.Size = UDim2.new(0, 180, 0, 120)

UICorner_Frame.CornerRadius = UDim.new(0, 14)
UICorner_Frame.Parent = Frame

UIStroke_Frame.Thickness = 2
UIStroke_Frame.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke_Frame.Color = Color3.fromRGB(255, 255, 255)
UIStroke_Frame.Transparency = 0.5
UIStroke_Frame.Parent = Frame

TextButton.Parent = Frame
TextButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TextButton.BackgroundTransparency = 0.15
TextButton.BorderSizePixel = 0
TextButton.Position = UDim2.new(0.1, 0, 0.55, 0)
TextButton.Size = UDim2.new(0, 145, 0, 40)
TextButton.Font = Enum.Font.GothamBold
TextButton.Text = "Off"
TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TextButton.TextSize = 22

UICorner_Button.CornerRadius = UDim.new(0, 10)
UICorner_Button.Parent = TextButton

UIStroke_Button.Thickness = 1.8
UIStroke_Button.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke_Button.Color = Color3.fromRGB(255, 255, 255)
UIStroke_Button.Transparency = 0.45
UIStroke_Button.Parent = TextButton

TextLabel.Parent = Frame
TextLabel.BackgroundTransparency = 1
TextLabel.Position = UDim2.new(0.08, 0, 0.1, 0)
TextLabel.Size = UDim2.new(0, 155, 0, 35)
TextLabel.Font = Enum.Font.GothamBold
TextLabel.Text = "Fling Player"
TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.TextSize = 26

-- Scripts:

local function CTIKC_fake_script()
    local script = Instance.new('LocalScript', TextButton)

    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local RunService = game:GetService("RunService")
    local Players = game:GetService("Players")
    
    local toggleButton = script.Parent
    local hiddenfling = false
    
    if not ReplicatedStorage:FindFirstChild("juisdfj0i32i0eidsuf0iok") then
        local detection = Instance.new("Decal")
        detection.Name = "juisdfj0i32i0eidsuf0iok"
        detection.Parent = ReplicatedStorage
    end
    
    local function fling()
        local hrp, c, vel, movel = nil, nil, nil, 0.1
        local lp = Players.LocalPlayer
    
        while true do
            RunService.Heartbeat:Wait()
            if hiddenfling then
                while hiddenfling and not (c and c.Parent and hrp and hrp.Parent) do
                    RunService.Heartbeat:Wait()
                    c = lp.Character
                    hrp = c and c:FindFirstChild("HumanoidRootPart")
                end
    
                if hiddenfling then
                    vel = hrp.Velocity
                    hrp.Velocity = vel * 1000000 + Vector3.new(0, 1000000, 0)
                    RunService.RenderStepped:Wait()
                    if c and c.Parent and hrp and hrp.Parent then
                        hrp.Velocity = vel
                    end
                    RunService.Stepped:Wait()
                    if c and c.Parent and hrp and hrp.Parent then
                        hrp.Velocity = vel + Vector3.new(0, movel, 0)
                        movel = movel * -1
                    end
                end
            end
        end
    end
    
    toggleButton.MouseButton1Click:Connect(function()
        hiddenfling = not hiddenfling
        toggleButton.Text = hiddenfling and "On" or "Off"
    end)
    
    fling()
end
coroutine.wrap(CTIKC_fake_script)()

local function FFJFK_fake_script()
    local script = Instance.new('LocalScript', Frame)

    script.Parent.Active = true
    script.Parent.Draggable = true
end
coroutine.wrap(FFJFK_fake_script)()
