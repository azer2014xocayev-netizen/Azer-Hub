   local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

   local Window = Rayfield:CreateWindow({
      Name = "Azer",
      Icon = 0,
      LoadingTitle = "Loading...",
      LoadingSubtitle = "by Azer",
      ShowText = "Rayfield",
      Theme = "Default",

      ToggleUIKeybind = "K",

      DisableRayfieldPrompts = false,
      DisableBuildWarnings = false,

      ConfigurationSaving = {
         Enabled = true,
         FolderName = nil,
         FileName = "Azer"
      },

      Discord = {
         Enabled = false,
         Invite = "noinvitelink",
         RememberJoins = true
      },

      KeySystem = false,
      KeySettings = {
         Title = "Azer",
         Subtitle = "Key System",
         Note = "No method of obtaining the key is provided",
         FileName = "Key",
         SaveKey = true,
         GrabKeyFromSite = false,
         Key = {"Azer"}
      }
   })

   -- Main Tab
   local Tab = Window:CreateTab("Main", 4483362458)

   Tab:CreateSlider({
      Name = "WalkSpeed",
      Range = {16, 500},
      Increment = 10,
      Suffix = "Speed",
      CurrentValue = 16,
      Flag = "WalkSpeedSlider", 
      Callback = function(Value)
         local char = game.Players.LocalPlayer.Character
         if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
               hum.WalkSpeed = Value
            end
         end
      end,
   })

   Tab:CreateSlider({
      Name = "JumpPower",
      Range = {50, 250},
      Increment = 10,
      Suffix = "JumpPower",
      CurrentValue = 50,
      Flag = "JumpPowerSlider", 
      Callback = function(Value)
         local char = game.Players.LocalPlayer.Character
         if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
               hum.JumpPower = Value
            end
         end
      end,
   })

   getgenv().InfiniteJumpEnabled = false
   local InfiniteJumpConnection

   Tab:CreateToggle({
      Name = "Infinite Jump",
      CurrentValue = false,
      Flag = "InfiniteJump", 
      Callback = function(Value)
         getgenv().InfiniteJumpEnabled = Value
         
         if Value then
            if not InfiniteJumpConnection then
               InfiniteJumpConnection = game:GetService("UserInputService").JumpRequest:Connect(function()
                  if getgenv().InfiniteJumpEnabled then
                     local char = game.Players.LocalPlayer.Character
                     if char then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum then
                           hum:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                     end
                  end
               end)
            end
            Rayfield:Notify({
               Title = "Infinite Jump",
               Content = "Enabled — just keep jumping!",
               Duration = 3.5
            })
         else
            Rayfield:Notify({
               Title = "Infinite Jump",
               Content = "Disabled",
               Duration = 3
            })
         end
      end,
   })
local Button = Tab:CreateButton({
   Name = "Infinite Yield",
   Callback = function(C)
   C=loadstring(game:HttpGet("https://obj.wearedevs.net/2/scripts/Infinite%20Yield.lua"))()
   end,
})
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local antiAfkConnection

Tab:CreateToggle({
   Name = "Anti AFK",
   CurrentValue = false,
   Callback = function(v)
      if v then
         if antiAfkConnection then return end
         antiAfkConnection = Players.LocalPlayer.Idled:Connect(function()
            VirtualUser:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
            task.wait(1)
            VirtualUser:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
         end)
      else
         if antiAfkConnection then
            antiAfkConnection:Disconnect()
            antiAfkConnection = nil
         end
      end
   end
})

   -- Steal A Brainrot Tab (name unchanged)
   local Tab = Window:CreateTab("Steal A Brainrot", 4483362458)

   local Button = Tab:CreateButton({
      Name = "Chilin Hub",
      Callback = function(a)
      a=loadstring(game:HttpGet("https://pastefy.app/3P0o3D66/raw", true))()
      end,
   })
   local Button = Tab:CreateButton({
      Name = "ZZZZ Hub",
      Callback = function(V)
      V=loadstring(game:HttpGet("https://pastefy.app/DHyT4Zoi/raw"))()
      end,
   })
local Button = Tab:CreateButton({
      Name = "FrostWare",
      Callback = function(a)
      a=loadstring(game:HttpGet("https://raw.githubusercontent.com/Jake-Brock/Scripts/main/Fw%20SAB.lua",true))()
   })
   -- Visuals Tab (with unchanged "ESP" button name)
   local Tab = Window:CreateTab("Visuals", 4483362458)

   -- ESP storage & connections
   local ESP_Enabled = false
   local ESP_Storage = Instance.new("Folder")
   ESP_Storage.Name = "Highlight_Storage"
   ESP_Storage.Parent = game:GetService("CoreGui")

   local ESP_Connections = {}

   local function ApplyHighlight(plr)
      if plr == game.Players.LocalPlayer then return end
      
      local Highlight = ESP_Storage:FindFirstChild(plr.Name)
      if not Highlight then
         Highlight = Instance.new("Highlight")
         Highlight.Name = plr.Name
         Highlight.FillColor = Color3.fromRGB(175, 25, 255)
         Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
         Highlight.FillTransparency = 0.5
         Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
         Highlight.OutlineTransparency = 0
         Highlight.Parent = ESP_Storage
      end
      
      if plr.Character then
         Highlight.Adornee = plr.Character
      end
      
      -- Store connection
      if ESP_Connections[plr] then
         ESP_Connections[plr]:Disconnect()
      end
      ESP_Connections[plr] = plr.CharacterAdded:Connect(function(char)
         Highlight.Adornee = char
      end)
   end

   local function RemoveHighlight(plr)
      local hl = ESP_Storage:FindFirstChild(plr.Name)
      if hl then hl:Destroy() end
      if ESP_Connections[plr] then
         ESP_Connections[plr]:Disconnect()
         ESP_Connections[plr] = nil
      end
   end

   local function ToggleESP(state)
      ESP_Enabled = state
      
      for _, plr in ipairs(game.Players:GetPlayers()) do
         if state then
            ApplyHighlight(plr)
         else
            RemoveHighlight(plr)
         end
      end
      
      Rayfield:Notify({
         Title = "ESP",
         Content = state and "Enabled" or "Disabled",
         Duration = 3
      })
   end

   -- ESP button (name stays "ESP" exactly)
   local Button = Tab:CreateButton({
      Name = "ESP",
      Callback = function()
         ToggleESP(not ESP_Enabled)
      end,
   })

   -- Handle players joining/leaving
   game.Players.PlayerAdded:Connect(function(plr)
      if ESP_Enabled then
         ApplyHighlight(plr)
      end
   end)

   game.Players.PlayerRemoving:Connect(RemoveHighlight)

   -- Initial players
   for _, plr in ipairs(game.Players:GetPlayers()) do
      if ESP_Enabled then
         ApplyHighlight(plr)
      end
   end

   Rayfield:LoadConfiguration()
