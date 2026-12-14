local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
game:IsLoaded()
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
Players.LocalPlayer:WaitForChild("PlayerGui")
local PlayerScripts = Players.LocalPlayer:WaitForChild("PlayerScripts")
local TossClient = PlayerScripts:WaitForChild("TossClient")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Config = Shared:WaitForChild("Config")
local module = require(Config)
local Net = Shared:WaitForChild("Net")
local module2 = require(Net)
local Fmt = Shared:WaitForChild("Fmt")
require(Fmt)
local Trails = Shared:WaitForChild("Trails")
require(Trails)
local PlayGifts = Shared:WaitForChild("PlayGifts")
require(PlayGifts)
local State = TossClient:WaitForChild("State")
local module3 = require(State)
local Reveal = TossClient:WaitForChild("Reveal")
require(Reveal)
local response = game:HttpGet("https://raw.githubusercontent.com/OysterZone/Apk/refs/heads/arena/22eab8b0-apk/madara/IdkWhatThisIsYet.lua")
local result = loadstring(response)()
local response2 = game:HttpGet("https://raw.githubusercontent.com/OysterZone/Apk/refs/heads/arena/22eab8b0-apk/madara/IdkWhatThisIsYet2.lua")
local result2 = loadstring(response2)()
local response3 = game:HttpGet("https://raw.githubusercontent.com/OysterZone/Apk/refs/heads/arena/22eab8b0-apk/madara/IdkWhatThisIsYet3.lua")
local result3 = loadstring(response3)()
local Window = result:CreateWindow({
	Title = "Project Madara",
	Acrylic = false,
	MinimizeKey = Enum.KeyCode.LeftControl,
	MinimizeText = "Project Madara",
	Size = UDim2.fromOffset(620, 480),
	SubTitle = "Throw An Egg Into Space",
	TabWidth = 140,
	Theme = "Dark"
})
Window:AddTabSection("Farming")
local Tab = Window:AddTab({ Title = "Throwing", Icon = "rbxassetid://10723345518" })
local Tab2 = Window:AddTab({ Title = "Index Farm", Icon = "rbxassetid://10709781717" })
local Tab3 = Window:AddTab({ Title = "Training", Icon = "rbxassetid://10723376114" })
local Tab4 = Window:AddTab({ Title = "Upgrades", Icon = "rbxassetid://10734952479" })
local Tab5 = Window:AddTab({ Title = "Rewards", Icon = "rbxassetid://10723396402" })
Window:AddTabSection("System")
local Tab6 = Window:AddTab({ Title = "Webhook", Icon = "rbxassetid://10709775704" })
local Tab7 = Window:AddTab({ Title = "Player", Icon = "rbxassetid://10747373176" })
local Tab8 = Window:AddTab({ Title = "Discord", Icon = "rbxassetid://10734888000" })
local Tab9 = Window:AddTab({ Title = "Settings", Icon = "rbxassetid://10734950309" })
getgenv().ProjectMadaraOptions = result.Options
for i, v in ipairs(module.Pets) do
end
for i2, v2 in ipairs(module.Mutations) do
end
Tab:AddParagraph({ Title = "Throw Tracker", Content = "Tracker disabled." })
Tab:AddToggle("AutoThrow", { Title = "Auto Throw (Perfect)", Default = false })
local result4 = module.levelOf(module3.data)
local result5 = module.levelStrength(result4)
Tab:AddSlider("ThrowPower", {
	Title = "Throw Power",
	Default = 0,
	Max = math.max(10, result5),
	Min = 0,
	Rounding = 0,
	Callback = function(state, arg8)
		if state then
			module2.Act:FireServer("power", math.floor(state))
		end
	end
})
Tab:AddToggle("SkipReveal", { Title = "Skip The Reveal", Default = true })
Tab:AddToggle("UseLuckyThrows", { Title = "Use Saved Lucky Throws", Default = false })
Tab:AddToggle("ShowThrowTracker", { Title = "Show Throw Tracker", Default = true })
Tab:AddToggle("AutoEquipBest", { Title = "Auto Equip Best Pets", Default = false })
local connection7 = module2.Note.OnClientEvent:Connect(function(arg9)
end)
Tab2:AddParagraph({ Title = "Index Farm Status", Content = "Idle." })
Tab2:AddToggle("AutoFarmIndex", { Title = "Auto Farm Index", Default = false })
Tab2:AddDropdown("EggOrder", {
	Title = "Egg Order",
	Default = "First to Last",
	Multi = false,
	Values = { "First to Last", "Last to First", "Least Missing" }
})
Tab2:AddSlider("GiveUpAfter", { Title = "Give Up On An Egg After", Default = 30, Max = 200, Min = 5, Rounding = 0 })
Tab2:AddToggle("AutoClaimIndexRewards", { Title = "Auto Claim Index Rewards", Default = false })
Tab2:AddToggle("AutoEquipBestTrail", { Title = "Auto Equip Best Trail", Default = false })
Tab3:AddToggle("AutoTrain", { Title = "Auto Train", Default = false })
Tab3:AddToggle("AutoClaim2xBoost", { Title = "Auto Claim 2x Boost", Default = false })
local Toggle = Tab3:AddToggle("TrainThrowTurns", { Title = "Train And Throw In Turns", Default = false })
Tab3:AddSlider("TrainFor", { Title = "Train For (seconds)", Default = 30, Max = 300, Min = 5, Rounding = 0 })
Tab3:AddSlider("ThrowFor", { Title = "Throw For (seconds)", Default = 30, Max = 300, Min = 5, Rounding = 0 })
local Dropdown = Tab3:AddDropdown("TurnPriority", { Title = "Priority", Default = "Train", Multi = false, Values = { "Train", "Throw" } })
Toggle:OnChanged(function(arg10, arg11)
end)
Dropdown:OnChanged(function(arg12, arg13)
end)
Tab4:AddInput("KeepCash", { Title = "Keep Cash", Default = "0", Finished = true, Numeric = true, Placeholder = "0" })
Tab4:AddToggle("AutoUpgradeBar", { Title = "Auto Upgrade Bar", Default = false })
Tab4:AddToggle("AutoBuyPenSlots", { Title = "Auto Buy Pen Slots", Default = false })
Tab4:AddToggle("AutoBuyTrails", { Title = "Auto Buy Trails", Default = false })
Tab4:AddToggle("AutoCollectCash", { Title = "Auto Collect Cash", Default = false })
Tab4:AddToggle("AutoHatchEggs", { Title = "Auto Hatch Eggs", Default = false })
Tab5:AddToggle("AutoFreeGift", { Title = "Auto Free Gift", Default = false })
Tab5:AddToggle("AutoOfflineEarnings", { Title = "Auto Offline Earnings", Default = false })
Tab5:AddToggle("AutoDailyReward", { Title = "Auto Daily Reward", Default = false })
Tab5:AddToggle("AutoForeverChest", { Title = "Auto Free Forever Chest", Default = false })
Tab5:AddToggle("AutoGroupGift", { Title = "Auto Group Gift", Default = false })
Tab5:AddDropdown("AutoSellRarities", {
	Title = "Auto Sell Unequipped Pets",
	Default = {},
	Multi = true,
	Values = {
		"Common",
		"Uncommon",
		"Rare",
		"Epic",
		"Legendary",
		"Mythic",
		"Cosmic",
		"Secret",
		"Eternal",
		"Divine"
	}
})
Tab5:AddToggle("SellWeakestFull", { Title = "Sell Weakest When Bag Is Full", Default = false })
Tab6:AddInput("WebhookURL", {
	Title = "Discord Webhook URL",
	Default = "",
	Finished = true,
	Numeric = false,
	Placeholder = "https://discord.com/api/webhooks/..."
})
Tab6:AddToggle("WebhookRareHatches", { Title = "Log Rare & Mutated Hatches", Default = false })
Tab6:AddToggle("WebhookIndex", { Title = "Log New Index Pets", Default = false })
Tab6:AddButton({
	Title = "Test Webhook",
	Callback = function(state, arg15)
		if state then
			local result6 = DateTime.now():ToIsoDate()
			local json = HttpService:JSONEncode({
		embeds = {
			{
				color = 5793266,
				description = "Project Madara webhook connected!",
				footer = { text = "Project Madara • Throw An Egg Into Space" },
				timestamp = result6,
				title = "Webhook Test"
			}
		},
		username = "Project Madara"
	})
			request({ Body = json, Headers = { ["Content-Type"] = "application/json" }, Method = "POST", Url = result.Options.WebhookURL.Value })
		else
			local result7 = DateTime.now():ToIsoDate()
			local json2 = HttpService:JSONEncode({
		embeds = {
			{
				color = 5793266,
				description = "Project Madara webhook connected!",
				footer = { text = "Project Madara • Throw An Egg Into Space" },
				timestamp = result7,
				title = "Webhook Test"
			}
		},
		username = "Project Madara"
	})
			request({ Body = json2, Headers = { ["Content-Type"] = "application/json" }, Method = "POST", Url = result.Options.WebhookURL.Value })
		end
		result:Notify({
	Title = "Webhook",
	Content = "Test message sent!",
	Duration = 3,
	Icon = "rbxassetid://10709775704"
})
	end
})
Tab7:AddSlider("WalkSpeed", { Title = "Walk Speed", Default = 30, Max = 200, Min = 16, Rounding = 0 })
Tab7:AddToggle("InfiniteJump", { Title = "Infinite Jump", Default = false })
Tab7:AddButton({
	Title = "Teleport To My Pen",
	Callback = function(state, arg17)
		if state then
			local attribute = Players.LocalPlayer:GetAttribute("Plot")
			workspace:FindFirstChild("Map")
			local Plots = workspace.Map:FindFirstChild("Plots")
			local child = Plots:FindFirstChild("Plot" .. tostring(attribute))
			local Spawn = child:FindFirstChild("Spawn")
			local HumanoidRootPart = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart.CFrame = (Spawn.CFrame + Vector3.new(0, 4, 0))
		else
			local attribute2 = Players.LocalPlayer:GetAttribute("Plot")
			workspace:FindFirstChild("Map")
			local Plots2 = workspace.Map:FindFirstChild("Plots")
			local child2 = Plots2:FindFirstChild("Plot" .. tostring(attribute2))
			local Spawn2 = child2:FindFirstChild("Spawn")
			local HumanoidRootPart2 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart2.CFrame = (Spawn2.CFrame + Vector3.new(0, 4, 0))
		end
	end
})
Tab7:AddToggle("AntiAFK", { Title = "Anti AFK", Default = true })
Tab7:AddButton({
	Title = "Unload Script",
	Callback = function(state, arg19)
	end
})
local connection8 = RunService.Heartbeat:Connect(function(deltaTime)
end)
local connection9 = UserInputService.JumpRequest:Connect(function(arg20)
end)
local connection10 = Players.LocalPlayer.Idled:Connect(function(idleTime)
end)
Tab8:AddParagraph({
	Title = "Project Madara Discord",
	Content = "Join our Discord for updates, support, configs, and new releases!\nInvite Code: tu9nfh8Ctp\nLink: https://discord.gg/tu9nfh8Ctp"
})
Tab8:AddButton({
	Title = "Copy Discord Invite",
	Callback = function(state, arg22)
		setclipboard("https://discord.gg/tu9nfh8Ctp")
		result:Notify({
	Title = "Discord",
	Content = "Copied invite: discord.gg/tu9nfh8Ctp",
	Duration = 4,
	Icon = "rbxassetid://10734888000"
})
	end
})
result2:SetLibrary(result)
result3:SetLibrary(result)
result2:IgnoreThemeSettings()
result2:SetIgnoreIndexes({})
result3:SetFolder("ProjectMadara")
result2:SetFolder("ProjectMadara/ThrowAnEggIntoSpace")
result3:BuildInterfaceSection(Tab9)
result2:BuildConfigSection(Tab9)
getgenv().ProjectMadaraUnload = function(arg23, arg24)
	connection7:Disconnect()
	connection8:Disconnect()
	connection9:Disconnect()
	connection10:Disconnect()
	result:Destroy()
end
Window:SelectTab(1)
result2:LoadAutoloadConfig()
result:Notify({
	Title = "Project Madara",
	Content = "Throw An Egg Into Space loaded!",
	Duration = 4,
	Icon = "rbxassetid://10723345518"
})
