-- Kitty Hub X   /   Unwanted Affection   /   1.1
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
    protect=true,flash=true,sprint=false,auto=false,ring=true,steer=true,aim=true,
    alerts=true,radius=55,roster=true,pulse=false
}
local config,bridge
local confirmed,opponent,matchId
local closedMatch
local suspects,decoys,markers={},{},{}
local status,assist,notice,expires="Waiting for round","Manual","",0
local function notify(msg)
    notice,expires=msg,os.clock()+3.5
end
local function resetRoles()
    confirmed=nil
    suspects,decoys={},{}
    notice,expires="",0
end
local function roleEvent(action,data)
    local c=model(data)
    if action=="End" or action=="Reveal" then
        resetRoles()
    elseif action=="StalkerIs" and c then
        confirmed=c
        suspects[c],decoys[c]=nil,nil
        local who=Players:GetPlayerFromCharacter(c)
        notify("Stalker confirmed  ·  "..(who and who.DisplayName or c.Name))
    elseif action=="StalkerLost" then
        confirmed=nil
        notice,expires="",0
    elseif action=="FakeKnife" and c then decoys[c]=true
    elseif action=="FakeGone" and c then decoys[c]=nil
    elseif action=="Suspect" and c then suspects[c]=true
    elseif action=="NotSuspect" and c then suspects[c]=nil end
end
local function classify(c)
    if c==confirmed then return "STALKER","killer" end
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
-- AmbushClient samples deltas at Input + 1 and writes the shaken virtual
-- cursor in viewport pixels. Our Camera + 2 step sees that result each frame.
-- Use relative input only, leaving the native ring, scoring and camera alone.
local ringRole,virtualMouse
local focused=true
local retryAt=0
local function ringEvent(action,role)
    if action=="Minigame" then
        ringRole=role
        retryAt=0
    elseif action=="MinigameEnd" then
        ringRole=false
    end
end
listen(UIS.WindowFocusReleased,function() focused=false end)
listen(UIS.WindowFocused,function() focused=true end)

local function moveRing(dx,dy)
    if os.clock()<retryAt then return false end
    if virtualMouse==nil then
        local ok,v=pcall(function() return UIS:CreateVirtualInput() end)
        virtualMouse=ok and v or false
    end
    if virtualMouse then
        local ok=pcall(function() virtualMouse:SendMouseDelta(Vector2.new(dx,dy)) end)
        if ok then return true end
        -- A focus or system-overlay restriction must stop this input.
        retryAt=os.clock()+.15
        return false
    end
    -- Some desktop clients expose relative movement instead of VirtualInput.
    if type(mousemoverel)=="function" then
        local ok,result=pcall(mousemoverel,dx,dy)
        if ok and result~=false then return true end
    end
    retryAt=os.clock()+.5
    return false
end

local function ringStep(c)
    if not opt.ring then assist="Ring manual" return end
    local board=pg:FindFirstChild("AmbushGame")
    local camera=workspace.CurrentCamera
    local h=hum(c)
    if not board or not board.Enabled or not me:GetAttribute("Minigame")
        or not camera or not h or h.Health<=0 or not root(c)
        or (ringRole~=nil and ringRole~="Wrestle") or c:GetAttribute("Ambush") then
        assist="Waiting for ring" return
    end
    local ring=board:FindFirstChild("Ring")
    local cursor=board:FindFirstChild("Cursor")
    if not ring or not cursor or not ring.Visible or not cursor.Visible then
        assist="Waiting for ring" return
    end
    if not focused or UIS:GetFocusedTextBox() or UIS.MouseBehavior~=Enum.MouseBehavior.LockCenter
        or game:GetService("GuiService").MenuIsOpen or workspace:GetAttribute("Cutscene") then
        assist="Ring paused" return
    end
    if type(isrbxactive)=="function" then
        local ok,active=pcall(isrbxactive)
        if not ok or not active then assist="Ring paused" return end
    end
    local screen=camera.ViewportSize
    local pos=cursor.Position
    local radius=ring.Size.X.Offset*.5
    if screen.X<=0 or screen.Y<=0 or radius<=0 or pos.X.Scale~=0 or pos.Y.Scale~=0 then
        assist="Waiting for ring" return
    end
    local x=screen.X*.5-pos.X.Offset
    local y=screen.Y*.5-pos.Y.Offset
    local distance=math.sqrt(x*x+y*y)
    -- Ignore tiny noise near center. Read again after every correction since
    -- the kick animation overwrites movement for a short time.
    if distance<=math.clamp(radius*.14,4,14) then assist="Ring centered" return end
    local settings=config and config.Ambush
    local speed=tonumber(settings and settings.CursorSpeed) or 2.2
    if speed<=0 then assist="Ring paused" return end
    local gain=math.min(.72/speed,180/distance)
    local dx,dy=math.floor(x*gain+.5),math.floor(y*gain+.5)
    if moveRing(dx,dy) then
        assist=distance>radius and "Recentering" or "Tracking ring"
    else
        assist="Ring input unavailable"
    end
end
local function resetFight()
    ringRole=false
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
local function connectRemotes(remotes)
    local function connectOne(obj)
        if not obj:IsA("RemoteEvent") then return end
        if obj.Name=="Roles" then listen(obj.OnClientEvent,roleEvent)
        elseif obj.Name=="Wrestle" then listen(obj.OnClientEvent,wrestleEvent)
        elseif obj.Name=="Ambush" then listen(obj.OnClientEvent,ringEvent) end
    end
    listen(remotes.ChildAdded,connectOne)
    for _,obj in ipairs(remotes:GetChildren()) do connectOne(obj) end
end
local function loadPart(obj)
    if obj.Name=="Remotes" then connectRemotes(obj)
    elseif (obj.Name=="GameConfig" or obj.Name=="InputBridge") and obj:IsA("ModuleScript") then
        task.spawn(function()
            local ok,lib=pcall(require,obj)
            if not alive or not ok or type(lib)~="table" then return end
            if obj.Name=="GameConfig" then config=lib else bridge=lib end
        end)
    end
end
listen(RS.ChildAdded,loadPart)
for _,o in ipairs(RS:GetChildren()) do loadPart(o) end
listen(me.CharacterRemoving,resetFight)
listen(me:GetAttributeChangedSignal("InRound"),function()
    if not me:GetAttribute("InRound") then closedMatch=nil resetFight() resetRoles() end
end)
local wrestleParams=RaycastParams.new()
wrestleParams.FilterType=Enum.RaycastFilterType.Exclude
wrestleParams.RespectCanCollide=true
local function matchStep(dt)
    local c=me.Character
    local phase=c and c:GetAttribute("Wrestle")
    if opt.auto and (phase=="Attacker" or phase=="Victim") then
        release()
        ringStep(c)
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

-- Keep normal jump, roll and dodge costs. Release only changes we still own.
local drainTable,oldDrain
local function sprint(on)
    local m=config and config.Movement
    if drainTable and (not on or drainTable~=m) then
        if drainTable.SprintDrain==0 then pcall(function() drainTable.SprintDrain=oldDrain end) end
        drainTable,oldDrain=nil,nil
    end
    if on and not drainTable and m and type(m.SprintDrain)=="number" then
        local old=m.SprintDrain
        if pcall(function() m.SprintDrain=0 end) then drainTable,oldDrain=m,old end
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
local function forget(p)
    local m=markers[p]
    if m then restoreOutline(m) m.hl:Destroy() m.tag:Destroy() markers[p]=nil end
    local c=p.Character
    if c then
        if confirmed==c then confirmed=nil end
        if opponent==c then resetFight() end
        suspects[c],decoys[c]=nil,nil
    end
end
listen(Players.PlayerRemoving,forget)
local function updateOne(p,origin)
    local c=p.Character
    local part=root(c)
    local h=hum(c)
    local m=markers[p]
    local d=part and origin and (origin-part.Position).Magnitude
    local show=d and d<=opt.range and h and h.Health>0 and c:IsDescendantOf(workspace)
        and opt.esp and (not opt.only or c==confirmed)
    if not show then
        if m then restoreOutline(m) m.hl.Enabled=false m.tag.Enabled=false end
        return
    end
    m=m or marker(p)
    local role,key=classify(c)
    local tint=color(opt[key])
    nativeTint(m,c,tint)
    local hl,tag=m.hl,m.tag
    hl.Adornee=c
    hl.DepthMode=opt.through and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
    hl.FillColor=tint
    hl.OutlineColor=tint
    local pulse=key=="killer" and opt.pulse and .13*(1+math.sin(6*os.clock())) or 0
    hl.FillTransparency=math.clamp(1-opt.fill/100-pulse,0,1)
    hl.OutlineTransparency=1-opt.outline/100
    hl.Enabled=opt.fill>0 or opt.outline>0
    tag.Adornee=c:FindFirstChild("Head") or part
    tag.AlwaysOnTop=opt.through
    tag.Enabled=opt.labels
    if opt.labels then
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
    Sakura={"171420","241C2E","FF91BD","FFF1F8","C5ADC4"},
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
local panel=create("Frame",ui,{Size=size(390,453),Position=UDim2.new(0,22,.5,-226),BorderSizePixel=0,Active=true})
round(panel,16)
local scale=create("UIScale",panel,{Scale=1})
local border=create("UIStroke",panel,{Thickness=1.2,Transparency=.44})
local title=textBox(panel,"KITTY  /  X",19,11,130,24,17,bold)
local subtitle=textBox(panel,"UNWANTED AFFECTION",19,36,260,18,11,bold)
local function button(parent,str,x,y,w,h)
    local b=create("TextButton",parent,{Text=str,Size=size(w,h),Position=size(x,y),TextSize=13,Font=bold,BorderSizePixel=0})
    round(b,8)
    return b
end
local close=button(panel,"Hide",312,15,60,34)
local open=button(ui,"K / X",14,62,61,36)
open.Visible=false
local function toggleMenu()
    panel.Visible=not panel.Visible
    open.Visible=not panel.Visible
end
listen(close.Activated,toggleMenu)
listen(open.Activated,toggleMenu)
listen(UIS.InputBegan,function(input,processed)
    if not processed and input.KeyCode==Enum.KeyCode.RightShift and not UIS:GetFocusedTextBox() then toggleMenu() end
end)
local hud=create("Frame",ui,{AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,9),Size=size(320,34),BorderSizePixel=0,BackgroundTransparency=.08})
round(hud,10)
local hudText=textBox(hud,"",8,0,304,34,13,bold)
hudText.TextXAlignment=Enum.TextXAlignment.Center
local band=create("Frame",panel,{Size=size(354,54),Position=size(18,65),BorderSizePixel=0})
round(band,10)
local roleLine=textBox(band,"",12,5,330,22,14,bold)
local detailLine=textBox(band,"",12,27,330,20,12)
local footer=textBox(panel,"Right Shift   /   Show or hide",19,416,235,29,12)
local unload=button(panel,"Unload",288,415,84,30)
local tabs,pages,items={},{},{}
local selected=1
local function refresh()
    local t=themes[opt.theme]
    local bg,row,accent,ink,muted=color(t[1]),color(t[2]),color(t[3]),color(t[4]),color(t[5])
    panel.BackgroundColor3=bg
    border.Color=accent
    title.TextColor3=accent
    subtitle.TextColor3=muted
    band.BackgroundColor3=row
    detailLine.TextColor3=muted
    footer.TextColor3=muted
    hud.BackgroundColor3=bg
    close.BackgroundColor3=row close.TextColor3=ink
    open.BackgroundColor3=accent open.TextColor3=bg
    unload.BackgroundColor3=row unload.TextColor3=accent
    for i,b in ipairs(tabs) do
        b.BackgroundColor3=i==selected and accent or row
        b.TextColor3=i==selected and bg or muted
        pages[i].Visible=i==selected
        pages[i].ScrollBarImageColor3=accent
    end
    for _,item in ipairs(items) do
        item.bg.BackgroundColor3=row
        item.label.TextColor3=ink
        item.value.Text=item.read()
        local on=item.value.Text~="OFF"
        item.value.BackgroundColor3=on and (item.swatch and color(opt[item.swatch]) or accent) or bg
        item.value.TextColor3=on and bg or muted
        for _,b in ipairs(item.extra) do b.BackgroundColor3=bg b.TextColor3=ink end
    end
end
for i,name in ipairs({"Players","Assist","Style","Colors"}) do
    local b=button(panel,name,18+(i-1)*90,130,84,32)
    tabs[i]=b
    local p=create("ScrollingFrame",panel,{Size=size(357,233),Position=size(18,173),ScrollBarThickness=3,BorderSizePixel=0,
        BackgroundTransparency=1,CanvasSize=size(0,0),ScrollingDirection=Enum.ScrollingDirection.Y})
    pages[i]=p
    listen(b.Activated,function() selected=i refresh() end)
end
local function row(page,name,read,action,swatch,step)
    local p=pages[page]
    local y=p.CanvasSize.Y.Offset
    local bg=create("Frame",p,{Size=size(348,40),Position=size(0,y),BorderSizePixel=0})
    round(bg,8)
    p.CanvasSize=size(0,y+46)
    local label=textBox(bg,name,12,0,step and 168 or 204,40,13)
    local extra={}
    local value
    if swatch then
        value=create("TextBox",bg,{Size=size(116,28),Position=size(225,6),Font=Enum.Font.Code,
            TextSize=14,BorderSizePixel=0,ClearTextOnFocus=false})
        round(value,6)
        listen(value.FocusLost,function()
            local hex=value.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
            if hex then opt[swatch]=hex:upper() opt.palette="Custom" else notify("Use six hex digits, e.g. FF233E") end
            refresh()
        end)
    elseif step then
        value=button(bg,"",218,6,85,28)
        for j,sign in ipairs({"-","+"}) do
            local b=button(bg,sign,j==1 and 183 or 309,6,31,28)
            extra[j]=b
            listen(b.Activated,function() action(j==1 and -1 or 1) refresh() end)
        end
        listen(value.Activated,function() action(0) refresh() end)
    else
        value=button(bg,"",225,6,116,28)
        listen(value.Activated,function() action() refresh() end)
    end
    items[#items+1]={bg=bg,label=label,value=value,read=read,extra=extra,swatch=swatch}
end
local function toggle(page,label,key,after)
    row(page,label,function() return opt[key] and "ON" or "OFF" end,function()
        opt[key]=not opt[key]
        if after then after(opt[key]) end
    end)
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
toggle(1,"Stalker proximity alert","alerts")
step(1,"Alert distance","radius",5,5,200," st")
step(1,"ESP distance","range",100,100,5000," st")
toggle(1,"Name and role","labels")
toggle(1,"Health","hp")
toggle(1,"Distance","showDistance")
toggle(1,"Through walls","through")
toggle(2,"Blackout protection","protect")
toggle(2,"Suppress power flash","flash")
toggle(2,"Infinite sprint","sprint",function(on)
    sprint(on)
    if on and not drainTable then notify("Waiting for movement settings") end
end)
toggle(2,"Auto wrestle","auto",function(on)
    if not on then release() else notify("Start or accept a match to activate") end
end)
toggle(2,"Recenter ring cursor","ring")
toggle(2,"Approach opponent","steer")
toggle(2,"Face opponent","aim")
toggle(2,"Match status on HUD","roster")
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
for _,pair in ipairs({{"Players","normal"},{"Confirmed Stalker","killer"},{"Suspect or fake","suspect"},{"Wrestling opponent","rival"}}) do
    local key=pair[2]
    row(4,pair[1],function() return "#"..opt[key] end,nil,key)
end
refresh()

local drag,dragOrigin,touch
local function place(x,y)
    local view=ui.AbsoluteSize
    if view.X<1 or view.Y<1 then return end
    local factor=math.min(1,(view.X-12)/390,(view.Y-12)/453)
    scale.Scale=math.max(.1,factor)
    x=math.clamp(x or 22,0,math.max(0,view.X-390*factor))
    y=math.clamp(y or (view.Y-453*factor)/2,0,math.max(0,view.Y-453*factor))
    panel.Position=size(x,y)
end
place()
listen(ui:GetPropertyChangedSignal("AbsoluteSize"),function() place() end)
local grab=create("Frame",panel,{BackgroundTransparency=1,Size=size(298,59),Active=true})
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
    local cam=workspace.CurrentCamera
    local myRoot=root(me.Character)
    local origin=myRoot and myRoot.Position or cam and cam.CFrame.Position
    if confirmed and not confirmed:IsDescendantOf(workspace) then confirmed=nil end
    local who=confirmed and Players:GetPlayerFromCharacter(confirmed)
    local target=root(confirmed)
    local distance=target and myRoot and math.floor((target.Position-myRoot.Position).Magnitude+.5)
    local identity=who and who.DisplayName or confirmed and confirmed.Name
    local selfRole=me:GetAttribute("MyRole")=="Stalker"
    local message=selfRole and "You are the Stalker" or identity and ("Stalker  /  "..identity..(distance and "  ·  "..distance.." st" or "")) or "Stalker  /  unconfirmed"
    local accent=color(themes[opt.theme][3])
    roleLine.Text=message
    roleLine.TextColor3=identity and color(opt.killer) or accent
    local stamina=me:GetAttribute("Stamina")
    local energy=drainTable and "Sprint free" or opt.sprint and "Sprint pending" or type(stamina)=="number" and ("STA "..math.floor(stamina)) or "Sprint normal"
    detailLine.Text=status..(opt.protect and status~="Normal" and " protected" or "").."   /   "..energy.."   /   "..tostring(assist)
    local warning=opt.esp and opt.alerts and not selfRole and distance and distance<=opt.radius and hum(confirmed) and hum(confirmed).Health>0
    local fight=opt.auto and opt.roster and me.Character and me.Character:GetAttribute("Wrestle")
    local bar=warning and message or os.clock()<expires and notice or fight and ("Wrestle  /  "..tostring(assist))
    hud.Visible=not not bar
    hudText.Text=bar or ""
    hudText.TextColor3=warning and color(opt.killer) or accent
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=me then updateOne(p,origin) end
    end
end

local function finish(destroy)
    if not alive then return end
    alive=false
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
    if opt.auto then
        local ok,err=pcall(matchStep,dt)
        if not ok then
            opt.auto=false
            resetFight()
            assist="Manual"
            notify("Auto wrestle paused · check console")
            warn("[UA] "..tostring(err))
            refresh()
        end
    else assist="Manual" end
    elapsed=elapsed+dt
    if elapsed>=.1 then
        elapsed=0
        sprint(opt.sprint)
        display()
    end
end)
