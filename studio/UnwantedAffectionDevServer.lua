-- Install this ModuleScript on the SERVER (ServerScriptService).
-- Default access is Studio only. Optional authorize(player) may allow explicit
-- developer/test accounts in a private test server. It must never yield.
-- Call SetStalker at authoritative role assignment, EndRound at cleanup, and
-- Cost from the original stamina deduction logic. No gameplay remote is added.
local RS=game:GetService("ReplicatedStorage")
local Players=game:GetService("Players")
local Run=game:GetService("RunService")

return function(authorize,hooks)
    hooks=hooks or {}
    local fallEnabled=hooks.FallDamage==true
    local hitEnabled=hooks.Hitbox==true
    assert(authorize==nil or type(authorize)=="function","Expected optional server allowlist callback")
    assert(Run:IsServer(),"UnwantedAffectionDevServer belongs on the server")
    assert(not RS:FindFirstChild("KittyUADevSession"),"Create one UA developer session per server")
    local remote=Instance.new("RemoteEvent")
    remote.Name="KittyUADevSession"
    local preferences={}
    local stalker
    local destroyed=false

    local function permitted(player)
        if destroyed or player.Parent~=Players then return false end
        if authorize then
            local ok,allowed=pcall(authorize,player)
            return ok and allowed==true
        end
        return Run:IsStudio()
    end
    local function snapshot(player)
        if player.Parent~=Players or destroyed then return end
        local allowed=permitted(player)
        local prefs=allowed and preferences[player]
        if not allowed then preferences[player]=nil end
        -- Never publish role identity on replicated Attributes or broadcast.
        remote:FireClient(player,"Snapshot",{
            Authorized=allowed,
            Hooks=allowed and {noFall=fallEnabled,extend=hitEnabled} or nil,
            FreeStamina=prefs and prefs.free or false,
            NoFall=fallEnabled and prefs and prefs.noFall or false,
            HitboxPadding=hitEnabled and prefs and prefs.padding or 0,
            Stalker=prefs and prefs.early and stalker or nil
        })
    end
    local function publish()
        for p in pairs(preferences) do snapshot(p) end
    end
    local incoming=remote.OnServerEvent:Connect(function(player,action,free,early,noFall,padding)
        if action~="Preferences" or type(free)~="boolean" or type(early)~="boolean" then return end
        if permitted(player) then
            local size=0
            if type(padding)=="number" and padding>=0 and padding<=4 then size=math.floor(padding) end
            preferences[player]={free=free,early=early,noFall=noFall==true,padding=size}
        else
            preferences[player]=nil
        end
        snapshot(player)
    end)
    local leaving=Players.PlayerRemoving:Connect(function(player)
        preferences[player]=nil
        if stalker==player then stalker=nil publish() end
    end)
    remote.Parent=RS

    local api={}
    -- Server-only registration for controllers that load after the Studio bootstrap.
    function api.BindFallDamage()
        assert(not destroyed,"UA session closed")
        if not fallEnabled then fallEnabled=true publish() end
        return api.FallDamage
    end
    function api.BindHitbox()
        assert(not destroyed,"UA session closed")
        if not hitEnabled then hitEnabled=true publish() end
        return api.HitboxSize
    end
    function api.SetStalker(player)
        assert(not destroyed,"UA developer session destroyed")
        assert(player==nil or typeof(player)=="Instance" and player:IsA("Player") and player.Parent==Players,
            "Expected the authoritative stalker Player or nil")
        stalker=player
        publish()
    end
    function api.EndRound()
        if destroyed then return end
        stalker=nil
        publish()
    end
    function api.Cost(player,reason,amount)
        -- Use this at the real cost calculation, not by granting stamina.
        -- Do not bypass the original server-side stamina/hit validation.
        local prefs=preferences[player]
        if prefs and prefs.free and permitted(player) and (reason=="Sprint" or reason=="Jump") then
            return 0
        end
        return amount
    end
    -- Only call in the authored landing damage path.
    function api.FallDamage(player,amount)
        local prefs=preferences[player]
        if fallEnabled and prefs and prefs.noFall and permitted(player) then return 0 end
        return amount
    end
    -- Server attack query padding per side. Depth, reach and sight checks stay unchanged.
    function api.HitboxSize(attacker,baseSize)
        local prefs=preferences[attacker]
        if hitEnabled and prefs and prefs.padding>0 and permitted(attacker) then
            return baseSize+Vector3.new(2*prefs.padding,2*prefs.padding,0)
        end
        return baseSize
    end
    function api.Destroy()
        if destroyed then return end
        destroyed=true
        incoming:Disconnect()
        leaving:Disconnect()
        preferences={}
        stalker=nil
        remote:Destroy()
    end
    return api
end
