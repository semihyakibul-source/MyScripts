-- Rayfield UI Kütüphanesini Yükle (Dışarıdan çekiyoruz)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- ANA PENCEREYİ OLUŞTUR
local Window = Rayfield:CreateWindow({
   Name = "Brainrot Helper v1.0",
   LoadingTitle = "Script Hazırlanıyor...",
   LoadingSubtitle = "by Semih",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "BrainrotSemih",
      FileName = "Ayarlar"
   },
   Discord = {
      Enabled = false,
      Invite = "",
      DiscordValue = ""
   },
   KeySystem = false -- Şifre sistemi kapalı
})

-- SEKME (TAB) OLUŞTUR
local MainTab = Window:CreateTab("Ana Özellikler", 4483362458) -- Simge ID'si

-- DEĞİŞKENLER VE HİZMETLER
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local humRoot = character:WaitForChild("HumanoidRootPart")

-- Varsayılan Ayarlar
local _G = {
    SpeedEnabled = false,
    CurrentSpeed = 50,
    AutoCollectEnabled = false
}

-- karakter yenilendiğinde humanoidi güncelle
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoid = newChar:WaitForChild("Humanoid")
    humRoot = newChar:WaitForChild("HumanoidRootPart")
    if _G.SpeedEnabled then humanoid.WalkSpeed = _G.CurrentSpeed end
end)

-- SEKMEYE ÖĞELER EKLEME

-- 1. HIZ BÖLÜMÜ (SPEED)
local SpeedSection = MainTab:CreateSection("Hız Hilesi")

MainTab:CreateToggle({
   Name = "Hızı Aktif Et",
   CurrentValue = false,
   Flag = "SpeedToggle", 
   Callback = function(Value)
      _G.SpeedEnabled = Value
      if Value then
          humanoid.WalkSpeed = _G.CurrentSpeed
      else
          humanoid.WalkSpeed = 16 -- Normal hıza döndür
      end
   end,
})

MainTab:CreateSlider({
   Name = "Hız Ayarı",
   Min = 16,
   Max = 300,
   CurrentValue = 50,
   Flag = "SpeedSlider",
   Callback = function(Value)
      _G.CurrentSpeed = Value
      -- Eğer toggle açıksa hızı hemen güncelle
      if _G.SpeedEnabled then
          humanoid.WalkSpeed = Value
      end
   end,
})

-- 2. OTOMATİK TOPLAMA BÖLÜMÜ (AUTO-COLLECT)
local CollectSection = MainTab:CreateSection("Otomatik Toplama")

MainTab:CreateToggle({
   Name = "Oto Topla (Beyinleri Mıknatısla)",
   CurrentValue = false,
   Flag = "CollectToggle",
   Callback = function(Value)
      _G.AutoCollectEnabled = Value
   end,
})

-- Arka planda çalışan toplama döngüsü
task.spawn(function()
    while true do
        if _G.AutoCollectEnabled and character and humRoot then
            for _, obj in pairs(game.Workspace:GetDescendants()) do
                -- Oyunun içindeki beyin nesnesinin adını kontrol et (Genelde 'Brain' veya TouchInterest içerir)
                if (obj.Name == "Brain" or obj:FindFirstChild("TouchInterest")) and obj:IsA("BasePart") then
                    local distance = (humRoot.Position - obj.Position).Magnitude
                    -- 50 birim yakınsa topla
                    if distance < 50 then
                        firetouchinterest(humRoot, obj, 0)
                        firetouchinterest(humRoot, obj, 1)
                    end
                end
            end
        end
        task.wait(0.5) -- Sunucuyu yormamak için bekleme
    end
end)

-- 3. EKSTRA BÖLÜMÜ
local ExtraSection = MainTab:CreateSection("Ekstralar")

MainTab:CreateButton({
   Name
