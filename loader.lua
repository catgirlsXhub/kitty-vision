-- Kitty Vision universal edition loader
-- Existing Orona script.lua is unchanged; Mafia is stored in mafia.lua.
-- Unknown/ambiguous experiences are deliberately not loaded.
local BASE = "https://raw.githubusercontent.com/catgirlsXhub/kitty-vision/main/"
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

-- Optional exact universe ID routing. Add verified numeric game.GameId values here
-- to support instant detection in lobbies with no active map.
local universes = {
    -- [123456789] = "mafia",
    -- [987654321] = "orona",
}
local files = {mafia = "mafia.lua", orona = "script.lua"}

local function path(root, ...)
    for _, name in ipairs({...}) do
        if not root then return nil end
        root = root:FindFirstChild(name)
    end
    return root
end

local function detect()
    local exact = universes[game.GameId]
    if exact and files[exact] then return exact end

    local mafia = path(ReplicatedStorage, "client", "controllers", "roleController", "roles", "witch")
        and path(ReplicatedStorage, "client", "controllers", "chatController")
        and path(ReplicatedStorage, "shared", "configurations", "roles")
        and path(ReplicatedStorage, "shared", "configurations", "messagesConfig")

    local map = Workspace:FindFirstChild("Map")
    local generators = path(map, "newGenerators") or path(map, "resources", "Generators")
    local pallets = path(map, "Pallets") or path(map, "resources", "Pallets")
    local windows = path(map, "resources", "Windows")
    local gates = path(map, "ESCAPEGATE")
    local markers = 0
    if generators then markers += 1 end
    if pallets then markers += 1 end
    if windows then markers += 1 end
    if gates then markers += 1 end
    local orona = markers >= 2

    if mafia and not orona then return "mafia" end
    if orona and not mafia then return "orona" end
    return nil
end

if not game:IsLoaded() then game.Loaded:Wait() end
local edition
local deadline = os.clock() + 10
repeat
    edition = detect()
    if not edition then task.wait(0.25) end
until edition or os.clock() >= deadline

if not edition then
    warn(("[Kitty Vision] Unsupported or not-yet-identifiable experience. GameId=%s PlaceId=%s. No edition loaded."):format(tostring(game.GameId), tostring(game.PlaceId)))
    return
end

local ok, source = pcall(function()
    local url = BASE .. files[edition]
    -- Mafia only: avoid stale cached source when a new release is available.
    if edition == "mafia" then
        url = url .. "?kv=" .. tostring(os.time())
    end
    return game:HttpGet(url)
end)
if not ok or type(source) ~= "string" or source == "" then
    warn("[Kitty Vision] Could not fetch " .. edition .. ": " .. tostring(source))
    return
end
local chunk, err = loadstring(source)
if not chunk then
    warn("[Kitty Vision] Could not compile " .. edition .. ": " .. tostring(err))
    return
end
print("[Kitty Vision] Detected " .. edition .. " edition.")
local ran, runtimeError = pcall(chunk)
if not ran then
    warn("[Kitty Vision] " .. edition .. " failed: " .. tostring(runtimeError))
end
