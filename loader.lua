-- Kitty Hub X universal edition loader | startup diagnostics
-- Violence District (Orona) = script.lua; Mafia = mafia.lua; Link Start = linkstart.lua; Unwanted Affection = unwanted_affection.lua.
-- Never default to an unrelated edition.
local BASE = "https://raw.githubusercontent.com/catgirlsXhub/kitty-vision/main/"
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")

-- Populate with verified IDs from your own experiences.
local universes = {[10773025436] = "linkstart", [10780498887] = "affection"}
-- Live places shared by the Mafia lobby and match exports.
local places = {
    [72898307519806]="affection",
    [113232329524315]="mafia", [115196957164468]="mafia",
    [97987049363573]="mafia", [125500200192430]="mafia",
    [83705601973004]="mafia", [78424251347077]="mafia",
}
local files = {mafia = "mafia.lua", orona = "script.lua", linkstart = "linkstart.lua", affection = "unwanted_affection.lua"}

local function normalize(value)
    if type(value) ~= "string" then return "" end
    return value:lower():gsub("[^%w]", "")
end

local function configuredEdition(value)
    if value == "UnwantedAffection" then return "affection" end
    local name = normalize(value)
    if name == "mafia" then return "mafia" end
    if name == "orona" or name == "violencedistrict" then return "orona" end
    return nil
end

local function path(root, ...)
    for _, name in ipairs({...}) do
        if not root then return nil end
        root = root:FindFirstChild(name)
    end
    return root
end

local function childAny(root, ...)
    if not root then return nil end
    for _, name in ipairs({...}) do
        local item = root:FindFirstChild(name)
        if item then return item end
    end
    return nil
end

local placeTitle = nil
local titleLookupDone = false
local function detect()
    -- Link Start uses strict universe routing; never match a name or marker elsewhere.
    if universes[game.GameId] == "linkstart" then return "linkstart", "registered universe ID" end
    local exact = places[game.PlaceId] or universes[game.GameId]
    if exact ~= "linkstart" and files[exact] then return exact, "registered ID" end

    -- Optional developer-owned marker, available even in an empty lobby.
    local explicit = configuredEdition(ReplicatedStorage:GetAttribute("KittyHubEdition"))
    if explicit then return explicit, "experience configuration" end

    -- Lobby and round clients can replicate different role modules.
    local controllers = path(ReplicatedStorage, "client", "controllers")
    local configs = path(ReplicatedStorage, "shared", "configurations")
    local role = childAny(controllers, "roleController", "RoleController")
    local roles = childAny(configs, "roles", "Roles")
    local witch = path(role, "roles", "witch")
    local blackout = path(ReplicatedStorage, "client", "modules", "empBlackoutBus")
    local social = childAny(controllers, "chatController", "highlightsController", "nightVisionController")
    local rules = childAny(configs, "messagesConfig", "perksConfig")
    local mafia = (role and roles and (social or rules))
        or ((witch or blackout) and (social or roles or rules))
        or (roles and rules and social and childAny(controllers, "highlightsController")
            and childAny(controllers, "chatController"))

    local map = childAny(Workspace, "Map", "map")
    local resources = childAny(map, "resources", "Resources")
    local generators = childAny(map, "newGenerators", "NewGenerators", "Generators", "generators")
        or childAny(resources, "Generators", "generators")
    local pallets = childAny(map, "Pallets", "pallets")
        or childAny(resources, "Pallets", "pallets")
    local windows = childAny(resources, "Windows", "windows")
        or childAny(map, "Windows", "windows")
    local gates = childAny(map, "ESCAPEGATE", "EscapeGate", "ExitGates")
    local markers = 0
    if generators then markers = markers + 1 end
    if pallets then markers = markers + 1 end
    if windows then markers = markers + 1 end
    if gates then markers = markers + 1 end

    local player = Players.LocalPlayer
    local gui = player and player:FindFirstChild("PlayerGui")
    local nativeAction = ReplicatedStorage:FindFirstChild("OronaSkillCheckAction")
        or (gui and gui:FindFirstChild("OronaSkillCheckAction"))
    local skillGui = gui and gui:FindFirstChild("SkillCheckPromptGui")
    local orona = markers >= 2 or nativeAction ~= nil
        or (skillGui ~= nil and markers >= 1)

    if mafia and orona then return nil, "conflicting signatures" end
    if mafia then return "mafia", "Mafia modules" end
    if orona then return "orona", "Violence District signatures" end

    -- Exact known Violence District titles can identify a lobby before the map exists.
    -- Do not use broad substring matching or generic names such as Mafia.
    local title = normalize(placeTitle)
    if title == "violencedistrict" or title == "orona"
        or title == "violencedistrictinspired" or title == "violencedistrictinspiredgame" then
        return "orona", "experience title"
    end
    return nil, titleLookupDone and "waiting for game signatures" or "checking experience"
end

if not game:IsLoaded() then game.Loaded:Wait() end
task.spawn(function()
    local ok, info = pcall(function()
        return MarketplaceService:GetProductInfo(game.PlaceId, Enum.InfoType.Asset)
    end)
    if ok and type(info) == "table" then placeTitle = info.Name end
    titleLookupDone = true
end)

print(("[Kitty Hub X] Checking GameId=%s PlaceId=%s"):format(tostring(game.GameId), tostring(game.PlaceId)))
local edition, reason
local nextNotice = os.clock() + 5
local detectionDeadline = os.clock() + 30
-- Bound detection so an unsupported place does not wait forever.
repeat
    edition, reason = detect()
    if not edition then
        if os.clock() >= nextNotice then
            warn(("[Kitty Hub X] %s. GameId=%s PlaceId=%s Title=%s; still waiting.")
                :format(reason, tostring(game.GameId), tostring(game.PlaceId), tostring(placeTitle or "unknown")))
            nextNotice = os.clock() + 60
        end
        task.wait(1)
    end
until edition or os.clock() >= detectionDeadline
if not edition then
    warn(("[Kitty Hub X] Startup stopped: %s. GameId=%s PlaceId=%s Title=%s. Verify the experience configuration in Studio."):format(tostring(reason), tostring(game.GameId), tostring(game.PlaceId), tostring(placeTitle or "unknown")))
    return
end

local labels = {orona = "Violence District", mafia = "Mafia", linkstart = "Link Start", affection = "Unwanted Affection"}
local label = labels[edition]
print(("[Kitty Hub X] Detected %s edition (%s)."):format(label, reason))

if edition == "mafia" then
    local deadline = os.clock() + 30
    while not Players.LocalPlayer and os.clock() < deadline do task.wait(.1) end
    if not Players.LocalPlayer then warn("[Kitty Hub X] Mafia needs a local player.") return end
end

local source, lastError
for attempt = 1, 3 do
    local ok, result = pcall(function()
        return game:HttpGet(BASE .. files[edition] .. "?kv=" .. tostring(os.time()) .. "-" .. tostring(attempt))
    end)
    if ok and type(result) == "string" and result:match("%S") then
        source = result
        break
    end
    lastError = result
    if attempt < 3 then task.wait(attempt) end
end
if not source then
    warn("[Kitty Hub X] Could not fetch " .. label .. ": " .. tostring(lastError))
    return
end

if type(loadstring) ~= "function" then
    warn("[Kitty Hub X] Compilation unavailable in this environment. Use an authorized Studio integration.")
    return
end
local compiled, chunk, err = pcall(loadstring, source)
if not compiled or type(chunk) ~= "function" then
    warn("[Kitty Hub X] Could not compile " .. label .. ": " .. tostring(err or chunk))
    return
end

local ran, runtimeError = xpcall(chunk, function(message)
    return debug.traceback(tostring(message), 2)
end)
if not ran then
    warn("[Kitty Hub X] " .. label .. " failed: " .. tostring(runtimeError))
else
    print("[Kitty Hub X] " .. label .. " edition initialized.")
end
