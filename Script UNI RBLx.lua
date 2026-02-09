--[[ 
    LUNA HUB V44.0 - DYNAMIC CUSTOM SLIDE
    - Custom Slide: Sempre +50 Y da posição atual
    - TextBox para Velocidade do Custom Slide
    - WalkSpeed & JumpPower (Padrão 16)
    - Mantido Bypass: X 152.2 / Y 60
--]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- Variáveis de Estado
local savedCFrame = nil
local isSliding = false
local noclipEnabled = false
local flyEnabled = false
local spinEnabled = false

-- Variáveis de Atributos
local slideSpeed = 500
local customSlideSpeed = 500 -- Nova variável de velocidade
local flySpeed = 50
local spinSpeed = 20
local walkSpeedValue = 16
local jumpPowerValue = 16
local customDist = 900

local function Notify(txt)
    StarterGui:SetCore("SendNotification", {Title = "LUNA", Text = txt, Duration = 2})
end

-- UI Principal
local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 300, 0, 600)
Main.Position = UDim2.new(0.3, 0, 0.1, 0)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 15); Main.Active = true; Main.Draggable = true
Instance.new("UICorner", Main)

-- Botões de Abrir/Fechar
local MinBtn = Instance.new("TextButton", Main)
MinBtn.Size = UDim2.new(0, 30, 0, 30); MinBtn.Position = UDim2.new(1, -35, 0, 5)
MinBtn.Text = "X"; MinBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0); MinBtn.TextColor3 = Color3.new(1,1,1)
local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.Size = UDim2.new(0, 50, 0, 50); OpenBtn.Position = UDim2.new(0.02, 0, 0.4, 0)
OpenBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0); OpenBtn.Text = "LUNA"; OpenBtn.TextColor3 = Color3.new(1,1,1); OpenBtn.Visible = false; OpenBtn.Active = true; OpenBtn.Draggable = true
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1,0)
MinBtn.MouseButton1Click:Connect(function() Main.Visible = false; OpenBtn.Visible = true end)
OpenBtn.MouseButton1Click:Connect(function() Main.Visible = true; OpenBtn.Visible = false end)

-- Função para Criar Inputs
local function CreateInput(txt, pos, default, callback)
    local label = Instance.new("TextLabel", Main)
    label.Size = UDim2.new(0, 140, 0, 30); label.Position = pos; label.Text = txt; label.TextColor3 = Color3.new(1,1,1); label.BackgroundTransparency = 1; label.TextXAlignment = "Left"; label.TextSize = 12
    local box = Instance.new("TextBox", Main); box.Size = UDim2.new(0, 80, 0, 25); box.Position = pos + UDim2.new(0, 150, 0, 0)
    box.BackgroundColor3 = Color3.fromRGB(45,45,45); box.Text = tostring(default); box.TextColor3 = Color3.new(1,1,1)
    box.FocusLost:Connect(function() callback(tonumber(box.Text) or default) end); Instance.new("UICorner", box)
end

-- Layout dos Inputs
CreateInput("Slide Speed:", UDim2.new(0.05, 0, 0, 50), 500, function(v) slideSpeed = v end)
CreateInput("Custom Spd:", UDim2.new(0.05, 0, 0, 85), 500, function(v) customSlideSpeed = v end) -- Nova Velocidade
CreateInput("Fly Speed:", UDim2.new(0.05, 0, 0, 120), 50, function(v) flySpeed = v end)
CreateInput("Walk Speed:", UDim2.new(0.05, 0, 0, 155), 16, function(v) walkSpeedValue = v end)
CreateInput("Jump Power:", UDim2.new(0.05, 0, 0, 190), 16, function(v) jumpPowerValue = v end)
CreateInput("Slide Dist:", UDim2.new(0.05, 0, 0, 225), 900, function(v) customDist = v end)

-- Toggles
local function CreateToggle(txt, pos, func)
    local b = Instance.new("TextButton", Main); b.Size = UDim2.new(0, 270, 0, 30); b.Position = pos; b.Text = txt .. ": OFF"
    b.BackgroundColor3 = Color3.fromRGB(50, 20, 20); b.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(function()
        local s = func(); b.Text = txt .. (s and ": ON" or ": OFF")
        b.BackgroundColor3 = s and Color3.fromRGB(20, 50, 20) or Color3.fromRGB(50, 20, 20)
    end)
end

CreateToggle("FLY", UDim2.new(0.05, 0, 0, 270), function() flyEnabled = not flyEnabled return flyEnabled end)
CreateToggle("NOCLIP", UDim2.new(0.05, 0, 0, 305), function() noclipEnabled = not noclipEnabled return noclipEnabled end)
CreateToggle("SPIN MEME", UDim2.new(0.05, 0, 0, 340), function() spinEnabled = not spinEnabled return spinEnabled end)

-- Função Slide Customizado (+50 Y dinâmico)
local function StartCustomSlide()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp or isSliding then return end
    
    isSliding = true
    local startPos = hrp.Position
    local forwardDir = hrp.CFrame.LookVector
    
    -- Calcula destino: frente + 50 para cima do ponto de início
    local targetPos = (startPos + forwardDir * customDist)
    local targetY = startPos.Y + 50 
    local finalCFrame = CFrame.new(targetPos.X, targetY, targetPos.Z)

    local conn
    conn = RunService.Heartbeat:Connect(function(dt)
        local dist = (hrp.Position - finalCFrame.Position).Magnitude
        if dist > 2 then
            -- Usa a nova velocidade customSlideSpeed
            hrp.CFrame = hrp.CFrame:Lerp(finalCFrame, math.min((customSlideSpeed * dt)/dist, 1))
        else
            conn:Disconnect()
            isSliding = false
        end
    end)
end

-- Slide Original (Bypass 152.2 / Y 60)
local function StartSlide(useBypass)
    if not savedCFrame or isSliding then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    isSliding = true
    
    if useBypass then
        hrp.CFrame = CFrame.new(152.20, 60, hrp.Position.Z)
        task.wait(0.1)
        if hrp.Position.X < 151 then
            local target = CFrame.new(savedCFrame.X, 60, savedCFrame.Z)
            local conn
            conn = RunService.Heartbeat:Connect(function(dt)
                local dist = (hrp.Position - target.Position).Magnitude
                if dist > 1 then
                    hrp.CFrame = hrp.CFrame:Lerp(target, math.min((slideSpeed * dt)/dist, 1))
                else
                    conn:Disconnect()
                end
            end)
            repeat task.wait() until not conn.Connected
        end
    else
        local conn
        conn = RunService.Heartbeat:Connect(function(dt)
            local dist = (hrp.Position - savedCFrame.Position).Magnitude
            if dist > 1 then
                hrp.CFrame = hrp.CFrame:Lerp(savedCFrame, math.min((slideSpeed * dt)/dist, 1))
            else
                conn:Disconnect()
            end
        end)
        repeat task.wait() until not conn.Connected
    end

    hrp.CFrame = savedCFrame
    isSliding = false
end

-- Botões de Ação
local CustomBtn = Instance.new("TextButton", Main); CustomBtn.Size = UDim2.new(0.9, 0, 0, 40); CustomBtn.Position = UDim2.new(0.05, 0, 0, 385)
CustomBtn.Text = "EXECUTE CUSTOM SLIDE"; CustomBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 200); CustomBtn.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", CustomBtn)
CustomBtn.MouseButton1Click:Connect(StartCustomSlide)

local SaveBtn = Instance.new("TextButton", Main); SaveBtn.Size = UDim2.new(0.9, 0, 0, 40); SaveBtn.Position = UDim2.new(0.05, 0, 0, 430)
SaveBtn.Text = "SAVE POSITION"; SaveBtn.BackgroundColor3 = Color3.fromRGB(80,80,80); SaveBtn.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", SaveBtn)
SaveBtn.MouseButton1Click:Connect(function() savedCFrame = LocalPlayer.Character.HumanoidRootPart.CFrame Notify("Position Saved!") end)

-- Botões Flutuantes
local function CreateFloat(name, pos, color, bypass)
    local btn = Instance.new("TextButton", ScreenGui); btn.Size = UDim2.new(0, 65, 0, 65); btn.Position = pos; btn.BackgroundColor3 = color
    btn.Text = name; btn.TextColor3 = Color3.new(1,1,1); btn.Font = "GothamBold"; btn.TextSize = 10; btn.Active = true; btn.Draggable = true
    Instance.new("UICorner", btn).CornerRadius = UDim.new(1,0)
    btn.MouseButton1Click:Connect(function() StartSlide(bypass) end)
end
CreateFloat("SLIDE", UDim2.new(0.85, 0, 0.4, 0), Color3.fromRGB(0, 150, 255), false)
CreateFloat("BYPASS\n(152.2)", UDim2.new(0.85, 0, 0.52, 0), Color3.fromRGB(255, 120, 0), true)

-- Loop Infinito
local bv, bg
RunService.Stepped:Connect(function()
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        local hum = char.Humanoid
        local hrp = char:FindFirstChild("HumanoidRootPart")
        
        hum.WalkSpeed = walkSpeedValue
        hum.JumpPower = jumpPowerValue
        
        if flyEnabled and hrp then
            local cam = workspace.CurrentCamera.CFrame
            if not bv then
                bv = Instance.new("BodyVelocity", hrp); bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
                bg = Instance.new("BodyGyro", hrp); bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9); bg.P = 9e4
            end
            bg.CFrame = cam
            local dir = Vector3.new(0,0,0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.RightVector end
            bv.Velocity = dir * flySpeed
        else
            if bv then bv:Destroy() bv = nil end
            if bg then bg:Destroy() bg = nil end
        end

        if spinEnabled and hrp then hrp.CFrame *= CFrame.Angles(0, math.rad(spinSpeed), 0) end
        
        if noclipEnabled or isSliding then
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
    end
end)
