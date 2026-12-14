-- Native dagger integration for the owned Violence District place, including published servers.
-- Install this module in the game's original ParryClient; no Studio-only gate.
-- Create a ModuleScript named StudioParryBridge next to ParryClient in
-- ReplicatedStorage.Modules.Items.ParryingDagger.
-- In ParryClient.new, immediately after the existing controller's _bindSignals()
-- call, add: require(script.Parent.StudioParryBridge)(v4)
-- (Use your original constructor's controller variable if it is not named v4.)
-- Do not replace the exported ParryClient with decompiled code.
-- This module uses only the original controller's CanUse and Parry methods.
return function(controller)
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
        -- The native Parry method sends its request before yielding for the
        -- animation. Don't hold the BindableFunction open for that animation.
        local failed=nil
        local started=false
        task.spawn(function()
            local ok,err=pcall(function()
                if not controller:CanUse() then return end
                started=true
                controller:Parry()
            end)
            if not ok then failed=tostring(err);warn("[StudioParryBridge]",err) end
            scheduled=false
        end)
        if failed then return false,failed end
        if not started then return false,"native action did not start" end
        return true,"native action started; server result pending"
    end
    request.Parent=tool
end
