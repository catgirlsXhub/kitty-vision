-- Game-native combat assist integration for the owned place.
-- Install as a ModuleScript in your own game and require on the client when
-- the survivor's original movement/combat controllers are initialized.
-- No synthetic input, guessed animation IDs or changes to server hit rules.
--
-- local assist = require(path.NativeCombatAssist)(character, setAssistCrouch)
-- setAssistCrouch(bool) must be a non-yielding callback to the original
-- crouch controller. Keep manual and assist crouch as independent flags:
-- effectiveCrouch = manualCrouch or assistCrouch.
-- Treat true as the same sustained crouch state as LeftControl held down;
-- treat false as releasing only the assist flag. Normal LocalScripts cannot
-- synthesize physical keyboard input. The native movement action is the
-- equivalent, without affecting manual Control or sprint bindings.
--
-- From the game's legitimate targeted pre-impact notification:
-- assist.Lunge(killerPlayer, uniqueAttackId)
-- assist.Swing(killerPlayer, uniqueAttackId) -- ordinary/fast melee (including Abyss Walker)
-- Both are targeted native pre-impact cues; use distinct IDs per attack.
-- Alternatively call assist.M1Phase(killerPlayer, attackId, phase, kind)
-- from the game's validated attack lifecycle, not another player's raw input.
-- Pressed/Held/Cancelled are diagnostic only. Committed/Released must be
-- targeted, committed pre-impact notifications; kind is Swing or Lunge.
-- Fire this once when the game predicts the local survivor will be hit,
-- early enough for the original dagger's activation latency. Do not fire
-- for attacks targeting another survivor.
--
-- From the actual Dark Severance (Abysswalker ability1 / RMB) overhead-attack notification:
-- assist.DarkSeveranceUntil(absoluteServerEndTime)
-- Never call this for Abyssal Burst (ability2 / Q), the corruption slow wave.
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
    function api.M1Phase(killer,attackId,phase,kind)
        if destroyed or typeof(killer)~="Instance" or not killer:IsA("Player")
            or attackId==nil then return end
        if phase~="Pressed" and phase~="Held" and phase~="Cancelled"
            and phase~="Committed" and phase~="Released" then return end
        folder:SetAttribute("LastM1Phase",phase)
        if phase=="Committed" or phase=="Released" then
            if kind=="Swing" or kind=="Lunge" then
                emit(killer,attackId,kind)
            end
        end
    end
    function api.DarkSeveranceUntil(endTime)
        if destroyed then return end
        if type(endTime)~="number" or endTime<=workspace:GetServerTimeNow() then
            folder:SetAttribute("DarkSeveranceUntil",nil)
        else
            folder:SetAttribute("DarkSeveranceUntil",endTime)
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
