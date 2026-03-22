-- Steal a Brainrot - Helper Script
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- AYARLAR (Burayı isteğine göre değiştirebilirsin)
local walkSpeed = 50 -- Normal hız 16'dır, 50 oldukça hızlıdır
local autoCollect = true -- Otomatik toplama açık mı?

-- 1. HIZ HİLESİ (WalkSpeed)
humanoid.WalkSpeed = walkSpeed

-- 2. OTOMATİK TOPLAMA (Auto-Collect)
-- Bu döngü her saniye etraftaki beyinleri kontrol eder
task.spawn(function()
    while autoCollect do
        for _, obj in pairs(game.Workspace:GetDescendants()) do
            -- Oyunun içindeki beyin nesnesinin adını "Brain" veya "Part" olarak kontrol et
            -- Eğer beyinlerin adı farklıysa (örneğin 'Item') aşağıyı ona göre güncelle
            if (obj.Name == "Brain" or obj:FindFirstChild("TouchInterest")) and obj:IsA("BasePart") then
                local distance = (character.HumanoidRootPart.Position - obj.Position).Magnitude
                
                -- Eğer beyin sana 50 stud (birim) yakınsa otomatik toplar
                if distance < 50 then
                    firetouchinterest(character.HumanoidRootPart, obj, 0) -- Dokunma efektini simüle eder
                    firetouchinterest(character.HumanoidRootPart, obj, 1)
                end
            end
        end
        task.wait(0.5) -- Sunucuyu yormamak için kısa bekleme
    end
end)

-- 3. SONSUZ ZIPLAMA (Infinite Jump)
game:GetService("UserInputService").JumpRequest:Connect(function()
    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end)

print("Script Basariyla Yuklendi! Hız: " .. walkSpeed)
