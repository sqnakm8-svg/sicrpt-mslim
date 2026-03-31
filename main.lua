--[[
    WALL HOP SCRIPT - BY MUSLIM (حقوق مسلم)
    Description: Allows you to jump off walls to climb them.
--]]

local Player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- إعدادات السكربت
local WallHopEnabled = true
local JumpPower = 50 -- قوة القفزة عند لمس الجدار
local MuslimCredits = "بواسطة مسلم"

-- إنشاء تنبيه بسيط بالحقوق عند التشغيل
local function showCredits()
    local sg = Instance.new("ScreenGui", Player.PlayerGui)
    local txt = Instance.new("TextLabel", sg)
    txt.Size = UDim2.new(0, 200, 0, 50)
    txt.Position = UDim2.new(0.5, -100, 0.1, 0)
    txt.BackgroundTransparency = 1
    txt.TextColor3 = Color3.fromRGB(255, 255, 255)
    txt.TextStrokeTransparency = 0
    txt.Font = Enum.Font.GothamBold
    txt.TextSize = 20
    txt.Text = "Wall Hop: " .. MuslimCredits
    
    task.wait(3)
    txt:Destroy()
end

showCredits()

-- منطق الـ Wall Hop
RunService.Stepped:Connect(function()
    if not WallHopEnabled then return end
    
    local Character = Player.Character
    if not Character then return end
    
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")
    local RootPart = Character:FindFirstChild("HumanoidRootPart")
    
    if Humanoid and RootPart then
        -- التحقق من وجود جدار أمام اللاعب
        local RayParam = RaycastParams.new()
        RayParam.FilterDescendantsInstances = {Character}
        RayParam.FilterType = Enum.RaycastFilterType.Blacklist
        
        -- إطلاق شعاع (Raycast) للتأكد من ملامسة الجدار
        local RaycastResult = workspace:Raycast(RootPart.Position, RootPart.CFrame.LookVector * 2, RayParam)
        
        if RaycastResult and UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            -- إعطاء دفعة للأعلى إذا كان اللاعب يضغط مسافة ويلامس جداراً
            RootPart.Velocity = Vector3.new(RootPart.Velocity.X, JumpPower, RootPart.Velocity.Z)
        end
    end
end)

print("Wall Hop Loaded - Credits: Muslim")
