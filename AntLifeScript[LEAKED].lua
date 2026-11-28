  --// Paste your source here
  if not game:IsLoaded() then game.Loaded:Wait() end
if game.PlaceId ~= 2628115891 then return end
if AntHaxxLoaded then return else getgenv().AntHaxxLoaded = 1 end

--// VARS
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local TweenService = game:GetService("TweenService")

local LP = Players.LocalPlayer
local LC = nil
local LHRP = nil
local LTorso = nil
local LHead = nil
local LHUM = nil
local Mouse = LP:GetMouse()

local AHSettings = {
    InfHungerThirst = {Enabled = false, TargetFood = nil},
    InstantEatTroph = false,
    SpeedChanger = 0,
    AlateFlySpeedAdder = 0,
    AutoEat = false,
    AutoDrink = false,
    WaterNoclip = false,
    Noclip = false,
    CClickTP = false,
    InfJump = false,
    FlyJump = false,
    JumpAsQueen = false,
    FreeCam = {Enabled = false, FreeCamSpeed = 150, FreeCamPart = nil},
    Autofarm = {Enabled = false, AttackTick = -1, FarmBeetleLarvae = false, FarmPlayers = false, IgnoreCarp = false, IgnoreFire = false, IgnoreYCA = false, IgnorePlayerBeetleLarvae = false, IgnoreSpiderlings = false, IgnoreSpiders = false, IgnoreBroodMothers = false, IgnoreQueens = false, IgnoreAnts = false, IgnoreAntLarvae = false},
    Fly = {Enabled = false, FlySpeed = 90, SmoothFly = false, StraightenCharacter = true},
    InfCameraZoom = false,
    HideUsername = false,
    KillAura = {Enabled = false, LegitMode = false, BiteMode = "Always Heavy"},
    AntiVoid = {Enabled = true, Part = nil},
    LeaveOnModJoin = false,
    ESP = {Carp = false, Fire = false, YCA = false, Spider = false, AIBeetleLarvae = false, PlayerBeetleLarvae = false, Transparency = 0.9, HideNames = false},
    RemoveAntCorpses = false,
    RemoveAntLarvaeCorpses = false,
    AutoSpawnIfNoQueen = {Carp = false, Fire = false, YCA = false},
    ForceAutoSpawnIfNoQueen = {Carp = false, Fire = false, YCA = false},
    AutoSpawn = {Carp = false, Fire = false, YCA = false},
    NoWingCollision = false,
    BetterBeetleLarvaCollision = false,
    LarvaStand = false,
    AutoEatTroph = false,
    Twerk = false,
    Jesus = {Enabled = false, Part = nil},
    StareAura = false,
    AlwaysHeavyBite = false,
    HitboxExpander = 0,
    ViewEnemyBubbleChats = false,
    BurryAura = false,
    HideHighlights = true,
    AutoTroph = false,
    GlobalChat = true,
    GotoQueen = nil
}

local AHVars = {
    StartupText = "😊 ANTHAXX 😊\nJoin our discord to report any bugs or give suggestions (discord.gg/anfCx638Fh).\n\n⚠️ WARNING ⚠️\nPlease use alts when exploiting here, you will get banned no matter what you do as the mods have no life. If you need alts that are over 30 days, we have provided an altgen in our discord.\n\n💻 EXECUTOR 💻\nSome features may not work because of your executor. If that's the case you will be unable to toggle/click the feature.\n\n!!! Please read everything here if you have not yet, it is important. !!!",
    LatestPlaceVersions = {1512, 1515, 1517},
    BiteRemote = nil,
    BiteCode = 25352,
    BiteCode2 = 52,
    BiteTick = 0,
    BiteChargingTick = -1,
    TwerkTick = 0,
    AboveFloorTick = 0,
    Loop2Tick = 0,
    MaxSpeed = 90,
    TPTargetPos = nil,
    IsInMenu = false,
    IsLarva = false,
    BiteAnim = nil,
    BiteChargeAnim = nil,
    LayAnim = nil,
    IsMobile = (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled) and true or false,
    MobileCDown = false,
    MobileWDown = false,
    MobileADown = false,
    MobileSDown = false,
    MobileDDown = false,
    IsTyping = false,
    Carrier = nil
}

local AHUI = {
    UILibrary = nil,
    Window = nil,
    UISG = nil,
    HomeTab = nil,
    PlayerTab = nil,
    ColonyTab = nil,
    CombatTab = nil,
    FarmTab = nil,
    VisualTab = nil,
    SettingsTab = nil,
    HomeTab_Info = nil,
    HomeTab_LoadedScripts = nil,
    HomeTab_ServerInfo = nil,
    PlayerTab_Ant = nil,
    PlayerTab_Larva = nil,
    ColonyTab_CarpAnts = nil,
    ColonyTab_FireAnts = nil,
    ColonyTab_YCAnts = nil,
    ColonyTab_Special = nil,
    FarmTab_PlayerFarm = nil,
    FarmTab_BeetleLarvaeFarm = nil,
    CombatTab_Attack = nil,
    VisualTab_ESP = nil,
    VisualTab_ClientMods = nil,
    VisualTab_ClientOptiMods = nil,
    SettingsTab_UI = nil,
    SettingsTab_Other = nil,
    SettingsTab_KillAura = nil,
    SettingsTab_FreeCam = nil,
    SettingsTab_Fly = nil,
    CarpQueenAmount = nil,
    CarpSMAmount = nil,
    CarpMajorAmount = nil,
    CarpWorkerAmount = nil,
    CarpLarvaeAmount = nil,
    CarpEggAmount = nil,
    CarpTotalPlayerAmount = nil,
    CarpTotalNonLarvaePlayerAmount = nil,
    FireQueenAmount = nil,
    FireAlateAmount = nil,
    FireSoldierAmount = nil,
    FireWorkerAmount = nil,
    FireLarvaeAmount = nil,
    FireEggAmount = nil,
    FireTotalPlayerAmount = nil,
    FireTotalNonLarvaePlayerAmount = nil,
    YCQueenAmount = nil,
    YCAlateAmount = nil,
    YCSoldierAmount = nil,
    YCWorkerAmount = nil,
    YCLarvaeAmount = nil,
    YCEggAmount = nil,
    YCTotalPlayerAmount = nil,
    YCTotalNonLarvaePlayerAmount = nil,
    BroodMotherAmount = nil,
    SpiderAmount = nil,
    SpiderlingAmount = nil,
    AIBeetleLarvaeAmount = nil,
    PlayerBeetleLarvaeAmount = nil,
    UIKeybind = Enum.KeyCode.One,
    Players = nil,
    MenuPlayers = nil,
    SpawnedPlayers = nil,
    Toggle = nil,
    FreeCam = nil,
    KillAura = nil,
    Fly = nil
}

local AHESPData = Instance.new("Folder")
AHESPData.Name = "AHESPData"
AHESPData.Parent = CoreGui

if AHVarsOverride then
    for i, v in AHVarsOverride do
        if AHVars[i] then
            AHVars[i] = v
        end
    end
end

--// STARTUP
if getrawmetatable and setreadonly and getnamecallmethod and newcclosure then
    local MT = getrawmetatable(game)
    local OldNameCall = MT.__namecall
    
    setreadonly(MT, false)
    
    MT.__namecall = newcclosure(function(self, ...)
        local Args = {...}

        if getnamecallmethod() == "FireServer" and self == AHVars.BiteRemote then
            if tick() - AHVars.AboveFloorTick < 0.2 then
                return
            end

            if AHSettings.AlwaysHeavyBite and Args[2] and typeof(Args[2]) == "Instance" and Args[2].ClassName == "Humanoid" then
                Args[1] = "heavy"
            end
        end
    
        return OldNameCall(self, unpack(Args))
    end)
end

if not table.find(AHVars.LatestPlaceVersions, game.PlaceVersion) then
    LP:Kick("Unknown place version ("..game.PlaceVersion..")"..", this probably means the game has updated. Wait for AntHaxx to update or try joining a different server.")
    return
end

if not AHVars.BiteRemote then
    AHVars.BiteRemote = ReplicatedStorage.Remotes.HandIer1
end

local Converted = {
	["_AHSG"] = Instance.new("ScreenGui"),
	["_Continue"] = Instance.new("TextButton"),
	["_Exit"] = Instance.new("TextButton"),
	["_BG"] = Instance.new("Frame"),
	["_TextLabel"] = Instance.new("TextLabel"),
	["_MobileBinds"] = Instance.new("Frame"),
	["_Toggle"] = Instance.new("TextButton"),
	["_Z"] = Instance.new("TextButton"),
	["_X"] = Instance.new("TextButton"),
	["_C"] = Instance.new("TextButton"),
	["_V"] = Instance.new("TextButton"),
	["_MobileWASD"] = Instance.new("Frame"),
	["_A"] = Instance.new("TextButton"),
	["_S"] = Instance.new("TextButton"),
	["_D"] = Instance.new("TextButton"),
	["_W"] = Instance.new("TextButton"),
    ["_UGWarn"] = Instance.new("TextLabel")
}

Converted["_AHSG"].DisplayOrder = 999999999
Converted["_AHSG"].IgnoreGuiInset = true
Converted["_AHSG"].ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
Converted["_AHSG"].ResetOnSpawn = false
Converted["_AHSG"].Name = "AHSG"
Converted["_AHSG"].Parent = CoreGui

Converted["_Continue"].Font = Enum.Font.SourceSans
Converted["_Continue"].Text = "Continue"
Converted["_Continue"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Continue"].TextSize = 20
Converted["_Continue"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_Continue"].TextStrokeTransparency = 0
Converted["_Continue"].TextWrapped = true
Converted["_Continue"].AnchorPoint = Vector2.new(1, 1)
Converted["_Continue"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Continue"].BackgroundTransparency = 0.5
Converted["_Continue"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_Continue"].Position = UDim2.new(0.5, 0, 1, -1)
Converted["_Continue"].Size = UDim2.new(0, 200, 0, 50)
Converted["_Continue"].Visible = false
Converted["_Continue"].Name = "Continue"
Converted["_Continue"].Parent = Converted["_AHSG"]

Converted["_Exit"].Font = Enum.Font.SourceSans
Converted["_Exit"].Text = "Exit"
Converted["_Exit"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Exit"].TextSize = 20
Converted["_Exit"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_Exit"].TextStrokeTransparency = 0
Converted["_Exit"].TextWrapped = true
Converted["_Exit"].AnchorPoint = Vector2.new(0, 1)
Converted["_Exit"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Exit"].BackgroundTransparency = 0.5
Converted["_Exit"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_Exit"].Position = UDim2.new(0.5, 0, 1, -1)
Converted["_Exit"].Size = UDim2.new(0, 200, 0, 50)
Converted["_Exit"].Visible = false
Converted["_Exit"].Name = "Exit"
Converted["_Exit"].Parent = Converted["_AHSG"]

Converted["_BG"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_BG"].BackgroundTransparency = 0.5
Converted["_BG"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_BG"].BorderSizePixel = 0
Converted["_BG"].Size = UDim2.new(1, 0, 1, 0)
Converted["_BG"].ZIndex = 0
Converted["_BG"].Name = "BG"
Converted["_BG"].Parent = Converted["_AHSG"]

Converted["_TextLabel"].Font = Enum.Font.SourceSans
Converted["_TextLabel"].Text = AHVars.StartupText
Converted["_TextLabel"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel"].TextScaled = true
Converted["_TextLabel"].TextSize = 14
Converted["_TextLabel"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_TextLabel"].TextStrokeTransparency = 0
Converted["_TextLabel"].TextWrapped = true
Converted["_TextLabel"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_TextLabel"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_TextLabel"].BackgroundTransparency = 1
Converted["_TextLabel"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_TextLabel"].BorderSizePixel = 0
Converted["_TextLabel"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_TextLabel"].Size = UDim2.new(0.899999976, 0, 0.5, 0)
Converted["_TextLabel"].Parent = Converted["_AHSG"]

Converted["_MobileBinds"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_MobileBinds"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_MobileBinds"].BackgroundTransparency = 1
Converted["_MobileBinds"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_MobileBinds"].BorderSizePixel = 0
Converted["_MobileBinds"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_MobileBinds"].Size = UDim2.new(1, -2, 1, -2)
Converted["_MobileBinds"].Visible = false
Converted["_MobileBinds"].Name = "MobileBinds"
Converted["_MobileBinds"].Parent = Converted["_AHSG"]

Converted["_Toggle"].Font = Enum.Font.SourceSans
Converted["_Toggle"].Text = "Toggle"
Converted["_Toggle"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Toggle"].TextSize = 20
Converted["_Toggle"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_Toggle"].TextStrokeTransparency = 0
Converted["_Toggle"].TextWrapped = true
Converted["_Toggle"].AnchorPoint = Vector2.new(0, 1)
Converted["_Toggle"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Toggle"].BackgroundTransparency = 0.5
Converted["_Toggle"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_Toggle"].Position = UDim2.new(0, 0, 1, 0)
Converted["_Toggle"].Size = UDim2.new(0, 101, 0, 50)
Converted["_Toggle"].Name = "Toggle"
Converted["_Toggle"].Parent = Converted["_MobileBinds"]

Converted["_Z"].Font = Enum.Font.SourceSans
Converted["_Z"].Text = "Z"
Converted["_Z"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_Z"].TextSize = 20
Converted["_Z"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_Z"].TextStrokeTransparency = 0
Converted["_Z"].TextWrapped = true
Converted["_Z"].AnchorPoint = Vector2.new(0, 1)
Converted["_Z"].BackgroundColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_Z"].BackgroundTransparency = 0.5
Converted["_Z"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_Z"].Position = UDim2.new(0, 102, 1, 0)
Converted["_Z"].Size = UDim2.new(0, 50, 0, 50)
Converted["_Z"].Name = "Z"
Converted["_Z"].Parent = Converted["_MobileBinds"]

Converted["_X"].Font = Enum.Font.SourceSans
Converted["_X"].Text = "X"
Converted["_X"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_X"].TextSize = 20
Converted["_X"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_X"].TextStrokeTransparency = 0
Converted["_X"].TextWrapped = true
Converted["_X"].AnchorPoint = Vector2.new(0, 1)
Converted["_X"].BackgroundColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_X"].BackgroundTransparency = 0.5
Converted["_X"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_X"].Position = UDim2.new(0, 153, 1, 0)
Converted["_X"].Size = UDim2.new(0, 50, 0, 50)
Converted["_X"].Name = "X"
Converted["_X"].Parent = Converted["_MobileBinds"]

Converted["_C"].Font = Enum.Font.SourceSans
Converted["_C"].Text = "C"
Converted["_C"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_C"].TextSize = 20
Converted["_C"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_C"].TextStrokeTransparency = 0
Converted["_C"].TextWrapped = true
Converted["_C"].AnchorPoint = Vector2.new(0, 1)
Converted["_C"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_C"].BackgroundTransparency = 0.5
Converted["_C"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_C"].Position = UDim2.new(0, 204, 1, 0)
Converted["_C"].Size = UDim2.new(0, 50, 0, 50)
Converted["_C"].Name = "C"
Converted["_C"].Parent = Converted["_MobileBinds"]

Converted["_V"].Font = Enum.Font.SourceSans
Converted["_V"].Text = "V"
Converted["_V"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_V"].TextSize = 20
Converted["_V"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_V"].TextStrokeTransparency = 0
Converted["_V"].TextWrapped = true
Converted["_V"].AnchorPoint = Vector2.new(0, 1)
Converted["_V"].BackgroundColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_V"].BackgroundTransparency = 0.5
Converted["_V"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_V"].Position = UDim2.new(0, 255, 1, 0)
Converted["_V"].Size = UDim2.new(0, 50, 0, 50)
Converted["_V"].Name = "V"
Converted["_V"].Parent = Converted["_MobileBinds"]

Converted["_MobileWASD"].AnchorPoint = Vector2.new(0.5, 0.5)
Converted["_MobileWASD"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_MobileWASD"].BackgroundTransparency = 1
Converted["_MobileWASD"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_MobileWASD"].BorderSizePixel = 0
Converted["_MobileWASD"].Position = UDim2.new(0.5, 0, 0.5, 0)
Converted["_MobileWASD"].Size = UDim2.new(1, -2, 1, -2)
Converted["_MobileWASD"].Visible = false
Converted["_MobileWASD"].Name = "MobileWASD"
Converted["_MobileWASD"].Parent = Converted["_AHSG"]

Converted["_A"].Font = Enum.Font.SourceSans
Converted["_A"].Text = "A"
Converted["_A"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_A"].TextSize = 20
Converted["_A"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_A"].TextStrokeTransparency = 0
Converted["_A"].TextWrapped = true
Converted["_A"].AnchorPoint = Vector2.new(0, 1)
Converted["_A"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_A"].BackgroundTransparency = 0.5
Converted["_A"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_A"].Position = UDim2.new(0, 0, 1, -51)
Converted["_A"].Size = UDim2.new(0, 50, 0, 50)
Converted["_A"].Name = "A"
Converted["_A"].Parent = Converted["_MobileWASD"]

Converted["_S"].Font = Enum.Font.SourceSans
Converted["_S"].Text = "S"
Converted["_S"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_S"].TextSize = 20
Converted["_S"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_S"].TextStrokeTransparency = 0
Converted["_S"].TextWrapped = true
Converted["_S"].AnchorPoint = Vector2.new(0, 1)
Converted["_S"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_S"].BackgroundTransparency = 0.5
Converted["_S"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_S"].Position = UDim2.new(0, 51, 1, -51)
Converted["_S"].Size = UDim2.new(0, 50, 0, 50)
Converted["_S"].Name = "S"
Converted["_S"].Parent = Converted["_MobileWASD"]

Converted["_D"].Font = Enum.Font.SourceSans
Converted["_D"].Text = "D"
Converted["_D"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_D"].TextSize = 20
Converted["_D"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_D"].TextStrokeTransparency = 0
Converted["_D"].TextWrapped = true
Converted["_D"].AnchorPoint = Vector2.new(0, 1)
Converted["_D"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_D"].BackgroundTransparency = 0.5
Converted["_D"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_D"].Position = UDim2.new(0, 102, 1, -51)
Converted["_D"].Size = UDim2.new(0, 50, 0, 50)
Converted["_D"].Name = "D"
Converted["_D"].Parent = Converted["_MobileWASD"]

Converted["_W"].Font = Enum.Font.SourceSans
Converted["_W"].Text = "W"
Converted["_W"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_W"].TextSize = 20
Converted["_W"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_W"].TextStrokeTransparency = 0
Converted["_W"].TextWrapped = true
Converted["_W"].AnchorPoint = Vector2.new(0, 1)
Converted["_W"].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Converted["_W"].BackgroundTransparency = 0.5
Converted["_W"].BorderColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_W"].Position = UDim2.new(0, 51, 1, -102)
Converted["_W"].Size = UDim2.new(0, 50, 0, 50)
Converted["_W"].Name = "W"
Converted["_W"].Parent = Converted["_MobileWASD"]

Converted["_UGWarn"].Font = Enum.Font.SourceSans
Converted["_UGWarn"].Text = "You are flagged as being underground, do not bite anything or you will be banned!"
Converted["_UGWarn"].TextColor3 = Color3.fromRGB(0, 0, 0)
Converted["_UGWarn"].TextScaled = true
Converted["_UGWarn"].TextSize = 14
Converted["_UGWarn"].TextStrokeColor3 = Color3.fromRGB(200.00000327825546, 0, 0)
Converted["_UGWarn"].TextStrokeTransparency = 0
Converted["_UGWarn"].TextWrapped = true
Converted["_UGWarn"].AnchorPoint = Vector2.new(0.5, 0)
Converted["_UGWarn"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Converted["_UGWarn"].BackgroundTransparency = 1
Converted["_UGWarn"].BorderColor3 = Color3.fromRGB(0, 0, 0)
Converted["_UGWarn"].BorderSizePixel = 0
Converted["_UGWarn"].Position = UDim2.new(0.5, 0, 0.100000001, 0)
Converted["_UGWarn"].Size = UDim2.new(0.899999976, 0, 0.100000001, 0)
Converted["_UGWarn"].Visible = false
Converted["_UGWarn"].Name = "UGWarn"
Converted["_UGWarn"].Parent = Converted["_AHSG"]

local YPress = 0
local UISInputConnection = nil

local function AHSG_Toggle(ui)
    if ui.BackgroundColor3 == Color3.fromRGB(0, 0, 0) then
        ui.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    else
        ui.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    end
end

local function UISInput(key, isTyping)
    if isTyping then return end

    if AntHaxxLoaded == 3 then
        -- C + Click TP (PC)
        if not AHVars.IsMobile and key == Enum.UserInputType.MouseButton1 and AHSettings.CClickTP and UserInputService:IsKeyDown(Enum.KeyCode.C) and LHRP and not AHSettings.Autofarm.Enabled then
            AHSettings.GotoQueen = nil
            AHVars.TPTargetPos = Mouse.Hit.Position + Vector3.yAxis * LHRP.Size.Y
        end

        -- Infinite Jump (PC)
        if key == Enum.KeyCode.Space and AHSettings.InfJump and LHUM and not LC:FindFirstChild("Wings") and LHUM.JumpPower > 0 and not LHRP:FindFirstChildOfClass("BodyVelocity") then
            LHUM:ChangeState("Seated")
            task.delay(0, function()
                if LHUM then
                    LHUM:ChangeState("Jumping")
                end
            end)
        end

        -- Hold F To Dig
        if key == Enum.KeyCode.F then
            while LHUM and UserInputService:IsKeyDown(Enum.KeyCode.F) and (LC:IsDescendantOf(workspace.Ant) or LC:IsDescendantOf(workspace.Special.Larva)) and LC.Parent and LC.Parent.Name ~= "Larvae" do
                ReplicatedStorage.Remotes.Dig:FireServer(Mouse.Hit.Position, "Flatten")
                task.wait()
            end
        end

        -- H Force Place Dirt
        if key == Enum.KeyCode.H then
            while LHUM and UserInputService:IsKeyDown(Enum.KeyCode.H) and LC:IsDescendantOf(workspace.Ant) and LC.Parent and LC.Parent.Name ~= "Larvae" do
                ReplicatedStorage.Remotes.Dig:FireServer(Mouse.Hit.Position, "Fill")
                task.wait()
            end 
        end
    else
        if key == Enum.KeyCode.Y then
            YPress = YPress + 1
            -- if not table.find(AHVars.LatestPlaceVersions, game.PlaceVersion) then
            --     Converted["_Continue"].Visible = false
            --     Converted["_Exit"].Visible = false
            --     Converted["_TextLabel"].Text = "WARNING\n\nIncorrect place version detected, this usually means the game has updated and AntHaxx is outdated, or you are in an old server, proceed with caution!"
            --     task.wait(10)
            -- end
    
            while not LP.PlayerGui:FindFirstChild("Menu") do
                Converted["_Continue"].Visible = false
                Converted["_Exit"].Visible = false
                Converted["_TextLabel"].Text = "You must be in the menu when loading AntHaxx to make sure everything runs properly. Loading will be resumed once you are in the menu."
                task.wait()
            end
    
            -- if AHVars.Lite and YPress <= 1 then
            --     Converted["_TextLabel"].Text = "EXECUTOR\nYour executor was too weak to run the main AntHaxx, you have been transferred to the lite version. It is mostly the same script with some features and functionality missing so your executor can run it.\n\nPress Y to continue\nPress N to exit"
            --     return
            -- end
        
            if Converted["_AHSG"].Parent then
                AntHaxxLoaded = 2
                Converted["_BG"].Visible = false
                Converted["_TextLabel"].Visible = false
                Converted["_Continue"].Visible = false
                Converted["_Exit"].Visible = false
    
                if AHVars.IsMobile then
                    Converted["_MobileBinds"].Visible = true
    
                    Converted["_Toggle"].MouseButton1Click:Connect(function()
                        AHUI.Toggle:SetState(not AHUI.UISG.Main.Visible)
                    end)
    
                    Converted["_Z"].MouseButton1Click:Connect(function()
                        AHUI.FreeCam:SetState(not AHSettings.FreeCam.Enabled)
                    end)
    
                    Converted["_X"].MouseButton1Click:Connect(function()
                        AHUI.KillAura:SetState(not AHSettings.KillAura.Enabled)
                    end)
    
                    Converted["_C"].MouseButton1Click:Connect(function()
                        AHVars.MobileCDown = not AHVars.MobileCDown
                        AHSG_Toggle(Converted["_C"])
                    end)
    
                    Converted["_V"].MouseButton1Click:Connect(function()
                        AHUI.Fly:SetState(not AHSettings.Fly.Enabled)
                    end)
                end
            end
        elseif key == Enum.KeyCode.N then
            UISInputConnection:Disconnect()
            Converted["_AHSG"]:Destroy()
        end
    end
end

UISInputConnection = UserInputService.InputBegan:Connect(function(key, isTyping)
    if key.UserInputType == Enum.UserInputType.MouseButton1 then
        UISInput(key.UserInputType, isTyping)
    else
        UISInput(key.KeyCode, isTyping)
    end
end)

if AHVars.IsMobile then
    Converted["_Continue"].Visible = true
    Converted["_Continue"].MouseButton1Click:Connect(function()
        UISInput(Enum.KeyCode.Y, false)
    end)

    Converted["_Exit"].Visible = true
    Converted["_Exit"].MouseButton1Click:Connect(function()
        UISInput(Enum.KeyCode.N, false)
    end)

    task.spawn(function()
        LP:WaitForChild("PlayerGui"):WaitForChild("TouchGui"):WaitForChild("TouchControlFrame"):WaitForChild("JumpButton", math.huge).MouseButton1Down:Connect(function()

            -- Infinite Jump (Mobile)
            if AHSettings.InfJump and LHUM and not LC:FindFirstChild("Wings") and LHUM.JumpPower > 0 and not LHRP:FindFirstChildOfClass("BodyVelocity") then
                LHUM:ChangeState("Seated")
                task.wait()
                LHUM:ChangeState("Jumping")
            end
            
        end)
    end)

    for i, v in Converted["_MobileWASD"]:GetChildren() do
        v.MouseButton1Down:Connect(function()
            AHVars["Mobile"..v.Name.."Down"] = true
        end)
    
        v.MouseButton1Click:Connect(function()
            AHVars.MobileWDown = false
            AHVars.MobileADown = false
            AHVars.MobileSDown = false
            AHVars.MobileDDown = false
        end)
    end
end

task.delay(10, function()
    if Converted["_TextLabel"] and Converted["_TextLabel"].Text == AHVars.StartupText and not AHVars.IsMobile then
        Converted["_TextLabel"].Text = Converted["_TextLabel"].Text.."\n\nPress Y to continue\nPress N to exit"
    end
end)

while AntHaxxLoaded == 1 do
    task.wait()
end

--// FUNCTIONS
local function FlyHandler()
    if not LHUM then
        return Vector3.zero
    end

    if LHUM.MoveDirection == Vector3.zero then
        return LHUM.MoveDirection
    end

    local Direction = (workspace.CurrentCamera.CFrame * CFrame.new((CFrame.new(workspace.CurrentCamera.CFrame.Position, workspace.CurrentCamera.CFrame.Position + Vector3.new(workspace.CurrentCamera.CFrame.LookVector.X, 0, workspace.CurrentCamera.CFrame.LookVector.Z)):VectorToObjectSpace(LHUM.MoveDirection)))).Position - workspace.CurrentCamera.CFrame.Position
    if Direction == Vector3.zero then
        return Direction
    end

    return Direction.Unit
end

local function CreateESP(model, color)
    if not AHESPData:FindFirstChild(model:GetAttribute("UniqueId")) then
        for i, v in model:GetDescendants() do
            if v:IsA("BasePart") then
                if v.Name == "Head" then
                    local BillboardGui = Instance.new("BillboardGui")
                    BillboardGui.Name = model:GetAttribute("UniqueId")
                    BillboardGui.AlwaysOnTop = true
                    -- BillboardGui.Size = UDim2.new(3, 80, 3, 8)
                    BillboardGui.Size = UDim2.new(0, 1000, 1, 15)
                    BillboardGui.StudsOffset = Vector3.yAxis * (5 + (v.Size.Y / 2))
                    BillboardGui.Adornee = v
                    BillboardGui.Enabled = not AHSettings.ESP.HideNames
                    BillboardGui.Parent = AHESPData

                    local TextLabel = Instance.new("TextLabel")
                    TextLabel.BackgroundTransparency = 1
                    TextLabel.Size = UDim2.new(1, 0, 1, 0)
                    TextLabel.Font = Enum.Font.Code
                    TextLabel.Text = model.Parent.Name.." "..model.Name
                    TextLabel.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
                    TextLabel.TextStrokeTransparency = 0.9
                    TextLabel.TextColor3 = color
                    TextLabel.TextScaled = true
                    TextLabel.Parent = BillboardGui

                    model:GetPropertyChangedSignal("Parent"):Connect(function()
                        if model:IsDescendantOf(workspace) then
                            TextLabel.Text = model.Parent.Name.." "..model.Name
                        end
                    end)
                end

                if v.Transparency <= 0 then
                    local ESP = Instance.new("BoxHandleAdornment")
                    ESP.Name = model:GetAttribute("UniqueId")
                    ESP.AlwaysOnTop = true
                    ESP.ZIndex = 0
                    ESP.Size = v.Size
                    ESP.Transparency = AHSettings.ESP.Transparency
                    ESP.Color3 = color
                    ESP.Parent = AHESPData
                    ESP.Adornee = v
                end
            end
        end
    end
end

local function RemoveESP(model)
    if AHESPData:FindFirstChild(model:GetAttribute("UniqueId")) then
        for i, v in AHESPData:GetChildren() do
            if v.Name == model:GetAttribute("UniqueId") then
                v:Destroy()
            end
        end
    end
end

local function DescendantAdded(desc)
    if not desc then
        for i, v in workspace:GetDescendants() do
            DescendantAdded(v)
        end
    else

        -- Unique Id
        if not desc:GetAttribute("UniqueId") then
            desc:SetAttribute("UniqueId", HttpService:GenerateGUID(false))

            -- Hide Highlights
            if desc:IsA("Highlight") then
                task.spawn(function()
                    while desc.Parent do
                        desc.Enabled = not AHSettings.HideHighlights
                        task.wait()
                    end
                end)
            end

            -- Bite Hitbox Expander
            if desc:IsA("BasePart") and LHead and desc.Size == Vector3.new(LHead.Size.X * 2, LC:GetExtentsSize().Y * 2, LHead.Size.Z * 2) then
                desc.Size = desc.Size + Vector3.one * AHSettings.HitboxExpander
            end

            -- Removing Dead Beetle Larva ESP
            if desc.Parent == workspace.AIC then
                desc:GetPropertyChangedSignal("Parent"):Connect(function()
                    RemoveESP(desc)
                end)
            end
        end

        -- Character Tag
        if desc:IsA("Humanoid") and desc.Parent:IsA("Model") and not desc.Parent:HasTag("Character") then
            desc.Parent:AddTag("Character")
        end

        task.delay(0.5, function()
            if desc.Parent then
                if desc.Parent == workspace.Carcasses then
            
                    -- Removing Ant Corpses
                    if AHSettings.RemoveAntCorpses then
                        if desc.Name == "Food" and desc:FindFirstChild("Abdomen") then
                            desc:Destroy()
                        end
                    end
            
                    -- Removing Ant Larvae Corpses
                    if AHSettings.RemoveAntLarvaeCorpses then
                        if desc.Name == "Food" and desc:FindFirstChild("Torso") and desc.Torso.Color == Color3.fromRGB(165, 161, 127) then
                            desc:Destroy()
                        end
            
                        if desc.Name == "Food" and desc:FindFirstChild("Cocoon") then
                            desc:Destroy()
                        end
                    end

                end

                -- Carpenter Ant ESP
                if desc:IsA("Humanoid") and desc:IsDescendantOf(workspace.Ant["Carpenter Ant"]) and desc ~= LHUM then
                    if AHSettings.ESP.Carp then
                        CreateESP(desc.Parent, Color3.fromRGB(0, 0, 0))  
                    else
                        RemoveESP(desc.Parent)
                    end
                end

                -- Fire Ant ESP
                if desc:IsA("Humanoid") and desc:IsDescendantOf(workspace.Ant["Fire Ant"]) and desc ~= LHUM then
                    if AHSettings.ESP.Fire then
                        CreateESP(desc.Parent, Color3.fromRGB(255, 0, 0))  
                    else
                        RemoveESP(desc.Parent)
                    end
                end

                -- Yellow Crazy Ant ESP
                if desc:IsA("Humanoid") and desc:IsDescendantOf(workspace.Ant["Yellow Crazy Ant"]) and desc ~= LHUM then
                    if AHSettings.ESP.YCA then
                        CreateESP(desc.Parent, Color3.fromRGB(255, 255, 0))  
                    else
                        RemoveESP(desc.Parent)
                    end
                end

                -- Spider ESP
                if desc:IsA("Humanoid") and desc:IsDescendantOf(workspace.Special) and desc ~= LHUM then
                    if AHSettings.ESP.Spider then
                        if desc:IsDescendantOf(workspace.Special.Spider) or desc:IsDescendantOf(workspace.Special.Spiderling) then
                            CreateESP(desc.Parent, Color3.fromRGB(57, 57, 57))
                        elseif desc:IsDescendantOf(workspace.Special.BroodMother) then
                            CreateESP(desc.Parent, Color3.fromRGB(0, 0, 0))
                        end
                    else
                        RemoveESP(desc.Parent)
                    end
                end

                -- AI Beetle Larvae ESP
                if desc:IsA("Humanoid") and desc:IsDescendantOf(workspace.AIC) then
                    if AHSettings.ESP.AIBeetleLarvae then
                        CreateESP(desc.Parent, Color3.fromRGB(218, 133, 65))  
                    else
                        RemoveESP(desc.Parent)
                    end
                end

                -- Player Beetle Larvae ESP
                if desc:IsA("Humanoid") and desc:IsDescendantOf(workspace.Special.Larva) and desc ~= LHUM then
                    if AHSettings.ESP.PlayerBeetleLarvae then
                        CreateESP(desc.Parent, Color3.fromRGB(218, 133, 65))  
                    else
                        RemoveESP(desc.Parent)
                    end
                end
            end
        end)
    end
end

local function PlayerAdded(plr)
    if not plr then
        for i, v in Players:GetPlayers() do
            PlayerAdded(v)
        end
    else

        -- Leave On Mod Join
        task.spawn(function()
            if AHSettings.LeaveOnModJoin and plr:GetRankInGroup(4525406) > 100 then
                LP:Kick("[AntHaxx V6]\n[Leave On Mod Join]\nMod detected in your server: "..plr.Name.."\n")
            end
        end)

    end
end

local function IsPartAboveFloor(part, yOffset)
    local RayParam1 = RaycastParams.new()
    RayParam1.FilterType = Enum.RaycastFilterType.Include
    RayParam1.FilterDescendantsInstances = {workspace.Terrain, workspace.Model}
    
    local Position = nil

    if typeof(part) == "Instance" then
        Position = part.Position
    else
        Position = part
    end
    
    local Ray1 = workspace:Raycast(Position + Vector3.yAxis * yOffset, Vector3.yAxis * -500, RayParam1)
    
    return Ray1
end

--// MAIN LOOP & CODE
RunService.Heartbeat:Connect(function(deltaTime)

    -- Updating AboveFloorTick
    if LHRP then
        if not IsPartAboveFloor(LHRP, 0) then
            AHVars.AboveFloorTick = tick()
        end
    else
        AHVars.AboveFloorTick = tick()
    end
    
    -- Updating LC & LC Parts
    if LP.Character and LP.Character.Parent then
        LC = LP.Character
        LHRP = LC:FindFirstChild("HumanoidRootPart") or nil
        LHUM = LC:FindFirstChild("Humanoid") or nil
        LTorso = LC:FindFirstChild("Torso") or nil
        LHead = LC:FindFirstChild("Head") or nil
        AHVars.Carrier = LC:FindFirstChild("Carrier") or nil
        if AHVars.Carrier then
            if AHVars.Carrier.Color == Color3.fromRGB(226, 155, 64) and AHVars.Carrier.Transparency < 1 then
                AHVars.Carrier = "Troph"
            elseif AHVars.Carrier.Color == Color3.fromRGB(102, 92, 59) and AHVars.Carrier.Transparency < 1 then
                AHVars.Carrier = "Dirt"
            else
                AHVars.Carrier = false
            end
        end
    else
        LC = nil
        LHRP = nil
        LHUM = nil
        LTorso = nil
        LHead = nil
        AHVars.Carrier = nil
    end

    -- Updating AHVars.IsInMenu
    AHVars.IsInMenu = LP.PlayerGui:FindFirstChild("Menu") and true or false

    -- Updating AHVars.IsLarva
    AHVars.IsLarva = (LC and LC.Parent and LC.Parent.Name == "Larvae") and true or false

    -- Updating AHSettings.Autofarm.Enabled
    AHSettings.Autofarm.Enabled = AHSettings.Autofarm.FarmBeetleLarvae or AHSettings.Autofarm.FarmPlayers
    
    -- Updating AHVars.BiteAnim
    if LHUM then
        local Core = LC:FindFirstChild("AntCore") or LC:FindFirstChild("SpiderCore") or LC:FindFirstChild("LarvaCore") or nil
        
        if Core and Core:FindFirstChild("Bite") and not Core.Bite:HasTag("AHHooked") then
            Core.Bite:AddTag("AHHooked")
            AHVars.BiteAnim = LHUM:LoadAnimation(Core.Bite)
        end

        if Core and Core:FindFirstChild("Open") and not Core.Open:HasTag("AHHooked") then
            Core.Open:AddTag("AHHooked")
            AHVars.BiteChargeAnim = LHUM:LoadAnimation(Core.Open)
        end
    end

    -- Updating AHVars.LayAnim
    if LHUM and LC:FindFirstChild("layEggs") and LC.layEggs:FindFirstChild("layAnim") and not LC.layEggs.layAnim:HasTag("AHHooked") then
        LC.layEggs.layAnim:AddTag("AHHooked")
        AHVars.LayAnim = LHUM:LoadAnimation(LC.layEggs.layAnim)
    end

    -- Updating AHVars.MaxSpeed
    -- if LC then
        -- if (LC:FindFirstChild("Wings") or AHVars.IsLarva) then
        --     if LC:FindFirstChild("Wings") then
        --         AHVars.MaxSpeed = 100
        --     elseif AHVars.IsLarva then
        --         AHVars.MaxSpeed = 80
        --     end
        -- else
        --     if LC:FindFirstChild("Configuration") then
        --         AHVars.MaxSpeed = LC.Configuration.sprintSpeed.Value * 5
        --     else
        --         AHVars.MaxSpeed = 0
        --     end
        -- end
    -- else
    --     AHVars.MaxSpeed = 0
    -- end

    -- SetCoreGuiEnabled
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)

    -- Anti Camera Glitch
    if LHRP and not AHSettings.FreeCam.Enabled then
        workspace.CurrentCamera.CameraSubject = LC
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end

    -- No Spider Spawn Cooldown
    if LP:FindFirstChildOfClass("NumberValue") then
        LP:FindFirstChildOfClass("NumberValue"):Destroy()
    end

    -- Disabling Menu If Spawned
    if LC and AHVars.IsInMenu then
        LP.PlayerGui.Menu:Destroy()
        Lighting.Blu.Enabled = false
        Lighting.DepthOfField.Enabled = false
        workspace.Music.Volume = 0.25
    end

    -- PlatformStand Control
    if LHUM and LHRP then
        if AHSettings.Fly.Enabled or (AHVars.IsLarva and not AHSettings.LarvaStand) or AHVars.TPTargetPos or LHRP:FindFirstChild("BodyVelocity") or AHSettings.Autofarm.Enabled then
            LHUM.PlatformStand = false -- roblox physics bs
            LHUM.PlatformStand = true
        else
            LHUM.PlatformStand = false
        end
    end

    -- Local AntiCheat Bypass
    if LP.PlayerScripts:FindFirstChild("RbxCharacterS0unds") then
        LP.PlayerScripts.RbxCharacterS0unds:Destroy()
    end

    if ReplicatedStorage.Remotes:FindFirstChild("SprInt") then
        ReplicatedStorage.Remotes.SprInt:Destroy()
    end

    if ReplicatedStorage.Remotes:FindFirstChild("Rest") then
        ReplicatedStorage.Remotes.Rest:Destroy()
    end

    for i, v in ReplicatedStorage.Remotes.SpawnPlayer:GetChildren() do
        if v.Name == "HandIer" and v:IsA("RemoteEvent") then
            local Fake = Instance.new("Folder")
            Fake.Name = v.Name
            Fake.Parent = v.Parent
            v:Destroy()
        end
    end

    -- UG Warning
    Converted["_UGWarn"].Visible = LHUM and tick() - AHVars.AboveFloorTick < 0.2

    -- Mobile Jump Button
    if LP.PlayerGui:FindFirstChild("TouchGui") and LP.PlayerGui.TouchGui:FindFirstChild("JumpButton") then
        LP.PlayerGui.TouchGui.TouchControlFrame.JumpButton.Position = UDim2.new(1, -95, 1, -90)
        LP.PlayerGui.TouchGui.TouchControlFrame.JumpButton.Visible = true
        LP.PlayerGui.TouchGui.TouchControlFrame.JumpButton.ImageTransparency = 0
    end

    -- Inf Hunger + Thirst
    if LC and LC:FindFirstChild("Configuration") and LC.Configuration.Hunger.Value < LC.Configuration.maxHunger.Value and (AHSettings.InfHungerThirst.Enabled or AHSettings.Autofarm.Enabled) and not LC:IsDescendantOf(workspace.Special.BroodMother) and tick() - AHVars.AboveFloorTick >= 0.2 and not AHVars.Carrier then
        for i, v in workspace.Carcasses:GetChildren() do
            if v.Name == "Larvae" then
                AHSettings.InfHungerThirst.TargetFood = v:FindFirstChild("Head") or v:FindFirstChild("Torso") or AHSettings.InfHungerThirst.TargetFood
            end
        end
    else
        AHSettings.InfHungerThirst.TargetFood = nil
    end

    if AHSettings.InfHungerThirst.TargetFood then
        AHVars.BiteRemote:FireServer("light", AHSettings.InfHungerThirst.TargetFood, AHVars.BiteCode, AHVars.BiteCode2)
    end

    -- Auto Spawn / Auto Spawn If No Queen
    task.spawn(function()
        if AHSettings.ForceAutoSpawnIfNoQueen.Carp and #workspace.Ant["Carpenter Ant"].Queen:GetChildren() == 0 then
            task.spawn(function() ReplicatedStorage.Remotes.SpawnPlayer:InvokeServer({["colony"] = "Carpenter Ant", ["class"] = "Ant", ["species"] = "Ant"}) end)
            return
        end

        if AHSettings.ForceAutoSpawnIfNoQueen.Fire and #workspace.Ant["Fire Ant"].Queen:GetChildren() == 0 then
            task.spawn(function() ReplicatedStorage.Remotes.SpawnPlayer:InvokeServer({["colony"] = "Fire Ant", ["class"] = "Ant", ["species"] = "Ant"}) end)
            return
        end

        if AHSettings.ForceAutoSpawnIfNoQueen.YCA and #workspace.Ant["Yellow Crazy Ant"].Queen:GetChildren() == 0 then
            task.spawn(function() ReplicatedStorage.Remotes.SpawnPlayer:InvokeServer({["colony"] = "Yellow Crazy Ant", ["class"] = "Ant", ["species"] = "Ant"}) end)
            return
        end

        if AHSettings.AutoSpawnIfNoQueen.Carp and #workspace.Ant["Carpenter Ant"].Queen:GetChildren() == 0 and not (LC and LC.Parent and LC.Parent.Name == "Queen") then
            task.spawn(function() ReplicatedStorage.Remotes.SpawnPlayer:InvokeServer({["colony"] = "Carpenter Ant", ["class"] = "Ant", ["species"] = "Ant"}) end)
            return
        end

        if AHSettings.AutoSpawnIfNoQueen.Fire and #workspace.Ant["Fire Ant"].Queen:GetChildren() == 0 and not (LC and LC.Parent and LC.Parent.Name == "Queen") then
            task.spawn(function() ReplicatedStorage.Remotes.SpawnPlayer:InvokeServer({["colony"] = "Fire Ant", ["class"] = "Ant", ["species"] = "Ant"}) end)
            return
        end

        if AHSettings.AutoSpawnIfNoQueen.YCA and #workspace.Ant["Yellow Crazy Ant"].Queen:GetChildren() == 0 and not (LC and LC.Parent and LC.Parent.Name == "Queen") then
            task.spawn(function() ReplicatedStorage.Remotes.SpawnPlayer:InvokeServer({["colony"] = "Yellow Crazy Ant", ["class"] = "Ant", ["species"] = "Ant"}) end)
            return
        end

        if AHSettings.AutoSpawn.Carp and AHVars.IsInMenu and #workspace.Ant["Carpenter Ant"].Eggs:GetChildren() == 0 then
            task.spawn(function() ReplicatedStorage.Remotes.SpawnPlayer:InvokeServer({["colony"] = "Carpenter Ant", ["class"] = "Ant", ["species"] = "Ant"}) end)
            return
        end

        if AHSettings.AutoSpawn.Fire and AHVars.IsInMenu and #workspace.Ant["Fire Ant"].Eggs:GetChildren() == 0 then
            task.spawn(function() ReplicatedStorage.Remotes.SpawnPlayer:InvokeServer({["colony"] = "Fire Ant", ["class"] = "Ant", ["species"] = "Ant"}) end)
            return
        end

        if AHSettings.AutoSpawn.YCA and AHVars.IsInMenu and #workspace.Ant["Yellow Crazy Ant"].Eggs:GetChildren() == 0 then
            task.spawn(function() ReplicatedStorage.Remotes.SpawnPlayer:InvokeServer({["colony"] = "Yellow Crazy Ant", ["class"] = "Ant", ["species"] = "Ant"}) end)
            return
        end
    end)

    -- Speed Changer
    if LHUM then
        if AHSettings.SpeedChanger == 0 then
            if LC:FindFirstChild("Configuration") then
                LHUM.WalkSpeed = LC.Configuration.sprintSpeed.Value
            else
                LHUM.WalkSpeed = 0.5
            end  
        else
            LHUM.WalkSpeed = AHSettings.SpeedChanger
        end
    end

    -- Alate Fly Speed Adder
    if LC and LHRP and not LHRP.Anchored and LC:FindFirstChild("Wings") and LHRP:FindFirstChild("BodyVelocity") and (UserInputService:IsKeyDown(Enum.KeyCode.W) or AHVars.IsMobile) and not AHVars.IsTyping then
        LHRP.CFrame = LHRP.CFrame * CFrame.new(0, 0, -(AHSettings.AlateFlySpeedAdder * deltaTime))
    end

    if LHUM and AHVars.IsLarva then
        for i, v in CollectionService:GetTagged("Character") do
            if v ~= LC and v:FindFirstChild("Carrier") and v.Carrier:FindFirstChildOfClass("ProximityPrompt") then

                -- Instantly Eat Trophs
                if AHSettings.InstantEatTroph or AHSettings.AutoEatTroph then
                    v.Carrier:FindFirstChildOfClass("ProximityPrompt").HoldDuration = 0
                end

                -- Auto Eat Trophs
                if AHSettings.AutoEatTroph then
                    fireproximityprompt(v.Carrier:FindFirstChildOfClass("ProximityPrompt"))
                end

            end
        end
    end

    -- Water Noclip
    if LHUM then
        if (AHSettings.WaterNoclip or AHSettings.Autofarm.Enabled or AHSettings.Noclip or AHSettings.Jesus.Enabled) then
            LHUM:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
        else
            LHUM:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
        end
    end

    -- Noclip
    if LHUM then
        for i, v in LC:GetDescendants() do
            if v:IsA("BasePart") then
                if not v:GetAttribute("CanCollideOrigin") then
                    v:SetAttribute("CanCollideOrigin", v.CanCollide)
                end

                if (AHSettings.Noclip or AHVars.TPTargetPos or AHSettings.Autofarm.Enabled) and not AHVars.IsLarva then
                    v.CanCollide = false
                else
                    if AHSettings.NoWingCollision and v.Parent.Name == "Wings" then
                        v.CanCollide = false
                    elseif AHSettings.BetterBeetleLarvaCollision and LC:IsDescendantOf(workspace.Special.Larva) then
                        if v.Name ~= "Torso" then
                            v.CanCollide = false
                        end
                    else
                        v.CanCollide = v:GetAttribute("CanCollideOrigin")
                    end
                end
            end
        end
    end

    -- FreeCam
    if AHSettings.FreeCam.Enabled then
        Converted["_MobileWASD"].Visible = AHVars.IsMobile

        if not AHSettings.FreeCam.FreeCamPart then
            local FreeCamPart = Instance.new("Part")
            FreeCamPart.Anchored = true
            FreeCamPart.Size = Vector3.one
            FreeCamPart.Transparency = 1
            FreeCamPart.CanCollide = false
            FreeCamPart.CFrame = workspace.CurrentCamera.CFrame
            FreeCamPart.Parent = workspace
            AHSettings.FreeCam.FreeCamPart = FreeCamPart
        else
            if LHRP then
                if not AHSettings.Autofarm.Enabled and not AHVars.TPTargetPos then
                    LHRP.Anchored = true
                else
                    LHRP.Anchored = false
                end
            end

            LP.CameraMaxZoomDistance = 1
            workspace.CurrentCamera.CameraSubject = AHSettings.FreeCam.FreeCamPart
            workspace.CurrentCamera.CameraType = Enum.CameraType.Custom

            AHSettings.FreeCam.FreeCamPart.CFrame = CFrame.new(AHSettings.FreeCam.FreeCamPart.CFrame.Position, AHSettings.FreeCam.FreeCamPart.CFrame.Position + workspace.CurrentCamera.CFrame.LookVector)
            workspace.CurrentCamera.CFrame = AHSettings.FreeCam.FreeCamPart.CFrame

            if UserInputService:IsKeyDown(Enum.KeyCode.W) or AHVars.MobileWDown then
                AHSettings.FreeCam.FreeCamPart.CFrame = AHSettings.FreeCam.FreeCamPart.CFrame * CFrame.new(0, 0, -(AHSettings.FreeCam.FreeCamSpeed * deltaTime))
            end

            if UserInputService:IsKeyDown(Enum.KeyCode.S) or AHVars.MobileSDown then
                AHSettings.FreeCam.FreeCamPart.CFrame = AHSettings.FreeCam.FreeCamPart.CFrame * CFrame.new(0, 0, (AHSettings.FreeCam.FreeCamSpeed * deltaTime))
            end

            if UserInputService:IsKeyDown(Enum.KeyCode.A) or AHVars.MobileADown then
                AHSettings.FreeCam.FreeCamPart.CFrame = AHSettings.FreeCam.FreeCamPart.CFrame * CFrame.new(-(AHSettings.FreeCam.FreeCamSpeed * deltaTime), 0, 0)
            end

            if UserInputService:IsKeyDown(Enum.KeyCode.D) or AHVars.MobileDDown then
                AHSettings.FreeCam.FreeCamPart.CFrame = AHSettings.FreeCam.FreeCamPart.CFrame * CFrame.new((AHSettings.FreeCam.FreeCamSpeed * deltaTime), 0, 0)
            end
        end
    else
        Converted["_MobileWASD"].Visible = false
        if AHSettings.FreeCam.FreeCamPart then
            AHSettings.FreeCam.FreeCamPart:Destroy()
            AHSettings.FreeCam.FreeCamPart = nil
            if LHRP then LHRP.Anchored = false end
            LP.CameraMaxZoomDistance = 30
            if LHUM then workspace.CurrentCamera.CameraSubject = LHUM end
            workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
        end
    end

    -- Fly
    if AHSettings.Fly.Enabled and not AHSettings.Autofarm.Enabled and not AHVars.IsLarva and not AHVars.TPTargetPos and LHRP and LTorso and LHUM then
        if LHRP:FindFirstChild("BodyVelocity") then LHRP.BodyVelocity:Destroy() end
        if LHRP:FindFirstChild("BodyGyro") then LHRP.BodyGyro:Destroy() end

        local FlightVelocity = LHRP:FindFirstChild("FlightVelocity") or Instance.new("BodyVelocity")
        FlightVelocity.Name = "FlightVelocity"
        FlightVelocity.MaxForce = Vector3.one * math.huge
        FlightVelocity.Parent = LHRP

        local FlightGyro = LHRP:FindFirstChild("FlightGyro") or Instance.new("BodyGyro")
        FlightGyro.Name = "FlightGyro"
        FlightGyro.MaxTorque = Vector3.one * math.huge
        FlightGyro.D = 100
        FlightGyro.P = 3000
        FlightGyro.Parent = LHRP

        LHUM:ChangeState(Enum.HumanoidStateType.Physics)

        if not AHSettings.Fly.SmoothFly then
            FlightVelocity.Velocity = FlyHandler() * AHSettings.Fly.FlySpeed
        else
            TweenService:Create(FlightVelocity, TweenInfo.new(0.5), {Velocity = FlyHandler() * AHSettings.Fly.FlySpeed}):Play()
        end

        FlightGyro.CFrame = AHSettings.Fly.StraightenCharacter and CFrame.new(LHRP.Position, LHRP.Position + Vector3.new(workspace.CurrentCamera.CFrame.LookVector.X, 0, workspace.CurrentCamera.CFrame.LookVector.Z)) or CFrame.new(LHRP.Position, LHRP.Position + workspace.CurrentCamera.CFrame.LookVector)
    else
        if LHRP then
            if LHRP:FindFirstChild("FlightVelocity") then
                LHRP.FlightVelocity:Destroy()
            end

            if LHRP:FindFirstChild("FlightGyro") then
                LHRP.FlightGyro:Destroy()
            end
        end
    end

    -- TP Target Pos
    if AHVars.TPTargetPos and LHRP and not AHVars.IsLarva then
        if LHRP:FindFirstChild("BodyVelocity") then LHRP.BodyVelocity:Destroy() end
        if LHRP:FindFirstChild("BodyGyro") then LHRP.BodyGyro:Destroy() end

        AHVars.TPTargetPos = Vector3.new(AHVars.TPTargetPos.X, math.clamp(AHVars.TPTargetPos.Y, workspace.FallenPartsDestroyHeight + 5, 3000), AHVars.TPTargetPos.Z)

        local TPTargetPosVelocity = LHRP:FindFirstChild("TPTargetPosVelocity") or Instance.new("BodyVelocity")
        TPTargetPosVelocity.Name = "TPTargetPosVelocity"
        TPTargetPosVelocity.Velocity = (AHVars.TPTargetPos - LHRP.Position).Unit * AHVars.MaxSpeed
        TPTargetPosVelocity.MaxForce = Vector3.one * math.huge
        TPTargetPosVelocity.Parent = LHRP

        local TPTargetPosGyro = LHRP:FindFirstChild("TPTargetPosGyro") or Instance.new("BodyGyro")
        TPTargetPosGyro.Name = "TPTargetPosGyro"
        TPTargetPosGyro.MaxTorque = Vector3.one * math.huge
        TPTargetPosGyro.D = 100
        TPTargetPosGyro.P = 3000
        TPTargetPosGyro.Parent = LHRP

        TPTargetPosGyro.CFrame = CFrame.new(0, 0, 0)
        LHRP.CFrame = CFrame.new(LHRP.Position.X, AHVars.TPTargetPos.Y, LHRP.Position.Z)

        if (AHVars.TPTargetPos - LHRP.Position).Magnitude <= 1 then
            if LHRP then
                if LHRP:FindFirstChild("TPTargetPosGyro") then
                    LHRP.TPTargetPosGyro:Destroy()
                end

                if LHRP:FindFirstChild("TPTargetPosVelocity") then
                    LHRP.TPTargetPosVelocity:Destroy()
                    LHRP.Velocity = Vector3.zero
                    LHRP.RotVelocity = Vector3.zero
                    LHRP.CFrame = CFrame.new(AHVars.TPTargetPos)
                    
                    if LHRP:FindFirstChild("FlightVelocity") then
                        LHRP.FlightVelocity:Destroy()
                    end
        
                    if LHRP:FindFirstChild("FlightGyro") then
                        LHRP.FlightGyro:Destroy()
                    end
                end
            end

            AHVars.TPTargetPos = nil
        end
    else
        if LHRP then
            if LHRP:FindFirstChild("TPTargetPosGyro") then
                LHRP.TPTargetPosGyro:Destroy()
            end

            if LHRP:FindFirstChild("TPTargetPosVelocity") then
                LHRP.TPTargetPosVelocity:Destroy()
                LHRP.Velocity = Vector3.zero
                LHRP.RotVelocity = Vector3.zero
                if AHVars.TPTargetPos then
                    LHRP.CFrame = CFrame.new(AHVars.TPTargetPos)
                end
                
                if LHRP:FindFirstChild("FlightVelocity") then
                    LHRP.FlightVelocity:Destroy()
                end
    
                if LHRP:FindFirstChild("FlightGyro") then
                    LHRP.FlightGyro:Destroy()
                end
            end
        end

        AHVars.TPTargetPos = nil
    end

    -- Goto Queen
    if AHSettings.GotoQueen and AHSettings.GotoQueen.Parent and LHRP and AHSettings.GotoQueen ~= LHRP and not AHSettings.Autofarm.Enabled then
        if (Vector3.new(LHRP.Position.X, 0, LHRP.Position.Z) - Vector3.new(AHSettings.GotoQueen.Position.X, 0, AHSettings.GotoQueen.Position.Z)).Magnitude > 5 then
            AHVars.TPTargetPos = Vector3.new(AHSettings.GotoQueen.Position.X, 3000, AHSettings.GotoQueen.Position.Z)
        else
            AHVars.TPTargetPos = AHSettings.GotoQueen.Position
            AHSettings.GotoQueen = nil
        end
    else
        if AHSettings.GotoQueen and LHRP and AHSettings.GotoQueen ~= LHRP and not AHSettings.Autofarm.Enabled then
            AHVars.TPTargetPos = Vector3.new(LHRP.Position.X, 100, LHRP.Position.Z)
        end

        AHSettings.GotoQueen = nil
    end

    -- Infinite Camera Zoom
    LP.CameraMaxZoomDistance = AHSettings.FreeCam.Enabled and LP.CameraMaxZoomDistance or AHSettings.InfCameraZoom and math.huge or 30

    -- Hide Username
    if AHSettings.HideUsername then
        if LHUM and LC.Parent then
            LHUM.DisplayName = LC.Parent.Name
        end
    else
        if LHUM and LC.Parent then
            LHUM.DisplayName = LC.Parent.Name.." "..LP.Name
        end
    end

    -- Fly Jump
    if AHSettings.FlyJump and LHRP and LHUM and LHUM.Jump and not LHRP:FindFirstChildOfClass("BodyVelocity") then
        LHRP.Velocity = Vector3.new(LHRP.Velocity.X, math.max(LHUM.JumpPower, 50), LHRP.Velocity.Z)
    end

    -- Jump As Queen
    if LHUM and LC.Parent and LC.Parent.Name == "Queen" and not LC:FindFirstChild("Wings") then
        LHUM.JumpPower = AHSettings.JumpAsQueen and 50 or 0
    end

    -- Jesus
    if AHSettings.Jesus.Enabled and not AHSettings.Autofarm.Enabled and not AHSettings.Fly.Enabled and not AHVars.TPTargetPos and LHRP then
        if not AHSettings.Jesus.Part then
            local Part = Instance.new("Part")
            AHSettings.Jesus.Part = Part
            Part.Size = Vector3.new(10, 1, 10)
            Part.Transparency = 1
            Part.Anchored = true
            Part.Parent = workspace
        end

        local RayParam1 = RaycastParams.new()
        RayParam1.FilterType = Enum.RaycastFilterType.Include
        RayParam1.FilterDescendantsInstances = {workspace.Terrain}

        local Ray1 = workspace:Raycast(LHRP.Position, Vector3.yAxis * 100, RayParam1) or {Position = LHRP.Position + Vector3.yAxis * 100}
        local Ray2 = workspace:Raycast(Ray1.Position, Vector3.yAxis * -110, RayParam1)

        if Ray2 and Ray2.Material == Enum.Material.Water then
            local Ray3 = workspace:Raycast(Ray2.Position - Vector3.yAxis * 1, Vector3.yAxis * -100, RayParam1)

            AHSettings.Jesus.Part.CFrame = CFrame.new(Ray2.Position) - Vector3.yAxis * 0.5

            if LHRP.Position.Y < Ray2.Position.Y and Ray3 and LHRP.Position.Y > Ray3.Position.Y then
                LHRP.CFrame = CFrame.new(LHRP.Position.X, Ray2.Position.Y + 5, LHRP.Position.Z) * LHRP.CFrame.Rotation
            end
        else
            AHSettings.Jesus.Part.CFrame = CFrame.new(0, 10000, 0)
        end
    else
        if AHSettings.Jesus.Part then
            AHSettings.Jesus.Part:Destroy()
            AHSettings.Jesus.Part = nil
        end
    end

    -- KillAura
    if AHSettings.KillAura.Enabled and LHead and LTorso and LHRP and LC:FindFirstChild("Configuration") then
        local ClosestCharacter = nil
        local KillAuraHitbox = AHSettings.KillAura.LegitMode and workspace:GetPartBoundsInBox(LHead.Mouth.WorldCFrame, Vector3.new(LHead.Size.X * 2, LC:GetExtentsSize().Y * 2, LHead.Size.Z * 2)) or CollectionService:GetTagged("Character")
        local ChargeHeavy = AHSettings.KillAura.BiteMode == "Charge Heavy"

        for i, v in KillAuraHitbox do
            if v:IsA("Model") and v:FindFirstChild("HumanoidRootPart") then
                v = v.HumanoidRootPart
            end

            if not (v:FindFirstAncestorWhichIsA("Folder") == LC:FindFirstAncestorWhichIsA("Folder") and not LC:IsDescendantOf(workspace.Special)) and not v:IsDescendantOf(LC) and v.Parent:FindFirstChild("HumanoidRootPart") and v.Parent:FindFirstChild("Humanoid") and (v.Parent.HumanoidRootPart.Position - LHRP.Position).Magnitude <= 25 then
                if ClosestCharacter then
                    if (LTorso.Position - ClosestCharacter.HumanoidRootPart.Position).Magnitude > (LTorso.Position - v.Parent.HumanoidRootPart.Position).Magnitude then
                        ClosestCharacter = v.Parent
                    end
                else
                    ClosestCharacter = v.Parent
                end
            end
        end

        if ClosestCharacter and ClosestCharacter.Humanoid.Health <= LC.Configuration.biteDamage.Value then
            ChargeHeavy = false
        end

        if ChargeHeavy then
            if AHVars.BiteChargingTick == -1 and tick() - AHVars.BiteTick >= 1.1 then
                AHVars.BiteChargingTick = tick()
                if AHVars.BiteChargeAnim then AHVars.BiteChargeAnim:Play(LC.Configuration.attackCooldown.Value) end
            end
        else
            AHVars.BiteChargingTick = -1
            if AHVars.BiteChargeAnim then AHVars.BiteChargeAnim:Stop() end
        end

        if ClosestCharacter and LHRP and LTorso and not AHSettings.Autofarm.Enabled and not AHVars.IsLarva and tick() - AHVars.BiteTick >= 1.1 and not AHVars.Carrier and not (ChargeHeavy and tick() - AHVars.BiteChargingTick < 1.1) and not AHSettings.InfHungerThirst.TargetFood then
            if tick() - AHVars.AboveFloorTick >= 0.2 then
                AHVars.BiteTick = tick()
                AHVars.BiteChargingTick = -1
                if AHVars.BiteChargeAnim then AHVars.BiteChargeAnim:Stop() end
                AHVars.BiteRemote:FireServer(AHSettings.KillAura.BiteMode == "Always Light" and "light" or "heavy", ClosestCharacter.Humanoid, AHVars.BiteCode, AHVars.BiteCode2)
                if AHVars.BiteAnim then AHVars.BiteAnim:Play() end
            else
                if (LC:IsDescendantOf(workspace.Ant) or LC:IsDescendantOf(workspace.Special.Larva)) and LC.Parent and LC.Parent.Name ~= "Larvae" then
                    ReplicatedStorage.Remotes.Dig:FireServer(LHRP.Position - Vector3.yAxis * math.random(10, 20) / 10, "Flatten")
                end
            end
        end
    else
        AHVars.BiteChargingTick = -1
        if AHVars.BiteChargeAnim then AHVars.BiteChargeAnim:Stop() end
    end

    -- BurryAura
    if AHSettings.BurryAura and LHRP and (LC:IsDescendantOf(workspace.Ant) or LC:IsDescendantOf(workspace.Special.Larva)) and LC.Parent and LC.Parent.Name ~= "Larvae" and not AHSettings.Autofarm.Enabled then
        local ClosestCharacter = nil

        for i, v in CollectionService:GetTagged("Character") do
            if v.Parent.Name == "Larvae" and v ~= LC and v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid") and (v.HumanoidRootPart.Position - LHRP.Position).Magnitude < 20 then
                if ClosestCharacter then
                    if (LHRP.Position - ClosestCharacter.HumanoidRootPart.Position).Magnitude > (LHRP.Position - v.HumanoidRootPart.Position).Magnitude then
                        ClosestCharacter = v
                    end
                else
                    ClosestCharacter = v
                end
            end
        end

        if ClosestCharacter then
            local RayParam1 = RaycastParams.new()
            RayParam1.FilterType = Enum.RaycastFilterType.Include
            RayParam1.FilterDescendantsInstances = {workspace.Terrain}

            local Ray1 = workspace:Raycast(ClosestCharacter.HumanoidRootPart.Position, Vector3.yAxis * -10, RayParam1) or {Position = ClosestCharacter.HumanoidRootPart.Position - Vector3.yAxis * 1}

            if LC:IsDescendantOf(workspace.Special.Larva) then
                ReplicatedStorage.Remotes.Dig:FireServer(Ray1.Position - Vector3.yAxis * math.random(0, 20) / 10, "Flatten")
            else
                ReplicatedStorage.Remotes.Dig:FireServer(Ray1.Position - Vector3.yAxis * math.random(0, 20) / 10, "Dig")
            end
        end
    end

    -- StareAura
    if AHSettings.StareAura and LHRP then
        local ClosestCharacter = nil

        for i, v in CollectionService:GetTagged("Character") do
            if not (v:FindFirstAncestorWhichIsA("Folder") == LC:FindFirstAncestorWhichIsA("Folder") and not LC:IsDescendantOf(workspace.Special)) and v ~= LC and v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid") and (v.HumanoidRootPart.Position - LHRP.Position).Magnitude < 30 then
                if ClosestCharacter then
                    if (LHRP.Position - ClosestCharacter.HumanoidRootPart.Position).Magnitude > (LHRP.Position - v.HumanoidRootPart.Position).Magnitude then
                        ClosestCharacter = v
                    end
                else
                    ClosestCharacter = v
                end
            end
        end

        if ClosestCharacter and LHRP and not LHRP.Anchored and not LHRP:FindFirstChildOfClass("BodyVelocity") and not AHSettings.Autofarm.Enabled then
            LHUM.AutoRotate = false
            LHRP.CFrame = CFrame.lookAt(LHRP.Position, Vector3.new(ClosestCharacter.HumanoidRootPart.Position.X, LHRP.Position.Y, ClosestCharacter.HumanoidRootPart.Position.Z))
            task.defer(function()
                if LHUM then
                    LHUM.AutoRotate = true
                end
            end)
        end
    end

    -- Autofarm
    if AHSettings.Autofarm.Enabled then
        if LHUM and LHRP and not AHVars.IsLarva then
            local ClosestCharacter = nil

            for i, v in CollectionService:GetTagged("Character") do
                if v and v ~= LC and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
                    local Continue = true

                    if not AHSettings.Autofarm.FarmBeetleLarvae and not Players:GetPlayerFromCharacter(v) then Continue = false end
                    if not AHSettings.Autofarm.FarmPlayers and Players:GetPlayerFromCharacter(v) then Continue = false end

                    if AHSettings.Autofarm.FarmBeetleLarvae and not Players:GetPlayerFromCharacter(v) then
                        if v.Name ~= "Larvae" then Continue = false end
                    end

                    if AHSettings.Autofarm.FarmPlayers and Players:GetPlayerFromCharacter(v) then
                        if v:FindFirstAncestorWhichIsA("Folder") == LC:FindFirstAncestorWhichIsA("Folder") and not LC:IsDescendantOf(workspace.Special) then Continue = false end
                        if AHSettings.Autofarm.IgnoreCarp and v:IsDescendantOf(workspace.Ant["Carpenter Ant"]) then Continue = false end
                        if AHSettings.Autofarm.IgnoreFire and v:IsDescendantOf(workspace.Ant["Fire Ant"]) then Continue = false end
                        if AHSettings.Autofarm.IgnoreYCA and v:IsDescendantOf(workspace.Ant["Yellow Crazy Ant"]) then Continue = false end
                        if AHSettings.Autofarm.IgnorePlayerBeetleLarvae and v:IsDescendantOf(workspace.Special.Larva) then Continue = false end
                        if AHSettings.Autofarm.IgnoreSpiderlings and v:IsDescendantOf(workspace.Special.Spiderling) then Continue = false end
                        if AHSettings.Autofarm.IgnoreSpiders and v:IsDescendantOf(workspace.Special.Spider) then Continue = false end
                        if AHSettings.Autofarm.IgnoreBroodMothers and v:IsDescendantOf(workspace.Special.BroodMother) then Continue = false end
                        if AHSettings.Autofarm.IgnoreQueens and v.Parent.Name == "Queen" then Continue = false end
                        if AHSettings.Autofarm.IgnoreAnts and table.find({"Worker", "Soldier", "Major", "Super Major", "Alate"}, v.Parent.Name) then Continue = false end
                        if AHSettings.Autofarm.IgnoreAntLarvae and v:FindFirstChild("Reward") then Continue = false end
                    end

                    if Vector2.new(v.HumanoidRootPart.Velocity.X, v.HumanoidRootPart.Velocity.Z).Magnitude >= 80 then
                        Continue = false
                    end

                    if v:HasTag("AHFarmIgnore") then
                        Continue = false
                    end

                    if Continue then
                        if ClosestCharacter then
                            if (Vector3.new(LHRP.Position.X, 0, LHRP.Position.Z) - Vector3.new(ClosestCharacter.HumanoidRootPart.Position.X, 0, ClosestCharacter.HumanoidRootPart.Position.Z)).Magnitude > (Vector3.new(LHRP.Position.X, 0, LHRP.Position.Z) - Vector3.new(v.HumanoidRootPart.Position.X, 0, v.HumanoidRootPart.Position.Z)).Magnitude then
                                ClosestCharacter = v
                            end
                        else
                            ClosestCharacter = v
                        end
                    end
                end
            end

            -- if AHVars.Carrier == "Troph" then
            --     ReplicatedStorage.Remotes.Trophallaxis:FireServer()
            -- elseif AHVars.Carrier == "Dirt" then
            --     ReplicatedStorage.Remotes.Dig:FireServer(LHRP.Position - Vector3.yAxis * math.random(0, 20) / 10, "Fill")
            -- end

            if ClosestCharacter then
                if not IsPartAboveFloor(ClosestCharacter.HumanoidRootPart, 0) then
                    ClosestCharacter:AddTag("AHFarmIgnore")
                    task.delay(1, function()
                        if ClosestCharacter.Parent then
                            ClosestCharacter:RemoveTag("AHFarmIgnore")
                        end
                    end)
                else
                    if (Vector3.new(LHRP.Position.X, 0, LHRP.Position.Z) - Vector3.new(ClosestCharacter.HumanoidRootPart.Position.X, 0, ClosestCharacter.HumanoidRootPart.Position.Z)).Magnitude <= 25 then
                        if AHSettings.Autofarm.AttackTick == -1 then
                            AHSettings.Autofarm.AttackTick = tick()
                        end

                        if tick() - AHSettings.Autofarm.AttackTick >= 0.8 then
                            AHVars.TPTargetPos = (CFrame.new(ClosestCharacter.HumanoidRootPart.Position) * CFrame.new(ClosestCharacter.HumanoidRootPart.Velocity.X / 4, 20 + (ClosestCharacter.HumanoidRootPart.Velocity.Y < 0 and (ClosestCharacter.HumanoidRootPart.Velocity.Y / 4) or 0), ClosestCharacter.HumanoidRootPart.Velocity.Z / 4)).Position
                        else
                            AHVars.TPTargetPos = Vector3.new(ClosestCharacter.HumanoidRootPart.Position.X, 3000, ClosestCharacter.HumanoidRootPart.Position.Z)
                        end

                        if tick() - AHSettings.Autofarm.AttackTick >= 1.1 then
                            AHSettings.Autofarm.AttackTick = -1
                            if tick() - AHVars.AboveFloorTick >= 0.2 then
                                AHVars.BiteRemote:FireServer("heavy", ClosestCharacter.Humanoid, AHVars.BiteCode, AHVars.BiteCode2)
                            end
                        end
                    else
                        AHSettings.Autofarm.AttackTick = -1
                        AHVars.TPTargetPos = Vector3.new(ClosestCharacter.HumanoidRootPart.Position.X, 3000, ClosestCharacter.HumanoidRootPart.Position.Z)
                    end
                end 
            else
                AHSettings.Autofarm.AttackTick = -1
                AHVars.TPTargetPos = Vector3.new(LHRP.Position.X, 3000, LHRP.Position.Z)
            end
        end
    else
        AHSettings.Autofarm.AttackTick = -1
    end
    
    -- Auto Eat
    if AHSettings.AutoEat and LHRP and tick() - AHVars.BiteTick >= 1.1 and tick() - AHVars.AboveFloorTick >= 0.2 and not AHSettings.Autofarm.Enabled and LC:FindFirstChild("Configuration") and (LC:IsDescendantOf(workspace.Special.BroodMother) or LC.Configuration.Hunger.Value < LC.Configuration.maxHunger.Value) and not AHVars.Carrier and not AHSettings.InfHungerThirst.TargetFood then
        local Target = nil

        for i, v in workspace:GetPartBoundsInBox(LHead.Mouth.WorldCFrame, Vector3.new(LHead.Size.X * 2, LC:GetExtentsSize().Y * 2, LHead.Size.Z * 2)) do
            Target = v:IsDescendantOf(workspace.Carcasses) and not (LC:IsDescendantOf(workspace.Special.BroodMother) and v:FindFirstAncestorWhichIsA("Model") and v:FindFirstAncestorWhichIsA("Model").Name ~= "Spider") and v or Target
        end

        if Target then
            AHVars.BiteTick = tick()
            AHVars.BiteChargingTick = -1
            if AHVars.BiteChargeAnim then AHVars.BiteChargeAnim:Stop() end
            AHVars.BiteRemote:FireServer("light", Target, AHVars.BiteCode, AHVars.BiteCode2)
            if AHVars.BiteAnim then AHVars.BiteAnim:Play() end
        end
    end

    -- Auto Drink
    if tick() - AHVars.BiteTick >= 1.1 and tick() - AHVars.AboveFloorTick >= 0.2 and AHSettings.AutoDrink and not AHSettings.Autofarm.Enabled and LHead and LC:FindFirstChild("Configuration") and LC.Configuration.Thirst.Value < LC.Configuration.maxThirst.Value and not AHVars.Carrier and not AHSettings.InfHungerThirst.TargetFood then
        local RayParam1 = RaycastParams.new()
        RayParam1.FilterType = Enum.RaycastFilterType.Include
        RayParam1.FilterDescendantsInstances = {workspace.Terrain}

        local Ray1 = workspace:Raycast(LHead.Position, Vector3.yAxis * -50, RayParam1)

        if Ray1 and Ray1.Material.Name == "Water" then
            AHVars.BiteTick = tick()
            AHVars.BiteChargingTick = -1
            if AHVars.BiteChargeAnim then AHVars.BiteChargeAnim:Stop() end
            AHVars.BiteRemote:FireServer("light", "Water", AHVars.BiteCode, AHVars.BiteCode2)
            if AHVars.BiteAnim then AHVars.BiteAnim:Play() end
        end
    end

    -- Auto Troph
    if AHSettings.AutoTroph and not AHSettings.Autofarm.Enabled and not AHSettings.InfHungerThirst.TargetFood and LTorso and AHVars.Carrier == false and LC:FindFirstChild("Configuration") and LC.Configuration.Hunger.Value > 1 then
        for i, v in workspace:GetPartBoundsInRadius(LC.Carrier.Position, 1) do
            if v.Name == "Torso" and v:IsDescendantOf(workspace.Ant[LC:FindFirstAncestorWhichIsA("Folder").Name].Larvae) then
                ReplicatedStorage.Remotes.Trophallaxis:FireServer()
            end
        end
    end

    -- Global Chat
    if not LP.PlayerGui:FindFirstChild("Chat") then
        CoreGui.ExperienceChat.Enabled = true
        if CoreGui.ExperienceChat.appLayout:FindFirstChild("chatWindow") then
            CoreGui.ExperienceChat.appLayout.chatWindow.Visible = AHSettings.GlobalChat
        end
    else
        if AHSettings.GlobalChat then
            LP.PlayerGui.Chat.Frame.ChatBarParentFrame.Size = UDim2.new(1, 0, 0, 42)
            LP.PlayerGui.Chat.Frame.ChatBarParentFrame.Position = UDim2.new(0, 0, 1.5, -44)
            LP.PlayerGui.Chat.Frame.ChatChannelParentFrame.Visible = true
            LP.PlayerGui.Chat.Frame.ChatChannelParentFrame.Size = UDim2.new(1, 0, 1.5, -46)
            LP.PlayerGui.Chat.Frame.ChatChannelParentFrame.Position = UDim2.new(0, 0, 0, 2)
        else
            LP.PlayerGui.Chat.Frame.ChatBarParentFrame.Size = UDim2.new(1, 0, 0, 42)
            LP.PlayerGui.Chat.Frame.ChatBarParentFrame.Position = UDim2.new(0, 0, 0, 0)
            LP.PlayerGui.Chat.Frame.ChatChannelParentFrame.Visible = false
            LP.PlayerGui.Chat.Frame.ChatChannelParentFrame.Size = UDim2.new(1, 0, 1, -46)
            LP.PlayerGui.Chat.Frame.ChatChannelParentFrame.Position = UDim2.new(0, 0, 0, 2)
        end
    end 

    -- Twerk
    if tick() - AHVars.TwerkTick > 0.15 and LHUM and AHVars.LayAnim and AHSettings.Twerk then
        AHVars.TwerkTick = tick()
        AHVars.LayAnim:Play()
    end

    -- Anti Void
    if not AHSettings.AntiVoid.Part then
        local Part = Instance.new("Part")
        Part.Size = Vector3.new(100, 10, 100)
        Part.Anchored = true
        Part.Transparency = 1
        Part.Parent = workspace
        AHSettings.AntiVoid.Part = Part
    end

    AHSettings.AntiVoid.Part.CanCollide = AHSettings.AntiVoid.Enabled
    AHSettings.AntiVoid.Part.CFrame = LHRP and CFrame.new(LHRP.Position.X, workspace.FallenPartsDestroyHeight, LHRP.Position.Z) or CFrame.new(0, 10000, 0)
    if LHRP and AHSettings.AntiVoid.Enabled and LHRP.Position.Y < AHSettings.AntiVoid.Part.Position.Y + AHSettings.AntiVoid.Part.Size.Y / 2 then LHRP.CFrame = LHRP.CFrame + Vector3.yAxis * 10 end

    if tick() - AHVars.Loop2Tick >= 1 then
        AHVars.Loop2Tick = tick()

        -- Updating UI Elements
        local CarpColonyStats = {
            ["Queen"] = 0,
            ["Alate"] = 0,
            ["Super Major"] = 0,
            ["Major"] = 0,
            ["Worker"] = 0,
            ["Larvae"] = 0,
            ["Eggs"] = 0,
            ["Total"] = 0
        }

        if AHUI.CarpTotalPlayerAmount and AHUI.CarpTotalNonLarvaePlayerAmount then
            for i, v in workspace.Ant["Carpenter Ant"]:GetChildren() do
                for i, vv in v:GetChildren() do
                    CarpColonyStats[v.Name] = CarpColonyStats[v.Name] + 1
                    if v.Name ~= "Eggs" then
                        CarpColonyStats["Total"] = CarpColonyStats["Total"] + 1
                    end
                end
            end

            AHUI.CarpTotalPlayerAmount:UpdateText("Total: "..CarpColonyStats.Total)
            AHUI.CarpTotalNonLarvaePlayerAmount:UpdateText("Total Non-Larva: "..CarpColonyStats.Total - CarpColonyStats.Larvae)
        end

        if AHUI.CarpQueenAmount then AHUI.CarpQueenAmount:UpdateText("Queens: "..CarpColonyStats.Queen) end
        if AHUI.CarpAlateAmount then AHUI.CarpAlateAmount:UpdateText("Alates: "..CarpColonyStats.Alate) end
        if AHUI.CarpSMAmount then AHUI.CarpSMAmount:UpdateText("Super Majors: "..CarpColonyStats["Super Major"]) end
        if AHUI.CarpMajorAmount then AHUI.CarpMajorAmount:UpdateText("Majors: "..CarpColonyStats.Major) end
        if AHUI.CarpWorkerAmount then AHUI.CarpWorkerAmount:UpdateText("Workers: "..CarpColonyStats.Worker) end
        if AHUI.CarpLarvaeAmount then AHUI.CarpLarvaeAmount:UpdateText("Larvae: "..CarpColonyStats.Larvae) end
        if AHUI.CarpEggAmount then AHUI.CarpEggAmount:UpdateText("Eggs: "..CarpColonyStats.Eggs) end
        
        local FireColonyStats = {
            ["Queen"] = 0,
            ["Alate"] = 0,
            ["Soldier"] = 0,
            ["Worker"] = 0,
            ["Larvae"] = 0,
            ["Eggs"] = 0,
            ["Total"] = 0
        }

        if AHUI.FireTotalPlayerAmount and AHUI.FireTotalNonLarvaePlayerAmount then
            for i, v in workspace.Ant["Fire Ant"]:GetChildren() do
                for i, vv in v:GetChildren() do
                    FireColonyStats[v.Name] = FireColonyStats[v.Name] + 1
                    if v.Name ~= "Eggs" then
                        FireColonyStats["Total"] = FireColonyStats["Total"] + 1
                    end
                end
            end

            AHUI.FireTotalPlayerAmount:UpdateText("Total: "..FireColonyStats.Total)
            AHUI.FireTotalNonLarvaePlayerAmount:UpdateText("Total Non-Larva: "..FireColonyStats.Total - FireColonyStats.Larvae)
        end

        if AHUI.FireQueenAmount then AHUI.FireQueenAmount:UpdateText("Queens: "..FireColonyStats.Queen) end
        if AHUI.FireAlateAmount then AHUI.FireAlateAmount:UpdateText("Alates: "..FireColonyStats.Alate) end
        if AHUI.FireSoldierAmount then AHUI.FireSoldierAmount:UpdateText("Soldiers: "..FireColonyStats.Soldier) end
        if AHUI.FireWorkerAmount then AHUI.FireWorkerAmount:UpdateText("Workers: "..FireColonyStats.Worker) end
        if AHUI.FireLarvaeAmount then AHUI.FireLarvaeAmount:UpdateText("Larvae: "..FireColonyStats.Larvae) end
        if AHUI.FireEggAmount then AHUI.FireEggAmount:UpdateText("Eggs: "..FireColonyStats.Eggs) end

        local YCColonyStats = {
            ["Queen"] = 0,
            ["Alate"] = 0,
            ["Soldier"] = 0,
            ["Worker"] = 0,
            ["Larvae"] = 0,
            ["Eggs"] = 0,
            ["Total"] = 0
        }

        if AHUI.YCTotalPlayerAmount and AHUI.YCTotalNonLarvaePlayerAmount then
            for i, v in workspace.Ant["Yellow Crazy Ant"]:GetChildren() do
                for i, vv in v:GetChildren() do
                    YCColonyStats[v.Name] = YCColonyStats[v.Name] + 1
                    if v.Name ~= "Eggs" then
                        YCColonyStats["Total"] = YCColonyStats["Total"] + 1
                    end
                end
            end

            AHUI.YCTotalPlayerAmount:UpdateText("Total: "..YCColonyStats.Total)
            AHUI.YCTotalNonLarvaePlayerAmount:UpdateText("Total Non-Larva: "..YCColonyStats.Total - YCColonyStats.Larvae)
        end

        if AHUI.YCQueenAmount then AHUI.YCQueenAmount:UpdateText("Queens: "..YCColonyStats.Queen) end
        if AHUI.YCAlateAmount then AHUI.YCAlateAmount:UpdateText("Alates: "..YCColonyStats.Alate) end
        if AHUI.YCSoldierAmount then AHUI.YCSoldierAmount:UpdateText("Soldiers: "..YCColonyStats.Soldier) end
        if AHUI.YCWorkerAmount then AHUI.YCWorkerAmount:UpdateText("Workers: "..YCColonyStats.Worker) end
        if AHUI.YCLarvaeAmount then AHUI.YCLarvaeAmount:UpdateText("Larvae: "..YCColonyStats.Larvae) end
        if AHUI.YCEggAmount then AHUI.YCEggAmount:UpdateText("Eggs: "..YCColonyStats.Eggs) end

        if AHUI.BroodMotherAmount then AHUI.BroodMotherAmount:UpdateText("BroodMothers: "..#workspace.Special.BroodMother.BroodMother:GetChildren()) end
        if AHUI.SpiderAmount then AHUI.SpiderAmount:UpdateText("Spiders: "..#workspace.Special.Spider.Spider:GetChildren()) end
        if AHUI.SpiderlingAmount then AHUI.SpiderlingAmount:UpdateText("Spiderlings: "..#workspace.Special.Spiderling.Spiderling:GetChildren()) end
        if AHUI.AIBeetleLarvaeAmount then AHUI.AIBeetleLarvaeAmount:UpdateText("AI Beetle Larvae: "..#workspace.AIC:GetChildren()) end
        if AHUI.PlayerBeetleLarvaeAmount then AHUI.PlayerBeetleLarvaeAmount:UpdateText("Player Beetle Larvae: "..#workspace.Special.Larva.Larva:GetChildren()) end

        local PlayerCount = {
            ["Total"] = 0,
            ["Menu"] = 0,
            ["Spawned"] = 0
        }

        for i, v in Players:GetPlayers() do
            PlayerCount.Total = PlayerCount.Total + 1

            if v.Character then
                PlayerCount.Spawned = PlayerCount.Spawned + 1
            else
                PlayerCount.Menu = PlayerCount.Menu + 1
            end
        end

        if AHUI.Players then AHUI.Players:UpdateText("Players: "..PlayerCount.Total) end
        if AHUI.MenuPlayers then AHUI.MenuPlayers:UpdateText("Menu Players: "..PlayerCount.Menu) end
        if AHUI.SpawnedPlayers then AHUI.SpawnedPlayers:UpdateText("Spawned Players: "..PlayerCount.Spawned) end
    end
end)

-- Anti AFK
LP.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- Chat Color Coding
if not LP.PlayerGui:FindFirstChild("Chat") then
    CoreGui.ExperienceChat.appLayout.DescendantAdded:Connect(function(desc)
        if CoreGui.ExperienceChat.appLayout:FindFirstChild("chatWindow") and desc.Parent == CoreGui.ExperienceChat.appLayout.chatWindow.scrollingView.bottomLockedScrollView.RCTScrollView.RCTScrollContentView and desc:FindFirstChild("TextMessage") and desc.TextMessage:FindFirstChild("PrefixText") then
            local SenderPlayer = nil
            local SenderName = string.gsub(desc.TextMessage.PrefixText.ContentText, ":", "")

            for i, v in Players:GetPlayers() do
                if v.DisplayName == SenderName then
                    SenderPlayer = v
                end
            end

            local New = desc.TextMessage.PrefixText:Clone()
            desc.TextMessage.PrefixText:Destroy()
            New.RichText = false
            New.Text = SenderName..":"
            New.TextColor3 = Color3.fromRGB(255, 255, 255)
            New.Parent = desc.TextMessage
            
            if SenderPlayer and SenderPlayer.Character then
                if SenderPlayer.Character:IsDescendantOf(workspace.Ant["Carpenter Ant"]) then
                    desc.TextMessage.PrefixText.TextColor3 = Color3.fromRGB(0, 0, 0)
                elseif SenderPlayer.Character:IsDescendantOf(workspace.Ant["Fire Ant"]) then
                    desc.TextMessage.PrefixText.TextColor3 = Color3.fromRGB(255, 0, 0)
                elseif SenderPlayer.Character:IsDescendantOf(workspace.Ant["Yellow Crazy Ant"]) then
                    desc.TextMessage.PrefixText.TextColor3 = Color3.fromRGB(255, 255, 0)
                elseif (SenderPlayer.Character:IsDescendantOf(workspace.Special.Spider) or SenderPlayer.Character:IsDescendantOf(workspace.Special.Spiderling)) then
                    desc.TextMessage.PrefixText.TextColor3 = Color3.fromRGB(57, 57, 57)
                elseif SenderPlayer.Character:IsDescendantOf(workspace.Special.BroodMother) then
                    desc.TextMessage.PrefixText.TextColor3 = Color3.fromRGB(0, 0, 0)
                elseif SenderPlayer.Character:IsDescendantOf(workspace.Special.Larva) then
                    desc.TextMessage.PrefixText.TextColor3 = Color3.fromRGB(218, 133, 65)
                end
            end
        end
    end)
else
    LP.PlayerGui.Chat.Frame.ChatChannelParentFrame.Frame_MessageLogDisplay.Scroller.ChildAdded:Connect(function(child)
        if child:IsA("Frame") then
            child:WaitForChild("TextLabel"):WaitForChild("TextButton")

            local SenderPlayer = nil
            local Sender = string.gsub(child.TextLabel.TextButton.Text, "%[", "")
            local Sender2 = string.gsub(Sender, "%]", "")
            local Sender3 = string.gsub(Sender2, ":", "")

            for i, v in Players:GetPlayers() do
                if v.DisplayName == Sender3 then
                    SenderPlayer = v
                end
            end
            
            child.TextLabel.TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            
            if SenderPlayer and SenderPlayer.Character then
                if SenderPlayer.Character:IsDescendantOf(workspace.Ant["Carpenter Ant"]) then
                    child.TextLabel.TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
                elseif SenderPlayer.Character:IsDescendantOf(workspace.Ant["Fire Ant"]) then
                    child.TextLabel.TextButton.TextColor3 = Color3.fromRGB(255, 0, 0)
                elseif SenderPlayer.Character:IsDescendantOf(workspace.Ant["Yellow Crazy Ant"]) then
                    child.TextLabel.TextButton.TextColor3 = Color3.fromRGB(255, 255, 0)
                elseif (SenderPlayer.Character:IsDescendantOf(workspace.Special.Spider) or SenderPlayer.Character:IsDescendantOf(workspace.Special.Spiderling)) then
                    child.TextLabel.TextButton.TextColor3 = Color3.fromRGB(57, 57, 57)
                elseif SenderPlayer.Character:IsDescendantOf(workspace.Special.BroodMother) then
                    child.TextLabel.TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
                elseif SenderPlayer.Character:IsDescendantOf(workspace.Special.Larva) then
                    child.TextLabel.TextButton.TextColor3 = Color3.fromRGB(218, 133, 65)
                end
            end
        end
    end)
end

UserInputService.TouchTapInWorld:Connect(function(touchPositions, gameProcessedEvent)
    if gameProcessedEvent then return end

    -- C + Click TP (Mobile)
    if AHSettings.CClickTP and AHVars.MobileCDown and LHRP and not AHSettings.Autofarm.Enabled then
        local UnitRay = workspace.CurrentCamera:ViewportPointToRay(touchPositions.X, touchPositions.Y)
        local HitPart, WorldPosition = workspace:FindPartOnRay(Ray.new(UnitRay.Origin, UnitRay.Direction * 1000))

        AHSettings.GotoQueen = nil
        AHVars.TPTargetPos = WorldPosition + Vector3.yAxis * LHRP.Size.Y
    end
end)

UserInputService.TextBoxFocused:Connect(function()
    AHVars.IsTyping = true
end)

UserInputService.TextBoxFocusReleased:Connect(function()
    AHVars.IsTyping = false
end)

DescendantAdded()
workspace.DescendantAdded:Connect(function(desc)
    DescendantAdded(desc)
end)
workspace.DescendantRemoving:Connect(function(desc)
    if desc:IsA("Model") then
        RemoveESP(desc)
    end
end)

PlayerAdded()
Players.PlayerAdded:Connect(function(plr)
    PlayerAdded(plr)
end)

-- Destroying SpawnLocation Movement Disabler
if workspace.Spawns:FindFirstChildOfClass("SpawnLocation") then
    local Fake = workspace.Spawns:FindFirstChildOfClass("SpawnLocation"):Clone()
    Fake:FindFirstChildOfClass("Script"):Destroy()
    workspace.Spawns:FindFirstChildOfClass("SpawnLocation"):Destroy()
    Fake.Parent = workspace.Spawns
end

-- Scaling UI
CoreGui.ChildAdded:Connect(function(child)
    if child:FindFirstChild("Main") and child.Main:FindFirstChild("Topbar") and child.Main.Topbar:FindFirstChild("LibraryName") and child.Main.Topbar.LibraryName.Text == "Bracket" then
        AHUI.UISG = child
        AHUI.UISG.Name = "AHUISG"
        AHUI.UISG.Main.Size = UDim2.new(0, 500, 0, math.clamp(AHUI.UISG.AbsoluteSize.Y / 1.3, 200, 500))

        AHUI.UISG.Main.Holder.TContainer.DescendantAdded:Connect(function(desc)
            if desc.Name == "LeftSide" or desc.Name == "RightSide" then
                desc.Size = UDim2.new(0.48, 0, 1, 0)
            end
        end)

        AHUI.UISG.Main.Holder.TBContainer.Holder.ChildAdded:Connect(function(child)
            if child:IsA("TextButton") then
                child:GetPropertyChangedSignal("Size"):Connect(function()
                    child.Size = UDim2.new(1 / 7, 0, 1, 0)
                end)

                child.Size = UDim2.new(1 / 7, 0, 1, 0)
            end
        end)
    end
end)

-- Duplicate UI Fix
LP.PlayerGui.ChildAdded:Connect(function(child)
    for i, v in LP.PlayerGui:GetChildren() do
        if v.Name == child.Name and v ~= child then
            v:Destroy()
        end
    end
end)

-- BubbleChat Fork
pcall(function()
    if not LP.PlayerGui:FindFirstChild("Chat") then return end
    LP.PlayerScripts.BubbleChat.Enabled = false
    LP.PlayerGui.BubbleChat:Destroy()
    local u1 = game:GetService("Players")
    local v2 = game:GetService("ReplicatedStorage")
    local u3 = game:GetService("Chat")
    local u4 = game:GetService("TextService")
    local u5 = u1.LocalPlayer
    while u5 == nil do
        u1.ChildAdded:wait()
        u5 = u1.LocalPlayer
    end
    local v6 = u5:WaitForChild("PlayerGui")
    local v7, v8 = pcall(function() --[[Anonymous function at line 22]]
        return UserSettings():IsUserFeatureEnabled("UserShouldClipInGameChat")
    end)
    local u9 = v7 and v8
    local u10 = Enum.Font.Cartoon
    local u11 = Enum.FontSize.Size24
    local u12 = {
        ["WHITE"] = "dub",
        ["BLUE"] = "blu",
        ["GREEN"] = "gre",
        ["RED"] = "red"
    }
    local u13 = Instance.new("ScreenGui")
    u13.Name = "BubbleChat"
    u13.ResetOnSpawn = false
    u13.Parent = v6
    local function u19() --[[Anonymous function at line 67]]
        local u14 = {
            ["data"] = {}
        }
        local u15 = Instance.new("BindableEvent")
        u14.Emptied = u15.Event
        function u14.Size(_) --[[Anonymous function at line 74]]
            --[[
            Upvalues:
                [1] = u14
            --]]
            return #u14.data
        end
        function u14.Empty(_) --[[Anonymous function at line 78]]
            --[[
            Upvalues:
                [1] = u14
            --]]
            return u14:Size() <= 0
        end
        function u14.PopFront(_) --[[Anonymous function at line 82]]
            --[[
            Upvalues:
                [1] = u14
                [2] = u15
            --]]
            table.remove(u14.data, 1)
            if u14:Empty() then
                u15:Fire()
            end
        end
        function u14.Front(_) --[[Anonymous function at line 87]]
            --[[
            Upvalues:
                [1] = u14
            --]]
            return u14.data[1]
        end
        function u14.Get(_, p16) --[[Anonymous function at line 91]]
            --[[
            Upvalues:
                [1] = u14
            --]]
            return u14.data[p16]
        end
        function u14.PushBack(_, p17) --[[Anonymous function at line 95]]
            --[[
            Upvalues:
                [1] = u14
            --]]
            local v18 = u14.data
            table.insert(v18, p17)
        end
        function u14.GetData(_) --[[Anonymous function at line 99]]
            --[[
            Upvalues:
                [1] = u14
            --]]
            return u14.data
        end
        return u14
    end
    local function u28(p20, p21, p22) --[[Anonymous function at line 154]]
        local v27 = {
            ["ComputeBubbleLifetime"] = function(_, p23, p24) --[[Function name: ComputeBubbleLifetime, line 157]]
                if p24 then
                    local v25 = string.len(p23) / 75
                    return 8 + 7 * math.min(v25, 1)
                else
                    local v26 = string.len(p23) / 75
                    return 12 + 8 * math.min(v26, 1)
                end
            end,
            ["Origin"] = nil,
            ["RenderBubble"] = nil,
            ["Message"] = p20
        }
        v27.BubbleDieDelay = v27:ComputeBubbleLifetime(p20, p22)
        v27.BubbleColor = p21
        v27.IsLocalPlayer = p22
        return v27
    end
    function createChatBubbleMain(p29, p30)
        local v31 = Instance.new("ImageLabel")
        v31.Name = "ChatBubble"
        v31.ScaleType = Enum.ScaleType.Slice
        v31.SliceCenter = p30
        v31.Image = "rbxasset://textures/" .. tostring(p29) .. ".png"
        v31.ImageColor3 = Color3.fromRGB(75, 93, 55)
        v31.BackgroundTransparency = 1
        v31.BorderSizePixel = 0
        v31.Size = UDim2.new(1, 0, 1, 0)
        v31.Position = UDim2.new(0, 0, 0, 0)
        return v31
    end
    function createChatBubbleTail(p32, p33)
        local v34 = Instance.new("ImageLabel")
        v34.Name = "ChatBubbleTail"
        v34.Image = "rbxasset://textures/ui/dialog_tail.png"
        v34.ImageColor3 = Color3.fromRGB(75, 93, 55)
        v34.BackgroundTransparency = 1
        v34.BorderSizePixel = 0
        v34.Position = p32
        v34.Size = p33
        return v34
    end
    function createChatBubbleWithTail(p35, p36, p37, p38)
        local v39 = createChatBubbleMain(p35, p38)
        createChatBubbleTail(p36, p37).Parent = v39
        return v39
    end
    function createScaledChatBubbleWithTail(p40, p41, p42, p43)
        local v44 = createChatBubbleMain(p40, p43)
        local v45 = Instance.new("Frame")
        v45.Name = "ChatBubbleTailFrame"
        v45.BackgroundTransparency = 1
        v45.SizeConstraint = Enum.SizeConstraint.RelativeXX
        v45.Position = UDim2.new(0.5, 0, 1, 0)
        v45.Size = UDim2.new(p41, 0, p41, 0)
        v45.Parent = v44
        createChatBubbleTail(p42, UDim2.new(1, 0, 0.5, 0)).Parent = v45
        return v44
    end
    function createChatImposter(p46, p47, p48)
        local v49 = Instance.new("ImageLabel")
        v49.Name = "DialogPlaceholder"
        v49.Image = "rbxasset://textures/" .. tostring(p46) .. ".png"
        v49.BackgroundTransparency = 1
        v49.BorderSizePixel = 0
        v49.Position = UDim2.new(0, 0, -1.25, 0)
        v49.Size = UDim2.new(1, 0, 1, 0)
        local v50 = Instance.new("ImageLabel")
        v50.Name = "DotDotDot"
        v50.Image = "rbxasset://textures/" .. tostring(p47) .. ".png"
        v50.BackgroundTransparency = 1
        v50.BorderSizePixel = 0
        v50.Position = UDim2.new(0.001, 0, p48, 0)
        v50.Size = UDim2.new(1, 0, 0.7, 0)
        v50.Parent = v49
        return v49
    end
    local u58 = {
        ["ChatBubble"] = {},
        ["ChatBubbleWithTail"] = {},
        ["ScalingChatBubbleWithTail"] = {},
        ["CharacterSortedMsg"] = (function() --[[Function name: createMap, line 115]]
            --[[
            Upvalues:
                [1] = u19
            --]]
            local u51 = {
                ["data"] = {}
            }
            local u52 = 0
            function u51.Size(_) --[[Anonymous function at line 120]]
                --[[
                Upvalues:
                    [1] = u52
                --]]
                return u52
            end
            function u51.Erase(_, p53) --[[Anonymous function at line 124]]
                --[[
                Upvalues:
                    [1] = u51
                    [2] = u52
                --]]
                if u51.data[p53] then
                    u52 = u52 - 1
                end
                u51.data[p53] = nil
            end
            function u51.Set(_, p54, p55) --[[Anonymous function at line 129]]
                --[[
                Upvalues:
                    [1] = u51
                    [2] = u52
                --]]
                u51.data[p54] = p55
                if p55 then
                    u52 = u52 + 1
                end
            end
            function u51.Get(_, u56) --[[Anonymous function at line 134]]
                --[[
                Upvalues:
                    [1] = u51
                    [2] = u19
                --]]
                if u56 then
                    if not u51.data[u56] then
                        u51.data[u56] = {
                            ["Fifo"] = u19(),
                            ["BillboardGui"] = nil
                        }
                        local u57 = nil
                        u57 = u51.data[u56].Fifo.Emptied:connect(function() --[[Anonymous function at line 139]]
                            --[[
                            Upvalues:
                                [1] = u57
                                [2] = u51
                                [3] = u56
                            --]]
                            u57:disconnect()
                            u51:Erase(u56)
                        end)
                    end
                    return u51.data[u56]
                end
            end
            function u51.GetData(_) --[[Anonymous function at line 147]]
                --[[
                Upvalues:
                    [1] = u51
                --]]
                return u51.data
            end
            return u51
        end)()
    }
    local function v63(p59, p60, _, p61, p62) --[[Anonymous function at line 276]]
        --[[
        Upvalues:
            [1] = u58
        --]]
        u58.ChatBubble[p59] = createChatBubbleMain(p60, p62)
        u58.ChatBubbleWithTail[p59] = createChatBubbleWithTail(p60, UDim2.new(0.5, -14, 1, p61 and -1 or 0), UDim2.new(0, 30, 0, 14), p62)
        u58.ScalingChatBubbleWithTail[p59] = createScaledChatBubbleWithTail(p60, 0.5, UDim2.new(-0.5, 0, 0, p61 and -1 or 0), p62)
    end
    v63(u12.WHITE, "ui/dialog_white", "ui/chatBubble_white_notify_bkg", false, Rect.new(5, 5, 15, 15))
    v63(u12.BLUE, "ui/dialog_blue", "ui/chatBubble_blue_notify_bkg", true, Rect.new(7, 7, 33, 33))
    v63(u12.RED, "ui/dialog_red", "ui/chatBubble_red_notify_bkg", true, Rect.new(7, 7, 33, 33))
    v63(u12.GREEN, "ui/dialog_green", "ui/chatBubble_green_notify_bkg", true, Rect.new(7, 7, 33, 33))
    function u58.SanitizeChatLine(_, p64) --[[Anonymous function at line 287]]
        if string.len(p64) > 124 then
            return string.sub(p64, 1, 127)
        else
            return p64
        end
    end
    local function u69(p65) --[[Anonymous function at line 295]]
        --[[
        Upvalues:
            [1] = u13
            [2] = u58
            [3] = u12
        --]]
        local u66 = Instance.new("BillboardGui")
        u66.Adornee = p65
        u66.Size = UDim2.new(0, 400, 0, 250)
        u66.StudsOffset = Vector3.new(0, 1.5, 2)
        u66.Parent = u13
        local u67 = Instance.new("Frame")
        u67.Name = "BillboardFrame"
        u67.Size = UDim2.new(1, 0, 1, 0)
        u67.Position = UDim2.new(0, 0, -0.5, 0)
        u67.BackgroundTransparency = 1
        u67.Parent = u66
        local u68 = nil
        u68 = u67.ChildRemoved:connect(function() --[[Anonymous function at line 310]]
            --[[
            Upvalues:
                [1] = u67
                [2] = u68
                [3] = u66
            --]]
            if #u67:GetChildren() <= 1 then
                u68:disconnect()
                u66:Destroy()
            end
        end)
        u58:CreateSmallTalkBubble(u12.WHITE, p65).Parent = u67
        return u66
    end
    function u58.CreateBillboardGuiHelper(_, p70, p71) --[[Anonymous function at line 322]]
        --[[
        Upvalues:
            [1] = u58
            [2] = u69
        --]]
        if p70 and not u58.CharacterSortedMsg:Get(p70).BillboardGui then
            if not p71 and p70:IsA("BasePart") then
                local v72 = u69(p70)
                u58.CharacterSortedMsg:Get(p70).BillboardGui = v72
                return
            end
            if p70:IsA("Model") then
                local v73 = p70:FindFirstChild("Head")
                if v73 and v73:IsA("BasePart") then
                    local v74 = u69(v73)
                    u58.CharacterSortedMsg:Get(p70).BillboardGui = v74
                end
            end
        end
    end
    function u58.SetBillboardLODNear(_, p75) --[[Anonymous function at line 356]]
        --[[
        Upvalues:
            [1] = u1
        --]]
        local v76 = p75.Adornee
        local v77
        if v76 and u1.LocalPlayer.Character then
            v77 = v76:IsDescendantOf(u1.LocalPlayer.Character)
        else
            v77 = nil
        end
        p75.Size = UDim2.new(0, 400, 0, 250)
        p75.StudsOffset = Vector3.new(0, v77 and 1.5 or 2.5, v77 and 2 or 0.1)
        p75.Enabled = true
        local v78 = p75.BillboardFrame:GetChildren()
        for v79 = 1, #v78 do
            v78[v79].Visible = true
        end
        p75.BillboardFrame.SmallTalkBubble.Visible = false
    end
    function u58.SetBillboardLODDistant(_, p80) --[[Anonymous function at line 368]]
        --[[
        Upvalues:
            [1] = u1
        --]]
        local v81 = p80.Adornee
        local v82
        if v81 and u1.LocalPlayer.Character then
            v82 = v81:IsDescendantOf(u1.LocalPlayer.Character)
        else
            v82 = nil
        end
        p80.Size = UDim2.new(4, 0, 3, 0)
        p80.StudsOffset = Vector3.new(0, 3, v82 and 2 or 0.1)
        p80.Enabled = true
        local v83 = p80.BillboardFrame:GetChildren()
        for v84 = 1, #v83 do
            v83[v84].Visible = false
        end
        p80.BillboardFrame.SmallTalkBubble.Visible = true
    end
    function u58.SetBillboardLODVeryFar(_, p85) --[[Anonymous function at line 380]]
        p85.Enabled = false
    end
    function u58.SetBillboardGuiLOD(_, p86, p87) --[[Anonymous function at line 384]]
        --[[
        Upvalues:
            [1] = u58
        --]]
        if p87 then
            if p87:IsA("Model") then
                p87 = p87:FindFirstChild("Head") or p87.PrimaryPart
            end
            local v88 = not p87 and 100000 or (p87.Position - game.Workspace.CurrentCamera.CoordinateFrame.p).magnitude
            if v88 < 65 then
                u58:SetBillboardLODNear(p86)
                return
            elseif v88 >= 65 and v88 < 100 then
                u58:SetBillboardLODDistant(p86)
            else
                u58:SetBillboardLODVeryFar(p86)
            end
        else
            return
        end
    end
    function u58.CameraCFrameChanged(_) --[[Anonymous function at line 404]]
        --[[
        Upvalues:
            [1] = u58
        --]]
        for v89, v90 in pairs(u58.CharacterSortedMsg:GetData()) do
            local v91 = v90.BillboardGui
            if v91 then
                u58:SetBillboardGuiLOD(v91, v89)
            end
        end
    end
    function u58.CreateBubbleText(_, p92, sender) --[[Anonymous function at line 411]]
        --[[
        Upvalues:
            [1] = u10
            [2] = u9
            [3] = u11
            [4] = u5
        --]]
        local v93 = Instance.new("TextLabel")
        v93.Name = "BubbleText"
        v93.BackgroundTransparency = 1
        v93.Position = UDim2.new(0, 15, 0, 0)
        v93.Size = UDim2.new(1, -30, 1, 0)
        v93.Font = u10
        if u9 then
            v93.ClipsDescendants = true
        end
        v93.TextWrapped = true
        v93.FontSize = u11
        v93.Text = p92
        v93.Visible = false
        v93.AutoLocalize = false
        v93.TextColor3 = sender and sender:FindFirstChild("Head") and sender.Head.Color or u5.Character.Head.Color
        return v93
    end
    function u58.CreateSmallTalkBubble(_, p94, head) --[[Anonymous function at line 430]]
        --[[
        Upvalues:
            [1] = u58
        --]]
        local v95 = u58.ScalingChatBubbleWithTail[p94]:Clone()
        v95.Name = "SmallTalkBubble"
        v95.AnchorPoint = Vector2.new(0, 0.5)
        v95.Position = UDim2.new(0, 0, 0.5, 0)
        v95.Visible = false
        local v96 = u58:CreateBubbleText("...", head.Parent)
        v96.TextScaled = true
        v96.TextWrapped = false
        v96.Visible = true
        v96.Parent = v95
        return v95
    end
    function u58.UpdateChatLinesForOrigin(_, p97, p98) --[[Anonymous function at line 445]]
        --[[
        Upvalues:
            [1] = u58
        --]]
        local v99 = u58.CharacterSortedMsg:Get(p97).Fifo
        local v100 = v99:Size()
        local v101 = v99:GetData()
        if #v101 > 1 then
            for v102 = #v101 - 1, 1, -1 do
                local v103 = v101[v102].RenderBubble
                if not v103 then
                    return
                end
                if v100 - v102 + 1 > 1 then
                    local v104 = v103:FindFirstChild("ChatBubbleTail")
                    if v104 then
                        v104:Destroy()
                    end
                    local v105 = v103:FindFirstChild("BubbleText")
                    if v105 then
                        v105.TextTransparency = 0.5
                    end
                end
                v103:TweenPosition(UDim2.new(v103.Position.X.Scale, v103.Position.X.Offset, 1, p98 - v103.Size.Y.Offset - 14), Enum.EasingDirection.Out, Enum.EasingStyle.Bounce, 0.1, true)
                p98 = p98 - v103.Size.Y.Offset - 14
            end
        end
    end
    function u58.DestroyBubble(_, u106, u107) --[[Anonymous function at line 471]]
        if u106 then
            if u106:Empty() then
                return
            else
                local u108 = u106:Front().RenderBubble
                if u108 then
                    spawn(function() --[[Anonymous function at line 481]]
                        --[[
                        Upvalues:
                            [1] = u106
                            [2] = u107
                            [3] = u108
                        --]]
                        while u106:Front().RenderBubble ~= u107 do
                            wait()
                        end
                        u108 = u106:Front().RenderBubble
                        local v109 = u108:FindFirstChild("BubbleText")
                        local v110 = u108:FindFirstChild("ChatBubbleTail")
                        while u108 and u108.ImageTransparency < 1 do
                            local v111 = wait()
                            if u108 then
                                local v112 = v111 * 1.5
                                u108.ImageTransparency = u108.ImageTransparency + v112
                                if v109 then
                                    v109.TextTransparency = v109.TextTransparency + v112
                                end
                                if v110 then
                                    v110.ImageTransparency = v110.ImageTransparency + v112
                                end
                            end
                        end
                        if u108 then
                            u108:Destroy()
                            u106:PopFront()
                        end
                    end)
                else
                    u106:PopFront()
                end
            end
        else
            return
        end
    end
    function u58.CreateChatLineRender(_, p113, p114, p115, u116) --[[Anonymous function at line 509]]
        --[[
        Upvalues:
            [1] = u58
            [2] = u4
            [3] = u10
        --]]
        if p113 then
            if not u58.CharacterSortedMsg:Get(p113).BillboardGui then
                u58:CreateBillboardGuiHelper(p113, p115)
            end
            local v117 = u58.CharacterSortedMsg:Get(p113).BillboardGui
            if v117 then
                local u118 = u58.ChatBubbleWithTail[p114.BubbleColor]:Clone()
                u118.Visible = false
                local u119 = u58:CreateBubbleText(p114.Message, p113)
                u119.Parent = u118
                u118.Parent = v117.BillboardFrame
                p114.RenderBubble = u118
                local v120 = u4:GetTextSize(u119.Text, 24, u10, Vector2.new(400, 250))
                local v121 = (v120.X + 30) / 400
                local v122 = math.max(v121, 0.1)
                local v123 = v120.Y / 24
                u118.Size = UDim2.new(0, 0, 0, 0)
                u118.Position = UDim2.new(0.5, 0, 1, 0)
                local v124 = v123 * 34
                u118:TweenSizeAndPosition(UDim2.new(v122, 0, 0, v124), UDim2.new((1 - v122) / 2, 0, 1, -v124), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.1, true, function() --[[Anonymous function at line 542]]
                    --[[
                    Upvalues:
                        [1] = u119
                    --]]
                    u119.Visible = true
                end)
                u58:SetBillboardGuiLOD(v117, p114.Origin)
                u58:UpdateChatLinesForOrigin(p114.Origin, -v124)
                delay(p114.BubbleDieDelay, function() --[[Anonymous function at line 548]]
                    --[[
                    Upvalues:
                        [1] = u58
                        [2] = u116
                        [3] = u118
                    --]]
                    u58:DestroyBubble(u116, u118)
                end)
            end
        end
    end
    function u58.OnPlayerChatMessage(_, p125, p126, _) --[[Anonymous function at line 554]]
        --[[
        Upvalues:
            [1] = u5
            [2] = u58
            [3] = u1
            [4] = u28
            [5] = u12
        --]]
        if u5.Character and p125.Character and u5.Character:FindFirstChild("Head") and p125.Character:FindFirstChild("Head") then
            local v127 = u5.Character.Head.Color == p125.Character.Head.Color
            local _ = u5.Name == "Player2"
            local _ = p125.Name == "Player2"
            if v127 or AHSettings.ViewEnemyBubbleChats then
                if u58:BubbleChatEnabled() then
                    local v128 = u1.LocalPlayer
                    local v129
                    if v128 == nil then
                        v129 = false
                    else
                        v129 = p125 ~= v128
                    end
                    local v130 = u28(u58:SanitizeChatLine(p126), u12.WHITE, not v129)
                    if p125 then
                        v130.User = p125.Name
                        v130.Origin = p125.Character
                    end
                    if p125 and v130.Origin then
                        local v131 = u58.CharacterSortedMsg:Get(v130.Origin).Fifo
                        v131:PushBack(v130)
                        u58:CreateChatLineRender(p125.Character, v130, true, v131)
                    end
                end
            else
                return
            end
        else
            return
        end
    end
    function u58.OnGameChatMessage(_, p132, p133, p134) --[[Anonymous function at line 585]]
        --[[
        Upvalues:
            [1] = u1
            [2] = u12
            [3] = u58
            [4] = u28
        --]]
        local v135 = u1.LocalPlayer
        local v136
        if v135 == nil then
            v136 = false
        else
            v136 = v135.Character ~= p132
        end
        local v137 = u12.WHITE
        if p134 == Enum.ChatColor.Blue then
            v137 = u12.BLUE
        elseif p134 == Enum.ChatColor.Green then
            v137 = u12.GREEN
        elseif p134 == Enum.ChatColor.Red then
            v137 = u12.RED
        end
        local v138 = u28(u58:SanitizeChatLine(p133), v137, not v136)
        v138.Origin = p132
        u58.CharacterSortedMsg:Get(v138.Origin).Fifo:PushBack(v138)
        u58:CreateChatLineRender(p132, v138, false, u58.CharacterSortedMsg:Get(v138.Origin).Fifo)
    end
    function u58.BubbleChatEnabled(_) --[[Anonymous function at line 602]]
        --[[
        Upvalues:
            [1] = u3
            [2] = u1
        --]]
        local v139 = u3:FindFirstChild("ClientChatModules")
        local v140 = v139 and v139:FindFirstChild("ChatSettings")
        if v140 then
            -- local v141 = require(v140)
            -- if v141.BubbleChatEnabled ~= nil then
            --     return v141.BubbleChatEnabled
            -- end
            return true
        end
        return u1.BubbleChat
    end
    function u58.ShowOwnFilteredMessage(_) --[[Anonymous function at line 616]]
        --[[
        Upvalues:
            [1] = u3
        --]]
        local v142 = u3:FindFirstChild("ClientChatModules")
        local v143 = v142 and v142:FindFirstChild("ChatSettings")
        if v143 then
            -- return require(v143).ShowUserOwnFilteredMessage
        -- else
            return false
        end
    end
    function findPlayer(p144)
        --[[
        Upvalues:
            [1] = u1
        --]]
        for _, v145 in pairs(u1:GetPlayers()) do
            if v145.Name == p144 then
                return v145
            end
        end
    end
    u3.Chatted:connect(function(p146, p147, p148) --[[Anonymous function at line 636]]
        --[[
        Upvalues:
            [1] = u58
        --]]
        u58:OnGameChatMessage(p146, p147, p148)
    end)
    local u149
    if game.Workspace.CurrentCamera then
        u149 = game.Workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):connect(function(_) --[[Anonymous function at line 640]]
            --[[
            Upvalues:
                [1] = u58
            --]]
            u58:CameraCFrameChanged()
        end)
    else
        u149 = nil
    end
    game.Workspace.Changed:connect(function(p150) --[[Anonymous function at line 643]]
        --[[
        Upvalues:
            [1] = u149
            [2] = u58
        --]]
        if p150 == "CurrentCamera" then
            if u149 then
                u149:disconnect()
            end
            if game.Workspace.CurrentCamera then
                u149 = game.Workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):connect(function(_) --[[Anonymous function at line 647]]
                    --[[
                    Upvalues:
                        [1] = u58
                    --]]
                    u58:CameraCFrameChanged()
                end)
            end
        end
    end)
    local u151 = nil
    function getAllowedMessageTypes()
        --[[
        Upvalues:
            [1] = u151
            [2] = u3
        --]]
        return { "Message", "Whisper" }
        -- if u151 then
        --     return u151
        -- end
        -- local v152 = u3:FindFirstChild("ClientChatModules")
        -- if not v152 then
        --     return { "Message", "Whisper" }
        -- end
        -- local v153 = v152:FindFirstChild("ChatSettings")
        -- if v153 then
        --     local v154 = require(v153)
        --     if v154.BubbleChatMessageTypes then
        --         u151 = v154.BubbleChatMessageTypes
        --         return u151
        --     end
        -- end
        -- local v155 = v152:FindFirstChild("ChatConstants")
        -- if v155 then
        --     local v156 = require(v155)
        --     u151 = { v156.MessageTypeDefault, v156.MessageTypeWhisper }
        -- end
        -- return u151
    end
    function checkAllowedMessageType(p157)
        local v158 = getAllowedMessageTypes()
        for v159 = 1, #v158 do
            if v158[v159] == p157.MessageType then
                return true
            end
        end
        return false
    end
    local v160 = v2:WaitForChild("DefaultChatSystemChatEvents")
    local v161 = v160:WaitForChild("OnMessageDoneFiltering")
    v160:WaitForChild("OnNewMessage").OnClientEvent:connect(function(p162, _) --[[Anonymous function at line 693]]
        --[[
        Upvalues:
            [1] = u5
            [2] = u58
        --]]
        if checkAllowedMessageType(p162) then
            local v163 = findPlayer(p162.FromSpeaker)
            if v163 then
                if p162.IsFiltered and p162.FromSpeaker ~= u5.Name or p162.FromSpeaker == u5.Name and not u58:ShowOwnFilteredMessage() then
                    u58:OnPlayerChatMessage(v163, p162.Message, nil)
                end
            else
                return
            end
        else
            return
        end
    end)
    v161.OnClientEvent:connect(function(p164, _) --[[Anonymous function at line 712]]
        --[[
        Upvalues:
            [1] = u5
            [2] = u58
        --]]
        if checkAllowedMessageType(p164) then
            local v165 = findPlayer(p164.FromSpeaker)
            if v165 then
                if p164.FromSpeaker ~= u5.Name or u58:ShowOwnFilteredMessage() then
                    u58:OnPlayerChatMessage(v165, p164.Message, nil)
                end
            else
                return
            end
        else
            return
        end
    end)
end)

--// UI LIBRARY
local UIConfig = {
    WindowName = "AntHaxx V6.15",
    Color = Color3.fromRGB(200, 0, 0),
    Keybind = AHUI.UIKeybind
}

AHUI.UILibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/TestAccount69420xd/7632755652/refs/heads/main/UILib"))()
-- AHUI.UILibrary = loadstring(game:HttpGet("https://pastebin.com/raw/u7DMePfp"))()
AHUI.Window = AHUI.UILibrary:CreateWindow(UIConfig, CoreGui)

--// TABS
AHUI.HomeTab = AHUI.Window:CreateTab("Home")
AHUI.PlayerTab = AHUI.Window:CreateTab("Player")
AHUI.ColonyTab = AHUI.Window:CreateTab("Colonies")
AHUI.FarmTab = AHUI.Window:CreateTab("Farming")
AHUI.CombatTab = AHUI.Window:CreateTab("Combat")
AHUI.VisualTab = AHUI.Window:CreateTab("Visuals")
AHUI.SettingsTab = AHUI.Window:CreateTab("Settings")

--// SECTIONS
AHUI.HomeTab_Info = AHUI.HomeTab:CreateSection("AntHaxx Info")
AHUI.HomeTab_LoadedScripts = AHUI.HomeTab:CreateSection("AutoLoaded Scripts")
AHUI.HomeTab_ServerInfo = AHUI.HomeTab:CreateSection("Server Information")

AHUI.PlayerTab_Ant = AHUI.PlayerTab:CreateSection("Ant Mods")
AHUI.PlayerTab_Larva = AHUI.PlayerTab:CreateSection("Larva Mods")

AHUI.ColonyTab_CarpAnts = AHUI.ColonyTab:CreateSection("Carpenter Ants")
AHUI.ColonyTab_FireAnts = AHUI.ColonyTab:CreateSection("Fire Ants")
AHUI.ColonyTab_YCAnts = AHUI.ColonyTab:CreateSection("Yellow Crazy Ants")
AHUI.ColonyTab_Special = AHUI.ColonyTab:CreateSection("Special")

AHUI.FarmTab_PlayerFarm = AHUI.FarmTab:CreateSection("Player Autofarm")
AHUI.FarmTab_BeetleLarvaeFarm = AHUI.FarmTab:CreateSection("Beetle Larvae Autofarm")
AHUI.FarmTab_Warning = AHUI.FarmTab:CreateSection("⚠️ WARNING ⚠️")

AHUI.CombatTab_Attack = AHUI.CombatTab:CreateSection("Attack")

AHUI.VisualTab_ESP = AHUI.VisualTab:CreateSection("ESP")
AHUI.VisualTab_ClientMods = AHUI.VisualTab:CreateSection("ClientSided Mods")
AHUI.VisualTab_ClientOptiMods = AHUI.VisualTab:CreateSection("ClientSided Optimization Mods")

AHUI.SettingsTab_UI = AHUI.SettingsTab:CreateSection("UI Settings")
AHUI.SettingsTab_Other = AHUI.SettingsTab:CreateSection("Other Settings")
AHUI.SettingsTab_KillAura = AHUI.SettingsTab:CreateSection("KillAura Settings")
AHUI.SettingsTab_FreeCam = AHUI.SettingsTab:CreateSection("FreeCam Settings")
AHUI.SettingsTab_Fly = AHUI.SettingsTab:CreateSection("Fly Settings")

--// HOME TAB
AHUI.HomeTab_Info:CreateLabel("Game\n"..MarketplaceService:GetProductInfo(game.PlaceId).Name.."\n")
AHUI.HomeTab_Info:CreateLabel("Place Version\n"..game.PlaceVersion.."\n")
AHUI.HomeTab_Info:CreateLabel("Script Version\n6.15\n")
AHUI.HomeTab_Info:CreateLabel("Discord Server\ndiscord.gg/anfCx638Fh")

AHUI.HomeTab_LoadedScripts:CreateLabel("Anti AFK")
AHUI.HomeTab_LoadedScripts:CreateLabel("Anti Camera Glitch")
AHUI.HomeTab_LoadedScripts:CreateLabel("Duplicate UI Fix")
AHUI.HomeTab_LoadedScripts:CreateLabel("Hold F To Dig")
AHUI.HomeTab_LoadedScripts:CreateLabel("H Force Place Dirt")
AHUI.HomeTab_LoadedScripts:CreateLabel("No Spider Spawn Cooldown")

AHUI.Players = AHUI.HomeTab_ServerInfo:CreateLabel("Players: ?")
AHUI.MenuPlayers = AHUI.HomeTab_ServerInfo:CreateLabel("Menu Players: ?")
AHUI.SpawnedPlayers = AHUI.HomeTab_ServerInfo:CreateLabel("Spawned Players: ?")

--// PLAYER TAB
AHUI.PlayerTab_Ant:CreateButton("⚠️ Place Dirt On Self", function()
    if LHRP and LC:IsDescendantOf(workspace.Ant) and LC.Parent and LC.Parent.Name ~= "Larvae" then
        ReplicatedStorage.Remotes.Dig:FireServer(LHRP.Position, "Fill")
    end 
end):AddToolTip("⚠️ If it does not work you need to grab dirt first.")

AHUI.PlayerTab_Ant:CreateToggle("⚠️ Infinite Hunger + Thirst", AHSettings.InfHungerThirst.Enabled, function(val)
    AHSettings.InfHungerThirst.Enabled = val
end):AddToolTip("⚠️ Beetle larva heads/torsos need to be present for this to work.\n⚠️ Does not work as BroodMother.")

AHUI.PlayerTab_Ant:CreateToggle("Auto Eat", AHSettings.AutoEat, function(val)
    AHSettings.AutoEat = val
end)

AHUI.PlayerTab_Ant:CreateToggle("Auto Drink", AHSettings.AutoDrink, function(val)
    AHSettings.AutoDrink = val
end)

AHUI.PlayerTab_Ant:CreateToggle("Water Noclip", AHSettings.WaterNoclip, function(val)
    AHSettings.WaterNoclip = val
end)

if game.PlaceVersion == 1512 then
    AHUI.PlayerTab_Ant:CreateToggle("Noclip", AHSettings.Noclip, function(val)
        AHSettings.Noclip = val
    end)

    AHUI.PlayerTab_Ant:CreateToggle("C + Click TP", AHSettings.CClickTP, function(val)
        AHSettings.CClickTP = val
    end)
end

AHUI.PlayerTab_Ant:CreateToggle("⚠️ Infinite Jump", AHSettings.InfJump, function(val)
    AHSettings.InfJump = val
end):AddToolTip("⚠️ Enable Jump As Queen first if you are queen")

AHUI.PlayerTab_Ant:CreateToggle("Fly Jump", AHSettings.FlyJump, function(val)
    AHSettings.FlyJump = val
end)

AHUI.PlayerTab_Ant:CreateToggle("Jump As Queen", AHSettings.JumpAsQueen, function(val)
    AHSettings.JumpAsQueen = val
end)

AHUI.PlayerTab_Ant:CreateToggle("No Wing Collision", AHSettings.NoWingCollision, function(val)
    AHSettings.NoWingCollision = val
end)

AHUI.PlayerTab_Ant:CreateToggle("Better Beetle Larva Collision", AHSettings.BetterBeetleLarvaCollision, function(val)
    AHSettings.BetterBeetleLarvaCollision = val
end)

AHUI.PlayerTab_Ant:CreateToggle("Jesus", AHSettings.Jesus.Enabled, function(val)
    AHSettings.Jesus.Enabled = val
end)

AHUI.PlayerTab_Ant:CreateToggle("⚠️ Twerk", AHSettings.Twerk, function(val)
    AHSettings.Twerk = val
end):AddToolTip("⚠️ Does not work as some creatures.")

AHUI.PlayerTab_Ant:CreateToggle("⚠️ Auto Troph", AHSettings.AutoTroph, function(val)
    AHSettings.AutoTroph = val
end):AddToolTip("⚠️ Auto trophs when you are near ant larvae.")

AHUI.Fly = AHUI.PlayerTab_Ant:CreateToggle("⚙️ Fly", AHSettings.Fly.Enabled, function(val)
    if AHSettings.Fly.Enabled and not val and LHUM then
        LHUM:ChangeState(Enum.HumanoidStateType.Freefall)
    end

    AHSettings.Fly.Enabled = val
    AHSG_Toggle(Converted["_V"])
end) AHUI.Fly:CreateKeybind(tostring("V"):gsub("Enum.KeyCode.", ""), function(key) end)

AHUI.PlayerTab_Ant:CreateSlider("Speed Changer", 0, 90, AHSettings.SpeedChanger, true, function(val)
    AHSettings.SpeedChanger = val
end)

AHUI.PlayerTab_Ant:CreateSlider("Alate Fly Speed Adder", 0, 40, AHSettings.AlateFlySpeedAdder, true, function(val)
    AHSettings.AlateFlySpeedAdder = val
end)

AHUI.PlayerTab_Ant:CreateTextBox("Heavy Bite Charge Time", "Type \"re\" to reset to default", false, function(val)
    if LHUM and LC:FindFirstChild("Configuration") then
        if val == "re" then
            if LC:FindFirstAncestorWhichIsA("Folder").Name == "Carpenter Ant" then
                LC.Configuration.attackCooldown.Value = 2
            else
                LC.Configuration.attackCooldown.Value = 1
            end
        else
            if tonumber(val) then
                LC.Configuration.attackCooldown.Value = val
            end
        end
    end
end)

AHUI.PlayerTab_Larva:CreateToggle("Instantly Eat Trophs", AHSettings.InstantEatTroph, function(val)
    AHSettings.InstantEatTroph = val
end)

AHUI.PlayerTab_Larva:CreateToggle("Auto Eat Trophs", AHSettings.AutoEatTroph, function(val)
    if fireproximityprompt then
        AHSettings.AutoEatTroph = val
    end
end); AHUI.UISG.Main.Holder.TContainer["Player T"].RightSide["Larva Mods S"].Container["Auto Eat Trophs T"].Toggle.Visible = fireproximityprompt and true or false

-- AHUI.PlayerTab_Larva:CreateToggle("Stand As Larva", AHSettings.LarvaStand, function(val)
--     AHSettings.LarvaStand = val
-- end)

--// COLONY TAB
AHUI.CarpQueenAmount = AHUI.ColonyTab_CarpAnts:CreateLabel("Queens: ?")
AHUI.CarpAlateAmount = AHUI.ColonyTab_CarpAnts:CreateLabel("Alates: ?")
AHUI.CarpSMAmount = AHUI.ColonyTab_CarpAnts:CreateLabel("Super Majors: ?")
AHUI.CarpMajorAmount = AHUI.ColonyTab_CarpAnts:CreateLabel("Majors: ?")
AHUI.CarpWorkerAmount = AHUI.ColonyTab_CarpAnts:CreateLabel("Workers: ?")
AHUI.CarpLarvaeAmount = AHUI.ColonyTab_CarpAnts:CreateLabel("Larvae: ?")
AHUI.CarpEggAmount = AHUI.ColonyTab_CarpAnts:CreateLabel("Eggs: ?")
AHUI.CarpTotalPlayerAmount = AHUI.ColonyTab_CarpAnts:CreateLabel("Total: ?")
AHUI.CarpTotalNonLarvaePlayerAmount = AHUI.ColonyTab_CarpAnts:CreateLabel("Total Non-Larva: ?")

AHUI.ColonyTab_CarpAnts:CreateButton("Goto Queen 1", function()
    if #workspace.Ant["Carpenter Ant"].Queen:GetChildren() ~= 0 then
        AHSettings.GotoQueen = workspace.Ant["Carpenter Ant"].Queen:GetChildren()[1].HumanoidRootPart
    end
end)

AHUI.ColonyTab_CarpAnts:CreateButton("Goto Queen 2", function()
    if #workspace.Ant["Carpenter Ant"].Queen:GetChildren() == 2 then
        AHSettings.GotoQueen = workspace.Ant["Carpenter Ant"].Queen:GetChildren()[2].HumanoidRootPart
    end
end)

AHUI.ColonyTab_CarpAnts:CreateToggle("⚠️ Force Auto Spawn If No Queen", AHSettings.ForceAutoSpawnIfNoQueen.Carp, function(val)
    AHSettings.ForceAutoSpawnIfNoQueen.Carp = val
end):AddToolTip("⚠️ Will try to spawn as this queen no matter the circumstances\n⚠️ Only enable 1 of the Force Autospawns to avoid unintended behaviour")

AHUI.ColonyTab_CarpAnts:CreateToggle("Auto Spawn If No Queen", AHSettings.AutoSpawnIfNoQueen.Carp, function(val)
    AHSettings.AutoSpawnIfNoQueen.Carp = val
end)

AHUI.ColonyTab_CarpAnts:CreateToggle("Auto Spawn", AHSettings.AutoSpawn.Carp, function(val)
    AHSettings.AutoSpawn.Carp = val
end)

AHUI.FireQueenAmount = AHUI.ColonyTab_FireAnts:CreateLabel("Queens: ?")
AHUI.FireAlateAmount = AHUI.ColonyTab_FireAnts:CreateLabel("Alates: ?")
AHUI.FireSoldierAmount = AHUI.ColonyTab_FireAnts:CreateLabel("Soldiers: ?")
AHUI.FireWorkerAmount = AHUI.ColonyTab_FireAnts:CreateLabel("Workers: ?")
AHUI.FireLarvaeAmount = AHUI.ColonyTab_FireAnts:CreateLabel("Larvae: ?")
AHUI.FireEggAmount = AHUI.ColonyTab_FireAnts:CreateLabel("Eggs: ?")
AHUI.FireTotalPlayerAmount = AHUI.ColonyTab_FireAnts:CreateLabel("Total: ?")
AHUI.FireTotalNonLarvaePlayerAmount = AHUI.ColonyTab_FireAnts:CreateLabel("Total Non-Larva: ?")

AHUI.ColonyTab_FireAnts:CreateButton("Goto Queen 1", function()
    if #workspace.Ant["Fire Ant"].Queen:GetChildren() ~= 0 then
        AHSettings.GotoQueen = workspace.Ant["Fire Ant"].Queen:GetChildren()[1].HumanoidRootPart
    end
end)

AHUI.ColonyTab_FireAnts:CreateButton("Goto Queen 2", function()
    if #workspace.Ant["Fire Ant"].Queen:GetChildren() == 2 then
        AHSettings.GotoQueen = workspace.Ant["Fire Ant"].Queen:GetChildren()[2].HumanoidRootPart
    end
end)

AHUI.ColonyTab_FireAnts:CreateToggle("⚠️ Force Auto Spawn If No Queen", AHSettings.ForceAutoSpawnIfNoQueen.Fire, function(val)
    AHSettings.ForceAutoSpawnIfNoQueen.Fire = val
end):AddToolTip("⚠️ Will try to spawn as this queen no matter the circumstances\n⚠️ Only enable 1 of the Force Autospawns to avoid unintended behaviour")

AHUI.ColonyTab_FireAnts:CreateToggle("Auto Spawn If No Queen", AHSettings.AutoSpawnIfNoQueen.Fire, function(val)
    AHSettings.AutoSpawnIfNoQueen.Fire = val
end)

AHUI.ColonyTab_FireAnts:CreateToggle("Auto Spawn", AHSettings.AutoSpawn.Fire, function(val)
    AHSettings.AutoSpawn.Fire = val
end)

AHUI.YCQueenAmount = AHUI.ColonyTab_YCAnts:CreateLabel("Queens: ?")
AHUI.YCAlateAmount = AHUI.ColonyTab_YCAnts:CreateLabel("Alates: ?")
AHUI.YCSoldierAmount = AHUI.ColonyTab_YCAnts:CreateLabel("Soldiers: ?")
AHUI.YCWorkerAmount = AHUI.ColonyTab_YCAnts:CreateLabel("Workers: ?")
AHUI.YCLarvaeAmount = AHUI.ColonyTab_YCAnts:CreateLabel("Larvae: ?")
AHUI.YCEggAmount = AHUI.ColonyTab_YCAnts:CreateLabel("Eggs: ?")
AHUI.YCTotalPlayerAmount = AHUI.ColonyTab_YCAnts:CreateLabel("Total: ?")
AHUI.YCTotalNonLarvaePlayerAmount = AHUI.ColonyTab_YCAnts:CreateLabel("Total Non-Larva: ?")

AHUI.ColonyTab_YCAnts:CreateButton("Goto Queen 1", function()
    if #workspace.Ant["Yellow Crazy Ant"].Queen:GetChildren() ~= 0 then
        AHSettings.GotoQueen = workspace.Ant["Yellow Crazy Ant"].Queen:GetChildren()[1].HumanoidRootPart
    end
end)

AHUI.ColonyTab_YCAnts:CreateButton("Goto Queen 2", function()
    if #workspace.Ant["Yellow Crazy Ant"].Queen:GetChildren() == 2 then
        AHSettings.GotoQueen = workspace.Ant["Yellow Crazy Ant"].Queen:GetChildren()[2].HumanoidRootPart
    end
end)

AHUI.ColonyTab_YCAnts:CreateToggle("⚠️ Force Auto Spawn If No Queen", AHSettings.ForceAutoSpawnIfNoQueen.YCA, function(val)
    AHSettings.ForceAutoSpawnIfNoQueen.YCA = val
end):AddToolTip("⚠️ Will try to spawn as this queen no matter the circumstances\n⚠️ Only enable 1 of the Force Autospawns to avoid unintended behaviour")

AHUI.ColonyTab_YCAnts:CreateToggle("Auto Spawn If No Queen", AHSettings.AutoSpawnIfNoQueen.YCA, function(val)
    AHSettings.AutoSpawnIfNoQueen.YCA = val
end)

AHUI.ColonyTab_YCAnts:CreateToggle("Auto Spawn", AHSettings.AutoSpawn.YCA, function(val)
    AHSettings.AutoSpawn.YCA = val
end)

AHUI.BroodMotherAmount = AHUI.ColonyTab_Special:CreateLabel("BroodMothers: ?")
AHUI.SpiderAmount = AHUI.ColonyTab_Special:CreateLabel("Spiders: ?")
AHUI.SpiderlingAmount = AHUI.ColonyTab_Special:CreateLabel("Spiderlings: ?")
AHUI.AIBeetleLarvaeAmount = AHUI.ColonyTab_Special:CreateLabel("AI Beetle Larvae: ?")
AHUI.PlayerBeetleLarvaeAmount = AHUI.ColonyTab_Special:CreateLabel("Player Beetle Larvae: ?")

-- AHUI.ColonyTab_All:CreateToggle("Burry Nearby Larvae", AHSettings.BurryAura, function(val)
--     AHSettings.BurryAura = val
-- end):AddToolTip("Auto digs below ant larvae until they fall through the void.")

--// FARM TAB
AHUI.FarmTab_PlayerFarm:CreateToggle("Enabled", AHSettings.Autofarm.FarmPlayers, function(val)
	AHSettings.Autofarm.FarmPlayers = val

    if not val and LHRP and not AHSettings.Autofarm.FarmBeetleLarvae and not AHVars.IsLarva then
        AHVars.TPTargetPos = Vector3.new(LHRP.Position.X, 100, LHRP.Position.Z)
    end
end)

AHUI.FarmTab_PlayerFarm:CreateToggle("Ignore Carpenter Ants", AHSettings.Autofarm.IgnoreCarp, function(val)
	AHSettings.Autofarm.IgnoreCarp = val
end)

AHUI.FarmTab_PlayerFarm:CreateToggle("Ignore Fire Ants", AHSettings.Autofarm.IgnoreFire, function(val)
	AHSettings.Autofarm.IgnoreFire = val
end)

AHUI.FarmTab_PlayerFarm:CreateToggle("Ignore Yellow Crazy Ants", AHSettings.Autofarm.IgnoreYCA, function(val)
	AHSettings.Autofarm.IgnoreYCA = val
end)

AHUI.FarmTab_PlayerFarm:CreateToggle("Ignore Player Beetle Larvae", AHSettings.Autofarm.IgnorePlayerBeetleLarvae, function(val)
	AHSettings.Autofarm.IgnorePlayerBeetleLarvae = val
end)

AHUI.FarmTab_PlayerFarm:CreateToggle("Ignore Spiderlings", AHSettings.Autofarm.IgnoreSpiderlings, function(val)
	AHSettings.Autofarm.IgnoreSpiderlings = val
end)

AHUI.FarmTab_PlayerFarm:CreateToggle("Ignore Spiders", AHSettings.Autofarm.IgnoreSpiders, function(val)
	AHSettings.Autofarm.IgnoreSpiders = val
end)

AHUI.FarmTab_PlayerFarm:CreateToggle("Ignore BroodMothers", AHSettings.Autofarm.IgnoreBroodMothers, function(val)
	AHSettings.Autofarm.IgnoreBroodMothers = val
end)

AHUI.FarmTab_PlayerFarm:CreateToggle("Ignore Queens", AHSettings.Autofarm.IgnoreQueens, function(val)
	AHSettings.Autofarm.IgnoreQueens = val
end)

AHUI.FarmTab_PlayerFarm:CreateToggle("Ignore Regular Ants", AHSettings.Autofarm.IgnoreAnts, function(val)
	AHSettings.Autofarm.IgnoreAnts = val
end)

AHUI.FarmTab_PlayerFarm:CreateToggle("Ignore Ant Larvae", AHSettings.Autofarm.IgnoreAntLarvae, function(val)
	AHSettings.Autofarm.IgnoreAntLarvae = val
end)

AHUI.FarmTab_BeetleLarvaeFarm:CreateToggle("Enabled", AHSettings.Autofarm.FarmBeetleLarvae, function(val)
	AHSettings.Autofarm.FarmBeetleLarvae = val

    if not val and LHRP and not AHSettings.Autofarm.FarmPlayers and not AHVars.IsLarva then
        AHVars.TPTargetPos = Vector3.new(LHRP.Position.X, 100, LHRP.Position.Z)
    end
end)

AHUI.FarmTab_Warning:CreateLabel("Killing other characters does not give\nprotein anymore, only use this\nto kill everyone and cause destruction.")

--// COMBAT TAB
AHUI.KillAura = AHUI.CombatTab_Attack:CreateToggle("⚙️ KillAura", AHSettings.KillAura.Enabled, function(val)
    AHSettings.KillAura.Enabled = val
    AHSG_Toggle(Converted["_X"])
end) AHUI.KillAura:CreateKeybind(tostring("X"):gsub("Enum.KeyCode.", ""), function(key) UIConfig.Keybind = Enum.KeyCode[key] end)

AHUI.CombatTab_Attack:CreateToggle("StareAura", AHSettings.StareAura, function(val)
    AHSettings.StareAura = val
end)

AHUI.CombatTab_Attack:CreateToggle("Always Heavy Bite", AHSettings.AlwaysHeavyBite, function(val)
    if getrawmetatable and setreadonly and getnamecallmethod and newcclosure then
        AHSettings.AlwaysHeavyBite = val
    end
end); AHUI.UISG.Main.Holder.TContainer["Combat T"].LeftSide["Attack S"].Container["Always Heavy Bite T"].Toggle.Visible = (getrawmetatable and setreadonly and getnamecallmethod and newcclosure) and true or false

AHUI.CombatTab_Attack:CreateSlider("Bite Hitbox Expander", 0, 50, AHSettings.HitboxExpander, true, function(val)
    AHSettings.HitboxExpander = val
end)

--// VISUAL TAB
AHUI.VisualTab_ESP:CreateToggle("Carpenter Ant ESP", AHSettings.ESP.Carp, function(val)
    AHSettings.ESP.Carp = val
    if AntHaxxLoaded == 3 then DescendantAdded() end
end)

AHUI.VisualTab_ESP:CreateToggle("Fire Ant ESP", AHSettings.ESP.Fire, function(val)
    AHSettings.ESP.Fire = val
    if AntHaxxLoaded == 3 then DescendantAdded() end
end)

AHUI.VisualTab_ESP:CreateToggle("Yellow Crazy Ant ESP", AHSettings.ESP.YCA, function(val)
    AHSettings.ESP.YCA = val
    if AntHaxxLoaded == 3 then DescendantAdded() end
end)

AHUI.VisualTab_ESP:CreateToggle("Spider ESP", AHSettings.ESP.Spider, function(val)
    AHSettings.ESP.Spider = val
    if AntHaxxLoaded == 3 then DescendantAdded() end
end)

AHUI.VisualTab_ESP:CreateToggle("AI Beetle Larvae ESP", AHSettings.ESP.AIBeetleLarvae, function(val)
    AHSettings.ESP.AIBeetleLarvae = val
    if AntHaxxLoaded == 3 then DescendantAdded() end
end)

AHUI.VisualTab_ESP:CreateToggle("Player Beetle Larvae ESP", AHSettings.ESP.PlayerBeetleLarvae, function(val)
    AHSettings.ESP.PlayerBeetleLarvae = val
    if AntHaxxLoaded == 3 then DescendantAdded() end
end)

AHUI.VisualTab_ESP:CreateToggle("ESP Hide Names", AHSettings.ESP.HideNames, function(val)
    AHSettings.ESP.HideNames = val

    for i, v in AHESPData:GetChildren() do
        if v:IsA("BillboardGui") then
            v.Enabled = not AHSettings.ESP.HideNames
        end
    end
end)

AHUI.VisualTab_ESP:CreateSlider("ESP Transparency", 0, 1, AHSettings.ESP.Transparency, false, function(val)
    AHSettings.ESP.Transparency = val

    for i, v in AHESPData:GetChildren() do
        if v:IsA("BoxHandleAdornment") then
            v.Transparency = AHSettings.ESP.Transparency
        end
    end
end)

AHUI.VisualTab_ClientMods:CreateToggle("Fullbright", false, function(val)
    Lighting.GlobalShadows = not val
end)

AHUI.VisualTab_ClientMods:CreateToggle("No Sun Rays", false, function(val)
    Lighting.SunRays.Enabled = not val
end)

AHUI.VisualTab_ClientMods:CreateToggle("No Skybox", false, function(val)
    if val then
        if Lighting:FindFirstChild("Sky") then
            Lighting.Sky.Parent = ReplicatedStorage
        end
    else
        if ReplicatedStorage:FindFirstChild("Sky") then
            ReplicatedStorage.Sky.Parent = Lighting
        end
    end
end)

AHUI.VisualTab_ClientMods:CreateToggle("Global Chat", AHSettings.GlobalChat, function(val)
    AHSettings.GlobalChat = val
end)

AHUI.VisualTab_ClientMods:CreateToggle("Camera Noclip", false, function(val)
    if val then
        LP.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
    else
        LP.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Zoom
    end
end)

AHUI.VisualTab_ClientMods:CreateToggle("Infinite Camera Zoom Distance", AHSettings.InfCameraZoom, function(val)
    AHSettings.InfCameraZoom = val
end)

AHUI.VisualTab_ClientMods:CreateToggle("Hide Username", AHSettings.HideUsername, function(val)
    AHSettings.HideUsername = val
end)

AHUI.VisualTab_ClientMods:CreateToggle("View Enemy BubbleChats", AHSettings.ViewEnemyBubbleChats, function(val)
    AHSettings.ViewEnemyBubbleChats = val
end)

AHUI.VisualTab_ClientOptiMods:CreateToggle("Remove Ant Corpses", AHSettings.RemoveAntCorpses, function(val)
    AHSettings.RemoveAntCorpses = val
    if AntHaxxLoaded == 3 then DescendantAdded() end
end)

AHUI.VisualTab_ClientOptiMods:CreateToggle("Remove Ant Larvae Corpses", AHSettings.RemoveAntLarvaeCorpses, function(val)
    AHSettings.RemoveAntLarvaeCorpses = val
    if AntHaxxLoaded == 3 then DescendantAdded() end
end)

AHUI.VisualTab_ClientOptiMods:CreateToggle("Hide Highlights", AHSettings.HideHighlights, function(val)
    AHSettings.HideHighlights = val
end)

AHUI.FreeCam = AHUI.VisualTab_ClientMods:CreateToggle("⚙️ FreeCam", AHSettings.FreeCam.Enabled, function(val)
    AHSettings.FreeCam.Enabled = val
    AHSG_Toggle(Converted["_Z"])
end) AHUI.FreeCam:CreateKeybind(tostring("Z"):gsub("Enum.KeyCode.", ""), function(key) end)

--// SETTINGS TAB
AHUI.Toggle = AHUI.SettingsTab_UI:CreateToggle("UI Toggle", true, function(val)
    AHUI.Window:Toggle(val)
    AHSG_Toggle(Converted["_Toggle"])
end) AHUI.Toggle:CreateKeybind(tostring(UIConfig.Keybind):gsub("Enum.KeyCode.", ""), function(key) UIConfig.Keybind = Enum.KeyCode[key]; AHUI.UIKeybind = Enum.KeyCode[key] end)

AHUI.SettingsTab_UI:CreateDropdown("UI Position", {"Centre", "Bottom Left", "Bottom Right", "Top Left", "Top Right"}, function(opt)
    AHUI.UISG.Main.AnchorPoint = opt == "Centre" and Vector2.new(0.5, 0.5) or opt == "Bottom Left" and Vector2.new(0, 1) or opt == "Bottom Right" and Vector2.new(1, 1) or opt == "Top Left" and Vector2.new(0, 0) or opt == "Top Right" and Vector2.new(1, 0)
    AHUI.UISG.Main.Position = opt == "Centre" and UDim2.new(0.5, 0, 0.5, 0) or opt == "Bottom Left" and UDim2.new(0, 5, 1, -5) or opt == "Bottom Right" and UDim2.new(1, -5, 1, -5) or opt == "Top Left" and UDim2.new(0, 5, 0, 5) or opt == "Top Right" and UDim2.new(1, -5, 0, 5)
    AHUI.UISG.IgnoreGuiInset = not (opt == "Top Left" or opt == "Top Right")
end); AHUI.UISG.Main.Holder.TContainer["Settings T"].LeftSide["UI Settings S"].Container["UI Position D"].Container.Value.Text = "Centre"

AHUI.SettingsTab_Other:CreateToggle("Leave On Mod Join", AHSettings.LeaveOnModJoin, function(val)
    AHSettings.LeaveOnModJoin = val
    if AntHaxxLoaded == 3 then PlayerAdded() end
end)

AHUI.SettingsTab_Other:CreateToggle("Anti Void", AHSettings.AntiVoid.Enabled, function(val)
    AHSettings.AntiVoid.Enabled = val
end)

AHUI.SettingsTab_KillAura:CreateToggle("Legit Mode", AHSettings.KillAura.LegitMode, function(val)
    AHSettings.KillAura.LegitMode = val
end)

AHUI.SettingsTab_KillAura:CreateDropdown("Bite Mode", {"Always Light", "Always Heavy", "Charge Heavy"}, function(opt)
    AHSettings.KillAura.BiteMode = opt
end); AHUI.UISG.Main.Holder.TContainer["Settings T"].LeftSide["KillAura Settings S"].Container["Bite Mode D"].Container.Value.Text = AHSettings.KillAura.BiteMode

AHUI.SettingsTab_FreeCam:CreateSlider("FreeCam Speed", 50, 300, AHSettings.FreeCam.FreeCamSpeed, true, function(val)
    AHSettings.FreeCam.FreeCamSpeed = val
end)

AHUI.StraightenCharacter = AHUI.SettingsTab_Fly:CreateToggle("Straighten Character", AHSettings.Fly.StraightenCharacter, function(val)
    AHSettings.Fly.StraightenCharacter = val
end):AddToolTip("Possibly makes you look less suspicious if you get screenshotted.")

AHUI.SettingsTab_Fly:CreateToggle("Smooth Fly", AHSettings.Fly.SmoothFly, function(val)
    AHSettings.Fly.SmoothFly = val
end)


AHUI.SettingsTab_Fly:CreateSlider("Fly Speed", 10, 90, AHSettings.Fly.FlySpeed, true, function(val)
    AHSettings.Fly.FlySpeed = val
end)

AntHaxxLoaded = 3
 