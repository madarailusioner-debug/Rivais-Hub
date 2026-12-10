
--[[
    RIVAIS HUB | PREMIUM ULTRA
    Fluent Renewed UI
    Access Key: Rivais
    Universal local utility hub
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local MarketplaceService = game:GetService("MarketplaceService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local ACCESS_KEY = "Rivais"
local FPS = 0
local Frames = 0
local LastUpdate = tick()
local ShowFPS = true
local ShowPing = true
local CrosshairEnabled = false
local CrosshairSize = 5
local CrosshairColor = Color3.fromRGB(170, 90, 255)
local CrosshairGui

-- KEY SYSTEM

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "RivaisHubKey"
KeyGui.ResetOnSpawn = false
KeyGui.DisplayOrder = 999
KeyGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(340, 205)
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 23)
Main.Parent = KeyGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(145, 75, 255)
Stroke.Thickness = 1.5
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Text = "RIVAIS HUB"
Title.TextColor3 = Color3.fromRGB(190, 130, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 23
Title.Parent = Main

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -20, 0, 25)
Subtitle.Position = UDim2.fromOffset(10, 43)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "PREMIUM ACCESS SYSTEM"
Subtitle.TextColor3 = Color3.fromRGB(160, 160, 175)
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextSize = 11
Subtitle.Parent = Main

local Input = Instance.new("TextBox")
Input.Size = UDim2.new(1, -40, 0, 38)
Input.Position = UDim2.fromOffset(20, 85)
Input.BackgroundColor3 = Color3.fromRGB(29, 29, 41)
Input.PlaceholderText = "Enter your access key..."
Input.Text = ""
Input.TextColor3 = Color3.new(1, 1, 1)
Input.Font = Enum.Font.Gotham
Input.TextSize = 14
Input.ClearTextOnFocus = false
Input.Parent = Main

Instance.new("UICorner", Input).CornerRadius = UDim.new(0, 7)

local Verify = Instance.new("TextButton")
Verify.Size = UDim2.new(1, -40, 0, 38)
Verify.Position = UDim2.fromOffset(20, 135)
Verify.BackgroundColor3 = Color3.fromRGB(125, 65, 220)
Verify.Text = "UNLOCK PREMIUM"
Verify.TextColor3 = Color3.new(1, 1, 1)
Verify.Font = Enum.Font.GothamBold
Verify.TextSize = 13
Verify.Parent = Main

Instance.new("UICorner", Verify).CornerRadius = UDim.new(0, 7)

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 20)
Status.Position = UDim2.fromOffset(0, 176)
Status.BackgroundTransparency = 1
Status.Text = "Waiting for authentication"
Status.TextColor3 = Color3.fromRGB(150, 150, 165)
Status.Font = Enum.Font.Gotham
Status.TextSize = 10
Status.Parent = Main

local function CreateHub()
    KeyGui:Destroy()

    local Source = game:HttpGet(
        "https://raw.githubusercontent.com/Soluna-Development/Library/refs/heads/main/Fluent.luau"
    )

    local Library = loadstring(Source)()

    local Window = Library:CreateWindow({
        Title = "RIVAIS HUB",
        SubTitle = "PREMIUM ULTRA EDITION",
        TabWidth = 150,
        Size = UDim2.fromOffset(750, 510),
        MinSize = Vector2.new(350, 350),
        Resize = true,
        Acrylic = true,
        Theme = "Darker",
        MinimizeKey = Enum.KeyCode.RightShift,
        Mobile = {
            WindowSize = UDim2.fromOffset(650, 850)
        }
    })

    local Tabs = {}

    local function AddTab(Name, Icon)
        Tabs[Name] = Window:CreateTab({
            Title = Name,
            Icon = Icon
        })
        return Tabs[Name]
    end

    local Home = AddTab("Home", "house")
    local Combat = AddTab("Combat", "crosshair")
    local Visuals = AddTab("Visuals", "eye")
    local PlayerTab = AddTab("Player", "user")
    local Weapons = AddTab("Weapons", "swords")
    local Rivals = AddTab("Rivals", "gamepad-2")
    local Universal = AddTab("Universal", "globe")
    local Settings = AddTab("Settings", "settings")

    -- HOME

    Home:CreateParagraph("Welcome", {
        Title = "Welcome to Rivais Hub",
        Content = "Premium Ultra Edition\nUniversal utility interface."
    })

    Home:CreateParagraph("Account", {
        Title = "Player Information",
        Content = "Username: " .. Player.Name ..
        "\nDisplay Name: " .. Player.DisplayName ..
        "\nUser ID: " .. Player.UserId
    })

    Home:CreateParagraph("Version", {
        Title = "Hub Information",
        Content = "Version: 1.0 Premium\nUI: Fluent Renewed\nAccess: Premium"
    })

    Home:CreateButton({
        Title = "Copy Username",
        Description = "Copy your Roblox username.",
        Callback = function()
            if setclipboard then
                setclipboard(Player.Name)
                Library:Notify({
                    Title = "Rivais Hub",
                    Content = "Username copied!",
                    Duration = 3
                })
            end
        end
    })

    -- COMBAT

    Combat:CreateParagraph("CombatInfo", {
        Title = "Combat Utilities",
        Content = "Local crosshair customization."
    })

    local function UpdateCrosshair()
        if not CrosshairGui then
            CrosshairGui = Instance.new("ScreenGui")
            CrosshairGui.Name = "RivaisCrosshair"
            CrosshairGui.IgnoreGuiInset = true
            CrosshairGui.ResetOnSpawn = false
            CrosshairGui.Parent = PlayerGui
        end

        CrosshairGui:ClearAllChildren()

        local Dot = Instance.new("Frame")
        Dot.Name = "Crosshair"
        Dot.Size = UDim2.fromOffset(CrosshairSize, CrosshairSize)
        Dot.Position = UDim2.fromScale(0.5, 0.5)
        Dot.AnchorPoint = Vector2.new(0.5, 0.5)
        Dot.BackgroundColor3 = CrosshairColor
        Dot.BorderSizePixel = 0
        Dot.Parent = CrosshairGui

        Instance.new("UICorner", Dot).CornerRadius =
            UDim.new(1, 0)
    end

    Combat:CreateToggle("Crosshair", {
        Title = "Custom Crosshair",
        Default = false,
        Callback = function(Value)
            CrosshairEnabled = Value

            if Value then
                UpdateCrosshair()
            elseif CrosshairGui then
                CrosshairGui:Destroy()
                CrosshairGui = nil
            end
        end
    })

    Combat:CreateSlider("CrossSize", {
        Title = "Crosshair Size",
        Default = 5,
        Min = 2,
        Max = 20,
        Rounding = 0,
        Callback = function(Value)
            CrosshairSize = Value
            if CrosshairEnabled then
                UpdateCrosshair()
            end
        end
    })

    Combat:CreateColorpicker("CrossColor", {
        Title = "Crosshair Color",
        Default = CrosshairColor,
        Callback = function(Value)
            CrosshairColor = Value
            if CrosshairEnabled then
                UpdateCrosshair()
            end
        end
    })

    -- VISUALS

    Visuals:CreateParagraph("VisualInfo", {
        Title = "Visual Settings",
        Content = "Customize your local interface."
    })

    Visuals:CreateToggle("FPSDisplay", {
        Title = "FPS Monitor",
        Default = true,
        Callback = function(Value)
            ShowFPS = Value
        end
    })

    Visuals:CreateToggle("PingDisplay", {
        Title = "Ping Monitor",
        Default = true,
        Callback = function(Value)
            ShowPing = Value
        end
    })

    -- PLAYER

    local PlayerInfo = PlayerTab:CreateParagraph("PlayerInfo", {
        Title = "Character Information",
        Content = "Loading..."
    })

    PlayerTab:CreateButton({
        Title = "Refresh Character Information",
        Callback = function()
            local Character = Player.Character
            local Humanoid = Character and
                Character:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                PlayerInfo:SetValue(
                    "Health: " .. math.floor(Humanoid.Health) ..
                    "\nMax Health: " .. Humanoid.MaxHealth ..
                    "\nWalkSpeed: " .. Humanoid.WalkSpeed ..
                    "\nJumpPower: " .. Humanoid.JumpPower
                )
            end
        end
    })

    -- WEAPONS

    Weapons:CreateParagraph("WeaponInfo", {
        Title = "Weapon Center",
        Content = "Rivals weapon information center."
    })

    Weapons:CreateDropdown("WeaponCategory", {
        Title = "Weapon Category",
        Values = {
            "Primary",
            "Secondary",
            "Melee",
            "Special"
        },
        Multi = false,
        Default = 1,
        Callback = function(Value)
            Library:Notify({
                Title = "Weapon Center",
                Content = "Selected: " .. Value,
                Duration = 3
            })
        end
    })

    Weapons:CreateParagraph("WeaponNote", {
        Title = "Weapon Details",
        Content = "Choose a category to organize your weapon preferences."
    })

    -- RIVALS

    local GameInfo = Rivals:CreateParagraph("GameInfo", {
        Title = "Game Detection",
        Content = "Place ID: " .. game.PlaceId ..
        "\nGame: " .. game.Name
    })

    Rivals:CreateButton({
        Title = "Refresh Game Information",
        Callback = function()
            GameInfo:SetValue(
                "Place ID: " .. game.PlaceId ..
                "\nGame: " .. game.Name ..
                "\nPlayers: " .. #Players:GetPlayers() ..
                "\nMax Players: " .. Players.MaxPlayers
            )
        end
    })

    -- UNIVERSAL

    local Monitor = Universal:CreateParagraph("Monitor", {
        Title = "Performance Monitor",
        Content = "Initializing..."
    })

    Universal:CreateButton({
        Title = "Refresh Performance",
        Callback = function()
            local Ping = "Unavailable"

            pcall(function()
                Ping = Stats.Network.ServerStatsItem[
                    "Data Ping"
                ]:GetValueString()
            end)

            Monitor:SetValue(
                "FPS: " .. FPS ..
                "\nPing: " .. Ping ..
                "\nPlayers: " .. #Players:GetPlayers()
            )
        end
    })

    Universal:CreateParagraph("Session", {
        Title = "Session Information",
        Content = "Session started successfully."
    })

    -- SETTINGS

    Settings:CreateParagraph("SettingsInfo", {
        Title = "Rivais Hub Settings",
        Content = "Premium Ultra Edition\nPress RIGHT SHIFT to minimize."
    })

    Settings:CreateButton({
        Title = "Unload Hub",
        Description = "Close the interface.",
        Callback = function()
            if CrosshairGui then
                CrosshairGui:Destroy()
            end
            Library:Unload()
        end
    })

    Window:SelectTab(1)

    Library:Notify({
        Title = "RIVAIS HUB",
        Content = "Premium access activated!",
        SubContent = "Welcome to the Ultra Edition.",
        Duration = 6
    })

    -- PERFORMANCE MONITOR

    RunService.RenderStepped:Connect(function()
        Frames += 1

        local Now = tick()
        if Now - LastUpdate >= 1 then
            FPS = Frames
            Frames = 0
            LastUpdate = Now

            if Library.Unloaded then
                return
            end

            local Ping = "Unavailable"

            pcall(function()
                Ping = Stats.Network.ServerStatsItem[
                    "Data Ping"
                ]:GetValueString()
            end)

            local Lines = {}

            if ShowFPS then
                table.insert(Lines, "FPS: " .. FPS)
            end

            if ShowPing then
                table.insert(Lines, "Ping: " .. Ping)
            end

            Monitor:SetValue(table.concat(Lines, "\n"))
        end
    end)
end

-- VERIFY ACCESS

Verify.Activated:Connect(function()
    if Input.Text == ACCESS_KEY then
        Status.Text = "ACCESS GRANTED"
        Status.TextColor3 = Color3.fromRGB(80, 230, 140)

        Verify.Text = "UNLOCKED"

        task.wait(0.5)

        local Success, Error = pcall(CreateHub)

        if not Success then
            warn("[Rivais Hub] " .. tostring(Error))
            Status.Text = "ERROR: CHECK CONSOLE"
            Status.TextColor3 = Color3.fromRGB(255, 75, 75)
        end
    else
        Status.Text = "INVALID ACCESS KEY"
        Status.TextColor3 = Color3.fromRGB(255, 70, 70)
        Input.Text = ""
    end
end)
