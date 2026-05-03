-- Mango Asset Loader
-- Author: godloike
-- Project: Mango (v2)

local InsertService = game:GetService("InsertService")
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

local assetId = 78145948946458 -- Your provided Model ID

local success, model = pcall(function()
    return InsertService:LoadAsset(assetId)
end)

if success and model then
    -- Assets loaded via InsertService are placed in a Model wrapper
    -- We need to find the ScreenGui ("own ss") inside it
    local gui = model:FindFirstChildWhichIsA("ScreenGui") or model:FindFirstChild("own ss")
    
    if gui then
        gui.Parent = playerGui
        print("Mango GUI successfully loaded.")[cite: 1]

        -----------------------------------------------------------
        -- INTEGRATING FUNCTIONS
        -----------------------------------------------------------
        
        -- 1. Clear Function Logic
        local mainFrame = gui:FindFirstChild("Main", true)
        local frame1 = mainFrame and mainFrame:FindFirstChild("Frame1")
        local textBox = frame1 and frame1:FindFirstChild("TextBox")
        local clearButton = mainFrame and mainFrame:FindFirstChild("Cle") -- Based on image_6d6b4f.png

        if clearButton and textBox then
            clearButton.MouseButton1Click:Connect(function()
                textBox.Text = "-- Script Cleared!"
                task.wait(0.6)
                textBox.Text = ""
            end)
        end

        -- Note: I am ready to add the 'Exe' and 'R6' functions here 
        -- once you send them![cite: 1]

    else
        warn("Mango Error: ScreenGui not found inside the model.")[cite: 1]
    end
else
    warn("Mango Error: Failed to load asset. Make sure the model is Public or owned by you.")[cite: 1]
end
