-- Headless regression harness. Run from the repository root with texlua or Lua 5.3+.
-- This checks actual extracted functions and the two native modules with mocked
-- Roblox services. It does not replace two-client Roblox Studio playtesting.
assert(loadfile("unwanted_affection.lua"))
local file=assert(io.open("unwanted_affection.lua","r"))
local source=file:read("*a")
file:close()
local count=0
local function check(value,description)
    assert(value,description)
    count=count+1
end
local function section(first,last)
    local i=assert(source:find(first,1,true))
    local j=assert(source:find(last,i+1,true))
    return source:sub(i,j-1)
end
local function run(code,env)
    return assert(load(code,"=UA regression","t",setmetatable(env,{__index=_G})))()
end
math.clamp=math.clamp or function(x,a,b) return math.max(a,math.min(b,x)) end
math.round=math.round or function(x) return x<0 and math.ceil(x-.5) or math.floor(x+.5) end

local V={}
local function vec(x,y,z)
    return setmetatable({X=x,Y=y,Z=z or 0,_type=z and "Vector3" or "Vector2"},V)
end
V.__add=function(a,b) return vec(a.X+b.X,a.Y+b.Y,a.Z+b.Z) end
V.__sub=function(a,b) return vec(a.X-b.X,a.Y-b.Y,a.Z-b.Z) end
V.__mul=function(a,b) return vec(a.X*b,a.Y*b,a.Z*b) end
V.__index=function(v,k)
    if k=="Magnitude" then return math.sqrt(v.X^2+v.Y^2+v.Z^2) end
    if k=="Unit" then return v*(1/v.Magnitude) end
    if k=="Dot" then return function(a,b) return a.X*b.X+a.Y*b.Y+a.Z*b.Z end end
end
local function kind(v) return type(v)=="table" and v._type or type(v) end
local function signal()
    local list={}
    return {
        Connect=function(_,fn)
            local item={fn=fn,live=true}
            list[#list+1]=item
            return {Disconnect=function() item.live=false end}
        end,
        Fire=function(_,...) for _,item in ipairs(list) do if item.live then item.fn(...) end end end
    }
end
local function item(class,name,parent)
    local attrs={}
    local o={_type="Instance",Name=name,Parent=parent,Destroying=signal(),Class=class}
    function o:IsA(k) return k==class end
    function o:SetAttribute(k,v) attrs[k]=v end
    function o:GetAttribute(k) return attrs[k] end
    function o:Destroy() self.Destroying:Fire() self.Parent=nil end
    function o:IsDescendantOf(node) return self.Parent==node or self.Parent and self.Parent.IsDescendantOf and self.Parent:IsDescendantOf(node) end
    return o
end

do
    local now,rs,group=0,{},{}
    function rs:FindFirstChild(k) if k=="Remotes" then return group else return self[k] end end
    function group:FindFirstChild(k) return self[k] end
    local function bridge()
        local x=item("RemoteEvent","KittyUADevSession",rs)
        x.calls=0
        x.OnClientEvent=signal()
        function x:FireServer() self.calls=self.calls+1 end
        local connect=x.OnClientEvent.Connect
        function x.OnClientEvent:Connect(fn)
            local h=connect(self,fn)
            h.Connected=true
            return h
        end
        return x
    end
    local qa,players={},{}
    local opt={sprint=false,early=true,noFall=true,extend=true,padding=2}
    run(section("function qa.request()","local confirmed,opponent"),{
        RS=rs,qa=qa,opt=opt,alive=true,typeof=kind,Players=players,os={clock=function() return now end}
    })
    qa.sync()
    check(not qa.remote,"missing bridge cannot acknowledge")
    local first=bridge()
    group.KittyUADevSession=first
    qa.sync()
    qa.sync()
    check(first.calls==1,"late nested bridge connected once")
    now=3
    qa.sync()
    check(first.calls==2 and qa.timeout,"retry after no response")
    local who=item("Player","A",players)
    first.OnClientEvent:Fire("Snapshot",{Authorized=true,NoFall=true,HitboxPadding=2,Stalker=who})
    check(qa.noFall and qa.padding==2 and qa.stalker==who and not qa.timeout,"acknowledged preferences")
    local nextRemote=bridge()
    rs.KittyUADevSession=nextRemote
    qa.sync()
    first.OnClientEvent:Fire("Snapshot",{Authorized=true,NoFall=true,Stalker=who})
    check(nextRemote.calls==1 and not qa.noFall and not qa.stalker,"old session detached")
    nextRemote.OnClientEvent:Fire("Snapshot",{Authorized=false,Stalker=who})
    check(not qa.authorized and not qa.stalker,"denied snapshot cannot reveal")
    rs.KittyUADevSession,group.KittyUADevSession=nil,nil
    qa.sync()
    check(not qa.remote and not qa.authorized and not qa.noFall and qa.padding==0,"removed session clears state")
end

do
    local studio,existing,starts=false,false,0
    local runService={IsStudio=function() return studio end}
    local storage={FindFirstChild=function() return existing end}
    local stub={WaitForChild=function(_,name) return name end}
    local env=setmetatable({game={GetService=function(_,name)
        return name=="RunService" and runService or storage
    end},script={Parent=stub}}, {__index=_G})
    function env.require(name)
        if name=="UnwantedAffectionDevServer" then return function()
            starts=starts+1
            existing=true
            return {}
        end end
        assert(name=="UnwantedAffectionSession")
        return assert(loadfile("studio/UnwantedAffectionSession.lua","t",env))()
    end
    local start=assert(loadfile("studio/UnwantedAffectionStart.server.lua","t",env))
    start()
    check(starts==0,"no automatic startup outside Studio")
    studio=true
    start()
    check(starts==1,"Studio starts the shared server session")
    start()
    check(starts==1,"existing session is preserved")
end

-- Ring mode, actual UI coordinates (including offset frames), native relative
-- input, and lifecycle guards. Exercise all three labels even though the ring
-- code now intentionally does not depend on role strings.
do
    local focusOff,focusOn,minigame=signal(),signal(),signal()
    local board={Enabled=true,IsA=function(_,c) return c=="ScreenGui" end}
    local ring={Visible=true,Parent=board,AbsolutePosition=vec(300,420),AbsoluteSize=vec(120,120),IsA=function(_,c) return c=="GuiObject" end}
    local cursor={Visible=true,Parent=board,AbsolutePosition=vec(504,491),AbsoluteSize=vec(12,12),IsA=ring.IsA}
    function board:FindFirstChild(name) return name=="Ring" and ring or name=="Cursor" and cursor end
    local mouseDelta
    local config={Ambush={CursorSpeed=2.2}}
    local delta={IsA=function(_,c) return c=="BindableEvent" end,Fire=function(_,v) mouseDelta=v end}
    local native={FindFirstChild=function() return delta end,GetAttribute=function() return true end}
    local opt={ring=true,ringFast=false}
    local ws={CurrentCamera={},GetAttribute=function() return false end}
    local c={}
    local env={
        pg={FindFirstChild=function() return board end},workspace=ws,
        me={GetAttributeChangedSignal=function() return minigame end,GetAttribute=function() return true end},
        hum=function(character) return character and {Health=100} end,root=function(character) return character end,
        UIS={WindowFocusReleased=focusOff,WindowFocused=focusOn,MouseBehavior="Default",GetFocusedTextBox=function() end},
        listen=function(s,f) s:Connect(f) end,native=function() return native end,
        Vector2={new=vec},Enum={MouseBehavior={LockCenter="LockCenter"}},
        game={GetService=function() return {MenuIsOpen=false} end},
        menu={},opt=opt,config=config
    }
    local ringStep,ringEvent=run(section("local virtualMouse","local function resetFight()").."\nreturn ringStep,ringEvent",env)
    for _,role in ipairs({"Grabber","Victim","Wrestle"}) do
        ringEvent("Minigame",role)
        mouseDelta=nil
        check(ringStep(c) and mouseDelta and mouseDelta.X<0,role.." recenters")
    end
    ringStep(c)
    local regular=mouseDelta.Magnitude
    opt.ringFast=true
    ringStep(c)
    check(mouseDelta.Magnitude>regular,"turbo stronger than standard")
    for _,speed in ipairs({.5,1,2.2,4,8}) do
        config.Ambush.CursorSpeed=speed
        for _,offset in ipairs({35,90,150,330}) do
            for _,turbo in ipairs({false,true}) do
                opt.ringFast=turbo
                cursor.AbsolutePosition=vec(354+offset,474-offset*.35)
                local old=(cursor.AbsolutePosition+cursor.AbsoluteSize*.5-ring.AbsolutePosition-ring.AbsoluteSize*.5).Magnitude
                for n=1,60 do
                    mouseDelta=nil
                    ringStep(c)
                    if not mouseDelta then break end
                    cursor.AbsolutePosition=cursor.AbsolutePosition+mouseDelta*speed
                end
                local distance=(cursor.AbsolutePosition+cursor.AbsoluteSize*.5-ring.AbsolutePosition-ring.AbsoluteSize*.5).Magnitude
                check(distance<old and distance<=math.max(turbo and 6 or 14,speed*.8),"stable convergence")
            end
        end
    end
    cursor.AbsolutePosition=vec(550,500)
    ringEvent("MinigameEnd")
    mouseDelta=nil
    check(ringStep(c) and mouseDelta==nil,"end event stops correction immediately")
    board.Enabled=false
    check(ringStep(c)==false,"hidden board releases ring")
    board.Enabled=true
    check(ringStep(c) and mouseDelta~=nil,"next visible grab works")
    mouseDelta=nil
    focusOff:Fire()
    check(ringStep(c) and mouseDelta==nil,"focus loss pauses")
    focusOn:Fire()
    opt.ring=false
    check(ringStep(c) and mouseDelta==nil,"manual toggle does not generate input")
end

do
    local config={Movement={SprintDrain=12,JumpCost=7,RollCost=10,DodgeCost=8}}
    local qa={}
    local sprint=run(section("local drainTable","-- Throw targeting:").."\nreturn sprint",{config=config,qa=qa})
    sprint(true)
    check(config.Movement.SprintDrain==0 and config.Movement.JumpCost==0 and qa.sprintFree and qa.jumpFree,"free sprint and jump")
    check(config.Movement.RollCost==10 and config.Movement.DodgeCost==8,"unrelated costs unchanged")
    config.Movement.JumpCost=9
    sprint(true)
    sprint(false)
    check(config.Movement.SprintDrain==12 and config.Movement.JumpCost==9,"restores latest native costs")
    local old=config.Movement
    sprint(true)
    config.Movement={SprintDrain=5,JumpStaminaCost=4}
    sprint(true)
    check(old.SprintDrain==12 and old.JumpCost==9 and config.Movement.JumpStaminaCost==0,"replacement config restored and re-applied")
    sprint(false)
    check(config.Movement.SprintDrain==5 and config.Movement.JumpStaminaCost==4,"replacement restored")
    config.Movement={SprintDrain=3}
    sprint(true)
    check(qa.sprintFree and not qa.jumpFree,"missing jump cost reported honestly")
    sprint(false)
end

do
    local players,world={},{}
    local a=item("Player","A",players)
    a.DisplayName="A"
    local b=item("Player","B",players)
    b.DisplayName="B"
    function players:GetPlayerFromCharacter(c) return c==a.Character and a or c==b.Character and b or nil end
    local qa={authorized=true}
    local env={Players=players,workspace=world,typeof=kind,qa=qa,opt={early=true}}
    local event,active,classify=run(section("local function model(c)","local function flat")..
        section("local confirmed,opponent","local lastPress").."\nreturn roleEvent,activeStalker,classify",env)
    event("StalkerIs",a)
    a.Character=item("Model","A",world)
    check(active()==a.Character,"role before spawn")
    a.Character=item("Model","A2",world)
    check(active()==a.Character,"role follows respawn")
    b.Character=item("Model","B",world)
    function b.Character:FindFirstChild() return nil end
    event("Suspect",b.Character)
    check(classify(b.Character)=="SUSPECT","suspect remains unconfirmed")
    event("FakeKnife",b.Character)
    check(classify(b.Character)=="FAKE KNIFE","decoy has its own label")
    event("FakeGone",b.Character)
    check(classify(b.Character)=="SUSPECT","decoy clears independently")
    event("NotSuspect",b.Character)
    check(classify(b.Character)=="","suspect cleared")
    event("FakeKnife",b.Character)
    check(active()==a.Character,"decoys cannot override confirmation")
    event("StalkerIs",b.Character)
    event("StalkerLost",a.Character)
    check(active()==b.Character,"late loss for old identity ignored")
    qa.stalker=a
    check(active()==a.Character,"server reassignment takes priority")
    event("End")
    check(active()==nil,"end clears both sources")
end

do
    local RS={FindFirstChild=function() end}
    local Players={PlayerRemoving=signal()}
    local Run={IsServer=function() return true end,IsStudio=function() return false end}
    local allowed=item("Player","Tester",Players)
    local denied=item("Player","Guest",Players)
    local stalker=item("Player","Stalker",Players)
    local allow=true
    local remote
    local env={typeof=kind,game={GetService=function(_,name) return ({ReplicatedStorage=RS,Players=Players,RunService=Run})[name] end},
        Instance={new=function(class)
            remote=item(class,"",nil)
            remote.OnServerEvent=signal()
            remote.packets={}
            function remote:FireClient(p,action,payload) assert(action=="Snapshot") self.packets[p]=payload end
            return remote
        end}}
    local create=assert(loadfile("studio/UnwantedAffectionDevServer.lua","t",setmetatable(env,{__index=_G})))()
    env.Vector3={new=vec}
    local api=create(function(p) return p==allowed and allow end)
    remote.OnServerEvent:Fire(allowed,"Preferences",false,false,true,2)
    check(not remote.packets[allowed].Hooks.noFall and not remote.packets[allowed].Hooks.extend,"no hooks advertised at startup")
    local fall=api.BindFallDamage()
    check(remote.packets[allowed].NoFall and fall(allowed,8)==0,"late fall registration acknowledges saved preference")
    local hit=api.BindHitbox()
    check(remote.packets[allowed].HitboxPadding==2 and hit(allowed,vec(3,3,3)).X==7,"late hit registration")
    api.SetStalker(stalker)
    remote.OnServerEvent:Fire(allowed,"Preferences",true,true)
    check(remote.packets[allowed].Stalker==stalker and remote.packets[allowed].Authorized,"late request reveals server-confirmed role")
    remote.OnServerEvent:Fire(denied,"Preferences",true,true)
    check(not remote.packets[denied].Authorized and remote.packets[denied].Stalker==nil,"guest receives no secret role")
    check(api.Cost(allowed,"Sprint",8)==0 and api.Cost(allowed,"Jump",4)==0,"server sprint and jump free")
    check(api.Cost(allowed,"Roll",9)==9 and api.Cost(denied,"Jump",4)==4,"other costs and guests unaffected")
    local size=vec(4,5,6)
    check(api.FallDamage(allowed,20)==20 and api.HitboxSize(allowed,size)==size,"off by default")
    remote.OnServerEvent:Fire(allowed,"Preferences",true,true,true,2)
    remote.OnServerEvent:Fire(denied,"Preferences",true,true,true,4)
    local box=api.HitboxSize(allowed,size)
    check(box.X==8 and box.Y==9 and box.Z==6,"hitbox changes lateral axes only")
    check(api.FallDamage(allowed,20)==0 and api.FallDamage(denied,20)==20,"fall permission")
    check(api.HitboxSize(denied,size)==size,"unauthorized query unchanged")
    check(remote.packets[allowed].NoFall and remote.packets[allowed].HitboxPadding==2,"acknowledgement")
    allow=false
    check(api.FallDamage(allowed,20)==20 and api.HitboxSize(allowed,size)==size,"permission revocation")
    allow=true
    for _,bad in ipairs({-1,5,math.huge,0/0,"4"}) do
        remote.OnServerEvent:Fire(allowed,"Preferences",true,true,"true",bad)
        check(api.HitboxSize(allowed,size)==size and api.FallDamage(allowed,20)==20,"invalid assist parameters")
    end
    remote.OnServerEvent:Fire(allowed,"Preferences",false,false)
    check(api.FallDamage(allowed,20)==20 and api.HitboxSize(allowed,size)==size,"legacy reset")
    check(api.Cost(allowed,"Jump",4)==4 and remote.packets[allowed].Stalker==nil,"disable clears server benefits")
    remote.OnServerEvent:Fire(allowed,"Preferences",true,true)
    api.EndRound()
    check(remote.packets[allowed].Stalker==nil,"round end clears role")
    api.SetStalker(stalker)
    Players.PlayerRemoving:Fire(stalker)
    check(remote.packets[allowed].Stalker==nil,"departed stalker cleared")
    allow=false
    check(api.Cost(allowed,"Sprint",8)==8,"permission rechecked at cost time")
    api.EndRound()
    check(remote.packets[allowed].Authorized==false,"revoked permissions no longer receive state")
    api.Destroy()
    check(remote.Parent==nil,"remote destroyed")
end

do
    local pg={FindFirstChild=function() end}
    local player=item("Player","Local")
    function player:WaitForChild() return pg end
    local other=item("Player","Other")
    local ws={Raycast=function() end}
    local character=item("Model","Thrower",ws)
    local targetModel=item("Model","Target",ws)
    function targetModel:FindFirstChildOfClass() return {Health=100} end
    player.Character=character
    other.Character=targetModel
    local Players={LocalPlayer=player,GetPlayerFromCharacter=function(_,c) if c==targetModel then return other end end}
    local objects={}
    local env={typeof=kind,workspace=ws,game={GetService=function(_,n) return n=="Players" and Players or {IsClient=function() return true end} end},
        Instance={new=function(class)
            local o=item(class)
            if class=="BindableEvent" then o.Event=signal() function o:Fire(...) self.Event:Fire(...) end end
            objects[class]=o
            return o
        end},
        RaycastParams={new=function() return {} end},Enum={RaycastFilterType={Exclude="Exclude"}}}
    local callback=0
    local create=assert(loadfile("studio/UnwantedAffectionNativeClient.lua","t",setmetatable(env,{__index=_G})))()
    local api=create(function(v) callback=callback+v.X end)
    local delta=objects.BindableEvent
    delta:Fire(vec(24,4))
    check(callback==0,"native ring inactive")
    api.SetRingActive(true)
    delta:Fire(vec(24,4))
    delta:Fire(vec(1000,0))
    check(callback==24,"native delta forwarded and oversized input rejected")
    local original=vec(0,0,1)
    local part=item("BasePart","Torso",targetModel)
    part.Position=vec(1,0,10)
    objects.ObjectValue.Value=part
    check(api.AimDirection(vec(0,0,0),original)==original,"no aim outside throw")
    api.SetThrowActive(true)
    local aimed=api.AimDirection(vec(0,0,0),original)
    check(aimed.X>0 and math.abs(aimed.Magnitude-1)<.001,"native aim direction retains magnitude")
    ws.Raycast=function() return {} end
    check(api.AimDirection(vec(0,0,0),original)==original,"blocked throw retains normal direction")
    api.SetThrowActive(false)
    check(objects.ObjectValue.Value==nil,"clears target at throw end")
    api.Destroy()
    check(objects.Folder.Parent==nil,"native bridge tears down")
end

-- Actual marker update logic: a pinned person is independent of general ESP,
-- follows the current character, and clears immediately on the next update.
do
    local ws={}
    local first=item("Model","One",ws)
    local second=item("Model","Two",ws)
    local part={Position=vec(10,0,0)}
    local health={Health=100,MaxHealth=100}
    local p={Character=first,DisplayName="Pinned"}
    function first:FindFirstChild() return nil end
    second.FindFirstChild=first.FindFirstChild
    local folder,pg={Parent=ws},{}
    local h={hl={Parent=folder},tag={Parent=pg},label={},info={}}
    h.label.Parent,h.info.Parent=h.tag,h.tag
    local repairs=0
    local markers={[p]=h}
    local opt={poi=true,poiColor="FF63CB",esp=false,through=true,range=150,fill=0,outline=0,
        labels=false,normal="FFFFFF",showDistance=true,hp=true}
    local menu={pinned=p}
    local update=run(section("local function updateOne","-- Palette and highlight style").."\nreturn updateOne",{
        folder=folder,pg=pg,discardMarker=function(who) markers[who]=nil end,
        marker=function(who)
            repairs=repairs+1
            h.hl.Parent,h.tag.Parent,h.label.Parent,h.info.Parent=folder,pg,h.tag,h.tag
            markers[who]=h
            return h
        end,
        root=function() return part end,hum=function() return health end,workspace=ws,markers=markers,opt=opt,menu=menu,
        activeStalker=function() end,classify=function() return "","normal" end,color=function(hex) return hex end,
        nativeTint=function() end,restoreOutline=function() end,Enum={HighlightDepthMode={AlwaysOnTop="top",Occluded="hidden"}}
    })
    update(p,vec(0,0,0))
    check(h.hl.Enabled and h.hl.OutlineColor=="FF63CB" and h.label.Text:find("POI"),"POI independent of ESP")
    p.Character=second
    update(p,vec(0,0,0))
    check(h.hl.Adornee==second,"POI follows replacement character")
    h.tag.Parent=nil
    update(p,vec(0,0,0))
    check(repairs==1 and h.tag.Enabled,"removed nameplate recreated")
    h.hl.Parent=nil
    update(p,vec(0,0,0))
    check(repairs==2 and h.hl.Enabled,"removed highlight recreated")
    h.label.Parent=nil
    update(p,vec(0,0,0))
    update(p,vec(0,0,0))
    check(repairs==3,"missing label repaired exactly once")
    menu.pinned=nil
    update(p,vec(0,0,0))
    check(not h.hl.Enabled and not h.tag.Enabled,"clearing pin disables independent marker")
    menu.pinned=p
    health.Health=0
    update(p,vec(0,0,0))
    check(not h.hl.Enabled,"dead target not highlighted")
end

-- Actual throw selection and cancellation without a Roblox renderer.
do
    local Players={}
    local clearLine=true
    local ws={Raycast=function() if not clearLine then return {} end end,GetAttribute=function() return false end}
    local function character(name,position)
        local c=item("Model",name,ws)
        local part=item("BasePart","UpperTorso",c)
        part.Position=position
        function c:FindFirstChild(n) if n=="UpperTorso" then return part end end
        return c,part
    end
    local me=item("Player","Me",Players)
    local a=item("Player","One",Players)
    local b=item("Player","Two",Players)
    local ap,bp
    me.Character=character("Me",vec(0,0,0))
    a.Character,ap=character("One",vec(3,0,30))
    b.Character,bp=character("Two",vec(0,0,20))
    me:SetAttribute("InRound",true)
    function Players:GetPlayers() return {me,a,b} end
    function Players:GetPlayerFromCharacter(c)
        if c==a.Character then return a elseif c==b.Character then return b end
    end
    local cf={Position=vec(0,0,0),LookVector=vec(0,0,1)}
    function cf:Lerp(next) return next end
    local camera={CFrame=cf,CameraType="Custom",WorldToViewportPoint=function() return {},true end}
    ws.CurrentCamera=camera
    local target=item("ObjectValue","ThrowTarget")
    local bridge=item("Folder","KittyUANative")
    bridge:SetAttribute("ThrowActive",true)
    function bridge:FindFirstChild() return target end
    local qa={aimHeld=true}
    local opt={throwAim=true}
    local env={
        qa=qa,opt=opt,native=function() return bridge end,menu={},me=me,Players=Players,workspace=ws,focused=true,
        hum=function() return {Health=100} end,root=function() end,UIS={GetFocusedTextBox=function() end},
        game={GetService=function() return {MenuIsOpen=false} end},RaycastParams={new=function() return {} end},
        Enum={RaycastFilterType={Exclude="Exclude"},CameraType={Scriptable="Scriptable"}},
        CFrame={lookAt=function() return cf end}
    }
    run(section("do\n    local params=RaycastParams.new()","-- Hold only blackout-related properties."),env)
    qa.throwStep(.016,false)
    check(target.Value==bp,"closest crosshair target selected")
    qa.clearAim()
    env.menu.pinned=a
    qa.throwStep(.016,false)
    check(target.Value==ap,"selected pin preferred")
    clearLine=false
    qa.throwStep(.016,false)
    check(target.Value==nil,"walls prevent aim")
    clearLine=true
    qa.throwStep(.016,false)
    qa.aimHeld=false
    qa.throwStep(.016,false)
    check(target.Value==nil,"hold-key release clears aim")
    qa.aimHeld=true
    bridge:SetAttribute("ThrowActive",false)
    qa.throwStep(.016,false)
    check(target.Value==nil,"native throw inactive")
    bridge:SetAttribute("ThrowActive",true)
    qa.throwStep(.016,true)
    check(target.Value==nil,"ring and throw assist do not overlap")
end

-- Config profiles exercise the actual serialization/sanitization and apply code.
do
    local original=run(section("local opt={","local config,bridge").."\nreturn opt",{})
    local opt,defaultOpt={},{}
    for k,v in pairs(original) do opt[k]=v defaultOpt[k]=v end
    local keycodes={}
    for _,name in ipairs({"RightShift","M","P","Backspace","T","F6","F7","F8","G","Delete"}) do keycodes[name]={Name=name} end
    local keys={menu=keycodes.RightShift,music=keycodes.M,people=keycodes.P,clear=keycodes.Backspace,
        throw=keycodes.T,ring=keycodes.F6,turbo=keycodes.F7,stamina=keycodes.F8}
    local defaults={}
    for k,v in pairs(keys) do defaults[k]=v end
    local menu={motion=false,muted=true,pinned="session-only",capture="throw"}
    local cfg={bank={version=1,slots={},auto=0},storage="Session"}
    local cache={Value="",IsA=function(_,c) return c=="StringValue" end}
    local decoded={}
    local writes={}
    local log={release=0,request=0,refresh=0,clear=0}
    local qa={aimHeld=true,stalker="old role"}
    function qa.clearAim() log.clear=log.clear+1 end
    function qa.request() log.request=log.request+1 end
    local env={
        opt=opt,defaultOpt=defaultOpt,keys=keys,defaults=defaults,menu=menu,qa=qa,cfg=cfg,cache=cache,
        Enum={KeyCode=keycodes},themes={Sakura={},Violet={}},styles={Classic={},Outline={}},
        palettes={Candy={},Neon={"B8FF62","FF1537","FFC22E","43CBFF"}},
        Http={JSONDecode=function(_,raw) return decoded[raw] end,JSONEncode=function(_,data) decoded.encoded=data return "encoded" end},
        persistent=true,fileName="KittyHubUA-Configs-v1.json",
        validName=nil,writefile=function(path,raw) writes[path]=raw end,
        sprint=function(on) log.sprint=on end,release=function() log.release=log.release+1 end,
        refresh=function() log.refresh=log.refresh+1 end,setMusic=function(on) menu.muted=on end
    }
    menu.mouseKeys={}
    run(section("function menu.decodeKey","local function keyName"),env)
    local definitions=section("    local limits={","    if cache and cache:IsA(\"StringValue\") then cfg.bank")
    local applyCode=section("    local function apply(data)","    -- Keep the nine-tab layout compact")
    local snapshot,normalize,validName,decodeBank,persist,apply,factory=run(
        definitions..applyCode.."\nreturn snapshot,normalize,validName,decodeBank,persist,apply,factory",env)
    opt.throwAim=true
    opt.sprint=true
    opt.ring=true
    opt.ringFast=true
    opt.poiColor="ff90ca"
    keys.throw=keycodes.G
    keys.music=nil
    local saved=snapshot()
    check(saved.options.throwAim and saved.options.sprint and saved.options.ringFast,"config saves requested assist settings")
    check(saved.keys.throw=="G" and saved.keys.music==false,"config saves keybind and disabled sentinel")
    check(saved.menu.muted and not saved.menu.motion and saved.menu.pinned==nil,"config keeps music/motion without target data")
    local clean=normalize(saved)
    check(clean and clean.options.poiColor=="FF90CA","validated uppercase color")
    saved.options.ring=false
    check(normalize(saved).options.ring,"turbo keeps ring enabled")
    saved.options.range=999999
    check(normalize(saved).options.range==5000,"range bounded")
    saved.options.range=math.huge
    check(normalize(saved)==nil,"non-finite range rejected")
    saved.options.range=800
    saved.options.theme="bogus"
    check(normalize(saved)==nil,"invalid theme rejected")
    saved.options.theme="Sakura"
    saved.options.poiColor="not-a-color"
    check(normalize(saved)==nil,"invalid hex rejected")
    saved.options.poiColor="FF90CA"
    saved.keys.throw="F6"
    check(normalize(saved)==nil,"duplicate binding rejected")
    saved.keys.throw="Delete"
    check(normalize(saved)==nil,"reserved binding rejected")
    saved.keys.throw="G"
    check(normalize({version=2})==nil,"unknown schema rejected")
    check(validName("  Custom pink  ")=="Custom pink" and not validName("../escape"),"valid names and path text rejected")
    opt.throwAim=false
    opt.sprint=false
    keys.throw=keycodes.T
    menu.muted=false
    check(apply(saved) and opt.throwAim and opt.sprint and keys.throw==keycodes.G and keys.music==nil,"load restores settings")
    check(menu.muted and not menu.motion and not qa.aimHeld and menu.capture==nil and qa.stalker==nil,"load restores UI and clears held state")
    check(log.request==1 and log.release==1 and log.clear==1 and log.sprint,"load calls existing action cleanup and native sync")
    check(menu.pinned=="session-only","load does not persist or replace person of interest")
    local before=opt.theme
    saved.options.theme="broken"
    check(not apply(saved) and opt.theme==before,"invalid import leaves live state untouched")
    saved.options.theme="Sakura"
    local neon=factory("Neon")
    check(neon.options.throwAim and neon.options.sprint and neon.keys.throw=="G" and neon.options.theme=="Violet","visual preset preserves assist and keybinds")
    local reset=factory("Defaults")
    check(not reset.options.throwAim and not reset.options.sprint and reset.keys.throw=="T" and not reset.menu.muted,"reset restores factory defaults")
    decoded.bank={version=1,slots={["1"]={name="Pink",data=saved},["2"]={name="bad/",data=saved},["9"]={name="Outside",data=saved}},auto=2}
    local bank=decodeBank("bank")
    check(bank and bank.slots["1"] and not bank.slots["2"] and not bank.slots["9"] and bank.auto==0,"bank rejects invalid/out-of-range profiles and invalid autoload")
    decoded.bank.auto=1
    check(decodeBank("bank").auto==1,"autoload persists for existing slot")
    cfg.bank=bank
    check(persist() and cache.Value=="encoded" and cfg.storage=="Device" and writes[env.fileName]=="encoded","save writes fixed file and session cache")
    env.writefile=function() error("unavailable") end
    check(persist() and cfg.storage=="Session (file unavailable)" and cache.Value=="encoded","file failure preserves session config")
end
print("UA regression checks passed: "..count)
