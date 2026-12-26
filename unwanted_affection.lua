-- Kitty Hub X   /   Unwanted Affection   /   1.5.0
-- Client edition. Match actions go through the game's own InputBridge.
local RS = game:GetService("ReplicatedStorage")
if game.PlaceId ~= 72898307519806 and game.GameId ~= 10780498887
    and RS:GetAttribute("KittyHubEdition") ~= "UnwantedAffection" then return end
local Players = game:GetService("Players")
local Run = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Light = game:GetService("Lighting")
local me = Players.LocalPlayer
if not me then
    local deadline = os.clock()+15
    repeat task.wait(.1) me = Players.LocalPlayer until me or os.clock()>deadline
end
if not me then error("Unwanted Affection needs a local player") end
local pg = me:WaitForChild("PlayerGui",15)
if not pg then error("PlayerGui did not load") end
local id = "KittyHubUA"
local previous = pg:FindFirstChild(id)
if previous then
    local stop = previous:FindFirstChild("Unload")
    if stop and stop:IsA("BindableFunction") then pcall(function() stop:Invoke() end) end
    if previous.Parent then previous:Destroy() end
end

local function create(kind,parent,props)
    local o=Instance.new(kind)
    for k,v in pairs(props or {}) do o[k]=v end
    o.Parent=parent
    return o
end
local ui=create("ScreenGui",pg,{Name=id,DisplayOrder=210,ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
local stop=create("BindableFunction",ui,{Name="Unload"})
local alive,links=true,{}
local function listen(signal,fn)
    local conn=signal:Connect(fn)
    links[#links+1]=conn
    return conn
end
local function root(c)
    return c and c:FindFirstChild("HumanoidRootPart")
end
local function hum(c)
    return c and c:FindFirstChildOfClass("Humanoid")
end
local function model(c)
    if typeof(c)=="Instance" then
        if c:IsA("Player") then return c.Character end
        if c:IsA("Model") then return c end
    end
end
local function flat(v) return Vector3.new(v.X,0,v.Z) end
local function color(hex) return Color3.fromHex(hex) end
local opt={
    esp=true,through=true,labels=true,hp=true,range=800,showDistance=true,only=false,
    fill=22,outline=100,style="Classic",palette="Candy",theme="Sakura",
    normal="61E6D1",killer="FF233E",suspect="FFB54F",rival="84ACFF",
    protect=true,flash=true,sprint=false,auto=false,ring=false,ringFast=false,steer=true,aim=true,
    early=false,noFall=false,extend=false,padding=2,poi=true,poiColor="FF63CB",throwAim=false,
    alerts=true,radius=55,roster=true,pulse=false
}
local config,bridge
local menu={muted=false,motion=true,pinned=nil,capture=nil}
local qa={authorized=false,serverSprint=false,stalker=nil,aimHeld=false,aimStatus="Aim off"}
local function native()
    return pg:FindFirstChild("KittyUANative")
end
function qa.request()
    local remote=qa.remote
    if not remote or not remote:IsDescendantOf(RS) then return end
    if not qa.waiting then qa.retry,qa.timeout=0,false end
    qa.waiting=true
    qa.nextTry=os.clock()+2
    pcall(function() remote:FireServer("Preferences",opt.sprint,opt.early,opt.noFall,opt.extend and opt.padding or 0) end)
end
function qa.connect(remote)
    if qa.remote==remote and (not remote or qa.connection and qa.connection.Connected) then return end
    if qa.connection then qa.connection:Disconnect() end
    qa.remote,qa.connection=remote,nil
    qa.authorized,qa.serverSprint,qa.stalker,qa.noFall,qa.padding=false,false,nil,false,0
    qa.hooks,qa.waiting,qa.timeout,qa.retry=nil,false,false,0
    if remote then
        qa.connection=remote.OnClientEvent:Connect(function(action,payload)
            if not alive or qa.remote~=remote or action~="Snapshot" or type(payload)~="table" then return end
            qa.waiting,qa.timeout,qa.retry=false,false,0
            qa.authorized=payload.Authorized==true
            qa.hooks=type(payload.Hooks)=="table" and payload.Hooks or nil
            qa.serverSprint=qa.authorized and payload.FreeStamina==true
            qa.noFall=qa.authorized and payload.NoFall==true
            qa.padding=qa.authorized and payload.HitboxPadding or 0
            local p=payload.Stalker
            qa.stalker=qa.authorized and opt.early and typeof(p)=="Instance"
                and p:IsA("Player") and p.Parent==Players and p or nil
            if qa.refresh then qa.refresh() end
        end)
        qa.request()
    end
    if qa.refresh then qa.refresh() end
end
function qa.sync()
    local group=RS:FindFirstChild("Remotes")
    local remote=RS:FindFirstChild("KittyUADevSession")
    if not remote or not remote:IsA("RemoteEvent") then remote=group and group:FindFirstChild("KittyUADevSession") end
    if remote and not remote:IsA("RemoteEvent") then remote=nil end
    qa.connect(remote)
    if remote and qa.waiting and os.clock()>=qa.nextTry then
        qa.timeout=true
        if qa.retry<3 then
            qa.retry=qa.retry+1
            qa.request()
            qa.nextTry=os.clock()+2^qa.retry
        else qa.waiting=false end
        if qa.refresh then qa.refresh() end
    end
end
local confirmed,opponent,matchId
local confirmedPlayer
local closedMatch
local function activeStalker()
    local assigned=opt.early and qa.authorized and qa.stalker
    local player=assigned or confirmedPlayer
    local c=confirmed
    if player then
        if player.Parent~=Players then return nil end
        c=player.Character
    end
    return c and c:IsDescendantOf(workspace) and c or nil
end
local suspects,decoys,markers=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{}
local status,assist,notice,expires="Waiting for round","Manual","",0
local function notify(msg)
    notice,expires=msg,os.clock()+3.5
end
local function resetRoles()
    confirmed,confirmedPlayer=nil,nil
    qa.stalker=nil
    suspects,decoys=setmetatable({},{__mode='k'}),setmetatable({},{__mode='k'})
    notice,expires="",0
end
local function roleEvent(action,data)
    local c=model(data)
    if action=="End" or action=="Reveal" then
        resetRoles()
        if action=="Reveal" and opt.early and qa.request then qa.request() end
    elseif action=="StalkerIs" and (c or (typeof(data)=="Instance" and data:IsA("Player"))) then
        local who=data:IsA("Player") and data or Players:GetPlayerFromCharacter(c)
        if who and who.Parent~=Players then return end
        if c then suspects[c],decoys[c]=nil,nil end
        local changed=who~=confirmedPlayer or (not who and c~=confirmed)
        confirmed,confirmedPlayer=c,who
        if changed then notify("Stalker confirmed  ·  "..(who and who.DisplayName or c.Name)) end
    elseif action=="StalkerLost" then
        if typeof(data)=="Instance" and data:IsA("Player") and confirmedPlayer and data~=confirmedPlayer then return end
        if c and c~=confirmed and (not confirmedPlayer or confirmedPlayer.Character~=c) then return end
        confirmed,confirmedPlayer=nil,nil
        notice,expires="",0
    elseif action=="FakeKnife" and c and c~=confirmed then
        for old in pairs(decoys) do decoys[old]=nil end
        decoys[c]=true
    elseif action=="FakeGone" and c then decoys[c]=nil
    elseif action=="Suspect" and c then suspects[c]=true
    elseif action=="NotSuspect" and c then suspects[c]=nil end
end
local function classify(c)
    if c==activeStalker() then return "STALKER","killer" end
    if decoys[c] then return "FAKE KNIFE","suspect" end
    if suspects[c] then return "SUSPECT","suspect" end
    if c==opponent then return "RIVAL","rival" end
    -- The built-in outline also marks decoys. A late join cannot infer certainty.
    if c:FindFirstChild("StalkerOutline") then return "UNVERIFIED","suspect" end
    return "","normal"
end

local lastPress=-math.huge
local moving=nil
local function release()
    if moving and moving.Parent then moving:Move(Vector3.zero,false) end
    moving=nil
end
-- The same AmbushGame cursor is used for both grab roles and wrestling.
-- The visible ring, not the Wrestle phase, controls the assist lifecycle.
local virtualMouse
local ringEnded=false
local focused=true
local retryAt=0
local function ringEvent(action)
    if action=="Minigame" then
        ringEnded=false
        retryAt=0
    elseif action=="MinigameEnd" then
        ringEnded=true
    end
end
listen(me:GetAttributeChangedSignal("Minigame"),function()
    if me:GetAttribute("Minigame") then ringEnded=false retryAt=0 end
end)
listen(UIS.WindowFocusReleased,function() focused=false end)
listen(UIS.WindowFocused,function() focused=true end)

local function moveRing(dx,dy)
    local folder=native()
    local delta=folder and folder:FindFirstChild("RingDelta")
    if delta and delta:IsA("BindableEvent") then
        if folder:GetAttribute("RingActive")~=true then return false end
        delta:Fire(Vector2.new(dx,dy))
        return true
    end
    if os.clock()<retryAt then return false end
    if virtualMouse==nil then
        local ok,v=pcall(function() return UIS:CreateVirtualInput() end)
        virtualMouse=ok and v or false
    end
    if virtualMouse then
        local ok=pcall(function() virtualMouse:SendMouseDelta(Vector2.new(dx,dy)) end)
        if ok then return true end
        retryAt=os.clock()+.15
        return false
    end
    -- Retain the existing relative-input compatibility path.
    if type(mousemoverel)=="function" then
        local ok,result=pcall(mousemoverel,dx,dy)
        if ok and result~=false then return true end
    end
    retryAt=os.clock()+.5
    return false
end

local function visibleIn(object,board)
    if not object or not object:IsA("GuiObject") then return false end
    local node=object
    while node and node~=board do
        if node:IsA("GuiObject") and not node.Visible then return false end
        node=node.Parent
    end
    return node==board
end
local function ringStep(c)
    local board=pg:FindFirstChild("AmbushGame")
    local camera=workspace.CurrentCamera
    local h=hum(c)
    local ring=board and board:FindFirstChild("Ring",true)
    local cursor=board and board:FindFirstChild("Cursor",true)
    if not board or not board:IsA("ScreenGui") or not board.Enabled
        or not visibleIn(ring,board) or not visibleIn(cursor,board) then
        ringEnded=false
        return false
    end
    if ringEnded then assist="Ring finished" return true end
    if not camera or not h or h.Health<=0 or not root(c) then return false end
    if not opt.ring then assist="Ring manual" return true end
    local folder=native()
    local nativeRing=folder and folder:GetAttribute("RingActive")==true and folder:FindFirstChild("RingDelta")
    if not focused or UIS:GetFocusedTextBox() or menu.capture or (not nativeRing and UIS.MouseBehavior~=Enum.MouseBehavior.LockCenter)
        or game:GetService("GuiService").MenuIsOpen or workspace:GetAttribute("Cutscene") then
        assist="Ring paused" return true
    end
    if type(isrbxactive)=="function" then
        local ok,active=pcall(isrbxactive)
        if not ok or not active then assist="Ring paused" return true end
    end
    -- Absolute centers handle scaled UI, nested frames and viewport insets.
    local target=ring.AbsolutePosition+ring.AbsoluteSize*.5
    local current=cursor.AbsolutePosition+cursor.AbsoluteSize*.5
    local offset=target-current
    local radius=math.min(ring.AbsoluteSize.X,ring.AbsoluteSize.Y)*.5
    local distance=offset.Magnitude
    if radius<=0 or cursor.AbsoluteSize.Magnitude<=0 then assist="Waiting for ring" return true end
    local fast=opt.ringFast
    local deadzone=fast and math.clamp(radius*.055,2,6) or math.clamp(radius*.14,4,14)
    if distance<=deadzone then assist=fast and "Turbo centered" or "Ring centered" return true end
    local settings=config and config.Ambush
    local speed=tonumber(settings and settings.CursorSpeed) or 2.2
    if speed<=0 then assist="Ring paused" return true end
    -- Turbo reduces the residual error per sample while capping correction.
    local gain=math.min((fast and .98 or .72)/speed,(fast and 360 or 180)/distance)
    local dx,dy=math.round(offset.X*gain),math.round(offset.Y*gain)
    if dx==0 and dy==0 then assist="Ring centered" return true end
    if moveRing(dx,dy) then
        assist=fast and "Turbo recenter" or distance>radius and "Recentering" or "Tracking ring"
    else
        assist="Ring input unavailable"
    end
    return true
end
local function resetFight()
    opponent,matchId,lastPress=nil,nil,-math.huge
    release()
end
local function wrestleEvent(action,data)
    if action=="End" or (action=="MatchEnd" and matchId and data==matchId) then
        closedMatch=me.Character and me.Character:GetAttribute("WrestleMatch") or matchId
        resetFight()
    elseif action=="Start" and type(data)=="table" then
        resetFight()
        closedMatch=nil
        opponent=model(data.opponent)
        matchId=data.id
    elseif action=="Match" and type(data)=="table" and me.Character then
        local a,b=model(data.a),model(data.b)
        if a==me.Character or b==me.Character then
            closedMatch=nil
            opponent=a==me.Character and b or a
            matchId=data.id
        end
    end
end
local recoverAt=0
local function recover(c)
    local match=c:GetAttribute("WrestleMatch")
    if match==nil or match==closedMatch then return end
    if os.clock()<recoverAt then return end
    recoverAt=os.clock()+.2
    for _,p in ipairs(Players:GetPlayers()) do
        local other=p.Character
        if p~=me and other and other:GetAttribute("WrestleMatch")==match then
            opponent,matchId=other,match
            return
        end
    end
end
function qa.bindRoles(remote)
    if qa.roles==remote and (not remote or qa.rolesConn and qa.rolesConn.Connected) then return end
    if qa.rolesConn then qa.rolesConn:Disconnect() end
    qa.roles,qa.rolesConn=remote,nil
    if remote then
        qa.rolesConn=remote.OnClientEvent:Connect(function(action,data)
            if alive and remote==qa.roles and remote:IsDescendantOf(RS) then roleEvent(action,data) end
        end)
    end
end
local function connectRemotes(remotes)
    local function connectOne(obj)
        if not obj:IsA("RemoteEvent") then return end
        if obj.Name=="Roles" then qa.bindRoles(obj)
        elseif obj.Name=="Wrestle" then listen(obj.OnClientEvent,wrestleEvent)
        elseif obj.Name=="Ambush" then listen(obj.OnClientEvent,ringEvent) end
    end
    listen(remotes.ChildAdded,connectOne)
    for _,obj in ipairs(remotes:GetChildren()) do connectOne(obj) end
end
local function loadPart(obj)
    if obj.Name=="Remotes" then connectRemotes(obj)
    elseif obj.Name=="KittyUADevSession" and obj:IsA("RemoteEvent") then qa.connect(obj)
    elseif (obj.Name=="GameConfig" or obj.Name=="InputBridge") and obj:IsA("ModuleScript") then
        task.spawn(function()
            local ok,lib=pcall(require,obj)
            if not alive or not ok or type(lib)~="table" then return end
            if obj.Name=="GameConfig" then config=lib else bridge=lib end
        end)
    end
end
listen(RS.ChildAdded,loadPart)
listen(RS.ChildRemoved,function(obj) if obj==qa.remote then qa.sync() end end)
for _,o in ipairs(RS:GetChildren()) do loadPart(o) end
listen(me.CharacterRemoving,function() resetFight() ringEnded=true qa.aimHeld=false end)
listen(me:GetAttributeChangedSignal("InRound"),function()
    if me:GetAttribute("InRound") then qa.request() else closedMatch=nil resetFight() resetRoles() qa.aimHeld=false ringEnded=true end
end)
local wrestleParams=RaycastParams.new()
wrestleParams.FilterType=Enum.RaycastFilterType.Exclude
wrestleParams.RespectCanCollide=true
local function matchStep(dt)
    local c=me.Character
    local phase=c and c:GetAttribute("Wrestle")
    if opt.auto and (phase=="Attacker" or phase=="Victim") then
        release()
        assist="Waiting for ring"
        return
    end
    if phase~="Fight" or not opt.auto then
        release()
        assist=opt.auto and (phase or "Waiting for match") or "Manual"
        return
    end
    if not opponent or not opponent.Parent then opponent=nil recover(c) end
    local o=opponent
    local a,b=root(c),root(o)
    local h,other=hum(c),hum(o)
    local mid=c:GetAttribute("WrestleMatch")
    if not a or not b or c==o or not h or not other or other.Health<=0 or h.Health<=0
        or o:GetAttribute("Wrestle")~="Fight"
        or (mid~=nil and o:GetAttribute("WrestleMatch")~=nil and o:GetAttribute("WrestleMatch")~=mid) then
        release() assist="Waiting for opponent" return
    end
    local w=config and config.Wrestle
    local m=config and config.Movement
    if not w or not m or not bridge or not bridge.press or not bridge.boundName
        or not bridge.boundName("WrestleLunge") then
        release() assist="Wrestle input unavailable" return
    end
    local camera=workspace.CurrentCamera
    local delta=b.Position-a.Position
    local gap=flat(delta).Magnitude
    if not camera or UIS:GetFocusedTextBox() or me:GetAttribute("Action") or c:GetAttribute("Ragdoll")
        or me:GetAttribute("Lunging") or h.FloorMaterial==Enum.Material.Air
        or workspace:GetAttribute("Cutscene") or gap>w.MaxApart or math.abs(delta.Y)>4 then
        release() assist="Paused" return
    end
    local now=os.clock()
    local ready=math.max(lastPress+w.LungeCooldown,tonumber(me:GetAttribute("WrestleLungeUntil")) or 0)
    local lead=flat(b.AssemblyLinearVelocity)*w.HitboxAt
    if lead.Magnitude>2.3 then lead=lead.Unit*2.3 end
    local target=flat(delta)+lead
    if target.Magnitude<.05 then target=flat(delta) end
    if target.Magnitude<.05 then release() return end
    local dir=target.Unit
    local travel=m.RollSpeed*m.RollDuration*w.LungeDistanceMult*(1-2*m.RollSpeedFalloff/3)
    local reach=travel+w.HitboxRange-.45
    local params=wrestleParams
    params.FilterDescendantsInstances={c,o}
    if workspace:Raycast(a.Position,delta,params) then release() assist="Path blocked" return end
    local lock=me:GetAttribute("ShiftLock")
    if opt.aim then
        if lock then
            a.CFrame=CFrame.lookAt(a.Position,a.Position+dir)
        elseif camera.CameraType~=Enum.CameraType.Scriptable then
            local cf=camera.CFrame
            local y=math.clamp(cf.LookVector.Y,-.86,.86)
            local aim=dir*math.sqrt(1-y*y)+Vector3.new(0,y,0)
            camera.CFrame=cf:Lerp(CFrame.lookAt(cf.Position,cf.Position+aim),1-math.exp(-19*dt))
        end
    end
    if opt.steer and (gap>reach-.8 or target.Magnitude>reach) then
        h:Move(dir,false) moving=h
    else release() end
    if now<ready then assist=string.format("Ready in %.1fs",ready-now) return end
    if gap>reach+.5 or target.Magnitude>reach then assist="Closing distance" return end
    local face=flat((lock and a.CFrame or camera.CFrame).LookVector)
    if face.Magnitude<.05 or face.Unit:Dot(dir)<.94 then assist="Face opponent" return end
    release()
    lastPress=now
    local key=Enum.UserInputType.MouseButton1
    local ok,used=pcall(bridge.press,key,Enum.UserInputState.Begin)
    if ok then pcall(bridge.press,key,Enum.UserInputState.End) end
    assist=ok and used and "Lunge" or "Input unavailable"
end

-- Free sprint and jump; preserve every other movement cost.
-- Only touch explicit numeric cost fields, never stamina itself.
local drainTable
local drains={}
local function sprint(on)
    local m=config and config.Movement
    if drainTable and (not on or drainTable~=m) then
        for key,old in pairs(drains) do
            if drainTable[key]==0 then pcall(function() drainTable[key]=old end) end
        end
        drainTable,drains=nil,{}
    end
    qa.sprintFree,qa.jumpFree=false,false
    if not on or not m then return end
    drainTable=m
    for _,key in ipairs({"SprintDrain","JumpCost","JumpDrain","JumpStaminaCost","JumpStaminaDrain"}) do
        local value=m[key]
        if type(value)=="number" then
            if value~=0 or drains[key]==nil then
                local ok=pcall(function() m[key]=0 end)
                if ok and value~=0 then drains[key]=value end
            end
            if m[key]==0 then
                if key=="SprintDrain" then qa.sprintFree=true else qa.jumpFree=true end
            end
        end
    end
end

-- Throw targeting: hold the bound key; never fire or change hit validation.
-- In the native integration, the throw controller owns the active phase and
-- uses ThrowTarget for aim direction. The camera-only fallback is manual.
do
    local params=RaycastParams.new()
    params.FilterType=Enum.RaycastFilterType.Exclude
    function qa.clearAim()
        local folder=native()
        local value=folder and folder:FindFirstChild("ThrowTarget")
        if value and value:IsA("ObjectValue") then value.Value=nil end
        qa.aimTarget=nil
    end
    function qa.throwStep(dt,ringActive)
        local folder=native()
        local value=folder and folder:FindFirstChild("ThrowTarget")
        local c=me.Character
        local h=hum(c)
        local camera=workspace.CurrentCamera
        local phase=c and c:GetAttribute("Wrestle")
        local blocked=not opt.throwAim or not qa.aimHeld or not focused or menu.capture
            or UIS:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
            or ringActive or not me:GetAttribute("InRound") or not h or h.Health<=0
            or not camera or camera.CameraType==Enum.CameraType.Scriptable
            or phase=="Attacker" or phase=="Victim" or phase=="Fight" or c:GetAttribute("Ragdoll")
            or workspace:GetAttribute("Cutscene")
            or (folder and folder:GetAttribute("ThrowActive")~=true)
        if blocked then
            qa.clearAim()
            qa.aimStatus=not opt.throwAim and "Aim off" or qa.aimHeld and "Aim waiting" or "Aim ready"
            return
        end
        local cf=camera.CFrame
        local function candidate(p)
            if p==me or p.Parent~=Players then return end
            local other=p.Character
            local target=other and (other:FindFirstChild("UpperTorso") or other:FindFirstChild("Torso") or root(other))
            local health=hum(other)
            if not target or not health or health.Health<=0 or not other:IsDescendantOf(workspace) then return end
            local delta=target.Position-cf.Position
            local distance=delta.Magnitude
            if distance<.05 or distance>150 then return end
            local dot=cf.LookVector:Dot(delta.Unit)
            if dot<math.cos(math.rad(26)) then return end
            local _,onScreen=camera:WorldToViewportPoint(target.Position)
            if not onScreen then return end
            params.FilterDescendantsInstances={c,other}
            if workspace:Raycast(cf.Position,delta,params) then return end
            return target,dot
        end
        local target=qa.aimTarget and qa.aimTarget.Parent
        local locked=target and Players:GetPlayerFromCharacter(target)
        local best=locked and candidate(locked) or nil
        if not best and menu.pinned then best=candidate(menu.pinned) end
        if not best then
            local rank=-1
            for _,p in ipairs(Players:GetPlayers()) do
                local part,score=candidate(p)
                if part and score>rank then best,rank=part,score end
            end
        end
        qa.aimTarget=best
        if value and value:IsA("ObjectValue") then value.Value=best end
        if not best then qa.aimStatus="Aim searching" return end
        camera.CFrame=cf:Lerp(CFrame.lookAt(cf.Position,best.Position),1-math.exp(-30*dt))
        qa.aimStatus="Aim locked"
    end
end
-- Hold only blackout-related properties. If the game replaces a value, keep
-- the latest native value for restoring mid-event or when the map changes.
local held={}
local function hold(o,key,v)
    if not o then return end
    local state=held[o]
    if not state then state={} held[o]=state end
    local slot=state[key]
    if not slot then slot={} state[key]=slot end
    if o[key]~=slot.applied then slot.before=o[key] end
    if o[key]~=v then o[key]=v end
    slot.applied=o[key]
    slot.active=true
end
local function releaseLight()
    for o,state in pairs(held) do
        for key,slot in pairs(state) do
            if not slot.active then
                if o.Parent and o[key]==slot.applied then o[key]=slot.before end
                state[key]=nil
            else slot.active=false end
        end
        if not next(state) then held[o]=nil end
    end
end
local function lightStep()
    local train=me:GetAttribute("OnTrain")~=nil
    local outage=workspace:GetAttribute("MapEvent")=="LightsOut" and not me:GetAttribute("InMovie")
    local flicker=train and workspace:GetAttribute("TrainFlicker")
    local outside=not train and workspace:GetAttribute("TrainDark")=="Outside"
    local active=(outage or flicker or outside) and me:GetAttribute("InLobby")~=true
    status=outage and "Lights out" or flicker and "Flicker" or outside and "Tunnel" or "Normal"
    if opt.protect and active then
        local set=Light:FindFirstChild(Light:GetAttribute("LightingSet") or "")
        local base=set and set:FindFirstChildOfClass("ColorCorrectionEffect")
        local haze=set and set:FindFirstChildOfClass("Atmosphere")
        local cc=Light:FindFirstChild("ColorCorrection")
        local fog=Light:FindFirstChildOfClass("Atmosphere")
        if cc and cc:IsA("ColorCorrectionEffect") then
            hold(cc,"Brightness",base and base.Brightness or 0)
            hold(cc,"Contrast",base and base.Contrast or 0)
            if not cc:GetAttribute("BrainGray") then hold(cc,"TintColor",base and base.TintColor or Color3.new(1,1,1)) end
            if not cc:GetAttribute("BrainDrained") then hold(cc,"Saturation",base and base.Saturation or 0) end
        end
        if fog then
            hold(fog,"Density",haze and haze.Density or .22)
            hold(fog,"Offset",haze and haze.Offset or 0)
        end
        local a=Light.Ambient
        hold(Light,"Ambient",Color3.new(math.max(.64,a.R),math.max(.64,a.G),math.max(.68,a.B)))
        hold(Light,"Brightness",math.max(2,Light.Brightness))
    end
    local flash=pg:FindFirstChild("LightsBackFlash")
    if opt.flash and flash and flash:IsA("ScreenGui") then hold(flash,"Enabled",false) end
    releaseLight()
end

local size=UDim2.fromOffset
local full=UDim2.fromScale(1,1)
local bold=Enum.Font.GothamBold
local font=Enum.Font.GothamMedium
local function round(o,n) create("UICorner",o,{CornerRadius=UDim.new(0,n)}) end
local function textBox(parent,str,x,y,w,h,pt,weight)
    return create("TextLabel",parent,{BackgroundTransparency=1,Text=str,TextSize=pt,Font=weight or font,
        TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,TextColor3=color("FFFFFF"),
        Size=size(w,h),Position=size(x,y)})
end
local folder=create("Folder",workspace,{Name="KittyUA_Visuals"})
local function marker(p)
    local hl=create("Highlight",folder,{Name="UA_"..p.UserId,Enabled=false})
    local tag=create("BillboardGui",pg,{Name="UA_Tag_"..p.UserId,Size=size(206,40),ResetOnSpawn=false,
        StudsOffsetWorldSpace=Vector3.new(0,2.25,0),LightInfluence=0,Enabled=false})
    local label=textBox(tag,"",0,0,206,21,14,bold)
    local info=textBox(tag,"",0,20,206,16,12,font)
    for _,t in ipairs({label,info}) do
        t.TextXAlignment=Enum.TextXAlignment.Center
        t.TextStrokeColor3=color("10111A")
        t.TextStrokeTransparency=.12
    end
    local m={hl=hl,tag=tag,label=label,info=info}
    markers[p]=m
    return m
end
-- The native outline is red even for a fake knife. Match its color to our
-- classification while ESP is on and restore it as soon as we stop drawing.
local function restoreOutline(m)
    if not m then return end
    local o=m.native
    if o and o.Parent and o.OutlineColor==m.applied then o.OutlineColor=m.original end
    m.native,m.original,m.applied=nil,nil,nil
end
local function nativeTint(m,c,tint)
    local o=c:FindFirstChild("StalkerOutline")
    if m.native~=o then restoreOutline(m) end
    if not o or not o:IsA("Highlight") then return end
    if not m.native or o.OutlineColor~=m.applied then m.original=o.OutlineColor end
    m.native=o
    o.OutlineColor=tint
    m.applied=o.OutlineColor
end
local function discardMarker(p)
    local m=markers[p]
    if m then restoreOutline(m) m.hl:Destroy() m.tag:Destroy() markers[p]=nil end
end
local function forget(p)
    discardMarker(p)
    local c=p.Character
    if qa.stalker==p then qa.stalker=nil end
    if confirmedPlayer==p then confirmed,confirmedPlayer=nil,nil end
    if c then
        if confirmed==c then confirmed=nil end
        if opponent==c then resetFight() end
        suspects[c],decoys[c]=nil,nil
    end
end
listen(Players.PlayerRemoving,forget)
local function updateOne(p,origin)
    local c=p.Character
    local part=root(c) or (c and (c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso") or c:FindFirstChild("Head")))
    local h=hum(c)
    local m=markers[p]
    if m and (not folder or folder.Parent~=workspace or m.hl.Parent~=folder or m.tag.Parent~=pg
        or m.label.Parent~=m.tag or m.info.Parent~=m.tag) then
        discardMarker(p)
        m=nil
    end
    local d=part and origin and (origin-part.Position).Magnitude
    local pinned=opt.poi and menu.pinned==p
    local show=d and d<=opt.range and h and h.Health>0 and c:IsDescendantOf(workspace)
        and (pinned or (opt.esp and (not opt.only or c==activeStalker())))
    if not show then
        if m then restoreOutline(m) m.hl.Enabled=false m.tag.Enabled=false end
        return
    end
    if folder.Parent~=workspace then
        folder:Destroy()
        folder=create("Folder",workspace,{Name="KittyUA_Visuals"})
    end
    m=m or marker(p)
    local role,key=classify(c)
    local tint=color(pinned and opt.poiColor or opt[key])
    if opt.esp and (not opt.only or c==activeStalker()) then nativeTint(m,c,color(opt[key])) else restoreOutline(m) end
    if pinned then role=role~="" and role.." · POI" or "POI" end
    local hl,tag=m.hl,m.tag
    hl.Adornee=c
    hl.DepthMode=opt.through and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
    hl.FillColor=tint
    hl.OutlineColor=tint
    local pulse=key=="killer" and opt.pulse and .13*(1+math.sin(6*os.clock())) or 0
    hl.FillTransparency=pinned and .52 or math.clamp(1-opt.fill/100-pulse,0,1)
    hl.OutlineTransparency=pinned and 0 or 1-opt.outline/100
    hl.Enabled=pinned or opt.fill>0 or opt.outline>0
    tag.Adornee=c:FindFirstChild("Head") or part
    tag.AlwaysOnTop=opt.through
    tag.Enabled=pinned or opt.labels
    if tag.Enabled then
        m.label.TextColor3=tint
        m.label.Text=(role~="" and role.."  " or "")..p.DisplayName
        local detail={}
        if opt.showDistance then detail[#detail+1]=math.floor(d+.5).." studs" end
        if opt.hp then detail[#detail+1]=math.ceil(h.Health).." / "..math.ceil(h.MaxHealth).." HP" end
        if c:GetAttribute("Ragdoll") then detail[#detail+1]="DOWN" end
        m.info.Text=table.concat(detail,"   ·   ")
    end
end

-- Palette and highlight style are independent of the window theme.
local themes={
    Sakura={"100D1C","251D36","FF90CA","FFF5FC","CEBEDF"},
    Arctic={"0E1924","182C3B","67DCFF","E5F7FF","9DBCCA"},
    Matcha={"111D1B","1C302A","92E6AF","EFFCF5","A3BDB2"},
    Ember={"201619","342125","FFA572","FFF4E9","C9ABA8"},
    Violet={"171628","262441","B8A3FF","F5EFFF","B2AED5"},
    Noir={"101114","202226","F4F5F8","FFFFFF","B4B6BE"}
}
local palettes={
    Candy={"61E6D1","FF233E","FFB54F","84ACFF"},
    Ice={"7DDEFF","FF244D","FBDC7A","BD98FF"},
    Neon={"B8FF62","FF1537","FFC22E","43CBFF"},
    Pearl={"F3F5FF","FF3649","FFCB66","86DFFF"},
    Lilac={"D4A8FF","FF2946","FFBD63","87F5DA"}
}
local styles={Classic={22,100},Outline={0,100},Solid={65,95},Ghost={12,45},Tags={0,0}}
-- Music controls belong to this window; saved preferences are managed separately.
do
    local soundService=game:GetService("SoundService")
    local tags=game:GetService("CollectionService")
    -- Music lives under SoundService.Music alongside a shared effects bus.
    -- Keep the mute path independent of map size.
    local roots={soundService,pg}
    local held={}
    local inspected={}
    local observers={}
    local musicNames={music=true,musicvolume=true,bgm=true,ost=true,soundtrack=true,backgroundmusic=true,
        menumusic=true,lobbymusic=true,regionmusic=true,roundmusic=true,gamemusic=true,chasemusic=true}
    local function named(obj)
        if obj:GetAttribute("IsMusic")==false then return false end
        local name=obj.Name:lower():gsub("[%s_%-%./]","")
        return musicNames[name] or name:match("^music%d+$") or name:match("^bgm%d+$")
            or obj:GetAttribute("IsMusic")==true or tags:HasTag(obj,"Music")
    end
    local function eligible(sound)
        -- Mute individual tracks so a shared mixer cannot silence opted-out effects.
        if sound:GetAttribute("IsMusic")==false then return false end
        if sound:IsA("Sound") then
            local group=sound.SoundGroup
            while group and group:IsA("SoundGroup") do
                if named(group) then return true end
                group=group.Parent
            end
        end
        local node=sound
        while node and node~=workspace and node~=pg and node~=soundService and node~=game do
            if named(node) then return true end
            node=node.Parent
        end
        return false
    end
    local function releaseSound(sound)
        local row=held[sound]
        if not row then return end
        held[sound]=nil
        row.volume:Disconnect()

        if sound.Volume==0 then sound.Volume=row.restore end
    end
    local function inspect(sound)
        if not menu.muted or held[sound] then return end
        local row={restore=sound.Volume}
        held[sound]=row
        row.volume=sound:GetPropertyChangedSignal("Volume"):Connect(function()
            if held[sound]~=row or not menu.muted or sound.Volume==0 then return end
            row.restore=sound.Volume
            sound.Volume=0
        end)
        sound.Volume=0
    end
    local generation=0
    local function watch(signal,fn)
        observers[#observers+1]=signal:Connect(fn)
    end
    function menu.music(on)
        if on==menu.muted then return end
        generation=generation+1
        menu.muted=on
        if not on then
            for _,conn in ipairs(observers) do conn:Disconnect() end
            observers={}
            for sound,signals in pairs(inspected) do
                for _,conn in ipairs(signals) do conn:Disconnect() end
                inspected[sound]=nil
            end
            for sound in pairs(held) do releaseSound(sound) end
            return
        end
        local epoch=generation
        local function updateTrack(obj)
            if eligible(obj) then inspect(obj) else releaseSound(obj) end
        end
        local function update(obj)
            if epoch~=generation or not inspected[obj] then return end
            if inspected[obj].track then
                updateTrack(obj)
            else
                -- Folder and bus changes can affect multiple tracks without moving them.
                for sound,signals in pairs(inspected) do
                    if signals.track then updateTrack(sound) end
                end
            end
        end
        local function added(obj)
            if epoch~=generation or inspected[obj] then return end
            local track=obj:IsA("Sound") or obj:IsA("AudioPlayer")
            if not track and not (obj:IsA("SoundGroup") or obj:IsA("Folder")) then return end
            local function recheck() update(obj) end
            local signals={track=track,obj:GetPropertyChangedSignal("Name"):Connect(recheck),
                obj:GetAttributeChangedSignal("IsMusic"):Connect(recheck)}
            if track or obj:IsA("SoundGroup") then
                signals[#signals+1]=obj.AncestryChanged:Connect(recheck)
            end
            if obj:IsA("Sound") then
                signals[#signals+1]=obj:GetPropertyChangedSignal("SoundGroup"):Connect(recheck)
            end
            inspected[obj]=signals
            if track then updateTrack(obj) end
        end
        local function removed(obj)
            if epoch~=generation or not inspected[obj] then return end
            for _,conn in ipairs(inspected[obj]) do conn:Disconnect() end
            inspected[obj]=nil
            releaseSound(obj)
        end
        watch(tags:GetInstanceAddedSignal("Music"),update)
        watch(tags:GetInstanceRemovedSignal("Music"),update)
        for _,container in ipairs(roots) do
            watch(container.DescendantAdded,added)
            watch(container.DescendantRemoving,removed)
            for _,obj in ipairs(container:GetDescendants()) do added(obj) end
        end
    end
    function menu.musicCount()
        local n=0
        for _ in pairs(held) do n=n+1 end
        return n
    end
end
-- A single responsive window keeps the original tabs and their callbacks.
local panel=create("Frame",ui,{Name="Menu",Size=size(744,660),Position=UDim2.new(0,22,.5,-330),BorderSizePixel=0,Active=true})
round(panel,18)
local scale=create("UIScale",panel,{Scale=1})
local border=create("UIStroke",panel,{Thickness=2,Transparency=.12})
local function button(parent,str,x,y,w,h)
    local b=create("TextButton",parent,{Text=str,Size=size(w,h),Position=size(x,y),TextSize=13,Font=bold,BorderSizePixel=0})
    round(b,8)
    return b
end
local function rect(parent,x,y,w,h,r)
    local a=create("Frame",parent,{Position=size(x,y),Size=size(w,h),BorderSizePixel=0})
    if r then round(a,r) end
    return a
end
menu.sidebar=rect(panel,10,96,182,502,14)
local header=rect(panel,10,10,724,78,14)
local shine=create("UIGradient",header,{Rotation=16})
local panelGlow=create("UIGradient",panel,{Rotation=112})
local headerStroke=create("UIStroke",header,{Thickness=1,Transparency=.42})
local logo=rect(header,23,18,42,42,13)
local logoStroke=create("UIStroke",logo,{Thickness=1.5,Transparency=.18})
-- Two pointed ears and a little face, built from UI primitives.
local ears,eyes={},{}
for j=1,2 do
    ears[j]=rect(logo,j==1 and 3 or 24,1,15,15,3)
    ears[j].Rotation=j==1 and 14 or -14
    eyes[j]=rect(logo,j==1 and 10 or 27,17,5,9,3)
end
local nose=rect(logo,19,25,4,4,1)
nose.Rotation=45
local title=textBox(header,"Kitty Hub X",83,11,212,34,25,bold)
local subtitle=textBox(header,"UNWANTED  AFFECTION",84,45,204,19,11,bold)
title.Font=Enum.Font.GothamBlack
menu.planet=rect(header,325,14,50,50,25)
menu.ramp=create("UIGradient",menu.planet,{Rotation=52})
menu.orbit=rect(header,284,27,132,24,12)
menu.orbit.BackgroundTransparency=1
menu.orbit.Rotation=-14
menu.rim=create("UIStroke",menu.orbit,{Thickness=1.5,Transparency=.14})
menu.satellite=rect(menu.orbit,111,-2,7,7,4)
menu.stars={}
for i,point in ipairs({{259,20,6},{282,53,4},{306,14,3},{398,58,6},{421,18,3},{391,12,4},{313,65,3},{245,44,3}}) do
    local star=rect(header,point[1],point[2],point[3],point[3],1)
    star.Rotation=45
    menu.stars[i]=star
end
local meters={}
for j,height in ipairs({7,14,23,11,28,17,9}) do
    meters[j]=rect(header,429+j*8,39-math.floor(height/2),4,height,2)
end
local muteButton=button(header,"Music on",502,22,124,34)
local close=button(header,"Hide",635,22,76,34)
local open=button(ui,"KITTY  X",14,62,86,37)
open.Visible=false
local hud=create("Frame",ui,{AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,9),Size=size(320,34),BorderSizePixel=0,BackgroundTransparency=.08})
round(hud,10)
local hudText=textBox(hud,"",8,0,304,34,13,bold)
hudText.TextXAlignment=Enum.TextXAlignment.Center
local band=rect(panel,222,104,499,60,10)
local stripe=rect(band,0,10,3,40,2)
local roleLine=textBox(band,"",14,6,469,23,14,bold)
local detailLine=textBox(band,"",14,29,469,24,11)
detailLine.TextWrapped=true
detailLine.TextTruncate=Enum.TextTruncate.None
local navTitle=textBox(panel,"GAMEPLAY",24,103,160,20,11,bold)
menu.settings=textBox(panel,"PERSONALIZE",24,394,160,20,11,bold)
menu.heading=textBox(panel,"",224,171,480,36,21,bold)
menu.rail=rect(panel,201,104,1,490)
menu.indicator=rect(panel,9,118,4,23,2)
menu.names={"Visuals","Assist","Appearance","Colors","People","Keybinds","World","Wrestling","Configs"}
menu.icons={}
menu.subtitles={"Player highlights","Ring, aim & stamina","Theme & motion","Highlight palette","Pin a player","Keyboard & mouse","Lighting & flashes","Match controls","Saved profiles"}
menu.tokens={}
menu.details={
    ["Throw aimlock (hold key)"]="Hold the assigned key while aiming a throw",
    ["Infinite sprint + jump"]="Keep stamina when sprinting or jumping",
    ["Auto inner circle"]="Recenter during grabs and wrestling",
    ["Turbo inner circle"]="Faster correction with a smaller dead zone",
    ["Auto wrestle"]="Enable match assistance and ring control",
    ["Early role reveal (dev)"]="Requires the Studio server integration",
    ["Person of interest highlight"]="Choose a player in People",
    ["Blackout protection"]="Keep the scene visible during outages",
    ["Suppress power flash"]="Reduce the flash when power returns",
    ["Menu animation"]="Animate tabs, switches and the header"
}
-- Seven-pixel glyphs, drawn in runs so no external images are required.
menu.bitmaps={
    {0,28,34,73,34,28,0},{8,62,65,93,65,62,8},
    {8,8,28,127,28,8,8},{28,34,85,65,78,32,28},
    {28,34,34,28,0,62,65},{0,127,85,127,65,127,0},
    {28,42,73,127,73,42,28},{65,99,54,28,54,99,65},
    {127,73,73,127,65,93,127}
}
function menu.slide(obj,goal)
    if menu.motion and panel.Visible then
        game:GetService("TweenService"):Create(obj,TweenInfo.new(.19,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),goal):Play()
    else
        for k,v in pairs(goal) do obj[k]=v end
    end
end
local footer=textBox(panel,"",23,615,565,33,12)
local divider=rect(panel,18,605,708,1)
local unload=button(panel,"Unload",615,615,106,32)
local tabs,pages,items={},{},{}
local selected=2
local keys={menu=Enum.KeyCode.RightShift,music=Enum.KeyCode.M,people=Enum.KeyCode.P,clear=Enum.KeyCode.Backspace,
    throw=Enum.KeyCode.T,ring=Enum.KeyCode.F6,turbo=Enum.KeyCode.F7,stamina=Enum.KeyCode.F8}

local defaults={}
for name,key in pairs(keys) do defaults[name]=key end
local defaultOpt={}
for name,value in pairs(opt) do defaultOpt[name]=value end
menu.mouseKeys={
    MouseButton1=Enum.UserInputType.MouseButton1,
    MouseButton2=Enum.UserInputType.MouseButton2,
    MouseButton3=Enum.UserInputType.MouseButton3,
}
-- Only bind events the client actually delivers. Keep saved keyboard binds intact.
menu.sideNames={MouseButton4="Mouse 4",MouseButton5="Mouse 5",
    MouseBackButton="Mouse back",MouseForwardButton="Mouse forward"}
for _,kind in ipairs(Enum.UserInputType:GetEnumItems()) do
    if menu.sideNames[kind.Name] then menu.mouseKeys[kind.Name]=kind end
end
function menu.inputKey(input)
    local kind,key=input.UserInputType,input.KeyCode
    if menu.sideNames[key.Name] then return key end
    if kind==Enum.UserInputType.Keyboard then return key end
    return menu.mouseKeys[kind.Name]
end
function menu.decodeKey(name)
    return menu.mouseKeys[name] or Enum.KeyCode[name]
end
local function keyName(key)
    if not key then return "OFF" end
    if menu.sideNames[key.Name] then return menu.sideNames[key.Name] end
    if menu.mouseKeys[key.Name] then return "Mouse "..key.Name:sub(-1) end
    return (key.Name:gsub("(%l)(%u)","%1 %2"))
end
local function shortcutHint()
    if menu.capture then return "Press a key or mouse button   /   Del off   /   Esc cancel" end
    local hints={}
    if keys.menu then hints[#hints+1]=keyName(keys.menu).."   Menu" end
    if keys.music then hints[#hints+1]=keyName(keys.music).."   Music" end
    if keys.throw then hints[#hints+1]=keyName(keys.throw).."   Throw aim (hold)" end
    return #hints>0 and table.concat(hints,"       ") or "Choose shortcuts in Keybinds"
end
local function refresh()
    local t=themes[opt.theme]
    local bg,row,accent,ink,muted=color(t[1]),color(t[2]),color(t[3]),color(t[4]),color(t[5])
    panel.BackgroundColor3=color("FFFFFF")
    panelGlow.Color=ColorSequence.new(bg,row:Lerp(bg,.35))
    border.Color=accent
    headerStroke.Color=accent
    menu.sidebar.BackgroundColor3=bg:Lerp(row,.45)
    menu.planet.BackgroundColor3=color("FFFFFF")
    menu.ramp.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,ink),ColorSequenceKeypoint.new(.48,accent),ColorSequenceKeypoint.new(1,row)})
    menu.rim.Color=ink
    menu.satellite.BackgroundColor3=accent
    logoStroke.Color=ink
    for i,star in ipairs(menu.stars) do star.BackgroundColor3=i%2==0 and ink or accent end
    header.BackgroundColor3=color("FFFFFF")
    shine.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,row),
        ColorSequenceKeypoint.new(.46,bg:Lerp(accent,.22)),
        ColorSequenceKeypoint.new(1,accent:Lerp(bg,.34))
    })
    logo.BackgroundColor3=accent
    for j=1,2 do ears[j].BackgroundColor3=accent eyes[j].BackgroundColor3=bg end
    nose.BackgroundColor3=bg
    title.TextColor3=ink
    subtitle.TextColor3=accent
    navTitle.TextColor3=accent
    menu.settings.TextColor3=accent
    menu.heading.Text=menu.names[selected]
    menu.heading.TextColor3=ink
    menu.rail.BackgroundColor3=row:Lerp(accent,.16)
    menu.indicator.BackgroundColor3=accent
    local location=tabs[selected].Position.Y.Offset+10
    if menu.lastTab~=selected then
        menu.slide(menu.indicator,{Position=size(9,location)})
        menu.lastTab=selected
    end
    band.BackgroundColor3=row
    stripe.BackgroundColor3=accent
    detailLine.TextColor3=muted
    footer.TextColor3=menu.capture and accent or muted
    footer.Text=shortcutHint()
    hud.BackgroundColor3=bg
    close.BackgroundColor3=bg close.TextColor3=ink
    for j,bar in ipairs(meters) do
        bar.BackgroundColor3=accent
        bar.BackgroundTransparency=menu.muted and .75 or math.abs(4-j)*.09
    end
    muteButton.Text=menu.muted and "Unmute music" or "Mute music"
    muteButton.BackgroundColor3=menu.muted and accent or bg
    muteButton.TextColor3=menu.muted and bg or ink
    open.BackgroundColor3=accent open.TextColor3=bg
    unload.BackgroundColor3=row unload.TextColor3=muted
    divider.BackgroundColor3=row
    for i,b in ipairs(tabs) do
        local active=i==selected
        b.BackgroundColor3=active and bg:Lerp(accent,.21) or row
        b.BackgroundTransparency=active and 0 or .68
        b.Hint.TextColor3=active and ink or muted
        menu.tokens[i].BackgroundColor3=active and accent or bg
        b.Caption.TextColor3=active and ink or muted
        for _,pixel in ipairs(menu.icons[i]) do pixel.BackgroundColor3=active and bg or accent end
        pages[i].Visible=i==selected
        pages[i].ScrollBarImageColor3=accent
    end
    for _,item in ipairs(items) do
        item.bg.BackgroundColor3=row
        item.label.TextColor3=ink
        if item.description then item.description.TextColor3=muted end
        if not (item.swatch and item.value:IsFocused()) then item.value.Text=item.read() end
        local on=item.value.Text~="OFF"
        item.edge.BackgroundColor3=accent
        item.edge.BackgroundTransparency=item.knob and on and .08 or .8
        item.value.BackgroundColor3=on and (item.swatch and color(opt[item.swatch]) or accent) or bg
        item.value.TextColor3=on and bg or muted
        if item.knob then
            item.bg.BackgroundColor3=on and row:Lerp(accent,.075) or row
            item.knob.BackgroundColor3=on and bg or muted
            item.value.TextXAlignment=on and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
            if not on then item.value.Text="OFF   " end
            if item.last~=on then
                menu.slide(item.knob,{Position=size(on and 48 or 4,4)})
                item.last=on
            end
        elseif item.swatch then
            local tint=item.value.BackgroundColor3
            item.value.TextColor3=(.299*tint.R+.587*tint.G+.114*tint.B)>.53 and color("100B19") or color("FFFFFF")
        end
        for _,b in ipairs(item.extra) do b.BackgroundColor3=bg b.TextColor3=ink end
    end
    if menu.paintRoster then menu.paintRoster(bg,row,ink,muted,accent) end
    if menu.paintConfigs then menu.paintConfigs(bg,row,ink,muted,accent) end
end
local function showTab(i)
    if menu.cancelConfigDelete then menu.cancelConfigDelete() end
    menu.capture=nil
    selected=i
    qa.aimHeld=false
    qa.clearAim()
    refresh()
    local page=pages[i]
    if menu.pageTween then menu.pageTween:Cancel() menu.pageTween=nil end
    if menu.motion and panel.Visible then
        page.Position=size(222,220)
        menu.pageTween=game:GetService("TweenService"):Create(page,TweenInfo.new(.18,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),
            {Position=size(222,214)})
        menu.pageTween:Play()
    else page.Position=size(222,214) end
end
local function toggleMenu()
    menu.capture=nil
    panel.Visible=not panel.Visible
    open.Visible=not panel.Visible
    if panel.Visible then showTab(selected) else refresh() end
end
listen(close.Activated,toggleMenu)
listen(open.Activated,toggleMenu)
local function setMusic(on,quiet)
    menu.music(on)
    for j,bar in ipairs(meters) do
        local height=menu.muted and 4 or ({7,14,23,11,28,17,9})[j]
        local target={Size=size(4,height),Position=size(429+j*8,39-math.floor(height/2))}
        if menu.motion then
            game:GetService("TweenService"):Create(bar,TweenInfo.new(.12+.015*j,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),target):Play()
        else bar.Size=target.Size bar.Position=target.Position end
    end
    local count=menu.musicCount()
    if not quiet then notify(not menu.muted and "Music restored" or count==0 and "Mute on • Waiting for music" or ("Muted "..count.." music track"..(count~=1 and "s" or ""))) end
    refresh()
end
local function toggleMusic() setMusic(not menu.muted) end
listen(muteButton.Activated,toggleMusic)
for i,name in ipairs(menu.names) do
    local idx=i
    local position=({3,1,6,7,4,8,5,2,9})[idx]
    local y=position<=5 and 128+(position-1)*52 or 418+(position-6)*46
    local b=button(panel,"",17,y,168,44)
    b.Name=name
    menu.tokens[idx]=rect(b,9,7,30,30,9)
    local sub=textBox(b,menu.subtitles[idx],47,23,120,16,10)
    sub.Name="Hint"
    local caption=textBox(b,name,47,4,120,21,13,bold)
    caption.Name="Caption"
    b.AutoButtonColor=false
    menu.icons[idx]={}
    for line,bits in ipairs(menu.bitmaps[idx]) do
        local start
        for x=0,7 do
            local lit=x<7 and math.floor(bits/2^x)%2==1
            if lit and not start then start=x end
            if start and not lit then
                table.insert(menu.icons[idx],rect(menu.tokens[idx],8+start*2,6+line*2,(x-start)*2,2))
                start=nil
            end
        end
    end
    listen(b.MouseEnter,function() if selected~=idx then b.BackgroundTransparency=.16 end end)
    listen(b.MouseLeave,function() if selected~=idx then b.BackgroundTransparency=.68 end end)
    tabs[idx]=b
    local p=create("ScrollingFrame",panel,{Name="Page"..idx,Size=size(508,382),Position=size(222,214),ScrollBarThickness=3,BorderSizePixel=0,
        BackgroundTransparency=1,CanvasSize=size(0,0),ScrollingDirection=Enum.ScrollingDirection.Y})
    pages[idx]=p
    listen(b.Activated,function() showTab(idx) end)
end

local function row(page,name,read,action,swatch,step,switch)
    local p=pages[page]
    local y=p.CanvasSize.Y.Offset
    local bg=create("Frame",p,{Size=size(499,54),Position=size(0,y),BorderSizePixel=0})
    round(bg,11)
    p.CanvasSize=size(0,y+62)
    local hint=menu.details[name]
    local label=textBox(bg,name,17,hint and 6 or 0,step and 310 or 344,hint and 22 or 54,14,bold)
    local description=hint and textBox(bg,hint,17,27,350,20,11)
    local edge=rect(bg,4,13,3,28,2)
    local extra={}
    local value,knob
    if swatch then
        value=create("TextBox",bg,{Size=size(116,28),Position=size(369,13),Font=Enum.Font.Code,
            TextSize=14,BorderSizePixel=0,ClearTextOnFocus=false})
        round(value,6)
        listen(value.FocusLost,function()
            local hex=value.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
            if hex then opt[swatch]=hex:upper() opt.palette="Custom" else notify("Use six hex digits, e.g. FF233E") end
            refresh()
        end)
    elseif step then
        value=button(bg,"",363,13,85,28)
        for j,sign in ipairs({"-","+"}) do
            local b=button(bg,sign,j==1 and 328 or 454,13,31,28)
            extra[j]=b
            listen(b.Activated,function() action(j==1 and -1 or 1) refresh() end)
        end
        listen(value.Activated,function() action(0) refresh() end)
    else
        if switch then
            value=button(bg,"",411,13,72,28)
            value.TextSize=11
            value:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)
            knob=rect(value,4,4,20,20,10)
            local hit=create("TextButton",bg,{Text="",BackgroundTransparency=1,Size=size(405,54)})
            listen(hit.Activated,function() action() refresh() end)
        else
            value=button(bg,"",369,13,116,28)
        end
        listen(value.Activated,function() action() refresh() end)
    end
    items[#items+1]={edge=edge,description=description,bg=bg,label=label,value=value,read=read,extra=extra,swatch=swatch,knob=knob}
end
local function toggle(page,label,key,after)
    row(page,label,function() return opt[key] and "   ON" or "OFF" end,function()
        opt[key]=not opt[key]
        if after then after(opt[key]) end
    end,nil,nil,true)
end
local function cycle(page,label,key,values,after)
    row(page,label,function() return opt[key] end,function()
        local i=table.find(values,opt[key]) or 0
        opt[key]=values[i%#values+1]
        if after then after(opt[key]) end
    end)
end
local function step(page,label,key,amount,lo,hi,suffix)
    local base=opt[key]
    row(page,label,function() return opt[key]..suffix end,function(dir)
        opt[key]=dir==0 and base or math.clamp(opt[key]+dir*amount,lo,hi)
        if page==3 then opt.style="Custom" end
    end,nil,true)
end
toggle(1,"Player ESP","esp")
toggle(1,"Only confirmed Stalker","only")
toggle(1,"Early role reveal (dev)","early",function(on)
    if not on then qa.stalker=nil end
    qa.request()
    if on and not qa.remote then notify("Early role needs the native server bridge") end
end)
toggle(1,"Stalker proximity alert","alerts")
step(1,"Alert distance","radius",5,5,200," st")
step(1,"ESP distance","range",100,100,5000," st")
toggle(1,"Name and role","labels")
toggle(1,"Health","hp")
toggle(1,"Distance","showDistance")
toggle(1,"Through walls","through")
toggle(1,"Person of interest highlight","poi")
toggle(7,"Blackout protection","protect")
toggle(7,"Suppress power flash","flash")
local function staminaChanged(on)
    sprint(on)
    qa.request()
    if on and not qa.jumpFree and not qa.serverSprint then
        notify("Jump cost needs native Movement settings or server bridge")
    end
end
toggle(2,"Throw aimlock (hold key)","throwAim",function(on)
    if not on then qa.aimHeld=false qa.clearAim() end
end)
row(2,"Throw aimlock key",function() return menu.capture=="throw" and "Key / click" or keyName(keys.throw) end,
    function() qa.aimHeld=false qa.clearAim() if menu.capture=="throw" then menu.capture=nil else menu.capture="throw" end end)
toggle(2,"Infinite sprint + jump","sprint",staminaChanged)
qa.refresh=refresh
do
    local function feature(label,key,ack)
        row(2,label,function()
            if not opt[key] then return "OFF" end
            if not qa.remote then return "No bridge" end
            if qa.timeout then return "No reply" end
            if qa.waiting then return "Syncing" end
            if not qa.authorized then return "Restricted" end
            if qa.hooks and qa.hooks[key]==false then return "Unwired" end
            return ack() and "ON" or "Pending"
        end,function()
            opt[key]=not opt[key]
            qa.request()
            if opt[key] and not qa.remote then notify("Studio server session missing. Preferences saved until connected.") end
        end)
    end
    row(2,"Server connection",function() return "Retry" end,function()
        qa.retry,qa.timeout=0,false
        local previousRemote=qa.remote
        qa.sync()
        if qa.remote and previousRemote==qa.remote then qa.request() end
        if not qa.remote then notify("Server must start KittyUADevSession") end
    end)
    feature("No fall damage","noFall",function() return qa.noFall end)
    feature("Hitbox extender","extend",function() return qa.padding==opt.padding end)
    row(2,"Extra width / height per side",function() return opt.padding.." st" end,function(dir)
        opt.padding=dir==0 and 2 or math.clamp(opt.padding+dir,1,4)
        if opt.extend then qa.request() end
    end,nil,true)
end
toggle(8,"Auto wrestle","auto",function(on)
    if not on then release() else opt.ring=true notify("Start or accept a match to activate") end
end)
toggle(2,"Auto inner circle","ring",function(on) if not on then opt.ringFast=false end end)
toggle(2,"Turbo inner circle","ringFast",function(on) if on then opt.ring=true end end)
toggle(8,"Approach opponent","steer")
toggle(8,"Face opponent","aim")
toggle(8,"Match status on HUD","roster")
cycle(3,"Menu theme","theme",{"Sakura","Arctic","Matcha","Ember","Violet","Noir"})
cycle(3,"ESP style","style",{"Classic","Outline","Solid","Ghost","Tags"},function(v)
    opt.fill,opt.outline=styles[v][1],styles[v][2]
    if v=="Tags" then opt.labels=true end
end)
step(3,"Fill opacity","fill",5,0,100,"%")
step(3,"Outline opacity","outline",5,0,100,"%")
toggle(3,"Pulse Stalker fill","pulse")
cycle(4,"ESP palette","palette",{"Candy","Ice","Neon","Pearl","Lilac"},function(v)
    local p=palettes[v]
    opt.normal,opt.killer,opt.suspect,opt.rival=p[1],p[2],p[3],p[4]
end)
for _,pair in ipairs({{"Players","normal"},{"Confirmed Stalker","killer"},{"Suspect or fake","suspect"},{"Wrestling opponent","rival"},{"Person of interest","poiColor"}}) do
    local key=pair[2]
    row(4,pair[1],function() return "#"..opt[key] end,nil,key)
end
-- The People pin tracks the player across respawns and gives them a distinct highlight.
do
    local page=pages[5]
    local roster={}
    local rosterConnections={}
    -- Keep the selected profile and Clear button visible as the list scrolls.
    page.ScrollingEnabled=false
    local list=create("ScrollingFrame",page,{Name="Roster",Size=size(508,319),Position=size(0,63),
        BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=size(0,0),ScrollBarThickness=3,
        ScrollingDirection=Enum.ScrollingDirection.Y})
    local card=rect(page,0,0,499,56,10)
    local function portrait(parent,x,y,side)
        local image=create("ImageLabel",parent,{Name="ProfilePhoto",Position=size(x,y),Size=size(side,side),
            BackgroundTransparency=0,BorderSizePixel=0,Image="",Visible=false})
        round(image,side/2)
        return image
    end
    local photo=portrait(card,8,8,40)
    local heading=textBox(card,"Person of interest",12,5,247,22,14,bold)
    local hint=textBox(card,"Select a name to pin it here",12,27,248,21,12)
    local clear=button(card,"Clear",398,11,89,34)
    local empty=textBox(list,"No other players in this session",8,6,359,30,13)
    local mini=button(ui,"",14,105,234,52)
    mini.Visible=false
    local miniPhoto=portrait(mini,9,8,36)
    local miniName=textBox(mini,"",54,5,170,21,13,bold)
    local miniHandle=textBox(mini,"",54,25,170,20,12)
    local function displayProfile(mark)
        local pinned=mark~=nil
        local image=pinned and mark.UserId>0 and
            ("rbxthumb://type=AvatarHeadShot&id="..mark.UserId.."&w=100&h=100") or ""
        if photo.Image~=image then
            photo.Image=image
            miniPhoto.Image=image
        end
        photo.Visible=image~=""
        miniPhoto.Visible=photo.Visible
        local x=photo.Visible and 58 or 12
        heading.Position=size(x,5)
        hint.Position=size(x,27)
        heading.Size=size(388-x,22)
        hint.Size=size(388-x,21)
        heading.Text=pinned and mark.DisplayName or "Person of interest"
        hint.Text=pinned and ("@"..mark.Name) or "Select a name to pin it here"
        clear.Visible=pinned
        mini.Visible=pinned and not panel.Visible
        miniName.Position=size(photo.Visible and 54 or 12,5)
        miniHandle.Position=size(photo.Visible and 54 or 12,25)
        miniName.Text=pinned and mark.DisplayName or ""
        miniHandle.Text=pinned and ("@"..mark.Name) or ""
    end
    function menu.paintRoster(bg,row,ink,muted,accent)
        local mark=menu.pinned
        displayProfile(mark)
        card.BackgroundColor3=row
        photo.BackgroundColor3=bg
        heading.TextColor3=accent
        hint.TextColor3=ink
        clear.TextColor3=bg
        clear.BackgroundColor3=accent
        mini.BackgroundColor3=accent
        miniPhoto.BackgroundColor3=row
        miniName.TextColor3=bg
        miniHandle.TextColor3=bg
        list.ScrollBarImageColor3=accent
        empty.TextColor3=muted
        for _,entry in ipairs(roster) do
            local chosen=mark==entry.player
            entry.button.BackgroundColor3=chosen and accent or row
            entry.label.TextColor3=chosen and bg or ink
            entry.handle.TextColor3=chosen and bg or muted
            entry.tag.TextColor3=chosen and bg or muted
            entry.tag.Text=chosen and "PINNED" or "Pin"
        end
    end
    local function clearRoster()
        for _,c in ipairs(rosterConnections) do c:Disconnect() end
        for _,entry in ipairs(roster) do entry.button:Destroy() end
        roster={} rosterConnections={}
    end
    local function populate(leaving)
        clearRoster()
        if menu.pinned==leaving then menu.pinned=nil end
        local people=Players:GetPlayers()
        table.sort(people,function(a,b) return a.Name:lower()<b.Name:lower() end)
        for _,person in ipairs(people) do
            if person~=me and person~=leaving then
                local p=person
                local y=#roster*56
                local b=button(list,"",0,y,499,50)
                local label=textBox(b,p.DisplayName,12,4,387,22,13,bold)
                local handle=textBox(b,"@"..p.Name,12,25,387,20,12)
                local tag=textBox(b,"Pin",409,0,78,50,12,bold)
                tag.TextXAlignment=Enum.TextXAlignment.Right
                roster[#roster+1]={button=b,label=label,handle=handle,tag=tag,player=p}
                rosterConnections[#rosterConnections+1]=b.Activated:Connect(function()
                    if menu.pinned==p then menu.pinned=nil else menu.pinned=p end
                    refresh()
                end)
            end
        end
        empty.Visible=#roster==0
        list.CanvasSize=size(0,56*#roster)
        refresh()
    end
    menu.clearRoster=clearRoster
    listen(clear.Activated,function() menu.pinned=nil refresh() end)
    listen(mini.Activated,function() panel.Visible=true open.Visible=false showTab(5) end)
    listen(Players.PlayerAdded,function() populate() end)
    listen(Players.PlayerRemoving,populate)
    populate()
end

do
    row(3,"Menu animation",function() return menu.motion and "ON" or "OFF" end,
        function() menu.motion=not menu.motion end)
    for _,action in ipairs({{"menu","Show / hide menu"},{"music","Mute / unmute"},{"people","Person of interest"},{"clear","Clear pin"},{"ring","Toggle inner circle"},{"turbo","Toggle turbo circle"},{"stamina","Toggle free stamina"},{"throw","Hold throw aimlock"}}) do
        local name=action[1]
        row(6,action[2],function() return menu.capture==name and "Key / click" or keyName(keys[name]) end,
            function() qa.aimHeld=false qa.clearAim() if menu.capture==name then menu.capture=nil else menu.capture=name end end)
    end
    row(6,"Side mouse buttons",function() return "Help" end,function()
        menu.capture=nil
        notify("Select an action and press a side button. If nothing registers, Roblox needs that button mapped to a key.")
    end)
    row(6,"Default shortcuts",function() return "Reset" end,function()
        menu.capture=nil
        qa.aimHeld=false qa.clearAim()
        for name,key in pairs(defaults) do keys[name]=key end
        notify("Shortcuts reset")
    end)
    listen(UIS.WindowFocusReleased,function()
        qa.aimHeld=false qa.clearAim()
        if menu.capture then menu.capture=nil refresh() end
    end)
    listen(UIS.InputBegan,function(input,processed)
        if not alive or UIS:GetFocusedTextBox() then return end
        local key=menu.inputKey(input)
        if menu.capture and key==Enum.KeyCode.Escape then menu.capture=nil refresh() return end
        if not key or key==Enum.KeyCode.Unknown then return end
        if processed and not menu.sideNames[key.Name] and key~=Enum.KeyCode.F13 and key~=Enum.KeyCode.F14 then return end
        if menu.capture then
            if key==Enum.KeyCode.Delete then
                keys[menu.capture]=nil
                menu.capture=nil
                refresh()
                notify("Shortcut disabled")
                return
            end
            if key==Enum.KeyCode.Return or key==Enum.KeyCode.Tab or key==Enum.KeyCode.Slash then
                notify("Choose a different key") return
            end
            for name,other in pairs(keys) do
                if name~=menu.capture and key==other then notify("Already bound to "..name) return end
            end
            keys[menu.capture]=key menu.capture=nil
            refresh()
        elseif key==keys.throw then
            qa.aimHeld=true
        elseif key==keys.ring then
            opt.ring=not opt.ring
            if not opt.ring then opt.ringFast=false end
            refresh()
        elseif key==keys.turbo then
            opt.ringFast=not opt.ringFast
            if opt.ringFast then opt.ring=true end
            refresh()
        elseif key==keys.stamina then
            opt.sprint=not opt.sprint
            staminaChanged(opt.sprint)
            refresh()
        elseif key==keys.menu then toggleMenu()
        elseif key==keys.music then toggleMusic()
        elseif key==keys.people then
            if panel.Visible and selected==5 then toggleMenu()
            else panel.Visible=true open.Visible=false showTab(5) end
        elseif key==keys.clear and menu.pinned then menu.pinned=nil refresh() notify("Pin cleared") end
    end)
    listen(UIS.InputEnded,function(input)
        if keys.throw and menu.inputKey(input)==keys.throw then
            qa.aimHeld=false
            qa.clearAim()
        end
    end)
end
-- Config profiles: only explicit settings, never session role data or player identities.
do
    local Http=game:GetService("HttpService")
    local page=pages[9]
    local cfg={slot=1,bank={version=1,slots={},auto=0},storage="Session",deleteArmed=false}
    local fileName="KittyHubUA-Configs-v1.json"
    local persistent=type(readfile)=="function" and type(writefile)=="function"
    local cache=pg:FindFirstChild("KittyUA_ConfigCache")
    if not cache then cache=create("StringValue",pg,{Name="KittyUA_ConfigCache"}) end
    local limits={padding={1,4},range={100,5000},radius={5,200},fill={0,100},outline={0,100}}
    local hexFields={normal=true,killer=true,suspect=true,rival=true,poiColor=true}
    local bannedKeys={Unknown=true,Delete=true,Escape=true,Return=true,Tab=true,Slash=true}
    local function validName(name)
        if type(name)~="string" then return nil end
        local clean=name:match("^%s*(.-)%s*$")
        if #clean<1 or #clean>24 or not clean:match("^[%w _%-]+$") then return nil end
        return clean
    end
    local function snapshot()
        local data={version=1,options={},keys={},menu={muted=menu.muted,motion=menu.motion}}
        for k in pairs(defaultOpt) do data.options[k]=opt[k] end
        for k in pairs(defaults) do data.keys[k]=keys[k] and keys[k].Name or false end
        return data
    end
    local function normalize(data)
        if type(data)~="table" or data.version~=1 or type(data.options)~="table"
            or type(data.keys)~="table" or type(data.menu)~="table" then return nil end
        local result={version=1,options={},keys={},menu={}}
        for k,base in pairs(defaultOpt) do
            local value=data.options[k]
            if value==nil then value=base end
            if type(value)~=type(base) then return nil end
            if limits[k] then
                if value~=value or value==math.huge or value==-math.huge then return nil end
                value=math.clamp(math.floor(value+.5),limits[k][1],limits[k][2])
            elseif hexFields[k] then
                if not value:match("^%x%x%x%x%x%x$") then return nil end
                value=value:upper()
            elseif k=="theme" and not themes[value] then return nil
            elseif k=="style" and value~="Custom" and not styles[value] then return nil
            elseif k=="palette" and value~="Custom" and not palettes[value] then return nil end
            result.options[k]=value
        end
        if result.options.ringFast then result.options.ring=true end
        local used={}
        for name,base in pairs(defaults) do
            local value=data.keys[name]
            if value==nil then value=base.Name end
            if value~=false then
                if type(value)~="string" or #value>50 or bannedKeys[value] then return nil end
                local ok,key=pcall(menu.decodeKey,value)
                if not ok or not key or key.Name~=value or used[value] then return nil end
                used[value]=true
            end
            result.keys[name]=value
        end
        for _,field in ipairs({"muted","motion"}) do
            local value=data.menu[field]
            if value==nil then value=field=="motion" end
            if type(value)~="boolean" then return nil end
            result.menu[field]=value
        end
        return result
    end
    local function decode(text,max)
        if type(text)~="string" or #text==0 or #text>max then return nil end
        local ok,data=pcall(function() return Http:JSONDecode(text) end)
        return ok and data or nil
    end
    local function decodeBank(raw)
        local data=decode(raw,65000)
        if type(data)~="table" or data.version~=1 or type(data.slots)~="table" then return nil end
        local bank={version=1,slots={},auto=0}
        for i=1,5 do
            local entry=data.slots[tostring(i)] or data.slots[i]
            if type(entry)=="table" then
                local name=validName(entry.name)
                local saved=normalize(entry.data)
                if name and saved then bank.slots[tostring(i)]={name=name,data=saved} end
            end
        end
        if type(data.auto)=="number" and data.auto>=1 and data.auto<=5 and data.auto%1==0
            and bank.slots[tostring(data.auto)] then bank.auto=data.auto end
        return bank
    end
    local function persist()
        local ok,raw=pcall(function() return Http:JSONEncode(cfg.bank) end)
        if not ok then return false end
        if cache and cache:IsA("StringValue") then cache.Value=raw end
        if persistent then
            local saved=pcall(writefile,fileName,raw)
            cfg.storage=saved and "Device" or "Session (file unavailable)"
        end
        return true
    end
    if cache and cache:IsA("StringValue") then cfg.bank=decodeBank(cache.Value) or cfg.bank end
    if persistent then
        local ok,raw=pcall(readfile,fileName)
        local disk=ok and decodeBank(raw)
        -- Session cache is newer if a previous disk write failed.
        if disk and not (cache and cache:IsA("StringValue") and decodeBank(cache.Value)) then cfg.bank=disk end
        if disk then cfg.storage="Device" end
    end
    local function apply(data)
        local nextConfig=normalize(data)
        if not nextConfig then return false end
        -- Stop any held action before changing bindings, and resync native costs/roles.
        qa.aimHeld=false
        qa.clearAim()
        release()
        menu.capture=nil
        for k in pairs(defaultOpt) do opt[k]=nextConfig.options[k] end
        for k in pairs(defaults) do
            local name=nextConfig.keys[k]
            keys[k]=name~=false and menu.decodeKey(name) or nil
        end
        if not opt.early then qa.stalker=nil end
        sprint(opt.sprint)
        qa.request()
        menu.motion=nextConfig.menu.motion
        if menu.muted~=nextConfig.menu.muted then setMusic(nextConfig.menu.muted,true) end
        refresh()
        return true
    end
    local function factory(preset)
        local data=snapshot()
        if preset=="Defaults" then
            for k,v in pairs(defaultOpt) do data.options[k]=v end
            for k,v in pairs(defaults) do data.keys[k]=v.Name end
            data.menu={muted=false,motion=true}
            return data
        end
        -- Visual presets leave all gameplay and shortcut settings alone.
        for _,k in ipairs({"theme","palette","style","fill","outline","normal","killer","suspect","rival","poiColor","pulse"}) do
            data.options[k]=defaultOpt[k]
        end
        if preset=="Minimal" then
            data.options.style="Outline"
            data.options.fill=0
            data.options.hp=false
            data.options.showDistance=false
            data.options.pulse=false
        elseif preset=="Neon" then
            data.options.theme="Violet"
            data.options.palette="Neon"
            local p=palettes.Neon
            data.options.normal,data.options.killer,data.options.suspect,data.options.rival=p[1],p[2],p[3],p[4]
            data.options.pulse=true
        end
        return data
    end

    -- Keep the nine-tab layout compact, with a scrollable management panel.
    page.CanvasSize=size(0,435)
    local statusLine=textBox(page,"",3,0,369,24,11,bold)
    local slots=rect(page,0,28,499,41,10)
    local slotButtons={}
    local nameBox=create("TextBox",page,{Name="ProfileName",Position=size(0,77),Size=size(499,34),
        Font=font,TextSize=13,BorderSizePixel=0,ClearTextOnFocus=false,PlaceholderText="Profile name",Text=""})
    round(nameBox,8)
    local save=button(page,"Save",0,119,161,34)
    local load=button(page,"Load",169,119,161,34)
    local erase=button(page,"Delete",338,119,161,34)
    local auto=button(page,"Auto-load: OFF",0,161,499,34)
    local presets=textBox(page,"PRESETS",3,204,369,20,11,bold)
    local factoryButtons={}
    for i,name in ipairs({"Sakura","Minimal","Neon"}) do
        local preset=name
        local b=button(page,name,(i-1)*169,227,161,33)
        factoryButtons[#factoryButtons+1]=b
        listen(b.Activated,function()
            if apply(factory(preset)) then notify(preset.." preset applied") end
        end)
    end
    local resetButton=button(page,"Restore defaults",0,269,499,34)
    listen(resetButton.Activated,function()
        cfg.deleteArmed=false
        if apply(factory("Defaults")) then notify("Default settings restored • Profiles kept") end
    end)
    local export=button(page,"Export current",0,311,245,34)
    local import=button(page,"Import + apply",253,311,246,34)
    local codeBox=create("TextBox",page,{Name="ProfileCode",Position=size(0,353),Size=size(499,68),
        Font=Enum.Font.Code,TextSize=11,BorderSizePixel=0,ClearTextOnFocus=false,MultiLine=true,
        TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
        PlaceholderText="Paste a config code or copy an exported one",Text=""})
    round(codeBox,8)
    local function current()
        return cfg.bank.slots[tostring(cfg.slot)]
    end
    local function choose(i)
        cfg.slot=i
        cfg.deleteArmed=false
        local entry=current()
        nameBox.Text=entry and entry.name or "Profile "..i
        refresh()
    end
    function menu.cancelConfigDelete() cfg.deleteArmed=false end
    function menu.paintConfigs(bg,row,ink,muted,accent)
        local entry=current()
        local count=0
        for _ in pairs(cfg.bank.slots) do count=count+1 end
        statusLine.Text=cfg.storage.." storage  •  "..count.."/5 profiles"
        statusLine.TextColor3=muted
        presets.TextColor3=accent
        slots.BackgroundColor3=row
        for i,b in ipairs(slotButtons) do
            local chosen=cfg.slot==i
            local exists=cfg.bank.slots[tostring(i)]~=nil
            b.Text=tostring(i)..(exists and "  •" or "")
            b.BackgroundColor3=chosen and accent or bg
            b.TextColor3=chosen and bg or ink
        end
        for _,box in ipairs({nameBox,codeBox}) do
            box.BackgroundColor3=row
            box.TextColor3=ink
            box.PlaceholderColor3=muted
        end
        for _,b in ipairs({save,load,erase,auto,export,import,resetButton}) do
            b.BackgroundColor3=row
            b.TextColor3=ink
        end
        for _,b in ipairs(factoryButtons) do b.BackgroundColor3=row b.TextColor3=ink end
        save.BackgroundColor3=accent save.TextColor3=bg
        load.TextColor3=entry and ink or muted
        erase.Text=cfg.deleteArmed and "Confirm delete" or "Delete"
        erase.TextColor3=entry and (cfg.deleteArmed and color("FF7999") or ink) or muted
        auto.Text=cfg.bank.auto==cfg.slot and "Auto-load: ON" or "Auto-load: OFF"
        if cfg.bank.auto==cfg.slot then auto.BackgroundColor3=accent auto.TextColor3=bg end
    end
    for i=1,5 do
        local slot=i
        local b=button(slots,tostring(i),6+(i-1)*98,5,95,31)
        slotButtons[i]=b
        listen(b.Activated,function() choose(slot) end)
    end
    listen(save.Activated,function()
        local name=validName(nameBox.Text)
        if not name then notify("Name must use 1–24 letters, numbers, spaces, - or _") return end
        cfg.bank.slots[tostring(cfg.slot)]={name=name,data=snapshot()}
        cfg.deleteArmed=false
        persist()
        choose(cfg.slot)
        notify("Saved "..name)
    end)
    listen(load.Activated,function()
        local entry=current()
        if not entry then notify("This slot is empty") return end
        cfg.deleteArmed=false
        if apply(entry.data) then notify("Loaded "..entry.name) else notify("Unsupported config") end
    end)
    listen(erase.Activated,function()
        if not current() then notify("This slot is empty") return end
        if not cfg.deleteArmed then cfg.deleteArmed=true
            task.delay(4,function() if alive and cfg.deleteArmed then cfg.deleteArmed=false refresh() end end)
            refresh() return end
        cfg.bank.slots[tostring(cfg.slot)]=nil
        if cfg.bank.auto==cfg.slot then cfg.bank.auto=0 end
        persist()
        choose(cfg.slot)
        notify("Profile deleted")
    end)
    listen(auto.Activated,function()
        if not current() then notify("Save this slot first") return end
        cfg.bank.auto=cfg.bank.auto==cfg.slot and 0 or cfg.slot
        cfg.deleteArmed=false
        persist()
        refresh()
        notify(cfg.bank.auto==0 and "Auto-load disabled" or "Auto-load set to slot "..cfg.slot)
    end)
    listen(export.Activated,function()
        local ok,raw=pcall(function() return Http:JSONEncode(snapshot()) end)
        if ok then codeBox.Text=raw notify("Config ready to copy") else notify("Export failed") end
    end)
    listen(import.Activated,function()
        if apply(decode(codeBox.Text,12000)) then notify("Imported config • Save it to keep it") else notify("Invalid or unsupported config code") end
    end)
    if cfg.bank.auto~=0 then
        choose(cfg.bank.auto)
        local entry=current()
        if entry and apply(entry.data) then notify("Auto-loaded "..entry.name) end
    else choose(1) end
end

refresh()


local drag,dragOrigin,touch
local function place(x,y)
    local view=ui.AbsoluteSize
    if view.X<1 or view.Y<1 then return end
    local factor=math.min(1,(view.X-12)/744,(view.Y-12)/660)
    scale.Scale=math.max(.1,factor)
    x=math.clamp(x or (view.X-744*factor)/2,0,math.max(0,view.X-744*factor))
    y=math.clamp(y or (view.Y-660*factor)/2,0,math.max(0,view.Y-660*factor))
    panel.Position=size(x,y)
end
place()
listen(ui:GetPropertyChangedSignal("AbsoluteSize"),function() place() end)
local grab=create("Frame",panel,{BackgroundTransparency=1,Size=size(440,85),Active=true})
listen(grab.InputBegan,function(i)
    if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
        drag=i.Position
        touch=i.UserInputType==Enum.UserInputType.Touch and i or nil
        dragOrigin=panel.Position
    end
end)
listen(UIS.InputChanged,function(i)
    if not drag or (touch and i~=touch) or (not touch and i.UserInputType~=Enum.UserInputType.MouseMovement) then return end
    local d=i.Position-drag
    place(dragOrigin.X.Offset+d.X,dragOrigin.Y.Offset+d.Y)
end)
listen(UIS.InputEnded,function(i)
    if i==touch or i.UserInputType==Enum.UserInputType.MouseButton1 then drag=nil touch=nil end
end)
local function display()
    local myRoot=root(me.Character)
    if confirmed and not confirmedPlayer then confirmedPlayer=Players:GetPlayerFromCharacter(confirmed) end
    if confirmed and confirmedPlayer and confirmedPlayer.Character then confirmed=confirmedPlayer.Character end
    if confirmed and not confirmed:IsDescendantOf(workspace) and confirmedPlayer then confirmed=nil end
    local stalker=activeStalker()
    local who=stalker and Players:GetPlayerFromCharacter(stalker) or (opt.early and qa.authorized and qa.stalker) or confirmedPlayer
    local target=root(stalker)
    local distance=target and myRoot and math.floor((target.Position-myRoot.Position).Magnitude+.5)
    local identity=who and (who.DisplayName..(not stalker and " · respawning" or "")) or stalker and stalker.Name
    local evidence="Stalker  /  unconfirmed"
    if not identity then
        local count=0
        for c in pairs(suspects) do
            if c:IsDescendantOf(workspace) and not decoys[c] then count=count+1 end
        end
        if count>0 then evidence=evidence.." · "..count.." suspect"..(count==1 and "" or "s") end
    end
    local early=opt.early and qa.authorized and qa.stalker and qa.stalker~=confirmedPlayer
    local selfRole=me:GetAttribute("MyRole")=="Stalker"
    local message=selfRole and "You are the Stalker" or identity and ((early and "Early stalker  /  " or "Stalker  /  ")..identity..(distance and "  ·  "..distance.." st" or "")) or (opt.early and not qa.authorized and "Early reveal / bridge unavailable" or evidence)
    local accent=color(themes[opt.theme][3])
    roleLine.Text=message
    roleLine.TextColor3=identity and color(opt.killer) or accent
    local stamina=me:GetAttribute("Stamina")
    local energy=opt.sprint and ((qa.serverSprint or qa.sprintFree and qa.jumpFree) and "Sprint + jump free"
        or qa.sprintFree and "Sprint free / jump pending" or "Stamina pending")
        or type(stamina)=="number" and ("STA "..math.floor(stamina)) or "Stamina normal"
    detailLine.Text=status..(opt.protect and status~="Normal" and " protected" or "").."   /   "..energy.."   /   "..tostring(assist)
    local warning=opt.esp and opt.alerts and not selfRole and distance and distance<=opt.radius and hum(stalker) and hum(stalker).Health>0
    local fight=opt.auto and opt.roster and me.Character and me.Character:GetAttribute("Wrestle")
    local bar=warning and message or os.clock()<expires and notice
        or qa.aimHeld and opt.throwAim and qa.aimStatus
        or qa.ringActive and opt.roster and ("Inner circle  /  "..assist)
        or fight and ("Wrestle  /  "..tostring(assist))
    hud.Visible=not not bar
    hudText.Text=bar or ""
    hudText.TextColor3=warning and color(opt.killer) or accent
end

-- Keep ESP independent of render-step assists and stale per-character instances.
do
    local nextTick,nextSync,nextWarning=0,0,0
    local function report(err)
        if os.clock()<nextWarning then return end
        nextWarning=os.clock()+5
        warn("[UA visuals] "..tostring(err))
    end
    listen(me.CharacterAdded,function()
        nextTick,nextSync=0,0
        if ui.Parent==pg then ui.Enabled=true end
        if opt.early or opt.noFall or opt.extend or opt.sprint then qa.request() end
    end)
    listen(Run.Heartbeat,function()
        local now=os.clock()
        if not alive or now<nextTick then return end
        nextTick=now+.1
        if now>=nextSync then
            nextSync=now+1
            local group=RS:FindFirstChild("Remotes")
            local roles=group and group:FindFirstChild("Roles")
            qa.bindRoles(roles and roles:IsA("RemoteEvent") and roles or nil)
            local ok,err=pcall(qa.sync)
            if not ok then report(err) end
        end
        local camera=workspace.CurrentCamera
        local mine=root(me.Character)
        local origin=mine and mine.Position or camera and camera.CFrame.Position
        if origin then
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=me then
                    local ok,err=pcall(updateOne,p,origin)
                    if not ok then
                        pcall(discardMarker,p)
                        report(err)
                    end
                end
            end
        end
        local ok,err=pcall(display)
        if not ok then report(err) end
    end)
end

local function finish(destroy)
    if not alive then return end
    alive=false
    menu.music(false)
    menu.clearRoster()
    qa.aimHeld=false
    qa.clearAim()
    opt.sprint,opt.early,opt.noFall,opt.extend=false,false,false,false
    qa.request()
    if qa.connection then qa.connection:Disconnect() end
    qa.bindRoles(nil)
    Run:UnbindFromRenderStep(id)
    for _,conn in ipairs(links) do conn:Disconnect() end
    resetFight()
    sprint(false)
    releaseLight()
    for p in pairs(markers) do forget(p) end
    folder:Destroy()
    if destroy then ui:Destroy() end
end
local function shutdown() finish(true) end
stop.OnInvoke=shutdown
listen(unload.Activated,shutdown)
listen(ui.Destroying,function() finish(false) end)
local elapsed=.1
Run:BindToRenderStep(id,Enum.RenderPriority.Camera.Value+2,function(dt)
    if not alive then return end
    lightStep()
    if panel.Visible then
        for i,star in ipairs(menu.stars) do
            star.BackgroundTransparency=menu.motion and .32+.28*math.sin(os.clock()*2.4+i*2) or .18
        end
        menu.orbit.Rotation=menu.motion and -14+5*math.sin(os.clock()*.65) or -14
        shine.Rotation=menu.motion and 16+12*math.sin(os.clock()*.8) or 16
        border.Transparency=menu.motion and (.10+.12*(1+math.sin(os.clock()*2))*.5) or .12
    end
    -- Always sample the shared ring UI independently of the wrestle toggle.
    local ok,active=pcall(ringStep,me.Character)
    qa.ringActive=ok and active or false
    if not ok then
        if opt.ring then
            opt.ring,opt.ringFast=false,false
            notify("Inner circle paused · check console")
            warn("[UA ring] "..tostring(active))
            refresh()
        end
    end
    if qa.ringActive then
        release()
    elseif opt.auto then
        local success,err=pcall(matchStep,dt)
        if not success then
            opt.auto=false
            resetFight()
            assist="Manual"
            notify("Auto wrestle paused · check console")
            warn("[UA] "..tostring(err))
            refresh()
        end
    else
        release()
        assist="Manual"
    end
    local aimOK,aimErr=pcall(qa.throwStep,dt,qa.ringActive)
    if not aimOK then
        opt.throwAim,qa.aimHeld=false,false
        qa.clearAim()
        notify("Throw aim paused · check console")
        warn("[UA aim] "..tostring(aimErr))
        refresh()
    end
    elapsed=elapsed+dt
    if elapsed>=.1 then
        elapsed=0
        sprint(opt.sprint)
    end
end)

