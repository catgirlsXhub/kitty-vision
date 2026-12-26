-- Install this ModuleScript in the actual game's client controllers.
-- Pass the real AmbushClient relative-delta handler (before CursorSpeed).
-- The original controller still moves/scores the cursor and owns its lifecycle.
-- Throw assistance is only active during the real throw-aim phase and never
-- triggers a throw or changes the server's projectile/hit validation.
local Players=game:GetService("Players")
local Run=game:GetService("RunService")
return function(applyRingDelta)
    assert(Run:IsClient(),"UnwantedAffectionNativeClient belongs on the client")
    assert(type(applyRingDelta)=="function","Expected original ring delta callback")
    local player=Players.LocalPlayer
    local pg=player:WaitForChild("PlayerGui")
    local old=pg:FindFirstChild("KittyUANative")
    if old then old:Destroy() end
    local folder=Instance.new("Folder")
    folder.Name="KittyUANative"
    folder:SetAttribute("RingActive",false)
    folder:SetAttribute("ThrowActive",false)
    local delta=Instance.new("BindableEvent")
    delta.Name="RingDelta"
    delta.Parent=folder
    local target=Instance.new("ObjectValue")
    target.Name="ThrowTarget"
    target.Parent=folder
    local destroyed=false
    local conn=delta.Event:Connect(function(v)
        if destroyed or not folder:GetAttribute("RingActive") or typeof(v)~="Vector2" then return end
        if v.X~=v.X or v.Y~=v.Y or v.Magnitude>510 then return end
        applyRingDelta(v)
    end)
    folder.Parent=pg
    local api={}
    function api.SetRingActive(on)
        if not destroyed then folder:SetAttribute("RingActive",on==true) end
    end
    function api.SetThrowActive(on)
        if destroyed then return end
        folder:SetAttribute("ThrowActive",on==true)
        if not on then target.Value=nil end
    end
    function api.AimDirection(origin,originalDirection)
        if destroyed or not folder:GetAttribute("ThrowActive")
            or typeof(origin)~="Vector3" or typeof(originalDirection)~="Vector3" then return originalDirection end
        local part=target.Value
        local c=part and part.Parent
        if not part or not part:IsA("BasePart") or not c or not c:IsA("Model") then return originalDirection end
        local human=c and c:FindFirstChildOfClass("Humanoid")
        local other=c and Players:GetPlayerFromCharacter(c)
        if not other or other==player or not human or human.Health<=0
            or not c:IsDescendantOf(workspace) then return originalDirection end
        local direction=part.Position-origin
        if direction.Magnitude<.05 or direction.Magnitude>150 or originalDirection.Magnitude<.05
            or direction.Unit:Dot(originalDirection.Unit)<math.cos(math.rad(32)) then return originalDirection end
        local params=RaycastParams.new()
        params.FilterType=Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances={player.Character,c}
        if workspace:Raycast(origin,direction,params) then return originalDirection end
        -- Retain the magnitude convention used by the native throw controller.
        return direction.Unit*originalDirection.Magnitude
    end
    function api.Destroy()
        if destroyed then return end
        destroyed=true
        conn:Disconnect()
        target.Value=nil
        folder:Destroy()
    end
    folder.Destroying:Connect(function()
        if not destroyed then destroyed=true conn:Disconnect() target.Value=nil end
    end)
    return api
end
