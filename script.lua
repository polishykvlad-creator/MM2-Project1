-- Переписано на стабільну бібліотеку Rayfield
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "MM2 Trade Helper | Project",
   LoadingTitle = "Завантаження меню...",
   LoadingSubtitle = "by Vlada",
   ConfigurationSaving = {
      Enabled = false
   },
   KeySystem = false
})

local Tab = Window:CreateTab("Головна", 4483345906)

Tab:CreateSection("Університетський проєкт")

Tab:CreateToggle({
   Name = "Візуальний фікс картинок",
   CurrentValue = false,
   Flag = "VisualTradeToggle",
   Callback = function(Value)
      _G.VisualTradeActive = Value
      if Value then
         Rayfield:Notify({
            Title = "Система",
            Content = "Візуальний режим активовано (Локально)",
            Duration = 3,
            Image = 4483345906,
         })
         
         task.spawn(function()
            while _G.VisualTradeActive do
               pcall(function()
                  local playerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
                  -- Шукаємо UI трейду у грі
                  local tradeGui = playerGui:FindFirstChild("Trade", true) or playerGui:FindFirstChild("TradeGui", true)
                  
                  if tradeGui and tradeGui.Visible then
                     local mySlots = tradeGui:FindFirstChild("YourOffer", true) or tradeGui:FindFirstChild("MySlots", true)
                     if mySlots then
                        for _, slot in pairs(mySlots:GetChildren()) do
                           if slot:IsA("ImageLabel") or slot:FindFirstChildOfClass("ImageLabel") then
                              local img = slot:IsA("ImageLabel") and slot or slot:FindFirstChildOfClass("ImageLabel")
                              if img.Image ~= "" then
                                 img.ImageTransparency = 0
                                 img.Visible = true
                              end
                           end
                        end
                     end
                  end
               end)
               task.wait(0.5)
            end
         end)
      else
         Rayfield:Notify({
            Title = "Система",
            Content = "Візуальний режим вимкнено",
            Duration = 3,
            Image = 4483345906,
         })
      end
   end,
})
