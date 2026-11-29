-- SPAMZX | AURA POR CLICK
-- Delta Executor - Android
-- Sem avanço automático de mundos

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer

local Rayfield = loadstring(game:HttpGet(
    "https://sirius.menu/rayfield"
))()

local Window = Rayfield:CreateWindow({
    Name = "spamzx | Aura por Click",
    LoadingTitle = "spamzx",
    LoadingSubtitle = "Auto Farm Trofeus",
    ConfigurationSaving = {
        Enabled = false
    }
})

local Tab = Window:CreateTab("Auto Farm", 4483362458)

local Farming = false
local Target = nil
local Busy = false

local function FindOrangePlatform()
    local Character = Player.Character
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

    if not Root then return nil end

    local Nearest, Distance = nil, 150

    for _, Part in ipairs(workspace:GetDescendants()) do
        if Part:IsA("BasePart") and Part.Transparency < 1 then
            local C = Part.Color

            if C.R > 0.8 and C.G > 0.3
                and C.G < 0.8 and C.B < 0.3
                and Part.Size.X > 3 and Part.Size.Z > 3 then

                local D = (Root.Position - Part.Position).Magnitude

                if D < Distance then
                    Distance = D
                    Nearest = Part
                end
            end
        end
    end

    return Nearest
end

Tab:CreateButton({
    Name = "Marcar plataforma laranja",
    Callback = function()
        Target = FindOrangePlatform()

        if Target then
            Rayfield:Notify({
                Title = "spamzx",
                Content = "Plataforma encontrada!",
                Duration = 4
            })
        else
            Rayfield:Notify({
                Title = "spamzx",
                Content = "Nao encontrei a plataforma.",
                Duration = 4
            })
        end
    end
})

Tab:CreateButton({
    Name = "Teleportar para os trofeus",
    Callback = function()
        if not Target or not Target.Parent then
            Target = FindOrangePlatform()
        end

        local Character = Player.Character
        local Root = Character and Character:FindFirstChild("HumanoidRootPart")

        if Root and Target then
            Root.CFrame = Target.CFrame + Vector3.new(0, 4, 0)
        end
    end
})

Tab:CreateToggle({
    Name = "Auto Farm Trofeus",
    CurrentValue = false,
    Callback = function(Value)
        Farming = Value

        if Value and not Target then
            Target = FindOrangePlatform()
        end

        if Value and not Target then
            Farming = false
            Rayfield:Notify({
                Title = "spamzx",
                Content = "Marque a plataforma primeiro.",
                Duration = 4
            })
            return
        end

        if Value then
            task.spawn(function()
                while Farming do
                    if not Busy and Target and Target.Parent then
                        Busy = true

                        local Character = Player.Character
                        local Root = Character and Character:FindFirstChild("HumanoidRootPart")
                        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

                        if Root and Humanoid then
                            Root.CFrame = Target.CFrame + Vector3.new(0, 7, 0)
                            task.wait(0.25)

                            if Farming then
                                Root.CFrame = Target.CFrame + Vector3.new(0, 3, 0)
                                Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                            end
                        end

                        Busy = false
                    end

                    task.wait(0.8)
                end
            end)
        end
    end
})

Tab:CreateButton({
    Name = "STOP ALL",
    Callback = function()
        Farming = false
        Busy = false
        Rayfield:Notify({
            Title = "spamzx",
            Content = "Auto Farm desligado!",
            Duration = 3
        })
    end
})

