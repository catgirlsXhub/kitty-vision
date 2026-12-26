-- Script beside the two UA ModuleScripts. Do not start extra sessions in public games.
if not game:GetService("RunService"):IsStudio() then return end
local storage=game:GetService("ReplicatedStorage")
if storage:FindFirstChild("KittyUADevSession") then return end
local module=script.Parent:WaitForChild("UnwantedAffectionSession",10)
if not module then
    warn("[UA] UnwantedAffectionSession ModuleScript is missing from ServerScriptService")
    return
end
require(module)
