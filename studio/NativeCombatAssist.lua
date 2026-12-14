-- Game-native combat assist integration for the owned place.
-- Install as a ModuleScript in your own game and require on the client when
-- the survivor's original movement/combat controllers are initialized.
-- No synthetic input, guessed animation IDs or changes to server hit rules.
--
-- local assist = require(path.NativeCombatAssist)(character, setAssistCrouch)
-- setAssistCrouch(bool) must be a non-yielding callback to the original
-- crouch controller. Keep manual and assist crouch as independent flags:
-- effectiveCrouch = manualCrouch or assistCrouch.
--
-- From the game's legitimate targeted pre-impact notification:
-- assist.Lunge(killerPlayer, uniqueAttackId)
-- assist.Swing(killerPlayer, uniqueAttackId) -- ordinary/fast melee (including Abyss Walker)
-- Both are targeted native pre-impact cues; use distinct IDs per attack.
-- Fire this once when the game predicts the local survivor will be hit,
-- early enough for the original dagger's activation latency. Do not fire
-- for attacks targeting another survivor.
--
-- From the actual Abyss Walker overhead-attack notification:
-- assist.AbyssUntil(absoluteServerEndTime)
-- Pass nil on attack cancel/end. The notification must describe a hazard
-- affecting this character, not merely an attack elsewhere in the map.
-- On controller teardown call assist.Destroy().
return function(character,setAssistCrouch)
    assert(character and character:IsA("Model"),"Expected survivor character")
    assert(type(setAssistCrouch)=="function","Expected native crouch callback")
    local old=character:FindFirstChild("KittyNativeCombatAssist")
    if old then old:Destroy() end
    local folder=Instance.new("Folder")
    folder.Name="KittyNativeCombatAssist"
    local lunge=Instance.new("BindableEvent")
    lunge.Name="IncomingLunge"
    lunge.Parent=folder
    local crouch=Instance.new("BindableFunction")
    crouch.Name="SetAssistCrouch"
    crouch.Parent=folder
    local held=false
    local destroyed=false
    crouch.OnInvoke=function(value)
        if destroyed or type(value)~="boolean" then return false end
        if value==held then return true end
        local ok,accepted=pcall(setAssistCrouch,value)
        if not ok or accepted==false then return false end
        held=value
        return true
    end
    folder.Parent=character
    local api={}
    local function emit(killer,attackId,kind)
        if destroyed or typeof(killer)~="Instance" or not killer:IsA("Player")
            or attackId==nil then return end
        lunge:Fire(killer,tostring(attackId),kind)
    end
    function api.Lunge(killer,attackId)
        emit(killer,attackId,"Lunge")
    end
    function api.Swing(killer,attackId)
        emit(killer,attackId,"Swing")
    end
    function api.AbyssUntil(endTime)
        if destroyed then return end
        if type(endTime)~="number" or endTime<=workspace:GetServerTimeNow() then
            folder:SetAttribute("AbyssCrouchUntil",nil)
        else
            folder:SetAttribute("AbyssCrouchUntil",endTime)
        end
    end
    function api.Destroy()
        if destroyed then return end
        destroyed=true
        if held then pcall(setAssistCrouch,false) end
        held=false
        folder:Destroy()
    end
    folder.Destroying:Connect(function()
        if destroyed then return end
        destroyed=true
        if held then pcall(setAssistCrouch,false) end
        held=false
    end)
    return api
end
