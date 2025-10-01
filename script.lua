--// Free Emotes Hub (Versão Simplificada e Otimizada)
--// Script refeito para facilitar adição de novos emotes

--== Configuração dos Emotes ==--
local Emotes = {
    {name = "Shake it - In a circle!", id = 86221080031988},
    -- adicione novos emotes só colocando aqui ↑
}

--== Serviços do Roblox ==--
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")

--== Função para executar emote ==--
local function PlayEmote(emoteId)
    if not humanoid then
        player.CharacterAdded:Wait()
        humanoid = player.Character:WaitForChild("Humanoid")
    end

    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://"..emoteId
    local track = humanoid:LoadAnimation(anim)
    track:Play()
end

--== Interface Simples ==--
local ScreenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
ScreenGui.Name = "FreeEmoteHub"

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 200, 0, #Emotes * 45 + 10)
Frame.Position = UDim2.new(0.05, 0, 0.2, 0)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Frame.BorderSizePixel = 0

--== Função para criar botão ==--
local function CreateButton(emote, yPos)
    local button = Instance.new("TextButton", Frame)
    button.Size = UDim2.new(0, 180, 0, 40)
    button.Position = UDim2.new(0, 10, 0, yPos)
    button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.SourceSansBold
    button.TextSize = 16
    button.Text = emote.name .. (emote.price and (" | $"..emote.price) or "")
    
    button.MouseButton1Click:Connect(function()
        PlayEmote(emote.id)
    end)
end

--== Criar botões automaticamente ==--
for i, emote in ipairs(Emotes) do
    CreateButton(emote, (i-1) * 45 + 5)
end

print("✅ Free Emotes Hub carregado com sucesso!")
