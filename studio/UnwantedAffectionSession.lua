-- ModuleScript beside UnwantedAffectionDevServer in ServerScriptService.
-- Every server controller must require this same instance. Roblox caches its result.
local create=require(script.Parent:WaitForChild("UnwantedAffectionDevServer"))
return create() -- Studio only. Hooks remain disabled until a controller binds them.
