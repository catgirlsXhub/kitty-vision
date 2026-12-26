-- Headless regression harness. Run from the repository root with texlua or Lua 5.3+.
-- This checks actual extracted functions and the two native modules with mocked
-- Roblox services. It does not replace two-client Roblox Studio playtesting.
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
    local api=create(function(p) return p==allowed and allow end)
    api.SetStalker(stalker)
    remote.OnServerEvent:Fire(allowed,"Preferences",true,true)
    check(remote.packets[allowed].Stalker==stalker and remote.packets[allowed].Authorized,"late request reveals server-confirmed role")
    remote.OnServerEvent:Fire(denied,"Preferences",true,true)
    check(not remote.packets[denied].Authorized and remote.packets[denied].Stalker==nil,"guest receives no secret role")
    check(api.Cost(allowed,"Sprint",8)==0 and api.Cost(allowed,"Jump",4)==0,"server sprint and jump free")
    check(api.Cost(allowed,"Roll",9)==9 and api.Cost(denied,"Jump",4)==4,"other costs and guests unaffected")
    remote.OnServerEvent:Fire(allowed,"Preferences",false,false)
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
    local h={hl={},tag={},label={},info={}}
    local markers={[p]=h}
    local opt={poi=true,poiColor="FF63CB",esp=false,through=true,range=150,fill=0,outline=0,
        labels=false,normal="FFFFFF",showDistance=true,hp=true}
    local menu={pinned=p}
    local update=run(section("local function updateOne","-- Palette and highlight style").."\nreturn updateOne",{
        root=function() return part end,hum=function() return health end,workspace=ws,markers=markers,opt=opt,menu=menu,
        activeStalker=function() end,classify=function() return "","normal" end,color=function(hex) return hex end,
        nativeTint=function() end,restoreOutline=function() end,Enum={HighlightDepthMode={AlwaysOnTop="top",Occluded="hidden"}}
    })
    update(p,vec(0,0,0))
    check(h.hl.Enabled and h.hl.OutlineColor=="FF63CB" and h.label.Text:find("POI"),"POI independent of ESP")
    p.Character=second
    update(p,vec(0,0,0))
    check(h.hl.Adornee==second,"POI follows replacement character")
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
print("UA regression checks passed: "..count)
