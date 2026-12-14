-- Studio-only native dagger integration for the owned Violence District place.
-- Create a ModuleScript named StudioParryBridge next to ParryClient in
-- ReplicatedStorage.Modules.Items.ParryingDagger.
-- In ParryClient.new, immediately after the existing controller's _bindSignals()
-- call, add: require(script.Parent.StudioParryBridge)(v4)
-- (Use your original constructor's controller variable if it is not named v4.)
-- Do not replace the exported ParryClient with decompiled code.
-- This module uses only the original controller's CanUse and Parry methods.
return function(controller)
    local RunService=game:GetService("RunService")
    if not RunService:IsStudio() then return end
    local tool=controller.tool
    if not tool then return end
    local old=tool:FindFirstChild("OronaAutoParryRequest")
    if old then old:Destroy() end
    local request=Instance.new("BindableFunction")
    request.Name="OronaAutoParryRequest"
    local scheduled=false
    request.OnInvoke=function()
        if scheduled then return false,"already scheduled" end
        if not controller:CanUse() then return false,"native CanUse returned false" end
        scheduled=true
        -- Invoke the native method now rather than reporting a queued attempt.
        -- This acknowledges dispatch, not a successful server-validated parry.
        local ok,accepted=pcall(function()
            if not controller:CanUse() then return false end
            return controller:Parry()
        end)
        scheduled=false
        if not ok then
            warn("[StudioParryBridge]",accepted)
            return false,tostring(accepted)
        end
        if accepted==false then return false,"native parry rejected" end
        return true
    end
    request.Parent=tool
end
