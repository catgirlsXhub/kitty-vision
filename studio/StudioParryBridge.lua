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
        task.defer(function()
            local ok,err=pcall(function()
                if controller:CanUse() then controller:Parry() end
            end)
            scheduled=false
            if not ok then warn("[StudioParryBridge]",err) end
        end)
        return true
    end
    request.Parent=tool
end
