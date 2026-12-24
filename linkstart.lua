-- Link Start edition: refuse execution outside the Link Start universe.
if game.GameId ~= 10773025436 then
    warn("[Rin Hub] Link Start universe required.")
    return
end
-- Rin Hub V7.53 | Combat and Gathering | authorized testing use only
-- V7.53: Nearby death bag pickup and reversible graphics reduction.
-- V7.52: Protect NPC landing warnings and isolate follow-up hit feedback.
-- V7.51: Track Whirl returns, refresh Tempest timings and separate PvE bounds.
-- V7.50: Configurable Link Start group role alerts.
-- V7.49: Keep the chat window anchored at its saved position.
-- V7.48: Save expansion, skill travel, routes and resource preferences.
-- V7.47: Chat themes, message effects and local 12-hour time.
-- V7.46: Resync NPC follow-ups and track late melee turns.
-- V7.45: Draggable public chat log under Visuals.
-- V7.44: Skill travel, boss door alerts and 10-stud hitbox limit.
-- V7.43: Per-move player hitbox settings.
-- V7.42: Independent player hitbox outline switch.
-- V7.41: Extend player hitbox padding to 12 studs per side.
-- V7.40: Queryable player bounds, outlines and separate ally filter.
-- V7.39: Experimental player hitbox expander.
-- V7.38: Blue hallway path with selectable entrance or door.
-- V7.37: Single straight line to the current destination.
-- V7.36: Mounted Floor 2 guidance and travel.
-- V7.35: Mounted Heartwood route guidance.
-- V7.34: Map-wide ESP endpoint and distant screen labels.
-- V7.33: Loot Bag ESP for player death drops.
-- V7.32: Join by Place ID or shared Job ID.
-- V7.31: Player Finder avatar, User ID copy and floor details.
-- V7.30: Optional Roblox join link for unresolved player searches.
-- V7.29: Player Finder and shared server name search.
-- V7.28: Illfang Helm Splitter target and wall timing.
-- V7.27: Floor 1 mounted route steering and sprint.
-- V7.20: Release PvP parries on success. Hold only after a failed parry.
-- V7.19: PvP strike tracking, guard and swing-driven mixups.
-- V7.18: Delay only the Leo Drop parry by 60 ms at the default window.
-- V7.17: Recompute Leo dive timing from relative 3D motion and the Drop arc.
-- V7.16: Leo drop approach timing and weapon readiness.
-- V7.15: Pin escape beside Combat title.
-- V7.14: Mistbough Leo drop prediction and optional pin escape.
-- V7.13: Shared ESP range with individual overrides and uncapped position labels.
-- V7.12: Auto Fight approaches large mob hitboxes and reserves M1 openings.
-- V7.11: Christmas Present ESP for Floor 35 sleigh drops.
-- V7.10: Floor 35 elf hats above SantaHat mobs.
-- V7.09: Auto Tame follows the native feeding window.
-- V7.08: Searchable Mob ESP selection, saved per profile.
-- V7.07: Nerius Sword Lunge native Parry contributions and stable dash-contact prediction.
-- V7.06: Preserve live Mob ESP in every boss arena; pause unrelated overlays only.
-- V7.05: Ensnare target-specific server-timed vine dodge.
-- V7.04: confirmed native tap guard release between Tempest Frenzy hits.
-- V7.03: first Tempest hop-spin and sprout platform defense.
-- V7.02: Tempest finale independent clip/area tracking and radial defense.
-- V7.01: armed pulses, inward healing rings, clip-synchronized followups.
-- V6.99: Predict Indolent Whirl from fresh positions and verify moving contacts.
-- V6.98: Nerius pursuing branches, Trample sequence and both slam shockwaves.
-- V6.97: Verify the Indolent Treant Whirl opener separately from repeat contacts.
-- V6.96: Redesign Life Skills, Experimental and Config.
-- V6.95: Spectator animation priority and combat cues, Aurora interface.
-- V6.94: Refresh streamed spectate areas and center ESP on the watched player.
-- V6.93: Keep the Floor 3 guide active through stairs and the summit teleport.
-- V6.92: Nato-specific circular attack classification, radial melee fallback and defense selection.
-- V6.91: optional local quest-completion meow, explicit event or visible completion toast.
-- V6.90: Illfang wall-leap defense with contact prediction and explicit AoE precedence.
-- V6.89: Illfang tail sweep uses rear-facing preview and defensive geometry.
-- V6.88: independent current-floor tree ESP type selection.
-- V6.87: reversible client-only visibility toggle for the game's custom leaderboard.
-- V6.86: increase ESP maximum display range to 5000 studs, retaining existing default and marker caps.
-- V6.85: scope the ore selector to current-floor resource discovery.
-- V6.84: preselectable Lesser Crystal Vein ore filter and continuous ore discovery.
-- V6.83: optional allies-only Player ESP filter using existing ally detection.
-- V6.82: independent ingredient type selection for Plant ESP.
-- V6.81: Ore ESP type selection, independent of gathering and distance settings.
-- V6.80: isolate ordinary NPC multi-strike results; retain upcoming strikes after ambiguous player stagger.
-- V6.79: independent display range sliders for all six ESP categories.
-- V6.78: prominent synchronized Mob range controls and render-synchronized local night lighting.
-- V6.77: Mob ESP display-range slider and reversible client-side Night Mode.
-- V6.76: optional team Deathblow contributions below the solo Parry threshold.
-- V6.75: Nerius Sword Skewer dodge, Heartbeat Pulse ring defense, Sword Tempest sequence, manual Blight Brand.
-- Tempest and Skewer timing/geometry are client-data estimates; server collision and live behavior unverified.
-- V6.73: Floor 2 door-edge destination, resilient route continuation, and Gilded Eclipse UI.
-- V6.72: Add explicit NPCThrow ring path handling for authorized combat tests.
-- Preserves V6.71 boss preview and Patch 3.2 Parry capacity changes.
-- Patch 3.2: Deathblow eligibility uses native trained + gear Parry and Iron Guard.
-- NPC/boss telegraphs; uses existing F/Q input handling, not replacement combat code.
-- Run only in an environment where automated input is authorized.
local startup={stage="Preparing client",ready=false}
local function startRinHub()
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local Run = game:GetService("RunService")
local player = Players.LocalPlayer
if not player then error("LocalPlayer is not available; run in a loaded client session.") end
startup.stage="Waiting for PlayerGui"
local pg = player:WaitForChild("PlayerGui",15)
if not pg then error("PlayerGui did not load within 15 seconds.") end
startup.stage="Replacing previous menu"
local GUI_NAME = "RinHubV54"
-- Replace a previous Rin Hub instance instead of silently returning.
-- Destroying triggers the previous version's own cleanup handlers.
do
    local diagnostic=pg:FindFirstChild("RinHubStartupDiagnostic")
    if diagnostic then diagnostic:Destroy() end
    local previous = pg:FindFirstChild(GUI_NAME)
    if previous then
        previous:Destroy()
        task.wait()
    end
end
startup.stage="Building menu"
local function new(class, parent, props)
    local obj = Instance.new(class)
    for k,v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local aurora={}
local COLORS = {
    panel=Color3.fromRGB(12,16,29), surface=Color3.fromRGB(31,41,62),
    soft=Color3.fromRGB(46,60,84), stroke=Color3.fromRGB(68,85,117),
    text=Color3.fromRGB(241,246,255), dim=Color3.fromRGB(172,190,215),
    active=Color3.fromRGB(23,53,68), white=Color3.fromRGB(130,240,228),
    black=Color3.fromRGB(10,20,35), red=Color3.fromRGB(255,156,171),
    row=Color3.fromRGB(24,33,52), rowHover=Color3.fromRGB(36,49,76),
    rowStroke=Color3.fromRGB(52,70,97), accentStroke=Color3.fromRGB(86,181,197),
}
local gui=new("ScreenGui",pg,{Name=GUI_NAME,ResetOnSpawn=false,DisplayOrder=90,IgnoreGuiInset=true})
local panel=new("Frame",gui,{Visible=false,Size=UDim2.fromOffset(744,660),AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BackgroundColor3=COLORS.panel,BorderSizePixel=0,Active=true,ClipsDescendants=true})
local function round(obj,n) new("UICorner",obj,{CornerRadius=UDim.new(0,n)}) end
local function stroke(obj,color) return new("UIStroke",obj,{Color=color or COLORS.stroke,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}) end
round(panel,21)
local uiScale=new("UIScale",panel,{Scale=1})
do
    local rim=stroke(panel,Color3.fromRGB(156,202,237));rim.Thickness=1.35
    new("UIGradient",rim,{Rotation=115,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(167,255,247)),ColorSequenceKeypoint.new(.46,Color3.fromRGB(104,75,145)),ColorSequenceKeypoint.new(1,Color3.fromRGB(150,230,255))})})
    new("UIGradient",panel,{Rotation=105,Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(177,154,211))})
    local inner=new("Frame",panel,{Position=UDim2.fromOffset(5,5),Size=UDim2.new(1,-10,1,-10),BackgroundTransparency=1,BorderSizePixel=0,Active=false})
    round(inner,17);local inset=stroke(inner,Color3.fromRGB(114,155,211));inset.Transparency=.64
end
local function label(parent,text,x,y,w,h,size,bold,color,align)
    local menu=parent==panel or parent:IsDescendantOf(panel)
    local px=size or 12
    local font=bold and Enum.Font.GothamMedium or Enum.Font.Gotham
    if menu then
        if px==19 then px=29;font=Enum.Font.GothamMedium
        elseif px>=10 and px<=13 then px=px+1 end
        if bold and px>=16 then font=Enum.Font.GothamBold end
    end
    return new("TextLabel",parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundTransparency=1,Text=text,TextColor3=color or COLORS.text,Font=font,TextSize=px,TextXAlignment=align or Enum.TextXAlignment.Left,TextWrapped=true})
end
local function line(parent,x,y,w,h) return new("Frame",parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=COLORS.stroke,BorderSizePixel=0}) end
local topBar=new("Frame",panel,{Size=UDim2.new(1,0,0,78),BackgroundTransparency=1,Active=true})
do
    local ice,iris=COLORS.white,Color3.fromRGB(186,167,255)
    local white=Color3.new(1,1,1)
    local function ramp(obj,a,b,c,angle)
        return new("UIGradient",obj,{Rotation=angle or 0,Color=ColorSequence.new({
            ColorSequenceKeypoint.new(0,a),ColorSequenceKeypoint.new(.52,b),ColorSequenceKeypoint.new(1,c)})})
    end
    local function shape(parent,x,y,w,h,color,rotation,alpha)
        local f=new("Frame",parent,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
            BorderSizePixel=0,BackgroundColor3=color,Rotation=rotation or 0,BackgroundTransparency=alpha or 0})
        round(f,math.min(w,h)/2)
        return f
    end
    local sky=new("Frame",topBar,{Size=UDim2.fromScale(1,1),BackgroundColor3=white,BorderSizePixel=0})
    round(sky,20)
    ramp(sky,Color3.fromRGB(17,32,51),Color3.fromRGB(40,43,85),Color3.fromRGB(17,21,39),10)
    -- Draw a small night sky in native UI so the first frame needs no asset fetch.
    for i=1,37 do
        local x,y=225+(i*137)%319,9+(i*i*13+i*7)%59
        local size=i%5==0 and 3 or 2
        shape(sky,x,y,size,size,i%2==0 and iris or ice,0,.18+(i%4)*.14)
    end
    for _,p in ipairs({{261,47},{327,21},{476,54},{523,25}}) do
        shape(sky,p[1],p[2],2,12,white,0,.21)
        shape(sky,p[1],p[2],9,2,ice,0,.32)
    end
    for i=1,3 do
        local size=74-i*9
        shape(sky,399,38,size,size,iris,0,.94-i*.025)
    end
    local moon=shape(sky,399,38,41,41,white)
    ramp(moon,white,ice,iris,66)
    shape(sky,406,33,36,36,Color3.fromRGB(47,51,95))
    local orbit=shape(sky,399,39,132,20,white,-13,1)
    local edge=stroke(orbit,white);edge.Transparency=.32
    ramp(edge,iris,white,ice)
    shape(sky,454,21,5,5,white)
    local mark=shape(topBar,45,39,44,44,white,45)
    mark:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(0,12)
    ramp(mark,ice,Color3.fromRGB(150,206,255),iris,40)
    local monogram=label(topBar,"R",22,15,46,46,32,true,COLORS.black,Enum.TextXAlignment.Center)
    monogram.Font=Enum.Font.GothamBlack
    local word=label(topBar,"RIN HUB",88,10,145,35,26,true,white)
    word.Font=Enum.Font.GothamBlack
    ramp(word,white,ice,iris)
    label(topBar,"A U R O R A",89,45,136,17,10,true,ice)
    label(topBar,"LINK START",549,17,110,20,11,true,COLORS.text,Enum.TextXAlignment.Right)
    label(topBar,"V7.53",549,38,110,20,11,true,ice,Enum.TextXAlignment.Right)
    function aurora.reveal()
        local tween=game:GetService("TweenService")
        for i,v in ipairs({mark,moon,orbit}) do
            local scale=v:FindFirstChildOfClass("UIScale") or new("UIScale",v)
            scale.Scale=.78
            tween:Create(scale,TweenInfo.new(.34+i*.075,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Scale=1}):Play()
        end
        orbit.Rotation=12
        tween:Create(orbit,TweenInfo.new(.74,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Rotation=-13}):Play()
    end
end
local hideBtn=new("TextButton",topBar,{Position=UDim2.fromOffset(686,20),Size=UDim2.fromOffset(36,38),BackgroundColor3=COLORS.surface,BorderSizePixel=0,Text="—",TextColor3=COLORS.text,TextSize=17,Font=Enum.Font.GothamMedium,AutoButtonColor=true})
round(hideBtn,10);stroke(hideBtn)
do
    local rail=line(panel,0,77,744,1)
    new("UIGradient",rail,{Color=ColorSequence.new(Color3.fromRGB(124,244,223),Color3.fromRGB(187,161,255))})
end
local side=new("Frame",panel,{Position=UDim2.fromOffset(0,78),Size=UDim2.fromOffset(200,582),BackgroundColor3=Color3.fromRGB(15,24,42),BorderSizePixel=0})
new("UIGradient",side,{Rotation=105,Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(168,142,204))})
line(panel,200,78,1,582)
label(side,"N A V I G A T I O N",22,14,156,22,10,true,COLORS.white)
line(side,20,42,160,1)
do
    local plate=new("Frame",side,{Position=UDim2.fromOffset(14,445),Size=UDim2.fromOffset(172,106),BackgroundColor3=Color3.fromRGB(32,47,69),BorderSizePixel=0})
    round(plate,15);local rim=stroke(plate,COLORS.accentStroke);rim.Transparency=.58
    new("UIGradient",plate,{Rotation=32,Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(162,124,199))})
    local dot=line(plate,15,19,7,7);round(dot,4);dot.BackgroundColor3=COLORS.white
    local status=label(plate,"MY VIEW",30,12,128,20,10,true,COLORS.white)
    local who=label(plate,"",14,33,145,30,16,true,COLORS.text)
    who.TextWrapped=false;who.TextTruncate=Enum.TextTruncate.AtEnd
    line(plate,14,67,144,1)
    local info=label(plate,"",14,74,146,20,11,false,COLORS.dim)
    function aurora.view(p,display)
        local subject=p or player
        status.Text=p and "SPECTATING" or "MY VIEW"
        who.Text=display or subject.DisplayName
        local level=subject:GetAttribute("Level") or (subject.Character and subject.Character:GetAttribute("Level"))
        info.Text=level and ("Level "..tostring(level)) or "Link Start"
    end
    aurora.view()
end
local contentWrap=new("Frame",panel,{Position=UDim2.fromOffset(201,78),Size=UDim2.fromOffset(543,532),BackgroundTransparency=1})
function aurora.ease(obj,props)
    game:GetService("TweenService"):Create(obj,TweenInfo.new(.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),props):Play()
end
local function smallButton(parent,text,x,y,w,h,dropdown)
    if parent:IsA("ScrollingFrame") and x==0 then x=4;w=w-4 end
    local b=new("TextButton",parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=COLORS.surface,BorderSizePixel=0,Text=text,TextColor3=COLORS.text,Font=Enum.Font.GothamMedium,TextSize=w>=100 and 13 or 11,TextTruncate=Enum.TextTruncate.AtEnd,AutoButtonColor=true})
    round(b,9);local edge=stroke(b)
    edge.Transparency=.18
    new("UIGradient",b,{Rotation=90,Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(183,157,211))})
    b.MouseEnter:Connect(function() edge.Transparency=0;edge.Color=COLORS.accentStroke end)
    b.MouseLeave:Connect(function() edge.Transparency=.18;edge.Color=COLORS.stroke end)
    if dropdown then
        -- Draw the icon with frames, rather than a font-dependent glyph.
        b.TextTransparency=1
        local caption=label(b,text,13,0,w-49,h,12,true)
        caption.TextWrapped=false;caption.TextTruncate=Enum.TextTruncate.AtEnd
        b:GetPropertyChangedSignal("Text"):Connect(function() caption.Text=b.Text end)
        local icon=new("Frame",b,{Name="Chevron",Position=UDim2.fromOffset(w-31,(h-20)/2),Size=UDim2.fromOffset(20,20),BackgroundColor3=COLORS.active,BorderSizePixel=0})
        round(icon,6);stroke(icon,COLORS.accentStroke)
        local arrow=new("Frame",icon,{Name="Arrow",Size=UDim2.fromScale(1,1),BackgroundTransparency=1})
        for i=1,2 do
            local arm=new("Frame",arrow,{Position=UDim2.fromOffset(i==1 and 5 or 9,9),Size=UDim2.fromOffset(6,2),Rotation=i==1 and 45 or -45,BackgroundColor3=COLORS.white,BorderSizePixel=0})
            round(arm,1)
        end
    end
    return b
end
local tabs,pages,tabMarks={},{},{}
for i,name in ipairs({"Combat","Visuals","Movement","Life Skills","Experimental","Config"}) do
    local b=new("TextButton",side,{Position=UDim2.fromOffset(13,56+(i-1)*58),Size=UDim2.fromOffset(174,48),BackgroundColor3=COLORS.active,BackgroundTransparency=1,BorderSizePixel=0,Text="",AutoButtonColor=false})
    round(b,12)
    new("UIGradient",b,{Rotation=15,Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(191,166,222))})
    local edge=stroke(b,COLORS.accentStroke);edge.Name="TabEdge";edge.Transparency=1
    local token=new("Frame",b,{Name="TabToken",Position=UDim2.fromOffset(11,8),Size=UDim2.fromOffset(32,32),BackgroundColor3=COLORS.soft,BorderSizePixel=0})
    round(token,9);local tokenRim=stroke(token,COLORS.accentStroke);tokenRim.Transparency=.72
    local num=label(token,({"C","V","M","L","E","S"})[i],0,-1,32,32,22,true,COLORS.dim,Enum.TextXAlignment.Center);num.Name="Number";num.Visible=false
    -- Crisp vector icons built from native frames, no external image assets.
    local glyph=new("Frame",token,{Name="Glyph",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Active=false})
    local function segment(x,y,w,h,angle)
        local f=new("Frame",glyph,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),Rotation=angle or 0,BackgroundColor3=COLORS.dim,BorderSizePixel=0,Active=false});round(f,1);return f
    end
    if i==1 then -- crossed blades
        segment(6,14,20,2,45);segment(6,14,20,2,-45);segment(6,20,9,2,45);segment(17,20,9,2,-45)
    elseif i==2 then -- viewfinder
        for _,x in ipairs({7,19}) do for _,y in ipairs({7,23}) do segment(x,y,6,2,0) end end
        for _,x in ipairs({7,23}) do for _,y in ipairs({7,19}) do segment(x,y,2,6,0) end end
        segment(14,14,4,4,45)
    elseif i==3 then -- double forward arrows
        segment(6,11,10,2,45);segment(6,18,10,2,-45);segment(14,11,10,2,45);segment(14,18,10,2,-45)
    elseif i==4 then -- botanical sprig
        segment(15,7,2,19,0);segment(8,10,9,3,45);segment(16,14,9,3,-45);segment(8,19,9,3,45)
    elseif i==5 then -- faceted diamond
        segment(8,9,12,2,-45);segment(14,9,12,2,45);segment(8,20,12,2,45);segment(14,20,12,2,-45);segment(14,14,4,4,45)
    else -- controls
        for j=1,3 do local y=7+(j-1)*8;segment(6,y,20,2,0);segment(j==2 and 19 or 10,y-2,4,6,0) end
    end
    local title=label(b,name,52,3,119,24,13,true);title.Name="TabTitle";title.TextWrapped=false;title.TextTruncate=Enum.TextTruncate.AtEnd;title.Font=Enum.Font.GothamMedium
    local sub=label(b,({"Combat controls","Visual settings","Movement tools","Life & gathering","Advanced tools","Saved settings"})[i],52,27,119,15,10,false,COLORS.dim);sub.Name="TabSubtitle";sub.TextWrapped=false;sub.TextTruncate=Enum.TextTruncate.AtEnd
    local m=new("Frame",b,{Position=UDim2.fromOffset(0,7),Size=UDim2.fromOffset(3,34),BackgroundColor3=COLORS.white,BorderSizePixel=0,Visible=false})
    round(m,2);tabs[name]=b;tabMarks[name]=m
    b.MouseEnter:Connect(function() if not m.Visible then aurora.ease(b,{BackgroundTransparency=.48});aurora.ease(edge,{Transparency=.55}) end end)
    b.MouseLeave:Connect(function() aurora.ease(b,{BackgroundTransparency=m.Visible and 0 or 1});aurora.ease(edge,{Transparency=m.Visible and .16 or 1}) end)
    pages[name]=new("ScrollingFrame",contentWrap,{Position=UDim2.fromOffset(22,12),Size=UDim2.fromOffset(504,514),CanvasSize=UDim2.fromOffset(0,442),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=COLORS.accentStroke,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=name=="Combat"})
end
do
    for index,name in ipairs({"Combat","Visuals","Movement","Life Skills","Experimental","Config"}) do
        local page=pages[name]
        local caption=label(page,string.format("%02d / 06",index),392,0,88,27,10,true,COLORS.dim,Enum.TextXAlignment.Right)
        caption.TextWrapped=false
    end
end
local combat,life,config=pages.Combat,pages["Life Skills"],pages.Config
local switches={}
local function switch(parent,name,x,y,w,sub,rowHeight)
    local h=rowHeight or (parent==combat and 54 or (sub and 38 or 36))
    -- Combat cards use more vertical breathing room; other tabs retain their layout.
    local displayNames={
        ["Auto parry"]="Auto Parry",["Parry while tabbed"]="Background Parry",
        ["Auto dodge"]="Auto Dodge",["Auto feint"]="Auto Feint",
        ["Show hitboxes"]="Show Hitboxes",["Ignore players"]="Ignore Players",
        ["Ignore allies"]="Ignore Allies",["Auto clash"]="Auto Clash",
        ["Auto sprint"]="Auto Sprint",["Auto fish"]="Auto Fish",
        ["Auto skill check"]="Auto Skill Check",["Auto gather"]="Auto Gather",
        ["Auto travel"]="Auto Travel",["Route indicator"]="Route Indicator",
        ["Show studs"]="Show Distance Text",["Show outline"]="Show Outline",
        ["Show health"]="Show Health",["Show health %"]="Show Health %",
        ["Click to spectate"]="Click to Spectate",
    }
    local descriptions={
        ["Auto parry"]="Timed defense",["Parry while tabbed"]="Unfocused window",
        ["Auto dodge"]="Evade incoming hits",["Auto feint"]="Cancel into defense",
        ["Show hitboxes"]="Attack area previews",["Ignore players"]="Exclude player attacks",
        ["Ignore allies"]="Exclude allied attacks",["Auto clash"]="Clash timing",
        ["Auto sprint"]="Automatic sprint",["Agility Spoofer"]="Agility speed preview",
        ["Show studs"]="Distance in studs",["Show outline"]="Entity outline",
        ["Show health"]="Current health",["Show health %"]="Health percentage",
        ["Player ESP"]="Character, username and level",["NPC ESP"]="Non-player characters",
        ["Mob ESP"]="Enemy names and health",["Ore ESP"]="Ore deposits",
        ["Tree ESP"]="Harvestable trees",["Plant ESP"]="Gatherable plants",
        ["Fly"]="Smooth, stabilized flight",["Noclip"]="Free movement through walls and floors",
    }
    local displayName=displayNames[name] or name
    sub=descriptions[name] or sub
    if parent:IsA("ScrollingFrame") and x==0 then x=4;w=w-4 end
    local b=new("TextButton",parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=COLORS.row,BorderSizePixel=0,Text="",AutoButtonColor=false})
    round(b,13);local border=stroke(b,COLORS.rowStroke)
    border.Thickness=1; border.Transparency=parent==combat and .38 or .12
    local accent=new("Frame",b,{Position=UDim2.fromOffset(5,10),Size=UDim2.fromOffset(2,h-20),BackgroundColor3=COLORS.accentStroke,BackgroundTransparency=.82,BorderSizePixel=0,Active=false})
    round(accent,1)
    new("UIGradient",b,{Rotation=95,Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(210,211,222))})
    local wide=w>=300
    local roomy=parent==combat
    local titleHeight=wide and 20 or (roomy and 19 or 17)
    local descHeight=wide and 15 or (roomy and 14 or 13)
    local titleY=sub and math.floor((h-titleHeight-descHeight-1)/2) or 0
    local text=label(b,displayName,13,titleY,w-67,sub and titleHeight or h,12,true)
    text.TextSize=wide and 16 or (roomy and 14 or 13)
    text.Font=Enum.Font.GothamMedium
    local description=sub and label(b,sub,13,titleY+titleHeight+1,w-67,descHeight,10,false,COLORS.dim) or nil
    text.TextWrapped=false;text.TextTruncate=Enum.TextTruncate.AtEnd
    if description then
        description.TextSize=wide and 12 or (roomy and 11 or 10)
        description.Font=Enum.Font.Gotham
        description.TextWrapped=false;description.TextTruncate=Enum.TextTruncate.AtEnd
    end
    local track=new("Frame",b,{Position=UDim2.fromOffset(w-51,math.floor((h-22)/2)),Size=UDim2.fromOffset(42,22),BackgroundColor3=COLORS.soft,BorderSizePixel=0})
    round(track,11);local trackBorder=stroke(track,COLORS.stroke);trackBorder.Thickness=1.2
    new("UIGradient",track,{Rotation=90,Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(171,204,255))})
    local knob=new("Frame",track,{Position=UDim2.fromOffset(3,3),Size=UDim2.fromOffset(16,16),BackgroundColor3=COLORS.dim,BorderSizePixel=0})
    round(knob,8);new("UIGradient",knob,{Rotation=100,Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(189,168,204))})
    local knobRim=stroke(knob,Color3.fromRGB(185,222,252));knobRim.Transparency=.65
    local state=label(track,"",0,0,42,22,9,true,COLORS.dim,Enum.TextXAlignment.Center)
    state.TextSize=8;state.TextWrapped=false
    switches[b]={track=track,knob=knob,text=text,description=description,name=displayName,sub=sub,border=border,trackBorder=trackBorder,accent=accent,state=state}
    b.MouseEnter:Connect(function() aurora.ease(b,{BackgroundColor3=COLORS.rowHover});aurora.ease(border,{Transparency=0}) end)
    b.MouseLeave:Connect(function() aurora.ease(b,{BackgroundColor3=switches[b].on and COLORS.active or COLORS.row});aurora.ease(border,{Transparency=roomy and .38 or .12}) end)
    return b
end
local function heading(parent,text,x,y,w)
    local diamond=new("Frame",parent,{Position=UDim2.fromOffset(x+3,y+6),Size=UDim2.fromOffset(6,6),Rotation=45,BackgroundColor3=COLORS.white,BorderSizePixel=0})
    round(diamond,1)
    local section=label(parent,text,x+16,y,w-16,18,10,true,COLORS.white)
    section.Font=Enum.Font.GothamBold;section.TextSize=11;section.TextWrapped=false;section.TextTruncate=Enum.TextTruncate.AtEnd
    local rule=line(parent,x,y+23,w,1)
    rule.BackgroundColor3=COLORS.white
    local cap=line(parent,x,y+23,48,2);cap.BackgroundColor3=COLORS.white;round(cap,1)
    new("UIGradient",rule,{Color=ColorSequence.new(Color3.fromRGB(163,249,240),Color3.fromRGB(134,90,171)),Transparency=NumberSequence.new(0,.66)})
end

heading(combat,"DEFENSE",4,48,232)
heading(combat,"FILTERS & VISUALS",260,48,224)
local parryBtn=switch(combat,"Auto parry",4,84,194)
local parryDots=smallButton(combat,"•••",206,96,30,30)
parryDots.TextSize=12
local backgroundBtn=switch(combat,"Parry while tabbed",4,212,232)
local dodgeBtn=switch(combat,"Auto dodge",4,276,194)
local dodgeDots=smallButton(combat,"•••",206,288,30,30)
local feintBtn=switch(combat,"Auto feint",4,340,232,"Feints to parry or dodge")
dodgeDots.TextSize=12
-- Separate, layered popovers keep the main settings rows compact.
local function bindingPopover(name,y)
    local pop=new("Frame",combat,{Position=UDim2.fromOffset(0,y),Size=UDim2.fromOffset(226,76),BackgroundColor3=COLORS.surface,BorderSizePixel=0,Visible=false,Active=true,ZIndex=20})
    round(pop,12);stroke(pop,COLORS.accentStroke)
    label(pop,name.."  /  KEYBIND",10,4,206,22,10,true,COLORS.dim)
    local key=smallButton(pop,"Key: Unbound",8,30,100,30)
    local mode=smallButton(pop,"Toggle",113,30,52,30)
    local clear=smallButton(pop,"Unbind",170,30,48,30)
    for _,child in ipairs(pop:GetDescendants()) do
        if child:IsA("GuiObject") then child.ZIndex=21 end
    end
    return pop,key,mode,clear
end
local parryPop,parryBind,parryMode,parryClear=bindingPopover("PARRY",144)
local dodgePop,dodgeBind,dodgeMode,dodgeClear=bindingPopover("DODGE",336)
line(combat,248,78,1,316).BackgroundTransparency=.45
local hitboxBtn=switch(combat,"Show hitboxes",260,84,224)
local ignorePlayersBtn=switch(combat,"Ignore players",260,148,224)
local ignoreAlliesBtn=switch(combat,"Ignore allies",260,212,224)
local clashBtn=switch(combat,"Auto clash",260,276,224)
local function paintSwitch(b,on,holdKey)
    local v=switches[b];if not v then return end
    v.text.Text=v.name..(holdKey and ("  ["..holdKey.."]") or "")
    if v.on==on then return end
    local initial=v.on==nil;v.on=on
    v.border.Color=on and Color3.fromRGB(67,151,168) or COLORS.rowStroke
    v.border.Thickness=b.Parent==combat and 1 or (on and 1.4 or 1)
    v.trackBorder.Color=on and COLORS.white or COLORS.stroke
    if initial then b.BackgroundColor3=on and COLORS.active or COLORS.row else aurora.ease(b,{BackgroundColor3=on and COLORS.active or COLORS.row}) end
    v.text.TextColor3=COLORS.text
    if v.description then v.description.TextColor3=on and Color3.fromRGB(182,218,229) or COLORS.dim end
    v.accent.BackgroundTransparency=on and (b.Parent==combat and .23 or 0) or .82
    v.state.Text=on and "ON" or "OFF"
    v.state.Position=UDim2.fromOffset(on and 0 or 20,0)
    v.state.Size=UDim2.fromOffset(22,22)
    v.state.TextColor3=on and COLORS.black or COLORS.text
    local position=UDim2.fromOffset(on and 23 or 3,3)
    local trackColor=on and COLORS.white or COLORS.soft
    local knobColor=on and COLORS.black or COLORS.dim
    if v.trackTween then v.trackTween:Cancel();v.knobTween:Cancel() end
    if initial then
        v.track.BackgroundColor3=trackColor;v.knob.BackgroundColor3=knobColor;v.knob.Position=position
    else
        local tween=game:GetService("TweenService")
        local timing=TweenInfo.new(.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
        v.trackTween=tween:Create(v.track,timing,{BackgroundColor3=trackColor})
        v.knobTween=tween:Create(v.knob,timing,{BackgroundColor3=knobColor,Position=position})
        v.trackTween:Play();v.knobTween:Play()
    end
end
-- Roomier controls on the three shorter pages. Each page fits without scrolling.
do
    local mint,lavender,blue=COLORS.white,Color3.fromRGB(202,181,255),Color3.fromRGB(148,201,255)
    local function pen(parent,color)
        return function(x,y,w,h,angle,tint)
            local f=line(parent,x,y,w,h)
            f.AnchorPoint=Vector2.new(.5,.5);f.BackgroundColor3=tint or color
            f.Rotation=angle or 0;round(f,math.min(w,h)/2)
            return f
        end
    end
    local function icon(parent,kind,tint)
        local tile=new("Frame",parent,{Position=UDim2.new(0,14,.5,-20),Size=UDim2.fromOffset(40,40),BackgroundColor3=tint,BackgroundTransparency=.89,BorderSizePixel=0})
        round(tile,12);stroke(tile,tint).Transparency=.76
        local p=pen(tile,tint)
        if kind=="fish" then
            p(18,20,16,10);p(28,18,9,3,-40);p(28,22,9,3,40);p(15,19,3,3,0,COLORS.black)
            p(16,28,11,2);p(25,28,4,2)
        elseif kind=="skill" then
            local ring=p(20,20,22,22);ring.BackgroundTransparency=1;stroke(ring,tint).Thickness=2
            p(17,21,7,3,45);p(23,19,11,3,-47)
        elseif kind=="leaf" then
            p(20,22,2,19);p(15,19,12,6,40);p(25,15,13,6,-40);p(25,24,11,5,-40)
        elseif kind=="travel" then
            for _,x in ipairs({15,23}) do p(x,16,13,3,45);p(x,24,13,3,-45) end
        else
            p(12,27,7,7);p(28,13,7,7);p(12,22,2,9);p(20,19,18,2);p(28,16,2,7)
        end
    end
    function aurora.card(page,y,h)
        local card=new("Frame",page,{Position=UDim2.fromOffset(4,y),Size=UDim2.fromOffset(476,h),BorderSizePixel=0,BackgroundColor3=COLORS.row})
        round(card,16);stroke(card,COLORS.rowStroke)
        new("UIGradient",card,{Rotation=32,Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(173,175,211))})
        return card
    end
    function aurora.control(page,y,name,desc,kind)
        local b=switch(page,name,4,y,476,desc,66)
        local v=switches[b]
        v.accent.Visible=false;v.state.Visible=false
        v.track.Position=UDim2.fromOffset(418,22)
        v.text.Position=UDim2.fromOffset(68,12);v.text.Size=UDim2.fromOffset(338,21);v.text.Font=Enum.Font.GothamBold
        v.description.Position=UDim2.fromOffset(68,35);v.description.Size=UDim2.fromOffset(338,18);v.description.TextSize=13
        icon(b,kind,({fish=blue,skill=lavender,leaf=mint,travel=mint,guide=blue})[kind])
        if kind=="fish" then
            local key=label(b,"F6",162,13,30,19,10,true,blue,Enum.TextXAlignment.Center)
            key.BackgroundTransparency=.86;key.BackgroundColor3=blue;round(key,5)
        end
        paintSwitch(b,false)
        return b
    end
    function aurora.destination(page)
        local b=smallButton(page,"Labyrinth entrance",4,49,476,109)
        b.TextTransparency=1;b.BackgroundColor3=Color3.new(1,1,1)
        b:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(0,16)
        local wash=b:FindFirstChildOfClass("UIGradient")
        wash.Rotation=15;wash.Color=ColorSequence.new(Color3.fromRGB(21,51,69),Color3.fromRGB(54,43,94))
        label(b,"DESTINATION",19,13,240,17,10,true,mint)
        local title=label(b,b.Text,18,33,311,32,22,true,COLORS.text)
        title.TextWrapped=false;title.TextTruncate=Enum.TextTruncate.AtEnd
        label(b,"Click to change destination",19,72,260,20,12,false,COLORS.dim)
        b:GetPropertyChangedSignal("Text"):Connect(function() title.Text=b.Text end)
        -- A dotted route leading to a summit flag.
        local p=pen(b,lavender)
        for i=0,19 do
            local t=i/19
            p(323+t*108,79-39*t-11*math.sin(t*6.28),3,3,0,i<10 and blue or mint)
        end
        for _,v in ipairs({{323,79,blue},{431,40,mint}}) do
            local dot=p(v[1],v[2],9,9,0,v[3]);stroke(dot,v[3]).Transparency=.5
        end
        p(431,29,2,22,0,mint);p(439,22,15,8,0,mint)
        for _,xy in ipairs({{342,29},{380,83},{409,20},{449,67}}) do
            p(xy[1],xy[2],2,8);p(xy[1],xy[2],7,2)
        end
        return b
    end
end
label(life,"Life Skills",0,0,480,28,19,true)
life.CanvasSize=UDim2.fromOffset(0,660)
local fishBtn=aurora.control(life,49,"Auto fish","Equip a fishing rod near water","fish")
aurora.tame=false
aurora.tameBtn=aurora.control(life,127,"Auto Tame","Press E in the gold zone while feeding","skill")
aurora.gatherSection=new("Frame",life,{Position=UDim2.fromOffset(4,208),Size=UDim2.fromOffset(476,36),BackgroundTransparency=1})
heading(aurora.gatherSection,"GATHERING",0,5,476)
local gatherBtn=aurora.control(life,250,"Auto skill check","Complete checks for trees, ores and plants","skill")
label(config,"Config",0,0,480,28,19,true)
config.CanvasSize=UDim2.fromOffset(0,504)
aurora.keys=aurora.card(config,276,222)
local resetBinds
do
    local card=aurora.keys
    label(card,"KEYBINDS",18,13,180,22,11,true,COLORS.white)
    resetBinds=smallButton(card,"Reset defense keys",301,10,157,30)
    resetBinds.TextSize=12;resetBinds.TextColor3=Color3.fromRGB(255,191,196)
    aurora.bindingLabels={}
    for i,item in ipairs({{"Menu","menu"},{"Auto Parry","parry"},{"Auto Dodge","dodge"}}) do
        local y=47+(i-1)*42
        line(card,18,y,440,1).BackgroundTransparency=.52
        label(card,item[1],18,y+1,165,40,13,true)
        local key=label(card,i==1 and "Right Shift" or "Unbound",234,y+7,224,28,12,true,COLORS.dim,Enum.TextXAlignment.Right)
        key.TextWrapped=false;key.TextTruncate=Enum.TextTruncate.AtEnd
        aurora.bindingLabels[item[2]]=key
    end
    label(card,"Change defense keys in Combat using the three-dot menus.",18,178,440,28,12,false,COLORS.dim)
end
line(panel,201,610,543,1)
do
    local keycap=new("Frame",panel,{Position=UDim2.fromOffset(224,623),Size=UDim2.fromOffset(94,25),BackgroundColor3=COLORS.surface,BorderSizePixel=0})
    round(keycap,6);stroke(keycap)
    label(keycap,"Right Shift",0,0,94,25,10,true,COLORS.text,Enum.TextXAlignment.Center)
    label(panel,"Hide menu",328,621,130,28,11,false,COLORS.dim)
end
local unloadBtn=smallButton(panel,"Unload",614,620,108,32)
unloadBtn.TextColor3=COLORS.red
unloadBtn.BackgroundColor3=Color3.fromRGB(49,30,40)
unloadBtn:FindFirstChildOfClass("UIStroke").Color=Color3.fromRGB(111,66,79)
local binds={parry={key=nil,mode="Toggle",held=false,button=parryBind,modeButton=parryMode,clear=parryClear},dodge={key=nil,mode="Toggle",held=false,button=dodgeBind,modeButton=dodgeMode,clear=dodgeClear}}
local capture=nil
local function paintBindings()
    for which,b in pairs(binds) do
        local readout=aurora.bindingLabels[which]
        readout.Text=b.key and (b.key.Name.."   /   "..b.mode) or "Unbound"
        readout.TextColor3=b.key and COLORS.white or COLORS.dim
        b.button.Text=capture==which and "Press a key..." or ("Key: "..(b.key and b.key.Name or "Unbound"))
        b.modeButton.Text=b.mode
        b.button.BackgroundColor3=capture==which and COLORS.active or COLORS.surface
        b.modeButton.BackgroundColor3=COLORS.surface
        b.clear.BackgroundColor3=COLORS.surface
    end
end
local connections={}
local unloaded=false
local autoParry,autoDodge,showHitboxes=false,false,false
local backgroundParry,ignorePlayers,ignoreAllies,autoClash,autoGather=false,true,true,false,false
local directParryDown,directParryUp,directDodge,directAttackDown,directAttackUp,directGather
local feintState={enabled=false,heavy=nil,m1=nil,attempt=-math.huge,teamDeathblows=false}
feintState.teamButton=switch(combat,"Team Deathblows",4,148,232,"Attempt below solo req.")
local sprintState={mix={},leo={enabled=false,nextScan=0,tracked={}},enabled=false,owned=false,nextTry=0}
local agilityState={enabled=false,value=0}
local movementState={active=nil}
local fishCleanup
local lastTell={}
local clashSchedule,gatherBeat=nil,nil
local combatHUD,clashRingState
local clashMouse={held=false,releaseAt=0,serial=0}
function clashMouse.release()
    if not clashMouse.held then return end
    clashMouse.held=false
    if clashMouse.up then
        local ok,err=pcall(clashMouse.up)
        if not ok then warn("[Rin Clash] Mouse-up failed: "..tostring(err)) end
    end
end
function clashMouse.init()
    if clashMouse.down or clashMouse.click then return true end
    if type(mouse1press)=="function" and type(mouse1release)=="function" then
        clashMouse.down=mouse1press;clashMouse.up=mouse1release;clashMouse.mode="host left mouse"
    elseif type(mouse1click)=="function" then
        clashMouse.click=mouse1click;clashMouse.mode="host left click"
    else
        local ok,virtual=pcall(function() return UIS:CreateVirtualInput() end)
        if ok and virtual then
            clashMouse.down=function()
                clashMouse.point=UIS:GetMouseLocation()
                virtual:SendMouseButton(clashMouse.point,Enum.UserInputType.MouseButton1,true,0)
            end
            clashMouse.up=function()
                virtual:SendMouseButton(clashMouse.point,Enum.UserInputType.MouseButton1,false,0)
            end
            clashMouse.mode="virtual left mouse"
        end
    end
    return clashMouse.down~=nil or clashMouse.click~=nil
end
function clashMouse.press()
    if clashMouse.held or not clashMouse.init() then return false end
    if clashMouse.click then return pcall(clashMouse.click) end
    clashMouse.held=true
    clashMouse.serial=clashMouse.serial+1
    local serial=clashMouse.serial
    clashMouse.releaseAt=math.huge
    local ok,err=pcall(clashMouse.down)
    if not ok then clashMouse.release();return false,err end
    clashMouse.releaseAt=os.clock()+.024
    task.delay(.024,function()
        if clashMouse.serial==serial then clashMouse.release() end
    end)
    return true
end
local function paintToggle(b,labelText,on)
    paintSwitch(b,on)
end
local pending={}
local previews={}
local hitboxFolder
local function clearVisuals()
    if hitboxFolder then hitboxFolder:Destroy();hitboxFolder=nil end
    for _,e in ipairs(previews) do e.part=nil end
end
local function clearPreviews()
    clearVisuals();table.clear(previews)
end
local focus=true
local sendKey
local activeKeys={}
local directHeld={}
local function connect(signal,callback)
    local c=signal:Connect(function(...) if not unloaded then callback(...) end end)
    table.insert(connections,c)
    return c
end
-- Experimental travel. Normal humanoid movement only; gates remain manual.
local travelCleanup,travelStop,resourceStop,espCleanup
local visualProfiles={}
local autoResourceActive=false
local travelSprintToggle
sprintState.leo.button=switch(combat,"Auto Pin Escape",260,0,224,nil,40)
sprintState.button=switch(combat,"Auto sprint",260,340,224)
 do
    local PathfindingService=game:GetService("PathfindingService")
    local experimental=pages.Experimental
    label(experimental,"Experimental",0,0,480,28,19,true)
    experimental.CanvasSize=UDim2.fromOffset(0,1528)
    ;(function()
        local floors={[126607615038559]=1,[79696697291467]=2,[95274786237968]=3,
            [79592993776638]=4,[111863299469979]=35,[74081841333631]=55}
        local here=floors[game.PlaceId]
        local jump=smallButton(experimental,"Player Finder",333,0,147,32)
        local quick=smallButton(experimental,"Join by ID",215,0,105,32)
        connect(quick.Activated,function() experimental.CanvasPosition=Vector2.new(0,664) end)
        connect(jump.Activated,function() experimental.CanvasPosition=Vector2.new(0,578) end)
        local card=aurora.card(experimental,594,354)
        label(card,"PLAYER FINDER",18,12,200,24,12,true,COLORS.white)
        local mode=smallButton(card,"By username",300,10,158,30)
        local box=new("TextBox",card,{Position=UDim2.fromOffset(18,53),Size=UDim2.fromOffset(293,38),
            BackgroundColor3=COLORS.panel,BorderSizePixel=0,Text="",ClearTextOnFocus=false,
            PlaceholderText="Roblox username",PlaceholderColor3=COLORS.dim,TextColor3=COLORS.text,
            TextSize=13,Font=Enum.Font.Gotham})
        round(box,9);stroke(box,COLORS.rowStroke)
        local search=smallButton(card,"Find",325,53,133,38)
        local note=label(card,"",18,178,440,50,13,true,COLORS.text)
        note.TextWrapped=true
        local join=smallButton(card,"Join server",325,231,133,36)
        local detail=label(card,"",18,231,297,36,12,false,COLORS.dim)
        detail.TextWrapped=true
        line(card,18,278,440,1)
        local hint=label(card,"",18,284,440,52,12,false,COLORS.dim)
        hint.TextWrapped=true
        local link=new("TextBox",card,{Position=UDim2.fromOffset(18,313),Size=UDim2.fromOffset(440,28),
            BackgroundColor3=COLORS.panel,BorderSizePixel=0,Text="",TextEditable=false,ClearTextOnFocus=false,
            TextColor3=COLORS.white,TextSize=12,Font=Enum.Font.Gotham,Visible=false})
        round(link,7)
        local follow=smallButton(card,"Copy join link",325,231,133,36)
        local profile=new("Frame",card,{Position=UDim2.fromOffset(18,105),Size=UDim2.fromOffset(440,68),
            BackgroundColor3=COLORS.surface,BorderSizePixel=0,Visible=false})
        round(profile,11)
        local avatar=new("ImageLabel",profile,{Position=UDim2.fromOffset(8,8),Size=UDim2.fromOffset(52,52),
            BackgroundColor3=COLORS.panel,BorderSizePixel=0,Image=""})
        round(avatar,26)
        local account=label(profile,"",72,7,222,25,13,true,COLORS.white)
        local number=new("TextBox",profile,{Position=UDim2.fromOffset(72,34),Size=UDim2.fromOffset(222,24),
            BackgroundTransparency=1,Text="",TextEditable=false,ClearTextOnFocus=false,
            TextColor3=COLORS.text,Font=Enum.Font.Gotham,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left})
        local copy=smallButton(profile,"Copy User ID",307,16,125,36)
        local function copyId()
            if unloaded or not profile.Visible or number.Text=="" then return end
            local id=number.Text
            local success=type(setclipboard)=="function" and pcall(setclipboard,id)
            if not unloaded and number.Text==id then copy.Text=success and "ID copied" or "Select ID" end
        end
        connect(copy.Activated,copyId)
        local function hideProfile()
            profile.Visible=false;avatar.Image="";number.Text="";account.Text=""
            copy.Text="Copy User ID"
        end
        local followURL
        local function clearFollow()
            followURL=nil;follow.Visible=false;follow.Text="Copy join link"
        end
        connect(follow.Activated,function()
            if unloaded or not followURL or not follow.Visible then return end
            local url=followURL
            local copied=type(setclipboard)=="function" and pcall(setclipboard,url)
            if unloaded or followURL~=url then return end
            link.Text=url
            follow.Text=copied and "Copied" or "Select URL"
            hint.Text=copied and "Paste in your browser to ask Roblox to join." or "Copy this URL and open it in your browser."
        end)
        local byServer,busy,revision,selected,waitUntil=false,false,0,nil,0
        local function reset()
            revision=revision+1
            hideProfile()
            clearFollow()
            selected=nil;join.Visible=false;link.Visible=false;link.Text=""
            detail.Text="";search.Text="Find"
            note.Text=byServer and "Enter the exact server name they shared." or "Find a @username to copy their User ID."
            hint.Size=UDim2.fromOffset(440,52)
            hint.Text=byServer and "Only servers listed on your current floor can be joined. This search does not verify who is inside."
                or "For non-friends, try a Roblox join link or search by shared server name."
        end
        reset()
        connect(box:GetPropertyChangedSignal("Text"),reset)
        connect(mode.Activated,function()
            byServer=not byServer
            mode.Text=byServer and "By server name" or "By username"
            box.PlaceholderText=byServer and "Shared server name" or "Roblox username"
            box.Text="";reset()
        end)
        local function run(wantJoin)
            if busy or unloaded or (wantJoin and not selected) then return end
            if os.clock()<waitUntil then note.Text="Join requested. Allow up to 20 seconds." return end
            local query=box.Text:match("^%s*(.-)%s*$")
            local named=byServer
            if not named then query=query:gsub("^@","") end
            if query=="" or (not named and not query:match("^[%w_]+$")) then
                note.Text=named and "Enter a server name." or "Enter a Roblox username.";return
            end
            local token,previous=revision,selected
            local function valid() return not unloaded and token==revision and card.Parent~=nil end
            hideProfile()
            clearFollow()
            busy=true;selected=nil;join.Visible=false;detail.Text="";link.Visible=false
            note.Text=wantJoin and "Rechecking server…" or "Searching…"
            search.Text="Checking…"
            local ok,msg=pcall(function()
                local job
                if not named then
                    local found,uid=pcall(function() return Players:GetUserIdFromNameAsync(query) end)
                    if not valid() then return end
                    if not found or not uid then return "Couldn't resolve that username. Check spelling or retry." end
                    number.Text=string.format("%.0f",uid)
                    account.Text="@"..query
                    avatar.Image="rbxthumb://type=AvatarHeadShot&id="..number.Text.."&w=150&h=150"
                    profile.Visible=true
                    if not wantJoin then copyId() end
                    if not valid() then return end
                    if Players:GetPlayerByUserId(uid) then
                        return "Already in your server"..(here and " on Floor "..here or "").."."
                    end
                    link.Text="https://www.roblox.com/users/"..uid.."/profile"
                    link.Visible=true;hint.Size=UDim2.fromOffset(440,26)
                    hint.Text="Copy the profile URL to check for Join Experience."
                    local function offerFollow()
                        -- Roblox resolves the destination when the link is opened.
                        -- Never send a user ID to the game server as an instance ID.
                        followURL="https://www.roblox.com/games/start?userId="..uid
                        follow.Visible=true
                        detail.Text="Check their game before opening."
                        return "Server unknown. A join link can open another game or floor if their joins are enabled."
                    end
                    local success,online=pcall(function() return player:GetFriendsOnline(200) end)
                    if not valid() then return end
                    if not success or type(online)~="table" then return offerFollow() end
                    for _,f in pairs(online) do
                        if f.VisitorId==uid and f.LocationType==4 then
                            local floor=floors[f.PlaceId]
                            if f.PlaceId~=game.PlaceId then
                                if floor then detail.Text="Place ID "..tostring(f.PlaceId);return "Floor "..floor.." · Travel there and search again." end
                                return "No visible Link Start floor for this player."
                            end
                            job=f.GameInstanceId or f.GameId
                            break
                        end
                    end
                    if type(job)~="string" or job=="" then return offerFollow() end
                    if job==game.JobId then return "Already in your server." end
                end
                local folder=RS:FindFirstChild("Remotes")
                local request=folder and folder:FindFirstChild("ServerListRequest")
                if not request then return "Server browser unavailable here." end
                local list=request:InvokeServer("List",job and {job} or {})
                if not valid() then return end
                if type(list)~="table" or type(list.servers)~="table" then return "Server list unavailable. Retry shortly." end
                if here and list.floor and list.floor~=here then return "Floor changed. Refresh the list." end
                local row
                for _,s in pairs(list.servers) do
                    if (named and type(s.name)=="string" and s.name:lower()==query:lower()) or (job and s.id==job) then
                        if row then return "Multiple servers match. Check the in-game browser." end
                        row=s
                    end
                end
                if not row then return "No matching server listed on this floor. Try refreshing." end
                local floor=list.floor or here
                detail.Text=(floor and "Floor "..floor or "Current floor").."  ·  "..tostring(row.players or "?").."/"..tostring(row.max or "?").." players"   .."\nPlace ID "..tostring(game.PlaceId)
                local name=tostring(row.name or "Server")
                if row.here or row.id==game.JobId then return name.." · Already here" end
                if row.full or (row.max and row.players and row.players>=row.max) then return name.." · Full" end
                if type(row.id)~="string" or row.id=="" or not row.max or not row.players then return "Missing server details. Refresh." end
                if wantJoin and previous==row.id then
                    waitUntil=os.clock()+20
                    local accepted,reason=request:InvokeServer("Join",row.id)
                    if not accepted then waitUntil=0;return reason or "Join declined. Refresh and try again." end
                    return "Join requested for "..name.."."
                end
                selected=row.id;join.Visible=true
                return (wantJoin and "Server changed. Review before joining. " or "")..name..(type(row.region)=="string" and row.region~="" and " · "..row.region or "")
            end)
            busy=false
            if valid() then
                search.Text="Refresh"
                note.Text=ok and tostring(msg or "Refresh to retry.") or "Lookup unavailable. Please retry shortly."
            end
        end
        connect(search.Activated,function() run(false) end)
        connect(box.FocusLost,function(enter) if enter then run(false) end end)
        connect(join.Activated,function() run(true) end)
        local ids=aurora.card(experimental,962,201)
        label(ids,"JOIN BY ID",18,10,180,24,12,true,COLORS.white)
        local copyPlace=smallButton(ids,"Copy Place ID",179,9,133,30)
        local copyJob=smallButton(ids,"Copy Job ID",325,9,133,30)
        local field=new("TextBox",ids,{Position=UDim2.fromOffset(18,51),Size=UDim2.fromOffset(293,38),
            BackgroundColor3=COLORS.panel,BorderSizePixel=0,Text="",ClearTextOnFocus=false,
            PlaceholderText="Paste Place ID or Job ID",PlaceholderColor3=COLORS.dim,
            TextColor3=COLORS.text,TextSize=12,Font=Enum.Font.Gotham})
        round(field,9);stroke(field,COLORS.rowStroke)
        local go=smallButton(ids,"Join",325,51,133,38)
        local status=label(ids,"",18,93,440,48,12,true,COLORS.text)
        status.TextWrapped=true
        local help=label(ids,"Copy buttons share your current location. For a specific server, paste its Job ID while on the same floor.",18,142,440,48,12,false,COLORS.dim)
        help.TextWrapped=true
        local gates,opened={},-100
        local folder=RS:FindFirstChild("Remotes")
        local event=folder and folder:FindFirstChild("GateEvent")
        if event and event.OnClientEvent then
            connect(event.OnClientEvent,function(kind,data)
                if kind~="Open" or type(data)~="table" or type(data.floors)~="table" then return end
                gates={};opened=os.clock()
                for _,v in pairs(data.floors) do
                    if type(v)=="table" and v.floor then gates[v.floor]=v.open==true and not v.here end
                end
            end)
        end
        local function parse()
            local raw=field.Text:match("^%s*(.-)%s*$")
            if raw=="" then return nil,nil,"Place ID selects a floor. Job ID selects one server." end
            if raw:match("^%d+$") then
                local floor=floors[tonumber(raw)]
                if not floor then return nil,nil,"Unknown Link Start Place ID. A User ID identifies a player only." end
                return floor,nil,floor==here and "Join another available server on Floor "..floor.."." or "Floor "..floor.." · Open the teleport gate before joining."
            end
            if #raw==36 and raw:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") then
                return here,raw:lower(),"Check this server on your current floor."
            end
            return nil,nil,"Paste a numeric Place ID or a full Roblox Job ID."
        end
        local serial=0
        local function preview()
            serial=serial+1
            local _,_,msg=parse()
            status.Text=msg
        end
        preview()
        connect(field:GetPropertyChangedSignal("Text"),preview)
        local function share(value,title)
            if not value or value=="" then status.Text="No current "..title.." available.";return end
            if type(setclipboard)=="function" and pcall(setclipboard,value) then
                status.Text="Copied your current "..title.."."
            else
                field.Text=value;status.Text="Select the "..title.." above to copy it."
            end
        end
        connect(copyPlace.Activated,function() share(string.format("%.0f",game.PlaceId),"Place ID") end)
        connect(copyJob.Activated,function() share(game.JobId,"Job ID") end)
        connect(go.Activated,function()
            if busy or os.clock()<waitUntil then status.Text="A lookup or join is already in progress.";return end
            local floor,job,msg=parse()
            if not floor and not job then status.Text=msg;return end
            if job==game.JobId:lower() then status.Text="Already in this server.";return end
            local token=serial
            busy=true;go.Text="Checking…"
            local ok,result=pcall(function()
                if not folder then return "Travel unavailable here." end
                if not job and floor~=here then
                    if os.clock()-opened>30 then return "Open the teleport gate and click Join within 30 seconds." end
                    if not gates[floor] then return "This floor is unavailable at the gate." end
                    folder:FindFirstChild("GateRequest"):FireServer("Travel",floor)
                    waitUntil=os.clock()+5
                    return "Requested travel to Floor "..floor.."."
                end
                local request=folder:FindFirstChild("ServerListRequest")
                local list=request:InvokeServer("List",job and {job} or {})
                if unloaded or serial~=token then return end
                if type(list)~="table" or type(list.servers)~="table" or (list.floor and here and list.floor~=here) then
                    return "Server list unavailable. Try again."
                end
                for _,s in ipairs(list.servers) do
                    if type(s.id)=="string" and s.id~="" and not s.here and s.id~=game.JobId and (not job or s.id:lower()==job) then
                        if not s.full and type(s.players)=="number" and type(s.max)=="number" and s.players<s.max then
                            local accepted,reason=request:InvokeServer("Join",s.id)
                            if accepted~=true then return reason or "Join declined." end
                            waitUntil=os.clock()+20
                            return "Join requested for "..tostring(s.name or s.id).."."
                        elseif job then return "That server is full or capacity is unknown." end
                    end
                end
                return job and "Job ID not listed on this floor." or "No other available servers listed."
            end)
            busy=false
            if not unloaded then
                go.Text="Join"
                if serial==token then status.Text=ok and tostring(result) or "Request failed. Please retry." end
            end
        end)
    end)()

    local destination=aurora.destination(experimental)
    heading(experimental,"NAVIGATION",4,177,476)
    local auto=aurora.control(experimental,217,"Auto travel","Sprint on foot or ride on Floors 1–3","travel")
    local guide=aurora.control(experimental,295,"Route indicator","Show the path and direction arrow","guide")
    local hallBtn=aurora.control(experimental,373,"Hallway path","Blue floor line to the selected destination","guide")
    local routeCard=aurora.card(experimental,457,119)
    local mode=label(routeCard,"ROUTE STATUS",18,14,275,20,11,true,COLORS.white)
    local status=label(routeCard,"Turn on a travel option to start.",18,42,292,60,13,false,COLORS.text)
    status.TextYAlignment=Enum.TextYAlignment.Top
    local cancel=smallButton(routeCard,"Cancel route",325,40,133,39)
    cancel.TextColor3=Color3.fromRGB(255,191,196)
    local entries={
        [126607615038559]={floor=1,at=Vector3.new(0,47,-1538)},
        [79696697291467]={floor=2,at=Vector3.new(124,-0.3,2151.3)},
        [95274786237968]={floor=3,at=Vector3.new(0,11.08,-677.8)},
    }
    local maps,heartwood
    local function getMaps()
        if maps then return maps end
        local sh=RS:FindFirstChild("Shared")
        local mod=sh and sh:FindFirstChild("LabyrinthMaps")
        if mod then local ok,m=pcall(require,mod);if ok then maps=m end end
        return maps
    end
    -- Floor 3's newer labyrinth is in a separate world-space region and
    -- contains three stacked grids connected by gated halls.
    local function getHeartwood()
        if heartwood then return heartwood end
        local sh=RS:FindFirstChild("Shared")
        local mod=sh and sh:FindFirstChild("HeartwoodData")
        if mod then local ok,m=pcall(require,mod);if ok then heartwood=m end end
        return heartwood
    end
    local function heartwoodLevel(pos)
        local hw=getHeartwood()
        if not hw then return nil,nil end
        local ok,level=pcall(hw.levelAt,pos)
        if not ok then level=nil end
        local good,hall=pcall(hw.hallAt,pos)
        return level,good and hall or nil
    end
    local function mapAt(floor,pos)
        local m=getMaps()
        if not m then return nil end
        local ok,map,col,row=pcall(m.at,floor,pos)
        if ok and map then return map,col,row end
        if floor~=3 then return nil end
        -- A ramp or tall character can exceed the map's vertical bounds.
        -- Use the game's level classifier, not the closest stacked grid.
        local level=heartwoodLevel(pos)
        if not level then return nil end
        for _,candidate in ipairs(m.list or {}) do
            if candidate.floor==3 and candidate.level==level and candidate.cell then
                local x=math.floor((pos.X-candidate.origin.X)/candidate.cell)
                local z=math.floor((pos.Z-candidate.origin.Z)/candidate.cell)
                if m.walkable(candidate,x,z) then return candidate,x,z end
            end
        end
        return nil
    end
    local walk,show,boss=false,false,false
    local insideThird=false
    sprintState.travelActive=function() return walk end
    local revision=0
    local path,points,blocked,goal,goalName=nil,nil,nil,nil,nil
    local index=1
    local calculating=false
    local nextPlan,lastProgress,bestDistance,lastVisual,lastGoalCheck=0,0,math.huge,0,0
    local failed=0
    local folder,arrow,arrowText,detail
    local visual={oct=nil,turnText=nil,cache=nil}
    local manualRoute={checkAt=0,replanAt=0,lastPos=nil,path=nil,backSince=nil,checkedBackAt=0}
    local movingHumanoid
    local segmentGoal,blockedAt
    local prefetched,prefetchBusy=nil,false
    local dots={}
    local nextPrefetch=0
    local routeEpoch=0
    local wallRetries,lastWallRetry,wallCheckAt,wallCheckIndex,wallCheckClear=0,0,0,0,true
    local sprintOwned,sprintKeyHeld,sprintBusy=false,false,false
    local sprintEpoch,nextSprint,syntheticUntil=0,0,0
    local mount={rig=nil,waiting=nil}
    function mount.active()
        return entries[game.PlaceId]~=nil and player:GetAttribute("Riding")~=nil
    end
    function mount.exclude(c)
        local list={c}
        if folder then table.insert(list,folder) end
        if mount.rig and mount.active() then table.insert(list,mount.rig) end
        return list
    end
    local function stopSprint()
        sprintEpoch=sprintEpoch+1;sprintBusy=false
        if sprintKeyHeld and sendKey then
            syntheticUntil=os.clock()+.2
            pcall(sendKey,Enum.KeyCode.W,false)
        elseif sprintOwned and travelSprintToggle and player:GetAttribute("Sprinting")==true then
            pcall(travelSprintToggle)
        end
        sprintKeyHeld=false;sprintOwned=false;nextSprint=0
    end
    local function requestSprint(now)
        if not walk or (focus and UIS:GetFocusedTextBox()) or sprintBusy or now<nextSprint then return end
        if player:GetAttribute("Sprinting")==true then return end
        nextSprint=now+.85
        if travelSprintToggle then
            local ok=pcall(travelSprintToggle)
            if ok and player:GetAttribute("Sprinting")==true then sprintOwned=true;return end
        end
        -- Never simulate a keyboard press when another application has focus.
        -- A held W overrides the mount's world-space steering input.
        if mount.active() then return end
        if not focus or not sendKey or (UIS:IsKeyDown(Enum.KeyCode.W) and not sprintKeyHeld) then return end
        sprintBusy=true;local token=sprintEpoch
        task.spawn(function()
            local function valid() return not unloaded and walk and focus and token==sprintEpoch end
            syntheticUntil=os.clock()+.55
            if sprintKeyHeld then pcall(sendKey,Enum.KeyCode.W,false);sprintKeyHeld=false;task.wait(.035) end
            if not valid() then return end
            local ok=pcall(sendKey,Enum.KeyCode.W,true)
            if not ok then sprintBusy=false;return end
            sprintKeyHeld=true
            task.wait(.045)
            if not valid() then return end
            pcall(sendKey,Enum.KeyCode.W,false);sprintKeyHeld=false
            task.wait(.045)
            if not valid() then return end
            ok=pcall(sendKey,Enum.KeyCode.W,true)
            sprintKeyHeld=ok;sprintOwned=ok;sprintBusy=false
        end)
    end
    local function setStatus(s) if not unloaded and status.Parent then status.Text=s end end
    local function paint()
        paintSwitch(auto,walk);paintSwitch(guide,show and not mount.hallway);paintSwitch(hallBtn,mount.hallway==true)
        destination.Text=mount.hallway and (boss and "Boss door / next door" or "Labyrinth entrance") or boss and "Boss room / next door" or (insideThird and "Next door" or "Labyrinth entrance")
        mode.Text=mount.hallway and "HALLWAY PATH" or walk and (show and "TRAVEL + GUIDE" or "AUTO TRAVEL") or (show and "GUIDE ONLY" or "ROUTE STATUS")
        cancel.TextColor3=(walk or show) and COLORS.red or COLORS.dim
    end
    local function characterParts()
        local c=player.Character
        local h=c and c:FindFirstChildOfClass("Humanoid")
        local r=c and c:FindFirstChild("HumanoidRootPart")
        if not h or not r or h.Health<=0 then return end
        if mount.active() then
            if type(player:GetAttribute("RideWith"))=="number" then return nil,nil,nil,"Passenger: only the mount driver can travel." end
            local group=workspace:FindFirstChild("Mounts")
            local rig=group and group:FindFirstChild(tostring(player.UserId))
            local root=rig and rig:FindFirstChild("HumanoidRootPart")
            local animal=rig and rig:FindFirstChildOfClass("Humanoid")
            -- A manual route guide only needs a position. Keep the
            -- indicator alive while the rig or driver state is replicating.
            if entries[game.PlaceId] and show and not walk then
                if root and (not animal or animal.Health>0) then return c,h,root,nil,rig end
                return c,h,r,nil,rig
            end
            if not root or not animal or not h.PlatformStand then return c,h,nil,"wait" end
            if animal.Health<=0 then return end
            -- The native mount reads the rider's MoveDirection and drives
            -- its own humanoid. Measure progress using the animal's root.
            return c,h,root,nil,rig
        end
        if h.Sit and entries[game.PlaceId] and show and not walk then return c,h,r end
        if h.Sit or player:GetAttribute("Riding")~=nil then return end
        return c,h,r
    end
    local function clearVisuals()
        if folder then folder:Destroy();folder=nil end
        table.clear(dots)
        visual.oct=nil;visual.turnText=nil;visual.cache=nil
        if arrow then arrow:Destroy();arrow=nil;arrowText=nil;detail=nil end
    end
    local function stopMovement()
        if movingHumanoid and movingHumanoid.Parent then pcall(function() movingHumanoid:Move(Vector3.zero,false) end) end
        movingHumanoid=nil
    end
    local function invalidate()
        revision=revision+1;routeEpoch=routeEpoch+1
        if prefetched then prefetched.path:Destroy();prefetched=nil end
        prefetchBusy=false;nextPrefetch=0
        if blocked then blocked:Disconnect();blocked=nil end
        if path then path:Destroy();path=nil end
        points=nil;index=1;calculating=false;nextPlan=0;bestDistance=math.huge;segmentGoal=nil;blockedAt=nil
        manualRoute.checkAt=0;manualRoute.lastPos=nil;manualRoute.path=nil;manualRoute.backSince=nil;manualRoute.checkedBackAt=0
        clearVisuals()
    end
    local function stop(s)
        wallRetries=0;wallCheckAt=0
        if mount.hallway then goal=nil;lastGoalCheck=0 end
        mount.hallway=false;walk=false;show=false;stopMovement();stopSprint();invalidate();paint();setStatus(s or "Route canceled.")
    end
    function sprintState.routeSnapshot()
        return {boss=boss,guide=show,hallway=mount.hallway==true}
    end
    function sprintState.routeLoad(saved)
        if type(saved)~="table" then return end
        stop()
        goal=nil;failed=0;lastGoalCheck=0;lastVisual=0
        boss=saved.boss==true
        mount.hallway=saved.hallway==true
        show=mount.hallway or saved.guide==true
        paint();setStatus(show and "Locating destination…" or "Route settings loaded.")
    end
    travelStop=stop
    travelCleanup=function()
        walk=false;show=false;stopMovement();stopSprint();invalidate()
        pcall(function() Run:UnbindFromRenderStep("RinHubTravel") end)
    end
    -- Inside Heartwood each map ends one cell before the stairs. The hall
    -- and its upper exit share X/Z, so use height to choose the next leg.
    local function thirdLeg(hw,pos,hall)
        local parts=workspace:FindFirstChild("Floor3Parts")
        local lab=parts and parts:FindFirstChild("Labyrinth")
        local model=lab and lab:FindFirstChild("BossDoor")
        local door=model and model:FindFirstChild("Door")
        local base=door and door:IsA("BasePart") and (door.Position-Vector3.new(0,door.Size.Y*.5,0))
            or Vector3.new(0,530.58,-794.734)
        local d=pos-base
        if math.abs(d.Y)<50 and math.abs(d.X)<300 and math.abs(d.Z)<300 then
            return base+Vector3.new(0,0,-4),"Summit boss door"
        end
        if not (hw and hw.Halls and hw.Levels and hw.Origin) then return end
        local here=pos-hw.Origin
        for i,h in ipairs(hw.Halls) do
            local layer=hw.Levels[i]
            local gate=h.inGate
            if layer and gate and h.landing then
                local delta=here-layer.exit
                local approach=math.abs(delta.X)<=24 and delta.Z*gate.z.Z<=12
                    and math.abs(here.Z-gate.p.Z)<=82 and math.abs(here.Y-h.Hf)<=12
                local upper=math.abs(here.Y-h.Ht)<=8 and math.abs(here.X-h.landing.X)<=24
                    and math.abs(here.Z-h.landing.Z)<=24
                if upper then
                    if h.last then return hw.Origin+(h.door or h.landing),"Summit teleporter" end
                    local nextLayer=hw.Levels[i+1]
                    if nextLayer then return hw.Origin+nextLayer.entry,"Enter "..nextLayer.name end
                elseif hall==i then
                    return hw.Origin+h.landing,"Climb stairs "..i
                elseif approach then
                    return hw.Origin+Vector3.new(gate.p.X,h.Hf,gate.p.Z)-gate.z*12,"Stairs "..i
                end
            end
        end
    end
    local function selectGoal(pos)
        local entry=entries[game.PlaceId]
        if not entry then return nil,"Unsupported floor" end
        local map=mapAt(entry.floor,pos)
        local hw=entry.floor==3 and getHeartwood() or nil
        local level,hall
        if hw then level,hall=heartwoodLevel(pos) end
        insideThird=entry.floor==3 and (map~=nil or level~=nil or hall~=nil)
        if mount.hallway and not boss then
            -- Floor 3's interior is separate from the exterior gate. Route
            -- back to the entrance of this layer, never through the void.
            if insideThird and hw then
                local layer=hw.Levels and hw.Levels[(map and map.level) or level or hall]
                if layer and layer.entry then return hw.Origin+layer.entry,"Level entrance" end
                return nil,"Move into a mapped hall to locate the entrance."
            end
            return entry.at,"Labyrinth entrance"
        end
        if show and entry.floor==3 then
            local target,name=thirdLeg(hw,pos,hall)
            if target then insideThird=true;return target,name end
        end
        -- Default navigation should head deeper once the player has entered
        -- Floor 3, not attempt a path back to the distant exterior portal.
        if boss or insideThird then
            if map then
                if map.kind=="graph" and map.nodes and map.nodes[map.goal] then
                    local n=map.nodes[map.goal]
                    return map.origin+Vector3.new(n.x,n.y,n.z),"Boss room"
                elseif map.door and map.cell then
                    local d=map.door
                    local target=map.origin+Vector3.new((d.c+.5)*map.cell,0,(d.r+.5)*map.cell)
                    -- Floor 2: the map marker is a cell, not the door itself.
                    -- Aim at the marked side, inside the corridor so the closed gate stays manual.
                    if map.floor==2 then
                        local offset=map.cell*.5-5
                        local direction=({N=Vector3.new(0,0,-1),S=Vector3.new(0,0,1),W=Vector3.new(-1,0,0),E=Vector3.new(1,0,0)})[d.side]
                        if direction then target=target+direction*offset end
                    end
                    -- Map origins are at the bottom of each ramping level.
                    -- The exit can be 39–45 studs higher than the origin.
                    local data=hw and map.level and hw.Levels and hw.Levels[map.level]
                    if data and data.exit then target=Vector3.new(target.X,hw.Origin.Y+data.exit.Y,target.Z) end
                    return target,map.level and ("Next door: "..(map.levelName or map.name)) or "Boss door"
                end
            end
            if hw and hall and hw.Halls and hw.Halls[hall] then
                local data=hw.Halls[hall]
                if data.landing then return hw.Origin+data.landing,data.last and "Boss door landing" or "Next hall landing" end
            end
            if hw and level and hw.Levels and hw.Levels[level] then
                local data=hw.Levels[level]
                if data.exit then return hw.Origin+data.exit,"Next door: "..data.name end
            end
        end
        -- Never route to an exterior portal from an unrecognized position
        -- within the separate Heartwood interior region.
        if hw and hw.Origin then
            local relative=pos-hw.Origin
            if math.abs(relative.X)<650 and relative.Z>-60 and relative.Z<1300 and relative.Y>-15 and relative.Y<600 then
                insideThird=true
                if relative.Z<96 and math.abs(relative.X)<90 and relative.Y<40 and hw.Levels and hw.Levels[1] then
                    return hw.Origin+hw.Levels[1].entry,"Roots entrance"
                end
                return nil,"Inside Floor 3: move into a mapped corridor or hall and retry."
            end
        end
        return entry.at,boss and "Labyrinth entrance (enter manually)" or "Labyrinth entrance"
    end
    local function groundAt(pos,c,up,down)
        local ray=RaycastParams.new();ray.FilterType=Enum.RaycastFilterType.Exclude
        ray.FilterDescendantsInstances=mount.exclude(c);ray.RespectCanCollide=true
        return workspace:Raycast(pos+Vector3.new(0,up,0),Vector3.new(0,-down,0),ray)
    end
    local function travelGround(target,c)
        if insideThird then
            -- Start above a nearby ramp but below the typical ceiling.
            local hit=groundAt(target,c,10,38)
            if hit and hit.Normal.Y>.45 and hit.Material~=Enum.Material.Water then return hit.Position end
        end
        local hit=groundAt(target,c,8,24)
        return hit and hit.Normal.Y>.45 and hit.Material~=Enum.Material.Water and hit.Position or target
    end
    local function flatDistance(a,b)
        local d=a-b;return Vector2.new(d.X,d.Z).Magnitude
    end
    local function reached(pos,target,dist)
        return flatDistance(pos,target)<=dist and math.abs(pos.Y-target.Y)<=8
    end
    local function corridorTarget(pos,raw)
        local entry=entries[game.PlaceId];local m=getMaps()
        if not entry or not m then return raw end
        local map,col,row=mapAt(entry.floor,pos)
        if not map then return raw end
        if map.kind=="graph" then
            -- The game has an explicit graph for some older maps.
            if not (boss or insideThird) or not m.routeNodes then return raw end
            local good,route=pcall(m.routeNodes,map,string.rep("1",#map.nodes),col)
            if good and route and #route>1 then
                local n=map.nodes[route[math.min(#route,3)]]
                if n then return map.origin+Vector3.new(n.x,n.y,n.z) end
            end
            return raw
        end
        if not map.cell or not map.entrance or not map.door or not m.open then return raw end
        local goalCol=math.floor((raw.X-map.origin.X)/map.cell)
        local goalRow=math.floor((raw.Z-map.origin.Z)/map.cell)
        if not m.walkable(map,goalCol,goalRow) then return raw end
        local function id(c,r) return r*map.cols+c+1 end
        local start,finish=id(col,row),id(goalCol,goalRow)
        if start==finish then return raw end
        local queue={start};local seen={[start]=0};local head=1
        local dirs={{"N",0,-1},{"S",0,1},{"W",-1,0},{"E",1,0}}
        while head<=#queue and seen[finish]==nil do
            local k=queue[head];head=head+1
            local x=(k-1)%map.cols;local z=math.floor((k-1)/map.cols)
            for _,d in ipairs(dirs) do
                if m.open(map,x,z,d[1]) then
                    local n=id(x+d[2],z+d[3]);if seen[n]==nil then seen[n]=k;queue[#queue+1]=n end
                end
            end
        end
        if seen[finish]==nil then return raw end
        local chain={};local n=finish
        while n~=start do table.insert(chain,1,n);n=seen[n] end
        -- Look several corridor cells ahead, but keep local pathfinding bounded.
        local limit=math.min(#chain,math.max(1,math.floor(145/map.cell)))
        -- Keep each mapped turn as a real destination. Never target a cell
        -- diagonally across a wall simply because it is close in world space.
        local count=1
        local dx=(chain[1]-1)%map.cols-col
        local dz=math.floor((chain[1]-1)/map.cols)-row
        for j=2,limit do
            local prev,cur=chain[j-1],chain[j]
            if (cur-1)%map.cols-(prev-1)%map.cols~=dx or math.floor((cur-1)/map.cols)-math.floor((prev-1)/map.cols)~=dz then break end
            count=j
        end
        n=chain[count]
        if n==finish then return raw end
        local x=(n-1)%map.cols;local z=math.floor((n-1)/map.cols)
        local target=map.origin+Vector3.new((x+.5)*map.cell,0,(z+.5)*map.cell)
        if map.floor==3 and map.level then
            -- Intermediate cell centers use the local elevation. Ground
            -- snapping below finds the ramp surface rather than the base.
            target=Vector3.new(target.X,pos.Y,target.Z)
        end
        return target
    end
    local function flat(v) return Vector3.new(v.X,0,v.Z) end
    -- Test the character's body width, not just a center ray. Waypoints are
    -- floor-level, while HumanoidRootPart is above the floor.
    local function clearLeg(pos,target,c,r)
        if not c or not r then return false end
        local d=flat(target-pos)
        if d.Magnitude<.65 then return true end
        local floorHit=groundAt(pos,c,1,10)
        local height=floorHit and math.clamp(pos.Y-floorHit.Position.Y,1.8,4.5) or 2.7
        local dest=target+Vector3.new(0,height,0)
        local delta=dest-pos
        local params=RaycastParams.new()
        params.FilterType=Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances=mount.exclude(c)
        params.RespectCanCollide=true
        params.CollisionGroup=r.CollisionGroup
        local width=math.clamp(math.max(r.Size.X,r.Size.Z)+.6,2.4,4)
        local ok,hit=pcall(function()
            return workspace:Blockcast(CFrame.new(pos),Vector3.new(width,1.7,width),delta,params)
        end)
        if not ok then return false end
        return hit==nil
    end
    local function atDestination(c,r)
        if not goal then return false end
        local target=travelGround(goal,c)
        local entry=entries[game.PlaceId]
        local radius=entry and entry.floor==2 and goalName=="Boss door" and 3 or 7
        return reached(r.Position,target,radius) and clearLeg(r.Position,target,c,r)
    end
    local function advance(list,i,pos,speed,c,r)
        -- A player may sprint past a waypoint between updates. Test along-track
        -- progress as well as distance, but do not skip jumps or sharp corners.
        while i<#list do
            local here,nextP=list[i],list[i+1]
            local d=flat(pos-here.Position)
            if math.abs(pos.Y-here.Position.Y)>8 then break end
            local nextDir=flat(nextP.Position-here.Position)
            local prevDir=i>1 and flat(here.Position-list[i-1].Position) or nextDir
            local turn=prevDir.Magnitude>.1 and nextDir.Magnitude>.1 and prevDir.Unit:Dot(nextDir.Unit)<.78
            local radius=turn and (mount.active() and 2.5 or 1.35) or math.clamp(1.8+speed*.055,2.2,3.4)
            if here.Action==Enum.PathWaypointAction.Jump then radius=1.8 end
            local passed=false
            if here.Action~=Enum.PathWaypointAction.Jump and not turn and prevDir.Magnitude>.1 then
                local along=d:Dot(prevDir.Unit)
                passed=along>=0 and along<=math.max(10,prevDir.Magnitude+4) and (d-prevDir.Unit*along).Magnitude<=4.5
            end
            -- Manual runners can already be beyond a corner on the outgoing corridor.
            if not walk and not passed and here.Action~=Enum.PathWaypointAction.Jump and nextDir.Magnitude>.1 then
                local along=d:Dot(nextDir.Unit)
                passed=along>=1.5 and along<=nextDir.Magnitude+3 and (d-nextDir.Unit*along).Magnitude<=3
            end
            if here.Action==Enum.PathWaypointAction.Jump and (d.Magnitude>radius or not r or math.abs(r.AssemblyLinearVelocity.Y)<1) then break end
            if (d.Magnitude<=radius or passed) and nextP.Action~=Enum.PathWaypointAction.Jump and clearLeg(pos,nextP.Position,c,r) then
                i=i+1
            elseif here.Action==Enum.PathWaypointAction.Jump and d.Magnitude<=radius and r and r.AssemblyLinearVelocity.Y>1 then
                i=i+1
            elseif d.Magnitude<=.9 and nextP.Action==Enum.PathWaypointAction.Jump then
                i=i+1
            else break end
        end
        return i
    end
    -- Manual guidance is a route, not a checklist. Rejoin a later segment
    -- only if we are physically close to it and can reach its forward end.
    -- Keep the strict auto-travel waypoint advancement untouched.
    local function manualRejoin(list,first,pos,c,r)
        -- Only the manual guide uses this. A shortcut does not have to pass
        -- through a waypoint or remain inside the old path's narrow ribbon.
        local function groundedShortcut(target)
            if not clearLeg(pos,target,c,r) then return false end
            local startHit=groundAt(pos,c,1,10)
            if not startHit then return false end
            local start=startHit.Position
            local delta=target-start
            local count=math.max(1,math.ceil(flat(delta).Magnitude/4))
            local last=start.Y
            for k=1,count do
                local sample=start+delta*(k/count)
                local hit=groundAt(sample,c,3,8)
                if not hit or hit.Normal.Y<.45 or hit.Material==Enum.Material.Water or math.abs(hit.Position.Y-last)>3.2 then return false end
                last=hit.Position.Y
            end
            return true
        end
        local best=nil
        local base=list[first]
        if not base then return nil end
        local via=flatDistance(pos,base.Position)
        local last=base.Position
        local velocity=flat(r.AssemblyLinearVelocity)
        local moving=velocity.Magnitude>5
        local radius=math.clamp(19+velocity.Magnitude*.32,20,34)
        for j=math.max(2,first),#list do
            local a,b=list[j-1],list[j]
            if j>first then via=via+flatDistance(last,b.Position);last=b.Position end
            local leg=flat(b.Position-a.Position)
            if leg.Magnitude>.15 then
                local rel=flat(pos-a.Position)
                local t=rel:Dot(leg)/(leg.Magnitude*leg.Magnitude)
                local clamped=math.clamp(t,0,1)
                local cross=(rel-leg*clamped).Magnitude
                local y=a.Position.Y+(b.Position.Y-a.Position.Y)*clamped
                local toward=flat(b.Position-pos)
                local distance=toward.Magnitude
                local aligned=not moving or distance<2 or velocity.Unit:Dot(toward.Unit)>-.25
                local onSegment=t>=-.2 and t<=1.15 and cross<=10
                local shortcut=j>first and via-distance>=3.5 and distance<=radius and aligned
                if (onSegment or shortcut) and math.abs(pos.Y-y)<=7
                    and b.Action~=Enum.PathWaypointAction.Jump and groundedShortcut(b.Position) then
                    best=j
                end
            end
        end
        return best
    end
    local function adopt(candidate,waypoints,target,r,token)
        if blocked then blocked:Disconnect();blocked=nil end
        if path then path:Destroy() end
        path=candidate;points=waypoints;segmentGoal=target;index=advance(points,1,r.Position,flat(r.AssemblyLinearVelocity).Magnitude,player.Character,r)
        lastProgress=os.clock();bestDistance=math.huge;lastVisual=0;blockedAt=nil;failed=0;wallCheckAt=0
        blocked=path.Blocked:Connect(function(i)
            if not unloaded and revision==token and i>=index then
                blockedAt=os.clock()
                if mount.hallway then invalidate();nextPlan=os.clock()+.1 end
            end
        end)
    end
    local function prefetch(c,r,raw)
        if os.clock()<nextPrefetch or prefetchBusy or prefetched or not points or not segmentGoal or reached(segmentGoal,raw,6) then return end
        local endpoint=points[#points].Position
        if not reached(r.Position,endpoint,math.clamp(flat(r.AssemblyLinearVelocity).Magnitude*1.1,15,35)) then return end
        local target=corridorTarget(endpoint+Vector3.new(0,3,0),raw)
        if reached(endpoint,target,6) then return end
        prefetchBusy=true;nextPrefetch=os.clock()+1;local token=revision;local epoch=routeEpoch
        task.spawn(function()
            local candidate
            local ok=pcall(function()
                local dest=travelGround(target,c)
                candidate=PathfindingService:CreatePath({AgentRadius=math.min(4.2,3.2+wallRetries*.3),AgentHeight=5,AgentCanJump=not mount.active(),AgentCanClimb=not mount.active(),WaypointSpacing=4,Costs={Water=math.huge}})
                candidate:ComputeAsync(endpoint,dest)
            end)
            if unloaded or revision~=token or routeEpoch~=epoch or player.Character~=c then if candidate then candidate:Destroy() end;return end
            prefetchBusy=false
            if ok and candidate and candidate.Status==Enum.PathStatus.Success then
                local list=candidate:GetWaypoints()
                if #list>1 then prefetched={path=candidate,points=list,target=target};lastVisual=0;return end
            end
            if candidate then candidate:Destroy() end
        end)
    end
    local function startPlan(c,h,r,raw,name)
        if calculating or os.clock()<nextPlan then return end
        if blocked then blocked:Disconnect();blocked=nil end
        if path then path:Destroy();path=nil end
        points=nil;index=1;stopMovement()
        if arrowText then arrowText.Text="…";detail.Text="UPDATING ROUTE" end
        visual.oct=nil;visual.cache=nil
        if visual.turnText then visual.turnText.Text="" end
        for _,dot in ipairs(dots) do dot.Transparency=1 end
        calculating=true;revision=revision+1;local token=revision
        local from=r.Position
        local localTarget=corridorTarget(from,raw)
        segmentGoal=localTarget;blockedAt=nil
        goal=raw;goalName=name
        setStatus("Finding a walkable route to "..name.."...")
        task.spawn(function()
            local candidate
            local ok,err=pcall(function()
                -- A streaming request loads destination geometry, not a movement request.
                if workspace.StreamingEnabled and (from-localTarget).Magnitude>150 then
                    pcall(function() player:RequestStreamAroundAsync(localTarget,3) end)
                end
                if unloaded or revision~=token or player.Character~=c then return end
                local target=travelGround(localTarget,c)
                candidate=PathfindingService:CreatePath({AgentRadius=math.min(4.2,3.2+wallRetries*.3),AgentHeight=5,AgentCanJump=not mount.active(),AgentCanClimb=not mount.active(),WaypointSpacing=4,Costs={Water=math.huge}})
                candidate:ComputeAsync(from,target)
            end)
            if unloaded or revision~=token or player.Character~=c then if candidate then candidate:Destroy() end;return end
            calculating=false
            if not ok or not candidate or candidate.Status~=Enum.PathStatus.Success then
                if candidate then candidate:Destroy() end
                stopSprint();failed=failed+1;nextPlan=os.clock()+3
                local entry=entries[game.PlaceId]
                if entry and entry.floor==2 and name=="Boss door" then
                    nextPlan=os.clock()+math.min(10,2+failed)
                    setStatus("Boss route blocked — move into a clear corridor; retrying.")
                elseif entry and entry.floor==3 and show then
                    nextPlan=os.clock()+math.min(3,failed*.75)
                    if failed>=3 and walk then walk=false;stopMovement();paint() end
                    setStatus("Floor 3: clear the gate or climb the stairs; guide retrying.")
                elseif failed>=3 then stop("No walkable route found. Move closer or enter the gate manually.")
                else setStatus("Route unavailable; retrying from your position...") end
                return
            end
            local waypoints=candidate:GetWaypoints()
            if #waypoints==0 then candidate:Destroy();failed=failed+1;nextPlan=os.clock()+2;setStatus("No waypoints — retrying.");return end
            local entry=entries[game.PlaceId]
            if entry and entry.floor==2 and name=="Boss door" then
                local target=travelGround(localTarget,c)
                if flatDistance(waypoints[#waypoints].Position,target)>4 then
                    candidate:Destroy();failed=failed+1;nextPlan=os.clock()+math.min(8,1+failed)
                    setStatus("Route segment incomplete — retrying toward boss door.");return
                end
            end
            adopt(candidate,waypoints,localTarget,r,token)
            setStatus("Route ready: "..name)
        end)
    end
    -- Manual-only synchronization. A shortcut may enter the next mapped
    -- corridor without ever touching the old segment's center waypoint.
    local function syncManual(c,h,r,now)
        if walk or not show or not points or not goal then return false end
        local state=manualRoute
        local pos=r.Position
        if state.path==points and now<state.checkAt and state.lastPos and flatDistance(pos,state.lastPos)<3 then return false end
        state.path=points;state.checkAt=now+.12;state.lastPos=pos
        local best=manualRejoin(points,index,pos,c,r)
        if best and best>index then
            index=best;bestDistance=math.huge;lastProgress=now;lastVisual=0
            visual.cache=nil;visual.oct=nil
        end
        local desired=corridorTarget(pos,goal)
        local changed=segmentGoal and (flatDistance(desired,segmentGoal)>7 or (not insideThird and math.abs(desired.Y-segmentGoal.Y)>8))
        -- The next segment may already be computed. Join it directly from
        -- our current position rather than returning to its first waypoint.
        if prefetched and (not changed or reached(prefetched.target,desired,7)) then
            local ahead=manualRejoin(prefetched.points,2,pos,c,r)
            if ahead then
                local nextRoute=prefetched;prefetched=nil
                routeEpoch=routeEpoch+1;prefetchBusy=false;nextPrefetch=0
                adopt(nextRoute.path,nextRoute.points,nextRoute.target,r,revision)
                index=math.max(index,ahead);visual.cache=nil;visual.oct=nil
                return false
            end
        end
        local p=points[index]
        local dist=p and flatDistance(pos,p.Position) or math.huge
        local velocity=flat(r.AssemblyLinearVelocity)
        local toPoint=p and flat(p.Position-pos)
        local movingPast=toPoint and toPoint.Magnitude>3.5 and velocity.Magnitude>5
            and velocity.Unit:Dot(toPoint.Unit)<-.45
            and dist>bestDistance+1.5
        if movingPast then state.backSince=state.backSince or now else state.backSince=nil end
        local staleBack=state.backSince and now-state.backSince>=.14 and now-state.checkedBackAt>=1.3
        if staleBack then state.checkedBackAt=now;state.backSince=nil end
        local missedEnd=index==#points and p and dist>5 and movingPast
        local offRoute=p and dist>12 and dist>bestDistance+7 and not best
        local blockedGuide=p and p.Action~=Enum.PathWaypointAction.Jump and not clearLeg(pos,p.Position,c,r)
        if now>=state.replanAt and (changed or missedEnd or offRoute or staleBack or (blockedGuide and now-lastWallRetry>.45)) then
            state.replanAt=now+.45;lastWallRetry=now
            -- Do not leave an obsolete arrow pointing backward while a fresh
            -- path is computing. Keep the billboard, but clear stale dots.
            revision=revision+1;routeEpoch=routeEpoch+1
            if prefetched then prefetched.path:Destroy();prefetched=nil end
            prefetchBusy=false;nextPrefetch=0
            if blocked then blocked:Disconnect();blocked=nil end
            if path then path:Destroy();path=nil end
            points=nil;index=1;segmentGoal=nil;calculating=false;nextPlan=0;bestDistance=math.huge
            startPlan(c,h,r,goal,goalName)
            if arrowText then arrowText.Text="…";detail.Text="REJOINING ROUTE" end
            return true
        end
        return false
    end
    -- Visual guide only: never modify the movement route or waypoint index.
    local function turnKind(a,b,c)
        local incoming,outgoing=flat(b-a),flat(c-b)
        if incoming.Magnitude<1.5 or outgoing.Magnitude<1.5 then return nil end
        local cosine=incoming.Unit:Dot(outgoing.Unit)
        if cosine>math.cos(math.rad(38)) then return nil end
        if cosine<-.80 then return "U-turn" end
        local right=Vector3.new(-incoming.Unit.Z,0,incoming.Unit.X)
        return outgoing.Unit:Dot(right)>0 and "Right turn" or "Left turn"
    end
    local function guidePoints()
        local list={}
        if not points then return list end
        for i=index,#points do list[#list+1]=points[i] end
        if prefetched and #list>0 and #prefetched.points>1 and reached(list[#list].Position,prefetched.points[1].Position,6) then
            for i=2,#prefetched.points do list[#list+1]=prefetched.points[i] end
        end
        return list
    end
    local function makeArrow(c)
        local head=c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart")
        if not head then return end
        arrow=new("BillboardGui",pg,{Name="RinRouteArrow",Adornee=head,Size=UDim2.fromOffset(206,76),StudsOffsetWorldSpace=Vector3.new(0,4.7,0),AlwaysOnTop=true,MaxDistance=90})
        local back=new("Frame",arrow,{Position=UDim2.fromOffset(2,2),Size=UDim2.fromOffset(202,70),BackgroundColor3=Color3.fromRGB(11,19,25),BackgroundTransparency=.12,BorderSizePixel=0})
        round(back,10)
        local edge=stroke(back,Color3.fromRGB(57,102,113));edge.Transparency=.23
        local iconBack=new("Frame",back,{Position=UDim2.fromOffset(8,10),Size=UDim2.fromOffset(46,46),BackgroundColor3=Color3.fromRGB(26,53,63),BorderSizePixel=0})
        round(iconBack,9)
        arrowText=label(iconBack,"↑",0,0,46,46,34,true,Color3.fromRGB(155,239,250),Enum.TextXAlignment.Center)
        local titleText=label(back,"ROUTE GUIDE",64,7,128,12,9,true,Color3.fromRGB(127,160,170))
        detail=label(back,"STRAIGHT",64,19,130,22,13,true,Color3.fromRGB(244,248,249))
        detail.TextWrapped=false;detail.TextTruncate=Enum.TextTruncate.AtEnd
        visual.turnText=label(back,"",64,41,130,20,10,false,Color3.fromRGB(155,239,250))
        visual.turnText.TextWrapped=false;visual.turnText.TextTruncate=Enum.TextTruncate.AtEnd
        local accent=new("Frame",back,{Position=UDim2.fromOffset(10,66),Size=UDim2.fromOffset(182,2),BackgroundColor3=Color3.fromRGB(77,188,210),BackgroundTransparency=.25,BorderSizePixel=0});round(accent,1)
    end
    function mount.drawHallway(c,r)
        local used,budget=0,260
        local blue=Color3.fromRGB(38,161,255)
        local up=Vector3.new(0,.16,0)
        local check=RaycastParams.new()
        check.FilterType=Enum.RaycastFilterType.Exclude
        check.FilterDescendantsInstances=mount.exclude(c)
        check.RespectCanCollide=true
        check.CollisionGroup=r.CollisionGroup
        local function sample(p,initial)
            local hit=groundAt(p,c,initial and 1 or 2.5,initial and 14 or 7)
            if hit and hit.Normal.Y>.45 and (initial or math.abs(hit.Position.Y-p.Y)<3) then
                return hit.Position+up
            end
        end
        local prev=sample(r.Position,true)
        local function trace(target)
            local from=prev
            local delta=target+up-from
            local count=math.max(1,math.ceil(delta.Magnitude/3))
            for j=1,count do
                if budget<=0 then return false end
                local at=sample(from-up+delta*(j/count),false)
                if not at then return false end
                local span=at-prev
                local length=span.Magnitude
                if length>.08 then
                    -- Check every join, including prefetched segments, before
                    -- drawing it. Never bridge a wall or a missing floor.
                    if workspace:Raycast(prev+Vector3.new(0,1.5,0),span,check) then return false end
                    used=used+1
                    local piece=dots[used]
                    if not piece then
                        piece=new("Part",folder,{Name="HallwayLine",Anchored=true,CanCollide=false,
                            CanTouch=false,CanQuery=false,CastShadow=false,Material=Enum.Material.Neon,Color=blue})
                        dots[used]=piece
                    end
                    piece.Size=Vector3.new(.62,.09,length+.14)
                    piece.CFrame=CFrame.lookAt((prev+at)*.5,at)
                    piece.Transparency=.08
                    budget=budget-length
                end
                prev=at
            end
            return true
        end
        if prev then
            for _,w in ipairs(guidePoints()) do
                if not trace(w.Position) then break end
            end
        end
        for i=used+1,#dots do dots[i].Transparency=1 end
    end
    local function drawRoute(c,r)
        if not show then clearVisuals();return end
        if not mount.hallway and not arrow then makeArrow(c) end
        if not points then return end
        if not folder then folder=new("Folder",workspace,{Name="RinRoutePreview"}) end
        if mount.hallway then mount.drawHallway(c,r);return end
        local floorHit=groundAt(r.Position,c,1,10)
        local previous=floorHit and floorHit.Position+Vector3.new(0,.25,0) or r.Position-Vector3.new(0,2.5,0)
        local budget,used=190,0
        local list=guidePoints()
        local cyan=Color3.fromRGB(103,213,236)
        local amber=Color3.fromRGB(255,197,83)
        local mint=Color3.fromRGB(110,245,166)
        local function segmentTo(target,kind)
            local delta=target-previous;local length=delta.Magnitude
            if length>.2 and budget>0 then
                local segment=math.min(length,budget)
                local count=math.max(1,math.ceil(segment/4.4))
                for j=1,count do
                    local at=previous+delta.Unit*(segment*j/count)
                    local hit=groundAt(at,c,2,6)
                    -- Do not snap the guide down onto another floor or a wall.
                    if hit and hit.Normal.Y>.45 and math.abs(hit.Position.Y-at.Y)<=1.8 then
                        at=hit.Position+Vector3.new(0,.24,0)
                    end
                    used=used+1
                    local dot=dots[used]
                    if not dot then
                        dot=new("Part",folder,{Name="RouteDot",Anchored=true,CanCollide=false,CanTouch=false,CanQuery=false,CastShadow=false,Size=Vector3.new(.66,.08,2.5),Color=cyan,Material=Enum.Material.Neon});dots[used]=dot
                    end
                    local marked=kind~=nil and j==count and segment>=length-.01
                    dot.Color=marked and (kind=="destination" and mint or amber) or cyan
                    dot.Size=marked and Vector3.new(1.55,.12,1.55) or Vector3.new(.66,.08,2.5)
                    local dir=flat(delta)
                    dot.CFrame=dir.Magnitude>.01 and CFrame.lookAt(at,at+dir) or CFrame.new(at)
                    dot.Transparency=marked and .1 or math.min(.65,.25+(used/75)*.35)
                end
                budget=budget-segment
            end
            previous=target
        end
        local first=points[index]
        if first and first.Action~=Enum.PathWaypointAction.Jump and not clearLeg(r.Position,first.Position,c,r) then
            for _,dot in ipairs(dots) do dot.Transparency=1 end
            return
        end
        for i,w in ipairs(list) do
            local prior=i>1 and list[i-1].Position or previous
            local kind=w.Action==Enum.PathWaypointAction.Jump and "jump" or (list[i+1] and turnKind(prior,w.Position,list[i+1].Position))
            if not list[i+1] and goal and reached(w.Position,goal,7) then kind="destination" end
            segmentTo(w.Position+Vector3.new(0,.25,0),kind);if budget<=0 then break end
        end
        for i=used+1,#dots do dots[i].Transparency=1 end
    end
    local function updateArrow(c,r)
        if mount.hallway or not show then return end
        if not mount.hallway and not arrow then makeArrow(c) end
        if not arrowText or not points then return end
        local p=points[index];if not p then return end
        local now=os.clock()
        local cache=visual.cache
        -- Cache clearance/look-ahead briefly, but still rotate the displayed
        -- direction on every update as the player turns the camera.
        if not cache or cache.points~=points or cache.index~=index or cache.prefetched~=prefetched or now-cache.at>.08 or (r.Position-cache.pos).Magnitude>1.25 then
            if not cache or cache.points~=points or cache.index~=index then visual.oct=nil end
            cache={points=points,index=index,prefetched=prefetched,at=now,pos=r.Position,clear=p.Action==Enum.PathWaypointAction.Jump or clearLeg(r.Position,p.Position,c,r),target=p.Position}
            visual.cache=cache
            if cache.clear then
                local dir=flat(cache.target-r.Position)
                for i=index+1,math.min(#points,index+5) do
                    local step=flat(points[i].Position-cache.target)
                    if p.Action==Enum.PathWaypointAction.Jump or points[i].Action==Enum.PathWaypointAction.Jump or step.Magnitude<.1 or (dir.Magnitude>.1 and dir.Unit:Dot(step.Unit)<.88) or not clearLeg(r.Position,points[i].Position,c,r) then break end
                    cache.target=points[i].Position;dir=flat(cache.target-r.Position)
                    if dir.Magnitude>=20 then break end
                end
                local list=guidePoints()
                local distance=0;local prev=r.Position
                for i,w in ipairs(list) do
                    distance=distance+(w.Position-prev).Magnitude
                    local kind=w.Action==Enum.PathWaypointAction.Jump and "Jump" or (list[i+1] and turnKind(prev,w.Position,list[i+1].Position))
                    if kind then cache.hint=kind;cache.distance=distance;break end
                    prev=w.Position
                end
                if not cache.hint then
                    cache.hint=goal and #list>0 and reached(list[#list].Position,goal,7) and "Destination" or "Continue"
                    cache.distance=distance
                end
            end
        end
        if not cache.clear then
            visual.oct=nil;arrowText.Text="…";detail.Text="FINDING CLEAR PATH";visual.turnText.Text="";return
        end
        local dir=flat(cache.target-r.Position)
        if not walk and manualRoute.backSince and dir.Magnitude>2 then
            local v=flat(r.AssemblyLinearVelocity)
            if v.Magnitude>5 and v.Unit:Dot(dir.Unit)<-.45 then
                visual.oct=nil;arrowText.Text="…";detail.Text="CHECKING ROUTE";visual.turnText.Text="Rejoining path";return
            end
        end
        if dir.Magnitude<.1 then visual.oct=nil;arrowText.Text="↑";detail.Text="FOLLOW PATH"
        else
            local camera=workspace.CurrentCamera
            local forward=flat(camera and camera.CFrame.LookVector or r.CFrame.LookVector)
            if forward.Magnitude<.01 then forward=flat(r.CFrame.LookVector) end
            if forward.Magnitude<.01 then return end
            forward=forward.Unit
            local right=Vector3.new(-forward.Z,0,forward.X)
            local angle=math.atan2(dir.Unit:Dot(right),dir.Unit:Dot(forward))
            local oct=math.floor((angle+math.pi/8)/(math.pi/4))%8+1
            if visual.oct then
                local center=(visual.oct-1)*math.pi/4
                local diff=(angle-center+math.pi)%(2*math.pi)-math.pi
                if math.abs(diff)<math.rad(28) then oct=visual.oct end
            end
            visual.oct=oct
            local arrows={"↑","↗","→","↘","↓","↙","←","↖"}
            local names={"STRAIGHT","BEAR RIGHT","RIGHT","BACK RIGHT","BACK","BACK LEFT","LEFT","BEAR LEFT"}
            arrowText.Text=arrows[oct];detail.Text=names[oct]
        end
        local progress=flat(cache.target-cache.pos)
        local moved=progress.Magnitude>.1 and flat(r.Position-cache.pos):Dot(progress.Unit) or 0
        local distance=math.max(0,(cache.distance or 0)-moved)
        if cache.hint=="Continue" then visual.turnText.Text="Follow the trail";visual.turnText.TextColor3=Color3.fromRGB(150,244,255)
        elseif cache.hint=="Destination" then visual.turnText.Text="Door · "..math.floor(distance+.5).." studs";visual.turnText.TextColor3=Color3.fromRGB(110,245,166)
        else visual.turnText.Text=cache.hint.." · "..math.floor(distance+.5).." studs";visual.turnText.TextColor3=Color3.fromRGB(255,197,83) end
    end
    local function arrive(c)
        if mount.hallway then stop("Reached "..goalName..".");return end
        if show and game.PlaceId==95274786237968 and goalName~="Summit boss door" then
            -- Stay armed while the player opens a gate or takes the lift.
            if points or calculating or walk then
                walk=false;stopMovement();stopSprint();invalidate();paint()
            end
            if not mount.hallway and not arrow then makeArrow(c) end
            local hint=goalName=="Summit teleporter" and "USE TELEPORTER" or
                (insideThird and "CONTINUE UP" or "ENTER LABYRINTH")
            if arrowText then arrowText.Text="↑";detail.Text=hint;visual.turnText.Text="Guide stays on" end
            setStatus(hint.." · Route resumes automatically.")
            return
        end
        stop("Arrived at "..goalName..". Use the entrance or door normally.")
    end
    local manual={ [Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,[Enum.KeyCode.Up]=true,[Enum.KeyCode.Down]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Right]=true,[Enum.KeyCode.Space]=true }
    connect(UIS.InputBegan,function(input,processed)
        if input.KeyCode==Enum.KeyCode.W and os.clock()<syntheticUntil then return end
        if not processed and not UIS:GetFocusedTextBox() and walk and manual[input.KeyCode] then
            walk=false;stopMovement();stopSprint();paint();if not show then invalidate() end;setStatus("Manual movement — auto travel stopped.")
        end
    end)
    connect(destination.Activated,function() boss=not boss;goal=nil;failed=0;invalidate();stopMovement();stopSprint();paint();setStatus("Destination changed.") end)
    connect(hallBtn.Activated,function()
        if mount.hallway then stop();return end
        stopMovement();stopSprint();invalidate()
        walk=false;show=true;mount.hallway=true;goal=nil;failed=0
        paint();setStatus("Locating destination…")
    end)
    connect(auto.Activated,function()
        if mount.hallway then stop() end
        if not walk and movementState.active and movementState.stop then movementState.stop("Auto travel selected.") end
        if not walk and autoResourceActive and resourceStop then resourceStop("Boss travel selected.") end
        walk=not walk;failed=0;paint()
        if not walk then stopMovement();stopSprint();if not show then invalidate() end;setStatus("Auto travel stopped.") else nextPlan=0 end
    end)
    connect(guide.Activated,function()
        if mount.hallway then stop() end
        show=not show;failed=0;paint();lastVisual=0
        if not show and not walk then setStatus("Route indicator off.") end
        if game.PlaceId==95274786237968 then goal=nil;invalidate();stopMovement() end
        if not show then clearVisuals();if not walk then invalidate() end else nextPlan=0 end
    end)
    connect(cancel.Activated,function() stop() end)
    connect(player.CharacterAdded,function() stop("Respawned. Select a route again.") end)
    function mount.reset(rig,root)
        mount.rig=rig;mount.waiting=nil;mount.guideRoot=root
        if not walk and not show then return end
        stopMovement();stopSprint();invalidate()
        goal=nil;lastGoalCheck=0;failed=0;wallRetries=0;wallCheckAt=0
    end
    connect(player:GetAttributeChangedSignal("Riding"),function() mount.reset(nil) end)
    connect(UIS.WindowFocusReleased,function()
        -- Cancel only the keyboard-based sprint fallback. Native sprint and
        -- the humanoid movement loop can continue without window focus.
        sprintEpoch=sprintEpoch+1;sprintBusy=false;nextSprint=0
        if sprintKeyHeld and sendKey then
            syntheticUntil=os.clock()+.2;pcall(sendKey,Enum.KeyCode.W,false)
            sprintKeyHeld=false;sprintOwned=false
        end
        lastProgress=os.clock()
    end)
    connect(UIS.WindowFocused,function() lastProgress=os.clock();nextSprint=0 end)
    connect(Run.Heartbeat,function()
        if not walk and not show then return end
        local c,h,r,reason,rig=characterParts()
        local now=os.clock()
        if player:GetAttribute("BossFight")~=nil then stop("Navigation stopped: boss fight.");return end
        if reason=="wait" then
            if not mount.waiting then
                mount.reset(nil);mount.waiting=now
                setStatus("Waiting for mount…")
            elseif now-mount.waiting>6 then stop("Mount unavailable. Try Auto travel again.") end
            return
        end
        if not r then stop(reason or "Navigation stopped: unavailable character state.");return end
        if rig~=mount.rig or (show and entries[game.PlaceId] and mount.guideRoot~=r) then
            mount.reset(rig,r)
        end
        mount.waiting=nil
        local guideThird=show and game.PlaceId==95274786237968
        if not goal or (not mount.hallway and now-lastGoalCheck>(guideThird and .18 or .75)) then
            lastGoalCheck=now
            local target,name=selectGoal(r.Position)
            paint()
            if not target then
                if guideThird and insideThird then
                    if goal or points or calculating then invalidate();stopMovement();stopSprint() end
                    goal=nil;setStatus("Floor 3: waiting for the next corridor...");return
                end
                stop(name);return
            end
            if not goal or (target-goal).Magnitude>2 or (guideThird and name~=goalName) then
                invalidate();stopMovement();goal=target;goalName=name;failed=0
            end
        end
        if not goal then return end
        if atDestination(c,r) then arrive(c);return end
        if not points then
            if show then
                if not mount.hallway and not arrow then makeArrow(c) end
                if arrowText then arrowText.Text="…";detail.Text="UPDATING ROUTE" end
                if visual.turnText then visual.turnText.Text="" end
            end
            startPlan(c,h,r,goal,goalName);return
        end
        if walk and (not focus or not UIS:GetFocusedTextBox()) then requestSprint(now)
        elseif sprintOwned or sprintKeyHeld or sprintBusy then stopSprint() end
        local originalIndex=index
        index=advance(points,index,r.Position,flat(r.AssemblyLinearVelocity).Magnitude,c,r)
        if index~=originalIndex then bestDistance=math.huge;lastProgress=now;lastVisual=0 end
        if not walk and syncManual(c,h,r,now) then return end
        prefetch(c,r,goal)
        local nextPoint=points[index]
        if not nextPoint then invalidate();return end
        local distance=(r.Position-nextPoint.Position).Magnitude
        if index==#points and reached(r.Position,nextPoint.Position,5) then
            if atDestination(c,r) then arrive(c);return end
            -- The final door approach is not a segment hand-off. Keep walking to
            -- the exact endpoint instead of waiting for a nonexistent prefetch.
            local entry=entries[game.PlaceId]
            local finalDoor=entry and entry.floor==2 and goalName=="Boss door" and segmentGoal and flatDistance(segmentGoal,goal)<1
            if finalDoor and not reached(r.Position,nextPoint.Position,1.6) then
                if show then if now-lastVisual>.15 then lastVisual=now;drawRoute(c,r) end;updateArrow(c,r) end
                return
            end
            if prefetched and reached(r.Position,nextPoint.Position,walk and 1.6 or 5) and
                (not prefetched.points[2] or prefetched.points[2].Action==Enum.PathWaypointAction.Jump or clearLeg(r.Position,prefetched.points[2].Position,c,r)) then
                local nextRoute=prefetched;prefetched=nil
                adopt(nextRoute.path,nextRoute.points,nextRoute.target,r,revision)
                nextPoint=points[index];distance=(r.Position-nextPoint.Position).Magnitude
            else
                -- Keep existing visuals until the next computation succeeds.
                if prefetched and reached(r.Position,nextPoint.Position,walk and 1.6 or 5) then
                    prefetched.path:Destroy();prefetched=nil
                end
                if prefetchBusy or prefetched or not reached(r.Position,nextPoint.Position,walk and 1.6 or 5) then
                    if show then updateArrow(c,r) end
                    return
                end
                if blocked then blocked:Disconnect();blocked=nil end
                if path then path:Destroy();path=nil end
                points=nil;index=1;segmentGoal=nil;nextPlan=0
                startPlan(c,h,r,goal,goalName);return
            end
        end
        if not walk and now>=wallCheckAt and nextPoint.Action~=Enum.PathWaypointAction.Jump then
            wallCheckAt=now+.2
            if not clearLeg(r.Position,nextPoint.Position,c,r) and now-lastWallRetry>1.2 then
                lastWallRetry=now;invalidate();nextPlan=now+.15;return
            end
        end
        if distance<bestDistance-.5 then bestDistance=distance;lastProgress=now;blockedAt=nil end
        if (walk and (not focus or not UIS:GetFocusedTextBox()) and now-lastProgress>(blockedAt and 2.2 or 5)) or (not walk and distance>35 and distance>bestDistance+22) then
            invalidate();stopMovement();nextPlan=now+.5;return
        end
        if show then
            if now-lastVisual>.15 then lastVisual=now;drawRoute(c,r) end
            updateArrow(c,r)
        end
        local remaining=distance
        for i=index+1,#points do remaining=remaining+(points[i].Position-points[i-1].Position).Magnitude end
        setStatus((walk and (rig and (player:GetAttribute("Sprinting")==true and "Riding fast" or "Riding") or player:GetAttribute("Sprinting")==true and "Sprinting" or "Traveling") or "Guiding").." to "..goalName.." · "..math.floor(remaining+.5).." studs (current segment)")
    end)
    -- Move through the standard Humanoid controller after the default input step.
    -- Sprint uses the existing controls, never a WalkSpeed override.
    local function moveTravel()
        if unloaded or not walk then return end
        local c,h,r,_,rig=characterParts()
        if rig~=mount.rig or not r then stopMovement();return end
        if not points then if h then h:Move(Vector3.zero,false) end;return end
        if not h or not r or (focus and UIS:GetFocusedTextBox()) then stopMovement();return end
        local before=index
        index=advance(points,index,r.Position,flat(r.AssemblyLinearVelocity).Magnitude,c,r)
        if index~=before then bestDistance=math.huge;lastProgress=os.clock();lastVisual=0 end
        local p=points[index]
        if not p then stopMovement();return end
        if player:GetAttribute("BossFight")~=nil then stopMovement();return end
        local delta=p.Position-r.Position;local flat=Vector3.new(delta.X,0,delta.Z)
        -- Do not drive into a wall while waiting for the progress watchdog.
        local now=os.clock()
        if p.Action~=Enum.PathWaypointAction.Jump and (now>=wallCheckAt or wallCheckIndex~=index) then
            wallCheckIndex=index;wallCheckAt=now+.08
            wallCheckClear=clearLeg(r.Position,p.Position,c,r)
        elseif p.Action==Enum.PathWaypointAction.Jump then wallCheckClear=true end
        if not wallCheckClear then
            h:Move(Vector3.zero,false);stopMovement();stopSprint()
            if now-lastWallRetry>1.2 then
                if now-lastWallRetry>12 then wallRetries=0 end
                lastWallRetry=now;wallRetries=wallRetries+1
                if wallRetries>=4 then
                    if show and (game.PlaceId==95274786237968 or (rig and game.PlaceId==79696697291467)) then
                        walk=false;stopMovement();stopSprint();invalidate();paint();wallRetries=0
                        setStatus("Auto travel blocked. Continue manually with the guide.")
                    else stop("Route obstructed repeatedly. Move clear of the obstacle and retry.") end
                    return
                end
                invalidate();nextPlan=now+.15;setStatus("Wall detected — finding a clear route…")
            end
            return
        end
        if p.Action==Enum.PathWaypointAction.Jump and flat.Magnitude<9 and h.FloorMaterial~=Enum.Material.Air then h.Jump=true end
        if flat.Magnitude>.6 then
            movingHumanoid=h
            local throttle=1
            if rig then
                -- Mount steering is analog. Keep sprint on straights and
                -- ease off before bends, reversals and the final waypoint.
                local facing=Vector3.new(r.CFrame.LookVector.X,0,r.CFrame.LookVector.Z)
                if facing:Dot(flat.Unit)<.72 then throttle=.32 end
                local speed=r.AssemblyLinearVelocity
                local brake=math.clamp(Vector3.new(speed.X,0,speed.Z).Magnitude*.32,5,16)
                local at=flat.Magnitude
                local prev=p.Position
                for i=index+1,math.min(index+5,#points) do
                    if at>brake then break end
                    local step=points[i].Position-prev
                    step=Vector3.new(step.X,0,step.Z)
                    if step.Magnitude>.1 and step.Unit:Dot(flat.Unit)<.8 then throttle=math.min(throttle,.45);break end
                    at=at+step.Magnitude;prev=points[i].Position
                end
                if at<=brake and #points-index<=5 then throttle=math.min(throttle,.4) end
            end
            h:Move(flat.Unit*throttle,false)
        else h:Move(Vector3.zero,false) end
    end
    Run:BindToRenderStep("RinHubTravel",Enum.RenderPriority.Last.Value-1,function()
        if focus then moveTravel() end
    end)
    -- Rendering can be throttled/minimized; use the physics step in the background.
    connect(Run.PreSimulation,function() if not focus then moveTravel() end end)
    connect(Run.Heartbeat,function() if not focus then moveTravel() end end)
    paint()
end
-- Only one binding menu can be open. Closing it cancels key capture.
local openedBinding=nil
local function showBinding(which)
    capture=nil
    openedBinding=which
    parryPop.Visible=which=="parry"
    dodgePop.Visible=which=="dodge"
    parryDots.BackgroundColor3=parryPop.Visible and COLORS.active or COLORS.surface
    dodgeDots.BackgroundColor3=dodgePop.Visible and COLORS.active or COLORS.surface
    paintBindings()
end
connect(parryDots.Activated,function() showBinding(openedBinding~="parry" and "parry" or nil) end)
connect(dodgeDots.Activated,function() showBinding(openedBinding~="dodge" and "dodge" or nil) end)
local function within(obj,point)
    local p,sz=obj.AbsolutePosition,obj.AbsoluteSize
    return point.X>=p.X and point.X<=p.X+sz.X and point.Y>=p.Y and point.Y<=p.Y+sz.Y
end
connect(UIS.InputBegan,function(input)
    if not openedBinding then return end
    local t=input.UserInputType
    if t~=Enum.UserInputType.MouseButton1 and t~=Enum.UserInputType.Touch then return end
    local p=Vector2.new(input.Position.X,input.Position.Y)
    if within(openedBinding=="parry" and parryPop or dodgePop,p) or within(parryDots,p) or within(dodgeDots,p) then return end
    showBinding(nil)
end)
connect(panel:GetPropertyChangedSignal("Visible"),function() if not panel.Visible then showBinding(nil) end end)
local lastStatus
local function message(s) lastStatus=s; if s:find("failed",1,true) or s:find("unavailable",1,true) or s:find("Missing",1,true) then warn("[Rin Auto Defense] "..s) end end
local function refresh()
    if sprintState.mix.paint then sprintState.mix.paint() end
    paintBindings()
    paintSwitch(parryBtn,autoParry,binds.parry.key and binds.parry.mode=="Hold" and binds.parry.key.Name or nil)
    paintSwitch(feintState.teamButton,feintState.teamDeathblows)
    paintSwitch(dodgeBtn,autoDodge,binds.dodge.key and binds.dodge.mode=="Hold" and binds.dodge.key.Name or nil)
    paintSwitch(hitboxBtn,showHitboxes)
    paintToggle(backgroundBtn,"PARRY WHILE TABBED",backgroundParry)
    paintToggle(ignorePlayersBtn,"IGNORE PLAYERS",ignorePlayers)
    paintToggle(ignoreAlliesBtn,"IGNORE ALLIES",ignoreAllies)
    paintToggle(clashBtn,"AUTO CLASH",autoClash)
    paintSwitch(sprintState.leo.button,sprintState.leo.enabled)
    paintSwitch(feintBtn,feintState.enabled)
    paintSwitch(sprintState.button,sprintState.enabled)
    if agilityState.paint then agilityState.paint() end
    paintToggle(gatherBtn,"AUTO SKILL CHECK",autoGather)
end
local function releaseKeys()
    if sprintState.mix.reset then sprintState.mix.reset() end
    if sprintState.mix.release then sprintState.mix.release();sprintState.mix.input=nil end
    for key in pairs(activeKeys) do
        if directHeld[key] then if directParryUp then pcall(directParryUp) end
        elseif sendKey then pcall(sendKey,key,false) end
    end
    table.clear(activeKeys);table.clear(directHeld)
end
local function unload(destroying)
    if unloaded then return end
    if sprintState.fightStop then pcall(sprintState.fightStop,"Unloaded") end
    unloaded=true; autoParry=false;autoDodge=false;showHitboxes=false;clearPreviews()
    if sprintState.restoreSkillTravel then pcall(sprintState.restoreSkillTravel) end
    if sprintState.utilitiesLoad then pcall(sprintState.utilitiesLoad) end
    if sprintState.stopNpcBounds then pcall(sprintState.stopNpcBounds) end
    if sprintState.clearExpansion then sprintState.clearExpansion() end
    if espCleanup then pcall(espCleanup) end
    if resourceStop then pcall(resourceStop,"Unloaded") end
    if travelCleanup then pcall(travelCleanup) end
    if sprintState.stop then pcall(sprintState.stop) end
    if agilityState.restore then pcall(agilityState.restore) end
    if movementState.stop then pcall(movementState.stop,"Unloaded") end
    releaseKeys();table.clear(pending);table.clear(lastTell)
    clashSchedule=nil;gatherBeat=nil
    clashMouse.release()
    if fishCleanup then pcall(fishCleanup) end
    for _,c in ipairs(connections) do c:Disconnect() end
    if not destroying then gui:Destroy() end
end
connect(gui.Destroying,function() unload(true) end)
connect(unloadBtn.Activated,function() unload(false) end)
-- UI-only tab state, drag handling, and viewport fitting.
local function selectTab(name)
    for n,page in pairs(pages) do
        local entering=n==name and not page.Visible
        page.Visible=n==name
        if entering then
            page.Position=UDim2.fromOffset(28,12)
            game:GetService("TweenService"):Create(page,TweenInfo.new(.18,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Position=UDim2.fromOffset(22,12)}):Play()
        end
        aurora.ease(tabs[n],{BackgroundTransparency=n==name and 0 or 1})
        tabMarks[n].Visible=n==name
        local token=tabs[n]:FindFirstChild("TabToken")
        local title=tabs[n]:FindFirstChild("TabTitle")
        token.BackgroundColor3=n==name and COLORS.white or COLORS.soft
        token:FindFirstChildOfClass("UIStroke").Transparency=n==name and .10 or .72
        token.Number.TextColor3=n==name and COLORS.black or COLORS.dim
        for _,part in ipairs(token.Glyph:GetChildren()) do
            if part:IsA("Frame") then part.BackgroundColor3=n==name and COLORS.black or COLORS.dim end
        end
        title.TextColor3=n==name and COLORS.white or COLORS.text
        aurora.ease(tabs[n].TabEdge,{Transparency=n==name and .16 or 1})
        tabs[n].TabSubtitle.TextColor3=n==name and COLORS.text or COLORS.dim
    end
end
for name,button in pairs(tabs) do
    connect(button.Activated,function() showBinding(nil);selectTab(name) end)
end
selectTab("Combat")
connect(hideBtn.Activated,function() panel.Visible=false end)
local dragging,dragInput,dragStart,dragCenter=false,nil,nil,nil
local function fitPanel()
    local view=gui.AbsoluteSize
    if view.X<=0 or view.Y<=0 then return end
    uiScale.Scale=math.min(1,math.max(0.2,math.min((view.X-24)/744,(view.Y-24)/660)))
    local half=Vector2.new(372,330)*uiScale.Scale
    local pos=panel.Position
    local center=Vector2.new(pos.X.Scale*view.X+pos.X.Offset,pos.Y.Scale*view.Y+pos.Y.Offset)
    center=Vector2.new(math.clamp(center.X,half.X,math.max(half.X,view.X-half.X)),math.clamp(center.Y,half.Y,math.max(half.Y,view.Y-half.Y)))
    panel.Position=UDim2.fromOffset(center.X,center.Y)
end
connect(gui:GetPropertyChangedSignal("AbsoluteSize"),fitPanel)
fitPanel()
connect(topBar.InputBegan,function(input)
    local t=input.UserInputType
    if t~=Enum.UserInputType.MouseButton1 and t~=Enum.UserInputType.Touch then return end
    local point=Vector2.new(input.Position.X,input.Position.Y)
    local hidePos,hideSize=hideBtn.AbsolutePosition,hideBtn.AbsoluteSize
    if point.X>=hidePos.X and point.X<=hidePos.X+hideSize.X and point.Y>=hidePos.Y and point.Y<=hidePos.Y+hideSize.Y then return end
    dragging=true;dragInput=input;dragStart=point
    dragCenter=panel.AbsolutePosition+panel.AbsoluteSize/2
end)
connect(UIS.InputChanged,function(input)
    if not dragging or not panel.Visible then return end
    if dragInput.UserInputType==Enum.UserInputType.Touch then
        if input~=dragInput then return end
    elseif input.UserInputType~=Enum.UserInputType.MouseMovement then return end
    local center=dragCenter+Vector2.new(input.Position.X,input.Position.Y)-dragStart
    local half=panel.AbsoluteSize/2;local view=gui.AbsoluteSize
    panel.Position=UDim2.fromOffset(math.clamp(center.X,half.X,math.max(half.X,view.X-half.X)),math.clamp(center.Y,half.Y,math.max(half.Y,view.Y-half.Y)))
end)
connect(UIS.InputEnded,function(input)
    if dragging and (input==dragInput or input.UserInputType==Enum.UserInputType.MouseButton1) then dragging=false;dragInput=nil end
end)
connect(UIS.WindowFocusReleased,function() dragging=false;dragInput=nil end)
startup.stage="Loading combat modules"
local shared=RS:WaitForChild("Shared",10)
local remotes=RS:WaitForChild("Remotes",10)
local ps=player:WaitForChild("PlayerScripts",10)
local function loadModule(parent,name)
    if not parent then return nil end
    local obj=parent:WaitForChild(name,10)
    if not obj then return nil end
    local ok,result=pcall(require,obj)
    if ok then return result end
    warn("[Auto Defense] "..name..": "..tostring(result))
end
local cfg=loadModule(shared,"CombatConfig")
local data=loadModule(shared,"MobData")
local mobState=loadModule(ps,"MobState")
local parryProgression=loadModule(shared,"ProgressionConfig")
sprintState.throwPath=loadModule(shared,"ThrowPath")
local event=remotes and remotes:WaitForChild("CombatEvent",10)
if unloaded then return end
if not (cfg and data and mobState and event) then error("Missing combat modules: CombatConfig, MobData, MobState or CombatEvent") end
startup.stage="Initializing combat and movement"
-- Agility speed preview and Studio-only movement test. No live stat writes.
do
    local stat=loadModule(shared,"StatSkills")
    local progression=loadModule(shared,"ProgressionConfig")
    local movement=loadModule(shared,"MoveSpeed")
    local experiments=loadModule(shared,"Experiments")
    local studio=Run:IsStudio()
    local memories=experiments and experiments.on("Memories") == true
    local divisor=progression and progression.SpeedPerWalk or 5
    if type(divisor)~="number" or divisor<=0 then divisor=5 end
    local per=1 -- legacy StatSkills.PerTen.Agility speed entry
    local legacyEntry=false
    for _,entry in ipairs(stat and stat.PerTen and stat.PerTen.Agility or {}) do
        if entry.key=="speed" and type(entry.per)=="number" then per=entry.per;legacyEntry=true;break end
    end
    local button=switch(combat,"Agility Spoofer",4,460,480)
    combat.CanvasSize=UDim2.fromOffset(0,600)
    heading(combat,"MOVEMENT",4,424,480)
    local readout=label(combat,"",4,526,480,24,12,true)
    local track=new("TextButton",combat,{Position=UDim2.fromOffset(4,556),Size=UDim2.fromOffset(480,24),Text="",BackgroundColor3=COLORS.surface,BorderSizePixel=0,AutoButtonColor=false})
    round(track,6);stroke(track)
    local fill=new("Frame",track,{Position=UDim2.fromOffset(5,9),Size=UDim2.new(0,0,0,6),BackgroundColor3=COLORS.white,BorderSizePixel=0})
    round(fill,3)
    local knob=new("Frame",track,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(5,12),Size=UDim2.fromOffset(13,13),BackgroundColor3=COLORS.white,BorderSizePixel=0})
    round(knob,7)
    local original,written=nil,nil
    local writing=false
    local interrupted=false
    local draggingInput=nil
    local function actualPoints()
        local v=player:GetAttribute("StatAgility")
        return type(v)=="number" and v==v and math.max(0,v) or 0
    end
    local function currentBonus()
        -- A memory build has no ordinary legacy Agility contribution.
        return legacyEntry and per*math.floor(actualPoints()/10) or 0
    end
    local function desiredBonus()
        return per*math.floor(agilityState.value/10)
    end
    local function sprintMultiplier()
        if movement and type(movement.run)=="function" then
            local ok,v=pcall(movement.run,player:GetAttribute("Race"),cfg.Sprint.multiplier)
            if ok and type(v)=="number" then return v end
        end
        return cfg.Sprint.multiplier or 1.6
    end
    function agilityState.restore()
        if studio and written~=nil and player:GetAttribute("GearSpeed")==written then
            writing=true;player:SetAttribute("GearSpeed",original);writing=false
        end
        original=nil;written=nil
    end
    local function applyTest()
        if not studio or not agilityState.enabled or interrupted then return end
        agilityState.restore()
        local value=player:GetAttribute("GearSpeed")
        -- Preserve other gear bonuses and the game's normal movement restrictions.
        original=value
        local baseline=type(value)=="number" and value or 0
        written=baseline-currentBonus()+desiredBonus()
        writing=true;player:SetAttribute("GearSpeed",written);writing=false
    end
    function agilityState.paint()
        paintSwitch(button,agilityState.enabled)
        local ratio=agilityState.value/100
        fill.Size=UDim2.new(ratio,-10*ratio,0,6)
        knob.Position=UDim2.new(ratio,5-10*ratio,0,12)
        readout.Text=string.format("Agility: %d",agilityState.value)
    end
    function agilityState.set(value,enabled)
        if type(value)~="number" or value~=value then value=0 end
        agilityState.value=math.clamp(math.floor(value+.5),0,100)
        agilityState.enabled=enabled==true
        interrupted=false
        if agilityState.enabled then applyTest() else agilityState.restore() end
        agilityState.paint()
    end
    agilityState.value=math.clamp(math.floor(actualPoints()),0,100)
    connect(button.Activated,function() agilityState.set(agilityState.value,not agilityState.enabled) end)
    local function selectAt(x)
        local width=math.max(1,track.AbsoluteSize.X-10*uiScale.Scale)
        local ratio=math.clamp((x-track.AbsolutePosition.X-5*uiScale.Scale)/width,0,1)
        agilityState.set(ratio*100,agilityState.enabled)
    end
    connect(track.InputBegan,function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            draggingInput=input;selectAt(input.Position.X)
        end
    end)
    connect(UIS.InputChanged,function(input)
        if draggingInput and (input==draggingInput or (draggingInput.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then selectAt(input.Position.X) end
    end)
    connect(UIS.InputEnded,function(input) if draggingInput and (input==draggingInput or input.UserInputType==Enum.UserInputType.MouseButton1) then draggingInput=nil end end)
    connect(UIS.WindowFocusReleased,function() draggingInput=nil end)
    connect(player:GetAttributeChangedSignal("GearSpeed"),function()
        if writing or not studio or written==nil then return end
        if player:GetAttribute("GearSpeed")~=written then
            -- Respect server/game updates rather than overwriting them repeatedly.
            original=nil;written=nil;interrupted=true;agilityState.enabled=false;agilityState.paint()
        end
    end)
    connect(player.CharacterAdded,function() if studio then agilityState.restore();agilityState.enabled=false;agilityState.paint() end end)
    agilityState.paint()
end
-- Use the configured keyboard bindings. The supplied game uses F and Q.
local partyState=loadModule(ps,"PartyState")
local guildState=loadModule(ps,"GuildState")
local lifeState=loadModule(ps,"LifeSkillState")
local skillData=loadModule(shared,"SkillData")
local friendCache={}
local function updateFriend(other)
    if other==player then return end
    task.spawn(function()
        local ok,value=pcall(function() return player:IsFriendsWith(other.UserId) end)
        if not unloaded and ok then friendCache[other.UserId]=value end
    end)
end
for _,other in ipairs(Players:GetPlayers()) do updateFriend(other) end
connect(Players.PlayerAdded,updateFriend)
connect(Players.PlayerRemoving,function(other) friendCache[other.UserId]=nil end)
local function isAlly(other)
    if friendCache[other.UserId] then return true end
    if partyState and (partyState.leader==other or table.find(partyState.members or {},other)) then return true end
    if guildState and guildState.roleOf and guildState.roleOf(other.UserId) then return true end
    return false
end
local function enemyAllowed(other)
    if not other or other==player or ignorePlayers then return false end
    -- PartyState still lists the other player during an accepted duel.
    local opponent=player:GetAttribute("DuelWith")
    if opponent~=nil then return other.UserId==tonumber(opponent) end
    return not (ignoreAllies and isAlly(other))
end
-- NPC allegiance is separate from the player-only Ignore Allies preference.
-- Use the game's current standing and honor explicit hostility/foes.
do
    local standing=loadModule(shared,"FighterStanding")
    local fighters=loadModule(shared,"FighterData")
    function sprintState.friendlyNPC(handle)
        if typeof(handle)~="Instance" then return false end
        local model=handle:IsA("Model") and handle or mobState.resolve(handle)
        local subject=model or handle
        local kind=subject:GetAttribute("Fighter") or handle:GetAttribute("Fighter")
        if kind==nil then return false end
        if Players:GetPlayerFromCharacter(subject) then return false end
        local foes=subject:GetAttribute("Foes")
        if type(foes)=="string" then
            for id in string.gmatch(foes,"[^,]+") do
                if tonumber(id)==player.UserId then return false end
            end
        end
        if standing and type(standing.of)=="function" then
            local ok,value=pcall(standing.of,subject,player)
            if ok and value=="hostile" then return false end
            if ok and value=="ally" then return true end
        end
        local stance=subject:GetAttribute("Stance")
        if stance=="hostile" then return false end
        if stance=="ally" then return true end
        local def=fighters and fighters.Kinds and fighters.Kinds[kind]
        local faction=subject:GetAttribute("Faction") or handle:GetAttribute("Faction") or (def and def.faction)
        local own=player:GetAttribute("Faction")
        if type(faction)~="string" or type(own)~="string" or own=="" then return false end
        local rules=fighters and fighters.Factions and fighters.Factions[faction]
        if rules and rules.sworn then return rules.sworn[own]=="ally" end
        -- Same-side fallback only for the two verified elf factions.
        return faction==own and (own=="ForestElves" or own=="DarkElves")
    end
end
-- Use the original controller callbacks when the authorized test host exposes them.
-- Select a unique callback from the expected source, rather than invoking all
-- touch listeners (the Attack button is also shared by the fishing controller).
local function callback(signal,sourceName,line)
    if not signal or type(getconnections)~="function" then return nil end
    local ok,list=pcall(getconnections,signal)
    if not ok or type(list)~="table" then return nil end
    local matches,exact={},{}
    for _,c in pairs(list) do
        local success,fn=pcall(function() return c.Function end)
        if success and type(fn)=="function" then
            local src,ln
            if debug and type(debug.info)=="function" then
                local good,a,b=pcall(debug.info,fn,"sl");if good then src,ln=a,b end
            end
            if debug and (not src or not ln or ln<0) and type(debug.getinfo)=="function" then
                local good,info=pcall(debug.getinfo,fn);if good and type(info)=="table" then src,ln=info.source or info.short_src,info.linedefined end
            end
            if type(src)=="string" and src:lower():find(sourceName:lower(),1,true) then matches[#matches+1]=fn end
            if type(ln)=="number" and math.abs(ln-line)<=1 then exact[#exact+1]=fn end
        end
    end
    if #matches==1 then return matches[1] end
    if #exact==1 then return exact[1] end
end
-- Read-only controller state; never manufacture a feint or overwrite cooldowns.
function feintState.upvalues(fn)
    if type(fn)~="function" or not debug then return nil end
    if type(debug.getupvalues)=="function" then
        local ok,v=pcall(debug.getupvalues,fn)
        if ok and type(v)=="table" then return v end
    end
    if type(debug.getupvalue)=="function" then
        local result={}
        for i=1,64 do
            local ok,a,b=pcall(debug.getupvalue,fn,i)
            if not ok then break end
            if type(a)=="string" and b~=nil then result[a]=b;result[i]=b
            elseif a~=nil then result[i]=a end
        end
        return result
    end
end
function feintState.find(fn,name,lineNo,depth,seen)
    if type(fn)~="function" or depth<0 or seen[fn] then return nil end
    seen[fn]=true
    if debug and type(debug.info)=="function" then
        local ok,n,l=pcall(debug.info,fn,"nl")
        if ok and (n==name or l==lineNo) then return fn end
    end
    if debug and type(debug.getinfo)=="function" then
        local ok,info=pcall(debug.getinfo,fn)
        if ok and type(info)=="table" and (info.name==name or info.linedefined==lineNo) then return fn end
    end
    local v=feintState.upvalues(fn)
    if not v then return nil end
    if type(v[name])=="function" then return v[name] end
    for _,f in pairs(v) do
        if type(f)=="function" then
            local found=feintState.find(f,name,lineNo,depth-1,seen)
            if found then return found end
        end
    end
end
function feintState.discover(touch)
    local f=touch and touch:FindFirstChild("FeintButton")
    local entry=f and callback(f.MouseButton1Down,"CombatClient",4146)
    local keyboard=callback(UIS.InputBegan,"CombatClient",4052)
    for _,source in pairs({touch=entry,keyboard=keyboard}) do
        feintState.heavy=feintState.find(source,"tryFeint",2714,6,{}) or feintState.find(source,"tryFeint",2674,6,{}) or feintState.heavy
        feintState.m1=feintState.find(source,"tryFeintM1",2763,6,{}) or feintState.find(source,"tryFeintM1",2723,6,{}) or feintState.m1
    end
end
function feintState.read(now)
    local heavy=feintState.upvalues(feintState.heavy)
    local m1=feintState.upvalues(feintState.m1)
    -- Layout verified against the supplied combat controller. Refuse unknown layouts.
    if not heavy or not m1 or (heavy.LocalPlayer or heavy[1])~=player or (m1.LocalPlayer or m1[1])~=player then return nil end
    local function field(t,k,i) if t[k]~=nil then return t[k] end;return t[i] end
    local cd=field(heavy,"u679",5)
    local mcd=field(m1,"u679",4)
    if type(cd)~="table" or cd~=mcd or type(cd.m1)~="number" or type(cd.skill)~="number" or type(cd.heavy)~="number" then return nil end
    local charged=field(heavy,"u22",3)
    local skill=field(heavy,"u48",4)
    local mode=field(m1,"u27",2)
    local ends=field(m1,"u7",10)
    local m1close=field(m1,"u30",3)
    if type(charged)~="boolean" or type(mode)~="string" or type(ends)~="number" or type(m1close)~="number" then return nil end
    if field(heavy,"u37",2)==true then return {busy=true} end
    if charged then return {busy=true,fn=cd.heavy<=now and feintState.heavy or nil,hit=math.huge,kind="charge"} end
    if type(skill)=="table" and type(skill.skill)=="table" then
        local move=skill.skill
        local first=type(move.hits)=="table" and move.hits[1] or nil
        local at=tonumber(skill.windupEnd) or math.huge
        if first then at=at+(tonumber(first.at) or 0) end
        return {busy=true,fn=move.feint~=false and cd.skill<=now and feintState.heavy or nil,hit=at,kind="skill"}
    end
    if mode=="basic" and now<ends then
        return {busy=true,ends=ends,fn=now<m1close and cd.m1<=now and feintState.m1 or nil,hit=m1close+(tonumber(cfg.TimingTolerance) or 0)/2,kind="m1"}
    end
    if mode=="skill" and now<ends then return {busy=true} end
    if mode=="feint" and now<ends then return {recovery=ends} end
    return {busy=false}
end
function feintState.defense(now)
    local function field(t,k,i) if not t then return nil end;if t[k]~=nil then return t[k] end;return t[i] end
    local b=feintState.upvalues(feintState.blockNative)
    local d=feintState.upvalues(feintState.dodgeNative)
    local out={}
    if field(b,"LocalPlayer",4)==player and field(b,"CombatConfig",18)==cfg then
        local ready,held,stun=field(b,"u40",16),field(b,"u55",1),field(b,"u32",9)
        if type(ready)=="number" and type(held)=="boolean" then out.parryAt=ready;out.block=held end
        local tapUntil=field(b,"u58",2)
        if type(tapUntil)=="number" then out.tapUntil=tapUntil end
        local started,parrying=field(b,"u56",25),field(b,"u57",26)
        if type(started)=="number" and type(parrying)=="boolean" then out.parryStarted=started;out.parrying=parrying end
        if type(stun)=="number" then out.stunAt=stun end
    end
    if field(d,"LocalPlayer",1)==player and field(d,"CombatConfig",6)==cfg then
        local ready,started=field(d,"u64",2),field(d,"u66",5)
        if type(ready)=="number" then out.dodgeAt=ready end
        if type(started)=="number" then out.dodgeStarted=started end
    end
    return out
end
local function discoverCallbacks()
    local hud=pg:FindFirstChild("HUD")
    local touch=hud and hud:FindFirstChild("TouchButtons")
    feintState.discover(touch)
    local block=touch and touch:FindFirstChild("BlockButton")
    local dodge=touch and touch:FindFirstChild("DodgeButton")
    local attack=touch and touch:FindFirstChild("AttackButton")
    local sprint=touch and touch:FindFirstChild("SprintButton")
    if sprint then travelSprintToggle=callback(sprint.Activated,"CombatClient",3911) end
    local gather=pg:FindFirstChild("Gather")
    gather=gather and gather:FindFirstChild("GatherButton",true)
    local keyboard=callback(UIS.InputBegan,"CombatClient",4052)
    local blockEntry=block and callback(block.MouseButton1Down,"CombatClient",4165)
    local dodgeEntry=dodge and callback(dodge.Activated,"CombatClient",4175)
    for _,source in pairs({keyboard=keyboard,block=blockEntry,dodge=dodgeEntry}) do
        feintState.blockNative=feintState.find(source,"startBlock",2994,6,{}) or feintState.blockNative
        feintState.dodgeNative=feintState.find(source,"tryDodge",3186,6,{}) or feintState.dodgeNative
    end
    if block then
        directParryDown=callback(block.MouseButton1Down,"CombatClient",4165)
        directParryUp=callback(block.MouseButton1Up,"CombatClient",4168)
    end
    local keyboardUp=callback(UIS.InputEnded,"CombatClient",4120)
    for _,source in pairs({touch=directParryUp,keyboard=keyboardUp}) do
        feintState.releaseNative=feintState.find(source,"stopBlock",3103,6,{}) or feintState.releaseNative
    end
    if dodge then directDodge=callback(dodge.Activated,"CombatClient",4175) end
    if attack then
        local entry=callback(attack.MouseButton1Down,"CombatClient",4146)
        -- Resolve the actual attackDown closure (also handles clashes), not a
        -- mouse injection or an unrelated fishing listener.
        directAttackDown=feintState.find(keyboard,"attackDown",3934,5,{})
            or feintState.find(entry,"attackDown",3934,4,{}) or entry or directAttackDown
        directAttackUp=callback(attack.MouseButton1Up,"CombatClient",4155) or directAttackUp
    end
    if gather then directGather=callback(gather.MouseButton1Down,"GatherClient",1819) end
    local heavy=touch and touch:FindFirstChild("FeintButton")
    if heavy then
        sprintState.heavyDown=callback(heavy.MouseButton1Down,"CombatClient",4146)
        sprintState.heavyUp=callback(heavy.MouseButton1Up,"CombatClient",4162) or callback(heavy.MouseButton1Up,"CombatClient",3982)
    end
    local hotbarInput=callback(UIS.InputBegan,"HotbarClient",1087)
    -- HotbarClient connects useHeld directly to AttackButton.Activated.
    -- Prefer the exact native function, never fire the whole button signal.
    local heldEntry=attack and callback(attack.Activated,"HotbarClient",762)
    sprintState.useHeld=feintState.find(hotbarInput,"useHeld",762,5,{})
        or feintState.find(heldEntry,"useHeld",762,2,{}) or heldEntry or sprintState.useHeld
end
discoverCallbacks()
-- Manual sprint uses the same native controller as travel. It does not
-- write WalkSpeed, spoof input, or override the controller's cooldowns.
function sprintState.stop()
    if sprintState.owned and not autoResourceActive and not sprintState.travelActive()
        and travelSprintToggle and player:GetAttribute("Sprinting")==true then
        pcall(travelSprintToggle)
    end
    sprintState.owned=false
    sprintState.nextTry=0
end
connect(sprintState.button.Activated,function()
    sprintState.enabled=not sprintState.enabled
    if sprintState.enabled then
        discoverCallbacks()
        if not travelSprintToggle then message("Auto Sprint: native sprint callback unavailable in this environment.") end
    else sprintState.stop() end
    refresh()
end)
connect(Run.Heartbeat,function()
    if not sprintState.enabled or movementState.active then return end
    -- Let existing route and gathering controllers own automated movement.
    if autoResourceActive or sprintState.travelActive() or (sprintState.fightActive and sprintState.fightActive()) then sprintState.owned=false;return end
    local c=player.Character
    local h=c and c:FindFirstChildOfClass("Humanoid")
    -- Mounted movement is driven by the beast, so MoveDirection can
    -- stay zero until after the rider's first forward input.
    local riding=player:GetAttribute("Riding")~=nil
    local moving=focus and not UIS:GetFocusedTextBox() and h and h.Health>0
        and player:GetAttribute("InWorld")==true
        and not player:GetAttribute("IntroPlaying") and player:GetAttribute("CutsceneClock")==nil
        and not (lifeState and (lifeState.gathering or lifeState.fishing or (riding and lifeState.mountWork)))
        and UIS:IsKeyDown(Enum.KeyCode.W) and not UIS:IsKeyDown(Enum.KeyCode.S)
        and (riding or h.MoveDirection.Magnitude>.1)
    if not moving then
        if sprintState.owned then sprintState.stop() end
        return
    end
    if player:GetAttribute("Sprinting")==true then return end
    local now=os.clock()
    if now<sprintState.nextTry then return end
    sprintState.nextTry=now+.25
    if not travelSprintToggle then
        sprintState.nextTry=now+2;discoverCallbacks()
        if not travelSprintToggle then return end
    end
    local ok=pcall(travelSprintToggle)
    if ok and player:GetAttribute("Sprinting")==true then sprintState.owned=true end
end)
connect(player:GetAttributeChangedSignal("Riding"),function()
    sprintState.nextTry=0
end)
connect(UIS.WindowFocusReleased,function() sprintState.stop() end)
connect(player.CharacterAdded,function() sprintState.owned=false;sprintState.nextTry=0 end)
local parryKey=cfg.Keys.Block
local dodgeKey=cfg.Keys.Dodge
-- Movement tools for authorized Studio and published-game testing. Server rules still apply.
do
    local page=pages.Movement
    local modes={Fly={speed=30},Noclip={speed=20}}
    local combined="Fly + Noclip"
    local rig=nil
    local drag=nil
    local waiting=nil
    local minSpeed,maxSpeed=5,80
    label(page,"Movement",4,0,476,32,19,true)
    heading(page,"FREE MOVEMENT",4,40,476)
    local notice=label(page,"WASD to move  ·  Space to rise  ·  Left Ctrl to descend",4,64,476,36,11,false,COLORS.dim)
    local status=label(page,"Ready — select a movement mode.",4,392,476,36,11,false,COLORS.dim)
    page.CanvasSize=UDim2.fromOffset(0,438)
    local function setStatus(text) status.Text=text end
    local function paint()
        for name,m in pairs(modes) do
            paintSwitch(m.toggle,movementState.active==name or movementState.active==combined)
            m.bind.Text=waiting==name and "Press a key…" or (m.key and ("Key: "..m.key.Name) or "Unbound")
            m.bind.BackgroundColor3=waiting==name and COLORS.active or COLORS.surface
            m.readout.Text=string.format("Speed: %d studs/s",m.speed)
            local t=(m.speed-minSpeed)/(maxSpeed-minSpeed)
            m.fill.Size=UDim2.new(t,0,1,0)
            m.knob.Position=UDim2.new(t,0,.5,0)
        end
    end
    local function restoreRig()
        local old=rig;rig=nil
        if not old then return end
        if old.added then old.added:Disconnect() end
        if old.velocity then old.velocity:Destroy() end
        if old.orientation then old.orientation:Destroy() end
        if old.attachment then old.attachment:Destroy() end
        for part,previous in pairs(old.collision) do
            if part.Parent then part.CanCollide=previous end
        end
        if old.root.Parent then
            old.root.AssemblyLinearVelocity=Vector3.zero
            old.root.AssemblyAngularVelocity=Vector3.zero
        end
        if old.hum.Parent and old.hum.Health>0 then
            old.hum.AutoRotate=old.autoRotate
            old.hum.PlatformStand=old.platform
            if not old.platform then
                old.hum:ChangeState(Enum.HumanoidStateType.Freefall)
            end
        end
    end
    function movementState.stop(reason)
        movementState.active=nil
        restoreRig()
        if reason and not unloaded then setStatus(reason) end
        if not unloaded then paint() end
    end
    local function eligible()
        if player:GetAttribute("BossFight")~=nil or player:GetAttribute("Riding")~=nil then return end
        local c=player.Character
        local h=c and c:FindFirstChildOfClass("Humanoid")
        local r=c and c:FindFirstChild("HumanoidRootPart")
        if h and h.Health>0 and not h.SeatPart and r and not r.Anchored then return c,h,r end
    end
    local function enable(name)
        if movementState.active==name then movementState.stop("Movement disabled.");return end
        movementState.stop()
        local c,h,r=eligible()
        if not c then setStatus("Movement unavailable in this character state.");return end
        if autoResourceActive and resourceStop then resourceStop("Movement test selected.") end
        if travelStop then travelStop("Movement test selected.") end
        if sprintState.stop then sprintState.stop() end
        local ok,err=pcall(function()
            rig={character=c,hum=h,root=r,platform=h.PlatformStand,autoRotate=h.AutoRotate,collision={}}
            local current=rig
            current.attachment=new("Attachment",r,{Name="RinMovementAttachment"})
            current.velocity=new("LinearVelocity",r,{Name="RinMovementVelocity",Attachment0=current.attachment,RelativeTo=Enum.ActuatorRelativeTo.World,VelocityConstraintMode=Enum.VelocityConstraintMode.Vector,VectorVelocity=Vector3.zero,ForceLimitsEnabled=false})
            -- Keep the assembly upright while the velocity actuator handles translation.
            local look=r.CFrame.LookVector
            local forward=Vector3.new(look.X,0,look.Z)
            current.forward=forward.Magnitude>.001 and forward.Unit or Vector3.new(0,0,-1)
            current.orientation=new("AlignOrientation",r,{Name="RinMovementOrientation",Attachment0=current.attachment,Mode=Enum.OrientationAlignmentMode.OneAttachment,CFrame=CFrame.lookAt(Vector3.zero,current.forward),RigidityEnabled=false,Responsiveness=35,MaxTorque=math.huge,MaxAngularVelocity=20})
            r.AssemblyAngularVelocity=Vector3.zero
            h.AutoRotate=false
            h.PlatformStand=true
            if name=="Noclip" or name==combined then
                local function disableCollision(part)
                    if rig==current and part:IsA("BasePart") then
                        -- Record ALL parts, even ones that start non-collidable.
                        -- The Humanoid/controller can turn those on later.
                        if current.collision[part]==nil then current.collision[part]=part.CanCollide end
                        if part.CanCollide then part.CanCollide=false end
                    end
                end
                for _,part in ipairs(c:GetDescendants()) do disableCollision(part) end
                current.added=c.DescendantAdded:Connect(disableCollision)
            end
            movementState.active=name
        end)
        if not ok then movementState.stop("Movement initialization failed.");warn("[Rin Movement] "..tostring(err));return end
        setStatus(name==combined and "Fly + Noclip active — using Fly speed." or (name.." active — toggle again to stop."));paint()
    end
    local function toggleMode(name)
        if movementState.active==combined then
            enable(name=="Fly" and "Noclip" or "Fly")
        elseif movementState.active and movementState.active~=name then
            enable(combined)
        else
            enable(name)
        end
    end
    local function validKey(k)
        if not k or k==Enum.KeyCode.Unknown or k==Enum.KeyCode.Escape or k==Enum.KeyCode.RightShift or k==Enum.KeyCode.F6 or k==parryKey or k==dodgeKey then return false end
        local reserved={W=true,A=true,S=true,D=true,Space=true,LeftControl=true,RightControl=true,LeftShift=true,Up=true,Down=true,Left=true,Right=true}
        if reserved[k.Name] then return false end
        for _,b in pairs(binds) do if b.key==k then return false end end
        return true
    end
    function movementState.isBound(key)
        for _,m in pairs(modes) do if m.key==key then return true end end
        return false
    end
    function movementState.cancelCapture()
        if waiting then waiting=nil;paint() end
    end
    function movementState.handleKey(key,processed)
        if waiting then
            if key==Enum.KeyCode.Escape then movementState.cancelCapture();return true end
            if not validKey(key) then setStatus("Reserved or already bound key — choose another.");return true end
            modes[waiting].key=key;waiting=nil;paint()
            setStatus(modes.Fly.key==key and modes.Noclip.key==key and "Shared keybind — toggles Fly + Noclip together." or "Keybind updated.");return true
        end
        if processed then return false end
        local fly=modes.Fly.key==key
        local noclip=modes.Noclip.key==key
        if fly and noclip then enable(combined);return true end
        if fly then toggleMode("Fly");return true end
        if noclip then toggleMode("Noclip");return true end
        return false
    end
    local function setSpeed(m,x)
        local track=m.track
        local t=math.clamp((x-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X),0,1)
        m.speed=math.floor(minSpeed+t*(maxSpeed-minSpeed)+.5);paint()
    end
    for i,name in ipairs({"Fly","Noclip"}) do
        local m=modes[name];local y=110+(i-1)*140
        local toggle=switch(page,name,4,y,476,name=="Fly" and "Stabilized upright flight with collisions" or "Free movement through walls and floors",46)
        m.toggle=toggle
        m.readout=label(page,"",10,y+52,220,24,12,true)
        m.bind=smallButton(page,"Unbound",238,y+53,158,28)
        local clear=smallButton(page,"Unbind",402,y+53,78,28)
        local track=new("TextButton",page,{Position=UDim2.fromOffset(10,y+90),Size=UDim2.fromOffset(464,20),Text="",BackgroundColor3=COLORS.surface,BorderSizePixel=0,AutoButtonColor=false})
        m.track=track;round(track,8);stroke(track)
        local rail=new("Frame",track,{Position=UDim2.new(0,8,.5,-3),Size=UDim2.new(1,-16,0,6),BackgroundColor3=COLORS.soft,BorderSizePixel=0})
        round(rail,3)
        m.fill=new("Frame",rail,{Size=UDim2.fromScale(0,1),BackgroundColor3=COLORS.white,BorderSizePixel=0});round(m.fill,3)
        m.knob=new("Frame",rail,{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(14,14),BackgroundColor3=COLORS.white,BorderSizePixel=0});round(m.knob,7)
        connect(toggle.Activated,function() toggleMode(name) end)
        connect(m.bind.Activated,function() showBinding(nil);waiting=name;paint() end)
        connect(clear.Activated,function() m.key=nil;waiting=nil;paint();setStatus(name.." keybind removed.") end)
        connect(track.InputBegan,function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then drag={mode=m,input=input};setSpeed(m,input.Position.X) end
        end)
    end
    connect(UIS.InputChanged,function(input)
        if drag and (input==drag.input or (drag.input.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then setSpeed(drag.mode,input.Position.X) end
    end)
    connect(UIS.InputEnded,function(input) if drag and (input==drag.input or input.UserInputType==Enum.UserInputType.MouseButton1) then drag=nil end end)
    connect(page:GetPropertyChangedSignal("Visible"),function() if not page.Visible then drag=nil;movementState.cancelCapture() end end)
    connect(panel:GetPropertyChangedSignal("Visible"),function() if not panel.Visible then drag=nil;movementState.cancelCapture() end end)
    connect(UIS.WindowFocusReleased,function() drag=nil;movementState.cancelCapture();if movementState.active then movementState.stop("Paused when window lost focus.") end end)
    connect(player.CharacterRemoving,function() movementState.stop("Character changed — movement disabled.") end)
    connect(player:GetAttributeChangedSignal("BossFight"),function() if movementState.active and player:GetAttribute("BossFight")~=nil then movementState.stop("Boss encounter — movement disabled.") end end)
    connect(Run.PreSimulation,function()
        if not rig or not movementState.active then return end
        local c,h,r=eligible()
        if c~=rig.character or h~=rig.hum or r~=rig.root or not rig.velocity.Parent or not rig.orientation.Parent then movementState.stop("Movement stopped: character unavailable.");return end
        if h.AutoRotate then h.AutoRotate=false end
        if not h.PlatformStand then h.PlatformStand=true end
        if movementState.active=="Noclip" or movementState.active==combined then
            for part in pairs(rig.collision) do if part.Parent and part.CanCollide then part.CanCollide=false end end
        end
        local camera=workspace.CurrentCamera
        local direction=Vector3.zero
        if camera and focus and not UIS:GetFocusedTextBox() then
            local function down(k) return UIS:IsKeyDown(Enum.KeyCode[k]) and 1 or 0 end
            local look=camera.CFrame.LookVector
            local right=camera.CFrame.RightVector
            local forward=Vector3.new(look.X,0,look.Z)
            local side=Vector3.new(right.X,0,right.Z)
            if forward.Magnitude>.01 then
                forward=forward.Unit
                rig.forward=forward
            else
                forward=rig.forward
            end
            if side.Magnitude>.01 then side=side.Unit else side=forward:Cross(Vector3.yAxis) end
            direction=forward*(down("W")-down("S"))+side*(down("D")-down("A"))+Vector3.yAxis*(down("Space")-math.max(down("LeftControl"),down("RightControl")))
        end
        if direction.Magnitude>1 then direction=direction.Unit end
        local speedMode=movementState.active==combined and "Fly" or movementState.active
        rig.orientation.CFrame=CFrame.lookAt(Vector3.zero,rig.forward)
        rig.velocity.VectorVelocity=direction*modes[speedMode].speed
    end)
    function movementState.snapshot()
        local out={}
        for name,m in pairs(modes) do out[name]={speed=m.speed,key=m.key and m.key.Name or ""} end
        return out
    end
    function movementState.apply(profile)
        movementState.stop();waiting=nil
        if type(profile)=="table" then
            for _,m in pairs(modes) do m.key=nil end
            for _,name in ipairs({"Fly","Noclip"}) do
                local m=modes[name];local v=profile[name]
                if type(v)=="table" then
                    local n=tonumber(v.speed)
                    if n and n==n then m.speed=math.clamp(math.floor(n+.5),minSpeed,maxSpeed) end
                    local ok,key=pcall(function() return Enum.KeyCode[v.key or ""] end)
                    if ok and validKey(key) then m.key=key end
                end
            end
        else
            for _,m in pairs(modes) do if m.key and not validKey(m.key) then m.key=nil end end
        end
        paint()
    end
    paint()
end
local function virtualKeyCode(key)
    if typeof(key)~="EnumItem" then return nil end
    local s=key.Name
    if #s==1 and s:match("^[A-Z]$") then return string.byte(s) end
    return nil
end
local inputMode
if type(keypress)=="function" and type(keyrelease)=="function" and virtualKeyCode(parryKey) and virtualKeyCode(dodgeKey) then
    sendKey=function(key,down)
        local code=assert(virtualKeyCode(key))
        if down then keypress(code) else keyrelease(code) end
    end
    inputMode="Host keyboard"
else
    local ok,virtual=pcall(function() return UIS:CreateVirtualInput() end)
    if ok and virtual then
        sendKey=function(key,down) virtual:SendKey(down,key,false) end
        inputMode="Virtual input"
    end
end
;(function(m)
    local defaults={enabled=false,pve=false,autoSkill=true,autoCrit=true,feint=true,skillChance=35,critChance=20,feintChance=25,
        guard=true,holdMs=350,dodgeFirst=false,heldDodge=true,reserve=0,interval=900}
    local o=table.clone(defaults)
    m.o=o
    local main=switch(combat,"Auto Mixup",4,0,176,nil,40)
    local edit=smallButton(combat,"Edit",186,3,50,34)
    local pop=new("Frame",combat,{Position=UDim2.fromOffset(4,46),Size=UDim2.fromOffset(480,442),BackgroundColor3=COLORS.panel,BorderSizePixel=0,Active=true,Visible=false,ZIndex=40})
    round(pop,15);stroke(pop,COLORS.accentStroke)
    label(pop,"MIXUP   /   ON SWING",16,8,270,24,13,true,COLORS.white)
    local done=smallButton(pop,"Done",394,9,70,28)
    local status=label(pop,"",16,32,445,20,11,false,COLORS.dim)
    local players=smallButton(pop,"",235,6,146,26)
    connect(players.Activated,function()
        if sprintState.fightActive and sprintState.fightActive() then return end
        ignorePlayers=not ignorePlayers;refresh()
    end)
    local paints,limits={},{}
    local drag,inputDown
    local function finish()
        if drag then combat.ScrollingEnabled=true end
        drag,inputDown=nil,nil
    end
    local function toggle(key,title,x,y,w)
        local b=switch(pop,title,x,y,w,nil,37)
        table.insert(paints,function() paintSwitch(b,o[key]) end)
        connect(b.Activated,function() o[key]=not o[key];m.paint() end)
    end
    local function slider(key,title,x,y,w,lo,hi,step,unit,color,gate)
        limits[key]={lo,hi}
        local value=label(pop,"",x,y,w,18,12,true,color,Enum.TextXAlignment.Right)
        label(pop,title,x,y,w-55,18,11,true,COLORS.dim)
        local rail=new("TextButton",pop,{Position=UDim2.fromOffset(x,y+16),Size=UDim2.fromOffset(w,26),Text="",BackgroundTransparency=1,AutoButtonColor=false})
        local base=line(rail,6,11,w-12,5);base.BackgroundColor3=COLORS.soft;round(base,3)
        local fill=line(base,0,0,1,5);round(fill,3)
        local knob=line(base,0,0,13,13);round(knob,7);knob.AnchorPoint=Vector2.new(.5,.5)
        local function paint()
            local t=(o[key]-lo)/(hi-lo)
            local c=(not gate or o[gate]) and color or COLORS.dim
            value.Text=tostring(o[key])..unit;value.TextColor3=c
            fill.Size=UDim2.fromScale(t,1);fill.BackgroundColor3=c
            knob.Position=UDim2.fromScale(t,.5);knob.BackgroundColor3=c
        end
        table.insert(paints,paint)
        local function update(px)
            local t=math.clamp((px-base.AbsolutePosition.X)/math.max(1,base.AbsoluteSize.X),0,1)
            o[key]=lo+math.round(t*(hi-lo)/step)*step;paint()
        end
        connect(rail.InputBegan,function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                inputDown=input;drag=update;combat.ScrollingEnabled=false;update(input.Position.X)
            end
        end)
    end
    connect(UIS.InputChanged,function(input)
        if drag and (input==inputDown or (inputDown.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then drag(input.Position.X) end
    end)
    connect(UIS.InputEnded,function(i) if i==inputDown or i.UserInputType==Enum.UserInputType.MouseButton1 then finish() end end)
    connect(UIS.WindowFocusReleased,finish)
    for i,d in ipairs({{"feint","Auto Feint","feintChance",COLORS.white},{"autoSkill","Auto Skill","skillChance",Color3.fromRGB(182,161,255)},{"autoCrit","Auto Crit","critChance",Color3.fromRGB(255,169,138)}}) do
        local y=60+(i-1)*52
        toggle(d[1],d[2],14,y,163)
        slider(d[3],"Probability",194,y,268,0,100,1,"%",d[4],d[1])
    end
    slider("interval","Mixup cooldown",16,218,212,250,2500,50," ms",COLORS.white)
    slider("reserve","Keep SP",252,218,210,0,100,1," SP",COLORS.white)
    toggle("pve","Include PvE",14,266,214)
    local night=switch(pop,"Night Mode",250,266,214,nil,37)
    connect(night.Activated,function() if m.night then m.night(true) end end)
    label(pop,"DEFENSE   /   AUTO PARRY",16,309,400,22,11,true,COLORS.white)
    toggle("guard","Hold Block",14,338,214)
    slider("holdMs","Max hold on miss",252,337,210,100,1000,25," ms",COLORS.white,"guard")
    toggle("heldDodge","Dodge held moves",14,389,214)
    local priority=smallButton(pop,"",250,389,214,37)
    connect(priority.Activated,function() o.dodgeFirst=not o.dodgeFirst;m.paint() end)
    function m.paint()
        paintSwitch(main,o.enabled)
        for _,fn in ipairs(paints) do fn() end
        priority.Text=o.dodgeFirst and "Priority · Dodge" or "Priority · Parry"
        players.Text=ignorePlayers and "PvP · Off" or "PvP · On"
        status.Text=ignorePlayers and "PvP paused by Ignore Players. Tap PvP to change it." or (o.enabled and m.lastNote) or "Independent rolls per swing · one follow-up at a time"
        if m.night then paintSwitch(night,m.night()) end
    end
    function m.note(value)
        if o.enabled and not ignorePlayers and m.lastNote~=value then m.lastNote=value;status.Text=value end
    end
    m.nightButton=night
    function m.load(data)
        for k,v in pairs(defaults) do
            local n
            if type(data)=="table" then n=data[k] end
            if type(n)~=type(v) or n~=n then n=v end
            if limits[k] then n=math.clamp(math.round(n),limits[k][1],limits[k][2]) end
            o[k]=n
        end
        m.paint()
    end
    connect(main.Activated,function()
        o.enabled=not o.enabled
        if o.enabled then
            discoverCallbacks()
            if ignorePlayers then pop.Visible=true;edit.Text="Close";parryPop.Visible=false;dodgePop.Visible=false end
        elseif m.reset then m.reset() end
        m.paint()
    end)
    local function show(on)
        finish();pop.Visible=on;edit.Text=on and "Close" or "Edit"
        if on then parryPop.Visible=false;dodgePop.Visible=false;m.paint() end
    end
    connect(edit.Activated,function() show(not pop.Visible) end)
    connect(done.Activated,function() show(false) end)
    connect(panel:GetPropertyChangedSignal("Visible"),function() if not panel.Visible then show(false) end end)
    for _,v in ipairs(pop:GetDescendants()) do if v:IsA("GuiObject") then v.ZIndex=41+v.ZIndex end end
    m.paint()
end)(sprintState.mix)
local function setDefense(which,on)
    if on then
        discoverCallbacks()
        if not sendKey and not (which=="parry" and directParryDown and directParryUp) and not (which=="dodge" and directDodge) then message("Keyboard input unavailable in this environment.");return false end
    end
    if which=="parry" then autoParry=on else autoDodge=on end
    if not autoParry and not autoDodge then table.clear(pending);releaseKeys() end
    refresh()
    return true
end
local function isEnabled(which)
    if which=="parry" then return autoParry end
    return autoDodge
end
local function releaseHold(which)
    local b=binds[which]
    if b.held then b.held=false;setDefense(which,false) end
end
local function resetBinding(which)
    releaseHold(which)
    local b=binds[which]
    b.key=nil;b.mode="Toggle"
    if capture==which then capture=nil end
    refresh()
end
local function toggle(which)
    local b=binds[which]
    if b.key and b.mode=="Hold" then
        -- A mouse click must not latch a hold-only feature on.
        releaseHold(which);return
    end
    setDefense(which,not isEnabled(which))
end
connect(parryBtn.Activated,function() toggle("parry") end)
connect(dodgeBtn.Activated,function() toggle("dodge") end)
for which,b in pairs(binds) do
    connect(b.button.Activated,function() if movementState.cancelCapture then movementState.cancelCapture() end;capture=which;paintBindings() end)
    connect(b.modeButton.Activated,function()
        releaseHold(which)
        b.mode=b.mode=="Toggle" and "Hold" or "Toggle"
        if b.mode=="Hold" and b.key then setDefense(which,false) end
        refresh()
    end)
    connect(b.clear.Activated,function() resetBinding(which) end)
end
connect(resetBinds.Activated,function() resetBinding("parry");resetBinding("dodge") end)
connect(UIS.InputBegan,function(input,processed)
    if input.UserInputType~=Enum.UserInputType.Keyboard or UIS:GetFocusedTextBox() then return end
    local key=input.KeyCode
    if not capture and movementState.handleKey and movementState.handleKey(key,processed) then return end
    if capture then
        if key==Enum.KeyCode.Escape then capture=nil;paintBindings();return end
        -- Reserve existing menu, fishing and game defense keys to prevent self-triggering.
        if key==Enum.KeyCode.Unknown or key==Enum.KeyCode.RightShift or key==Enum.KeyCode.F6 or key==parryKey or key==dodgeKey or (movementState.isBound and movementState.isBound(key)) then return end
        local which=capture;capture=nil
        for other,b in pairs(binds) do if other~=which and b.key==key then resetBinding(other) end end
        releaseHold(which);local b=binds[which];b.key=key
        if b.mode=="Hold" then setDefense(which,false) end
        refresh();return
    end
    if processed then return end
    if key==Enum.KeyCode.RightShift then panel.Visible=not panel.Visible;return end
    for which,b in pairs(binds) do
        if b.key==key then
            if b.mode=="Toggle" then setDefense(which,not isEnabled(which))
            elseif not b.held then b.held=setDefense(which,true) end
        end
    end
end)
connect(UIS.InputEnded,function(input)
    for which,b in pairs(binds) do if b.key==input.KeyCode then releaseHold(which) end end
end)
connect(UIS.TextBoxFocused,function() for which in pairs(binds) do releaseHold(which) end end)
connect(hitboxBtn.Activated,function()
    showHitboxes=not showHitboxes
    if not showHitboxes then clearVisuals() end
    refresh()
end)
connect(feintState.teamButton.Activated,function()
    feintState.teamDeathblows=not feintState.teamDeathblows
    message(feintState.teamDeathblows and "Team Deathblows: attempt boss parries below solo requirement; native server rules still apply." or "Team Deathblows: solo Parry requirement restored.")
    refresh()
end)
connect(backgroundBtn.Activated,function()
    discoverCallbacks()
    if not backgroundParry and not (directParryDown and directParryUp) then message("Background input unavailable: original block callbacks not exposed by host.");return end
    backgroundParry=not backgroundParry;refresh()
end)
connect(ignorePlayersBtn.Activated,function() ignorePlayers=not ignorePlayers;refresh() end)
connect(ignoreAlliesBtn.Activated,function() ignoreAllies=not ignoreAllies;refresh() end)
connect(feintBtn.Activated,function()
    if not feintState.enabled then discoverCallbacks() end
    feintState.enabled=not feintState.enabled;refresh()
    if feintState.enabled and not feintState.read(os.clock()) then message("Auto Feint: controller state unavailable in this environment.") end
end)
connect(sprintState.leo.button.Activated,function()
    sprintState.leo.enabled=not sprintState.leo.enabled
    if sprintState.leo.enabled then discoverCallbacks() end
    refresh()
end)
connect(clashBtn.Activated,function()
    if not autoClash and not clashMouse.init() then
        warn("[Rin Clash] Left mouse input unavailable in this environment.");return
    end
    autoClash=not autoClash
    if autoClash then print("[Rin Clash] Enabled: "..clashMouse.mode) else clashMouse.release() end
    refresh()
end)
connect(UIS.InputBegan,function(input,processed)
    if autoClash and input.UserInputType==Enum.UserInputType.MouseButton1 and (clashMouse.held or (clashMouse.sentAt and os.clock()-clashMouse.sentAt<.05)) then
        print("[Rin Clash] Mouse InputBegan; gameProcessed="..tostring(processed))
    end
end)
-- Auto Tame: follow the same server clock as the native FEED marker.
do
    local actions=game:GetService("ContextActionService")
    local key=(cfg and cfg.Keys and cfg.Keys.Interact) or Enum.KeyCode.E
    local feed,lastHandle,lastStart
    local event=remotes and remotes:FindFirstChild("FamiliarEvent")
    local function attach(remote)
        if not remote or remote.Name~="FamiliarEvent" or not remote:IsA("RemoteEvent") then return end
        event=remote
        connect(remote.OnClientEvent,function(kind,handle,start,duration,centre,width)
            if remote~=event then return end
            if kind=="FeedResult" or kind=="TameOver" then
                if feed and feed.handle==handle then feed=nil end
                return
            end
            if kind~="Feed" or not aurora.tame or typeof(handle)~="Instance" then return end
            if handle==lastHandle and start==lastStart then return end
            feed=nil
            if type(start)~="number" or type(duration)~="number" or type(centre)~="number" or type(width)~="number"
                or not (duration>0 and duration<math.huge and centre>=0 and centre<=1 and width>0 and width<=1) then return end
            lastHandle,lastStart=handle,start
            feed={handle=handle,target=start+duration*centre,finish=start+duration*math.min(1,centre+width/2)}
        end)
    end
    attach(event)
    if remotes then
        connect(remotes.ChildAdded,attach)
        connect(remotes.ChildRemoved,function(child) if child==event then event=nil;feed=nil end end)
    end
    function aurora.setTame(enabled)
        aurora.tame=enabled and sendKey~=nil and remotes~=nil
        if not aurora.tame then feed=nil end
        if enabled and not aurora.tame then message("Auto Tame needs keyboard input and game remotes.") end
        paintSwitch(aurora.tameBtn,aurora.tame)
    end
    connect(aurora.tameBtn.Activated,function() aurora.setTame(not aurora.tame) end)
    connect(player.CharacterRemoving,function() feed=nil end)
    connect(UIS.InputBegan,function(input)
        if feed and not UIS:GetFocusedTextBox() and (input.KeyCode==key or input.KeyCode==Enum.KeyCode.ButtonA) then feed=nil end
    end)
    connect(Run.Heartbeat,function()
        local f=feed
        if not f then return end
        local now=workspace:GetServerTimeNow()
        if not f.handle.Parent or now>=f.finish then feed=nil;return end
        if not (now>=f.target) or not focus or UIS:GetFocusedTextBox() then return end
        feed=nil
        if activeKeys[key] or UIS:IsKeyDown(key) then return end
        local bound=actions:GetBoundActionInfo("TameFeed")
        if not bound or not next(bound) then return end
        activeKeys[key]=true
        if not pcall(sendKey,key,true) then
            activeKeys[key]=nil
            message("Auto Tame could not press the interact key.")
            return
        end
        task.delay(.045,function()
            if activeKeys[key] then pcall(sendKey,key,false);activeKeys[key]=nil end
        end)
    end)
end
connect(gatherBtn.Activated,function() discoverCallbacks();if not autoGather and not directGather and not sendKey then message("Gather input unavailable in this environment.");return end;autoGather=autoResourceActive or not autoGather;refresh() end)
connect(player:GetAttributeChangedSignal("Trait"),refresh)
connect(UIS.WindowFocusReleased,function() focus=false;clashMouse.release();capture=nil;for which in pairs(binds) do releaseHold(which) end;paintBindings();releaseKeys();if not backgroundParry and not (sprintState.fightActive and sprintState.fightActive()) then table.clear(pending) end end)
connect(UIS.WindowFocused,function() focus=true;if autoParry or autoDodge then message("Watching NPC attacks") end end)
connect(player.CharacterAdded,function() clashMouse.release();table.clear(pending);table.clear(lastTell);clashSchedule=nil;gatherBeat=nil;clearPreviews();releaseKeys() end)
local function getRoot()
    local c=player.Character
    local h=c and c:FindFirstChildOfClass("Humanoid")
    if not h or h.Health<=0 then return nil end
    return c:FindFirstChild("HumanoidRootPart")
end
-- Per-skill travel distances. Preserve timings, damage areas and vertical motion.
;(function()
    local page=pages.Movement
    local moves={}
    local function register(skill,field,labelText)
        local d=skill[field]
        if type(d)~="table" or type(d.speed)~="number" or d.speed<=0 then return end
        local duration=d.duration
        if field=="leap" then
            if not (d.rise and d.hang and d.fall and d.speedMax) then return end
            duration=d.rise+d.hang+d.fall
        end
        if type(duration)~="number" or duration<=0 then return end
        table.insert(moves,{skill=skill,field=field,name=skill.name.." · "..labelText,
            original=d,duration=duration,extra=0})
    end
    local seen={}
    for _,skill in pairs(skillData or {}) do
        if type(skill)=="table" and type(skill.name)=="string" and not seen[skill] then
            seen[skill]=true
            register(skill,"dash","Dash")
            register(skill,"dashBack","Backstep")
            register(skill,"leap","Leap")
        end
    end
    table.sort(moves,function(a,b) return a.name<b.name end)
    local active=false
    local function apply(m)
        local current=m.skill[m.field]
        if current~=m.original and current~=m.applied then return end
        local value=m.original
        if active and m.extra>0 then
            value=table.clone(m.original)
            local increase=m.extra/m.duration
            value.speed=value.speed+increase
            if m.field=="leap" then value.speedMax=value.speedMax+increase end
        end
        if current~=value then m.skill[m.field]=value end
        m.applied=value
    end
    heading(page,"SKILL TRAVEL",4,442,476)
    local toggle=switch(page,"Skill Distance Spoofer",4,476,476,"Extra travel per move · local movement only",56)
    local pick=smallButton(page,"Select a skill",4,542,476,40,true)
    local list=new("ScrollingFrame",page,{Position=UDim2.fromOffset(4,588),Size=UDim2.fromOffset(476,205),BackgroundColor3=COLORS.row,BorderSizePixel=0,Visible=false,ScrollBarThickness=5,CanvasSize=UDim2.fromOffset(0,#moves*38+6)})
    local value=label(page,"",10,593,460,24,12,true)
    local rail=new("TextButton",page,{Position=UDim2.fromOffset(6,621),Size=UDim2.fromOffset(470,32),Text="",BackgroundTransparency=1,AutoButtonColor=false})
    local base=line(rail,8,13,454,6);round(base,3)
    local fill=line(base,0,0,1,6);round(fill,3);fill.BackgroundColor3=COLORS.accentStroke
    local knob=line(base,0,0,14,14);round(knob,7);knob.AnchorPoint=Vector2.new(.5,.5);knob.BackgroundColor3=COLORS.white
    local reset=smallButton(page,"Reset selected",4,663,230,34)
    local clear=smallButton(page,"Reset all",244,663,236,34)
    local selected=moves[1]
    local drag,scroll
    local limit=20
    local function paint()
        paintSwitch(toggle,active)
        page.CanvasSize=UDim2.fromOffset(0,list.Visible and 814 or 720)
        for _,node in ipairs({rail,value,reset,clear}) do node.Visible=not list.Visible end
        if not selected then pick.Text="No supported skills available";return end
        pick.Text=selected.name
        local t=selected.extra/limit
        fill.Size=UDim2.fromScale(t,1);knob.Position=UDim2.fromScale(t,.5)
        value.Text=string.format("Extra distance   +%g studs     ·     0 to %d",selected.extra,limit)
        for _,m in ipairs(moves) do
            m.row.Text=m.name..(m.extra>0 and ("   +"..m.extra.." studs") or "")
            m.row.BackgroundColor3=m==selected and COLORS.active or COLORS.surface
        end
    end
    local function finish()
        if drag then drag=nil;page.ScrollingEnabled=scroll end
    end
    local function update(x)
        local n=math.round(math.clamp((x-base.AbsolutePosition.X)/math.max(1,base.AbsoluteSize.X),0,1)*limit*2)/2
        if selected and n~=selected.extra then selected.extra=n;apply(selected);paint() end
    end
    for i,m in ipairs(moves) do
        m.row=smallButton(list,m.name,5,4+(i-1)*38,458,34)
        connect(m.row.Activated,function() selected=m;list.Visible=false;paint() end)
    end
    connect(toggle.Activated,function()
        active=not active
        for _,m in ipairs(moves) do apply(m) end
        paint()
    end)
    connect(pick.Activated,function() finish();list.Visible=not list.Visible;paint() end)
    connect(reset.Activated,function() if selected then selected.extra=0;apply(selected);paint() end end)
    connect(clear.Activated,function() for _,m in ipairs(moves) do m.extra=0;apply(m) end;paint() end)
    connect(rail.InputBegan,function(i)
        if not drag and (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then
            drag=i;scroll=page.ScrollingEnabled;page.ScrollingEnabled=false;update(i.Position.X)
        end
    end)
    connect(UIS.InputChanged,function(i)
        if drag and (i==drag or (drag.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then update(i.Position.X) end
    end)
    connect(UIS.InputEnded,function(i) if drag==i then finish() end end)
    connect(UIS.WindowFocusReleased,finish)
    local function moveKey(m)
        return tostring(m.skill.id or m.skill.name)..":"..m.field
    end
    function sprintState.skillSnapshot()
        local distances={}
        for _,m in ipairs(moves) do distances[moveKey(m)]=m.extra end
        return {enabled=active,selected=selected and moveKey(selected),distances=distances}
    end
    function sprintState.skillLoad(saved)
        saved=type(saved)=="table" and saved or {}
        local distances=type(saved.distances)=="table" and saved.distances or {}
        finish();list.Visible=false;active=saved.enabled==true;selected=moves[1]
        for _,m in ipairs(moves) do
            local key=moveKey(m)
            local n=distances[key]
            m.extra=type(n)=="number" and n==n and math.round(math.clamp(n,0,limit)*2)/2 or 0
            if saved.selected==key then selected=m end
            apply(m)
        end
        paint()
    end
    sprintState.restoreSkillTravel=function()
        active=false
        for _,m in ipairs(moves) do apply(m) end
        finish()
    end
    paint()
end)()
-- Experimental client-side player hitboxes. Never write to the local character.
;(function()
    local page=pages.Experimental
    heading(page,"PLAYER HITBOXES",4,1180,476)
    local toggle=switch(page,"Hitbox Expander",4,1215,480,"M1 + melee skill queries · server decides hits",58)
    local allies=switch(page,"Skip Allies",4,1283,480,"Friends, party, guild and team · duel opponent stays eligible",58)
    local outlineBtn=switch(page,"Show Hitbox Outline",4,1351,480,"Show the border around expanded player hitboxes",58)
    local showOutline=true
    local skipAllies=true
    local status=label(page,"",10,1416,470,22,12,false,COLORS.dim)
    local enabled,padding,elapsed=false,2,0
    local maxPadding=10
    -- The client uses MobState.boxOf for NPC overlaps, separate from player parts.
    local npcBase=1640
    local npcCard=new("Frame",page,{BackgroundTransparency=1,Size=UDim2.fromOffset(484,194),Position=UDim2.fromOffset(0,npcBase)})
    ;(function()
        heading(npcCard,"MOBS & BOSSES",4,0,476)
        local control=switch(npcCard,"Mob & Boss Hitbox Expander",4,34,480,"Local target bounds · excludes friendly NPCs",56)
        label(npcCard,"Horizontal padding per side",10,98,310,22,12,true,COLORS.dim)
        local value=label(npcCard,"",324,98,146,22,12,true,COLORS.white,Enum.TextXAlignment.Right)
        local rail=new("TextButton",npcCard,{Position=UDim2.fromOffset(6,123),Size=UDim2.fromOffset(470,32),Text="",BackgroundTransparency=1,AutoButtonColor=false})
        local base=line(rail,8,13,454,6);round(base,3)
        local fill=line(base,0,0,1,6);round(fill,3);fill.BackgroundColor3=COLORS.accentStroke
        local knob=line(base,0,0,14,14);round(knob,7);knob.AnchorPoint=Vector2.new(.5,.5);knob.BackgroundColor3=COLORS.white
        local status=label(npcCard,"",10,158,462,24,12,false,COLORS.dim)
        local on,amount,original=false,2,nil
        local drag,scroll
        function sprintState.baseMobBox(handle) return (on and original or mobState.boxOf)(handle) end
        local function expanded(handle)
            local cf,size=original(handle)
            if not on or unloaded or typeof(size)~="Vector3" or typeof(handle)~="Instance"
                or not handle.Parent or handle:GetAttribute("Dead") or handle:GetAttribute("Untouchable")
                or handle:GetAttribute("Burrowed") or handle:GetAttribute("Warded") then return cf,size end
            local id=handle:GetAttribute("MobId")
            if not (id and data[id]) or sprintState.friendlyNPC(handle) then return cf,size end
            return cf,Vector3.new(size.X+2*amount,size.Y,size.Z+2*amount)
        end
        local function finish()
            if drag then drag=nil;page.ScrollingEnabled=scroll end
        end
        local function paint()
            local t=(amount-.5)/(maxPadding-.5)
            value.Text=amount.." studs"
            fill.Size=UDim2.fromScale(t,1);knob.Position=UDim2.fromScale(t,.5)
            paintSwitch(control,on)
        end
        local function set(wanted)
            finish()
            if not wanted then
                on=false
                if mobState.boxOf==expanded then mobState.boxOf=original end
                status.Text="Off"
            elseif mobState.boxOf~=expanded then
                original=mobState.boxOf
                on=type(original)=="function" and pcall(function() mobState.boxOf=expanded end) and mobState.boxOf==expanded
                status.Text=on and "Active locally · server hit checks still apply" or "Unavailable · target bounds could not be updated"
            end
            paint()
        end
        local function update(x)
            local t=math.clamp((x-base.AbsolutePosition.X)/math.max(1,base.AbsoluteSize.X),0,1)
            amount=.5+math.round(t*(maxPadding*2-1))/2;paint()
        end
        connect(control.Activated,function() set(not on) end)
        connect(rail.InputBegan,function(i)
            if not drag and (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then
                drag=i;scroll=page.ScrollingEnabled;page.ScrollingEnabled=false;update(i.Position.X)
            end
        end)
        connect(UIS.InputChanged,function(i)
            if drag and (i==drag or (drag.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then update(i.Position.X) end
        end)
        connect(UIS.InputEnded,function(i) if drag==i then finish() end end)
        connect(UIS.WindowFocusReleased,finish)
        function sprintState.npcBoundsSnapshot() return {enabled=on,padding=amount} end
        function sprintState.npcBoundsLoad(saved)
            local v=type(saved)=="table" and saved.padding
            amount=type(v)=="number" and v==v and math.round(math.clamp(v,.5,maxPadding)*2)/2 or 2
            set(type(saved)=="table" and saved.enabled==true)
        end
        function sprintState.stopNpcBounds()
            on=false
            if mobState.boxOf==expanded then mobState.boxOf=original end
        end
        set(false)
    end)()
    local specific=false
    local selected="M1"
    local sizes,allowedMoves={},{}
    local active,expires=nil,0
    local names,keys={},{}
    local function add(key,title)
        if not names[key] then
            names[key]=title
            table.insert(keys,key)
        end
    end
    add("M1","M1 · Basic combo")
    add("Charged","Critical · Charged attack")
    add("RunSlash","Running slash")
    add("ShieldBash","Shield bash")
    local skills={}
    for id,d in pairs(skillData or {}) do
        if type(id)=="string" and type(d)=="table" and type(d.name)=="string" and d.id then
            table.insert(skills,{key="skill:"..tostring(d.id),title=d.name})
        end
    end
    table.sort(skills,function(a,b) return a.title<b.title end)
    for _,d in ipairs(skills) do add(d.key,d.title) end
    local modeBtn=switch(page,"Selected Moves Only",4,1486,480,"Off applies one size to all moves",58)
    local picker=smallButton(page,"",4,1554,480,40,true)
    local useBtn=switch(page,"Expand This Move",4,1604,480,"Enable each move you want to include",56)
    local list=new("ScrollingFrame",page,{Position=UDim2.fromOffset(4,1600),Size=UDim2.fromOffset(480,196),BackgroundColor3=COLORS.row,BorderSizePixel=0,Visible=false,ScrollBarThickness=5,CanvasSize=UDim2.fromOffset(0,#keys*38+6)})
    round(list,9)
    local rows={}
    local function resetMove()
        active=nil;expires=0
    end
    local function currentPadding()
        if not specific then return padding end
        if active and os.clock()<expires and allowedMoves[active] then return sizes[active] or padding end
        return nil
    end
    local changed={}
    -- M1 and melee skill prediction query parts under character models.
    -- Use a local query volume instead of resizing a replicated physics root.
    local function bounds(root,character,amount)
        local part=changed[root]
        if not part or part.Parent~=character or not part:FindFirstChild("BoundsWeld") then
            if part then part:Destroy() end
            part=new("Part",nil,{Name="RinLocalBounds",Transparency=1,CastShadow=false,
                Massless=true,RootPriority=-127,CFrame=root.CFrame})
            part.CanCollide=false
            part.CanTouch=false
            part.CanQuery=true
            new("WeldConstraint",part,{Name="BoundsWeld",Part0=root,Part1=part})
            new("SelectionBox",part,{Name="LocalOutline",Adornee=part,Visible=showOutline,
                LineThickness=.025,Color3=COLORS.accentStroke,SurfaceTransparency=1})
            changed[root]=part
        end
        local size=root.Size+Vector3.new(2*amount,0,2*amount)
        if part.Size~=size then part.Size=size end
        if part.Parent~=character then part.Parent=character end
        return part
    end
    local function prune(keep)
        for root,part in pairs(changed) do
            if not keep[root] then
                part:Destroy()
                changed[root]=nil
            end
        end
    end
    local function sync()
        local amount=currentPadding()
        local here=enabled and amount and getRoot()
        local keep,count={},0
        if here then
            local duel=tonumber(player:GetAttribute("DuelWith"))
            for _,other in ipairs(Players:GetPlayers()) do
                local character=other.Character
                local root=character and character:FindFirstChild("HumanoidRootPart")
                if other~=player and root and root:IsA("BasePart") and root:IsDescendantOf(workspace)
                    and (here.Position-root.Position).Magnitude<=60 then
                    local h=character:FindFirstChildOfClass("Humanoid")
                    local allowed=true
                    if duel and duel>0 then
                        allowed=duel==other.UserId
                    elseif skipAllies then
                        local sameTeam=player.Team and player.Team==other.Team and not player.Neutral and not other.Neutral
                        allowed=not sameTeam and not isAlly(other)
                    end
                    if allowed and h and h.Health>0 then
                        local part=bounds(root,character,amount)
                        keep[root]=true
                        if part.CanQuery then count=count+1 end
                    end
                end
            end
        end
        prune(keep)
        if enabled and specific then
            status.Text=amount and (names[active].." · "..amount.." studs · "..count.." targets") or "Waiting for an enabled move"
            return
        end
        status.Text=enabled and ("Local hitboxes · "..count.." within 60 studs") or "Off · server hit checks still apply"
    end
    heading(page,"MOVE SETTINGS",4,1450,476)
    local value=label(page,"",10,1670,460,20,12,true,COLORS.white,Enum.TextXAlignment.Right)
    local title=label(page,"Horizontal padding per side",10,1670,300,20,12,true,COLORS.dim)
    local rail=new("TextButton",page,{Position=UDim2.fromOffset(6,1693),Size=UDim2.fromOffset(470,32),Text="",BackgroundTransparency=1,AutoButtonColor=false})
    local base=line(rail,8,13,454,6);round(base,3)
    local fill=line(base,0,0,1,6);round(fill,3);fill.BackgroundColor3=COLORS.accentStroke
    local knob=line(base,0,0,14,14);round(knob,7);knob.AnchorPoint=Vector2.new(.5,.5);knob.BackgroundColor3=COLORS.white
    local drag,scroll
    local function paint()
        local amount=specific and (sizes[selected] or padding) or padding
        local fraction=(amount-.5)/(maxPadding-.5)
        local open=specific and list.Visible
        npcBase=open and 1820 or specific and 1750 or 1640
        npcCard.Position=UDim2.fromOffset(0,npcBase)
        page.CanvasSize=UDim2.fromOffset(0,npcBase+202)
        picker.Visible=specific
        picker.Text=names[selected]
        useBtn.Visible=specific and not open
        title.Visible=not open;value.Visible=not open;rail.Visible=not open
        local y=specific and 1670 or 1556
        title.Position=UDim2.fromOffset(10,y)
        value.Position=UDim2.fromOffset(10,y)
        rail.Position=UDim2.fromOffset(6,y+23)
        title.Text=specific and "Move padding per side" or "All moves · padding per side"
        paintSwitch(modeBtn,specific)
        paintSwitch(useBtn,allowedMoves[selected]==true)
        value.Text=tostring(amount).." studs"
        fill.Size=UDim2.fromScale(fraction,1)
        knob.Position=UDim2.fromScale(fraction,.5)
        paintSwitch(toggle,enabled)
        paintSwitch(allies,skipAllies)
        paintSwitch(outlineBtn,showOutline)
        sync()
    end
    local function update(x)
        local t=math.clamp((x-base.AbsolutePosition.X)/math.max(1,base.AbsoluteSize.X),0,1)
        local nextValue=.5+math.round(t*(maxPadding*2-1))/2
        if specific then
            if sizes[selected]==nextValue then return end
            sizes[selected]=nextValue
        else
            if padding==nextValue then return end
            padding=nextValue
        end
        paint()
    end
    local function finish()
        if drag then drag=nil;page.ScrollingEnabled=scroll end
    end
    -- Only the local character's replicated actions select a move.
    local function stopMove()
        resetMove()
        if enabled and specific then sync() end
    end
    connect(player.CharacterRemoving,stopMove)
    connect(event.OnClientEvent,function(kind,model,mode,id,weapon)
        if not enabled or not specific or not model or model~=player.Character then return end
        local key,move
        if kind=="Action" then
            if mode=="Skill" then
                key="skill:"..tostring(id)
                move=skillData and skillData[id]
            elseif mode=="Combo" or mode=="Move" then
                if mode=="Combo" then key="M1"
                elseif id=="ChargedAlt" then key="Charged"
                else key=id end
                local ok,defs=pcall(function()
                    local typ=weapon or player:GetAttribute("WeaponType")
                    local item=player:GetAttribute("WeaponId")
                    if mode=="Combo" then return cfg.comboFor(typ,item,cfg.hasteOf(player),cfg.shieldOf(player)) end
                    return cfg.movesFor(typ,item,false,cfg.shieldOf(player))
                end)
                if ok and defs then move=defs[id] end
            end
        elseif kind=="SkillMotion" or kind=="SkillChain" or kind=="SkillFinish" then
            key="skill:"..tostring(mode)
            move=skillData and skillData[mode]
            local follow=move and move.followUp
            if follow and kind=="SkillChain" then
                local chain=follow.chain or follow.volley
                move=chain and chain.steps and chain.steps[id] or move
            elseif follow and kind=="SkillFinish" then move=follow.finish or move end
        elseif kind=="Feint" or kind=="Cancel" or kind=="Stagger" or kind=="Break" or kind=="Shatter" then
            stopMove();return
        else return end
        if not key or not allowedMoves[key] then stopMove();return end
        move=move or {}
        local duration=tonumber(move.motion) or .55
        for _,hit in ipairs(move.hits or {}) do duration=math.max(duration,tonumber(hit.at) or 0) end
        active=key
        expires=os.clock()+math.clamp((tonumber(move.windup) or .2)+duration+.1,.2,10)
        sync()
    end)
    for index,key in ipairs(keys) do
        local row=smallButton(list,names[key],5,4+(index-1)*38,462,34)
        rows[key]=row
        connect(row.Activated,function()
            selected=key;list.Visible=false;paint()
        end)
    end
    connect(modeBtn.Activated,function()
        finish();specific=not specific;list.Visible=false;resetMove();paint()
    end)
    connect(picker.Activated,function()
        finish();list.Visible=not list.Visible
        if list.Visible then
            for key,row in pairs(rows) do
                row.Text=names[key]..(allowedMoves[key] and ("   ·   "..sizes[key].." studs") or "   ·   Off")
                row.BackgroundColor3=key==selected and COLORS.active or COLORS.surface
            end
        end
        paint()
    end)
    connect(useBtn.Activated,function()
        sizes[selected]=sizes[selected] or padding
        allowedMoves[selected]=not allowedMoves[selected]
        if active==selected then resetMove() end
        paint()
    end)
    connect(rail.InputBegan,function(i)
        if not drag and (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then
            drag=i;scroll=page.ScrollingEnabled;page.ScrollingEnabled=false;update(i.Position.X)
        end
    end)
    connect(UIS.InputChanged,function(i)
        if drag and (i==drag or (drag.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then update(i.Position.X) end
    end)
    connect(UIS.InputEnded,function(i) if drag==i then finish() end end)
    connect(UIS.WindowFocusReleased,finish)
    connect(outlineBtn.Activated,function()
        showOutline=not showOutline
        paintSwitch(outlineBtn,showOutline)
        for _,part in pairs(changed) do
            local outline=part:FindFirstChild("LocalOutline")
            if outline then outline.Visible=showOutline end
        end
    end)
    connect(allies.Activated,function() skipAllies=not skipAllies;paint() end)
    connect(toggle.Activated,function() enabled=not enabled;resetMove();paint() end)
    connect(Run.Heartbeat,function(dt)
        if not enabled or unloaded then return end
        if specific then
            if not active then return end
            if os.clock()>=expires then stopMove();return end
        end
        elapsed=elapsed+dt
        if elapsed>=.1 then elapsed=0;sync() end
    end)
    -- Store the preferences separately from the transient move and character parts.
    function sprintState.expansionSnapshot()
        return {enabled=enabled,padding=padding,skipAllies=skipAllies,showOutline=showOutline,
            specific=specific,selected=selected,sizes=table.clone(sizes),allowed=table.clone(allowedMoves)}
    end
    function sprintState.expansionLoad(saved)
        saved=type(saved)=="table" and saved or {}
        local function size(n,default)
            if type(n)~="number" or n~=n then return default end
            return math.round(math.clamp(n,.5,maxPadding)*2)/2
        end
        finish();list.Visible=false;resetMove();prune({});elapsed=0
        padding=size(saved.padding,2)
        specific=saved.specific==true
        selected=names[saved.selected] and saved.selected or "M1"
        skipAllies=saved.skipAllies~=false
        showOutline=saved.showOutline~=false
        table.clear(sizes);table.clear(allowedMoves)
        for _,key in ipairs(keys) do
            local n=type(saved.sizes)=="table" and saved.sizes[key]
            if type(saved.allowed)=="table" and saved.allowed[key]==true then
                allowedMoves[key]=true
                sizes[key]=size(n,padding)
            elseif type(n)=="number" then
                sizes[key]=size(n,padding)
            end
        end
        enabled=saved.enabled==true
        paint()
    end
    sprintState.clearExpansion=function()
        enabled=false;prune({});finish()
    end
    paint()
end)()
local function capacity()
    -- Match the Patch 3.2 character sheet: trained Parry + gear (including
    -- shields), then the trait modifier. Never assume the legacy 1/2 rule.
    local base=player:GetAttribute("Parry")
    local gear=player:GetAttribute("GearParry")
    if type(base)~="number" or base~=base or base<0 or base==math.huge then return 0 end
    if gear==nil then gear=0 end
    if type(gear)~="number" or gear~=gear or math.abs(gear)==math.huge then return 0 end
    if not parryProgression or type(parryProgression.parryOf)~="function" then return 0 end
    local ok,total=pcall(parryProgression.parryOf,base,gear,player:GetAttribute("Trait"))
    if not ok or type(total)~="number" or total~=total or total<0 or total==math.huge then return 0 end
    return math.floor(total)
end
local function attackOf(handle,id)
    if typeof(handle)~="Instance" then return nil end
    local model=mobState.resolve(handle)
    local replicated=mobState.handleOf(handle)
    local mobId=handle:GetAttribute("MobId") or (replicated and replicated:GetAttribute("MobId")) or (model and model:GetAttribute("MobId"))
    local mob=data[mobId]
    if not mob then return nil end
    if type(id)~="string" then return nil,mob end
    local boss=mob.boss
    local phase=boss and boss.finalPhase and boss.finalPhase.attacks or mob.phase and mob.phase.attacks
    local flood=boss and boss.flood and boss.flood.attacks
    local function find(list)
        for key,a in pairs(list or {}) do if type(a)=="table" and (a.id==id or (a.id==nil and key==id)) then return a end end
    end
    if handle:GetAttribute("FinalPhase")==true or (replicated and replicated:GetAttribute("FinalPhase")==true) or (model and model:GetAttribute("FinalPhase")==true) then return find(phase) or find(mob.attacks) or find(flood),mob end
    return find(mob.attacks) or find(phase) or find(flood),mob
end
-- This only relaxes the hub's optional solo-capacity filter. It does not
-- change stats, cooldowns, native inputs, or the server's team calculation.
function feintState.deathblowEligible(need,isBoss,attack)
    -- Sword Lunge supports combined Parry. A native tap may contribute even
    -- when our personal capacity is below 210. Do not modify native stats,
    -- server eligibility or the optional team policy for other deathblows.
    local lunge=isBoss==true and attack and attack.id=="SwordLunge" and attack.kind=="lunge" and attack.lunge~=nil
    return not need or need<=capacity() or (isBoss==true and feintState.teamDeathblows) or lunge==true
end
function feintState.isBoss(handle,mob)
    if mob and mob.boss~=nil then return true end
    if typeof(handle)~="Instance" then return false end
    if handle:GetAttribute("Boss")==true then return true end
    local model=mobState.resolve(handle)
    return model~=nil and model:GetAttribute("Boss")==true
end
function sprintState.isNato(mob,handle)
    if game.PlaceId~=79696697291467 then return false end
    local function matches(v)
        local n=string.lower(tostring(v or "")):gsub("[^%w]","")
        return n=="nato" or n=="natothecoloneltaurus" or n=="natocoloneltaurus" or n=="tauruscolonel" or n=="coloneltaurus"
    end
    return (mob and (matches(mob.id) or matches(mob.name))) or (handle and matches(handle:GetAttribute("MobId"))) or false
end
function sprintState.yellowTell(value)
    if typeof(value)=="Color3" then return value.R>.65 and value.G>.5 and value.B<.5 and math.abs(value.R-value.G)<.4 end
    if type(value)~="string" then return false end
    local n=string.lower(value)
    return n=="yellow" or n=="unblockable" or n=="parryable"
end
local function classification(a,tell,area,isBoss)
    if not a then return nil end
    if a.feint or a.id=="BlightBrand" then return nil end
    local need=tonumber(a.deathblow)
    if need and need>0 then
        if not feintState.deathblowEligible(need,isBoss,a) then return "manual",need end
        if a.parryable==false or a.unparryable==true or a.noAutoParry then return "manual",need end
        return "parry",need
    end
    if a.deathblow or tell=="deathblow" then return "manual" end
    -- An unblockable guard warning is not a prohibition on parrying.
    if a.parryable==false or a.unparryable==true then return "dodge" end
    if a.noAutoParry and a.id~="SwordTempest" then return nil end
    if a.id=="SwordTempest" and area then return "parry" end
    -- Do not guess projectile or complex multi-hit impact timing from a generic windup.
    if a.kind=="melee" or a.kind=="charge" or area then return "parry" end
    return nil
end
-- Predict only shapes supported by the exported client data. The server's
-- actual collision volume, facing at impact, and terrain rules can differ.
-- One geometry function drives both visualization and the defensive gate.
local function positive(n)
    return type(n)=="number" and n>0 and n<math.huge and n or nil
end
-- Raw replicated pose avoids the 160 ms presentation interpolation in MobState.
local function rawPose(handle)
    local h=handle:IsA("CFrameValue") and handle or mobState.handleOf(handle)
    if h and h:IsA("CFrameValue") then return h.Value end
    if handle:IsA("Model") and Players:GetPlayerFromCharacter(handle) then
        local root=handle:FindFirstChild("HumanoidRootPart")
        if root then return root.CFrame end
    end
    return mobState.cframeOf(handle)
end
local function flatPose(cf)
    if typeof(cf)~="CFrame" then return nil end
    local look=Vector3.new(cf.LookVector.X,0,cf.LookVector.Z)
    if look.Magnitude<.001 then return nil end
    return CFrame.lookAt(cf.Position,cf.Position+look.Unit)
end
local function bodyHalf(e)
    local h=e.handle:IsA("CFrameValue") and e.handle or mobState.handleOf(e.handle)
    local size=h and h:GetAttribute("Size")
    return typeof(size)=="Vector3" and math.clamp(size.Z/2,.5,8) or 1.5
end
-- Boss roots can be many studs above the floor (Illfang hipHeight = 12.6).
-- Match the game's own scaled root-height convention; place ground strikes
-- above the feet, not in the air at the boss's torso. Preserve regular mobs.
local function bossStrikePose(e, pose, height)
    if not pose then return pose end
    local mob=e.bossData or e.mobData
    if not mob then return pose end
    local hip=tonumber(mob.hipHeight)
    -- Tall ordinary mobs also have elevated roots; their melee attacks hit the floor.
    if not e.bossData and (not hip or hip<3.5) then return pose end
    if not hip or hip<=0 then return pose end
    local model=mobState.resolve(e.handle)
    local part=model and (model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart)
    if part and part:IsA("BasePart") then
        -- Retain the measured offset if the drawn model disappears during a warning.
        e.bossRootHeight=hip+part.Size.Y*.5
    end
    local rootHeight=e.bossRootHeight
    if not rootHeight and e.bossData and (e.bossData.id=="TheIndolentTreent" or e.tempestSequence) then
        local h=mobState.handleOf(e.handle) or e.handle
        local size=h:GetAttribute("Size")
        if typeof(size)=="Vector3" and size.Y>0 then rootHeight=hip+math.clamp(size.Y*.5,.5,12) end
    end
    if not rootHeight and (not e.bossData or e.encounter) then rootHeight=hip+1 end
    if not rootHeight then return nil end
    return pose*CFrame.new(0,height*.5-rootHeight,0)
end
-- The same curved path the native ThrownRing visual uses, sampled separately
-- for each outbound/return leg. No defense from generic windup alone.
function sprintState.ringPosition(e,when)
    local r=e.ringProjectile
    if not r or not sprintState.throwPath or type(sprintState.throwPath.at)~="function" then return nil end
    return sprintState.throwPath.at(r.origin,r.destination,r.side,r.bend,math.clamp((when-r.start)/r.travel,0,2))
end
function sprintState.ringContact(e,root,now)
    local r=e.ringProjectile
    if not r then return nil end
    local from=math.max(r.start+r.leg*r.travel,now-.025)
    local finish=r.start+(r.leg+1)*r.travel
    if from>finish then return nil end
    local pad=math.clamp(math.max(root.Size.X,root.Size.Z)*.5,.45,1.5)
    local steps=math.max(1,math.ceil((finish-from)/.01))
    for i=0,steps do
        local at=from+(finish-from)*i/steps
        local pos=sprintState.ringPosition(e,at)
        if pos then
            local d=root.Position-pos
            if d.X*d.X+d.Z*d.Z<=(r.radius+pad)^2 and math.abs(d.Y)<=r.top*.5+root.Size.Y*.5+0.5 then
                return at
            end
        end
    end
    return nil
end
-- Illfang's tail sweep strikes toward positive local Z (behind its root).
-- Restrict this correction to the named boss and tail attack, not all boss melee.
function sprintState.rearStrike(e)
    local mob=e.bossData or e.mobData
    if not mob then return false end
    local function normalized(value) return (string.lower(tostring(value or "")):gsub("[^%w]","")) end
    local bossId=normalized(mob.id)
    if (bossId=="rednose" or (bossId=="neriustheeviltreant" and e.name=="SwordTurnCut")) and e.attack and e.attack.behind then return true end
    local bossName=normalized(mob.name)
    if not string.find(bossId,"illfang",1,true) and not string.find(bossName,"illfang",1,true) then return false end
    local id=normalized(e.name or (e.attack and e.attack.id))
    local name=normalized(e.attack and e.attack.name)
    return id=="tailsweep" or id=="tailwhip" or name=="tailsweep" or name=="tailwhip"
end
-- Boss-specific leap fallback. The exported event does not establish exact server collision.
function sprintState.isHelm(mob,a)
    return mob and mob.id=="IllfangTheKoboldLord" and a and a.id=="HelmSplitter" and a.kind=="ricochet"
end
function sprintState.illfangWallLeap(mob,a,id)
    if sprintState.isHelm(mob,a) then return true end
    if not mob or type(a)~="table" then return false end
    local boss=string.lower(tostring(mob.id or "").." "..tostring(mob.name or ""))
    if not string.find(boss,"illfang",1,true) then return false end
    local label=string.lower(tostring(id or a.id or "").." "..tostring(a.name or ""))
    local kind=string.lower(tostring(a.kind or ""))
    return (string.find(label,"wall",1,true) and (string.find(label,"jump",1,true) or string.find(label,"leap",1,true) or string.find(label,"pounce",1,true) or string.find(label,"dive",1,true) or string.find(label,"dash",1,true)))
        or kind=="leap" or kind=="pounce" or kind=="jump"
        or string.find(label,"pounce",1,true)~=nil
        or string.find(label,"leap",1,true)~=nil
        or string.find(label,"jump",1,true)~=nil
end
function sprintState.leapVolume(e)
    local pose=flatPose(rawPose(e.handle))
    if not pose then return nil end
    local height=e.leapHeight
    local cf=bossStrikePose(e,pose,height)
    if not cf then
        cf=pose*CFrame.new(0,height*.5-(tonumber(e.mobData and e.mobData.hipHeight) or 0)-1,0)
    end
    return cf,Vector3.new(e.leapRadius*2,height,e.leapRadius*2)
end
function sprintState.leapContact(e,root,now)
    if e.helm then
        -- The red marker follows a player. Only the landing can hit.
        if now<e.impact-(e.attack.diveTime or .5) or now>e.impact+.035 then return nil end
        local target=e.marked
        local character=target and target.Character
        local part=target==player and root or (character and character:FindFirstChild("HumanoidRootPart"))
        if part then
            local d=root.Position-part.Position
            if d.X*d.X+d.Z*d.Z<=(e.leapRadius+1)^2 and math.abs(d.Y)<=e.leapHeight then return e.impact end
            return nil
        end
        -- No replicated target. Fall through to measured approach during the dive.
    end
    local cf,size=sprintState.leapVolume(e)
    if not cf then return nil end
    local p=cf.Position
    local sample=e.leapSample
    if not sample then
        e.leapSample={at=now,pos=p,velocity=Vector3.zero}
        return nil
    end
    local dt=now-sample.at
    if dt>=.012 then
        local velocity=(p-sample.pos)/dt
        if dt>.3 or velocity.Magnitude>500 then velocity=Vector3.zero end
        sample.velocity=velocity;sample.pos=p;sample.at=now
    end
    -- Do not react to the wall perch or climb. Require an actual incoming leap.
    if now<e.impact-.45 then return nil end
    local v=sample.velocity
    local delta=root.Position-p
    local flat=Vector3.new(delta.X,0,delta.Z)
    local horizontal=Vector3.new(v.X,0,v.Z)
    local incoming=horizontal.Magnitude>9 and (flat.Magnitude<.2 or horizontal:Dot(flat)>0)
    local falling=v.Y< -7
    if incoming or falling then e.leapMovingAt=now end
    if not e.leapMovingAt or now-e.leapMovingAt>.18 then return nil end
    local pad=math.clamp(math.max(root.Size.X,root.Size.Z)*.5,.45,1.5)
    for i=0,25 do
        local t=i*.01
        local d=root.Position-(p+v*t)
        if d.X*d.X+d.Z*d.Z<=(size.X*.5+pad+.75)^2 and math.abs(d.Y)<=size.Y*.5+root.Size.Y*.5+1 then
            return now+t
        end
    end
    return nil
end
local function geometry(e, useRaw)
    if e.pattern then return nil end
    if (e.phaseTwo and not e.neriusLunge) or e.growth or e.ensnare or e.pulseRing or e.lifeRing then return nil end -- native FX already show these
    if e.trampleEstimate then
        local pose=flatPose(rawPose(e.handle))
        if not pose then return nil end
        local base=bossStrikePose(e,pose,12)
        if not base then return nil end
        return "cylinder",base*CFrame.new(e.follow),Vector3.new(2*e.radius,12,2*e.radius)
    end
    if e.natoRadial then
        local pose=flatPose(rawPose(e.handle))
        if not pose then return nil end
        local height=e.natoHeight
        local cf=bossStrikePose(e,pose,height)
        if not cf then cf=pose*CFrame.new(0,height*.5-(tonumber(e.mobData and e.mobData.hipHeight) or 0)-1,0) end
        return "cylinder",cf,Vector3.new(e.natoRadius*2,height,e.natoRadius*2)
    end
    if e.illfangLeap then
        local cf,size=sprintState.leapVolume(e)
        if cf then return "cylinder",cf,size end
        return nil
    end
    if e.handle and (not e.handle.Parent or e.handle:GetAttribute("Dead")==true) then return nil end
    if e.ringProjectile then
        local r=e.ringProjectile
        local now=os.clock()
        if now<r.start+r.leg*r.travel or now>r.start+(r.leg+1)*r.travel then return nil end
        local pos=sprintState.ringPosition(e,now)
        if not pos then return nil end
        return "cylinder",CFrame.new(pos),Vector3.new(r.radius*2,r.top,r.radius*2)
    end
    if e.skewer or e.tempestRadial then
        local raw=rawPose(e.handle)
        local pose=(e.tempestFinale or e.tempestLowSpin) and raw and CFrame.new(raw.Position) or flatPose(raw)
        if not pose then return nil end
        local height=e.tempestHeight or e.attack.top or 14
        local base=bossStrikePose(e,pose,height)
        if not base and (e.tempestFinale or e.tempestLowSpin) then base=pose*CFrame.new(0,height*.5-(tonumber(e.bossData.hipHeight) or 9)-1,0) end
        if not base then return nil end
        if e.tempestLowSpin then
            -- The first spin has a 7-stud hop; its .35s strike occurs in mid-hop.
            -- Keep the lower part of the moving AoE at the takeoff floor.
            local bottom=base.Position.Y-height*.5
            local drop=math.clamp(e.lowSpinGround and bottom-e.lowSpinGround or e.tempestHop,0,e.tempestHop+1)
            base=base*CFrame.new(0,-drop*.5,0);height=height+drop
        end
        return "cylinder",base,Vector3.new(e.radius*2,height,e.radius*2)
    end
    if e.special then
        local pose=flatPose(rawPose(e.handle))
        if not pose then return nil end
        local a=e.attack
        if e.special=="roll" then
            local r=a.roll
            local base=bossStrikePose(e,pose,r.top)
            if not base then return nil end
            return "box",base*CFrame.new((r.from+r.to)/2,0,0),Vector3.new(r.to-r.from,r.top,r.depth)
        end
        local r=e.special=="whirl" and a.whirl or a.snore
        local base=bossStrikePose(e,pose,r.top)
        if not base then return nil end
        local radius=e.radius or r.radius
        return "cylinder",base,Vector3.new(radius*2,r.top,radius*2)
    end
    if e.center then
        local center=e.center
        if e.handle and e.follow then
            local pose=useRaw and rawPose(e.handle) or mobState.cframeOf(e.handle)
            if typeof(pose)=="CFrame" then
                local p=pose*e.follow
                center=Vector3.new(p.X,center.Y,p.Z)
            end
        end
        local r=positive(e.radius)
        if not r then return nil end
        if e.sphere then return "sphere",CFrame.new(center),Vector3.new(r*2,r*2,r*2) end
        return "cylinder",CFrame.new(center),Vector3.new(r*2,positive(cfg.HitboxHeight) or 7,r*2)
    end
    if e.neriusLunge then
        local v=e.neriusLunge
        local length=v.length+v.front+v.back
        return "box",v.pose*CFrame.new(0,0,-(length/2-v.back)),Vector3.new(v.width,v.top,length)
    end
    local a=e.attack
    if not e.handle or not a or a.anyFacing then return nil end
    local cf=flatPose(useRaw and rawPose(e.handle) or mobState.cframeOf(e.handle))
    if not cf then return nil end
    local width=positive(a.width)
    local height=positive(a.top) or positive(cfg.HitboxHeight) or 7
    if not width then return nil end
    if e.charge then
        local speed,duration=positive(a.speed),positive(e.duration)
        if not speed or not duration then return nil end
        local origin=bossStrikePose(e,e.chargeOrigin or cf,height)
        if not origin then return nil end
        local length=speed*duration
        local half=bodyHalf(e)
        return "box",origin*CFrame.new(0,0,-length/2),Vector3.new(width,height,length+2*half)
    end
    local reach=positive(a.range)
    if a.kind~="melee" or not reach then return nil end
    cf=bossStrikePose(e,cf,height)
    if not cf then return nil end
    -- Some boss strikes (e.g. AxeChop) are offset to the left.
    local left=e.bossData and (tonumber(a.left) or 0) or 0
    local direction=sprintState.rearStrike(e) and 1 or -1
    return "box",cf*CFrame.new(-left,0,direction*reach/2),Vector3.new(width,height,reach)
end
-- Include the player's root volume rather than only its center. For melee,
-- do not count a character whose center is behind the attacking monster.
local function inside(shape,cf,size,root,pos)
    local q=cf:PointToObjectSpace(pos or root.Position)
    local half=size/2
    local r=math.clamp(math.max(root.Size.X,root.Size.Z)*.5,.45,1.5)
    local y=math.clamp(root.Size.Y*.5,.5,2)
    if shape=="sphere" then return q.Magnitude<=half.X+r end
    if shape=="cylinder" then
        return q.X*q.X+q.Z*q.Z<=(half.X+r)^2 and math.abs(q.Y)<=half.Y+y
    end
    return math.abs(q.X)<=half.X+r and math.abs(q.Y)<=half.Y+y and math.abs(q.Z)<=half.Z+r
end
-- Lobbed AoE attacks use the launch direction for Auto Fight facing.
-- The client FX schedules the lob in the final min(lob.flight, duration)
-- seconds of the AoE warning. Keep the impact deadline from that warning.
-- Recover an anonymous floor warning only when a single ordinary attack fits.
-- A previous melee tell is not evidence that the circle is part of that melee.
function sprintState.areaMatch(mob,radius)
    if not mob or mob.boss or mob.phase or not positive(radius) then return end
    local match
    for _,a in pairs(mob.attacks or {}) do
        if type(a)=="table" and positive(a.radius) and math.abs(radius-a.radius)<.1 then
            if match or a.kind~="aoe" or not a.id or a.feint or a.deathblow or a.noAutoParry then return end
            match=a
        end
    end
    return match
end
function sprintState.liveLanding(e,now)
    return e.lobFlight and e.center and not e.cancelled and not e.responded
        and e.launchAt<=now and now<=e.impact+.035
end
function sprintState.npcFeedback(e,now)
    -- Poison and gas ticks share the attacker's handle. They cannot confirm
    -- an unattempted future strike, even when its windup is shorter than .7s.
    if e.other or e.bossData or e.encounter or e.natoAttack or not e.mobData then return true end
    if not (e.center or e.meleeTrack) or (e.swingCount or 1)>1 then return true end
    return now>=e.impact-.025 and now<=e.impact+.30
end
function sprintState.markLob(e)
    local flight=e.attack and e.attack.lob and positive(e.attack.lob.flight)
    if not (e.center and flight) then return end
    e.lobFlight=math.min(flight,e.warningDuration or flight)
    e.launchAt=e.impact-e.lobFlight
end
function sprintState.leo.inside(e,root)
    if e.predicted and e.leoDrop and e.sampleAt and os.clock()-e.sampleAt>.145 then return false end
    local t=math.clamp(e.impact-os.clock(),0,e.leoDrop and .45 or .25)
    local p=root.Position-e.center
    local v=root.AssemblyLinearVelocity
    local x,z=p.X+v.X*t,p.Z+v.Z*t
    return math.abs(p.Y+v.Y*t)<=9 and x*x+z*z<=(e.radius+.75)^2
end
function sprintState.parrySource(e)
    if not e then return nil end
    if e.neriusLunge then return e.neriusLunge.pose.Position end
    if e.lobFlight and e.lobOrigin then return e.lobOrigin end
    local pose=e.handle and e.handle.Parent and rawPose(e.handle)
    return pose and pose.Position or nil
end
-- Directional parry checks the character's horizontal facing, not camera aim.
-- Ordinary radial AoE circles remain exempt; lobbed AoE is directional in Auto Fight.
local function facingForParry(e,root)
    if e.special=="whirl" and os.clock()<=e.impact+.04 then return true end
    if e.pattern and (e.pattern.radius or e.pattern.ring) then return true end
    -- PvP still checks the attacker's hitbox in mix.range.
    if e.other then return true end
    local fighting=sprintState.fightActive and sprintState.fightActive()
    if e.natoRadial or e.tempestRadial or (e.center and not (fighting and e.lobFlight)) then return true end
    if not e.handle or not e.handle.Parent then return false end
    local pose=rawPose(e.handle)
    if not pose then return false end
    local point=((fighting or e.neriusLunge) and sprintState.parrySource(e)) or pose.Position
    local delta=point-root.Position
    local forward=root.CFrame.LookVector
    local to=Vector3.new(delta.X,0,delta.Z)
    local look=Vector3.new(forward.X,0,forward.Z)
    if to.Magnitude<.15 then
        -- An overlapping center is ambiguous: use the opposite of attack direction.
        local v=pose.LookVector;to=Vector3.new(-v.X,0,-v.Z)
    end
    if to.Magnitude<.001 or look.Magnitude<.001 then return false end
    return look.Unit:Dot(to.Unit)>=math.cos(math.rad(75))
end
-- Phase two has three different clocks: traveling arcs, an expanding sword
-- swing followed by a fixed band, and a moving blade along a short dash.
function sprintState.phaseContact(e,root,now)
    local p=e.phaseTwo
    local cf=p.pose
    if p.estimate and p.kind=="dash" then
        -- The boss turns throughout its windup. Follow that aim until just
        -- before launch, but do not slide the start forward with the boss
        -- after it begins dashing. The server packet replaces this estimate.
        if not p.frozen and now<e.impact-.035 then
            local sample=flatPose(rawPose(e.handle))
            if sample then
                if cf and now>e.impact-.22 and (sample.Position-cf.Position).Magnitude>12 then
                    p.frozen=true
                else p.pose=sample;cf=sample end
            end
        else p.frozen=true end
    elseif p.estimate and p.kind~="wave" and not p.fixed then cf=flatPose(rawPose(e.handle)) or cf end
    if not cf then return nil end
    local delay=e.impact-now
    local v=root.AssemblyLinearVelocity
    v=Vector3.new(v.X,0,v.Z)
    if v.Magnitude>90 then v=Vector3.zero end
    local function offset(dt)
        return cf:PointToObjectSpace(root.Position+v*math.clamp(dt,0,.35))
    end
    if e.neriusLunge then
        local l=e.neriusLunge
        local r=math.clamp(root.Size.X*.5,.5,1.5)
        local dt=delay
        for i=1,3 do
            local q=offset(dt)
            dt=delay+math.clamp((-q.Z-l.front-r)/l.length,0,1)*e.duration
        end
        local q=offset(dt)
        local depth=-q.Z
        if math.abs(q.X)>l.width*.5+r or math.abs(q.Y)>l.top+root.Size.Y or depth< -l.back-r or depth>l.length+l.reach+r then return nil end
        local exit=delay+math.clamp((depth+l.back+r)/l.length,0,1)*e.duration
        if exit<-.015 then return nil end
        -- Keep a late dash notification actionable while the blade overlaps.
        return now+math.max(0,dt)
    end
    local dt=delay
    if p.kind=="wave" then
        for i=1,3 do
            local q=offset(dt)
            local dist=math.sqrt(q.X*q.X+q.Z*q.Z)
            dt=delay+math.max(0,dist-p.from-p.margin)/p.speed
        end
    end
    local q=offset(dt)
    local dist=math.sqrt(q.X*q.X+q.Z*q.Z)
    if math.abs(q.Y)>p.top or dt<-.04 then return nil end
    if p.kind=="wave" then
        if dist>p.reach+p.margin or dist+p.margin<p.from then return nil end
        if -q.Z<dist*p.cos-p.margin then return nil end
    elseif p.kind=="band" then
        if math.abs(dist-p.radius)>p.band+1 then return nil end
    elseif dist>p.radius+1 then return nil end
    return now+math.max(0,dt)
end
sprintState.neriusSprouts={}
function sprintState.sproutProjection(e,root)
    local mob=e.bossData or e.mobData
    if not mob or mob.id~="NeriusTheEvilTreant" or e.sphere then return nil end
    if e.handle and e.handle:GetAttribute("FinalPhase")==true then return nil end
    local now=workspace:GetServerTimeNow()
    local best,err
    for _,p in ipairs(sprintState.neriusSprouts) do
        if now>=p.starts and now<=p.ends then
            local delta=root.Position-p.center
            local dist=math.sqrt(delta.X*delta.X+delta.Z*delta.Z)
            local rise=p.height*math.clamp((now-p.starts)/p.rise,0,1)
            local topErr=math.abs(delta.Y-rise-3)
            -- A raised platform supports the player only within its footprint
            -- and near its actual top, not merely anywhere above the arena.
            if dist<=p.radius+1.5 and delta.Y>=rise-1 and delta.Y<=rise+7 and rise>2 and (not err or topErr<err) then
                best=rise;err=topErr
            end
        end
    end
    return best and root.Position-Vector3.new(0,best,0) or nil
end
-- Track changes in the replicated heading, independently of the delayed visual rig.
-- Positive yaw rotates local forward (-Z) towards -X.
function sprintState.sampleMeleeTurn(e,now)
    local track=e.meleeTrack
    if not track or track.frame==now then return end
    track.frame=now
    local pose=flatPose(rawPose(e.handle))
    if not pose then track.look=nil;track.rate=nil;return end
    local look=pose.LookVector
    if track.look then
        local prev=track.look
        local angle=math.atan2(prev.Z*look.X-prev.X*look.Z,prev:Dot(look))
        local dt=now-track.sample
        if math.abs(angle)<.001 then
            if dt>.12 then track.rate=nil;track.sample=now end
            return
        end
        track.rate=nil
        if dt>=.004 and dt<=.16 and math.abs(angle)<math.rad(115) then
            track.rate=math.clamp(angle/dt,-12,12)
        end
    end
    track.sample=now;track.look=look
end
function sprintState.turnPose(e,origin,root,now)
    local t=e.meleeTrack
    local left=e.impact-now
    if not t or not t.rate or now-t.sample>.09 or left<0 or left>.22 then return end
    local q=origin:PointToObjectSpace(root.Position)
    local angle=math.atan2(-q.X,-q.Z)
    if t.rate*angle<=0 or math.abs(angle)>math.rad(115) then return end
    local arc=math.min(math.abs(angle),math.abs(t.rate)*math.min(.10,left),math.rad(45))
    if arc<.01 then return end
    return origin*CFrame.Angles(0,t.rate>0 and arc or -arc,0)
end
local function threatened(e,root,action)
    if e.special=="whirl" and e.contact then return not e.cancelled and e.contact(e,root,os.clock())~=nil end
    if e.pattern then return e.inPath==true and not e.cancelled end
    if e.other then return sprintState.mix.range(e,root) end
    if e.leoDrop then return sprintState.leo.inside(e,root) end
    if e.phaseTwo then return sprintState.phaseContact(e,root,os.clock())~=nil end
    if e.illfangLeap then return sprintState.leapContact(e,root,os.clock())~=nil end
    if e.growth then return not e.cancelled and e.reachable and e.character==player.Character end
    if e.ensnare then
        -- The native vine follows its assigned character for the full travel.
        return not e.cancelled and e.character==player.Character and os.clock()<=e.impact+.035
    end
    if e.lifeRing then return not e.cancelled and e.lifeRing.approaching end
    if e.pulseRing then
        local r=e.pulseRing
        if e.cancelled or not r.approaching then return false end
        local delta=root.Position-r.center
        local distance=Vector3.new(delta.X,0,delta.Z).Magnitude
        local serverNow=workspace:GetServerTimeNow()
        local rad=(serverNow-r.starts)*r.speed
        return distance<=r.reach+r.band and math.abs(delta.Y)<12
            and rad<=distance+r.band/2+1 and e.impact>=os.clock()-.04
    end
    if e.ringProjectile then return sprintState.ringContact(e,root,os.clock())~=nil end
    local shape,cf,size=geometry(e,true)
    if not shape then return false end
    local projected=sprintState.sproutProjection(e,root)
    if e.natoRadial or e.skewer or e.tempestRadial then return inside(shape,cf,size,root) or (projected~=nil and inside(shape,cf,size,root,projected)) end
    if e.special then
        if e.contact then return e.contact(e,root,os.clock())~=nil end
        -- Snore is a ground-centered radial blast, not a frontal swing.
        return inside(shape,cf,size,root)
    end
    if not e.center and not e.charge then
        local origin=flatPose(rawPose(e.handle))
        if not origin then return false end
        -- The visible box is an estimate. Give forward melee strikes a small
        -- detection-only cushion for movement/replication and root-size error.
        -- Gate toward the actual strike direction; Illfang's tail sweep is rear-facing.
        local rear=sprintState.rearStrike(e)
        if e.meleeTrack and not rear and action=="parry" then
            local turned=sprintState.turnPose(e,origin,root,os.clock())
            if turned then
                cf=turned*origin:ToObjectSpace(cf)
                origin=turned
            end
        end
        local q=origin:PointToObjectSpace(root.Position)
        local along=rear and q.Z or -q.Z
        local indolentSwat=e.bossData and e.bossData.id=="TheIndolentTreent" and e.name=="Swat"
        local fighting=sprintState.fightActive and sprintState.fightActive()
        local rearMargin=fighting and 2.5 or (indolentSwat and .75 or 0)
        if along<-(rear and .75 or rearMargin) then
            if fighting and not e.bossData and math.abs(q.Y)<6 and Vector3.new(q.X,0,q.Z).Magnitude<=4.5 then return true end
            return false
        end
        -- Use the same grounded/offset strike volume as the preview for
        -- horizontal and vertical clearance; keep the forward-only gate.
        local volumeQ=cf:PointToObjectSpace(root.Position)
        local r=math.clamp(math.max(root.Size.X,root.Size.Z)*.5,.45,1.5)
        local y=math.clamp(root.Size.Y*.5,.5,2)
        -- Extra edge tolerance for parrying melee only; keep dodge and display thresholds unchanged.
        local forwardBuffer=action=="parry" and 4.5 or 2.5
        local sideBuffer=action=="parry" and 2.5 or 1.5
        if fighting and not e.bossData then forwardBuffer=forwardBuffer+1;sideBuffer=sideBuffer+1 end
        local heightBuffer=indolentSwat and 2.5 or 1.0
        return along<=size.Z+r+forwardBuffer
            and math.abs(volumeQ.X)<=size.X*.5+r+sideBuffer
            and math.min(math.abs(volumeQ.Y),projected and math.abs(cf:PointToObjectSpace(projected).Y) or math.huge)<=size.Y*.5+y+heightBuffer
    end
    if e.center and not e.sphere then
        if e.groundY then
            -- Match the ground-projected circle rather than the elevated event origin.
            local delta=root.Position-Vector3.new(cf.Position.X,e.groundY,cf.Position.Z)
            local r=math.clamp(math.max(root.Size.X,root.Size.Z)*.5,.45,1.5)
            local top=math.max(8,root.Size.Y*.5+6)
            local projectedY=projected and projected.Y-e.groundY
            return delta.X*delta.X+delta.Z*delta.Z<=(size.X*.5+r+.75)^2
                and ((delta.Y>=-3 and delta.Y<=top) or (projectedY~=nil and projectedY>=-3 and projectedY<=top))
        end
        -- Circular floor telegraphs are planar. Allow modest vertical tolerance
        -- for root height above the floor but don't defend across floors.
        local q=cf:PointToObjectSpace(root.Position)
        local r=math.clamp(math.max(root.Size.X,root.Size.Z)*.5,.45,1.5)
        return q.X*q.X+q.Z*q.Z<=(size.X*.5+r+.5)^2 and math.min(math.abs(q.Y),projected and math.abs(cf:PointToObjectSpace(projected).Y) or math.huge)<=size.Y*.5+root.Size.Y*.5+2
    end
    return inside(shape,cf,size,root)
end
-- Charge timing is based on estimated first contact along the dash, not
-- simply the windup end. Refresh against the player's current position.
local function chargeContact(e,root,now)
    if e.phaseTwo then return sprintState.phaseContact(e,root,now) end
    if e.illfangLeap then return sprintState.leapContact(e,root,now) end
    if e.ringProjectile then return sprintState.ringContact(e,root,now) end
    if e.special and e.contact then return e.contact(e,root,now) end
    if not threatened(e,root) then return nil end
    local origin=e.chargeOrigin or flatPose(rawPose(e.handle))
    if not origin then return nil end
    local speed=positive(e.attack.speed)
    if not speed then return nil end
    local q=origin:PointToObjectSpace(root.Position)
    local half=bodyHalf(e)+math.clamp(root.Size.Z/2,.5,1.5)
    local forward=-q.Z
    if forward< -half or forward>speed*e.duration+half then return nil end
    local entry=math.clamp((forward-half)/speed,0,e.duration)
    local exit=math.clamp((forward+half)/speed,0,e.duration)
    local at=e.impact+entry
    -- If player steps into a still-active charge, allow contact until its body passes.
    if now>e.impact+exit+.04 then return nil end
    return at
end
local function removePreview(i)
    local e=previews[i]
    if e.part then e.part:Destroy();e.part=nil end
    table.remove(previews,i)
end
local function addPreview(e)
    if #previews>=96 then removePreview(1) end
    table.insert(previews,e)
end
-- This is a display-only filter. Do not change queued defensive actions.
local HITBOX_DISPLAY_DISTANCE = 40
local function renderPreview(e,root)
    -- Keep optional attack previews visible in boss encounters.
    if not showHitboxes or not root or e.other then
        if e.part then e.part:Destroy();e.part=nil end
        return
    end
    local pose=e.handle and e.handle.Parent and rawPose(e.handle)
    local nearby=typeof(pose)=="CFrame" and (pose.Position-root.Position).Magnitude<=HITBOX_DISPLAY_DISTANCE
    -- Preserve warnings from distant attackers if their attack actually reaches us.
    if not nearby and not threatened(e,root) then
        if e.part then e.part:Destroy();e.part=nil end
        return
    end
    local shape,cf,size=geometry(e,true)
    if not shape then
        if e.part then e.part:Destroy();e.part=nil end
        return
    end
    if not hitboxFolder or not hitboxFolder.Parent then
        hitboxFolder=new("Folder",workspace,{Name="KittyAttackPreviews"})
    end
    if not e.part or not e.part.Parent then
        e.part=new("Part",hitboxFolder,{Name="Estimated_"..tostring(e.name or "Attack"),Anchored=true,CanCollide=false,CanTouch=false,CanQuery=false,CastShadow=false,Material=Enum.Material.SmoothPlastic,Transparency=.80})
    end
    local p=e.part
    local inDanger=root and threatened(e,root)
    local purple=e.need or e.tell=="deathblow"
    -- Visual styling only; geometry and defense timing are unchanged.
    local fill=purple and Color3.fromRGB(222,184,255) or Color3.fromRGB(255,48,48)
    local outline=purple and Color3.fromRGB(174,79,255) or Color3.fromRGB(235,42,58)
    p.Color=fill
    p.Transparency=purple and (inDanger and .72 or .82) or (inDanger and .95 or .97)
    local edge=p:FindFirstChild("AttackOutline")
    if not edge then
        edge=new("SelectionBox",p,{Name="AttackOutline",Adornee=p,LineThickness=.035,SurfaceTransparency=1})
    end
    edge.Color3=outline
    edge.Visible=shape~="cylinder" and shape~="sphere"
    -- Curved volumes use a silhouette outline rather than a rectangular cage.
    local curved=p:FindFirstChild("CurvedOutline")
    if not curved then
        curved=new("Highlight",p,{Name="CurvedOutline",Adornee=p,FillTransparency=1,OutlineTransparency=.08,DepthMode=Enum.HighlightDepthMode.Occluded})
    end
    curved.OutlineColor=outline
    curved.Enabled=not edge.Visible
    if shape=="cylinder" then
        p.Shape=Enum.PartType.Cylinder;p.Size=Vector3.new(size.Y,size.X,size.Z);p.CFrame=cf*CFrame.Angles(0,0,math.pi/2)
    else
        p.Shape=shape=="sphere" and Enum.PartType.Ball or Enum.PartType.Block;p.Size=size;p.CFrame=cf
    end
end
local lastParry,lastDodge,lastAction=-math.huge,-math.huge,-math.huge
connect(player.CharacterAdded,function() lastParry,lastDodge,lastAction=-math.huge,-math.huge,-math.huge end)
-- Adaptive timing: Roblox documents GetNetworkPing as round-trip seconds.
-- Telegraph deadlines are receipt-relative, so estimate both network legs.
-- This is a heuristic: the exact server hit timestamp is not exposed here.
local smoothedPing, jitter, frameTime = nil, 0, 1/60
local sampleAt, lastGoodPing = -math.huge, -math.huge
local function updatePing(now, dt)
    if type(dt)=="number" and dt>0 then
        frameTime=frameTime+0.12*(math.clamp(dt,1/240,0.10)-frameTime)
    end
    if now-sampleAt<0.25 then return end
    sampleAt=now
    local ok,value=pcall(function() return player:GetNetworkPing() end)
    if ok and type(value)=="number" and value==value and value>=0 and value<math.huge then
        value=math.clamp(value,0,1)
        if smoothedPing==nil or now-lastGoodPing>3 then
            smoothedPing=value; jitter=0
        else
            local delta=value-smoothedPing
            jitter=jitter+0.2*(math.abs(delta)-jitter)
            -- Respond quickly to rising latency, relax more slowly on recovery.
            smoothedPing=smoothedPing+(delta>0 and 0.5 or 0.2)*delta
        end
        lastGoodPing=now
    end
end
local function leadFor(action,area)
    local window=action=="parry" and cfg.Block.parryWindow or cfg.Dodge.perfectWindow
    window=math.max(0.02,tonumber(window) or 0.12)
    local fresh=smoothedPing~=nil and os.clock()-lastGoodPing<=3
    local ping=fresh and smoothedPing or 0
    -- Aim near the middle of the defensive window. Bound the added
    -- jitter/frame cushion so it cannot consume the entire window.
    local margin=math.min(window*0.20,frameTime+math.min(fresh and jitter*0.5 or 0,0.025))
    if area and action=="parry" then
        -- Circle expiry is the impact deadline, not the beginning of its windup.
        -- Aim closer to impact than melee, retaining RTT/frame compensation.
        return math.clamp(ping+window*0.30+margin,0.015,1.25)
    end
    return math.clamp(ping+window*0.5+margin,0.015,1.25)
end
function sprintState.fightBackground()
    return not focus and sprintState.fightActive and sprintState.fightActive()
        and directParryDown and directParryUp and directDodge
end
function sprintState.combatFocus() return focus or sprintState.fightBackground() end
function sprintState.nativeAttackReady()
    return type(directAttackDown)=="function" and type(directAttackUp)=="function"
end
function sprintState.attackInput()
    if not sprintState.nativeAttackReady() then return false,"Native attack unavailable (mouse injection disabled)" end
    local ok,err=pcall(directAttackDown)
    local released,releaseErr=pcall(directAttackUp)
    return ok and released,err or releaseErr
end
local function tap(key,preferController)
    if (preferController and directParryDown and directParryUp) or (sprintState.fightActive and sprintState.fightActive()) or not focus or not sendKey then
        if key==parryKey and (focus or backgroundParry or sprintState.fightBackground()) and directParryDown and directParryUp and not activeKeys[key] then
            local ok=pcall(directParryDown)
            if not ok then message("Controller parry input failed");return false end
            local token={}
            activeKeys[key]=true;directHeld[key]=token
            task.delay(.045,function() if activeKeys[key] and directHeld[key]==token then pcall(directParryUp);activeKeys[key]=nil;directHeld[key]=nil end end)
            return true
        elseif sprintState.combatFocus() and key==dodgeKey and directDodge then return pcall(directDodge) end
        return false
    end
    if activeKeys[key] or UIS:IsKeyDown(key) then return false end
    local ok,err=pcall(sendKey,key,true)
    if not ok then message("Input failed: "..tostring(err));autoParry=false;autoDodge=false;refresh();return false end
    activeKeys[key]=true
    task.delay(.045,function()
        if activeKeys[key] and not directHeld[key] then
            pcall(sendKey,key,false);activeKeys[key]=nil
        end
    end)
    return true
end
-- Native stopBlock(true) leaves a .2 + .25 second tap guard. Frenzy's
-- .35-second strikes require a separate tap after each confirmed parry.
-- Use the normal unconditional release routine, never change native cooldowns
-- or release a physical/player-owned block.
function feintState.releaseVerifiedGuard()
    local f=feintState.releaseNative
    local v=feintState.upvalues(f)
    if not v or (v.LocalPlayer or v[7])~=player or (v.CombatConfig or v[2])~=cfg then return false end
    return pcall(f,false)
end
function feintState.rapidSent(e,now,at,native)
    feintState.rapidTap=nil
    if not (e.tempestSequence or ((e.other or e.encounter or e.meleeTrack) and (e.swingCount or 1)>1)) or native.block~=false or native.parryStarted==nil then return end
    feintState.rapidTap={entry=e,character=player.Character,at=now,impact=at,handle=e.handle,previousStarted=native.parryStarted}
end
function feintState.rapidConfirmed(attacker,best,now)
    local r=feintState.rapidTap
    if not r or r.character~=player.Character or r.confirmed then return end
    if (mobState.handleOf(r.handle) or r.handle)~=attacker then return end
    if (best or r.entry.meleeTrack) and best~=r.entry then return end
    if now<r.at or math.abs(now-r.impact)>.17 then return end
    r.confirmed=true
end
function feintState.releaseRapidTap(now,native)
    local r=feintState.rapidTap
    if not r then return false end
    if r.character~=player.Character or (not r.entry.other and not r.entry.encounter and not r.entry.meleeTrack and player:GetAttribute("BossFight")~="NeriusTheEvilTreant") or now>r.impact+.35 or r.entry.cancelled then
        feintState.rapidTap=nil;return false
    end
    if sprintState.mix.guard or not r.confirmed or activeKeys[parryKey] or UIS:IsKeyDown(parryKey) then return false end
    if native.block==false then feintState.rapidTap=nil;return false end
    -- u58>0 means the key was released; u58==0 is a real held guard.
    -- Match the actual native start time to the input we issued.
    if native.block~=true or type(native.tapUntil)~="number" or native.tapUntil<=now or native.parrying~=true
        or type(native.parryStarted)~="number" or native.parryStarted<=r.previousStarted
        or native.parryStarted<r.at-.025 or native.parryStarted>r.impact+.06 then return false end
    if r.releaseTried then return false end
    r.releaseTried=true
    if not feintState.releaseVerifiedGuard() then return false end
    feintState.rapidTap=nil
    return true
end
local function clearFor(handle,keepUnresolvedSequence,interrupted)
    local model=mobState.resolve(handle)
    local now=os.clock()
    local function same(e)
        if e.ringProjectile or not (e.handle==handle or (model and e.handle and mobState.resolve(e.handle)==model)) then return false end
        if interrupted and sprintState.liveLanding(e,now) then return false end
        -- A player-involved stagger does not establish that the NPC itself stopped attacking.
        if e.phaseTwo and (keepUnresolvedSequence or (not e.phaseTwo.estimate and e.phaseTwo.kind=="wave")) then return false end
        if e.growth or e.ensnare or e.lifeRing or e.pulseRing then return false end
        if keepUnresolvedSequence and (e.tempestSequence or e.helm) then return false end
        if keepUnresolvedSequence and e.special=="whirl" and now<=e.impact+e.duration then return false end
        if keepUnresolvedSequence and e.swingCount and e.swingCount>1 and e.impact>now-.035 and not e.responded then return false end
        return true
    end
    for i=#pending,1,-1 do if same(pending[i]) then table.remove(pending,i) end end
    for i=#previews,1,-1 do if same(previews[i]) then removePreview(i) end end
end
-- Keep classification immutable; weapon state can change during a windup.
local function weaponAway()
    local c=player.Character
    return not c or c:GetAttribute("Sheathed")==true or typeof(player:GetAttribute("WeaponId"))~="string"
end
local function canQueue(e)
    if e.cancelled or e.name=="BlightBrand" or (e.attack and e.attack.id=="BlightBrand") then return false end
    if sprintState.friendlyNPC(e.handle) then return false end
    if e.other and (sprintState.mix.active() or (autoParry and focus and e.held and sprintState.mix.o.heldDodge)) then return true end
    if sprintState.fightActive and sprintState.fightActive() and not e.other and e.handle
        and (e.center or e.action=="manual") then return true end
    if e.action=="parry" then
        return (sprintState.combatFocus() and (autoParry or autoDodge)) or (backgroundParry and autoParry)
    end
    return e.action=="dodge" and autoDodge and sprintState.combatFocus()
end
function feintState.readyAt(action,native)
    local v=native and (action=="parry" and native.parryAt or action=="dodge" and native.dodgeAt)
    if type(v)=="number" then return v end
    return action=="parry" and lastParry+cfg.Block.parryCooldown or lastDodge+cfg.Dodge.cooldown
end
local function effectiveAction(e,away,root)
    if e.encounter and e.attack and e.action=="parry" and not e.need then
        local now=os.clock()
        local native=feintState.defense(now)
        local canFace=(sprintState.fightActive and sprintState.fightActive()) or facingForParry(e,root)
        local parry=not away and autoParry and canFace and (sprintState.combatFocus() or backgroundParry)
        if e.mobData and e.mobData.parryProof and autoDodge and sprintState.combatFocus() and not e.attack.noAutoDodge
            and feintState.readyAt("dodge",native)<=math.max(now,e.impact-.015) then return "dodge" end
        if parry and feintState.readyAt("parry",native)<=math.max(now,e.impact-.015) then return "parry" end
        if autoDodge and sprintState.combatFocus() and not e.attack.noAutoDodge and feintState.readyAt("dodge",native)<=math.max(now,e.impact-.015) then return "dodge" end
        return parry and "parry" or nil
    end
    if e.other then return sprintState.mix.action(e,away,root) end
    if e.need and (away or not feintState.deathblowEligible(e.need,e.deathblowBoss,e.attack)) then return nil end
    -- Shrinking circles are impact warnings, not automatic dodge instructions.
    -- A guard-unblockable attack may still be parryable. Preserve its parry
    -- when the native cooldown permits, even before defensive facing locks.
    if e.action=="parry" and e.center and not away and autoParry and sprintState.combatFocus()
        and not (e.attack and (e.attack.parryable==false or e.attack.unparryable==true or (e.attack.noAutoParry and e.attack.id~="SwordTempest"))) then
        local now=os.clock()
        local native=feintState.defense(now)
        local ready=feintState.readyAt("parry",native)
        if ready<=math.max(now,e.impact-leadFor("parry",true)*.5) then return "parry" end
    end
    -- Deathblow lunge is not a normal dodge if parry is unavailable.
    if e.neriusLunge and away then return nil end
    if e.natoAttack and e.action=="parry" and not e.need then
        local now=os.clock()
        local native=feintState.defense(now)
        local parryReady=feintState.readyAt("parry",native)
        local canParry=not away and autoParry and (sprintState.combatFocus() or backgroundParry) and (not root or facingForParry(e,root))
        local parryLead=leadFor("parry",e.center~=nil or e.natoRadial)
        local dodgeLead=leadFor("dodge",e.center~=nil or e.natoRadial)
        if canParry and parryReady<=math.max(now,e.impact-parryLead*.5) then return "parry" end
        if autoDodge and sprintState.combatFocus() and not (e.attack and e.attack.noAutoDodge)
            and feintState.readyAt("dodge",native)<=math.max(now,e.impact-dodgeLead+.035) then return "dodge" end
        if canParry then return "parry" end
        return nil
    end
    if e.helm and e.action=="parry" and not e.need then
        local now=os.clock()
        local native=feintState.defense(now)
        local focused=sprintState.combatFocus()
        local parry=not away and autoParry and (focused or backgroundParry) and facingForParry(e,root)
        if parry and not native.block and feintState.readyAt("parry",native)<=now then return "parry" end
        if autoDodge and focused and not e.attack.noAutoDodge and feintState.readyAt("dodge",native)<=now then return "dodge" end
        return parry and not native.block and "parry" or nil
    end
    if e.illfangLeap and e.action=="parry" and not e.need then
        local now=os.clock()
        local native=feintState.defense(now)
        local canParry=not away and autoParry and (sprintState.combatFocus() or backgroundParry) and (not root or facingForParry(e,root)) and feintState.readyAt("parry",native)<=now+.12
        if canParry then return "parry" end
        if autoDodge and sprintState.combatFocus() and not e.attack.noAutoDodge then return "dodge" end
        if not away and autoParry and (sprintState.combatFocus() or backgroundParry) then return "parry" end
        return nil
    end
    if e.action=="parry" then
        local nerius=e.bossCircle or (e.bossData and e.bossData.id=="NeriusTheEvilTreant")
        local indolent=e.bossData and e.bossData.id=="TheIndolentTreent"
        if (nerius or indolent) and not e.need and not e.neriusLunge and e.attack and (not e.attack.noAutoParry or e.attack.id=="SwordTempest") and not e.attack.noAutoDodge and sprintState.combatFocus() and autoDodge and not e.charge then
            local native=feintState.defense(os.clock())
            local ready=nerius and feintState.readyAt("parry",native) or lastParry+(tonumber(cfg.Block.parryCooldown) or 1.2)
            local area=e.center~=nil or e.tempestFinale or e.tempestLowSpin
            local parryLead=leadFor("parry",area)
            local dodgeLead=leadFor("dodge",area)
            local now=os.clock()
            local dodgeReady=nerius and feintState.readyAt("dodge",native) or lastDodge+(tonumber(cfg.Dodge.cooldown) or 1)
            local parryUnavailable=not autoParry or (root and not facingForParry(e,root))
            -- Select the fallback early enough for the native feint/recovery path.
            -- Keep a currently viable parry as the preferred response.
            local lastParryOpportunity=e.impact-parryLead*.5
            if e.tempestFinale or e.tempestLowSpin or e.tempestFrenzy then
                -- During the fast sequence and spins, keep
                -- parry selected if the real cooldown clears before impact.
                local ping=smoothedPing and now-lastGoodPing<=3 and smoothedPing or 0
                lastParryOpportunity=e.impact-math.max(.015,ping*.5)
            end
            if dodgeReady<=e.impact-dodgeLead+.035 and (parryUnavailable or ready>lastParryOpportunity) then
                if now>=e.impact-dodgeLead-math.max(.14,frameTime*2)-cfg.feintRecoveryFor(player:GetAttribute("WeaponType")) then return "dodge" end
            end
        end
        -- An actual hit can leave parry on cooldown through the next swing.
        -- Only fall back if the user has also enabled dodging.
        if e.followUp and autoParry and autoDodge and not away and not e.need and not e.attack.noAutoDodge
            and sprintState.combatFocus() then
            local now=os.clock()
            local native=feintState.defense(now)
            if feintState.readyAt("parry",native)>e.impact and feintState.readyAt("dodge",native)<=e.impact then return "dodge" end
        end
        -- Auto Fight also supports an ordinary dodge fallback.
        -- Never dodge a deathblow, a required-capacity hit, or a no-dodge attack.
        if sprintState.fightActive and sprintState.fightActive() and sprintState.combatFocus() and autoDodge
            and not away and not e.need and not e.neriusLunge and not (e.attack and e.attack.noAutoDodge) then
            local now=os.clock()
            local dt=e.impact-now
            local parryLead=leadFor("parry",e.center~=nil or e.tempestFinale or e.tempestLowSpin)
            local dodgeLead=leadFor("dodge",e.center~=nil or e.tempestFinale or e.tempestLowSpin)
            local native=feintState.defense(now)
            local parryReady=feintState.readyAt("parry",native)
            local dodgeReady=feintState.readyAt("dodge",native)
            if dt<=math.max(parryLead,dodgeLead)+.30 and parryReady>e.impact-parryLead*.5
                and dodgeReady<=e.impact-dodgeLead+.035 then return "dodge" end
        end
        if away then
            -- Respect the independent Auto Dodge toggle and existing focus policy.
            if sprintState.combatFocus() and autoDodge then return "dodge" end
        elseif not autoParry and (nerius or indolent) and not e.need and sprintState.combatFocus() and autoDodge then
            return "dodge"
        elseif autoParry and (sprintState.combatFocus() or backgroundParry) then
            -- Indolent only: if both defenses are enabled, avoid wasting a
            -- directional parry when facing away. Never substitute for Deathblow.
            if root and not e.need and sprintState.combatFocus() and autoDodge and e.bossData and e.bossData.id=="TheIndolentTreent" and not facingForParry(e,root) then return "dodge" end
            return "parry"
        end
    elseif e.action=="dodge" and sprintState.combatFocus() and autoDodge then
        return "dodge"
    end
    return nil
end
local function queue(e)
    local mob=e.mobData
    if mob and (mob.id=="NephilaRegina" or mob.id=="Rednose" or mob.id=="NicholasTheRenegade") then e.encounter=true end
    if sprintState.friendlyNPC(e.handle) then return end
    if e.need and e.deathblowBoss==nil then
        e.deathblowBoss=feintState.isBoss(e.handle,e.bossData or e.mobData)
    end
    if not table.find(previews,e) then addPreview(e) end
    if not canQueue(e) then return end
    if #pending>=64 then table.remove(pending,1) end
    table.insert(pending,e)
end
-- Keep one timeline per melee tell. Only unanswered, later swings can be
-- rescheduled; never recreate a cancelled sequence or consume the next swing.
function feintState.meleeFeedback(info,now,result)
    local seq=info and info.melee
    if not seq or #seq<2 or seq.character~=player.Character then return end
    local gap=seq[1].swingInterval
    if seq.last and now-seq.last<math.min(.075,gap*.5) then return nil,true end
    local early=math.min(.085,gap*.32)
    local late=math.min(.20,gap*.64)
    for i,e in ipairs(seq) do
        local drift=now-e.impact
        if not e.responded and not e.cancelled and drift>=-early and drift<=late then
            seq.last=now
            if result=="hit" or result=="blocked" or result=="parried" then
                -- An input rejected during recovery must not impose a synthetic
                -- cooldown on the next hit. Keep any real native cooldown.
                local a=e.attempt
                if result=="hit" and a and a.action=="parry" and lastParry==a.at then
                    local n=feintState.defense(now)
                    if n.parryAt and n.parryAt<=now and not n.block and not n.parrying then lastParry=a.old end
                end
                local shift=math.clamp(drift,-.075,.075)
                for j=i+1,#seq do
                    local nextHit=seq[j]
                    if not nextHit.responded and not nextHit.cancelled and not nextHit.attempt and not nextHit.dispatched then
                        nextHit.impact=e.impact+shift+(j-i)*gap
                        nextHit.followUp=true
                        if not table.find(pending,nextHit) and canQueue(nextHit) then queue(nextHit) end
                    end
                end
            end
            return e,true
        end
    end
end
;(function(m)
    local o=m.o
    m.casts=setmetatable({},{__mode="k"})
    function m.range(e,root)
        local source=e.handle:FindFirstChild("HumanoidRootPart")
        local cf=source and flatPose(source.CFrame)
        if not cf then return false end
        local q=cf:PointToObjectSpace(root.Position)
        local a=e.attack
        if q.Z>0 or math.abs(q.Y)>(tonumber(a.top) or 5) then return false end
        -- Never defend on predicted entry alone. Heartbeat rechecks until impact.
        if -q.Z>a.range or math.abs(q.X)>a.width*.5 then return false end
        if e.basic and q.Z*q.Z+q.X*q.X>a.range*a.range then return false end
        -- A close opponent can stop or turn during the windup. Don't veto
        -- a current hit just because extrapolation crosses the attack origin.
        if -q.Z<=a.range*.75 and math.abs(q.X)<=a.width*.4 then return true end
        local dt=math.clamp(e.impact-os.clock(),0,.085)
        local d=cf:VectorToObjectSpace(root.AssemblyLinearVelocity-source.AssemblyLinearVelocity)*dt
        if d.Magnitude>1.2 then d=d*(1.2/d.Magnitude) end
        local z,x=-(q.Z+d.Z),q.X+d.X
        return z>=0 and z<=a.range and math.abs(x)<=a.width*.5 and (not e.basic or z*z+x*x<=a.range*a.range)
    end
    function m.lead(e,now)
        local window=tonumber(cfg.Block.parryWindow) or .2
        local ping=smoothedPing and now-lastGoodPing<=3 and smoothedPing or 0
        local allowance=math.min(.025,frameTime+jitter*.5)
        -- Short basic swings need room to confirm approach before spending the tap.
        local offset=e.basic and e.attack.range<=6.5 and .42 or .50
        return math.min(window*.85,window*offset+allowance+ping)
    end
    function m.active()
        return o.enabled and not ignorePlayers and focus and not UIS:GetFocusedTextBox()
    end
    function m.action(e,away,root)
        local now=os.clock()
        local native=feintState.defense(now)
        local parry=e.action=="parry" and not away and (autoParry or m.active()) and facingForParry(e,root)
        local dodge=focus and not e.noDodge and (autoDodge or m.active() or (autoParry and o.heldDodge and e.held))
        local canDodge=dodge and feintState.readyAt("dodge",native)<=math.max(now,e.impact-.025)
        if canDodge and (o.dodgeFirst or (e.held and o.heldDodge)) then return "dodge" end
        if parry and feintState.readyAt("parry",native)<=math.max(now,e.impact-.015) then return "parry" end
        if canDodge then return "dodge" end
        if parry then return "parry" end
    end
    function m.release()
        local g=m.guard
        if not g then return end
        m.guard=nil
        if UIS:IsKeyDown(parryKey) then return end
        -- The touch release also clears the controller's held-input flag.
        pcall(g.up)
        feintState.releaseVerifiedGuard()
    end
    function m.hold(now,e)
        if not o.guard or not e.failedParry or e.unblockable or not enemyAllowed(e.other)
            or feintState.readyAt("parry",feintState.defense(now))<=now then return false end
        if not focus or UIS:GetFocusedTextBox() or m.guard or not directParryDown or not directParryUp or activeKeys[parryKey] or UIS:IsKeyDown(parryKey) then return false end
        if not pcall(directParryDown) then return false end
        m.guard={up=directParryUp,expires=now+o.holdMs/1000,character=player.Character,entry=e}
        return true
    end
    function m.parry(e,now)
        if activeKeys[parryKey] or UIS:IsKeyDown(parryKey) then return false end
        -- Use the same timed press as ordinary defense. Releasing in the
        -- input frame clears a pending held request during swing recovery.
        if not tap(parryKey,true) then return false end
        m.input={entry=e,character=player.Character,untilAt=math.max(e.impact,now)+.45}
        return true
    end
    function m.feedback(result,attacker,now)
        local p=m.input
        if result=="parried" then
            m.release()
            if p and p.character==player.Character and now<=p.untilAt then
                p.success=true
                if not activeKeys[parryKey] then
                    if not UIS:IsKeyDown(parryKey) then feintState.releaseVerifiedGuard() end
                    m.input=nil
                end
            end
        elseif p and not p.success and p.entry.handle==attacker and now<=p.untilAt
            and p.character==player.Character and (result=="hit" or result=="blocked") then
            p.failed=true
        end
    end
    function m.tick(now,root)
        local p=m.input
        if p then
            if not root or p.character~=player.Character or now>p.untilAt or p.entry.other.Character~=p.entry.handle then
                m.input=nil
            elseif not activeKeys[parryKey] then
                if p.success then
                    if not UIS:IsKeyDown(parryKey) then feintState.releaseVerifiedGuard() end
                    m.input=nil
                elseif p.failed then
                    m.input=nil
                    if (autoParry or m.active()) and not weaponAway() and not sprintState.leo.pinned()
                        and not (combatHUD and combatHUD.ringOn and combatHUD.ringOn()) then
                        p.entry.failedParry=true
                        m.hold(now,p.entry)
                    end
                end
            end
        end
        local g=m.guard
        if not g then return end
        if not root or not focus or not o.guard or feintState.readyAt("parry",feintState.defense(now))<=now or g.entry.other.Character~=g.entry.handle or now>=g.expires or player.Character~=g.character or UIS:GetFocusedTextBox()
            or not (autoParry or m.active()) or not enemyAllowed(g.entry.other) or weaponAway() or sprintState.leo.pinned()
            or (combatHUD and combatHUD.ringOn and combatHUD.ringOn()) then m.release();return end
        for _,e in ipairs(pending) do
            if e~=g.entry and not e.responded and not e.dispatched and not e.attempt and e.impact>=now-.015
                and e.impact-now<leadFor("parry",false)+.045 and threatened(e,root,e.action) then
                if not e.other or m.action(e,false,root)=="dodge" or feintState.readyAt("parry",feintState.defense(now))<=e.impact then
                    m.release();return
                end
            end
        end
    end
    -- Action announces the windup. SkillMotion is the actual release. Keep
    -- only a first-hit prediction until release, then rebuild the entire train.
    function m.schedule(model,other,id,move,phase)
        local now=os.clock()
        local cast=m.casts[model]
        local motion=phase=="SkillMotion"
        local wind=motion and 0 or (tonumber(move.windup) or 0)
        local held=phase=="Move" and (id=="Charged" or id=="ChargedAlt")
        local previous
        if motion and cast and cast.id==id and now<=cast.ends+((cfg.SkillHold and cfg.SkillHold.max) or 3)+.5 then
            held=now>cast.ends+.075
            previous=not held and cast.first or nil
        end
        m.casts[model]=nil
        if phase=="Skill" then cast={id=id,ends=now+wind};m.casts[model]=cast end
        if phase~="SkillChain" and phase~="SkillFinish" then clearFor(model) end
        local hits=move.hits
        for i,h in ipairs(hits) do
            if phase=="Skill" and i>1 then break end
            if positive(h.range) and positive(h.width) and not h.bolt and not h.area and not h.anyFacing then
                local dodge=move.parryable==false or move.unparryable or h.parryable==false or h.unparryable or move.noAutoParry or h.noAutoParry
                local t=tonumber(h.at) or 0
                local gap=math.min(hits[i-1] and t-(tonumber(hits[i-1].at) or 0) or 1,hits[i+1] and (tonumber(hits[i+1].at) or 0)-t or 1)
                local e={handle=model,other=other,basic=phase=="Combo",name=tostring(id),action=dodge and "dodge" or "parry",impact=now+wind+t,
                    attack={kind="melee",range=h.range,width=h.width,top=h.top},held=held and i==1,
                    swingCount=#hits,swingInterval=math.max(.04,gap),noDodge=move.noAutoDodge or h.noAutoDodge,
                    unblockable=move.unblockable or h.unblockable}
                if phase=="Skill" then cast.first=e end
                if i==1 and previous and (previous.attempt or previous.dispatched or previous.responded) then
                    e.attempt=previous.attempt;e.dispatched=previous.dispatched;e.responded=previous.responded
                    if m.guard and m.guard.entry==previous then m.guard.entry=e end
                end
                queue(e)
            end
        end
    end
end)(sprintState.mix)
;(function(g)
    function g.pinEvent(kind,who,other,duration)
        if kind=="PinEnd" then
            if g.pin and other==g.pin.character then g.pin=nil end
        elseif kind=="PinStart" and who and who==player.Character and positive(duration) then
            g.pin={character=who,expires=os.clock()+math.min(duration,20),next=0}
        end
    end
    function g.pinned()
        local p=g.pin
        if not p then return false end
        local hum=p.character:FindFirstChildOfClass("Humanoid")
        if player.Character~=p.character or not hum or hum.Health<=0 or os.clock()>=p.expires then
            g.pin=nil;return false
        end
        return true
    end
    function g.escape()
        if not g.pinned() then return false end
        local p=g.pin
        local now=os.clock()
        if g.enabled and now>=p.next and not UIS:GetFocusedTextBox() then
            p.next=now+.075
            if not sprintState.attackInput() and not p.warned then
                p.warned=true
                message("Pin escape: native attack input unavailable")
            end
        end
        return true
    end
    -- Sample replicated motion only on Floor 3. A stationary perch and the
    -- short ground leap Bound must never count as an incoming tree drop.
    function g.prepare(now)
        if not autoParry or not weaponAway() or now<(g.nextDraw or 0) then return end
        if not (sprintState.combatFocus() or backgroundParry) or UIS:GetFocusedTextBox() then return end
        if typeof(player:GetAttribute("WeaponId"))~="string" or g.pinned() then return end
        if g.hotbar and g.hotbar.draw then
            g.nextDraw=now+1
            pcall(g.hotbar.draw)
        end
    end
    function g.lead(now)
        local window=tonumber(cfg.Block.parryWindow) or .2
        local ping=smoothedPing and now-lastGoodPing<=3 and smoothedPing or 0
        -- Leo Drop only: keep latency compensation but tap closer to contact.
        return math.clamp(window*.14+ping+math.min(.060,math.max(frameTime*.5,frameTime-.018)),.025,.23)
    end
    function g.intercept(p,v,dt,a)
        local duration=positive(a.duration) or .45
        local curve=4*(positive(a.height) or 3)/(duration*duration)
        -- A finite difference describes the midpoint of the last sample pair.
        local vy=v.Y-curve*dt
        local y=math.max(0,p.Y)
        local floorTime=(vy+math.sqrt(vy*vy+4*curve*y))/(2*curve)
        if floorTime>duration+.12 then return end
        -- Find closest approach along the descending arc. Do not extrapolate
        -- through the ground, or treat passing directly overhead as a hit.
        local best,score=floorTime,math.huge
        local steps=math.max(1,math.ceil(floorTime/.008))
        for i=0,steps do
            local t=floorTime*i/steps
            local x,z=p.X+v.X*t,p.Z+v.Z*t
            local height=p.Y+(vy-curve*t)*t
            local d=x*x+z*z+height*height
            if d<score then best,score=t,d end
        end
        if best>duration or score>((positive(a.radius) or 5)+.75)^2 then return end
        return best,-curve*best*(dt+best)
    end
    function g.sample(h,state,root,now)
        local pose=rawPose(h)
        if not pose then return end
        local pos=pose.Position
        local dy=pos.Y-root.Position.Y
        if dy>7 then state.high=now end
        if not state.pos then state.pos=pos;state.at=now;return end
        local delta=pos-state.pos
        local dt=now-state.at
        if dt<.012 then return end
        if delta.Magnitude<.01 then
            if dt>.12 then state.at=now-.04 end
            return
        end
        state.pos=pos;state.at=now
        if dt>.18 or not state.high or now-state.high>.56 or dy< -3 or now<(state.sent or 0) then return end
        local velocity=delta/dt
        if velocity.Y> -6 or velocity.Magnitude>520 then return end
        local a,mob=attackOf(h,"Drop")
        if not a or not mob or mob.id~="MistboughLeo" or a.parryable==false then return end
        local remaining,offset=g.intercept(pos-root.Position,velocity-root.AssemblyLinearVelocity,dt,a)
        if not remaining then
            if state.prediction and not state.prediction.attempt then state.prediction.sampleAt=-math.huge end
            return
        end
        local center=pos+velocity*remaining+Vector3.new(0,offset,0)
        local e={leoDrop=true,sampleAt=now,handle=h,attack=a,mobData=mob,name="Drop",center=center,
            radius=positive(a.radius) or 5,action="parry",impact=now+remaining}
        if not g.inside(e,root) then return end
        g.prepare(now)
        for _,old in ipairs(pending) do
            if old.leoDrop and (old.handle==h or mobState.handleOf(old.handle)==h) then
                if old.predicted and not old.attempt and not old.responded then
                    old.center=center;old.impact=e.impact;old.sampleAt=now;state.prediction=old
                end
                return
            end
        end
        e.predicted=true;state.prediction=e
        queue(e)
    end
    function g.watch(root,now)
        if game.PlaceId~=95274786237968 or not autoParry then return end
        if now>=g.nextScan then
            g.nextScan=now+.18
            local live={}
            for _,h in ipairs(mobState.handles()) do
                if h.Parent and h:GetAttribute("MobId")=="MistboughLeo" and not h:GetAttribute("Dead") then
                    live[h]=g.tracked[h] or {}
                end
            end
            g.tracked=live
        end
        for h,state in pairs(g.tracked) do
            if h.Parent and not h:GetAttribute("Dead") then g.sample(h,state,root,now) end
        end
    end
    connect(player.CharacterAdded,function() g.pin=nil;g.tracked={};g.nextScan=0 end)
end)(sprintState.leo)
startup.stage="Initializing boss guidance"
-- Nerius: separate manual hazard guidance. No blind defense or auto-jump for
-- server mechanics whose collision rules are absent from the client export.
local neriusGuide={branches={},rings={},lifeRings={},snares={},alertUntil=0,priority=0}
;(function(g)
    local card=new("Frame",gui,{AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,86),Size=UDim2.fromOffset(320,66),BackgroundColor3=COLORS.panel,BorderSizePixel=0,Visible=false,ZIndex=60})
    round(card,12);local rim=stroke(card,COLORS.accentStroke);rim.Thickness=1.5
    local bar=new("Frame",card,{Position=UDim2.fromOffset(9,11),Size=UDim2.fromOffset(3,44),BackgroundColor3=COLORS.white,BorderSizePixel=0,ZIndex=61});round(bar,2)
    local kicker=label(card,"NERIUS / DEFENSE",22,5,278,18,10,true,COLORS.dim);kicker.ZIndex=61
    local title=label(card,"",22,22,285,23,16,true,COLORS.white);title.ZIndex=61
    local detail=label(card,"",22,44,285,17,11,false,COLORS.text);detail.ZIndex=61
    title.TextWrapped=false;detail.TextWrapped=false
    -- Combat events can arrive for encounters elsewhere in the same server.
    -- BossClient uses the local player's BossFight attribute as the mob ID.
    -- Only enable this encounter-specific guide for the local participant.
    local function inEncounter()
        return player:GetAttribute("BossFight")=="NeriusTheEvilTreant" and getRoot()~=nil
    end
    local lifeCurve=loadModule(shared,"LifeRings")
    local function reset()
        if g.tempest then for _,e in ipairs(g.tempest.entries) do e.cancelled=true end;g.tempest=nil end
        feintState.rapidTap=nil
        if g.finale then g.finale.cancelled=true;g.finale=nil end
        if g.lowSpin then g.lowSpin.cancelled=true;g.lowSpin=nil end
        table.clear(sprintState.neriusSprouts)
        for _,r in ipairs(g.lifeRings) do if r.entry then r.entry.cancelled=true end end
        for _,r in ipairs(g.rings) do if r.entry then r.entry.cancelled=true end end
        table.clear(g.lifeRings)
        for _,e in pairs(g.branches) do e.cancelled=true end
        table.clear(g.branches)
        for _,e in ipairs(g.snares) do e.cancelled=true end
        table.clear(g.snares)
        table.clear(g.rings);g.vine=nil;g.alertUntil=0;g.priority=0;card.Visible=false
    end
    local function isNerius(handle)
        if not inEncounter() or typeof(handle)~="Instance" or not handle.Parent or handle:GetAttribute("Dead")==true then return false end
        local _,mob=attackOf(handle,"SwordLunge")
        return mob~=nil and mob.id=="NeriusTheEvilTreant"
    end
    g.isNerius=isNerius
    function g.alert(text,why,seconds,priority)
        if not inEncounter() or not (autoParry or autoDodge) then return end
        local now=os.clock()
        if now<g.alertUntil and priority<g.priority then return end
        g.alertUntil=now+seconds;g.priority=priority
        title.Text=text;detail.Text=why
        local color=priority>=3 and Color3.fromRGB(255,165,115) or COLORS.white
        bar.BackgroundColor3=color;rim.Color=color;title.TextColor3=color;card.Visible=true
    end
    local hints={
        SwordLunge={"FACE BOSS / PARRY","Deathblow: 210 combined Parry"},
        SwordSkewer={"DODGE / MOVE AWAY","Unparryable grab - evade before impale"},
        BlightBrand={"MOVE TO CLEAR GROUND","Purple veins cannot be parried"},
        SwordTempest={"PARRY THE SEQUENCE","Consecutive strikes; dodge fallback"},
        HeartbeatPulse={"PULSE","Stay inside the unarmed inner zone or parry on contact"},
        TwoHandSlam={"SLAM THEN SHOCKWAVE","Watch the impact and the ring"},
        SwordWhirl={"SWORD WHIRL","Tracking each incoming wave"},
        SwordSpin={"SPIN THEN DETONATION","The outer ring hits separately"},
        Ensnare={"DODGE / WATCH VINES","Dodge just before the chasing vine reaches you"},
        HeartwoodGrowth={"TRACKING ROOT","Parry on contact if targeted"},
        Trample={"THREE STOMPS","Alternating feet / separate impacts"},
        RoofClimb={"WATCH THE FLOOR","Watch for the landing shockwave"},
        VineSpin={"ROTATING VINES","Face freely; prepare repeated parries"},
        VineWalls={"WATCH THE WALLS","Stay in open space"},
        LifeforceStalks={"HANDLE THE STALKS","Boss can heal"},
    }
    function g.tell(handle,id,windup)
        if not isNerius(handle) then return end
        local h=hints[id]
        if h then g.alert(h[1],h[2],math.clamp(windup+1,1.2,4),2) end
    end
    -- A GrowthStart may contain several branches. Only the one chasing this
    -- character should trigger defense. GrowthEnd uses the original array index.
    local function growthEvent(kind,handle,branches,starts,speed,chase)
        if kind=="GrowthEnd" then
            local e=g.branches[branches]
            if e and e.handle==handle then e.cancelled=true;g.branches[branches]=nil end
            return
        end
        local a,mob=attackOf(handle,"HeartwoodGrowth")
        if not (a and a.growth and type(branches)=="table" and positive(speed) and positive(chase)) then return end
        local now=workspace:GetServerTimeNow()
        if type(starts)~="number" then starts=now end
        if starts+chase<now or starts>now+5 then return end
        for i,v in pairs(branches) do
            if type(v)=="table" and v.character==player.Character and typeof(v.from)=="Vector3" then
                local old=g.branches[i]
                if not old or old.handle~=handle or old.starts~=starts then
                    if old then old.cancelled=true end
                    local e={handle=handle,attack=a,bossData=mob,bossCircle=true,action="parry",name=a.id,
                        growth=true,character=v.character,center=v.from,starts=starts,updated=starts,
                        speed=speed,radius=positive(a.growth.reach) or 3.5,ends=starts+chase,timestamped=true}
                    g.branches[i]=e
                end
            end
        end
    end
    local function trackGrowth(root,now)
        for i,e in pairs(g.branches) do
            if e.character~=player.Character or not isNerius(e.handle) or now>e.ends+.035 then
                e.cancelled=true;g.branches[i]=nil
            elseif not (e.attempt or e.dispatched or e.responded or e.reached) then
                -- Follow the FX pursuit in 3D, including the time spent in transit.
                local diff=root.Position-e.center
                local gap=math.max(0,diff.Magnitude-e.radius)
                local advance=math.min(gap,e.speed*math.max(0,now-e.updated))
                if advance>0 then e.center=e.center+diff.Unit*advance end
                e.updated=math.max(e.updated,now)
                local delta=root.Position-e.center
                local radial=delta.Magnitude>.01 and root.AssemblyLinearVelocity:Dot(delta.Unit) or 0
                local remaining=gap-advance
                if remaining<=.001 and now>=e.starts then e.reached=true end
                local closing=e.speed-radial
                local eta=math.max(0,e.starts-now)+(remaining<=.001 and 0 or (closing>0 and remaining/closing or math.huge))
                e.reachable=eta<=.65 and now+eta<=e.ends+.035
                e.impact=os.clock()+(e.reachable and eta or math.max(0,e.ends-now))
                if e.reachable and not e.queued and canQueue(e) then
                    e.queued=true;queue(e)
                end
            end
        end
    end
    -- Native EnsnareChase(handle, castId, serverStart, {vine,character,travel}).
    -- Rise is decorative; the actual launch supplies target and arrival time.
    function g.snareChase(handle,cast,starts,targets)
        local a,mob=attackOf(handle,"Ensnare")
        if not a or not a.ensnare or type(cast)~="number" or type(starts)~="number" or type(targets)~="table" then return end
        local now=workspace:GetServerTimeNow()
        if starts<now-3 or starts>now+4 then return end
        for _,v in pairs(targets) do
            if type(v)=="table" and v.character==player.Character and type(v.vine)=="number" and v.vine>=1 and v.vine<=32
                and positive(v.travel) and v.travel<=3 then
                local serverAt=starts+v.travel
                if serverAt>=now-.035 then
                    local found
                    for _,e in ipairs(g.snares) do
                        if e.handle==handle and e.cast==cast and math.abs(e.starts-starts)<.015 and e.vine==v.vine then found=e;break end
                    end
                    if not found then
                        local e={handle=handle,attack=a,bossData=mob,bossCircle=true,action="dodge",name="Ensnare",
                            ensnare=true,character=v.character,cast=cast,vine=v.vine,starts=starts,serverAt=serverAt,
                            impact=os.clock()+serverAt-now,timestamped=true}
                        if #g.snares>=32 then local old=table.remove(g.snares,1);old.cancelled=true end
                        table.insert(g.snares,e)
                        if canQueue(e) then queue(e) end
                    elseif not (found.cancelled or found.attempt or found.dispatched or found.responded) and math.abs(found.serverAt-serverAt)>.005 then
                        -- A corrected travel value for the same vine supersedes its previous clock.
                        found.serverAt=serverAt;found.impact=os.clock()+serverAt-now
                    end
                end
            end
        end
    end
    function g.snareBound(character)
        if character~=player.Character then return end
        for _,e in ipairs(g.snares) do e.cancelled=true end
    end
    function g.trackSnare(now)
        local best
        for i=#g.snares,1,-1 do
            local e=g.snares[i]
            if e.character~=player.Character or not isNerius(e.handle) or now>e.serverAt+.35 then
                e.cancelled=true;table.remove(g.snares,i)
            elseif not (e.cancelled or e.attempt or e.dispatched or e.responded) and now<=e.serverAt+.035 then
                e.impact=os.clock()+e.serverAt-now
                if not table.find(pending,e) and canQueue(e) then queue(e) end
                local eta=math.max(0,e.serverAt-now)
                if not best or eta<best then best=eta end
            end
        end
        if best then g.alert(autoDodge and "ENSNARE / DODGE" or "ENSNARE / MANUAL",string.format("Tracking vine arrival: %.2f s",best),.12,3) end
    end
    -- Anchor all three alternating footfalls to the actual windup. Explicit
    -- circle warnings replace only the matching footfall, in either event order.
    function g.trample(handle,a,mob,start)
        local cf=flatPose(rawPose(handle))
        if not cf or type(a.blows)~="table" then return end
        for i,blow in ipairs(a.blows) do
            local at=start+blow.t
            local found=false
            for _,old in ipairs(previews) do
                if old.handle==handle and old.name=="Trample" and math.abs(old.impact-at)<.29 then
                    old.swingCount=#a.blows;old.swingInterval=.65;old.swingIndex=i
                    found=true;break
                end
            end
            if not found then
                local offset=Vector3.new(-blow.left,0,-blow.ahead)
                queue({handle=handle,attack=a,bossData=mob,bossCircle=true,action="parry",name=a.id,
                    center=cf*offset,follow=offset,radius=blow.r,impact=at,trampleEstimate=true,
                    swingIndex=i,swingCount=#a.blows,swingInterval=.65})
            end
        end
    end
    function g.matchStomp(entry)
        for _,e in ipairs(previews) do
            if e.handle==entry.handle and e.name=="Trample" and e.swingIndex and math.abs(e.impact-entry.impact)<.29 then
                if e.trampleEstimate and not (e.attempt or e.dispatched or e.responded) then
                    e.center=entry.center;e.follow=entry.follow;e.radius=entry.radius
                    e.groundY=entry.groundY;e.impact=entry.impact;e.trampleEstimate=nil
                end
                return true
            end
        end
        return false
    end
    -- Merge windup estimates with the corresponding server-timed FX. Keep
    -- each wave independent even when several are in flight simultaneously.
    function g.phase(handle,a,mob,p,at)
        if not a or not mob or at~=at or at>os.clock()+8 then return end
        local action,need=classification(a,a.deathblow and "deathblow" or a.tell,true,true)
        if p.kind=="dash" and need and capacity()<need and action=="parry" then
            g.alert("DEATHBLOW / PARRY CONTRIBUTION",string.format("Your Parry: %d / %d combined required",capacity(),need),2,3)
        end
        if action~="parry" then
            if need then g.alert("DEATHBLOW - MANUAL",string.format("Parry %d / %d",capacity(),need),1.5,3) end
            return
        end
        local length=p.kind=="wave" and (p.reach-p.from)/p.speed or (p.duration or 0)
        if at+length<os.clock()-.06 then return end
        local best,gap=nil,math.huge
        for _,old in ipairs(previews) do
            local prev=old.phaseTwo
            if prev and not old.cancelled and prev.kind==p.kind and old.handle==handle then
                local diff=math.abs(old.impact-at)
                -- Sword Lunge has a 14s cooldown. Match its windup to the
                -- authoritative dash even if the two clocks drift by a little.
                local tolerance=(prev.estimate or p.estimate) and (p.kind=="wave" and .22 or (p.kind=="dash" and 1.0 or .55)) or .035
                if diff<tolerance and diff<gap then best=old;gap=diff end
            end
        end
        if best and (best.attempt or best.dispatched or best.responded) then return end
        if best and p.estimate and (not p.fixed or not best.phaseTwo.estimate or best.phaseTwo.fixed) then
            -- A clip may refine a receipt-relative windup, never server timing.
            if not (p.kind=="dash" and p.clip and best.phaseTwo.estimate and not best.phaseTwo.clip) then return end
        end
        local e=best or {handle=handle,attack=a,bossData=mob,action=action,need=need,deathblowBoss=true,
            name=a.id,charge=true,chargeStarted=true}
        e.phaseTwo=p;e.timestamped=not p.estimate;e.impact=at;e.duration=length
        if p.kind=="wave" then e.swingCount=a.hits;e.swingInterval=a.interval end
        if p.kind=="dash" then
            e.neriusLunge=p;e.chargeOrigin=p.pose
        else
            e.center=p.pose.Position;e.bossCircle=true;e.radius=p.radius or p.reach
            if p.kind=="band" then e.name="SwordSpin detonation" end
        end
        if not best or (p.kind=="dash" and not table.find(pending,e) and canQueue(e)) then queue(e) end
    end
    function g.dash(handle,a,mob,cf,length,at,duration,estimate,clip)
        local l=a.lunge
        if not cf or not l or not positive(length) or not positive(duration) or duration>2 then return end
        -- Telegraph can identify a rendered rig while LungeDash identifies
        -- its replicated handle. Use one canonical identity for both.
        handle=mobState.handleOf(handle) or handle
        g.phase(handle,a,mob,{kind="dash",pose=cf,length=length,duration=duration,estimate=estimate,clip=clip,
            front=l.blade,reach=l.reach or l.blade,back=l.back,width=l.width,top=l.top},at)
    end
    function g.lungeClip(handle,options)
        if not isNerius(handle) then return end
        local a,mob=attackOf(handle,"SwordLunge")
        if not a or not a.lunge then return end
        options=type(options)=="table" and options or {}
        if options.after or options.loop then return end
        -- Native clip impact=1.2; thrustAt=1.45 is the end of the dash.
        -- Use the actual clip clock if the windup packet was missed.
        local target=tonumber(a.lunge.thrustAt) and (a.lunge.thrustAt-a.lunge.dash) or a.telegraph
        if not target then return end
        local from=tonumber(options.from) or 0
        if from>target then return end
        local dt=target-from
        local knots=options.knots
        if type(knots)=="table" and #knots>0 then
            local prev=knots[1]
            if type(prev)=="table" and type(prev.real)=="number" and type(prev.clip)=="number" then
                dt=prev.real+target-prev.clip
                for i=2,#knots do
                    local k=knots[i]
                    if type(k)~="table" or type(k.real)~="number" or type(k.clip)~="number" then break end
                    if target<=k.clip and k.clip>prev.clip then
                        dt=prev.real+math.clamp((target-prev.clip)/(k.clip-prev.clip),0,1)*(k.real-prev.real);break
                    end
                    prev=k;dt=prev.real+target-prev.clip
                end
            end
        end
        if dt<0 or dt>3 or dt~=dt then return end
        local cf=flatPose(rawPose(handle))
        if cf then g.dash(handle,a,mob,cf,a.lunge.travel,os.clock()+dt,a.lunge.dash,true,true) end
    end
    function g.spin(handle,a,mob,cf,at,finish,fixed)
        if not cf or not a.detonate then return end
        local d=a.detonate
        g.phase(handle,a,mob,{kind="spin",pose=cf,radius=a.radius,top=22,estimate=true,fixed=fixed},at)
        g.phase(handle,a,mob,{kind="band",pose=cf,radius=d.radius,band=d.band,top=d.height+5,estimate=true,fixed=fixed},finish or at+d.after)
    end
    function g.wave(handle,a,mob,cf,w,at,reach,estimate)
        if not cf or not w or not (positive(w.speed) and positive(w.arc) and positive(w.from) and positive(reach)) or reach<=w.from then return end
        g.phase(handle,a,mob,{kind="wave",pose=cf,from=w.from,speed=w.speed,reach=reach,top=w.top or 22,
            cos=math.cos(math.rad(w.arc*.5)),margin=w.margin or 3,estimate=estimate},at)
    end
    function g.phaseTell(handle,a,mob,at)
        local cf=flatPose(rawPose(handle))
        if not cf then return end
        if a.id=="SwordLunge" and a.lunge then
            g.dash(handle,a,mob,cf,a.lunge.travel,at,a.lunge.dash,true)
        elseif a.id=="SwordSpin" then
            g.spin(handle,a,mob,cf,at,nil,false)
        elseif a.id=="SwordWhirl" and a.wave then
            -- A wave can already be in range when its launch packet arrives.
            for i,turn in ipairs(a.turns) do
                local angle=math.rad(turn)
                local pose=cf*CFrame.Angles(0,angle,0)
                g.wave(handle,a,mob,pose,a.wave,at+(i-1)*a.interval,a.wave.reach,true)
            end
        end
    end
    -- Reuse the game's native inward-ring curve, including its rising funnel.
    function g.lifeEvent(handle,center,starts,outer,speed,throat,zone,rise,_,lean)
        if not lifeCurve or typeof(center)~="Vector3" or not positive(outer) or not positive(speed) or not positive(throat) or not positive(zone) or not positive(rise) or type(starts)~="number" then return end
        if outer>500 or speed>500 or rise>100 or zone>150 or throat>150 then return end
        local _,mob=attackOf(handle,"LifeforceStalks")
        local phase=mob and mob.boss and mob.boss.finalPhase
        local a
        for _,v in pairs(phase and phase.attacks or {}) do if type(v)=="table" and v.id=="LifeforceStalks" then a=v;break end end
        if not a or not a.lifeRings then return end
        for _,r in ipairs(g.lifeRings) do if r.handle==handle and math.abs(r.starts-starts)<.015 and (r.center-center).Magnitude<.25 then return end end
        if typeof(lean)~="Vector3" then
            local model=mobState.resolve(handle)
            local heart=model and model:FindFirstChild("Torso_Heart",true)
            if heart and heart:IsA("BasePart") then
                rise=math.clamp(heart.Position.Y-center.Y,12,80)
                lean=Vector3.new(heart.Position.X-center.X,0,heart.Position.Z-center.Z)
            else lean=Vector3.zero end
        end
        local curve={throat=throat,zone=zone}
        local length=lifeCurve.length(curve,outer,rise)
        if not positive(length) or length/speed>30 then return end
        if #g.lifeRings>=32 then local old=table.remove(g.lifeRings,1);if old.entry then old.entry.cancelled=true end end
        table.insert(g.lifeRings,{handle=handle,center=center,starts=starts,outer=outer,speed=speed,curve=curve,rise=rise,lean=lean,
            length=length,band=a.lifeRings.band,thick=a.lifeRings.thick,attack=a,mob=mob})
    end
    function g.lifeContact(r,root,now)
        local velocity=root.AssemblyLinearVelocity
        if velocity.Magnitude>90 then velocity=Vector3.zero end
        local pad=math.clamp(math.max(root.Size.X,root.Size.Z)*.5,.45,1.5)
        local first=math.max(0,r.starts-now)
        local last=math.min(.8,r.starts+r.length/r.speed-now)
        if first>last then return nil end
        -- The render ring rises and leans toward the heart. Check the actual
        -- moving annulus, not a full circle or a guessed fixed inward speed.
        local offset=first
        while offset<=last+.00001 do
            local radius,height=lifeCurve.at(r.curve,r.outer,r.rise,(now+offset-r.starts)*r.speed)
            local center=r.center+r.lean*math.clamp(height/r.rise,0,1)
            local q=root.Position+velocity*math.min(offset,.35)-center
            if math.abs(math.sqrt(q.X*q.X+q.Z*q.Z)-radius)<=r.band*.5+pad
                and math.abs(q.Y-height)<=r.thick*.5+root.Size.Y*.5+2.5 then return offset end
            offset=offset+.01
        end
    end
    function g.trackLife(root,now)
        local best
        for i=#g.lifeRings,1,-1 do
            local r=g.lifeRings[i]
            r.approaching=false
            if not isNerius(r.handle) or now>r.starts+r.length/r.speed then
                if r.entry then r.entry.cancelled=true end
                table.remove(g.lifeRings,i)
            elseif not (r.entry and (r.entry.attempt or r.entry.dispatched or r.entry.responded)) then
                local eta=g.lifeContact(r,root,now)
                if eta then
                    r.approaching=true
                    best=not best and eta or math.min(best,eta)
                    if not r.entry then r.entry={handle=r.handle,attack=r.attack,bossData=r.mob,bossCircle=true,center=r.center,radius=r.outer,
                        action="parry",name="LifeforceStalks ring",lifeRing=r,timestamped=true} end
                    local e=r.entry;e.impact=os.clock()+eta;e.cancelled=false
                    if not table.find(pending,e) and canQueue(e) then queue(e) end
                elseif r.entry then r.entry.cancelled=true end
            end
        end
        if best then g.alert("LIFE RING / PARRY",string.format("Inward ring arrival: %.2f s",best),.12,3) end
    end
    local function sameTempestHandle(t,handle)
        if not t or typeof(handle)~="Instance" then return false end
        if t.handle==handle then return true end
        local model=mobState.resolve(handle)
        return model~=nil and model==mobState.resolve(t.handle)
    end
    function g.tempestActive(handle)
        local t=g.tempest
        return sameTempestHandle(t,handle) and os.clock()<=t.start+13
    end
    local function spinActive(handle,e)
        return sameTempestHandle(e,handle) and not e.cancelled and os.clock()<=e.impact+.35
    end
    function g.finaleActive(handle) return spinActive(handle,g.finale) end
    function g.lowSpinActive(handle) return spinActive(handle,g.lowSpin) end
    function g.cancelTempest(handle,keepFinal)
        local t=g.tempest
        local e,l=g.finale,g.lowSpin
        local keep=keepFinal and g.finaleActive(handle) and (e.finaleCue or 0)>0
        local keepLow=keepFinal and g.lowSpinActive(handle) and (l.finaleCue or 0)>0
        if sameTempestHandle(t,handle) then
            for _,v in ipairs(t.entries) do if not ((v==e and keep) or (v==l and keepLow)) then v.cancelled=true end end
            g.tempest=nil
        end
        if sameTempestHandle(e,handle) and not keep then e.cancelled=true;g.finale=nil end
        if sameTempestHandle(l,handle) and not keepLow then l.cancelled=true;g.lowSpin=nil end
    end
    function g.tempestSubstep(handle,id)
        if not g.tempestActive(handle) then return false end
        -- Don't swallow a new standalone attack with the same clip after the finale.
        local t=g.tempest
        local last=t.entries[#t.entries]
        if last and (last.responded or os.clock()>last.impact+.12) then return false end
        for _,step in ipairs(t.steps) do if step.clip==id then return true end end
        return false
    end
    function g.startTempest(handle,a,mob,start)
        g.cancelTempest(handle)
        local t={handle=handle,start=start,steps=a.tempest.steps or {},entries={},seen={}}
        g.tempest=t
        local function strike(offset,radius,step,blow)
            local attack=table.clone(a);attack.noAutoParry=false;attack.kind="melee"
            local e={handle=handle,attack=attack,bossData=mob,action="parry",name="SwordTempest",impact=start+offset,
                radius=radius,tempestRadial=radius~=nil,sequenceStart=start,tempestEstimate=true,tempestSequence=true,
                step=step,blow=blow,swingIndex=#t.entries+1,swingCount=13,swingInterval=.35}
            t.entries[#t.entries+1]=e
            if step and t.steps[step].clip=="SwordFrenzy" then e.tempestFrenzy=true end
            if step and t.steps[step].clip=="TempestFinale" then
                e.tempestFinale=true;e.tempestHeight=a.tempest.spin.top;e.bossCircle=true;e.finaleCue=0
                g.finale=e
            elseif step and t.steps[step].clip=="TempestSpinLow" then
                e.tempestLowSpin=true;e.tempestHeight=a.tempest.spin.top;e.bossCircle=true;e.finaleCue=0
                e.tempestHop=t.steps[step].hop.height;g.lowSpin=e
            end
            -- If the explicit circle arrived first, preserve its server warning.
            for _,old in ipairs(previews) do
                if radius and old.handle==handle and old.center and old.name==a.id and math.abs(old.impact-e.impact)<.25 then
                    e.center=old.center;e.groundY=old.groundY;e.follow=old.follow;e.radius=old.radius;e.impact=old.impact;e.tempestEstimate=false;e.tempestRadial=false
                    if e.tempestFinale or e.tempestLowSpin then e.finaleCue=3 end
                    old.cancelled=true;break
                end
            end
            queue(e)
        end
        local d=a.tempest
        if d.crash and positive(d.crash.radius) then strike(d.crash.at,d.crash.radius) end
        for i,step in ipairs(t.steps) do
            for _,blow in ipairs(step.blows or {}) do
                local radius=blow.land and step.leap and positive(step.leap.radius) or (blow.spin and d.spin and positive(d.spin.radius))
                strike(step.at+blow.t,radius or nil,i,blow)
            end
        end
        for i,e in ipairs(t.entries) do
            e.swingCount=#t.entries
            local prev,next=e.impact-(t.entries[i-1] and t.entries[i-1].impact or e.impact-1), (t.entries[i+1] and t.entries[i+1].impact or e.impact+1)-e.impact
            e.swingInterval=math.max(.15,math.min(prev,next))
        end
    end
    -- The final slash can occur after the estimated sequence has drifted or
    -- been cleared. Its own native clip has impact 0.9s, independently of
    -- the initial Tempest windup. Never require the earlier step to survive.
    local function finaleData(handle,low)
        local a,mob=attackOf(handle,"SwordTempest")
        if not a or not a.tempest or not a.tempest.spin then return end
        for _,step in ipairs(a.tempest.steps or {}) do
            if step.clip==(low and "TempestSpinLow" or "TempestFinale") then
                for _,blow in ipairs(step.blows or {}) do
                    if blow.spin and positive(blow.t) then return a,mob,step,blow end
                end
            end
        end
    end
    function g.armFinale(handle,at,source,area,low)
        if not isNerius(handle) or type(at)~="number" or at<os.clock()-.035 or at>os.clock()+4 then return false end
        local a,mob,step,blow=finaleData(handle,low)
        if not a then return false end
        local e=low and g.lowSpin or (not low and g.finale)
        if not sameTempestHandle(e,handle) or e.cancelled then e=nil end
        if e and (e.finaleCue or 0)>source then return true end
        if e and (e.finaleCue or 0)==source and source>=2 and math.abs(e.impact-at)<.20 then return true end
        if e and (e.attempt or e.dispatched or e.responded) then
            -- A genuinely later animation cue can replace a premature estimate;
            -- never re-tap for a duplicate or shift an already confirmed parry.
            if source<2 or (e.finaleCue or 0)>=source or e.responded or at-e.impact<.24 then return true end
            e.attempt=nil;e.dispatched=nil;e.retryAfter=nil
        end
        if not e then
            local attack=table.clone(a);attack.noAutoParry=false;attack.kind="melee"
            e={handle=handle,attack=attack,bossData=mob,bossCircle=true,action="parry",name="SwordTempest",
                tempestFinale=not low,tempestLowSpin=low==true,tempestSequence=true,tempestRadial=true,tempestHeight=a.tempest.spin.top,
                radius=a.tempest.spin.radius,swingCount=13,swingIndex=low and 4 or 13,swingInterval=.35,blow=blow}
            if low then e.tempestHop=step.hop.height;g.lowSpin=e else g.finale=e end
        end
        e.impact=at;e.finaleCue=source;e.tempestEstimate=source<2;e.cancelled=false
        if area then
            e.center=area.center;e.radius=area.radius;e.groundY=area.groundY;e.follow=area.follow;e.tempestRadial=false
        end
        if not table.find(pending,e) and canQueue(e) then queue(e) end
        return true
    end
    function g.finaleClip(handle,options,low)
        if not isNerius(handle) then return end
        local _,_,step,blow=finaleData(handle,low)
        if not step then return end
        options=type(options)=="table" and options or {}
        if options.loop then return end
        if options.after then
            -- Deferred clips start at the end of the prior animation; retain
            -- the frenzy-rebased deadline rather than treating receipt as start.
            local e=low and g.lowSpin or (not low and g.finale)
            if spinActive(handle,e) then g.armFinale(handle,e.impact,1,nil,low) end
            return
        end
        local target=(step.from or 0)+blow.t
        local dt=target-(tonumber(options.from) or 0)
        local knots=options.knots
        if type(knots)=="table" and #knots>0 then
            local prev=knots[1]
            if type(prev)=="table" and type(prev.real)=="number" and type(prev.clip)=="number" then
                dt=prev.real+math.max(0,target-prev.clip)
                for i=2,#knots do
                    local k=knots[i]
                    if type(k)~="table" or type(k.real)~="number" or type(k.clip)~="number" then break end
                    if target<=k.clip and k.clip>prev.clip then
                        dt=prev.real+math.clamp((target-prev.clip)/(k.clip-prev.clip),0,1)*(k.real-prev.real);break
                    end
                    prev=k;dt=prev.real+target-prev.clip
                end
            end
        end
        if dt<-.035 or dt>3 then return end
        if g.armFinale(handle,os.clock()+math.max(0,dt),2,nil,low) then
            g.alert(low and "TEMPEST / FIRST SPIN" or "TEMPEST / FINAL SLASH","Parry the spinning AoE",math.max(.35,dt+.35),3)
        end
    end
    -- Carry a measured timing correction into later estimates only. Explicit
    -- circles and clips stay authoritative even if packets arrive out of order.
    function g.shiftTempest(t,step,shift,now)
        if math.abs(shift)<.005 then return end
        for _,e in ipairs(t.entries) do
            if e.step and e.step>step and e.tempestEstimate and (e.finaleCue or 0)==0 and not t.seen[e.step]
                and not (e.cancelled or e.responded or e.dispatched or e.attempt) and e.impact>now then
                e.impact=e.impact+shift
            end
        end
    end
    function g.tempestClip(handle,clip,options)
        if clip=="TempestFinale" or clip=="TempestSpinLow" then g.finaleClip(handle,options,clip=="TempestSpinLow");return end
        if not g.tempestActive(handle) or type(clip)~="string" then return end
        options=type(options)=="table" and options or {}
        if options.after or options.loop then return end
        local t=g.tempest
        local now=os.clock()
        local index,dist
        for i,step in ipairs(t.steps) do
            local d=math.abs(now-(t.start+step.at+(t.drift or 0)))
            if step.clip==clip and not t.seen[i] and d<1.25 and (not dist or d<dist) then index=i;dist=d end
        end
        if not index then return end
        t.seen[index]=true
        local step=t.steps[index]
        if index>(t.latest or 0) then
            local drift=math.clamp(now-t.start-step.at,-.65,.65)
            g.shiftTempest(t,index,drift-(t.drift or 0),now)
            t.drift=drift;t.latest=index
        end
        if clip=="SwordFrenzy" then
            -- Rebase the final estimate to the last real animation start, even
            -- if the initial telegraph clock drifted across the three leaps.
            local _,_,final,blow=finaleData(handle)
            if final then g.armFinale(handle,now+final.at-step.at+blow.t,1) end
        elseif clip=="SwordBackslash" then
            local _,_,spin,blow=finaleData(handle,true)
            if spin then g.armFinale(handle,now+spin.at-step.at+blow.t,1,nil,true) end
        end
        for _,e in ipairs(t.entries) do
            if e.step==index and e.tempestEstimate and not (e.cancelled or e.attempt or e.dispatched or e.responded) then
                local target=(step.from or 0)+e.blow.t
                local dt=target-(tonumber(options.from) or step.from or 0)
                if type(options.knots)=="table" and #options.knots>0 then
                    local last=options.knots[1]
                    if type(last)=="table" and type(last.clip)=="number" and type(last.real)=="number" then
                        dt=math.max(0,last.real+target-last.clip)
                        for i=2,#options.knots do
                            local k=options.knots[i]
                            if type(k)~="table" or type(k.clip)~="number" or type(k.real)~="number" then break end
                            if target<=k.clip and k.clip>last.clip then
                                dt=last.real+math.clamp((target-last.clip)/(k.clip-last.clip),0,1)*(k.real-last.real);break
                            end
                            last=k;dt=last.real+target-last.clip
                        end
                    end
                end
                if dt>=-.02 and dt<=3 then
                    e.impact=now+math.max(0,dt)
                    if not table.find(pending,e) and canQueue(e) then queue(e) end
                else
                    e.cancelled=true
                end
            end
        end
    end
    function g.tempestArea(entry)
        local low=g.lowSpin
        if entry.name=="TempestSpinLow" or (g.lowSpinActive(entry.handle) and math.abs(entry.radius-low.radius)<5 and math.abs(entry.impact-low.impact)<.45) then
            return g.armFinale(entry.handle,entry.impact,3,entry,true)
        end
        local finale=g.finale
        if entry.name=="TempestFinale" or (g.finaleActive(entry.handle) and math.abs(entry.radius-finale.radius)<5 and math.abs(entry.impact-finale.impact)<.55) then
            return g.armFinale(entry.handle,entry.impact,3,entry)
        end
        if not g.tempestActive(entry.handle) then return false end
        local best,gap
        for _,e in ipairs(g.tempest.entries) do
            local d=math.abs(e.impact-entry.impact)
            local step=g.tempest.steps[e.step]
            if (entry.name=="SwordTempest" or (step and step.clip==entry.name)) and not e.cancelled
                and (e.tempestRadial or e.center) and d<.35 and (not gap or d<gap) then best=e;gap=d end
        end
        if not best then return false end
        if not (best.attempt or best.dispatched or best.responded) then
            best.center=entry.center;best.groundY=entry.groundY;best.follow=entry.follow;best.radius=entry.radius
            best.impact=entry.impact;best.tempestRadial=false;best.tempestEstimate=false
            if not table.find(pending,best) and canQueue(best) then queue(best) end
        end
        return true
    end
    function g.sproutEvent(kind,center,radius,height,starts,rise,stay)
        if not inEncounter() or typeof(center)~="Vector3" or not positive(radius) then return end
        local sprouts=sprintState.neriusSprouts
        if kind=="SproutSink" then
            for i=#sprouts,1,-1 do if (sprouts[i].center-center).Magnitude<2 and math.abs(sprouts[i].radius-radius)<1 then table.remove(sprouts,i) end end
            return
        end
        if not positive(height) or height>20 or radius>30 or type(starts)~="number" then return end
        local a=data.NeriusTheEvilTreant
        local known=false
        for _,v in pairs(a and a.attacks or {}) do
            if v.sprout and math.abs(height-v.sprout.height)<1 then known=true;break end
        end
        if not known then return end
        local root=getRoot()
        if not root or (root.Position-center).Magnitude>200 then return end
        local duration=math.clamp(tonumber(stay) or 8,0,15)
        for _,p in ipairs(sprouts) do if math.abs(p.starts-starts)<.025 and (p.center-center).Magnitude<.5 then return end end
        if #sprouts>=48 then table.remove(sprouts,1) end
        table.insert(sprouts,{center=center,radius=radius,height=height,starts=starts,rise=math.clamp(tonumber(rise) or .22,.05,2),ends=starts+duration})
    end
    function g.event(kind,...)
        local handle=...
        if not isNerius(handle) then return end
        if kind=="PoisonWave" then
            local _,pose,_,w,_,starts,reach=...
            if typeof(pose)~="CFrame" or type(starts)~="number" or type(w)~="table" then return end
            local a,mob=attackOf(handle,"SwordWhirl")
            if a then g.wave(handle,a,mob,flatPose(pose),w,os.clock()+starts-workspace:GetServerTimeNow(),reach,false) end
        elseif kind=="SpinCharge" then
            local _,center,starts,finish=...
            if typeof(center)~="Vector3" or type(starts)~="number" or type(finish)~="number" or finish<starts then return end
            local a,mob=attackOf(handle,"SwordSpin")
            if a and a.detonate then
                local d=a.detonate
                g.phase(handle,a,mob,{kind="band",pose=CFrame.new(center),radius=d.radius,band=d.band,top=d.height+5},os.clock()+finish-workspace:GetServerTimeNow())
            end
        elseif kind=="GrowthStart" or kind=="GrowthEnd" then
            growthEvent(kind,...)
        elseif kind=="EnsnareChase" then
            g.snareChase(...)
        elseif kind=="VineSpin" then
            -- Match the exported FX event: handle, center, initial angle,
            -- server start, vine parameters, length, rotation direction.
            local _,center,angle,starts,v,length,direction=...
            if typeof(center)~="Vector3" or type(angle)~="number" or type(starts)~="number" or type(v)~="table" or not positive(length) then return end
            if not (positive(v.count) and v.count<=12 and v.count%1==0 and positive(v.grow) and positive(v.spin) and positive(v.retract) and positive(v.start) and positive(v.accel) and positive(v.width) and positive(v.inner) and type(v.bend)=="number") then return end
            if g.vine and g.vine.handle==handle and g.vine.starts==starts then return end
            g.vine={handle=handle,center=center,angle=angle,starts=starts,v=v,length=length,dir=direction==-1 and -1 or 1,sent={}}
            g.alert("ROTATING VINES","Accelerating sequence - keep weapon drawn",2,2)
        elseif kind=="VineSpinEnd" then
            if g.vine and g.vine.handle==handle then g.vine=nil end
        elseif kind=="NeriusRing" then
            local _,center,starts,speed,reach,band,_,_,style,arm=...
            if type(style)=="string" and style~="pulse" and style~="slam" then return end
            if typeof(center)~="Vector3" or not positive(speed) or not positive(reach) or not positive(band) or type(starts)~="number" then return end
            for _,r in ipairs(g.rings) do
                if r.handle==handle and math.abs(r.starts-starts)<.015 and (r.center-center).Magnitude<.25 then return end
            end
            if #g.rings>=32 then table.remove(g.rings,1) end
            local pulse=style=="pulse"
            local a=pulse and attackOf(handle,"HeartbeatPulse")
            local arming=pulse and math.clamp(tonumber(arm) or (a and a.rings and a.rings.arm) or .5,0,3) or 0
            table.insert(g.rings,{handle=handle,center=center,starts=starts,speed=speed,reach=reach,band=band,pulse=pulse,arm=arming})
        elseif kind=="BrandVeins" or kind=="RotTide" or kind=="RootSweep" then
            g.alert("WATCH THE GROUND","Moving hazard - use manual movement",2.5,2)
        elseif kind=="NeriusLifeRing" then
            g.lifeEvent(...)
        elseif kind=="NeriusLifeRingsEnd" then
            for i=#g.lifeRings,1,-1 do
                if g.lifeRings[i].handle==handle then
                    if g.lifeRings[i].entry then g.lifeRings[i].entry.cancelled=true end
                    table.remove(g.lifeRings,i)
                end
            end
        end
    end
    -- Use the same angular acceleration and radius-dependent bend as NeriusFXClient.
    -- This predicts center-line crossings, not authoritative server hitboxes.
    function g.vineDefense(root,now,away,own)
        local e=g.vine
        if not e then return false end
        local v=e.v
        local serverNow=workspace:GetServerTimeNow()
        if not isNerius(e.handle) or serverNow>e.starts+v.grow+v.spin then g.vine=nil;return false end
        if not autoParry or away or (not sprintState.combatFocus() and not backgroundParry) then return false end
        local lead=leadFor("parry",true)
        if smoothedPing and now-lastGoodPing<=3 then lead=math.max(.02,lead-smoothedPing*.5) end
        local p=root.Position-e.center
        local vel=root.AssemblyLinearVelocity
        local spacing=2*math.pi/v.count
        local function phase(offset)
            local elapsed=serverNow+offset-e.starts
            if elapsed<v.grow or elapsed>v.grow+v.spin then return nil end
            local x,z=p.X+vel.X*offset,p.Z+vel.Z*offset
            local r=math.sqrt(x*x+z*z)
            if r<v.inner or r>e.length or math.abs(p.Y+vel.Y*offset)>12 then return nil end
            local t=elapsed-v.grow
            local rate=v.start+v.accel*t
            local angle=e.angle+e.dir*(v.start*t+v.accel*t*t/2-v.bend*rate*math.min(r/e.length,1)^2)
            return e.dir*(math.atan2(x,z)-angle)/spacing, math.asin(math.min(.85,(v.width*.5)/r))/spacing
        end
        local a,edge=phase(0)
        if not a then return false end
        local crossing=nil
        local previous=a
        local previousEdge=edge
        for i=1,math.ceil(math.min(lead+(own and own.fn and .17 or .10),.6)/.01) do
            local offset=i*.01
            local q,w=phase(offset)
            if not q then break end
            -- Unwrap atan2 across its branch cut before testing the next spoke.
            local delta=q-previous
            if delta~=delta or math.abs(delta)==math.huge then return false end
            if delta>v.count/2 then q=q-v.count*math.ceil((delta-v.count/2)/v.count)
            elseif delta< -v.count/2 then q=q+v.count*math.ceil((-delta-v.count/2)/v.count) end
            local boundary,oldGap,newGap
            if q<previous then
                boundary=math.floor(previous-previousEdge)+w
                oldGap=previous-(boundary-w+previousEdge);newGap=q-boundary
            elseif q>previous then
                boundary=math.ceil(previous+previousEdge)-w
                oldGap=(boundary+w-previousEdge)-previous;newGap=boundary-q
            end
            if oldGap and oldGap>0 and newGap<=0 then
                local eta=offset-.01+.01*oldGap/math.max(oldGap-newGap,1e-6)
                local id=math.floor((serverNow+eta-e.starts)*20+.5)
                crossing={eta=eta,id=id};break
            end
            previous=q;previousEdge=w
        end
        if not crossing then return false end
        g.alert("VINES / PARRY",string.format("Next sweep: %.2f s",crossing.eta),.15,3)
        local native=feintState.defense(now)
        local ready=feintState.readyAt("parry",native)
        if now-lastAction<.12 or ready>now+math.max(0,crossing.eta-lead) then return false end
        if own and own.busy then
            if own.fn and crossing.eta<=lead+.14 and now-feintState.attempt>.10 then
                feintState.attempt=now
                local ok,err=pcall(own.fn)
                if not ok then message("Auto Feint failed: "..tostring(err)) end
                return true
            end
            return false
        end
        if crossing.eta>lead or ready>now then return false end
        -- Absolute crossing time deduplication tolerates small prediction changes.
        local elapsed=math.max(0,serverNow+crossing.eta-e.starts-v.grow)
        local spacingTime=spacing/math.max(v.start+v.accel*elapsed,.01)
        local dedup=math.clamp(spacingTime*.42,.075,.18)
        for id,at in pairs(e.sent) do
            if at<serverNow-1 then e.sent[id]=nil
            elseif math.abs(serverNow+crossing.eta-at)<dedup then return false end
        end
        if tap(parryKey) then
            e.sent[crossing.id]=serverNow+crossing.eta
            lastAction=now;lastParry=now
            message("Parry: VineSpin")
            return true
        end
        return false
    end
    connect(player.CharacterAdded,reset)
    connect(player:GetAttributeChangedSignal("BossFight"),reset)
    connect(Run.Heartbeat,function()
        if not inEncounter() or not (autoParry or autoDodge) then reset();return end
        local root=getRoot();if not root then reset();return end
        local now=workspace:GetServerTimeNow()
        trackGrowth(root,now)
        g.trackSnare(now)
        g.trackLife(root,now)
        if g.tempest and (not isNerius(g.tempest.handle) or os.clock()>g.tempest.start+13) then g.cancelTempest(g.tempest.handle,true) end
        if g.finale and (not isNerius(g.finale.handle) or os.clock()>g.finale.impact+.5) then g.finale.cancelled=true;g.finale=nil end
        if g.lowSpin then
            local e=g.lowSpin
            if not isNerius(e.handle) or os.clock()>e.impact+.5 then e.cancelled=true;g.lowSpin=nil
            elseif os.clock()>=e.impact-.85 and os.clock()<=e.impact-.24 then
                local pose=rawPose(e.handle)
                local base=pose and bossStrikePose(e,pose,e.tempestHeight)
                if base then
                    local bottom=base.Position.Y-e.tempestHeight*.5
                    e.lowSpinGround=math.min(e.lowSpinGround or bottom,bottom)
                end
            end
        end
        for i=#sprintState.neriusSprouts,1,-1 do if now>sprintState.neriusSprouts[i].ends then table.remove(sprintState.neriusSprouts,i) end end
        local nextAt,nextPulse=nil,false
        for i=#g.rings,1,-1 do
            local r=g.rings[i]
            local radius=(now-r.starts)*r.speed
            r.approaching=false
            if not r.handle.Parent or r.handle:GetAttribute("Dead")==true or radius>r.reach+r.band then table.remove(g.rings,i)
            else
                local delta=root.Position-r.center
                local horizontal=Vector3.new(delta.X,0,delta.Z)
                if horizontal.Magnitude<=r.reach+r.band and math.abs(delta.Y)<20 then
                    local velocity=root.AssemblyLinearVelocity
                    local radial=horizontal.Magnitude>.1 and velocity:Dot(horizontal.Unit) or 0
                    local closing=r.speed-radial
                    if closing>1 then
                        local eta=(horizontal.Magnitude-radius-r.band/2-1)/closing
                        local endEta=(horizontal.Magnitude-radius+r.band/2+1)/closing
                        local armAt=r.starts+(r.arm or 0)-now
                        -- Inside the inner safe zone, the band has already passed before it arms.
                        local contact=math.max(0,eta,armAt)
                        if contact<=.8 and endEta>=contact then
                            if not nextAt or contact<nextAt then nextAt=contact;nextPulse=r.pulse end
                            if eta>=-.035 or (not r.pulse and endEta>=0) or (r.pulse and endEta>=contact) then
                                r.approaching=true
                                local impact=os.clock()+contact
                                if r.entry and not r.entry.attempt and not r.entry.dispatched and not r.entry.responded then
                                    r.entry.impact=impact
                                    if not table.find(pending,r.entry) and canQueue(r.entry) then queue(r.entry) end
                                elseif not r.entry then
                                    -- NeriusRing carries actual speed and origin for both slam types.
                                    local id=r.pulse and "HeartbeatPulse" or "TwoHandSlam"
                                    if not r.pulse then
                                        local roof=attackOf(r.handle,"RoofClimb")
                                        local drop=roof and roof.roof and roof.roof.drop
                                        if drop and drop.rings and drop.rings.speed==r.speed then id="RoofClimb" end
                                    end
                                    local a,mob=attackOf(r.handle,id)
                                    if a and mob then
                                        local e={handle=r.handle,attack=a,bossData=mob,bossCircle=true,center=r.center,radius=r.reach,
                                            action="parry",name=r.pulse and id or (id.." wave"),impact=impact,pulseRing=r,timestamped=true}
                                        if canQueue(e) then r.entry=e;queue(e) end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        if nextAt then
            if nextPulse then
                g.alert("PULSE / PARRY",string.format("Ring arrival: %.2f s / dodge fallback",math.max(0,nextAt)),.12,3)
            else
                g.alert(autoParry and "SHOCKWAVE / PARRY" or "SHOCKWAVE",string.format("Ring arrival: %.2f s",math.max(0,nextAt)),.12,3)
            end
        elseif os.clock()>g.alertUntil then card.Visible=false;g.priority=0 end
    end)
end)(neriusGuide)
-- Whirl uses current handle samples. MobState.velocityOf follows the rendered
-- pose 160 ms behind them, which can still point away after a deflection.
function sprintState.sampleWhirl(e,now)
    if e.sampleFrame==now or not (e.handle and e.handle.Parent) then return end
    e.sampleFrame=now
    local pose=rawPose(e.handle)
    if not pose then return end
    local p=pose.Position
    local last=e.samplePos
    if last then
        local d=Vector3.new(p.X-last.X,0,p.Z-last.Z)
        if d.Magnitude<.015 then return end
        local dt=now-e.sampleAt
        local speed=e.attack.whirl.speed
        local bounce=e.attack.whirl.bounce
        local cap=math.max(speed,tonumber(bounce and bounce.speed) or speed)
        if dt>=.004 and dt<=.2 and d.Magnitude<=cap*dt+2 then
            local measured=math.min(cap,d.Magnitude/dt)
            local prior=e.spinVelocity
            local same=prior and prior.Magnitude>.1 and prior.Unit:Dot(d.Unit)>.75
            -- A single batched update must not create a high-speed incoming leg.
            -- Discard the outbound direction immediately when the boss reverses.
            if same then measured=math.min(measured,prior.Magnitude*.35+measured*.65)
            else measured=math.min(measured,speed) end
            e.spinVelocity=d.Unit*measured
            e.spinSampleGap=dt
        else
            e.spinVelocity=nil
        end
    end
    e.sampleAt=now;e.samplePos=p
end
function sprintState.spinContact(e,root,now)
    local w=e.attack.whirl
    local endAt=e.impact+e.duration
    if now>endAt or now+.65<e.impact then return nil end
    local retry=e.retryUntil and now<=e.retryUntil
    if not retry then
        e.retryUntil=nil;e.retryAfter=nil
        if now<(e.nextTry or -math.huge) then return nil end
    end
    sprintState.sampleWhirl(e,now)
    -- Opening circle is active before a travel vector exists.
    if now<=e.impact+.04 and (e.windupCenter or e.samplePos) then
        local center=e.windupCenter or e.samplePos
        local _,base=geometry(e,true)
        local dy=math.abs(root.Position.Y-(base and base.Position.Y or center.Y))
        local limit=base and w.top*.5+root.Size.Y*.5 or w.top
        local pad=math.clamp(math.max(root.Size.X,root.Size.Z)*.5,.25,1.5)
        local r=(e.windupRadius or w.radius)+pad
        local d=root.Position-center
        local p=d+root.AssemblyLinearVelocity*math.clamp(e.impact-now,0,.15)
        if dy<=limit and math.min(d.X*d.X+d.Z*d.Z,p.X*p.X+p.Z*p.Z)<=r*r then
            return math.max(now,e.impact)
        end
    end
    if not e.samplePos then return nil end
    local d=root.Position-e.samplePos
    local _,base=geometry(e,true)
    if base then
        if math.abs(root.Position.Y-base.Position.Y)>w.top*.5+root.Size.Y*.5 then return nil end
    elseif math.abs(d.Y)>w.top then return nil end
    local rel=Vector3.new(d.X,0,d.Z)
    local pv=root.AssemblyLinearVelocity
    pv=Vector3.new(pv.X,0,pv.Z)
    if pv.Magnitude>90 then pv=Vector3.zero end
    local start=math.max(e.impact,now)
    local delay=start-now
    local radius=w.radius+math.clamp(root.Size.X*.25,.25,.75)
    local age=now-e.sampleAt
    local fresh=math.clamp((e.spinSampleGap or .05)*1.6,.045,.105)
    local moving=e.spinVelocity and age<=fresh and e.sampleAt>=e.impact-.015
    local velocity=moving and e.spinVelocity or Vector3.zero
    if moving then
        -- Extrapolate the inbound leg once. The scheduler covers outbound latency.
        local inbound=smoothedPing and now-lastGoodPing<=3 and smoothedPing*.5 or 0
        rel=rel-velocity*math.min(.10,age+inbound,math.max(0,now-e.impact))
    end
    if rel.Magnitude<=radius and delay<=.2 then return start end
    rel=rel+pv*delay
    if rel.Magnitude<=radius then return start end
    -- Outside the radius, require observed closing motion from either side.
    local v=pv-velocity
    local vv=v:Dot(v)
    local dot=rel:Dot(v)
    if vv<.001 or dot>=0 then return nil end
    local disc=dot*dot-vv*(rel:Dot(rel)-radius*radius)
    if disc<0 then return nil end
    local contact=start+(-dot-math.sqrt(disc))/vv
    if contact<=math.min(now+.65,endAt) then return contact end
    return nil
end
function sprintState.spinLead(e,at,now)
    local window=math.max(.02,tonumber(cfg.Block.parryWindow) or .2)
    local ping=smoothedPing and now-lastGoodPing<=3 and smoothedPing or 0
    -- Keep the tap near the middle of the actual window. Only a provisional
    -- windup has both network legs outstanding; live motion is extrapolated.
    local inbound=e.provisional and at and at<=e.impact+.11 and ping*.5 or 0
    local opening=at and at<=e.impact+.04
    return window*(opening and .45 or .29)+math.min(window*.10,frameTime*.6+jitter*.2)+ping*.5+inbound
end
function sprintState.whirlWarning(handle,a,mob,at,center,radius,follow)
    local model=mobState.resolve(handle)
    local e
    for _,old in ipairs(previews) do
        if old.special=="whirl" and not old.cancelled and old.handle
            and (old.handle==handle or (model and mobState.resolve(old.handle)==model))
            and math.abs(old.impact-at)<1 then e=old;break end
    end
    if not e then
        e={handle=handle,attack=a,bossData=mob,action="parry",name="Whirl",special="whirl",
            impact=at,duration=math.min(tonumber(a.whirl.time) or 8,15),charge=true,
            chargeStarted=true,contact=sprintState.spinContact,provisional=true}
    end
    if center and e.provisional and not (e.attempt or e.spinDeadline) then
        e.impact=at;e.windupRadius=radius
        if not follow then e.windupCenter=center end
    end
    if not table.find(pending,e) then queue(e) end
    return e
end
local function indolentContact(entry,root,t)
    if entry.special=="whirl" then return sprintState.spinContact(entry,root,t) end
    if t>entry.impact+entry.duration+.035 or t<(entry.nextTry or -math.huge) then return nil end
    local shape,cf,size=geometry(entry,true)
    if not shape then return nil end
    local from=math.max(t,entry.impact)
    local untilTime=math.min(t+.65,entry.impact+entry.duration)
    if from>untilTime then return nil end
    local pose=flatPose(rawPose(entry.handle))
    if not pose then return nil end
    local velocity=pose.LookVector*entry.attack.roll.speed
    local pv=root.AssemblyLinearVelocity
    if pv.Magnitude>90 then pv=Vector3.zero end
    local function hits(when)
        local travel=math.max(0,when-math.max(t,entry.impact))
        local pos=root.Position+pv*(when-t)-velocity*travel
        return inside(shape,cf,size,root,pos)
    end
    local steps=math.max(1,math.ceil((untilTime-from)/.025))
    for i=0,steps do
        local when=from+(untilTime-from)*i/steps
        if hits(when) then return when end
    end
    return nil
end
-- Only these three encounters use this timeline. Keep each cast tied to
-- its replicated handle so two nearby bosses cannot retime one another.
sprintState.encounter={}
;(function(g)
    local casts=setmetatable({},{__mode="k"})
    local function key(h) return mobState.handleOf(h) or h end
    local function active(h)
        if typeof(h)~="Instance" then return nil end
        local c=casts[key(h)]
        if c and os.clock()<=c.untilAt then return c end
    end
    function g.cancel(h,keep)
        local c=active(h)
        if c and not keep then
            for _,e in ipairs(c.entries) do e.cancelled=true end
            casts[key(h)]=nil
        end
    end
    local function add(c,at,p)
        local a=c.attack
        local e={handle=c.handle,name=a.id,attack=a,mobData=c.mob,bossData=c.mob,
            action=(p.dodge or a.parryable==false or a.unparryable) and "dodge" or "parry",
            encounter=true,duration=p.sweep and .4 or nil,pattern=p,impact=at,baseTime=at,swingCount=p.count or 1,
            swingInterval=p.gap or .45,timestamped=p.synced}
        c.untilAt=math.max(c.untilAt,at+2)
        table.insert(c.entries,e)
        queue(e)
        return e
    end
    local function regina(c,start)
        local t=c.attack.tempest
        local crash=t.crash
        c.start=start
        c.land=add(c,start+crash.at,{radius=crash.radius,count=#t.steps+1})
        for _,step in ipairs(t.steps) do
            for _,b in ipairs(step.blows or {}) do
                add(c,start+step.at+b.t,{step=step,delay=b.t,radius=step.leap and step.leap.radius,
                    range=c.attack.range,width=c.attack.width,count=#t.steps+1})
            end
        end
    end
    function g.clip(h,id,options)
        local c=active(h)
        if not c or not c.land or (type(options)=="table" and (options.loop or options.after)) then return end
        local now=os.clock()
        local closest,dist=nil,.45
        for _,e in ipairs(c.entries) do
            local p=e.pattern
            if p.step and p.step.clip==id and not p.seen and not p.center and not e.responded then
                local d=math.abs(now+p.delay-e.impact)
                if d<dist then closest=e;dist=d end
            end
        end
        if closest then
            closest.pattern.seen=true
            if not closest.attempt and not closest.dispatched then closest.impact=now+closest.pattern.delay end
        end
    end
    local function rings(c,at,center)
        local r=c.attack.rings
        if not r or not positive(r.speed) then return end
        if c.ring then c.ring.cancelled=true end
        c.ring=add(c,at,{ring=r,center=center})
        c.ring.duration=r.reach/r.speed+.15
    end
    function g.tell(h,a,mob,at)
        if not mob or not a then return end
        local id=a.id
        local spider=mob.id=="NephilaRegina"
        local deer=mob.id=="Rednose"
        local nick=mob.id=="NicholasTheRenegade"
        if not (spider or deer or nick) then return end
        local old=active(h)
        if old and old.land and os.clock()<old.start+9.4 then
            for _,step in ipairs(old.attack.tempest.steps) do
                if step.clip==id then return true end
            end
        end
        if old and old.attack.id==id and math.abs(old.at-at)<(old.land and .65 or .12) then return true end
        if old and old.land then g.cancel(h,false) end
        if a.deathblow then casts[key(h)]=nil;return false end
        local c={handle=h,attack=a,mob=mob,entries={},at=at,untilAt=at+2}
        casts[key(h)]=c
        if spider and id=="VenomTempest" and a.tempest then
            regina(c,at)
        elseif deer and id=="AntlerVolley" then
            c.needle=add(c,at,{needle=true})
            c.needle.duration=1.3
        elseif deer and id=="GuidingLight" then
            add(c,at,{range=a.maxRange+4,width=10,dodge=true})
        elseif deer and id=="JingleHex" then
            rings(c,at)
        elseif deer and id=="SkyStomp" then
            add(c,at,{radius=a.radius})
            rings(c,at)
        elseif nick and a.gust then
            add(c,at,{radius=a.gust.radius,range=a.gust.range,angle=a.gust.angle,dodge=true})
        elseif nick and a.grasp then
            add(c,at,{range=a.grasp.range,width=a.grasp.width,dodge=true})
        elseif nick and a.breath then
            local b=a.breath
            local gap=b.hitEvery or b.every
            for i=0,math.ceil(b.time/gap)-1 do
                add(c,at+i*gap,{range=b.range,angle=b.angle,dodge=true,breath=true})
            end
        elseif nick and a.maul then
            local m=a.maul
            add(c,at,{range=m.range,width=m.chopWidth})
            add(c,at,{crack=m}).duration=m.length/m.speed
        elseif nick and a.stomps then
            -- Only the first stomp is guaranteed. Stomps event gives actual count.
            add(c,at,{radius=a.stomps.radius,stomp=true})
        elseif nick and a.blows then
            for _,b in ipairs(a.blows) do
                add(c,at+b.t,{radius=b.r,offset=b,count=#a.blows,gap=.75})
            end
        elseif (nick or deer) and a.kind=="aoe" and (a.centered or a.at) then
            add(c,at,{radius=a.radius,offset=a.at,sweep=a.sweep})
        elseif nick and (a.toss or a.icicles or a.ring) then
            -- Only react to actual flight paths or assigned circles.
        else casts[key(h)]=nil;return false end
        -- A circle can be delivered before its named windup.
        for i=#previews,1,-1 do
            local e=previews[i]
            if e.center and e.handle and key(e.handle)==key(h) and (not e.name or e.name==id)
                and not e.cancelled and e.impact>os.clock() and not e.attempt and not e.dispatched
                and g.area(h,id,e.center,e.radius,e.impact,e.follow) then e.cancelled=true end
        end
        return true
    end
    function g.purple(h,mob,id,color,center,radius,at,follow)
        if not mob or mob.id~="NephilaRegina" or (id and id~="VenomTempest" and id~="JumpSlamFinal") then return false end
        local c=active(h)
        if c and c.land then return g.area(h,id,center,radius,at,follow) end
        local a=attackOf(h,"VenomTempest")
        local crash=a and a.tempest and a.tempest.crash
        if not crash or math.abs(crash.radius-radius)>1 then return false end
        if id~="VenomTempest" then
            if typeof(color)~="Color3" or not crash.color then return false end
            local target=crash.color
            if math.abs(color.R-target.R)+math.abs(color.G-target.G)+math.abs(color.B-target.B)>.18 then return false end
        end
        g.tell(h,a,mob,at-crash.at)
        return g.area(h,"VenomTempest",center,radius,at,follow)
    end
    function g.area(h,id,center,radius,at,follow)
        local c=active(h)
        if not c then return false end
        if c.land then
            if id and id~="VenomTempest" and id~="JumpSlamFinal" then return false end
            local land=c.land
            for _,e in ipairs(c.entries) do
                if e.pattern.radius and math.abs(at-e.impact)<math.abs(at-land.impact) then land=e end
            end
            if math.abs(land.impact-at)>1.1 then return false end
            local shift=at-land.impact
            for _,e in ipairs(c.entries) do
                if e.impact>land.impact and not e.pattern.seen and not e.pattern.center then e.impact=e.impact+shift end
            end
            land.impact=at;land.pattern.center=center;land.pattern.radius=radius;land.pattern.follow=follow
            return true
        end
        if id and c.attack.id~=id then return false end
        local best,dist=nil,.48
        for _,e in ipairs(c.entries) do
            local p=e.pattern
            if not e.cancelled and not p.ring and not p.crack and not p.breath and not p.axe and not p.center then
                local d=math.abs(e.impact-at)
                if d<dist then best=e;dist=d end
            end
            if not e.cancelled and p.center and math.abs(e.impact-at)<.09 and (center-p.center).Magnitude<1 then return true end
        end
        if best then
            best.impact=at;best.baseTime=at
            best.pattern={center=center,radius=radius,follow=follow,sweep=best.pattern.sweep}
        else
            add(c,at,{center=center,radius=radius,follow=follow})
        end
        if c.attack.id=="SkyStomp" then rings(c,at,center) end
        return true
    end
    function g.event(kind,h,start,b,d,f,j,k)
        local c=active(h)
        if not c then return end
        local now=os.clock()
        local a=c.attack
        if kind=="NPCSwing" then
            if c.needle and c.needle.pattern.needle and math.abs(c.at-now)<.35 and not c.released then
                c.released=true;c.needle.baseTime=now
            end
            return
        end
        if c.mob.id~="NicholasTheRenegade" then return end
        if kind=="NicholasBreathEnd" then
            if a.breath then g.cancel(h,false) end
            return
        end
        if kind=="NicholasAxeFrozen" and typeof(start)=="Vector3" and c.back then
            c.back.pattern.destination=start
            return
        end
        if type(start)~="number" then return end
        local at=now+start-workspace:GetServerTimeNow()
        if math.abs(at-now)>10 then return end
        if kind=="NicholasGust" and a.gust then
            for _,e in ipairs(c.entries) do
                if not e.attempt and not e.dispatched then e.impact=at;e.timestamped=true end
            end
        elseif kind=="NicholasStomps" and a.stomps and positive(b) and positive(d) and positive(f) then
            for _,e in ipairs(c.entries) do
                if e.pattern.stomp and not e.attempt and not e.dispatched then e.cancelled=true end
            end
            for i=1,math.min(b,a.stomps.most) do
                add(c,at+(i-1)*d,{radius=f,stomp=true,count=b,gap=d,synced=true})
            end
        elseif kind=="NicholasCrack" and a.maul and typeof(b)=="Vector3" and typeof(d)=="Vector3" and d.Magnitude>.01 and positive(f) and positive(j) and positive(k) then
            for _,e in ipairs(c.entries) do
                if e.pattern.crack then
                    e.pattern={crack={lead=0,length=f,speed=j,width=k},origin=CFrame.lookAt(b,b+d),synced=true}
                    e.timestamped=true;e.baseTime=at;e.impact=at;e.duration=f/j
                end
            end
        elseif kind=="NicholasAxeToss" and a.toss and typeof(b)=="Vector3" and typeof(d)=="Vector3" and positive(f) and type(j)=="number" and positive(k) then
            add(c,at,{axe=true,from=b,destination=d,travel=f,synced=true}).duration=f
            c.back=add(c,at+f+j,{axe=true,from=d,travel=k,back=true,synced=true})
            c.back.duration=k
        elseif kind=="NicholasWhiteout" and a.ring and typeof(b)=="Vector3" and positive(d) and positive(f) and positive(j) and positive(k) then
            add(c,at,{center=b,ring={inner=d,reach=f,speed=(f-d)/j,band=a.ring.band},synced=true}).duration=j
        end
    end
    function g.icicles(h,points,stamp,radius)
        local c=active(h)
        if not c or not c.attack.icicles or type(points)~="table" or type(stamp)~="number" or not positive(radius) then return end
        local now=os.clock()
        local at=now+stamp-workspace:GetServerTimeNow()
        if at<now or at>now+6 then return end
        for i,v in ipairs(points) do
            if i>32 then break end
            if typeof(v)=="Vector3" then g.area(h,c.attack.id,v,radius,at) end
        end
    end
    -- AntlerVolley exports its windup but no flight speed. Estimate the
    -- first contact, then refine seconds/stud using same-cast feedback.
    local flight=.009
    function g.feedback(h,now)
        local c=active(h)
        local e=c and c.needle
        if not e or c.measured or not e.pattern.needle or not e.pattern.distance then return end
        local elapsed=now-e.baseTime
        if elapsed<0 or elapsed>1 or e.pattern.distance<6 then return end
        c.measured=true
        flight=flight*.35+math.clamp(elapsed/e.pattern.distance,0,.026)*.65
        e.responded=true
    end
    function g.update(e,root,now)
        local p=e.pattern
        if not p or e.attempt or e.responded or e.dispatched then return end
        e.inPath=false
        if not root or e.cancelled or not e.handle.Parent then return end
        local cf=p.origin or flatPose(rawPose(e.handle))
        if not cf then return end
        local pos=root.Position
        local height=math.max(18,(tonumber(e.mobData.hipHeight) or 0)+14)
        local q=cf:PointToObjectSpace(pos)
        local z,x=-q.Z,math.abs(q.X)
        local center=p.center or cf.Position
        if typeof(p.follow)=="Vector3" then center=cf:PointToWorldSpace(p.follow)
        elseif p.offset then center=cf:PointToWorldSpace(Vector3.new(-(p.offset.left or 0),0,-(p.offset.ahead or 0))) end
        local delta=pos-center
        local distance=math.sqrt(delta.X^2+delta.Z^2)
        local t=e.baseTime
        if (p.ring or p.crack or p.needle or p.sweep) and now>=t and not p.origin then p.origin=cf end
        if p.ring then
            local r=p.ring
            if now>=t and not p.center then p.center=center end
            local first=r.inner or 0
            if distance>r.reach+1 or distance<first-1 or math.abs(delta.Y)>14 then return end
            e.impact=t+math.max(0,distance-first-(r.band or 0)*.5)/r.speed
        elseif p.needle then
            if z<0 or distance>(e.attack.maxRange or 45)+6 or x>3+z*.48 or math.abs(q.Y)>16 then return end
            p.distance=distance
            e.impact=t+distance*flight
        elseif p.crack then
            local m=p.crack
            if z<m.lead or z>m.lead+m.length or x>m.width*.5+1 or math.abs(q.Y)>height then return end
            e.impact=t+(z-m.lead)/m.speed
        elseif p.axe then
            local path=(p.destination or cf.Position)-p.from
            local len=path.Magnitude
            if len<.01 then return end
            local rel=pos-p.from
            local along=math.clamp(rel:Dot(path)/len,0,len)
            local side=(rel-path*(along/len)).Magnitude
            local radius=e.attack.toss.radius+1
            if side>radius then return end
            local u=math.max(0,along-math.sqrt(radius^2-side^2))/len
            e.impact=t+p.travel*(p.back and math.sqrt(u) or 1-math.sqrt(1-u))
        elseif p.radius then
            if distance>p.radius+1 or math.abs(delta.Y)>math.max(24,height) then return end
            if p.sweep and #p.sweep>1 then
                local angle=math.deg(math.atan2(q.X,-q.Z))
                if angle>p.sweep[1][2] then angle=angle-360 end
                for i=2,#p.sweep do
                    local a,b=p.sweep[i-1],p.sweep[i]
                    if a[2]>=angle and angle>=b[2] and a[2]>b[2] then
                        e.impact=t+a[1]+(b[1]-a[1])*(a[2]-angle)/(a[2]-b[2]);break
                    end
                end
            end
        elseif p.range then
            local width=p.angle and math.tan(math.rad(p.angle))*z or (p.width or 0)*.5
            if z< -1 or z>p.range+1 or x>width+1 or math.abs(q.Y)>height then return end
        else return end
        e.inPath=true
    end
end)(sprintState.encounter)

sprintState.earlyMarks=setmetatable({},{__mode="k"})
function sprintState.ricochet(kind,handle,target,span,final)
    local mark=kind=="RicochetMark"
    if mark then
        if typeof(target)~="Instance" or not target:IsA("Player") or type(span)~="number" then return end
    elseif not final or typeof(handle)~="Instance" then return end
    local now=os.clock()
    local model=typeof(handle)=="Instance" and mobState.resolve(handle)
    local key=typeof(handle)=="Instance" and ((model and mobState.handleOf(model)) or mobState.handleOf(handle) or handle)
    local info=key and lastTell[key]
    if mark and key and (not info or info.expires<now or not info.leap) then
        sprintState.earlyMarks[key]={at=now,target=target}
    end
    if mark and not info then
        -- Some marks omit a usable source. Never choose between active ricochets.
        for _,cast in pairs(lastTell) do
            if cast.expires>now and cast.attack and cast.attack.kind=="ricochet" then
                if info then return end
                info=cast
            end
        end
    end
    local e=info and info.leap
    if not e or e.cancelled or e.responded or e.dispatched or e.attempt or now>e.impact+.035 then return end
    if mark then
        e.marked=target
    elseif not e.wallAt then
        -- Final Ricochet is wall arrival. The kick follows the perch.
        e.wallAt=now
        e.impact=now+(e.attack.perch or .9)+(e.attack.diveTime or .5)
        e.leapSample=nil
        info.expires=e.impact+.15
    end
end
connect(event.OnClientEvent,function(kind,...)
    if kind=="RicochetMark" or kind=="Ricochet" then sprintState.ricochet(kind,...);return end
    if autoParry or autoDodge then
        if kind=="NicholasIcicles" then sprintState.encounter.icicles(...)
        elseif kind=="NPCSwing" or (type(kind)=="string" and kind:sub(1,8)=="Nicholas") then
            sprintState.encounter.event(kind,...)
        end
    end
    if kind=="PinStart" or kind=="PinEnd" then sprintState.leo.pinEvent(kind,...);return end
    if type(kind)=="string" and kind:sub(1,8)=="Indolent" then
        local handle,start,arg3,arg4,arg5=...
        if typeof(handle)~="Instance" then return end
        local attackId=kind=="IndolentRoll" and "LogRoll" or (kind=="IndolentSnoreIn" or kind=="IndolentSnore") and "Snore" or "Whirl"
        local a,mob=attackOf(handle,attackId)
        if not a or not mob or mob.id~="TheIndolentTreent" then return end
        local model=mobState.resolve(handle)
        local function same(e,name)
            return e.name==name and e.handle and (e.handle==handle or (model and mobState.resolve(e.handle)==model))
        end
        local function remove(name)
            for i=#pending,1,-1 do if same(pending[i],name) then table.remove(pending,i) end end
            for i=#previews,1,-1 do if same(previews[i],name) then removePreview(i) end end
        end
        if kind=="IndolentThrow" then
            if start==player.Character then message("Indolent Whirl: throw received; check defense timing") end
            return
        elseif kind=="IndolentWhirlEnd" or kind=="IndolentBurst" then
            remove("Whirl")
            if kind=="IndolentBurst" then
                local root=getRoot();local pose=rawPose(handle)
                if root and pose and (root.Position-pose.Position).Magnitude<70 then message("Indolent burst: move clear") end
            end
            return
        elseif kind=="IndolentDeflect" then
            -- The FX client extends the active whirl after deflections. Only a
            -- local Hit confirmation resets the local parry cooldown below.
            for _,list in ipairs({pending,previews}) do
                for _,e in ipairs(list) do
                    if same(e,"Whirl") and e.special=="whirl" then
                        e.duration=math.max(e.duration,os.clock()-e.impact+(a.whirl.time or 8))
                        e.spinVelocity=nil;e.samplePos=nil;e.sampleFrame=nil
                    end
                end
            end
            return
        end
        if not (autoParry or autoDodge or showHitboxes) then return end
        if kind~="IndolentRoll" and kind~="IndolentWhirl" and kind~="IndolentSnoreIn" and kind~="IndolentSnore" then return end
        if type(start)~="number" or not positive(arg3) then return end
        local now=os.clock()
        local at=now+start-workspace:GetServerTimeNow()
        if kind=="IndolentSnoreIn" then at=at+arg3 end
        if at>now+10 then return end
        local mode=attackId=="LogRoll" and "roll" or attackId=="Whirl" and "whirl" or "snore"
        local duration=mode=="snore" and 0 or math.min(arg3,15)
        if at+duration<now-.06 then return end
        -- The explicit blast event supersedes its intake estimate, without
        -- firing a second dodge when the earlier warning already got a response.
        for _,old in ipairs(previews) do
            if same(old,attackId) then
                if mode=="whirl" and old.special=="whirl" and old.provisional and math.abs(old.impact-at)<1 then
                    old.impact=at;old.duration=duration;old.timestamped=true;old.provisional=false
                    if not table.find(pending,old) and canQueue(old) then queue(old) end
                    return
                end
                if mode=="snore" and old.responded and math.abs(old.impact-at)<.35 then return end
                if old.special==mode and math.abs(old.impact-at)<.025 then return end
            end
        end
        remove(attackId)
        local key=(model and mobState.handleOf(model)) or mobState.handleOf(handle) or handle
        lastTell[key]={attack=a,id=attackId,expires=at+duration+2}
        local e={handle=handle,attack=a,bossData=mob,action=mode=="whirl" and "parry" or "dodge",name=attackId,special=mode,impact=at,duration=duration,charge=mode~="snore",timestamped=true}
        if mode=="snore" then
            e.radius=kind=="IndolentSnore" and math.clamp(arg3,1,60) or a.snore.radius
            e.center=Vector3.zero -- radial parry/lead classification; geometry is dynamic above.
        else
            -- Short-horizon contact prediction from replicated pose and velocity.
            -- The server's exact collision volume isn't included in the export.
            e.contact=indolentContact
            e.chargeStarted=true -- no generic charge-origin locking.
        end
        queue(e)
        return
    elseif kind=="SpinCharge" or kind=="GrowthStart" or kind=="GrowthEnd" or kind=="VineSpin" or kind=="VineSpinEnd" or kind=="NeriusRing" or kind=="NeriusLifeRing" or kind=="NeriusLifeRingsEnd" or kind=="EnsnareChase" or kind=="BrandVeins" or kind=="PoisonWave" or kind=="RotTide" or kind=="RootSweep" then
        neriusGuide.event(kind,...)
    elseif kind=="Bound" then
        neriusGuide.snareBound(...)
    elseif kind=="Sprout" or kind=="SproutSink" then
        neriusGuide.sproutEvent(kind,...)
    elseif kind=="NPCClip" then
        local handle,clip,options=...
        sprintState.encounter.clip(handle,clip,options)
        if clip=="SwordLunge" then neriusGuide.lungeClip(handle,options) else neriusGuide.tempestClip(handle,clip,options) end
    elseif kind=="LungeDash" then
        local handle,from,to,serverStart,duration=...
        if not neriusGuide.isNerius(handle) or typeof(from)~="Vector3" or typeof(to)~="Vector3" or type(serverStart)~="number" or not positive(duration) then return end
        local a,mob=attackOf(handle,"SwordLunge")
        if not a or a.kind~="lunge" or not a.lunge then return end
        local d=Vector3.new(to.X-from.X,0,to.Z-from.Z)
        if d.Magnitude<.1 or duration>2 then return end
        local start=os.clock()+serverStart-workspace:GetServerTimeNow()
        neriusGuide.dash(handle,a,mob,CFrame.lookAt(from,from+d.Unit),d.Magnitude,start,duration,false)
    elseif kind=="ClashStart" then
        local attacker,target,duration,_,pinned,rings=...
        if (attacker==player.Character or target==player.Character) and not pinned and type(rings)=="table" and type(rings.arcs)=="table" then
            local arcs={}
            local first=attacker==player.Character and (tonumber(rings.from) or 1) or 1
            local expiry=workspace:GetServerTimeNow()+(tonumber(duration) or 5)+1
            for i,arc in ipairs(rings.arcs) do
                if type(arc)=="table" and type(arc[1])=="number" and type(arc[2])=="number" and type(arc[3])=="number" then
                    arcs[#arcs+1]={pass=arc[1],half=arc[2],width=arc[3]}
                    expiry=math.max(expiry,arc[1]+arc[2]+.25)
                end
            end
            if #arcs>0 and not (clashSchedule and combatHUD and combatHUD.ringOn and combatHUD.ringOn()) then
                clashRingState=nil
                clashSchedule={arcs=arcs,from=first,start=tonumber(rings.start) or workspace:GetServerTimeNow(),untilTime=expiry,marks={},sent={},target=target,attacker=attacker}
            end
        end
        return
    elseif kind=="ClashMark" then
        local owner,who,index,success=...
        local c=clashSchedule
        if c and (owner==c.target or owner==c.attacker) and who==player.Character and type(index)=="number" then
            c.marks[index]=success==true
            if autoClash then print(string.format("[Rin Clash] Server mark %d: %s",index,success==true and "HIT" or "MISS")) end
        end
        return
    elseif kind=="ClashEnd" then
        local attacker,others=...
        if attacker==player.Character or (type(others)=="table" and table.find(others,player.Character)) or (clashSchedule and (attacker==clashSchedule.attacker or attacker==clashSchedule.target)) then clashSchedule=nil;clashMouse.release() end
        return
    end
    if not (autoParry or autoDodge or showHitboxes or sprintState.mix.active() or (sprintState.mix.o.enabled and sprintState.mix.o.pve and kind=="Action" and (...)==player.Character)) then return end
    if kind=="SkillMotion" or kind=="SkillChain" or kind=="SkillFinish" then
        local model,id,step=...
        local other=typeof(model)=="Instance" and model:IsA("Model") and Players:GetPlayerFromCharacter(model)
        if not other or not enemyAllowed(other) then return end
        local move=skillData and skillData[id]
        local follow=move and move.followUp
        if kind=="SkillChain" then
            local chain=follow and (follow.chain or follow.volley)
            move=chain and chain.steps and chain.steps[step]
        elseif kind=="SkillFinish" then move=follow and follow.finish end
        if move and type(move.hits)=="table" and not move.leap and not move.throw then sprintState.mix.schedule(model,other,id,move,kind) end
        return
    elseif kind=="Action" then
        local model,mode,id,weaponType,timingType=...
        if typeof(model)~="Instance" or not model:IsA("Model") then return end
        if model==player.Character then
            -- A replicated local combo can still drive follow-ups if the
            -- native feint window is unavailable. Never infer a feint callback.
            local m=sprintState.mix
            m.echo=nil
            if mode=="Combo" and m.o.enabled and focus then
                local ok,list=pcall(cfg.comboFor,weaponType,player:GetAttribute("WeaponId"),cfg.hasteOf(player),cfg.shieldOf(player))
                local move=ok and list and list[id]
                local first=move and move.hits and move.hits[1]
                if first then
                    local start=os.clock()+(tonumber(move.windup) or 0)
                    local hit=start+(tonumber(first.at) or 0)
                    local ends=math.max(hit+.04,start+(tonumber(move.motion) or 0)+(tonumber(move.postDelay) or 0))
                    m.echo={hit=hit,ends=ends,expires=ends+.22}
                end
            end
            return
        end
        local other=Players:GetPlayerFromCharacter(model)
        local fighter=not other and model:GetAttribute("Fighter")~=nil
        if other then if not enemyAllowed(other) then return end
        elseif not fighter then return
        elseif sprintState.friendlyNPC(model) then clearFor(model);return end
        local move
        if mode=="Combo" then
            local ok,list
            if fighter and type(timingType)=="string" and type(cfg.comboTimedAs)=="function" then
                ok,list=pcall(cfg.comboTimedAs,weaponType,timingType)
            else
                ok,list=pcall(cfg.comboFor,weaponType,other and other:GetAttribute("WeaponId"),cfg.hasteOf(other),cfg.shieldOf(other))
            end
            if ok and list then move=list[id] end
        elseif mode=="Move" then
            local ok,list=pcall(cfg.movesFor,weaponType,other and other:GetAttribute("WeaponId"),false,cfg.shieldOf(other));if ok and list then move=list[id] end
        elseif mode=="Skill" and skillData then move=skillData[id] end
        if not move or type(move.hits)~="table" or move.leap or move.throw then return end
        if other then sprintState.mix.schedule(model,other,id,move,mode);return end
        clearFor(model)
        for _,hit in ipairs(move.hits) do
            if positive(hit.range) and positive(hit.width) and not hit.bolt and not hit.area and not hit.anyFacing then
                local action=(move.parryable==false or move.unparryable==true or hit.parryable==false or hit.unparryable==true) and "dodge" or "parry"
                if move.noAutoParry or hit.noAutoParry then action=nil end
                queue({handle=model,other=other,attack={kind="melee",range=hit.range,width=hit.width,top=hit.top},action=action,impact=os.clock()+math.max(0,(tonumber(move.windup) or 0)+(tonumber(hit.at) or 0)),name=tostring(id)})
            end
        end
        return
    elseif kind=="Telegraph" then
        local handle,windup,tell,hold,id=...
        if typeof(handle)~="Instance" or type(windup)~="number" then return end
        if sprintState.friendlyNPC(handle) then clearFor(handle);return end
        local a,mob=attackOf(handle,id)
        if mob and mob.id=="NeriusTheEvilTreant" and not neriusGuide.isNerius(handle) then return end
        if id=="Drop" and mob and mob.id=="MistboughLeo" then
            local root=getRoot()
            local pose=rawPose(handle)
            if root and pose then
                local d=pose.Position-root.Position
                if d.X*d.X+d.Z*d.Z<=52*52 and d.Y>=0 and d.Y<=95 then sprintState.leo.prepare(os.clock()) end
            end
        end
        neriusGuide.tell(handle,id,windup)
        local model=mobState.resolve(handle)
        local nato=sprintState.isNato(mob,handle)
        local isBoss=nato or mob and mob.boss~=nil or handle:GetAttribute("Boss")==true or (model and model:GetAttribute("Boss")==true)
        local key=mobState.handleOf(handle) or handle
        if model then key=mobState.handleOf(model) or key end
        if (id=="TempestFinale" or id=="TempestSpinLow") and neriusGuide.isNerius(handle) then
            neriusGuide.armFinale(handle,os.clock()+math.max(0,windup+(tonumber(hold) or 0)),2,nil,id=="TempestSpinLow");return
        end
        if neriusGuide.tempestSubstep(handle,id) then return end
        if id~="SwordTempest" and type(id)=="string" and neriusGuide.tempestActive(handle) then neriusGuide.cancelTempest(handle,true) end
        lastTell[key]={attack=a,tell=tell,id=id,expires=os.clock()+math.max(4,windup+(tonumber(hold) or 0)+2)}
        if sprintState.encounter.tell(handle,a,mob,os.clock()+math.max(0,windup+(tonumber(hold) or 0))) then return end
        -- An explicit AoE warning may have arrived before this telegraph.
        -- Keep matching live area entries and resolve their classification now.
        local function sameArea(e)
            return e.center and e.handle and (e.handle==handle or (model and mobState.resolve(e.handle)==model)) and (e.name==id or (e.name==nil and e.attack==nil)) and e.impact>os.clock()
        end
        for _,e in ipairs(previews) do
            if sameArea(e) then
                e.attack=a or e.attack;e.tell=tell;e.name=id or e.name
                if sprintState.isHelm(mob,a) then e.helm=true end
                e.deathblowBoss=isBoss==true
                e.action,e.need=classification(e.attack,tell,true,e.deathblowBoss)
                if nato then
                    e.natoAttack=true
                    if not e.attack and sprintState.yellowTell(tell) then e.action="parry" end
                end
                sprintState.markLob(e)
                if mob and mob.id=="NeriusTheEvilTreant" then e.bossCircle=true;e.bossData=mob end
                if not e.responded and canQueue(e) and not table.find(pending,e) then
                    if #pending>=64 then table.remove(pending,1) end
                    table.insert(pending,e)
                end
            end
        end
        if mob and mob.id=="NeriusTheEvilTreant" and a and (id=="SwordWhirl" or id=="SwordSpin" or id=="SwordLunge") then
            neriusGuide.phaseTell(handle,a,mob,os.clock()+math.max(0,windup+(tonumber(hold) or 0)))
            return
        end
        if mob and mob.id=="NeriusTheEvilTreant" and a and id=="Trample" then
            neriusGuide.trample(handle,a,mob,os.clock()+math.max(0,windup+(tonumber(hold) or 0)))
        end
        if mob and mob.id=="TheIndolentTreent" and a and id=="Whirl" and a.whirl then
            local at=os.clock()+math.max(0,windup+(tonumber(hold) or 0))
            sprintState.whirlWarning(handle,a,mob,at)
        end
        if mob and mob.id=="NeriusTheEvilTreant" and a and (id=="SwordSkewer" or id=="SwordTempest") then
            -- Native telegraph is the anchor; every scheduled strike has its own entry.
            local start=os.clock()+math.max(0,windup+(tonumber(hold) or 0))
            local previous=lastTell[key]
            if id=="SwordTempest" and a.tempest then previous.expires=start+12 end
            for _,e in ipairs(previews) do
                if e.handle==handle and e.name==id and e.sequenceStart and math.abs(e.sequenceStart-start)<.15 then return end
            end
            -- Remove obsolete non-area windups without deleting independent ring warnings.
            for i=#pending,1,-1 do local e=pending[i];if e.handle==handle and not e.center and not e.ringProjectile then table.remove(pending,i) end end
            for i=#previews,1,-1 do local e=previews[i];if e.handle==handle and not e.center and not e.ringProjectile then removePreview(i) end end
            if id=="SwordSkewer" and a.skewer and positive(a.skewer.range) then
                -- The exported grab radius is known; its exact server direction/volume is not.
                queue({handle=handle,attack=a,bossData=mob,action="dodge",name=id,impact=start,
                    radius=a.skewer.range,skewer=true,sequenceStart=start})
            elseif id=="SwordTempest" and a.tempest then
                neriusGuide.startTempest(handle,a,mob,start)
            end
            return
        end
        if sprintState.illfangWallLeap(mob,a,id) and not a.feint then
            local at=os.clock()+math.max(0,windup+(tonumber(hold) or 0))
            local helm=sprintState.isHelm(mob,a)
            if helm then at=at+(a.first or .7)+(a.perch or .9)+(a.diveTime or .5) end
            local function sameBoss(e)
                return e.handle and (e.handle==handle or (model and mobState.resolve(e.handle)==model))
            end
            -- A native warning already bound to this move is more accurate.
            for _,e in ipairs(previews) do
                if sameBoss(e) and e.name==id and e.center and not e.responded and e.impact>=os.clock() then return end
                if sameBoss(e) and e.illfangLeap and e.name==id and (math.abs(e.impact-at)<.15 or (helm and e.impact>=os.clock())) then
                    if helm then lastTell[key].leap=e end
                    return
                end
            end
            for i=#pending,1,-1 do if sameBoss(pending[i]) and not pending[i].center then table.remove(pending,i) end end
            for i=#previews,1,-1 do if sameBoss(previews[i]) and not previews[i].center then removePreview(i) end end
            local action,need=classification(a,tell,true,isBoss==true)
            if not action and not a.deathblow and not a.noAutoParry then action="parry" end
            local radius=positive(a.radius) or (positive(a.width) and a.width*.5) or (a.leap and type(a.leap)=="table" and positive(a.leap.radius)) or 5
            local height=positive(a.top) or 9
            local entry={handle=handle,attack=a,mobData=mob,bossData=mob,action=action,need=need,deathblowBoss=isBoss==true,tell=tell,
                name=id,impact=at,duration=helm and 0 or math.clamp(tonumber(a.duration) or 3,1,8),charge=true,chargeStarted=true,
                illfangLeap=true,leapRadius=math.clamp(radius,2,30),leapHeight=math.clamp(height,4,30)}
            if helm then
                entry.helm=true
                local early=sprintState.earlyMarks[key]
                if early and os.clock()-early.at<.5 then entry.marked=early.target end
                sprintState.earlyMarks[key]=nil
                lastTell[key].leap=entry
                lastTell[key].expires=at+.15
            end
            queue(entry)
            return
        end
        if nato and a and not a.feint and (a.anyFacing or a.kind=="aoe" or a.kind=="area" or a.kind=="radial") then
            local radius=positive(a.radius) or (a.anyFacing and positive(a.range))
            if radius then
                local at=os.clock()+math.max(0,windup+(tonumber(hold) or 0))
                for _,e in ipairs(previews) do
                    if sameArea(e) or (e.natoRadial and e.handle==handle and e.name==id and math.abs(e.impact-at)<.15) then return end
                end
                local action,need=classification(a,tell,true,true)
                queue({handle=handle,attack=a,action=action,need=need,deathblowBoss=true,tell=tell,name=id,impact=at,duration=0,
                    mobData=mob,bossData=mob,natoAttack=true,natoRadial=true,natoRadius=radius,natoHeight=positive(a.top) or 9})
                return
            end
        end
        if not a or (a.kind~="melee" and a.kind~="charge") then
            -- Drop stale melee windups, while retaining explicit area warnings.
            local function oldMelee(e) return not e.ringProjectile and not e.ensnare and not e.tempestFinale and not e.tempestLowSpin and not e.center and not (e.special and e.name==id) and not (e.neriusLunge and id=="SwordLunge") and e.handle and (e.handle==handle or (model and mobState.resolve(e.handle)==model)) end
            for i=#pending,1,-1 do if oldMelee(pending[i]) then table.remove(pending,i) end end
            for i=#previews,1,-1 do if oldMelee(previews[i]) then removePreview(i) end end
            return
        end
        if not a.feint then
            -- Bosses may launch an independent area warning and start another
            -- strike while it is still filling. Do not delete that live warning.
            local function oldAttack(e)
                if e.phaseTwo or e.ringProjectile or e.growth or e.ensnare or e.lifeRing or e.pulseRing or e.tempestFinale or e.tempestLowSpin then return false end
                if (isBoss or e.lobFlight or (e.attack and e.attack.kind=="aoe") or (sprintState.fightActive and sprintState.fightActive())) and e.center and not e.responded and e.impact>os.clock() then return false end
                return not sameArea(e) and e.handle and (e.handle==handle or (model and mobState.resolve(e.handle)==model))
            end
            for i=#pending,1,-1 do if oldAttack(pending[i]) then table.remove(pending,i) end end
            for i=#previews,1,-1 do if oldAttack(previews[i]) then removePreview(i) end end
        else
            if isBoss then
                local function stale(e) return not e.center and e.handle and (e.handle==handle or (model and mobState.resolve(e.handle)==model)) end
                for i=#pending,1,-1 do if stale(pending[i]) then table.remove(pending,i) end end
                for i=#previews,1,-1 do if stale(previews[i]) then removePreview(i) end end
            else clearFor(handle) end
        end
        local action,need=classification(a,tell,nil,isBoss==true)
        if action=="manual" and need and (autoParry or autoDodge) then
            message(string.format("Purple: %d Parry needed / %d available — manual",need,capacity()))
        end
        -- A warning that isn't a supported forward melee volume must not
        -- cause an input. Wait for an explicit area warning instead.
        if not a or a.feint or (a.kind~="melee" and a.kind~="charge") or a.anyFacing then return end
        local charge=a.kind=="charge"
        local duration=charge and positive(a.duration) or 0
        if charge and (not duration or not positive(a.speed) or not positive(a.width)) then return end
        local firstImpact=os.clock()+math.max(0,windup+(tonumber(hold) or 0))
        local count=not charge and math.clamp(math.floor(tonumber(a.hits) or 1),1,20) or 1
        local interval=positive(a.interval)
        if not interval then count=1 end
        local track=not charge and {} or nil
        local seq={character=player.Character}
        if count>1 then
            lastTell[key].melee=seq
            lastTell[key].expires=firstImpact+(count-1)*interval+.4
        end
        for swing=1,count do
            local entry={meleeTrack=track,handle=handle,attack=a,action=action,need=need,deathblowBoss=isBoss==true,tell=tell,impact=firstImpact+(swing-1)*(interval or 0),name=id,charge=charge,duration=duration,swing=swing,swingCount=count,swingInterval=interval,sequenceStart=firstImpact,natoAttack=nato,mobData=mob,bossData=(isBoss or (mob and mob.id=="TheIndolentTreent")) and mob or nil}
            seq[swing]=entry
            queue(entry)
        end
    elseif kind=="NPCThrow" then
        -- Verified native MobClient -> ThrownRing.play payload.
        local handle,origin,destination,sides,bend,travel=...
        if typeof(handle)~="Instance" or not handle.Parent or sprintState.friendlyNPC(handle) then return end
        if typeof(origin)~="Vector3" or typeof(destination)~="Vector3" or type(sides)~="table"
            or not positive(travel) or travel>5 or type(bend)~="number" or bend~=bend or math.abs(bend)>100 then return end
        if not sprintState.throwPath or type(sprintState.throwPath.at)~="function" then return end
        local a,mob=attackOf(handle,#sides>1 and "TwinThrow" or "RingThrow")
        if not a or not mob or mob.id~="TaurusRinghurler" or a.kind~="throw" then return end
        if not positive(a.radius) or not positive(a.top) then return end
        local action,need=classification(a,nil,true)
        if action~="parry" and action~="dodge" then return end
        local start=os.clock()
        for _,side in ipairs(sides) do
            if type(side)=="number" and side==side and math.abs(side)<=2 then
                for leg=0,1 do
                    local duplicate=false
                    for _,old in ipairs(previews) do
                        local r=old.ringProjectile
                        if r and old.handle==handle and r.side==side and r.leg==leg and math.abs(r.start-start)<.04
                            and (r.origin-origin).Magnitude<.2 and (r.destination-destination).Magnitude<.2 then duplicate=true;break end
                    end
                    if not duplicate then
                        queue({handle=handle,attack=a,mobData=mob,action=action,need=need,name=a.id,
                            impact=start+leg*travel,duration=travel,charge=true,chargeStarted=true,
                            ringProjectile={origin=origin,destination=destination,side=side,bend=bend,travel=travel,
                                start=start,leg=leg,radius=a.radius,top=a.top}})
                    end
                end
            end
        end
    elseif kind=="NPCCharge" then
        local handle,duration=...
        if typeof(handle)~="Instance" then return end
        local model=mobState.resolve(handle)
        -- The defense queue is independent of the bounded visual preview list.
        -- Both lists share entries, so chargeStarted prevents duplicate updates.
        local function updateCharge(list)
            for _,e in ipairs(list) do
                if e.charge and (e.handle==handle or (model and mobState.resolve(e.handle)==model)) and not e.chargeStarted then
                    e.chargeStarted=true
                    e.chargeOrigin=e.chargeOrigin or flatPose(rawPose(e.handle))
                    e.impact=math.min(e.impact,os.clock())
                    e.duration=positive(duration) or e.duration
                end
            end
        end
        updateCharge(pending)
        updateCharge(previews)
    elseif kind=="AoE" then
        local receivedAt=os.clock()
        local center,radius,duration,warningColor,handle,mode,follow,id,shape=...
        if typeof(center)~="Vector3" or not positive(radius) or type(duration)~="number" or mode=="linger" then return end
        if typeof(handle)~="Instance" then return end
        if sprintState.friendlyNPC(handle) then clearFor(handle);return end
        local a,mob=attackOf(handle,id)
        if mob and mob.id=="NeriusTheEvilTreant" and not neriusGuide.isNerius(handle) then return end
        local model=mobState.resolve(handle)
        local key=(model and mobState.handleOf(model)) or mobState.handleOf(handle) or handle
        if sprintState.encounter.purple(handle,mob,id,warningColor,center,radius,receivedAt+math.max(0,duration),follow) then return end
        local recent=lastTell[key]
        local tell
        if id==nil and mob and not feintState.isBoss(handle,mob) and not sprintState.isNato(mob,handle) then
            local candidate=sprintState.areaMatch(mob,radius)
            if candidate and not (recent and recent.expires>=receivedAt and recent.attack and recent.attack.feint) then
                a=candidate;id=a.id
            end
        end
        if recent and recent.expires>=os.clock() and (id==nil or recent.id==id) then
            a=a or recent.attack;tell=recent.tell
            -- Bind anonymous warnings to the attack that actually classified
            -- them so the next telegraph cannot change their defense rules.
            if a and id==nil then id=recent.id end
        end
        if sprintState.encounter.area(handle,id,center,radius,receivedAt+math.max(0,duration),follow) then return end
        if mob and mob.id=="NeriusTheEvilTreant" and a and a.id=="SwordSpin" and a.detonate then
            neriusGuide.spin(handle,a,mob,CFrame.new(center),receivedAt+math.max(0,duration),nil,true)
            return
        end
        if a and (a.feint or a.id=="BlightBrand" or a.id=="HeartbeatPulse" or a.id=="SwordLunge" and a.kind=="lunge") then return end
        if a and a.id=="Whirl" and a.whirl and mob and mob.id=="TheIndolentTreent" then
            sprintState.whirlWarning(handle,a,mob,receivedAt+math.max(0,duration),center,radius,follow)
            return
        end
        if a and (a.id=="Snore" or a.id=="LogRoll" or a.id=="Whirl") then
            for _,e in ipairs(previews) do
                if e.special and e.name==a.id and e.handle and (e.handle==handle or (model and mobState.resolve(e.handle)==model)) then return end
            end
        end
        local nato=sprintState.isNato(mob,handle)
        local action,need=classification(a,tell,true,nato or feintState.isBoss(handle,mob))
        if nato and not a and (sprintState.yellowTell(tell) or sprintState.yellowTell(warningColor)) and tell~="deathblow" then action="parry" end
        if nato and action then
            local at=receivedAt+math.max(0,duration)
            local function superseded(e)
                return e.natoRadial and (e.handle==handle or (model and mobState.resolve(e.handle)==model))
                    and (id==nil or e.name==id) and math.abs(e.impact-at)<.4 and not e.attempt and not e.dispatched and not e.responded
            end
            for i=#pending,1,-1 do if superseded(pending[i]) then table.remove(pending,i) end end
            for i=#previews,1,-1 do if superseded(previews[i]) then removePreview(i) end end
        end
        if sprintState.isHelm(mob,a) and recent and recent.leap then
            local old=recent.leap
            if old.attempt or old.dispatched or old.responded then return end
            old.cancelled=true
            recent.leap=nil
        end
        -- Prefer a matching actual landing warning over the estimated moving volume.
        local function replacedLeap(e)
            return e.illfangLeap and e.handle and (e.handle==handle or (model and mobState.resolve(e.handle)==model))
                and (e.name==id or (id==nil and recent and recent.id==e.name))
                and not e.responded and not e.attempt and not e.dispatched
        end
        if action then
            for i=#pending,1,-1 do if replacedLeap(pending[i]) then table.remove(pending,i) end end
            for i=#previews,1,-1 do if replacedLeap(previews[i]) then removePreview(i) end end
        end
        -- Normal area attacks use their explicit fill duration, not melee windup.
        -- Unknown, persistent, and excess-capacity attacks remain manual.
        local entry={center=center,radius=radius,warningDuration=math.max(0,duration),impact=receivedAt+math.max(0,duration),handle=handle,follow=typeof(follow)=="Vector3" and follow or nil,sphere=shape=="sphere",action=action,need=need,deathblowBoss=nato or feintState.isBoss(handle,mob),attack=a,name=id,tell=tell,mobData=mob,natoAttack=nato}
        if sprintState.isHelm(mob,a) then entry.helm=true end
        if mob and mob.id=="MistboughLeo" and id=="Drop" and a and a.parryable~=false then
            entry.leoDrop=true;entry.action="parry";entry.follow=nil
            for i=#pending,1,-1 do
                local old=pending[i]
                if old.leoDrop and (old.handle==handle or (model and mobState.resolve(old.handle)==model)) then
                    if old.attempt or old.responded or old.dispatched then return end
                    table.remove(pending,i)
                end
            end
        end
        sprintState.markLob(entry)
        if entry.lobFlight and model then
            -- Both model and handle can report the same projectile.
            for _,old in ipairs(previews) do
                if old.lobFlight and old.name==id and old.handle and not old.cancelled
                    and (old.handle==handle or mobState.resolve(old.handle)==model)
                    and (old.center-center).Magnitude<.5 and math.abs(old.impact-entry.impact)<.06 then return end
            end
        end
        if neriusGuide.isNerius(handle) then
            entry.bossCircle=true
            entry.bossData=mob or data.NeriusTheEvilTreant
        end
        if nato or entry.bossCircle or entry.lobFlight or (mob and (tonumber(mob.hipHeight) or 0)>=3.5) then
            if not entry.sphere then
                -- The game's showArea grounds its rings with a downward raycast.
                -- One bounded query at receipt, never repeated on Heartbeat.
                local ok,y=pcall(function()
                    local params=RaycastParams.new()
                    params.FilterType=Enum.RaycastFilterType.Exclude
                    params.RespectCanCollide=true
                    local exclude={}
                    if model then table.insert(exclude,model) end
                    for _,p in ipairs(Players:GetPlayers()) do if p.Character then table.insert(exclude,p.Character) end end
                    params.FilterDescendantsInstances=exclude
                    local hit=workspace:Raycast(center+Vector3.new(0,3,0),Vector3.new(0,-60,0),params)
                    if not hit then hit=workspace:Raycast(center+Vector3.new(0,14,0),Vector3.new(0,-80,0),params) end
                    return hit and hit.Position.Y or nil
                end)
                if ok then entry.groundY=y end
            end
            if entry.bossCircle and id=="Trample" and neriusGuide.matchStomp(entry) then return end
            if entry.bossCircle and (id=="SwordTempest" or id=="TempestFinale" or id=="TempestSpinLow" or id=="TempestSpinRise" or id=="TempestLeap") and neriusGuide.tempestArea(entry) then return end
            -- Ignore retransmissions of the same warning, but retain distinct hits.
            for _,old in ipairs(previews) do
                if (old.bossCircle or old.mobData==mob) and old.handle==handle and old.name==id and old.center and (old.center-center).Magnitude<.5 and math.abs(old.impact-entry.impact)<.045 and math.abs(old.radius-radius)<.1 then return end
            end
        end
        queue(entry)
    elseif kind=="Feint" or kind=="NPCFeint" or kind=="NPCSkid" or kind=="Cancel" or kind=="Stagger" or kind=="Break" or kind=="Shatter" then
        local handle,other=...
        if typeof(handle)=="Instance" then
            if handle==player.Character then sprintState.mix.echo=nil end
            sprintState.mix.casts[handle]=nil
            local g=sprintState.mix.guard
            if g and g.entry.handle==handle then sprintState.mix.release() end
        end
        local ambiguous=kind=="Stagger" or kind=="Break" or kind=="Shatter"
        local character=player.Character
        -- Only preserve ordinary NPC sequences when the local character is involved.
        -- Explicit Cancel, Feint and NPCSkid still clear the interrupted attack.
        local involvesLocal=ambiguous and character~=nil and (handle==character or other==character)
        if typeof(handle)=="Instance" then
            local keep=(involvesLocal and handle~=character) or ((ambiguous or kind=="NPCSkid") and (neriusGuide.tempestActive(handle) or neriusGuide.finaleActive(handle) or neriusGuide.lowSpinActive(handle)))
            if not keep then neriusGuide.cancelTempest(handle) end
            sprintState.encounter.cancel(handle,keep)
            clearFor(handle,keep,ambiguous)
            if not keep then
                local model=mobState.resolve(handle);lastTell[(model and mobState.handleOf(model)) or handle]=nil
            end
        end
        if ambiguous and typeof(other)=="Instance" then
            local keep=(involvesLocal and other~=character) or (ambiguous and (neriusGuide.tempestActive(other) or neriusGuide.finaleActive(other) or neriusGuide.lowSpinActive(other)))
            if not keep then neriusGuide.cancelTempest(other) end
            clearFor(other,keep,true)
            if not keep then
                local model=mobState.resolve(other);lastTell[(model and mobState.handleOf(model)) or other]=nil
            end
        end
    elseif kind=="Hit" then
        local hit=...
        if type(hit)=="table" and hit.target==player.Character then
            if typeof(hit.attacker)=="Instance" then
                local fighting=sprintState.fightActive and sprintState.fightActive()
                local attacker=mobState.handleOf(hit.attacker) or hit.attacker
                local best,delta=nil,math.huge
                local receivedAt=os.clock()
                local sequenceActive=false
                sprintState.encounter.feedback(attacker,receivedAt)
                local matched,handled=feintState.meleeFeedback(lastTell[attacker],receivedAt,hit.result)
                if handled then best=matched;delta=0 end
                for _,e in ipairs(pending) do
                    if e.handle and (mobState.handleOf(e.handle) or e.handle)==attacker and e.swingCount and e.swingCount>1 then
                        sequenceActive=true;break
                    end
                end
                for _,e in ipairs(pending) do
                    if e.handle and (mobState.handleOf(e.handle) or e.handle)==attacker then
                        local deadline=e.impact
                        if e.pattern and not (e.attempt or e.dispatched) then deadline=nil end
                        if e.phaseTwo then deadline=(e.attempt or e.dispatched) and e.phaseSentAt or nil end
                        if e.ringProjectile then deadline=e.ringDispatchedAt or e.ringContactAt end
                        -- An older hit from this mob cannot consume a future Whirl.
                        if e.special=="whirl" then
                            deadline=e.spinDeadline
                            if deadline and receivedAt<deadline-.035 then deadline=nil end
                        end
                        -- Feedback from the slam itself must not consume its traveling wave.
                        if (e.growth or e.ensnare or e.lifeRing or e.pulseRing or e.tempestSequence) and not (e.attempt or e.dispatched) then deadline=nil end
                        if e.ensnare and deadline and (receivedAt<deadline-.035 or receivedAt>deadline+.3) then deadline=nil end
                        if e.lifeRing and deadline and (receivedAt<deadline-.035 or receivedAt>deadline+.25) then deadline=nil end
                        if deadline and not e.responded and sprintState.npcFeedback(e,receivedAt) then
                            local d=math.abs(receivedAt-deadline)
                            if e.swingCount and e.swingCount>1 then
                                -- Never spend an upcoming swing on feedback from a previous swing.
                                -- Allow only a small early clock tolerance and at most half the strike gap.
                                local gap=e.swingInterval or .25
                                local early=math.min(.025,gap*.2)
                                local late=math.min(.35,gap*.5)
                                if receivedAt>=deadline-early and receivedAt<=deadline+late and d<delta then best=e;delta=d end
                            elseif not sequenceActive or e.ringProjectile or e.ensnare or e.center then
                                if d<delta and d<.7 then best=e;delta=d end
                            end
                        end
                    end
                end
                if hit.result=="parried" then feintState.rapidConfirmed(attacker,best,receivedAt) end
                if hit.result=="hit" and hit.attacker:IsA("Model") and Players:GetPlayerFromCharacter(hit.attacker) then
                    local other=Players:GetPlayerFromCharacter(hit.attacker)
                    local reason=ignorePlayers and "Ignore Players enabled" or not enemyAllowed(other) and "ally or outside duel"
                        or not (autoParry or sprintState.mix.active()) and "PvP defense off"
                        or not best and "no matching attack" or best.skip or "no dispatch"
                    print("[Rin PvP] Hit received / "..tostring(best and (best.dispatched or (best.attempt and best.attempt.action)) or reason))
                end
                if best then
                    best.dispatched=best.dispatched or (best.attempt and best.attempt.action);best.responded=true;best.attempt=nil
                    if best.special=="whirl" then
                        best.dispatched=nil;best.retryUntil=nil;best.retryAfter=nil;best.spinDeadline=nil
                        local again=math.max(.25,tonumber(best.attack.whirl.again) or .6)
                        best.nextTry=receivedAt+again-sprintState.spinLead(best,receivedAt,receivedAt)-math.min(.12,(smoothedPing or 0)*.5)
                    end
                    if fighting and best.lobFlight and sprintState.fightDefenseNote then
                        local root=getRoot()
                        sprintState.fightDefenseNote(string.format("Lob %s: %s; facing=%s; timing=%+.3fs",tostring(best.name),tostring(hit.result),tostring(root and facingForParry(best,root)),os.clock()-best.impact))
                    end
                    local detail=string.format("Impact %s: %s (dispatch=%s, timing=%+.3fs)",tostring(best.name),tostring(hit.result),tostring(best.dispatched or (best.attempt and best.attempt.action) or "none"),os.clock()-best.impact)
                    if fighting and sprintState.fightDefenseNote then sprintState.fightDefenseNote(detail) else print("[Rin Parry] "..detail) end
                end
            end
            sprintState.mix.feedback(hit.result,hit.attacker,os.clock())
            if hit.result=="parried" then
                message("Parry confirmed")
                -- Existing game may allow follow-up parries; let its controller enforce cooldown.
                lastParry=-math.huge
            elseif hit.result=="dodged" then
                message(hit.perfect and "Perfect dodge confirmed" or "Dodge confirmed")
            elseif hit.result=="hit" and typeof(hit.attacker)=="Instance" then
                local attacker=hit.attacker
                local model=mobState.resolve(attacker)
                local key=(model and mobState.handleOf(model)) or mobState.handleOf(attacker) or attacker
                local recent=lastTell[key]
                if recent and recent.id and recent.expires>=os.clock() then
                    message("Hit taken; last tell: "..tostring(recent.id))
                end
            end
        end
    end
end)
connect(Run.Heartbeat,function(dt)
    local now=os.clock()
    updatePing(now,dt)
    local root=getRoot()
    sprintState.mix.tick(now,root)
    local function lockCharge(e)
        if e.meleeTrack and e.handle.Parent then sprintState.sampleMeleeTurn(e,now);return end
        if e.pattern then sprintState.encounter.update(e,root,now);return end
        if e.special=="whirl" then sprintState.sampleWhirl(e,now);return end
        if e.lobFlight and not e.lobOrigin and now>=e.launchAt and e.handle and e.handle.Parent then
            local pose=rawPose(e.handle)
            if pose then e.lobOrigin=pose.Position end
        end
        if e.charge and not e.ringProjectile and not e.special and e.handle and e.handle.Parent and not e.chargeOrigin and now>=e.impact-math.max(0,(smoothedPing or 0)*.5) then
            e.chargeOrigin=flatPose(rawPose(e.handle))
        end
    end
    for i=#pending,1,-1 do
        local e=pending[i]
        if sprintState.friendlyNPC(e.handle) then table.remove(pending,i) else lockCharge(e) end
    end
    for i=#previews,1,-1 do
        local e=previews[i]
        if e.cancelled or sprintState.friendlyNPC(e.handle) or ((e.neriusLunge or e.bossCircle or (e.bossData and e.bossData.id=="NeriusTheEvilTreant")) and not neriusGuide.isNerius(e.handle)) or now>e.impact+(e.duration or 0)+.1 or (e.handle and not e.handle.Parent) then removePreview(i)
        else
            -- A failed cosmetic update must not interrupt the defensive scheduler.
            local ok,err=pcall(function() lockCharge(e);renderPreview(e,root) end)
            if not ok then
                if not e.previewWarned then
                    e.previewWarned=true
                    warn("[Rin Hub] Hitbox preview failed: "..tostring(err))
                end
                if e.part then pcall(function() e.part:Destroy() end);e.part=nil end
            end
        end
    end
    for key,info in pairs(lastTell) do if now>info.expires or not key.Parent then lastTell[key]=nil end end
    if (not sprintState.combatFocus() and not backgroundParry) or not (autoParry or autoDodge or sprintState.mix.active()) then return end
    if not root then table.clear(pending);return end
    -- Do not send unrelated defense inputs during the clash minigame.
    if combatHUD and combatHUD.ringOn and combatHUD.ringOn() then return end
    if sprintState.leo.pinned() then return end
    sprintState.leo.watch(root,now)
    local chosen,chosenIndex,chosenAt,chosenAction
    local away=weaponAway()
    local own=(feintState.enabled or (#pending>0 and not ignorePlayers and (autoParry or sprintState.mix.active())) or (sprintState.mix.o.enabled and sprintState.mix.o.feint and sprintState.mix.o.feintChance>0)) and not away and feintState.read(now) or nil
    local fighting=sprintState.fightActive and sprintState.fightActive()
    local native=feintState.defense(now)
    if feintState.releaseRapidTap(now,native) then native=feintState.defense(now) end
    if fighting and sprintState.fightFace then sprintState.fightFace(root,now) end
    if neriusGuide.vineDefense(root,now,away,own) then return end
    local feintCandidate,feintAt
    for i=#pending,1,-1 do
        local e=pending[i]
        if ((e.neriusLunge or e.bossCircle or (e.bossData and e.bossData.id=="NeriusTheEvilTreant")) and not neriusGuide.isNerius(e.handle)) or not canQueue(e) or (e.other and (e.other.Character~=e.handle or not enemyAllowed(e.other))) or (e.handle and (not e.handle.Parent or e.handle:GetAttribute("Dead")==true)) or (e.need and not feintState.deathblowEligible(e.need,e.deathblowBoss,e.attack) and not fighting) or now>e.impact+(e.duration or 0)+((e.attempt or e.dispatched or (e.swingCount and e.swingCount>1)) and .35 or .035) then
            table.remove(pending,i)
        else
            -- A successful input dispatch is not proof the native controller accepted it.
            if e.attempt and not e.responded and now-e.attempt.at>=((e.other and e.attempt.action=="parry") and .05 or .065) then
                local a=e.attempt
                local accepted
                if a.action=="parry" then
                    if native.parryStarted~=nil and a.started~=nil and native.parrying~=nil then
                        accepted=native.parryStarted>a.started+.001 and native.parrying==true
                    end
                    if native.parryAt~=nil and a.before~=nil then
                        accepted=accepted==true or native.parryAt>a.before+.001
                    end
                    -- A normal held block is not proof that a parry window opened.
                elseif a.action=="dodge" and native.dodgeStarted~=nil and a.before~=nil then
                    accepted=native.dodgeStarted>a.before+.001
                end
                if accepted==false then
                    if sprintState.mix.guard and sprintState.mix.guard.entry==e then sprintState.mix.release() end
                    if a.action=="parry" then
                        if lastParry==a.at then lastParry=a.old end
                    elseif lastDodge==a.at then lastDodge=a.old end
                    e.attempt=nil
                    if e.special=="whirl" then
                        -- One retry for this crossing only, if the game rejected the tap.
                        if not a.retry and a.contact and now<a.contact then
                            e.retryUntil=a.contact;e.retryAfter=now
                        else
                            e.retryUntil=nil;e.retryAfter=nil
                        end
                    else
                        if e.other and a.action=="parry" then
                            if e.retried or now>=e.impact then e.responded=true
                            else e.retried=true;e.retryAfter=now end
                        else e.retryAfter=now+.025 end
                    end
                    if fighting and sprintState.fightDefenseRejected then sprintState.fightDefenseRejected(e) end
                    if fighting and sprintState.fightDefenseNote then sprintState.fightDefenseNote("Native rejected "..a.action.." for "..tostring(e.name)) end
                    if not fighting then print("[Rin Parry] Controller did not accept "..a.action.." / "..tostring(e.name)) end
                else
                    -- Unknown controller layouts are not blindly spammed.
                    if e.special=="whirl" then
                        e.retryAfter=nil -- await actual Whirl contact feedback
                    else
                        e.dispatched=a.action
                    end
                    e.attempt=nil
                end
            end
            local action=not ((e.responded and e.special~="whirl") or e.dispatched or e.attempt or now<(e.retryAfter or 0)) and effectiveAction(e,away,root) or nil
            if action and not (e.other and e.retried and now>=e.impact) then
                local at=e.charge and chargeContact(e,root,now) or (not e.charge and e.impact or nil)
                local lead=leadFor(action,e.center~=nil or e.helm or (e.pattern and e.pattern.radius) or e.natoRadial or e.tempestFinale or e.tempestLowSpin)
                if e.leoDrop and action=="parry" then
                    lead=sprintState.leo.lead(now)
                elseif e.phaseTwo then
                    local window=tonumber(action=="parry" and cfg.Block.parryWindow or cfg.Dodge.perfectWindow) or .2
                    local ping=smoothedPing and now-lastGoodPing<=3 and smoothedPing or 0
                    lead=window*.44+math.min(frameTime,window*.13)+ping*(e.timestamped and .5 or 1)
                elseif (e.neriusLunge or e.timestamped) and smoothedPing and now-lastGoodPing<=3 then
                    lead=math.max(.015,lead-smoothedPing*.5)
                end
                if action=="parry" and e.tempestSequence then
                    local ping=smoothedPing and now-lastGoodPing<=3 and smoothedPing or 0
                    local window=tonumber(cfg.Block.parryWindow) or .2
                    lead=math.min((e.swingInterval or .35)-.035,ping+window*.40+math.min(.025,frameTime+jitter*.35))
                elseif action=="parry" and e.other then
                    lead=sprintState.mix.lead(e,now)
                elseif action=="parry" and e.special=="whirl" then
                    lead=sprintState.spinLead(e,at,now)
                elseif e.ringProjectile then
                    -- Flight uses receipt-relative time, so retain RTT compensation.
                    e.ringContactAt=at
                elseif e.charge and not e.helm and action=="parry" and not e.neriusLunge and not e.special then
                    lead=lead+math.min(.035,(tonumber(cfg.Block.parryWindow) or .2)*.175)
                elseif not e.phaseTwo and not e.center and not e.tempestFinale and not e.tempestLowSpin and action=="parry" then
                    -- Small early cushion for melee only; the tested charge lead is unchanged.
                    lead=lead+math.min(.015,(tonumber(cfg.Block.parryWindow) or .2)*.075)
                end
                local cooldown=action=="parry" and cfg.Block.parryCooldown or cfg.Dodge.cooldown
                local last=action=="parry" and lastParry or lastDodge
                if e.meleeTrack and e.swingCount>1 and e.swingInterval and action=="parry" then
                    -- Don't spend a later tap before the preceding hit.
                    lead=math.min(lead,math.max(.035,e.swingInterval-.025))
                end
                local inDanger=at and threatened(e,root,action) and (fighting or action~="parry" or facingForParry(e,root))
                local nearFeint=false
                if fighting and at and e.handle and not e.center and not e.other then
                    local pose=rawPose(e.handle)
                    if pose then local delta=pose.Position-root.Position;nearFeint=math.abs(delta.Y)<7 and Vector3.new(delta.X,0,delta.Z).Magnitude<=9 end
                end
                local readyAt=feintState.readyAt(action,native)
                local canRespond=inDanger and now>=readyAt
                if (e.meleeTrack or e.tempestSequence or e.special=="whirl") and action=="parry" and native.block then canRespond=false end
                if e.other and now>=at-lead then
                    e.skip=not inDanger and "outside attack hitbox" or now<readyAt and "cooldown"
                        or native.block and "already blocking" or "input unavailable"
                end
                local nerius=e.bossCircle or e.neriusLunge or (e.bossData and (e.bossData.id=="NeriusTheEvilTreant" or e.bossData.id=="TheIndolentTreent"))
                -- Offensive probabilities never decide a defensive parry.
                local defendSwing=e.other and inDanger and action=="parry" and (autoParry or sprintState.mix.active())
                if not defendSwing and (inDanger or nearFeint) and own and own.fn and not feintState.enabled and e.mixFeint==nil then
                    e.mixFeint=((e.other and sprintState.mix.active()) or (not e.other and sprintState.mix.o.pve)) and sprintState.mix.roll(sprintState.mix.o.feintChance)
                end
                -- A basic can land first but still leave us in recovery at impact.
                -- Only spend a feint if enabled and there's time for the next frame.
                local mobRecovery=e.meleeTrack and inDanger and action=="parry" and feintState.enabled
                    and own and own.kind=="m1" and own.ends and own.ends>at-lead
                    and readyAt<=at and at-now>math.max(.025,frameTime*1.5)
                if (defendSwing or feintState.enabled or e.mixFeint) and (inDanger or nearFeint) and own and own.fn and own.hit and (defendSwing or mobRecovery or fighting or nerius or own.hit>=at-.015) and now>=readyAt-math.max(0,at-now-lead) then
                    local recovery=action=="dodge" and cfg.feintRecoveryFor(player:GetAttribute("WeaponType")) or 0
                    local extra=math.max(defendSwing and .075 or fighting and .24 or (nerius and .14 or .035),frameTime*2)+recovery
                    local early=(defendSwing or mobRecovery or nerius or fighting) and own.kind=="m1" and own.hit-now<=.12 and at-now<=lead+extra+.12
                    if (not (e.meleeTrack or e.tempestSequence or e.special=="whirl") or at-now>math.max(.025,frameTime*1.5)) and (not defendSwing or (now<at-.025 and readyAt<=at)) and (now>=at-lead-extra or early) and now<=at+.015 and (not feintAt or at<feintAt) then feintCandidate=e;feintAt=at end
                end
                if canRespond and now>=at-lead and now<=at+.015 then
                    if not chosen or at<chosenAt then chosen=e;chosenAt=at;chosenAction=action end
                end
            end
        end
    end
    if feintCandidate and now-feintState.attempt>.10 and (not chosenAt or feintAt<=chosenAt) then
        feintState.attempt=now
        local ok,err=pcall(own.fn)
        if not ok then message("Auto Feint failed: "..tostring(err))
        else message("Feint requested: "..tostring(feintCandidate.name or "attack")) end
        if fighting and sprintState.fightFeinted then sprintState.fightFeinted(now,own.kind,ok) end
        -- Re-read the original combat state next heartbeat before defending.
        return
    end
    if not chosen or now-lastAction<((chosen.other or chosen.followUp) and .055 or chosen.retryAfter and .065 or (fighting and .075 or .12)) or not threatened(chosen,root,chosenAction) then return end
    -- Native block can queue during basic/skill recovery. Never block that
    -- request solely because the high-level feint state reports busy.
    if own and chosenAction=="dodge" and (own.busy or (own.recovery and now<own.recovery)) then return end
    -- If weapon state changed, re-evaluate with the proper timing next heartbeat.
    if effectiveAction(chosen,weaponAway(),root)~=chosenAction then return end
    if fighting and chosenAction=="parry" and not chosen.leoDrop and sprintState.fightFaceExact then
        if not sprintState.fightFaceExact(root,chosen,chosenAt,now) then return end
    elseif fighting and chosenAction=="dodge" and sprintState.fightReleaseFacing then
        sprintState.fightReleaseFacing()
    end
    if chosenAction=="parry" and not facingForParry(chosen,root) then return end
    -- A second press during a native tap guard converts it to hold, not parry.
    -- Wait for the confirmed-hit release or natural expiration instead.
    if chosenAction=="parry" and (chosen.other or chosen.tempestFrenzy or chosen.encounter or feintState.rapidTap) and native.block==true then return end
    if fighting and sprintState.fightGuarded and sprintState.fightGuarded() then
        if chosenAction=="parry" and native.block==true then return end
        if sprintState.fightReleaseGuard then sprintState.fightReleaseGuard();return end
    end
    local cooldown=chosenAction=="parry" and cfg.Block.parryCooldown or cfg.Dodge.cooldown
    local last=chosenAction=="parry" and lastParry or lastDodge
    if sprintState.mix.guard then sprintState.mix.release();return end
    if now<feintState.readyAt(chosenAction,native) then return end
    for i=#pending,1,-1 do if pending[i]==chosen then chosenIndex=i;break end end
    local key=chosenAction=="parry" and parryKey or dodgeKey
    local pvpParry=chosen.other and chosenAction=="parry"
    if (pvpParry and sprintState.mix.parry(chosen,now)) or (not pvpParry and tap(key)) then
        if chosen.leoDrop then
            local state=sprintState.leo.tracked[mobState.handleOf(chosen.handle) or chosen.handle]
            if state then state.sent=now+.65 end
        end
        if chosenAction=="parry" then feintState.rapidSent(chosen,now,chosenAt,native) end
        if chosen.phaseTwo then chosen.phaseSentAt=chosenAt end
        if chosen.ringProjectile then chosen.ringDispatchedAt=chosenAt end
        local spin=chosenAction=="parry" and chosen.special=="whirl"
        if not chosen.special or spin then
            local before
            if chosenAction=="parry" then before=native.parryAt else before=native.dodgeStarted end
            chosen.attempt={at=now,action=chosenAction,before=before,started=native.parryStarted,old=last}
            if spin then
                chosen.responded=false
                chosen.attempt.contact=chosenAt
                chosen.attempt.retry=chosen.retryUntil~=nil
            end
            if fighting and sprintState.fightDefenseSent then sprintState.fightDefenseSent(now,chosenAt,chosenAction,chosen) end
            if not fighting then print(string.format("[Rin Parry] %s requested / %s / %.3fs before impact",chosenAction,tostring(chosen.name),chosenAt-now)) end
        else chosen.responded=true end
        if chosen.special=="whirl" then
            chosen.retryUntil=nil;chosen.retryAfter=nil
            chosen.spinDeadline=chosenAt
            chosen.nextTry=chosenAt+math.max(.25,tonumber(chosen.attack.whirl.again) or .6)-sprintState.spinLead(chosen,chosenAt,now)
        elseif chosenIndex and chosen.special and not fighting then table.remove(pending,chosenIndex) end
        lastAction=now
        if chosenAction=="parry" then lastParry=now else lastDodge=now end
        message((chosenAction=="parry" and "Parry: " or "Dodge: ")..tostring(chosen.name or "attack"))
    end
end)
local lifeEvent=remotes:FindFirstChild("LifeSkillEvent")
if lifeEvent then
    connect(lifeEvent.OnClientEvent,function(kind,character,node,beat)
        if kind=="GatherRefused" then gatherBeat=nil;return end
        if character~=player.Character then return end
        if kind=="Beat" and type(beat)=="number" then gatherBeat={node=node,at=beat}
        elseif kind=="GatherStop" or kind=="Gathered" or kind=="Struck" then gatherBeat=nil end
    end)
end
local combatModule=ps:FindFirstChild("CombatClient")
combatHUD=combatModule and combatModule:FindFirstChild("CombatHUD")
if combatHUD then local ok,res=pcall(require,combatHUD);combatHUD=ok and res or nil end
-- Read the existing HUD ring state when the test host supports read-only
-- upvalue inspection. Never alter its marks, clocks, or server result.
local function isClashRing(v)
    return type(v)=="table" and type(v.arcs)=="table" and type(v.marks)=="table"
        and type(v.from)=="number" and type(v.start)=="number" and type(v.token)=="number"
end
local function findClashRing()
    if not combatHUD then return nil end
    for _,fn in ipairs({combatHUD.ringOn,combatHUD.clashPress}) do
        local values=feintState.upvalues(fn)
        if type(values)=="table" then
            for _,v in pairs(values) do if isClashRing(v) then return v end end
        end
    end
end
local ringAttempts={}
local ringToken=nil
local ringStart=nil
-- Same first-unexpired-arc rule as CombatHUD.clashPress. A mouse-down
-- is sent once per eligible window; no rapid-fire retries or fake marks.
local function nextClashPrompt(arcs,first,marks,sent,now,start)
    if now<start then return nil end
    for i=math.max(1,first),#arcs do
        local arc=arcs[i]
        local closes=arc.pass+arc.half
        if marks[i]==false then return nil end
        if now<=closes then
            if marks[i]~=nil or sent[i] then return nil end
            local opens=math.max(start,arc.pass-arc.half)
            if i>first then opens=math.max(opens,arcs[i-1].pass+arcs[i-1].half) end
            if opens>=closes then return nil end
            local target=opens+(closes-opens)*.5
            if now<target or now>=closes-.004 then return nil end
            return i,target
        end
    end
end
local function stepClash(now)
    if sprintState.leo.escape() then return end
    if clashMouse.held and os.clock()>=clashMouse.releaseAt then clashMouse.release() end
    if clashSchedule and now>clashSchedule.untilTime then clashSchedule=nil end
    if not (autoClash and combatHUD and combatHUD.ringOn and combatHUD.ringOn()) then
        if not (sprintState.fightActive and sprintState.fightActive()) then clashMouse.release() end;clashRingState=nil;ringToken=nil;ringStart=nil;ringAttempts={};return
    end
    if not sprintState.combatFocus() or (focus and UIS:GetFocusedTextBox()) then return end
    local fighting=sprintState.fightActive and sprintState.fightActive()
    if fighting and not sprintState.nativeAttackReady() then return end
    if not fighting and not focus then return end
    if not fighting and not clashMouse.init() then return end
    clashRingState=clashRingState or findClashRing()
    local live=clashRingState
    local state,attempts
    if live and live.on then
        if ringToken~=live.token or ringStart~=live.start then
            ringToken=live.token;ringStart=live.start
            ringAttempts=clashSchedule and math.abs(clashSchedule.start-live.start)<.1 and clashSchedule.sent or {}
            print("[Rin Clash] HUD ring active; prompts: "..tostring(#live.arcs))
            panel.Visible=false
        end
        if live.missed then return end
        state=live;attempts=ringAttempts
    elseif clashSchedule then
        state=clashSchedule;attempts=state.sent
        if ringStart~=state.start then
            ringStart=state.start;panel.Visible=false
            print("[Rin Clash] Event ring active; prompts: "..tostring(#state.arcs))
        end
    else return end
    if clashMouse.held then return end
    local i,target=nextClashPrompt(state.arcs,state.from,state.marks,attempts,now,state.start)
    if not i then return end
    attempts[i]={at=now,done=true}
    clashMouse.sentAt=os.clock()
    local ok,err
    if fighting then ok,err=sprintState.attackInput()
    elseif focus then ok,err=clashMouse.press() end
    if ok then
        print(string.format("[Rin Clash] Prompt %d, offset %+.1f ms (%s)",i,(now-target)*1000,fighting and "native callback" or tostring(clashMouse.mode)))
    else
        warn("[Rin Clash] Input failed: "..tostring(err))
    end
end
-- Shared attempt records prevent overlapping render/heartbeat clicks.
connect(Run.RenderStepped,function() stepClash(workspace:GetServerTimeNow()) end)
local callbackRetry=0
connect(Run.Heartbeat,function()
    if unloaded then return end
    local now=workspace:GetServerTimeNow()
    if os.clock()>=callbackRetry and ((backgroundParry and not directParryDown) or (autoGather and not directGather)) then callbackRetry=os.clock()+2;discoverCallbacks() end
    stepClash(now)
    if gatherBeat then
        local b=gatherBeat
        if not (lifeState and lifeState.gathering) or not b.node or not b.node.Parent then gatherBeat=nil
        elseif now>=b.at then
            gatherBeat=nil
            if autoGather and now-b.at<.09 then
                if directGather then pcall(directGather)
                elseif focus and sendKey and lifeState.Key then tap(lifeState.Key) end
            end
        end
    end
end)
updatePing(os.clock(),0)
refresh()
message(sendKey and ("Ready | "..inputMode) or "Keyboard input unavailable in this environment.")

-- Embedded previous background-capable fishing controller.
local function initializeFishing()
local function hubIsUnloaded() return unloaded end
-- Auto Fish | standalone input-driven client script + automatic water aim
-- Keep the original fishing controller enabled. No controller replacement.
-- Prefers the existing fishing controller input callbacks when the host exposes them.
-- Otherwise uses foreground-only mouse input and pauses while unfocused.
-- Roblox may throttle or suspend rendering when minimized; background progress is not guaranteed.
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local RS = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local player = Players.LocalPlayer
local pg = player:WaitForChild("PlayerGui")
local name = "KittyAutoFishInput"
if pg:FindFirstChild(name) then warn("[Rin Hub] Unload the standalone fishing script first.");return end
local gui = Instance.new("ScreenGui")
gui.Name = name; gui.ResetOnSpawn = false; gui.DisplayOrder = 100
 gui.Parent = pg
local function make(class, parent, props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end
local frame = panel
local button = fishBtn
local status=make("TextLabel",gui,{Visible=false,Text="Initializing..."})
local enabled, held = false,false
local unloaded = false
local connections = {}
local function connect(signal, callback)
    if unloaded then return end
    local connection = signal:Connect(function(...)
        if not unloaded then callback(...) end
    end)
    connections[#connections+1] = connection
    return connection
end
connect(status:GetPropertyChangedSignal("Text"),function()
    local t=status.Text
    if t=="Disabled" or t:find("F6 toggle",1,true) then t="Equip a fishing rod near water" end
    switches[button].description.Text=t
end)
local sendInput, inputName
local directInput = false
local windowFocused = true
local focusEpoch, focusReadyAt = 0, 0
local pausedForFocus = false
local phase = "idle"
local nextAt, phaseAt, lastChange = 0,0,0
local previousFish, previousBar, fishV, barV = nil,nil,0,0
local castDuration=0.15+0.75*0.5
local cfg
local state
local aimCamera, previousCameraType, lockedCameraFrame
local CAST_POWER = 0.50
local function unlockAim()
    local cam, oldType = aimCamera, previousCameraType
    aimCamera, previousCameraType, lockedCameraFrame = nil, nil, nil
    if cam and cam.Parent and oldType and cam.CameraType == Enum.CameraType.Scriptable then
        cam.CameraType = oldType
    end
end
local function applyAim()
    if aimCamera and lockedCameraFrame and workspace.CurrentCamera == aimCamera then
        aimCamera.CameraType = Enum.CameraType.Scriptable
        aimCamera.CFrame = lockedCameraFrame
    end
end
local function setPhase(p)
    phase=p; phaseAt=os.clock()
    if p=="reel" then previousFish=nil; previousBar=nil; fishV=0; barV=0 end
end
local function mouse(value)
    if value==held then return true end
    if not sendInput then return false end
    if not directInput and not windowFocused then
        held = false
        return not value
    end
    local ok,err=pcall(sendInput,value)
    if ok then held=value; lastChange=os.clock(); return true end
    enabled=false; unlockAim(); paintSwitch(button,false)
    status.Text="Input failed: "..tostring(err)
    warn("[Auto Fish] "..tostring(err))
    return false
end
local function stop(message)
    enabled=false
    local ok=mouse(false)
    unlockAim()
    paintSwitch(button,false)
    if ok then status.Text=message or "Disabled" end
end
-- Unload only resources owned by this script. The game's original
-- fishing controller and its UI remain untouched.
local function unload(destroying)
    if unloaded then return end
    unloaded = true
    enabled = false
    for _, connection in ipairs(connections) do
        connection:Disconnect()
    end
    table.clear(connections)
    if held and sendInput then
        local ok, err = pcall(sendInput, false)
        if not ok then warn("[Auto Fish] Could not release mouse: "..tostring(err)) end
    end
    held = false
    local ok, err = pcall(unlockAim)
    if not ok then warn("[Auto Fish] Could not restore camera: "..tostring(err)) end
    if not destroying then gui:Destroy() end
end
fishCleanup=function() unload(false) end
connect(gui.Destroying, function() unload(true) end)
-- Nonstandard input functions are only used when the host provides them.
-- Normal Roblox LocalScripts do not expose these globals.
if type(mouse1press)=="function" and type(mouse1release)=="function" then
    local down,up=mouse1press,mouse1release
    sendInput=function(value) if value then down() else up() end end
    inputName="Host mouse input"
else
    local ok,virtual=pcall(function() return UIS:CreateVirtualInput() end)
    if ok and virtual then
        sendInput=function(value)
            local camera=workspace.CurrentCamera
            assert(camera,"No camera")
            local p=camera.ViewportSize
            virtual:SendMouseButton(Vector2.new(math.floor(p.X*.55),math.floor(p.Y*.35)),Enum.UserInputType.MouseButton1,value,0)
        end
        inputName="Virtual input"
    end
end
local shared=RS:WaitForChild("Shared",10)
local remotes=RS:WaitForChild("Remotes",10)
local fishingEvent=remotes and remotes:WaitForChild("LifeSkillEvent",10)
local data=shared and shared:WaitForChild("LifeSkillData",10)
if unloaded or hubIsUnloaded() then return end
if not fishingEvent or not data then status.Text="Fishing modules missing."; return end
local success,loaded=pcall(require,data)
if unloaded then return end
if not success then status.Text="Fishing config failed to load."; return end
cfg=loaded
local ps=player:WaitForChild("PlayerScripts")
local stateModule=ps:WaitForChild("LifeSkillState",10)
if stateModule then local good, val=pcall(require,stateModule); if good then state=val end end
if unloaded then return end
-- The original FishingClient binds its own touch attack handlers at
-- source lines 1161 (down) and 1168 (up). Select only those callbacks,
-- never the separate CombatClient attack handlers on the same button.
-- getconnections is host-specific, not an official Roblox LocalScript API.
local function findControllerInput()
    if type(getconnections) ~= "function" then return nil end
    local hud = pg:FindFirstChild("HUD")
    local touch = hud and hud:FindFirstChild("TouchButtons")
    local attack = touch and touch:FindFirstChild("AttackButton")
    if not attack or not attack:IsA("GuiButton") then return nil end
    local function candidates(signal)
        local ok, list = pcall(getconnections, signal)
        local result = {}
        if not ok or type(list) ~= "table" then return result end
        for _, connection in pairs(list) do
            local good, fn = pcall(function() return connection.Function end)
            if good and type(fn) == "function" then
                local source, line
                if type(debug.info) == "function" then
                    local infoOK, a, b = pcall(debug.info, fn, "sl")
                    if infoOK then source, line = a, b end
                end
                if (not source or not line or line < 0) and type(debug.getinfo) == "function" then
                    local infoOK, info = pcall(debug.getinfo, fn)
                    if infoOK and type(info) == "table" then
                        source, line = info.source or info.short_src, info.linedefined
                    end
                end
                if type(source) == "string" and type(line) == "number" then
                    result[#result+1] = {fn=fn, source=source, line=line}
                end
            end
        end
        return result
    end
    local downs, ups = candidates(attack.MouseButton1Down), candidates(attack.MouseButton1Up)
    local matches = {}
    for _, d in ipairs(downs) do
        for _, u in ipairs(ups) do
            if d.source == u.source and math.abs(d.line-1161)<=1 and math.abs(u.line-1168)<=1 then
                matches[#matches+1] = {d.fn,u.fn}
            end
        end
    end
    -- A named fishing source is also acceptable if the line numbers shifted.
    if #matches == 0 then
        for _, d in ipairs(downs) do
            for _, u in ipairs(ups) do
                if d.source == u.source and string.find(string.lower(d.source), "fish", 1, true)
                    and u.line-d.line >= 5 and u.line-d.line <= 10 then
                    matches[#matches+1] = {d.fn,u.fn}
                end
            end
        end
    end
    if #matches ~= 1 then return nil end
    local down, up = matches[1][1], matches[1][2]
    return function(value)
        if value then down() else up() end
    end
end
local function tryControllerInput()
    if directInput or held then return end
    local ok, backend = pcall(findControllerInput)
    if ok and backend then
        sendInput = backend
        directInput = true
        inputName = "Controller callbacks"
    end
end
tryControllerInput()
local function rodReady()
    local c=player.Character
    local h=c and c:FindFirstChildOfClass("Humanoid")
    return h and h.Health>0 and cfg.rod(c:GetAttribute("HeldItem")) and not player:GetAttribute("Riding") and not (state and state.gathering)
end
-- Use the same tagged water, cast range, and 1.5-stud sampling as
-- the original fishing controller. This only chooses a camera direction;
-- the existing controller still performs and validates every cast.
local function waterAim()
    local cam = workspace.CurrentCamera
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local range = cfg and cfg.CastRange
    if not (cam and root and range and range.min and range.max) then return nil end
    local origin = root.Position
    local height = origin.Y + 2
    local targetDistance = range.min + (range.max - range.min) * CAST_POWER
    local waters = {}
    for _, part in ipairs(CollectionService:GetTagged("Water")) do
        if part:IsA("BasePart") and part:IsDescendantOf(workspace) then
            local cf, half = part.CFrame, part.Size / 2
            local cylinder = part:IsA("Part") and part.Shape == Enum.PartType.Cylinder
            local axis = cylinder and cf.XVector or cf.YVector
            local spread = cylinder and half.Y or Vector2.new(half.X, half.Z).Magnitude
            local upright = math.abs(axis.Y)
            local tilt = Vector2.new(axis.X, axis.Z).Magnitude
            local allowance = upright <= .001 and math.huge or tilt * (math.abs(height - cf.Position.Y) + spread * tilt) / upright
            if Vector2.new(origin.X-cf.Position.X, origin.Z-cf.Position.Z).Magnitude <= range.max + 1 + spread + allowance then
                waters[#waters+1] = {cf=cf, half=half, cylinder=cylinder}
            end
        end
    end
    if #waters == 0 then return nil end
    local function surface(x,z)
        local highest
        for _, w in ipairs(waters) do
            local v = w.cf:PointToObjectSpace(Vector3.new(x,height,z))
            local h = w.half
            local point
            if w.cylinder then
                if Vector2.new(v.Y,v.Z).Magnitude <= h.Y then
                    point = w.cf:PointToWorldSpace(Vector3.new(h.X,v.Y,v.Z))
                end
            elseif math.abs(v.X) <= h.X and math.abs(v.Z) <= h.Z then
                point = w.cf:PointToWorldSpace(Vector3.new(v.X,h.Y,v.Z))
            end
            if point and point.Y <= height and (not highest or point.Y > highest.Y) then
                highest = point
            end
        end
        return highest
    end
    local look = cam.CFrame.LookVector
    local forward = Vector3.new(look.X,0,look.Z)
    if forward.Magnitude < .1 then
        local r = root.CFrame.LookVector
        forward = Vector3.new(r.X,0,r.Z)
    end
    if forward.Magnitude < .1 then return nil end
    forward = forward.Unit
    local bestDir, bestScore
    local function evaluate(direction)
        if direction.Magnitude < .1 then return end
        local dir = direction.Unit
        local closest
        for dist = range.min, range.max, 1.5 do
            local p = origin + dir * dist
            local hit = surface(p.X,p.Z)
            if hit and origin.Y-hit.Y < 25 then
                local errorDistance = math.abs(dist-targetDistance)
                if not closest or errorDistance < closest then closest = errorDistance end
            end
        end
        if closest then
            local angle = math.acos(math.clamp(forward:Dot(dir),-1,1))
            local score = closest + angle * 1.5
            if not bestScore or score < bestScore then
                bestDir,bestScore = dir,score
            end
        end
    end
    evaluate(forward)
    -- Prefer the player's current direction if it already reaches water.
    if bestDir then return bestDir end
    -- Include exact directions to water centers as well as a full sweep.
    for _, w in ipairs(waters) do
        local delta = w.cf.Position-origin
        evaluate(Vector3.new(delta.X,0,delta.Z))
    end
    for degrees = 5, 180, 5 do
        local a = math.rad(degrees)
        for _, sign in ipairs({-1,1}) do
            local c,t = math.cos(a), math.sin(a)*sign
            evaluate(Vector3.new(forward.X*c-forward.Z*t,0,forward.X*t+forward.Z*c))
        end
    end
    return bestDir
end
local function lockWaterAim()
    unlockAim()
    local dir = waterAim()
    local cam = workspace.CurrentCamera
    if not (dir and cam) then return false end
    local old = cam.CFrame
    -- Preserve a comfortable vertical angle; the original cast uses
    -- only the horizontal portion of the camera's LookVector.
    local y = math.clamp(old.LookVector.Y,-.85,.85)
    local horizontal = math.sqrt(1-y*y)
    local look = Vector3.new(dir.X*horizontal,y,dir.Z*horizontal)
    aimCamera, previousCameraType = cam, cam.CameraType
    lockedCameraFrame = CFrame.lookAt(old.Position,old.Position+look)
    applyAim()
    return true
end
local function ui()
    local fish=pg:FindFirstChild("Fishing")
    local reel=fish and fish:FindFirstChild("ReelBar")
    local track=reel and reel:FindFirstChild("Track")
    local charge=pg:FindFirstChild("FishingCharge")
    local gauge=charge and charge:FindFirstChild("Gauge")
    local inner=gauge and gauge:FindFirstChild("Inner")
    local line=reel and reel:FindFirstChild("Line")
    return reel,track and track:FindFirstChild("Marker"),track and track:FindFirstChild("Box"),line and line:FindFirstChild("Fill"),charge,inner and inner:FindFirstChild("Fill"),pg:FindFirstChild("FishingBite")
end
connect(fishingEvent.OnClientEvent, function(kind,character)
    if kind=="Refused" then
        if enabled then mouse(false); unlockAim(); setPhase("idle"); nextAt=os.clock()+2 end
        return
    end
    if character~=player.Character then return end
    if kind=="Cast" then unlockAim(); setPhase("wait")
    elseif kind=="Bite" then setPhase("bite")
    elseif kind=="Hooked" then
        if enabled then mouse(false) end
        setPhase("reel")
    elseif kind=="Caught" or kind=="Stop" then
        if enabled then mouse(false) end
        setPhase("idle"); nextAt=os.clock()+1.4
    end
end)
local function toggleFishing()
    if enabled then stop(); return end
    tryControllerInput()
    if not sendInput then status.Text="Fishing input unavailable.";warn("[Rin Hub] No mouse input API in this environment.");return end
    if not rodReady() then status.Text="Equip your fishing rod first.";warn("[Rin Hub] Equip your fishing rod first.");return end
    local reel,_,_,_,charge,_,bite=ui()
    if not reel then status.Text="Waiting for original fishing UI."; return end
    enabled=true; paintSwitch(button,true)
    if reel.Visible then setPhase("reel")
    elseif bite and bite.Enabled then setPhase("bite")
    elseif charge and charge.Enabled then stop("Release your current cast first."); return
    elseif state and state.fishing and phase=="idle" then setPhase("wait") end
    nextAt=os.clock()+.75
    pausedForFocus=false
    status.Text=directInput and "Background input ready | F6 to stop" or "Foreground input ready | F6 to stop"
end
connect(button.Activated, toggleFishing)
connect(UIS.InputBegan, function(input,processed)
    if not processed and not UIS:GetFocusedTextBox() and input.KeyCode==Enum.KeyCode.F6 then toggleFishing() end
end)
connect(player.CharacterAdded, function() stop("Respawned. Enable again."); setPhase("idle") end)
-- The original controller clears held keys and cancels an unfinished
-- charge on WindowFocusReleased. Resynchronize after that event rather
-- than assuming our last input is still active.
local function recoverFocusState()
    held = false
    lastChange = 0
    previousFish, previousBar, fishV, barV = nil,nil,0,0
    local reel,_,_,_,charge,_,bite = ui()
    if not enabled then return end
    if reel and reel.Visible then
        setPhase("reel")
    elseif bite and bite.Enabled then
        setPhase("bite")
    elseif charge and charge.Enabled then
        -- The original focus handler normally hides this before recovery.
        unlockAim()
        setPhase("idle")
        nextAt = os.clock()+.4
    elseif phase == "charging" then
        unlockAim()
        setPhase("idle")
        nextAt = os.clock()+.25
    elseif phase == "reel" then
        setPhase("finishing")
        nextAt = os.clock()+2.5
    elseif phase == "hook" and state and state.fishing then
        setPhase("wait")
    elseif phase == "wait" and state and not state.fishing then
        setPhase("idle")
        nextAt = os.clock()+.5
    end
end
connect(UIS.WindowFocusReleased, function()
    windowFocused = false
    focusEpoch = focusEpoch + 1
    local epoch = focusEpoch
    focusReadyAt = os.clock()+.20
    if not enabled then return end
    if not directInput then
        -- Release an existing press once; never generate new desktop
        -- clicks while another application is focused.
        if held and sendInput then pcall(sendInput, false) end
        held = false
        pausedForFocus = true
        status.Text = "Paused: background input unavailable."
    end
    task.defer(function()
        if unloaded or epoch ~= focusEpoch or not enabled then return end
        recoverFocusState()
        unlockAim()
        if directInput then status.Text="Background fishing active" end
    end)
end)
connect(UIS.WindowFocused, function()
    windowFocused = true
    focusEpoch = focusEpoch + 1
    focusReadyAt = os.clock()+.15
    if not enabled then return end
    if pausedForFocus then
        pausedForFocus = false
        recoverFocusState()
        if phase == "wait" then phaseAt = os.clock() end
        status.Text="Resuming fishing..."
    end
end)
local function step(dt)
    if unloaded or not enabled then return end
    local now=os.clock()
    if now<focusReadyAt then return end
    if not windowFocused and not directInput then
        status.Text="Paused: background input unavailable."
        return
    end
    if not rodReady() then stop("Rod unequipped or unavailable."); return end
    if aimCamera and workspace.CurrentCamera ~= aimCamera then stop("Camera changed. Enable again."); return end
    if windowFocused and UIS:GetFocusedTextBox() then stop("Typing detected. Enable again."); return end
    local reel,fish,bar,progress,charge,fill,bite=ui()
    if not reel then stop("Original fishing UI missing."); return end
    if not directInput and inputName=="Host mouse input" and not held then
        local m=UIS:GetMouseLocation()
        local p,z=frame.AbsolutePosition,frame.AbsoluteSize
        if frame.Visible and m.X>=p.X and m.X<=p.X+z.X and m.Y>=p.Y and m.Y<=p.Y+z.Y+36 then
            status.Text="Move cursor off the menu (F6 to stop)."; return
        end
    end
    if reel.Visible and phase~="reel" and phase~="finishing" then setPhase("reel") end
    if phase=="reel" then
        if not reel.Visible and now-phaseAt<.3 then return end
        if not reel.Visible then
            mouse(false); setPhase("finishing"); nextAt=now+2.5; return
        end
        if not fish or not bar then stop("Reel marker or box missing."); return end
        local x,b=fish.Position.X.Scale,bar.Position.X.Scale
        if previousFish and dt>0 and dt<.15 then
            local alpha=math.clamp(dt*18,0,1)
            fishV=fishV+(math.clamp((x-previousFish)/dt,-5,5)-fishV)*alpha
            barV=barV+(math.clamp((b-previousBar)/dt,-5,5)-barV)*alpha
        end
        previousFish=x; previousBar=b
        local width=bar.Size.X.Scale
        local target=math.clamp(x+fishV*.10,width/2,1-width/2)
        local accel=math.max(cfg.Reel.accel,.01)
        local projected=b+barV*math.abs(barV)/(2*accel)+barV*.035
        local errorX=target-projected
        local desired=held
        if errorX>.008 then desired=true elseif errorX<-.008 then desired=false end
        if progress then
            local tint=progress.ImageColor3
            -- Original color lerps green from 170 to 60 as tension rises.
            local tension=math.clamp((170-tint.G*255)/110,0,1)
            if tension>.42 then desired=false end
            status.Text=string.format("Reeling: %d%% | Tension: %d%%",math.floor(progress.Size.X.Scale*100),math.floor(tension*100))
        else status.Text="Reeling..." end
        if now-lastChange>=.035 then mouse(desired) end
    elseif phase=="bite" then
        if mouse(true) then setPhase("hook"); status.Text="Hooking fish..." end
    elseif phase=="hook" then
        if now-phaseAt>=.10 then mouse(false) end
        if now-phaseAt>3 then stop("Hook timed out. Enable again.") end
    elseif phase=="charging" then
        applyAim()
        local power=fill and fill.Size.X.Scale or 0
        status.Text=string.format("Casting: %d%%",math.floor(power*100))
        if charge and charge.Enabled and power>=.50 then
            setPhase("cast"); mouse(false); status.Text="Casting into water..."
        elseif now-phaseAt>=castDuration+.30 then
            stop("Charge meter did not respond to input."); setPhase("idle")
        end
    elseif phase=="cast" then
        if now-phaseAt>2.5 then stop("Cast not acknowledged. Check input and water.") end
    elseif phase=="wait" then
        status.Text="Waiting for a bite..."
        if bite and bite.Enabled then setPhase("bite") end
        if now-phaseAt>90 then stop("Bite timed out. Enable again.") end
    elseif phase=="finishing" then
        status.Text="Waiting for catch result..."
        if now>=nextAt then stop("No catch result. Enable again.") end
    elseif phase=="idle" then
        if now<nextAt then status.Text="Preparing next cast..."; return end
        if state and state.fishing then return end
        if not lockWaterAim() then
            status.Text="No reachable water. Move closer."
            nextAt=now+1.5
            return
        end
        if mouse(true) then
            setPhase("charging")
        else
            unlockAim()
        end
    end
end
-- Keep the casting camera steady even if the mouse moves between frames.
connect(RunService.RenderStepped, function()
    if enabled and aimCamera and (windowFocused or directInput) then applyAim() end
end)
connect(RunService.Heartbeat, function(dt)
    local good,err=pcall(step,dt)
    if not good and not unloaded then stop("Script error. See client console."); warn("[Auto Fish] "..tostring(err)) end
end)
status.Text=directInput and "Background input ready | F6 toggle" or (sendInput and "Foreground only | F6 toggle" or "No supported input API.")

end
startup.stage="Initializing fishing"
local ok,err=pcall(initializeFishing)
if not ok then warn("[Rin Hub] Fishing initialization failed: "..tostring(err)) end



startup.stage="Initializing gathering"
-- Resource travel and selection. This is independent of manual skill checking.
;(function()
    local CollectionService=game:GetService("CollectionService")
    local PFS=game:GetService("PathfindingService")
    local resources=loadModule(shared,"LifeSkillData")
    local inventory=loadModule(ps,"InventoryState")
    local autoResourceBtn=aurora.control(life,328,"Auto gather","Visit the resources you select","leaf")
    local choose=smallButton(life,"Select resources",4,407,476,48,true)
    choose:FindFirstChildOfClass("TextLabel").TextSize=14
    local summary=aurora.card(life,470,106)
    local caption=label(summary,"RESOURCES",18,12,440,21,11,true,COLORS.white)
    local info=label(summary,"Select the resources you want to gather.",18,37,440,57,13,false,COLORS.text)
    info.TextTruncate=Enum.TextTruncate.AtEnd
    info.TextYAlignment=Enum.TextYAlignment.Top
    local dropdown=new("ScrollingFrame",life,{Position=UDim2.fromOffset(4,49),Size=UDim2.fromOffset(476,267),CanvasSize=UDim2.fromOffset(0,0),BackgroundColor3=COLORS.surface,BorderSizePixel=0,ScrollBarThickness=3,Visible=false,ScrollingDirection=Enum.ScrollingDirection.Y})
    round(dropdown,12);stroke(dropdown,COLORS.accentStroke)
    dropdown.ScrollBarImageColor3=COLORS.white
    local selected,known,rows={},{},{}
    local node,points,index,path,blocked=nil,nil,1,nil,nil
    local epoch,busy,nextTry,lastProgress,best,arriveAt,requestedAt=0,false,0,0,math.huge,nil,nil
    local retry={}
    local wasGathering=false
    local movementOwner=nil
    local sprintOwned,nextSprint=false,0
    local wallLinks,wallUntil,wallCooldown={},0,0
    local function restoreWall()
        for _,link in ipairs(wallLinks) do link:Destroy() end
        table.clear(wallLinks);wallUntil=0
    end
    local function stopGatherSprint()
        if sprintOwned and travelSprintToggle and player:GetAttribute("Sprinting")==true then pcall(travelSprintToggle) end
        sprintOwned=false;nextSprint=0
    end
    local function gatherSprint(now)
        if not travelSprintToggle or now<nextSprint or player:GetAttribute("Sprinting")==true then return end
        nextSprint=now+.8
        local ok=pcall(travelSprintToggle)
        if ok and player:GetAttribute("Sprinting")==true then sprintOwned=true end
    end
    local manualKeys={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,[Enum.KeyCode.Space]=true}
    local function horizontal(v) return Vector3.new(v.X,0,v.Z) end
    local function say(t) info.Text=t end
    local function paintResource()
        paintSwitch(autoResourceBtn,autoResourceActive)
        local n=0;for _,v in pairs(selected) do if v then n=n+1 end end
        caption.Text=autoResourceActive and "GATHERING STATUS" or "RESOURCES"
        choose.Text=dropdown.Visible and ("Done   ·   "..n.." selected") or (n==0 and "Select resources" or (n==1 and "1 resource selected" or n.." resources selected"))
        if not autoResourceActive then
            local names={}
            for id,v in pairs(selected) do if v and known[id] then table.insert(names,known[id].name) end end
            table.sort(names)
            local extra=math.max(0,#names-3)
            info.Text=n==0 and "Select the resources you want to gather." or
                (table.concat(names,", ",1,math.min(3,#names))..(extra>0 and ("  +"..extra.." more") or ""))
        end
    end
    local function kindOf(n)
        if not resources or not n:IsA("Model") then return nil end
        local id=n:GetAttribute("Node")
        local k=type(id)=="string" and resources.node(id) or nil
        if k and (k.skill=="Mining" or k.skill=="Lumbering" or k.skill=="Alchemy") then return id,k end
    end
    local function addKnown(n)
        local id,k=kindOf(n);if id then known[id]=k end
    end
    local function rebuild()
        for _,b in ipairs(rows) do b:Destroy() end;table.clear(rows)
        local ids={};for id in pairs(known) do ids[#ids+1]=id end
        table.sort(ids,function(a,b) local x,y=known[a],known[b];if x.skill==y.skill then return x.name<y.name end;return x.skill<y.skill end)
        for i,id in ipairs(ids) do
            local k=known[id]
            local b=smallButton(dropdown,"",6,(i-1)*36+6,462,32)
            local check=new("Frame",b,{Position=UDim2.fromOffset(10,8),Size=UDim2.fromOffset(16,16),BackgroundColor3=COLORS.soft,BorderSizePixel=0})
            round(check,4);local edge=stroke(check,COLORS.accentStroke)
            local tick=new("Frame",check,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1})
            local a=new("Frame",tick,{Position=UDim2.fromOffset(3,8),Size=UDim2.fromOffset(5,2),Rotation=45,BackgroundColor3=COLORS.black,BorderSizePixel=0});round(a,1)
            local c=new("Frame",tick,{Position=UDim2.fromOffset(6,7),Size=UDim2.fromOffset(8,2),Rotation=-45,BackgroundColor3=COLORS.black,BorderSizePixel=0});round(c,1)
            local title=label(b,k.name,36,0,255,32,12,true);title.TextWrapped=false;title.TextTruncate=Enum.TextTruncate.AtEnd
            local meta=label(b,k.skill.."  /  "..tostring(k.proficiency),288,0,160,32,10,false,COLORS.dim,Enum.TextXAlignment.Right)
            meta.TextWrapped=false;meta.TextTruncate=Enum.TextTruncate.AtEnd
            local function paintRow()
                local on=selected[id]==true
                tick.Visible=on;check.BackgroundColor3=on and COLORS.white or COLORS.soft
                edge.Color=on and COLORS.white or COLORS.stroke
                b.BackgroundColor3=on and COLORS.active or COLORS.surface
                title.TextColor3=on and COLORS.white or COLORS.text
            end
            paintRow();rows[#rows+1]=b
            connect(b.Activated,function()
                selected[id]=not selected[id];paintResource();paintRow()
            end)
        end
        dropdown.CanvasSize=UDim2.fromOffset(0,math.max(189,#ids*36+12))
        if #ids==0 then
            rows[1]=label(dropdown,"Move closer to a resource to add it here.",14,60,448,60,13,false,COLORS.dim,Enum.TextXAlignment.Center)
        end
    end
    local function scan()
        for _,n in ipairs(CollectionService:GetTagged("GatherNode")) do addKnown(n) end
    end
    scan();rebuild()
    connect(CollectionService:GetInstanceAddedSignal("GatherNode"),function(n)
        local id=kindOf(n);local fresh=id and not known[id];addKnown(n)
        if fresh and dropdown.Visible then rebuild() end
    end)
    local function openDropdown(open)
        dropdown.Visible=open
        aurora.tameBtn.Visible=not open;fishBtn.Visible=not open;gatherBtn.Visible=not open;aurora.gatherSection.Visible=not open
        aurora.ease(choose.Chevron.Arrow,{Rotation=open and 180 or 0})
        if open then scan();rebuild() end
        paintResource()
    end
    connect(life:GetPropertyChangedSignal("Visible"),function()
        if not life.Visible and dropdown.Visible then openDropdown(false) end
    end)
    connect(choose.Activated,function() openDropdown(not dropdown.Visible) end)
    local function releaseMovement()
        restoreWall();stopGatherSprint()
        if movementOwner and movementOwner.Parent then pcall(function() movementOwner:Move(Vector3.zero,false) end) end
        movementOwner=nil
    end
    local function clearRoute()
        epoch=epoch+1;busy=false;points=nil;index=1;arriveAt=nil;requestedAt=nil;best=math.huge
        if blocked then blocked:Disconnect();blocked=nil end
        if path then path:Destroy();path=nil end
        releaseMovement()
    end
    local function abandon(delay)
        if node then retry[node]=os.clock()+(delay or 8) end
        node=nil;clearRoute();nextTry=os.clock()+.25
    end
    resourceStop=function(reason)
        autoResourceActive=false;node=nil;clearRoute();paintResource()
        say(reason or "Auto gather stopped.")
    end
    function sprintState.resourceSnapshot()
        local ids={}
        for id,on in pairs(selected) do if on then table.insert(ids,id) end end
        table.sort(ids)
        return ids
    end
    function sprintState.resourceLoad(ids)
        if type(ids)~="table" then return end
        if autoResourceActive then resourceStop("Profile loaded.") end
        table.clear(selected)
        for _,id in ipairs(ids) do
            local k=type(id)=="string" and resources and resources.node(id)
            if k and (k.skill=="Mining" or k.skill=="Lumbering" or k.skill=="Alchemy") then
                selected[id]=true;known[id]=k
            end
        end
        if dropdown.Visible then rebuild() end
        paintResource()
    end
    local function hasTool(k)
        if not resources.Tools or not resources.Tools[k.skill] then return true end
        if not inventory or type(resources.bestTool)~="function" then return false end
        return resources.bestTool(k.skill,function(id)
            for _,v in pairs(inventory.items or {}) do if v.id==id then return true end end
            return false
        end)~=nil
    end
    local function eligible(n,k)
        return n.Parent and n:GetAttribute("Depleted")~=true and type(n:GetAttribute("Reach"))=="number"
            and (tonumber(player:GetAttribute(k.skill.."Skill")) or 0)>=(k.proficiency or 0) and hasTool(k)
    end
    local function parts()
        local c=player.Character;local h=c and c:FindFirstChildOfClass("Humanoid");local r=c and c:FindFirstChild("HumanoidRootPart")
        if h and r and h.Health>0 and not h.Sit then return h,r end
    end
    -- A conservative, wall-only recovery: never disable character or terrain collision globally.
    local function recoverWall(h,r,w,now)
        if now<wallCooldown or h.FloorMaterial==Enum.Material.Air or w.Action==Enum.PathWaypointAction.Jump then return false end
        local delta=w.Position-r.Position;local flat=horizontal(delta)
        if flat.Magnitude<.4 or math.abs(delta.Y)>3 then return false end
        local dir=flat.Unit
        local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude;params.FilterDescendantsInstances={player.Character};params.RespectCanCollide=true
        local hit=workspace:Raycast(r.Position,dir*4,params)
        local wall=hit and hit.Instance
        -- Ignore Terrain, slopes, meshes/unions that could include a floor, and moving parts.
        if not wall or not wall:IsA("Part") or wall.Shape~=Enum.PartType.Block or not wall.Anchored or not wall.CanCollide or math.abs(hit.Normal.Y)>.12 then return false end
        if math.abs(wall.CFrame.UpVector.Y)<.98 then return false end
        local thickness=math.abs(dir:Dot(wall.CFrame.RightVector))*wall.Size.X+math.abs(dir:Dot(wall.CFrame.LookVector))*wall.Size.Z
        if thickness>3 or wall.Size.Y<5 then return false end
        local far=hit.Position+dir*(thickness+1.8)
        local function ground(pos)
            return workspace:Raycast(pos+Vector3.new(0,2,0),Vector3.new(0,-9,0),params)
        end
        local g1,g2=ground(r.Position),ground(far)
        if not g1 or not g2 or g1.Instance==wall or g2.Instance==wall or g1.Normal.Y<.85 or g2.Normal.Y<.85 or math.abs(g1.Position.Y-g2.Position.Y)>1.5 then return false end
        restoreWall();wallCooldown=now+5
        for _,part in ipairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                local link=Instance.new("NoCollisionConstraint");link.Part0=part;link.Part1=wall;link.Parent=part;wallLinks[#wallLinks+1]=link
            end
        end
        wallUntil=now+.5;return #wallLinks>0
    end
    local function inReach(n,r)
        local p=n:GetPivot().Position
        return math.abs(p.Y-r.Position.Y)<=14 and horizontal(p-r.Position).Magnitude<=(n:GetAttribute("Reach") or 0)-.05
    end
    local function nativeTarget(r)
        local bestNode,score=nil,0
        for _,n in ipairs(CollectionService:GetTagged("GatherNode")) do
            local reach=n:GetAttribute("Reach")
            if n:IsA("Model") and type(reach)=="number" and n:GetAttribute("Depleted")~=true then
                local p=n:GetPivot().Position;local v=horizontal(r.Position-p).Magnitude-reach
                if math.abs(p.Y-r.Position.Y)<=14 and v<=score then bestNode,score=n,v end
            end
        end
        return bestNode
    end
    local function plan(r)
        if busy then return end
        busy=true;local token=epoch;local origin=r.Position
        local candidates={}
        for _,n in ipairs(CollectionService:GetTagged("GatherNode")) do
            local id,k=kindOf(n)
            if id and selected[id] and eligible(n,k) and (retry[n] or 0)<=os.clock() then
                local p=n:GetPivot().Position;candidates[#candidates+1]={node=n,kind=k,d=(p-origin).Magnitude}
            end
        end
        table.sort(candidates,function(a,b) return a.d<b.d end)
        if #candidates==0 then busy=false;nextTry=os.clock()+1.5;say("Waiting for available selected nodes · check tools and proficiency.");return end
        say("Finding a walkable resource route…")
        task.spawn(function()
            local winner,winnerPath,winnerPoints,winnerDistance
            for i=1,math.min(3,#candidates) do
                if not autoResourceActive or epoch~=token then break end
                local item=candidates[i];local n=item.node
                if n.Parent then
                    local pos=n:GetPivot().Position
                    local reach=n:GetAttribute("Reach") or 2
                    local vec=horizontal(origin-pos);local toward=vec.Magnitude>.1 and vec.Unit or Vector3.new(1,0,0)
                    local dest=pos+toward*math.max(.3,reach*.65)
                    local pp=PFS:CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=5,Costs={Water=math.huge}})
                    local ok=pcall(function() pp:ComputeAsync(origin,dest) end)
                    local wp=ok and pp.Status==Enum.PathStatus.Success and pp:GetWaypoints() or nil
                    if wp and #wp>0 then
                        local length=0;local prev=origin
                        for _,w in ipairs(wp) do length=length+(w.Position-prev).Magnitude;prev=w.Position end
                        if not winnerDistance or length<winnerDistance then
                            if winnerPath then winnerPath:Destroy() end
                            winner,winnerPath,winnerPoints,winnerDistance=item,pp,wp,length
                        else pp:Destroy() end
                    else pp:Destroy();retry[n]=os.clock()+8 end
                end
            end
            if not autoResourceActive or epoch~=token then if winnerPath then winnerPath:Destroy() end;return end
            busy=false
            if not winner then nextTry=os.clock()+1;say("No clear route yet. Trying again…");return end
            node,path,points,index=winner.node,winnerPath,winnerPoints,math.min(2,#winnerPoints)
            lastProgress=os.clock();best=math.huge
            blocked=path.Blocked:Connect(function(i) if i>=index then abandon(5) end end)
            say("Traveling to "..winner.kind.name)
        end)
    end
    connect(autoResourceBtn.Activated,function()
        if autoResourceActive then resourceStop();return end
        if movementState.active and movementState.stop then movementState.stop("Auto gather selected.") end
        discoverCallbacks()
        if not resources or not lifeState or not (directGather or sendKey) then say("Gather controller unavailable.");return end
        if travelStop then travelStop("Resource travel selected.") end
        autoResourceActive=true;autoGather=true;refresh();paintResource();nextTry=0
        openDropdown(true)
    end)
    connect(UIS.InputBegan,function(input,processed)
        if not processed and autoResourceActive and not UIS:GetFocusedTextBox() and manualKeys[input.KeyCode] then resourceStop("Manual movement — auto gather stopped.") end
    end)
    connect(player.CharacterAdded,function() if autoResourceActive then resourceStop("Respawned — auto gather stopped.") end end)
    connect(Run.Heartbeat,function()
        if not autoResourceActive or unloaded then return end
        if wallUntil>0 and os.clock()>=wallUntil then restoreWall() end
        if not autoGather then autoGather=true;refresh() end
        if not focus or UIS:GetFocusedTextBox() then releaseMovement();return end
        local h,r=parts()
        if not r or player:GetAttribute("BossFight")~=nil or player:GetAttribute("Riding")~=nil then resourceStop("Character unavailable.");return end
        if wallUntil>0 and h.FloorMaterial==Enum.Material.Air then restoreWall() end
        if lifeState.fishing then releaseMovement();say("Waiting for fishing to finish.");return end
        if lifeState.gathering then
            releaseMovement();wasGathering=true;say("Gathering · Auto Skill Check active");return
        elseif wasGathering then
            wasGathering=false;abandon(4);return
        end
        if requestedAt then
            if os.clock()-requestedAt>2 then abandon(10) end
            return
        end
        if node then
            local id,k=kindOf(node)
            if not id or not selected[id] or not eligible(node,k) then abandon(2);return end
            if inReach(node,r) and nativeTarget(r)==node then
                releaseMovement();arriveAt=arriveAt or os.clock()
                -- Let the native nearby-node prompt update before invoking it.
                if os.clock()-arriveAt>.2 and lifeState.nodeInReach then
                    local ok=directGather and pcall(directGather) or (lifeState.Key and tap(lifeState.Key))
                    if ok then requestedAt=os.clock() else abandon(5) end
                elseif os.clock()-arriveAt>2 then abandon(5) end
                return
            end
            arriveAt=nil
            if points then
                local w=points[index]
                if w then
                    local d=horizontal(w.Position-r.Position).Magnitude
                    if d<2.5 and math.abs(w.Position.Y-r.Position.Y)<7 and index<#points then index=index+1;best=math.huge;lastProgress=os.clock();w=points[index];d=horizontal(w.Position-r.Position).Magnitude end
                    if d<best-.3 then best=d;lastProgress=os.clock() end
                    if os.clock()-lastProgress>1.2 and wallUntil==0 and recoverWall(h,r,w,os.clock()) then
                        lastProgress=os.clock();say("Recovering from a wall · collision restores automatically")
                    elseif os.clock()-lastProgress>4 then abandon(8);return end
                    if w.Action==Enum.PathWaypointAction.Jump and d<8 and h.FloorMaterial~=Enum.Material.Air then h.Jump=true end
                    if index==#points and d<1.2 then abandon(6);return end
                else abandon(6) end
            end
        elseif os.clock()>=nextTry then
            local any=false;for _,v in pairs(selected) do if v then any=true;break end end
            if any then plan(r) else say("Select resources to begin.") end
        end
    end)
    connect(Run.RenderStepped,function()
        if not autoResourceActive or unloaded or not focus or UIS:GetFocusedTextBox() or lifeState.gathering or lifeState.fishing or requestedAt then return end
        local h,r=parts();local w=points and points[index]
        if not h or not w or not node or arriveAt then return end
        local dir=horizontal(w.Position-r.Position)
        if dir.Magnitude>.4 then movementOwner=h;h:Move(dir.Unit,false);gatherSprint(os.clock()) end
    end)
end)()

-- Nearby bag prompts and local graphics share only profile/cleanup wiring.
;(function()
    local loot=switch(life,"Auto Loot Bags",4,588,476,"Open nearby death bags and use Loot All",56)
    local boost=switch(pages.Visuals,"FPS Booster",6,1518,474,"Reduce scenery detail, shadows, water and screen effects",56)
    local enabled,low=false,false
    local cs=game:GetService("CollectionService")
    local active,nextScan=nil,0
    local tried=setmetatable({},{__mode="k"})
    local function release()
        local a=active;active=nil
        if a then pcall(function() a.prompt:InputHoldEnd() end) end
    end
    local function setLoot(on)
        enabled=on==true
        if not enabled then release();table.clear(tried) end
        if not unloaded then paintSwitch(loot,enabled) end
    end
    local function near(bag,root)
        return root and bag:IsDescendantOf(workspace) and (bag:GetPivot().Position-root.Position).Magnitude<=12
    end
    local function distance(p,bag,root)
        if not p.Enabled or not p:IsDescendantOf(bag) then return end
        local parent=p.Parent
        local point=parent:IsA("Attachment") and parent.WorldPosition or parent:IsA("BasePart") and parent.Position or bag:GetPivot().Position
        local d=(point-root.Position).Magnitude
        if d<=p.MaxActivationDistance then return d end
    end
    local event
    local function opened(kind,data)
        local a=active
        if not a or not enabled then return end
        if kind=="Gone" and data==a.id then release();return end
        if kind~="Open" or type(data)~="table" then return end
        release()
        if data.id~=a.id or a.bag:GetAttribute("BagId")~=a.id or not near(a.bag,getRoot()) or os.clock()>a.deadline then return end
        local request=remotes:FindFirstChild("DeathBagRequest")
        if not request then return end
        tried[a.bag]=math.huge
        request:FireServer("TakeAll",data.id)
    end
    connect(Run.Heartbeat,function()
        if not enabled then return end
        local now=os.clock()
        if now<nextScan then return end
        nextScan=now+.10
        local root=getRoot()
        if active then
            if now>=active.deadline or not near(active.bag,root) or UIS:GetFocusedTextBox() then release() end
            return
        end
        if not root or UIS:GetFocusedTextBox() then return end
        local window=pg:FindFirstChild("DeathBagWindow")
        local holder=window and window:FindFirstChild("Holder")
        if holder and holder.Visible then return end
        if not event or not event.Parent then
            event=remotes:FindFirstChild("DeathBagEvent")
            if not event then return end
            connect(event.OnClientEvent,opened)
        end
        if not remotes:FindFirstChild("DeathBagRequest") then return end
        local best,closest
        for _,bag in ipairs(cs:GetTagged("DeathBag")) do
            if bag:IsA("Model") and near(bag,root) then
                local id=bag:GetAttribute("BagId")
                if id~=nil and now>=(tried[bag] or 0) then
                    local p=bag:FindFirstChildWhichIsA("ProximityPrompt",true)
                    local d=p and distance(p,bag,root)
                    if d and (not closest or d<closest) then
                        best={bag=bag,id=id,prompt=p,deadline=now+p.HoldDuration+1.5}
                        closest=d
                    end
                end
            else tried[bag]=nil end
        end
        if not best then return end
        active=best;tried[best.bag]=best.deadline+1
        if not pcall(function() best.prompt:InputHoldBegin() end) then release() end
    end)
    connect(player.CharacterRemoving,release)
    connect(loot.Activated,function() setLoot(not enabled) end)

    local light=game:GetService("Lighting")
    local saved=setmetatable({},{__mode="k"})
    local wires,work={},{}
    local function change(obj,key,value)
        local old=obj[key]
        if old==value then return end
        local state=saved[obj]
        if not state then state={};saved[obj]=state end
        if not state[key] then state[key]={old,value} end
        obj[key]=value
    end
    local function simplify(obj)
        if obj:IsA("BloomEffect") or obj:IsA("SunRaysEffect") or obj:IsA("DepthOfFieldEffect") or obj:IsA("Clouds") then
            change(obj,"Enabled",false)
        elseif obj:IsA("Light") then change(obj,"Shadows",false)
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Smoke") or obj:IsA("Sparkles") then change(obj,"Enabled",false)
        elseif obj:IsA("Texture") then change(obj,"Transparency",1)
        elseif obj:IsA("BasePart") and obj.Anchored and obj.Transparency<1 and obj.Material~=Enum.Material.Neon and obj.Material~=Enum.Material.Glass then
            change(obj,"Material",Enum.Material.SmoothPlastic)
            change(obj,"Reflectance",0)
        end
    end
    local function watch(signal,fn)
        wires[#wires+1]=signal:Connect(fn)
    end
    local function post(obj)
        if obj:IsA("PostEffect") or obj:IsA("Clouds") then pcall(simplify,obj) end
    end
    local function screen(parent)
        if not parent then return end
        for _,obj in ipairs(parent:GetChildren()) do post(obj) end
        watch(parent.ChildAdded,post)
    end
    -- Only traverse scenery containers. Leave characters, NPCs, combat FX,
    -- prompts, UI and attack previews outside the graphics pass.
    local scenery={Areas=true,MapKit=true,WorldPolishFX=true,XmasParts=true,Scenery=true,Decor=true,Foliage=true}
    local function enqueue(obj)
        if low then work[#work+1]=obj end
    end
    local function scene(obj)
        if scenery[obj.Name] then enqueue(obj) end
    end
    local function setBoost(on)
        on=on==true;if not unloaded then paintSwitch(boost,on) end
        if on==low then return end
        low=on
        if not low then
            for _,c in ipairs(wires) do c:Disconnect() end
            table.clear(wires);table.clear(work)
            for obj,state in pairs(saved) do
                for key,pair in pairs(state) do
                    pcall(function() if obj[key]==pair[2] then obj[key]=pair[1] end end)
                end
            end
            table.clear(saved)
            return
        end
        pcall(change,light,"GlobalShadows",false)
        local terrain=workspace.Terrain
        pcall(change,terrain,"WaterWaveSize",0)
        pcall(change,terrain,"WaterReflectance",0)
        screen(light);screen(terrain);screen(workspace.CurrentCamera)
        watch(workspace:GetPropertyChangedSignal("CurrentCamera"),function() screen(workspace.CurrentCamera) end)
        watch(workspace.ChildAdded,scene)
        for _,obj in ipairs(workspace:GetChildren()) do scene(obj) end
        watch(Run.Heartbeat,function()
            if #work==0 then return end
            local untilTime=os.clock()+.0015
            for i=1,180 do
                local obj=table.remove(work)
                if not obj then break end
                if obj:IsDescendantOf(workspace) then
                    pcall(simplify,obj)
                    if obj.Parent==workspace then
                        watch(obj.DescendantAdded,function(child) if low then pcall(simplify,child) end end)
                    end
                    for _,child in ipairs(obj:GetChildren()) do enqueue(child) end
                end
                if os.clock()>=untilTime then break end
            end
        end)
    end
    connect(boost.Activated,function() setBoost(not low) end)
    function sprintState.utilitiesSnapshot() return {autoLoot=enabled,fpsBoost=low} end
    function sprintState.utilitiesLoad(p)
        p=type(p)=="table" and p or {}
        setLoot(p.autoLoot);setBoost(p.fpsBoost)
    end
    sprintState.utilitiesLoad()
end)()

startup.stage="Initializing visuals"
-- Visual overlays, independent settings and explicit cleanup.
;(function()
    local page=pages.Visuals
    local cs=game:GetService("CollectionService")
    local resourceData=loadModule(shared,"LifeSkillData")
    local npcData=loadModule(shared,"NPCData")
    local fighterData=loadModule(shared,"FighterData")
    local villagerState=ps:FindFirstChild("VillagerState") and loadModule(ps,"VillagerState")
    local playerNames=loadModule(shared,"PlayerNames")
    local settings,rows,entries={},{},{}
    local tweenService=game:GetService("TweenService")
    local categories={"Player","NPC","Mob","Ore","Tree","Plant","Present","Trap Room","Loot Bag"}
    local palette={Color3.fromRGB(230,88,88),Color3.fromRGB(236,208,84),Color3.fromRGB(91,209,126),Color3.fromRGB(239,154,76),Color3.fromRGB(179,126,229),Color3.fromRGB(181,134,91),Color3.fromRGB(255,120,190),Color3.fromRGB(235,235,235)}
    local colorNames={"Red","Yellow","Green","Orange","Purple","Brown","Pink","White"}
    local allyColor=palette[3]
    local defaults={1,8,4,2,3,5,2,1,7}
    label(page,"Visuals",6,4,474,32,19,true)
    heading(page,"ENTITY OVERLAYS",6,44,474)
    local open=nil
    local rangeMin,rangeMax,rangeStep=25,5000,25
    local rangeDefault=1200
    local nextFarUpdate=0
    local function inRange(category,position,origin)
        if typeof(position)~="Vector3" then return nil end
        local distance=(position-origin).Magnitude
        if settings[category].maxDistance==rangeMax or distance<=settings[category].maxDistance then return distance end
    end
    local function normalizeRange(value)
        return math.clamp(math.floor(value/rangeStep+.5)*rangeStep,rangeMin,rangeMax)
    end
    local pop=new("Frame",page,{Position=UDim2.fromOffset(6,8),Size=UDim2.fromOffset(474,160),BackgroundColor3=COLORS.surface,BorderSizePixel=0,Visible=false,ZIndex=30,Active=true})
    round(pop,12);stroke(pop,COLORS.accentStroke)
    local popTitle=label(pop,"ESP settings",12,6,410,24,11,true)
    local close=smallButton(pop,"×",434,6,28,26)
    local studs=switch(pop,"Show studs",12,38,216)
    local outline=switch(pop,"Show outline",240,38,222)
    local swatches={}
    for i,name in ipairs(colorNames) do
        local b=smallButton(pop,name,12+((i-1)%4)*114,84+math.floor((i-1)/4)*34,108,28)
        b.BackgroundColor3=palette[i];b.TextColor3=COLORS.black
        swatches[i]={button=b,border=b:FindFirstChildOfClass("UIStroke")}
    end
    local minus=smallButton(pop,"−",12,158,32,28)
    local size=label(pop,"Text size: 14",51,158,138,28,12,true)
    local plus=smallButton(pop,"+",196,158,32,28)
    local hp=switch(pop,"Show health",240,154,222)
    local percent=switch(pop,"Show health %",240,196,222)
    local rangeLabel=label(pop,"Show distance: 1200 studs",12,35,450,24,12,true)
    local rangeTrack=new("TextButton",pop,{Position=UDim2.fromOffset(18,64),Size=UDim2.fromOffset(438,22),BackgroundColor3=COLORS.soft,BorderSizePixel=0,Text="",AutoButtonColor=false,Active=true})
    round(rangeTrack,6)
    local rangeFill=new("Frame",rangeTrack,{Name="RangeFill",Size=UDim2.fromScale(1,1),BackgroundColor3=COLORS.accentStroke,BorderSizePixel=0,Active=false})
    round(rangeFill,6)
    local rangeKnob=new("Frame",rangeTrack,{Name="RangeKnob",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(1,.5),Size=UDim2.fromOffset(16,20),BackgroundColor3=COLORS.white,BorderSizePixel=0,Active=false})
    round(rangeKnob,7)
    -- Master range sits above the category switches.
    local directRange={}
    directRange.label=label(page,"Show distance: 1200 studs",12,74,450,24,12,true)
    directRange.track=rangeTrack:Clone()
    directRange.track.Position=UDim2.fromOffset(18,102)
    directRange.track.Parent=page
    directRange.fill=directRange.track:FindFirstChild("RangeFill")
    directRange.knob=directRange.track:FindFirstChild("RangeKnob")
    local dragInput,dragTrack,dragCategory=nil,nil,nil
    local scrollBeforeDrag=true
    local function endRangeDrag()
        if dragInput then dragInput=nil;dragTrack=nil;dragCategory=nil;page.ScrollingEnabled=scrollBeforeDrag end
    end
    -- Independent resource filters use native IDs and display names.
    local function makeResourceFilter(category,skill,headingText,emptyText)
    local filter={known={},overrides={},default=true,rows={},nextScan=0,placeId=game.PlaceId}
    local floorByPlace={[126607615038559]=1,[79696697291467]=2,[95274786237968]=3}
    local function seedCurrentFloor()
        -- Floor 1 labyrinth crystal nodes are documented; do not advertise them on other floors.
        if category=="Ore" and floorByPlace[filter.placeId]==1 then
            filter.known["@lesser-crystal-vein"]="Lesser Crystal Vein"
        end
    end
    local function resetFloor()
        if filter.placeId==game.PlaceId then return false end
        filter.placeId=game.PlaceId
        table.clear(filter.known)
        seedCurrentFloor()
        return true
    end
    filter.panel=new("Frame",pop,{Position=UDim2.fromOffset(12,254),Size=UDim2.fromOffset(450,190),BackgroundTransparency=1,Visible=false})
    filter.title=label(filter.panel,headingText,0,0,210,26,12,true)
    filter.all=smallButton(filter.panel,"Select all",234,0,104,26)
    filter.none=smallButton(filter.panel,"Clear all",344,0,106,26)
    filter.list=new("ScrollingFrame",filter.panel,{Position=UDim2.fromOffset(0,32),Size=UDim2.fromOffset(450,150),CanvasSize=UDim2.fromOffset(0,150),BackgroundColor3=COLORS.row,BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=COLORS.white,ScrollingDirection=Enum.ScrollingDirection.Y})
    round(filter.list,8);stroke(filter.list,COLORS.rowStroke)
    -- Stable display-name alias: do not guess an internal node ID.
    local crystalKey="@lesser-crystal-vein"
    function filter.key(id,data)
        if category=="Ore" and data then
            local function matches(value)
                local name=string.lower(tostring(value or "")):gsub("[^%w]","")
                return name=="lessercrystalvein" or name=="lessercrystalveins"
            end
            if matches(data.name) or matches(id) then
                if filter.overrides[crystalKey]==nil and filter.overrides[id]~=nil then
                    filter.overrides[crystalKey]=filter.overrides[id]
                    filter.overrides[id]=nil
                end
                return crystalKey
            end
        end
        return id
    end
    seedCurrentFloor()
    function filter.enabled(id,data)
        id=filter.key(id,data)
        local selected=filter.overrides[id]
        if selected~=nil then return selected end
        return filter.default
    end
    function filter.discover()
        local changed=resetFloor()
        if category=="Mob" then
            local function register(id,name,group)
                if type(id)~="string" or id=="" or filter.known[id] then return end
                filter.known[id]=name or id
                filter.groups[id]=group
                changed=true
            end
            for id,d in pairs(data) do
                if type(d)=="table" and type(d.name)=="string" and (d.attacks or d.maxHealth) then
                    register(id,d.name,d.miniboss and "Minibosses" or d.boss and "Bosses" or "Mobs")
                end
            end
            for _,h in ipairs(mobState.handles()) do
                register(h:GetAttribute("MobId"),h:GetAttribute("DisplayName"),h:GetAttribute("Miniboss") and "Minibosses" or h:GetAttribute("Boss") and "Bosses" or "Mobs")
            end
            local function fighter(n)
                local kind=n:GetAttribute("Fighter")
                if kind==nil or mobState.handleOf(n) then return end
                local d=fighterData and fighterData.Kinds and fighterData.Kinds[kind]
                register("fighter:"..tostring(kind),(d and d.name) or tostring(kind),"Fighters")
            end
            for _,n in ipairs(cs:GetTagged("NPC")) do fighter(n) end
            local folder=workspace:FindFirstChild("Fighters")
            if folder then for _,n in ipairs(folder:GetChildren()) do fighter(n) end end
            return changed
        end
        if not resourceData then return changed end
        -- Only nodes in the active floor's Workspace count; ignore stored templates.
        for _,node in ipairs(cs:GetTagged("GatherNode")) do
            local id=node:GetAttribute("Node")
            if type(id)=="string" and node:IsDescendantOf(workspace) then
                local data=resourceData.node(id)
                if data then
                    local key=filter.key(id,data)
                    if (data.skill==skill or (category=="Ore" and key==crystalKey)) and not filter.known[key] then
                        filter.known[key]=tostring(data.name or id);changed=true
                    end
                end
            end
        end
        return changed
    end
    function filter.paint()
        local total,enabled=0,0
        for id,name in pairs(filter.known) do
            total=total+1
            local on=filter.enabled(id)
            if on then enabled=enabled+1 end
            local b=filter.rows[id]
            if b then
                b.Text=(on and "✓  " or "□  ")..name
                b.TextColor3=on and COLORS.white or COLORS.dim
                b.BackgroundColor3=on and COLORS.active or COLORS.surface
            end
        end
        local floor=(category=="Ore" or category=="Tree") and floorByPlace[filter.placeId]
        filter.title.Text=headingText..(floor and (" F"..floor) or "").."  "..enabled.."/"..total
    end
    function filter.rebuild()
        local scroll=filter.list.CanvasPosition
        for _,child in ipairs(filter.list:GetChildren()) do
            if child:IsA("GuiObject") then child:Destroy() end
        end
        table.clear(filter.rows)
        local ids={}
        local query=filter.search and filter.search.Text:lower() or ""
        for id,name in pairs(filter.known) do
            if (not filter.group or filter.groups[id]==filter.group) and
                (query=="" or name:lower():find(query,1,true) or id:lower():find(query,1,true)) then
                ids[#ids+1]=id
            end
        end
        table.sort(ids,function(a,b)
            if filter.known[a]==filter.known[b] then return a<b end
            return filter.known[a]<filter.known[b]
        end)
        for i,id in ipairs(ids) do
            local b=smallButton(filter.list,"",6,6+(i-1)*34,432,30)
            b.TextXAlignment=Enum.TextXAlignment.Left
            b.TextTruncate=Enum.TextTruncate.AtEnd
            new("UIPadding",b,{PaddingLeft=UDim.new(0,10)})
            b.ZIndex=32;filter.rows[id]=b
            -- Row connections are disposed with the row itself.
            b.Activated:Connect(function()
                if unloaded or open~=category or not pop.Visible then return end
                local value=not filter.enabled(id)
                if value==filter.default then filter.overrides[id]=nil else filter.overrides[id]=value end
                filter.paint()
            end)
            for _,child in ipairs(b:GetDescendants()) do if child:IsA("GuiObject") then child.ZIndex=33 end end
        end
        if #ids==0 then
            local empty=label(filter.list,emptyText,10,8,420,44,11,false,COLORS.dim)
            empty.ZIndex=32
        end
        local height=filter.height or 150
        filter.list.CanvasSize=UDim2.fromOffset(0,math.max(height,#ids*34+12))
        filter.list.CanvasPosition=Vector2.new(0,math.min(scroll.Y,math.max(0,#ids*34+12-height)))
        filter.paint()
    end
    connect(filter.all.Activated,function() filter.default=true;table.clear(filter.overrides);filter.paint() end)
    connect(filter.none.Activated,function() filter.default=false;table.clear(filter.overrides);filter.paint() end)
    connect(Run.Heartbeat,function()
        local editing=pop.Visible and open==category
        if not editing and category~="Ore" and category~="Tree" then return end
        local now=os.clock()
        if now<filter.nextScan then return end
        filter.nextScan=now+1
        if filter.discover() and editing then filter.rebuild() end
    end)
    return filter
    end
    local ore=makeResourceFilter("Ore","Mining","ORE TYPES","No ore types discovered yet. Explore the floor.")
    local ingredients=makeResourceFilter("Plant","Alchemy","INGREDIENTS","No ingredients discovered yet. Explore the floor.")
    local trees=makeResourceFilter("Tree","Lumbering","TREE TYPES","No tree types discovered yet. Explore the floor.")
    local mobs=makeResourceFilter("Mob",nil,"MOB TYPES","No matches. Try another category or name.")
    mobs.groups={}
    mobs.panel.Position=UDim2.fromOffset(12,302)
    mobs.panel.Size=UDim2.fromOffset(450,194)
    mobs.height=120
    mobs.list.Position=UDim2.fromOffset(0,70)
    mobs.list.Size=UDim2.fromOffset(450,mobs.height)
    mobs.search=new("TextBox",mobs.panel,{Position=UDim2.fromOffset(0,34),Size=UDim2.fromOffset(296,30),BackgroundColor3=COLORS.row,BorderSizePixel=0,Text="",PlaceholderText="Search mobs...",PlaceholderColor3=COLORS.dim,TextColor3=COLORS.text,Font=Enum.Font.Gotham,TextSize=12,ClearTextOnFocus=false})
    round(mobs.search,7)
    mobs.groupButton=smallButton(mobs.panel,"All types  ›",304,34,146,30)
    mobs.categories={"All types","Bosses","Minibosses","Mobs","Fighters"}
    mobs.index=1
    function mobs.refresh()
        mobs.list.CanvasPosition=Vector2.new(0,0)
        mobs.rebuild()
    end
    connect(mobs.search:GetPropertyChangedSignal("Text"),mobs.refresh)
    connect(mobs.groupButton.Activated,function()
        mobs.index=mobs.index%#mobs.categories+1
        mobs.group=mobs.index>1 and mobs.categories[mobs.index] or nil
        mobs.groupButton.Text=mobs.categories[mobs.index].."  ›"
        mobs.refresh()
    end)
    function mobs.accepts(key)
        local h=mobState.handleOf(key) or key
        local id=h:GetAttribute("MobId")
        if not id then
            local kind=key:GetAttribute("Fighter")
            if kind~=nil then id="fighter:"..tostring(kind) end
        end
        return mobs.enabled(id)
    end
    local resourceFilters={Ore=ore,Plant=ingredients,Tree=trees,Mob=mobs}
    for _,child in ipairs(pop:GetDescendants()) do if child:IsA("GuiObject") then child.ZIndex=31 end end
    local function paintRange()
        local function paintOne(st,caption,fill,knob)
            if not st then return end
            local fraction=(st.maxDistance-rangeMin)/(rangeMax-rangeMin)
            caption.Text=open.." render distance: "..(st.maxDistance==rangeMax and "Map-wide" or st.maxDistance.." studs")
            fill.Size=UDim2.fromScale(fraction,1)
            knob.Position=UDim2.fromScale(fraction,.5)
        end
        local value=settings.Player.maxDistance
        local mixed=false
        for _,name in ipairs(categories) do
            if settings[name].maxDistance~=value then mixed=true;break end
        end
        directRange.label.Text=mixed and "All ESP · Custom ranges (drag to set all)" or ("All ESP · Render distance: "..(value==rangeMax and "Map-wide" or value.." studs"))
        directRange.knob.Visible=not mixed
        local fraction=mixed and 0 or (value-rangeMin)/(rangeMax-rangeMin)
        directRange.fill.Size=UDim2.fromScale(fraction,1)
        directRange.knob.Position=UDim2.fromScale(fraction,.5)
        paintOne(open and settings[open],rangeLabel,rangeFill,rangeKnob)
    end
    local function paint()
        paintRange()
        local st=open and settings[open];if not st then return end
        popTitle.Text=open:upper().." ESP / SETTINGS";paintSwitch(studs,st.studs);paintSwitch(outline,st.outline)
        outline.Visible=open~="Trap Room"
        for i,swatch in ipairs(swatches) do
            local chosen=st.palette==i
            swatch.button.Visible=true
            swatch.button.Text=colorNames[i]..(chosen and " ✓" or "")
            swatch.border.Color=chosen and COLORS.text or COLORS.stroke
            swatch.border.Thickness=chosen and 2 or 1
        end
        local healthOptions=open=="Mob" or open=="Player" or open=="NPC"
        hp.Visible=healthOptions;paintSwitch(hp,st.hp==true)
        percent.Visible=healthOptions;paintSwitch(percent,st.percent==true)
        rangeLabel.Visible=true;rangeTrack.Visible=true
        local offset=60
        studs.Position=UDim2.fromOffset(12,38+offset)
        outline.Position=UDim2.fromOffset(240,38+offset)
        for i,swatch in ipairs(swatches) do
            swatch.button.Position=UDim2.fromOffset(12+((i-1)%4)*114,84+math.floor((i-1)/4)*34+offset)
        end
        minus.Position=UDim2.fromOffset(12,158+offset)
        size.Position=UDim2.fromOffset(51,158+offset)
        plus.Position=UDim2.fromOffset(196,158+offset)
        hp.Position=UDim2.fromOffset(240,154+offset)
        percent.Position=UDim2.fromOffset(240,196+offset)
        for category,filter in pairs(resourceFilters) do
            filter.panel.Visible=open==category
            if open==category then filter.paint() end
        end
        pop.Size=UDim2.fromOffset(474,open=="Mob" and 506 or resourceFilters[open] and 454 or (healthOptions and 308 or 260))
        size.Text="Text size: "..st.size
    end
    local alliesOnlyBtn=switch(page,"Allies Only",6,194,474,"Only show friends, party and guild members",46)
    paintSwitch(alliesOnlyBtn,false)
    for i,name in ipairs(categories) do
        local y=140+(i-1)*54+(i>1 and 54 or 0)
        local st={on=false,studs=true,outline=name=="Player" or name=="Mob" or name=="Loot Bag",color=palette[defaults[i]],palette=defaults[i],size=14,hp=name=="Mob",percent=false,maxDistance=(name=="Present" or name=="Trap Room" or name=="Loot Bag") and rangeMax or rangeDefault,alliesOnly=false};settings[name]=st
        local sub=name=="Player" and "Character name, username and level" or name=="Mob" and "Edit to choose mobs and bosses" or name=="Present" and "Floor 35 · Christmas sleigh drops" or name=="Trap Room" and "Floor 3 · Heartwood Labyrinth chests" or name=="Loot Bag" and "Bags dropped when players die" or nil
        local b=switch(page,name.." ESP",6,y,422,sub,46)
        local dots=smallButton(page,"Edit",432,y+6,48,34);rows[name]=b
        paintSwitch(b,false)
        connect(b.Activated,function() st.on=not st.on;paintSwitch(b,st.on) end)
        connect(dots.Activated,function()
            endRangeDrag()
            if open==name then open=nil;pop.Visible=false;return end
            open=name
            local filter=resourceFilters[name]
            if filter then filter.discover();filter.rebuild() end
            paint()
            local top=page.CanvasPosition.Y+8
            -- Use logical canvas units when UIScale is below 1.
            local bottom=page.CanvasPosition.Y+page.AbsoluteWindowSize.Y/math.max(uiScale.Scale,.01)-8
            local ph=pop.Size.Y.Offset
            local py=top
            py=math.clamp(py,top,math.max(top,bottom-ph))
            pop.Position=UDim2.fromOffset(6,py);pop.Visible=true
        end)
    end
    connect(alliesOnlyBtn.Activated,function()
        local st=settings.Player
        st.alliesOnly=not st.alliesOnly
        paintSwitch(alliesOnlyBtn,st.alliesOnly)
    end)
    connect(close.Activated,function() endRangeDrag();open=nil;pop.Visible=false end)
    connect(page:GetPropertyChangedSignal("Visible"),function() if not page.Visible then endRangeDrag();open=nil;pop.Visible=false end end)
    paintRange()
    local function dragRange(x)
        if not dragTrack or not dragCategory or (dragCategory~="All" and not settings[dragCategory]) or dragTrack.AbsoluteSize.X<=0 then return end
        local f=math.clamp((x-dragTrack.AbsolutePosition.X)/dragTrack.AbsoluteSize.X,0,1)
        local value=f>=.995 and rangeMax or normalizeRange(rangeMin+f*(rangeMax-rangeMin))
        for _,name in ipairs(categories) do
            if dragCategory=="All" or dragCategory==name then settings[name].maxDistance=value end
        end
        nextFarUpdate=0
        paintRange()
    end
    local function bindRange(track)
        connect(track.InputBegan,function(input)
            if dragInput or (track==rangeTrack and (not open or not pop.Visible)) or (track==directRange.track and pop.Visible) then return end
            local category=track==rangeTrack and open or "All"
            if category~="All" and not settings[category] then return end
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                dragInput=input;dragTrack=track;dragCategory=category;scrollBeforeDrag=page.ScrollingEnabled;page.ScrollingEnabled=false
                dragRange(input.Position.X)
            end
        end)
    end
    bindRange(rangeTrack);bindRange(directRange.track)
    connect(UIS.InputChanged,function(input)
        if not dragInput then return end
        if input==dragInput or (dragInput.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement) then dragRange(input.Position.X) end
    end)
    connect(UIS.InputEnded,function(input)
        if input==dragInput or (dragInput and dragInput.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseButton1) then endRangeDrag() end
    end)
    connect(UIS.WindowFocusReleased,endRangeDrag)
    connect(panel:GetPropertyChangedSignal("Visible"),function() if not panel.Visible then endRangeDrag() end end)
    connect(studs.Activated,function() if open then settings[open].studs=not settings[open].studs;paint() end end)
    connect(outline.Activated,function() if open then settings[open].outline=not settings[open].outline;paint() end end)
    for i,swatch in ipairs(swatches) do
        connect(swatch.button.Activated,function()
            if not open then return end
            local st=settings[open];st.palette=i;st.color=palette[i];paint()
        end)
    end
    connect(hp.Activated,function() if open=="Mob" or open=="Player" then settings[open].hp=not settings[open].hp;paint() end end)
    connect(percent.Activated,function() if open=="Mob" or open=="Player" then settings[open].percent=not settings[open].percent;paint() end end)
    connect(minus.Activated,function() if open then settings[open].size=math.max(9,settings[open].size-1);paint() end end)
    connect(plus.Activated,function() if open then settings[open].size=math.min(32,settings[open].size+1);paint() end end)
    -- Use the game's visible leaderboard rows; resolve a fresh identity on every
    -- click because the leaderboard reuses its rows while scrolling.
    heading(page,"CAMERA",6,690,474)
    page.CanvasSize=UDim2.fromOffset(0,1590)
    -- Public Link Start community roles for players in this server.
    local staff={enabled=false,sound=false,seconds=10}
    ;(function()
        local groups=game:GetService("GroupService")
        local groupId=708463589
        heading(page,"STAFF ALERTS",6,1316,474)
        local detect=switch(page,"Mod Detector",6,1350,231,"Link Start group roles",54)
        local audio=switch(page,"Alert Sound",245,1350,235,"Kitty meow",54)
        label(page,"Notification duration",10,1413,320,21,12,true,COLORS.dim)
        local duration=label(page,"",335,1413,135,21,12,true,COLORS.white,Enum.TextXAlignment.Right)
        local rail=new("TextButton",page,{Position=UDim2.fromOffset(6,1437),Size=UDim2.fromOffset(470,32),Text="",BackgroundTransparency=1,AutoButtonColor=false})
        local base=line(rail,8,13,454,6);round(base,3)
        local fill=line(base,0,0,1,6);round(fill,3);fill.BackgroundColor3=COLORS.accentStroke
        local knob=line(base,0,0,14,14);round(knob,7);knob.AnchorPoint=Vector2.new(.5,.5);knob.BackgroundColor3=COLORS.white
        local note=label(page,"",10,1471,460,24,12,false,COLORS.dim)
        local sound=new("Sound",gui,{Name="RinStaffAlert",SoundId="rbxassetid://96600830616146",Volume=.65,Looped=false})
        local banner=new("TextLabel",gui,{Name="StaffAlert",Visible=false,AnchorPoint=Vector2.new(.5,0),
            Position=UDim2.new(.5,0,0,12),Size=UDim2.fromOffset(380,58),BackgroundColor3=COLORS.panel,
            BackgroundTransparency=.04,BorderSizePixel=0,Font=Enum.Font.GothamMedium,TextSize=14,
            TextColor3=Color3.fromRGB(255,204,220),TextWrapped=true,ZIndex=30})
        round(banner,12);stroke(banner,Color3.fromRGB(255,139,180))
        local tracked,alerts={},{}
        local function draw()
            local latest=alerts[#alerts]
            banner.Visible=latest~=nil
            if latest then
                local extra=#alerts>1 and ("   +"..(#alerts-1).." more") or ""
                banner.Text="LINK START   ·   "..latest.action..extra.."\n@"..latest.name.."   ·   "..latest.role
            end
            local pending,failed,found=0,0,0
            for _,item in pairs(tracked) do
                if not item.done then pending=pending+1
                elseif item.failed then failed=failed+1
                elseif item.role then found=found+1 end
            end
            note.Text=staff.enabled and string.format("%d staff present   ·   %d checking   ·   %d unavailable",found,pending,failed) or "Checks current players and new joins when enabled."
        end
        local titles={mod=true,moderator=true,admin=true,administrator=true,owner=true,developer=true,dev=true,coowner=true}
        local function matches(name)
            if type(name)~="string" then return false end
            local words=name:gsub("(%l)(%u)","%1 %2"):lower()
            for word in words:gmatch("%a+") do if titles[word] then return true end end
            return false
        end
        local function lookup(p)
            local ok,result=pcall(function() return groups:GetRolesInGroupAsync(p.UserId,groupId) end)
            if ok and type(result)=="table" and (result.IsMember==false or type(result.Roles)=="table") then
                local best,rank=nil,-1
                for _,role in ipairs(result.Roles or {}) do
                    local n=tonumber(role.Rank) or 0
                    if (n==255 or matches(role.Name)) and n>rank then best=role.Name or "Owner";rank=n end
                end
                return true,best
            end
            local success,name=pcall(function() return p:GetRoleInGroup(groupId) end)
            return success,success and matches(name) and name or nil
        end
        local function check(p,joined,delay)
            if not staff.enabled or p==player or tracked[p] then return end
            local item={name=p.Name,action=joined and "STAFF JOINED" or "STAFF PRESENT"}
            tracked[p]=item
            local function valid() return not unloaded and staff.enabled and tracked[p]==item and p.Parent==Players end
            task.delay(delay,function()
                if not valid() then return end
                local ok,role=lookup(p)
                if not ok and valid() then
                    task.wait(2)
                    if not valid() then return end
                    ok,role=lookup(p)
                end
                if not valid() then return end
                item.done=true;item.failed=not ok;item.role=role
                if role then
                    table.insert(alerts,item)
                    if staff.sound then sound:Stop();sound:Play() end
                    task.delay(staff.seconds,function()
                        if unloaded then return end
                        local index=table.find(alerts,item)
                        if index then table.remove(alerts,index);draw() end
                    end)
                end
                draw()
            end)
        end
        local function paint()
            paintSwitch(detect,staff.enabled);paintSwitch(audio,staff.sound)
            local t=(staff.seconds-1)/59
            duration.Text=staff.seconds.." sec"
            fill.Size=UDim2.fromScale(t,1);knob.Position=UDim2.fromScale(t,.5)
        end
        local drag,scroll
        local function finish()
            if drag then drag=nil;page.ScrollingEnabled=scroll end
        end
        function staff.set(enabled,play,seconds)
            finish()
            staff.seconds=type(seconds)=="number" and seconds==seconds and math.clamp(math.round(seconds),1,60) or 10
            staff.sound=play==true
            local starting=enabled==true and not staff.enabled
            staff.enabled=enabled==true
            if not staff.sound or not staff.enabled then sound:Stop() end
            if not staff.enabled then table.clear(tracked);table.clear(alerts)
            elseif starting then
                for i,p in ipairs(Players:GetPlayers()) do check(p,false,(i-1)*.12) end
            end
            paint();draw()
        end
        connect(Players.PlayerAdded,function(p) if staff.enabled then check(p,true,0);draw() end end)
        connect(Players.PlayerRemoving,function(p)
            local item=tracked[p]
            if not item then return end
            tracked[p]=nil
            local index=table.find(alerts,item)
            if index then table.remove(alerts,index) end
            draw()
        end)
        connect(detect.Activated,function() staff.set(not staff.enabled,staff.sound,staff.seconds) end)
        connect(audio.Activated,function() staff.set(staff.enabled,not staff.sound,staff.seconds) end)
        local function update(x)
            local ratio=math.clamp((x-base.AbsolutePosition.X)/math.max(1,base.AbsoluteSize.X),0,1)
            staff.seconds=1+math.round(ratio*59);paint()
        end
        connect(rail.InputBegan,function(i)
            if not drag and (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then
                drag=i;scroll=page.ScrollingEnabled;page.ScrollingEnabled=false;update(i.Position.X)
            end
        end)
        connect(UIS.InputChanged,function(i)
            if drag and (i==drag or (drag.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then update(i.Position.X) end
        end)
        connect(UIS.InputEnded,function(i) if drag==i then finish() end end)
        connect(UIS.WindowFocusReleased,finish)
        paint();draw()
    end)()

    -- Local, session-only log of delivered public player messages.
    local chatLog={enabled=false}
    ;(function()
        local button=switch(page,"Chat Log",6,1112,474,"Public messages · minimize to keep collecting",54)
        local chat=game:GetService("TextChatService")
        local measure=game:GetService("TextService")
        local box=new("Frame",gui,{Name="PublicChatLog",Visible=false,Active=true,ClipsDescendants=true,
            Size=UDim2.fromOffset(352,286),Position=UDim2.fromOffset(18,144),BackgroundColor3=COLORS.panel,
            BorderSizePixel=0,BackgroundTransparency=.04})
        round(box,12);local rim=stroke(box,COLORS.accentStroke)
        local scale=new("UIScale",box,{Scale=1})
        local header=label(box,"",14,0,187,42,13,true,COLORS.white)
        header.Active=true
        local clear=smallButton(box,"Clear",203,7,62,28)
        local fold=smallButton(box,"−",271,7,32,28)
        local close=smallButton(box,"×",309,7,32,28)
        local list=new("ScrollingFrame",box,{Position=UDim2.fromOffset(8,44),Size=UDim2.fromOffset(336,232),
            CanvasSize=UDim2.fromOffset(0,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,
            ScrollBarImageColor3=COLORS.accentStroke,ScrollingDirection=Enum.ScrollingDirection.Y})
        new("UIListLayout",list,{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4)})
        local empty=label(box,"Waiting for public chat…",14,118,324,42,13,false,COLORS.dim,Enum.TextXAlignment.Center)
        local rows,seen={},{}
        local serial,height,unread=0,0,0
        local folded,drag,start,origin=false,nil,nil,nil
        local function paletteOf(panel,row,accent,other,dim)
            return {panel=Color3.fromHex(panel),row=Color3.fromHex(row),accent=Color3.fromHex(accent),
                other=Color3.fromHex(other),dim=Color3.fromHex(dim)}
        end
        local themes={
            Kitty=paletteOf("271629","422640","ffacd6","e0c3ff","e4bcd4"),
            Noir=paletteOf("111214","242529","ffffff","dedee5","babac3"),
            Aurora=paletteOf("091c23","13343d","74f4cf","90dcff","abd0d9"),
            Ember=paletteOf("241616","402525","ffad72","ffd78d","e7bfb4"),
            Midnight=paletteOf("0c101d","182134","82f0e4","c3cbff","acbed7")
        }
        local themeButtons,effectButtons={},{}
        local cat=new("Frame",box,{Position=UDim2.fromOffset(9,7),Size=UDim2.fromOffset(30,28),BackgroundTransparency=1})
        local function mark(x,y,w,h,r,color,angle)
            local piece=line(cat,x,y,w,h)
            piece.BackgroundColor3=color;piece.Rotation=angle or 0;round(piece,r)
        end
        local pink=themes.Kitty.accent
        local ink=themes.Kitty.panel
        for _,x in ipairs({5,17}) do mark(x,4,9,9,2,pink,45) end
        mark(3,7,24,18,9,pink)
        for _,x in ipairs({9,19}) do mark(x,13,2,4,1,ink) end
        mark(14,17,2,2,1,ink,45)
        for _,x in ipairs({0,24}) do
            mark(x,17,6,1,0,themes.Kitty.other)
            mark(x,20,6,1,0,themes.Kitty.other,x==0 and -15 or 15)
        end
        local function clockText(t)
            return string.format("%d:%02d:%02d %s",(t.Hour+11)%12+1,t.Minute,t.Second,t.Hour<12 and "AM" or "PM")
        end
        local function styleRow(r,p)
            r.node.BackgroundColor3=p.row
            r.name.TextColor3=r.mine and p.accent or p.other
            r.time.TextColor3=p.dim
        end
        local function animate(r)
            if folded or chatLog.effect=="Off" then return end
            local info=TweenInfo.new(.26,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
            if chatLog.effect=="Glow" then
                local edge=stroke(r.node,themes[chatLog.theme].accent)
                tweenService:Create(edge,info,{Transparency=1}):Play()
                task.delay(.32,function() if edge.Parent then edge:Destroy() end end)
                return
            end
            for _,item in ipairs({r.name,r.time,r.body}) do
                local goal={TextTransparency=0}
                if chatLog.effect=="Slide" then
                    goal.Position=item.Position
                    item.Position=item.Position+UDim2.fromOffset(8,0)
                end
                item.TextTransparency=1
                tweenService:Create(item,info,goal):Play()
            end
        end
        function chatLog.style(theme,effect)
            if themes[theme] then chatLog.theme=theme end
            if effectButtons[effect] then chatLog.effect=effect end
            local p=themes[chatLog.theme]
            cat.Visible=chatLog.theme=="Kitty"
            header.Position=UDim2.fromOffset(cat.Visible and 44 or 14,0)
            header.Size=UDim2.fromOffset(cat.Visible and 156 or 187,42)
            header.TextColor3=p.accent;empty.TextColor3=p.dim
            box.BackgroundColor3=p.panel;rim.Color=p.accent;list.ScrollBarImageColor3=p.accent
            for _,b in ipairs({clear,fold,close}) do b.BackgroundColor3=p.row;b.TextColor3=p.accent end
            for id,b in pairs(themeButtons) do
                b.BackgroundColor3=id==chatLog.theme and themes[id].accent or themes[id].row
                b.TextColor3=id==chatLog.theme and themes[id].panel or themes[id].accent
            end
            for id,b in pairs(effectButtons) do
                b.BackgroundColor3=id==chatLog.effect and p.accent or p.row
                b.TextColor3=id==chatLog.effect and p.panel or p.other
            end
            for _,r in ipairs(rows) do styleRow(r,p) end
        end
        label(page,"Chat theme",10,1174,462,22,12,true,COLORS.dim)
        for i,id in ipairs({"Kitty","Noir","Aurora","Ember","Midnight"}) do
            local b=smallButton(page,id,6+(i-1)*96,1200,90,34)
            themeButtons[id]=b
            connect(b.Activated,function() chatLog.style(id,nil) end)
        end
        label(page,"New message effect",10,1242,462,22,12,true,COLORS.dim)
        for i,id in ipairs({"Off","Fade","Slide","Glow"}) do
            local b=smallButton(page,id,6+(i-1)*120,1268,114,34)
            effectButtons[id]=b
            connect(b.Activated,function() chatLog.style(nil,id) end)
        end
        chatLog.style("Kitty","Fade")
        -- Parent-local offsets avoid screen inset drift. Keep the desired margins
        -- across transient zero-sized viewports, resizes and minimize/restore.
        local location={x=18,y=144}
        local current=Vector2.new(18,144)
        local function place(pos)
            local view=gui.AbsoluteSize
            if view.X<=0 or view.Y<=0 then return end
            local factor=math.min(1,view.X/364,view.Y/300)
            scale.Scale=factor
            local maxX=math.max(0,view.X-352*factor)
            local maxY=math.max(0,view.Y-(folded and 42 or 286)*factor)
            if pos then
                location={x=pos.X,y=pos.Y}
            end
            if location.dx==nil then
                local x=math.clamp(location.x,0,maxX)
                local y=math.clamp(location.y,0,maxY)
                location.right=x>maxX/2;location.bottom=y>maxY/2
                location.dx=location.right and maxX-x or x
                location.dy=location.bottom and maxY-y or y
            end
            local x=math.clamp(location.right and maxX-location.dx or location.dx,0,maxX)
            local y=math.clamp(location.bottom and maxY-location.dy or location.dy,0,maxY)
            current=Vector2.new(x,y)
            box.Position=UDim2.fromOffset(x,y)
        end
        local function refresh()
            header.Text="Chat Log  ·  "..#rows..(unread>0 and ("  (+"..unread..")") or "")
            empty.Visible=#rows==0 and not folded
            list.Visible=not folded
            fold.Text=folded and "+" or "−"
            box.Size=UDim2.fromOffset(352,folded and 42 or 286)
        end
        local function reset()
            for _,r in ipairs(rows) do r.node:Destroy() end
            table.clear(rows);table.clear(seen)
            serial,height,unread=0,0,0
            list.CanvasSize=UDim2.fromOffset(0,0)
            list.CanvasPosition=Vector2.new(0,0)
            refresh()
        end
        function chatLog.set(on)
            chatLog.enabled=on;box.Visible=on
            paintSwitch(button,on)
            if not on then drag=nil;folded=false;reset() end
            refresh();place()
        end
        function chatLog.layout()
            return {x=current.X,y=current.Y,folded=folded,right=location.right,bottom=location.bottom,
                dx=location.dx,dy=location.dy}
        end
        function chatLog.restoreLayout(layout)
            if type(layout)~="table" then return end
            drag=nil
            folded=chatLog.enabled and layout.folded==true
            if not folded then unread=0 end
            refresh()
            local function valid(n) return type(n)=="number" and math.abs(n)<math.huge end
            if valid(layout.dx) and valid(layout.dy) then
                location={right=layout.right==true,bottom=layout.bottom==true,dx=layout.dx,dy=layout.dy}
            elseif valid(layout.x) and valid(layout.y) then
                location={x=layout.x,y=layout.y}
            end
            place()
        end
        local function receive(msg)
            if not chatLog.enabled or msg.Status~=Enum.TextChatMessageStatus.Success then return end
            local source,channel=msg.TextSource,msg.TextChannel
            if not source or not channel or channel.Name~="RBXGeneral" then return end
            local text=msg.Text
            if not text or not text:find("%S") then return end
            local id=msg.MessageId
            if id=="" then id=nil end
            if id and seen[id] then return end
            local prefix=(msg.PrefixText or ""):gsub("<[^>]*>",""):gsub("%s*:%s*$","")
            if prefix=="" then prefix=source.Name end
            local y=list.CanvasPosition.Y
            local follow=y>=height-232-10
            local h=math.max(18,measure:GetTextSize(text,13,Enum.Font.Gotham,Vector2.new(304,10000)).Y+4)
            serial=serial+1
            local node=new("Frame",list,{LayoutOrder=serial,Size=UDim2.fromOffset(328,h+30),BorderSizePixel=0,BackgroundColor3=COLORS.row})
            round(node,7)
            local name=label(node,prefix,10,4,207,18,12,true,source.UserId==player.UserId and COLORS.white or COLORS.text)
            name.TextWrapped=false;name.TextTruncate=Enum.TextTruncate.AtEnd
            local stamp=label(node,clockText((msg.Timestamp or DateTime.now()):ToLocalTime()),220,4,98,18,11,false,COLORS.dim,Enum.TextXAlignment.Right)
            local body=label(node,text,10,23,308,h,13,false,COLORS.text)
            local size=h+34
            local row={node=node,size=size,id=id,name=name,time=stamp,body=body,mine=source.UserId==player.UserId}
            styleRow(row,themes[chatLog.theme])
            table.insert(rows,row)
            if follow then animate(row) end
            if id then seen[id]=true end
            height=height+size
            if #rows>150 then
                local old=table.remove(rows,1)
                if old.id then seen[old.id]=nil end
                old.node:Destroy();height=height-old.size;y=math.max(0,y-old.size)
            end
            if folded then unread=unread+1 end
            list.CanvasSize=UDim2.fromOffset(0,height)
            list.CanvasPosition=Vector2.new(0,follow and math.max(0,height-232) or y)
            refresh()
        end
        connect(chat.MessageReceived,receive)
        connect(button.Activated,function() chatLog.set(not chatLog.enabled) end)
        connect(close.Activated,function() chatLog.set(false) end)
        connect(clear.Activated,reset)
        connect(fold.Activated,function()
            folded=not folded
            if not folded then unread=0 end
            refresh();place()
        end)
        connect(header.InputBegan,function(i)
            if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
                drag=i;start=i.Position;origin=current
            end
        end)
        connect(UIS.InputChanged,function(i)
            if drag and (i==drag or (drag.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then
                place(Vector2.new(origin.X+i.Position.X-start.X,origin.Y+i.Position.Y-start.Y))
            end
        end)
        connect(UIS.InputEnded,function(i) if i==drag then drag=nil end end)
        connect(UIS.WindowFocusReleased,function() drag=nil end)
        connect(gui:GetPropertyChangedSignal("AbsoluteSize"),function() place() end)
        chatLog.set(false)
    end)()

    -- Track the entrance independently of player ESP, even while the menu is closed.
    local doorWatch={enabled=false}
    ;(function()
        local button=switch(page,"Boss Door Notifier",6,1048,474,"Show players within 30 studs outside your boss room",54)
        local banner=new("TextLabel",gui,{Name="BossDoorAlert",Visible=false,AnchorPoint=Vector2.new(.5,0),
            Position=UDim2.new(.5,0,0,82),Size=UDim2.fromOffset(350,54),BackgroundColor3=COLORS.surface,
            BackgroundTransparency=.08,BorderSizePixel=0,Font=Enum.Font.GothamMedium,TextSize=14,
            TextColor3=Color3.fromRGB(255,213,125),TextWrapped=true,ZIndex=12})
        round(banner,10);stroke(banner,Color3.fromRGB(244,175,78))
        local cached={}
        local function remember(model)
            if not model:IsDescendantOf(workspace) then return end
            local door=model:FindFirstChild("Door") or model:FindFirstChild("Trim")
            if not (door and door:IsA("BasePart")) then
                door=model:IsA("BasePart") and model or model:FindFirstChildWhichIsA("BasePart",true)
            end
            if not door then return end
            local boss=model:GetAttribute("Boss")
            local key=type(boss)=="string" and boss or model.Name
            local p=door.Position
            local left,right=model:FindFirstChild("DoorL"),model:FindFirstChild("DoorR")
            if left and right and left:IsA("BasePart") and right:IsA("BasePart") then
                p=(left.Position+right.Position)*.5
            end
            cached[key]={position=p,height=math.max(15,door.Size.Y*.5+8),room=model:GetAttribute("RoomId")}
        end
        for _,door in ipairs(cs:GetTagged("BossDoor")) do remember(door) end
        connect(cs:GetInstanceAddedSignal("BossDoor"),remember)
        local function scan()
            local room=player:GetAttribute("BossRoom")
            local boss=player:GetAttribute("BossFight")
            if not room and not boss then banner.Visible=false;return end
            for _,door in ipairs(cs:GetTagged("BossDoor")) do remember(door) end
            local target=cached[boss] or cached[room]
            if not target then
                local first,second=next(cached)
                if first and not next(cached,first) then target=second
                elseif room then
                    for _,entry in pairs(cached) do if entry.room==room then target=entry;break end end
                end
            end
            if not target then banner.Visible=false;return end
            local names={}
            for _,other in ipairs(Players:GetPlayers()) do
                if other~=player and not other:GetAttribute("BossRoom") and not other:GetAttribute("BossFight") then
                    local c=other.Character
                    local root=c and c:FindFirstChild("HumanoidRootPart")
                    local h=c and c:FindFirstChildOfClass("Humanoid")
                    if root and h and h.Health>0 and root:IsDescendantOf(workspace) then
                        local d=root.Position-target.position
                        if d.X*d.X+d.Z*d.Z<=900 and math.abs(d.Y)<=target.height then
                            table.insert(names,other.Name)
                        end
                    end
                end
            end
            local n=#names
            banner.Visible=n>0
            if n>0 then
                table.sort(names)
                banner.Text=string.format("%d %s outside the boss door\n%s%s",n,n==1 and "player" or "players",
                    table.concat(names,", ",1,math.min(n,2)),n>2 and (" +"..(n-2)) or "")
            end
        end
        function doorWatch.set(on)
            doorWatch.enabled=on
            paintSwitch(button,on)
            if on then scan() else banner.Visible=false end
        end
        doorWatch.set(false)
        connect(button.Activated,function() doorWatch.set(not doorWatch.enabled) end)
        local elapsed=0
        connect(Run.Heartbeat,function(dt)
            if not doorWatch.enabled then return end
            elapsed=elapsed+dt
            if elapsed>=.4 then elapsed=0;scan() end
        end)
    end)()

    heading(page,"ENVIRONMENT",6,816,474)
    local nightBtn=switch(page,"Night Mode",6,846,474,"Local night sky and darker lighting",46)
    local playerList={hidden=false,target=nil,property=nil,saved=nil,watch=nil,nextScan=0}
    playerList.button=switch(page,"Hide Player List",6,900,474,"Hide the game's leaderboard on your screen",46)
    function playerList.restore()
        if playerList.watch then playerList.watch:Disconnect();playerList.watch=nil end
        local target,property,saved=playerList.target,playerList.property,playerList.saved
        playerList.target=nil;playerList.property=nil;playerList.saved=nil
        if target and property and saved~=nil then
            pcall(function() target[property]=saved end)
        end
    end
    function playerList.refresh()
        if unloaded or not playerList.hidden then return end
        -- This is the game's custom PlayerGui.Leaderboard, not the Roblox core player list.
        local board=pg:FindFirstChild("Leaderboard")
        local holder=board and board:FindFirstChild("Holder")
        local target,property
        if holder and holder:IsA("GuiObject") then target=holder;property="Visible"
        elseif board and board:IsA("LayerCollector") then target=board;property="Enabled"
        elseif board and board:IsA("GuiObject") then target=board;property="Visible" end
        if playerList.target~=target or playerList.property~=property then
            playerList.restore()
            if target then
                playerList.target=target;playerList.property=property;playerList.saved=target[property]
                playerList.watch=target:GetPropertyChangedSignal(property):Connect(function()
                    if playerList.hidden and not unloaded and playerList.target==target and target[property] then
                        target[property]=false
                    end
                end)
            end
        end
        if target and target[property] then target[property]=false end
    end
    function playerList.set(value)
        playerList.hidden=value==true
        if playerList.hidden then playerList.refresh() else playerList.restore() end
        paintSwitch(playerList.button,playerList.hidden)
    end
    paintSwitch(playerList.button,false)
    connect(playerList.button.Activated,function() playerList.set(not playerList.hidden) end)
    connect(Run.Heartbeat,function()
        if not playerList.hidden or unloaded then return end
        local now=os.clock()
        if now<playerList.nextScan then return end
        playerList.nextScan=now+.25
        playerList.refresh()
    end)
    heading(page,"NOTIFICATIONS",6,960,474)
    local questMeow={enabled=false,nextScan=0,lastPlay=-math.huge,active={},hooks={}}
    questMeow.button=switch(page,"Quest Completion Meow",6,990,474,"Play a local cat meow when a quest is completed",46)
    questMeow.sound=new("Sound",game:GetService("SoundService"),{Name="RinQuestMeow",SoundId="rbxassetid://96600830616146",Volume=.65,Looped=false})
    function questMeow.play()
        if not questMeow.enabled or unloaded then return end
        local now=os.clock()
        if now-questMeow.lastPlay<1.1 then return end
        questMeow.lastPlay=now
        questMeow.sound:Stop()
        questMeow.sound:Play()
    end
    function questMeow.completionText(label)
        local value=string.lower(label.Text:gsub("<[^>]+>"," ")):gsub("%s+"," ")
        value=value:match("^%s*(.-)%s*$")
        if not (value=="quest complete" or value=="quest completed" or value=="quest complete!" or value=="quest completed!"
            or value:match("^quest completed%s*:") or value:match("^quest complete%s*:")
            or value:match("^quest completed!%s+") or value:match("^quest complete!%s+")
            or value:match("^you completed the quest%s") or value:match("^you have completed the quest%s")) then return nil end
        local node=label
        local isNotice=false
        while node and node~=pg do
            if node==gui then return nil end
            if node:IsA("GuiObject") and not node.Visible then return nil end
            if node:IsA("LayerCollector") and not node.Enabled then return nil end
            local name=string.lower(node.Name)
            if name:find("journal",1,true) or name:find("questlog",1,true) or name:find("questtracker",1,true) then return nil end
            if name:find("notif",1,true) or name:find("toast",1,true) or name:find("announce",1,true)
                or name:find("questcomplete",1,true) or name:find("questreward",1,true) or name:find("popup",1,true) or name:find("banner",1,true) then isNotice=true end
            node=node.Parent
        end
        if node==pg and isNotice then return value end
        return nil
    end
    function questMeow.scan(baseline)
        local current={}
        for _,label in ipairs(pg:GetDescendants()) do
            if label:IsA("TextLabel") then
                local value=questMeow.completionText(label)
                if value then
                    current[label]=value
                    if not baseline and questMeow.active[label]~=value then questMeow.play() end
                end
            end
        end
        questMeow.active=current
    end
    function questMeow.hook(remote)
        if not remote:IsA("RemoteEvent") or questMeow.hooks[remote] then return end
        local name=string.lower(remote.Name):gsub("[^%w]","")
        local dedicated=name=="questcompleted" or name=="questcomplete"
        if not dedicated and name~="questevent" and name~="questupdate" then return end
        questMeow.hooks[remote]=connect(remote.OnClientEvent,function(kind)
            if not questMeow.enabled or unloaded then return end
            if dedicated then
                if kind~=false then questMeow.play() end
                return
            end
            if type(kind)~="string" then return end
            local eventName=string.lower(kind):gsub("[^%w]","")
            if eventName=="questcompleted" or eventName=="questcomplete" then questMeow.play() end
        end)
    end
    local questRemotes=RS:FindFirstChild("Remotes")
    if questRemotes then
        for _,remote in ipairs(questRemotes:GetDescendants()) do questMeow.hook(remote) end
        connect(questRemotes.DescendantAdded,questMeow.hook)
    end
    function questMeow.set(value)
        questMeow.enabled=value==true
        table.clear(questMeow.active)
        if questMeow.enabled then questMeow.scan(true) else questMeow.sound:Stop() end
        paintSwitch(questMeow.button,questMeow.enabled)
    end
    paintSwitch(questMeow.button,false)
    connect(questMeow.button.Activated,function() questMeow.set(not questMeow.enabled) end)
    connect(Run.Heartbeat,function()
        if not questMeow.enabled or unloaded then return end
        local now=os.clock()
        if now<questMeow.nextScan then return end
        questMeow.nextScan=now+.25
        questMeow.scan(false)
    end)
    -- Cleanup is also tied to GUI destruction in case initialization stops early.
    connect(gui.Destroying,function()
        questMeow.enabled=false
        if questMeow.sound.Parent then questMeow.sound:Destroy() end
    end)
    local night={enabled=false,saved=nil,lighting=game:GetService("Lighting"),binding="RinHubLocalNight"}
    -- Apply after normal game render updates, rather than visibly alternating every .25s.
    -- A moderate ambient floor keeps the world readable at midnight.
    night.values={ClockTime=0,Brightness=1.25,Ambient=Color3.fromRGB(62,65,86),OutdoorAmbient=Color3.fromRGB(52,58,80),ExposureCompensation=-.2}
    local function applyNight()
        for property,value in pairs(night.values) do
            if night.lighting[property]~=value then night.lighting[property]=value end
        end
    end
    local function setNight(value)
        value=value==true
        if value==night.enabled then return end
        if value then
            night.saved={}
            for property in pairs(night.values) do night.saved[property]=night.lighting[property] end
            night.enabled=true;applyNight()
            Run:BindToRenderStep(night.binding,Enum.RenderPriority.Last.Value+10,applyNight)
        else
            night.enabled=false
            Run:UnbindFromRenderStep(night.binding)
            if night.saved then
                for property,oldValue in pairs(night.saved) do night.lighting[property]=oldValue end
                night.saved=nil
            end
        end
        paintSwitch(nightBtn,night.enabled)
        paintSwitch(sprintState.mix.nightButton,night.enabled)
    end
    sprintState.mix.night=function(toggle) if toggle then setNight(not night.enabled) end;return night.enabled end
    paintSwitch(sprintState.mix.nightButton,false)
    paintSwitch(nightBtn,false)
    connect(nightBtn.Activated,function() setNight(not night.enabled) end)
    local spectateBtn=switch(page,"Click to spectate",6,720,474,"Watch a player and nearby mobs; click again to return",46)
    local spectateStatus=label(page,"Spectate: off",6,772,474,28,11,false,COLORS.dim)
    local spectateEnabled=false
    local target=nil
    local previousSubject,previousType,activeCamera=nil,nil,nil
    local hooks={}
    local previousZoom=nil
    local streaming={busy=false,next=0,last=nil,revision=0}
    -- MobClient snapshots AlwaysAnimate when constructing a rig. Prime only
    -- nearby undrawn rigs before publishing observed, then return the attribute.
    streaming.primed={}
    streaming.cues={}
    function streaming.release(handle)
        local saved=streaming.primed[handle]
        if saved and handle:GetAttribute("AlwaysAnimate")==true then
            handle:SetAttribute("AlwaysAnimate",saved.value)
        end
        streaming.primed[handle]=nil
    end
    function streaming.prime(root)
        for handle in pairs(streaming.primed) do
            if not root or not handle.Parent or mobState.resolve(handle)
                or (handle.Value.Position-root.Position).Magnitude>145 or handle:GetAttribute("Dead") then
                streaming.release(handle)
            end
        end
        if not root then return end
        local candidates={}
        for _,handle in ipairs(mobState.handles()) do
            if handle.Parent and handle:IsA("CFrameValue") and not mobState.resolve(handle)
                and not handle:GetAttribute("Dead") and not handle:GetAttribute("AlwaysAnimate") then
                local dist=(handle.Value.Position-root.Position).Magnitude
                if dist<=120 then
                    table.insert(candidates,{handle=handle,rank=dist-(handle:GetAttribute("Boss") and 150 or 0)})
                end
            end
        end
        if #candidates==0 then return end
        table.sort(candidates,function(a,b) return a.rank<b.rank end)
        for i=1,math.min(8,#candidates) do
            local h=candidates[i].handle
            streaming.primed[h]={value=h:GetAttribute("AlwaysAnimate")}
            h:SetAttribute("AlwaysAnimate",true)
        end
    end
    -- Visual-only event buffer. A telegraph can precede creation of its rig.
    do
        local actions={NPCSwing="Strike",NPCThrow="Throw",NPCHammerThrow="Throw",NPCCharge="Charge",LungeDash="Dash",NPCLand="Impact",NPCClip="Action"}
        local cancel={NPCFeint=true,NPCClipEnd=true,Stagger=true,Break=true,Shatter=true}
        connect(event.OnClientEvent,function(kind,source,windup,tell,hold,id)
            if not target or not streaming.root or (kind~="Telegraph" and not actions[kind] and not cancel[kind]) then return end
            if typeof(source)~="Instance" then return end
            local key=mobState.handleOf(source) or source
            if cancel[kind] then streaming.cues[key]=nil;return end
            if not key:IsA("CFrameValue") or not key.Parent or (key.Value.Position-streaming.root.Position).Magnitude>200 then return end
            local now=os.clock()
            if kind=="Telegraph" and type(windup)=="number" then
                local duration=math.clamp(windup+math.max(0,tonumber(hold) or 0),.1,30)
                streaming.cues[key]={caption="Windup",start=now,finish=now+duration}
            elseif actions[kind] then
                streaming.cues[key]={caption=actions[kind],start=now,finish=now+.48}
            end
        end)
    end
    function streaming.feedback(key,e,health,color)
        local now=os.clock()
        local cue=streaming.cues[key]
        if target and type(health)=="number" and type(e.watchHP)=="number" and health<e.watchHP then e.hitUntil=now+.32 end
        e.watchHP=target and health or nil
        local hit=target and e.hitUntil and now<e.hitUntil
        local active=target and cue and now<cue.finish
        if active then
            local wind=cue.caption=="Windup"
            color=wind and Color3.fromRGB(255,205,109) or Color3.fromRGB(255,130,121)
            e.text.Text=e.text.Text.."\n"..cue.caption..(wind and string.format("  %.1fs",cue.finish-now) or "")
        end
        e.highlight.FillColor=hit and Color3.fromRGB(255,168,163) or color
        e.highlight.FillTransparency=hit and (.72+.28*(1-(e.hitUntil-now)/.32)) or
            (active and (.93-.22*(now-cue.start)/(cue.finish-cue.start)) or 1)
        return color
    end
    local function observeRoot(root)
        if streaming.root~=root then
            streaming.cues={}
            streaming.prime(nil)
            for _,entry in pairs(entries) do entry.watchHP=nil;entry.hitUntil=nil end
        end
        local now=os.clock()
        if streaming.root~=root or now>=(streaming.nextPrime or 0) then
            streaming.nextPrime=now+.35
            streaming.prime(root)
        end
        for key,cue in pairs(streaming.cues) do
            if not key.Parent or os.clock()>=cue.finish then streaming.cues[key]=nil end
        end
        if streaming.root==root then return end
        if streaming.root and mobState.observed==streaming.root then
            mobState.observed=streaming.previous
        end
        streaming.previous=nil
        streaming.root=root
        if root then
            streaming.previous=mobState.observed
            mobState.observed=root
        end
        streaming.revision=streaming.revision+1
        streaming.last=nil;streaming.next=0;streaming.busy=false
    end
    local function requestSpectateArea(p)
        if unloaded or target~=p or player:GetAttribute("BossFight")~=nil then return end
        local r=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
        observeRoot(r)
        if not r or not workspace.StreamingEnabled or streaming.busy then return end
        local at,now=r.Position,os.clock()
        if now<streaming.next then return end
        -- Refresh stationary views too. A stream request does not pin the map.
        if streaming.last and (streaming.last-at).Magnitude<48 and now<streaming.refresh then return end
        streaming.next=now+.85;streaming.refresh=now+3;streaming.last=at;streaming.busy=true
        local revision=streaming.revision
        task.spawn(function()
            local ok=pcall(function() player:RequestStreamAroundAsync(at,2) end)
            if revision~=streaming.revision or unloaded then return end
            streaming.busy=false
            if not ok then streaming.last=nil;streaming.next=os.clock()+2 end
        end)
    end
    local function localHumanoid()
        return player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    end
    local function stopSpectate(reason)
        if target then
            local camera=workspace.CurrentCamera
            if camera then
                local subject=previousSubject
                if not subject or not subject.Parent or (subject:IsA("Humanoid") and subject.Health<=0) then subject=localHumanoid() end
                if subject then camera.CameraSubject=subject end
                camera.CameraType=previousType or Enum.CameraType.Custom
            end
        end
        if previousZoom then pcall(function() player.CameraMaxZoomDistance=previousZoom end);previousZoom=nil end
        observeRoot(nil)
        target=nil;previousSubject=nil;previousType=nil;activeCamera=nil;aurora.view()
        spectateStatus.Text=reason or (spectateEnabled and "Click a player in the leaderboard." or "Spectate: off")
    end
    local function rowTarget(row)
        local name=row:FindFirstChild("PlayerName")
        local copy=row:FindFirstChild("UsernameCopy")
        local text=name and name.Visible and name.Text or nil
        local username=copy and copy.Visible and copy.Text or nil
        local result=nil
        for _,p in ipairs(Players:GetPlayers()) do
            if not (playerNames and playerNames.unlisted(p)) then
                local display=playerNames and playerNames.of(p) or p.DisplayName
                local permitted=playerNames and playerNames.username(player,p) or nil
                if not permitted and (not playerNames or (not playerNames.hidden(p) and not playerNames.disguised(p))) then permitted=p.Name end
                local matches=(username and permitted==username) or (not username and text and (display==text or permitted==text))
                if matches then
                    if result then return nil end -- never guess on duplicate display names
                    result=p
                end
            end
        end
        return result
    end
    local function choose(row)
        if unloaded or not spectateEnabled or not row.Visible then return end
        if player:GetAttribute("BossFight")~=nil then spectateStatus.Text="Spectating paused during your boss encounter.";return end
        local p=rowTarget(row)
        if not p then spectateStatus.Text="Player could not be identified from this row.";return end
        if p==player or p==target then stopSpectate();return end
        local h=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
        local camera=workspace.CurrentCamera
        if not h or h.Health<=0 or not camera then spectateStatus.Text="Player is unavailable.";return end
        if not target then
            previousSubject=camera.CameraSubject;previousType=camera.CameraType
            previousZoom=player.CameraMaxZoomDistance
            pcall(function() player.CameraMaxZoomDistance=math.max(previousZoom,100) end)
        end
        observeRoot(nil)
        target=p;activeCamera=camera;aurora.view(p,playerNames and playerNames.of(p))
        requestSpectateArea(p)
        camera.CameraType=Enum.CameraType.Custom;camera.CameraSubject=h
        spectateStatus.Text="Spectating: "..(playerNames and playerNames.of(p) or p.DisplayName)
    end
    local function clearHooks()
        for row,button in pairs(hooks) do button:Destroy();hooks[row]=nil end
    end
    local function updateRows()
        local board=pg:FindFirstChild("Leaderboard")
        local holder=board and board:FindFirstChild("Holder")
        local list=holder and holder:FindFirstChild("List")
        for row,button in pairs(hooks) do
            if not list or row.Parent~=list or not button.Parent then button:Destroy();hooks[row]=nil end
        end
        if not list then return end
        for _,row in ipairs(list:GetChildren()) do
            if row:IsA("Frame") and row.Name=="Row" and not hooks[row] then
                local button=new("TextButton",row,{Name="RinSpectateClick",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,BorderSizePixel=0,ZIndex=20,Selectable=false})
                hooks[row]=button
                button.Activated:Connect(function() choose(row) end)
            end
        end
    end
    local function setSpectate(value)
        spectateEnabled=value==true;paintSwitch(spectateBtn,spectateEnabled)
        if spectateEnabled then updateRows();spectateStatus.Text=target and spectateStatus.Text or "Click a player in the leaderboard."
        else stopSpectate();clearHooks() end
    end
    connect(spectateBtn.Activated,function() setSpectate(not spectateEnabled) end)
    function visualProfiles.snapshot()
        local result={staffAlerts={enabled=staff.enabled,sound=staff.sound,seconds=staff.seconds},chatLayout=chatLog.layout(),chatTheme=chatLog.theme,chatEffect=chatLog.effect,chatLog=chatLog.enabled,bossDoorNotifier=doorWatch.enabled,spectate=spectateEnabled,nightMode=night.enabled,hidePlayerList=playerList.hidden,questCompletionMeow=questMeow.enabled,esp={},oreFilter={default=ore.default,overrides=table.clone(ore.overrides)},ingredientFilter={default=ingredients.default,overrides=table.clone(ingredients.overrides)},treeFilter={default=trees.default,overrides=table.clone(trees.overrides)}}
        result.mobFilter={default=mobs.default,overrides=table.clone(mobs.overrides)}
        for _,name in ipairs(categories) do
            local st=settings[name]
            result.esp[name]={on=st.on,studs=st.studs,outline=st.outline,palette=st.palette,size=st.size,hp=st.hp,percent=st.percent,maxDistance=st.maxDistance,alliesOnly=name=="Player" and st.alliesOnly or nil}
            if name=="Player" then result.esp[name].alliesOnly=st.alliesOnly end
        end
        return result
    end
    function visualProfiles.apply(profile)
        if type(profile)~="table" then return end -- older profiles keep current visuals
        if type(profile.esp)=="table" then
            for _,name in ipairs(categories) do
                local saved=profile.esp[name];local st=settings[name]
                if type(saved)=="table" then
                    for _,key in ipairs({"on","studs","outline","hp","percent"}) do
                        if type(saved[key])=="boolean" then st[key]=saved[key] end
                    end
                    if type(saved.palette)=="number" and palette[saved.palette] then
                        st.palette=saved.palette;st.color=palette[st.palette]
                    end
                    if type(saved.size)=="number" and saved.size==saved.size then st.size=math.clamp(math.floor(saved.size+.5),9,32) end
                    if type(saved.maxDistance)=="number" and saved.maxDistance==saved.maxDistance then st.maxDistance=normalizeRange(saved.maxDistance) end
                    if name=="Player" then
                        st.alliesOnly=saved.alliesOnly==true
                        paintSwitch(alliesOnlyBtn,st.alliesOnly)
                    end
                    paintSwitch(rows[name],st.on)
                end
            end
        end
        local function restoreFilter(filter,saved)
            if type(saved)~="table" then return end
            filter.default=saved.default~=false
            table.clear(filter.overrides)
            if type(saved.overrides)=="table" then
                for id,value in pairs(saved.overrides) do
                    if type(id)=="string" and type(value)=="boolean" and value~=filter.default then filter.overrides[id]=value end
                end
            end
            filter.paint()
        end
        nextFarUpdate=0
        restoreFilter(ore,profile.oreFilter)
        restoreFilter(ingredients,profile.ingredientFilter)
        restoreFilter(trees,profile.treeFilter)
        restoreFilter(mobs,profile.mobFilter or {default=true})
        if type(profile.spectate)=="boolean" then setSpectate(profile.spectate) end
        if type(profile.nightMode)=="boolean" then setNight(profile.nightMode) end
        if type(profile.hidePlayerList)=="boolean" then playerList.set(profile.hidePlayerList) end
        local alerts=type(profile.staffAlerts)=="table" and profile.staffAlerts or {}
        staff.set(alerts.enabled,alerts.sound,alerts.seconds)
        chatLog.style(profile.chatTheme,profile.chatEffect)
        if type(profile.chatLog)=="boolean" then chatLog.set(profile.chatLog) end
        chatLog.restoreLayout(profile.chatLayout)
        if type(profile.bossDoorNotifier)=="boolean" then doorWatch.set(profile.bossDoorNotifier) end
        if type(profile.questCompletionMeow)=="boolean" then questMeow.set(profile.questCompletionMeow) end
        paint()
    end
    connect(player.CharacterAdded,function() stopSpectate() end)
    connect(Players.PlayerRemoving,function(p) if target==p then stopSpectate("Player left. Camera restored.") end end)
    local function updateSpectate()
        if player:GetAttribute("BossFight")~=nil then
            if target then stopSpectate("Boss encounter: camera restored.") end
            return
        end
        if not spectateEnabled then return end
        updateRows()
        if target then
            local h=target.Character and target.Character:FindFirstChildOfClass("Humanoid")
            local camera=workspace.CurrentCamera
            if not h or h.Health<=0 or target.Parent~=Players or (playerNames and playerNames.unlisted(target)) or not camera then stopSpectate("Player unavailable. Camera restored.");return end
            if activeCamera~=camera then activeCamera=camera;camera.CameraType=Enum.CameraType.Custom end
            if camera.CameraSubject~=h then camera.CameraSubject=h end
            requestSpectateArea(target)
        end
    end
    -- Distant labels use existing client position data, never force model streaming.
    local farEntries={}
    local farRevision=-1
    -- Project distant text ourselves. Keep the same label and style when
    -- crossing back to world-space rendering. The menu stays above this layer.
    local distant=new("Frame",gui,{Name="MapLabels",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=0,Active=false})
    local projected={}
    local function project(e,part,point,distance)
        if distance>750 then
            projected[e]=true
            e.part=part;e.point=point
            if e.text.Parent~=distant then
                e.bill.Enabled=false;e.text.Visible=false
                e.text.AnchorPoint=Vector2.new(.5,.5);e.text.Parent=distant
            end
            e.text.Size=e.bill.Size
        elseif projected[e] then
            projected[e]=nil;e.part=nil;e.point=nil
            e.text.Parent=e.bill;e.text.AnchorPoint=Vector2.new(0,0)
            e.text.Position=UDim2.fromOffset(0,0);e.text.Size=UDim2.fromScale(1,1)
            e.text.Visible=true;e.bill.Enabled=true
        end
    end
    local lift=Vector3.new(0,3,0)
    connect(Run.RenderStepped,function()
        local camera=workspace.CurrentCamera
        for e in pairs(projected) do
            local pos=e.point or (e.part and e.part.Parent and e.part.Position)
            local visible=false
            if camera and pos then
                local p,onScreen=camera:WorldToViewportPoint(pos+lift)
                visible=onScreen and p.Z>0
                if visible then e.text.Position=UDim2.fromOffset(p.X,p.Y) end
            end
            if e.text.Visible~=visible then e.text.Visible=visible end
        end
    end)
    local function releaseLabel(e)
        if projected[e] then projected[e]=nil;e.text:Destroy() end
    end
    local function removeFar(key)
        local e=farEntries[key]
        if e then releaseLabel(e);e.bill:Destroy();e.anchor:Destroy();farEntries[key]=nil end
    end
    local function clearFar()
        for key in pairs(farEntries) do removeFar(key) end
        nextFarUpdate=0
    end
    local function remove(key)
        local e=entries[key];if e then releaseLabel(e);if e.hpTween then e.hpTween:Cancel() end;e.bill:Destroy();e.highlight:Destroy();if e.presentAnchor then e.presentAnchor:Destroy() end;if e.bar then e.bar:Destroy() end;entries[key]=nil end
    end
    espCleanup=function()
        clearFar()
        for key in pairs(entries) do remove(key) end
        if unloaded then endRangeDrag();setNight(false);playerList.set(false);questMeow.enabled=false;questMeow.sound:Destroy();stopSpectate();clearHooks() end
    end
    local function escapeRichText(value)
        return (tostring(value):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"))
    end
    local bossVisualsActive=false
    local function espEnabled(category,key)
        -- Boss instances still use the normal replicated MobState handles.
        -- Keep the enemy overlays and preserve the user's Mob toggle and style.
        if bossVisualsActive and category~="Mob" and category~="Loot Bag" then return false end
        if category=="Mob" and key and not mobs.accepts(key) then return false end
        return settings[category].on or (target~=nil and (category=="Mob" or (category=="Player" and key==target)))
    end
    -- Keep the text centered and reserve equal space around it for the hat.
    function streaming.elfHat(e,key,height)
        local marked=game.PlaceId==111863299469979 and e.category=="Mob" and key:GetAttribute("SantaHat")==true
        if marked and not e.hat then
            local hat=new("Frame",e.bill,{Name="ElfHat",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,1),Size=UDim2.fromOffset(26,22)})
            local function patch(x,y,w,h,c,r)
                local f=new("Frame",hat,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BorderSizePixel=0,BackgroundColor3=c})
                if r then round(f,r) end
                return f
            end
            local green=Color3.fromRGB(48,226,132)
            local pine=Color3.fromRGB(8,88,64)
            patch(10,1,10,4,pine,2)
            patch(18,2,5,6,pine,2)
            patch(8,3,9,5,pine)
            patch(6,6,12,6,pine)
            patch(4,10,16,7,pine)
            patch(12,2,7,2,green)
            patch(9,4,6,5,green)
            patch(7,7,9,5,green)
            patch(5,11,13,5,green)
            patch(8,9,2,4,Color3.fromRGB(172,255,193))
            stroke(patch(2,15,20,6,Color3.fromRGB(244,54,79),3),Color3.fromRGB(94,17,43))
            patch(5,16,12,1,Color3.fromRGB(255,164,157))
            stroke(patch(19,5,6,6,Color3.fromRGB(255,219,75),3),Color3.fromRGB(134,78,16))
            patch(20,6,2,2,Color3.fromRGB(255,255,211))
            e.hat=hat
        end
        if e.hat then
            e.hat.Visible=marked
            e.hat.Position=UDim2.new(.5,0,.5,-math.ceil(height/2)-2)
        end
        return marked and 50 or 0
    end
    local function draw(key,model,category,title,origin,seen,overrideColor,username,health,maxHealth,presentPos)
        local st=settings[category];if not espEnabled(category,key) or (not presentPos and (not model or not model.Parent)) then return end
        if presentPos then
            local e=entries[key]
            if e and e.model~=model then remove(key);e=nil end
            if not e then
                local anchor=new("Attachment",workspace.Terrain,{Name=category=="Trap Room" and "RinTrapRoom" or "RinSleighMarker",Position=presentPos})
                local bill=new("BillboardGui",gui,{Adornee=anchor,AlwaysOnTop=true,StudsOffsetWorldSpace=Vector3.new(0,3,0),LightInfluence=0})
                local txt=new("TextLabel",bill,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextStrokeTransparency=.15})
                local hi=new("Highlight",gui,{Enabled=false,Adornee=model,FillTransparency=.8,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop})
                e={model=model,presentAnchor=anchor,bill=bill,text=txt,highlight=hi,category=category};entries[key]=e
            end
            e.presentAnchor.Position=presentPos
            e.bill.Size=UDim2.fromOffset(math.max(260,st.size*(category=="Trap Room" and 22 or 16)),2*(st.size+8))
            e.text.Text=title..(st.studs and ("\n"..math.floor((presentPos-origin).Magnitude+.5).." studs") or "")
            e.text.TextSize=st.size;e.text.TextColor3=st.color
            project(e,nil,presentPos,(presentPos-origin).Magnitude)
            e.highlight.Enabled=st.outline and model~=nil
            e.highlight.FillColor=st.color;e.highlight.OutlineColor=st.color
            seen[key]=true
            return
        end
        local part=model:IsA("BasePart") and model or model:IsA("Model") and (model.PrimaryPart or model:FindFirstChild("HumanoidRootPart") or model:FindFirstChildWhichIsA("BasePart",true))
        if not part then return end
        local distance=inRange(category,part.Position,origin)
        if not distance then return end
        seen[key]=true
        local e=entries[key]
        if e and (e.model~=model or e.category~=category) then remove(key);e=nil end
        if not e then
            local bill=new("BillboardGui",gui,{Adornee=part,AlwaysOnTop=true,Size=UDim2.fromOffset(240,65),StudsOffsetWorldSpace=Vector3.new(0,3,0),LightInfluence=0})
            local txt=new("TextLabel",bill,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextStrokeTransparency=.35,TextWrapped=true})
            local hi=new("Highlight",gui,{Adornee=model,FillTransparency=1,OutlineTransparency=0,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop})
            e={model=model,bill=bill,text=txt,highlight=hi,category=category};entries[key]=e
            if category=="Player" or category=="Mob" or (category=="NPC" and model:GetAttribute("Fighter")~=nil) then
                local extents=model:IsA("Model") and model:GetExtentsSize() or part.Size
                local side=math.clamp(math.max(extents.X,extents.Z)*.5+.45,1.7,12)
                local height=math.clamp(extents.Y*.8,3,14)
                local bar=new("BillboardGui",gui,{Adornee=part,AlwaysOnTop=true,Size=UDim2.new(0,11,height,0),StudsOffset=Vector3.new(side,0,0),LightInfluence=0,Enabled=false})
                local bg=new("Frame",bar,{Position=UDim2.fromOffset(1,1),Size=UDim2.new(1,-2,1,-2),BackgroundColor3=Color3.fromRGB(12,18,16),BorderSizePixel=0,ClipsDescendants=true})
                round(bg,3);stroke(bg,Color3.fromRGB(82,108,93))
                local track=new("Frame",bg,{Position=UDim2.fromOffset(2,2),Size=UDim2.new(1,-4,1,-4),BackgroundColor3=Color3.fromRGB(31,45,38),BorderSizePixel=0,ClipsDescendants=true})
                local fill=new("Frame",track,{AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0})
                new("UIGradient",fill,{Rotation=90,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(177,255,187)),ColorSequenceKeypoint.new(.22,Color3.fromRGB(84,226,139)),ColorSequenceKeypoint.new(1,Color3.fromRGB(24,132,89))})})
                for _,fraction in ipairs({.25,.5,.75}) do
                    new("Frame",track,{Position=UDim2.new(0,0,fraction,0),Size=UDim2.new(1,0,0,1),BackgroundColor3=Color3.fromRGB(12,25,19),BackgroundTransparency=.45,BorderSizePixel=0,ZIndex=3})
                end
                e.bar=bar;e.fill=fill
            end
        end
        e.bill.Adornee=part
        local distanceText=st.studs and key~=target and ("\n"..math.floor(distance+.5).." studs") or ""
        local healthText=""
        local hasHealth=type(health)=="number" and health==health and health>=0 and health<math.huge
        local hasMax=type(maxHealth)=="number" and maxHealth>0 and maxHealth<math.huge
        local showHealth=st.hp==true and hasHealth
        local showPercent=st.percent==true and hasHealth and hasMax
        if showHealth then
            if hasMax then healthText=string.format("\nHP: %d / %d",math.ceil(health),math.floor(maxHealth))
            else healthText=string.format("\nHP: %d",math.ceil(health)) end
        end
        if showPercent then
            healthText=healthText..string.format("\n%d%% health",math.floor(math.clamp(health/maxHealth,0,1)*100+.5))
        end
        if e.bar then
            e.bar.Adornee=part;e.bar.Enabled=showPercent
            if e.bar.Enabled then
                local ratio=math.clamp(health/maxHealth,0,1)
                if e.hpRatio==nil then e.fill.Size=UDim2.fromScale(1,ratio)
                elseif ratio~=e.hpRatio then
                    if e.hpTween then e.hpTween:Cancel() end
                    e.hpTween=tweenService:Create(e.fill,TweenInfo.new(.14,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.fromScale(1,ratio)})
                    e.hpTween:Play()
                end
                e.hpRatio=ratio
            else
                if e.hpTween then e.hpTween:Cancel();e.hpTween=nil end
                e.hpRatio=nil
            end
        end
        e.text.RichText=category=="Player"
        if category=="Player" then
            local small=math.max(7,math.floor(st.size*.72))
            local secondary=username and ('\n<font size="'..small..'">'..escapeRichText("@"..username)..'</font>') or ""
            e.text.Text=escapeRichText(title)..secondary..healthText..distanceText
        else
            e.text.Text=title..healthText..distanceText
        end
        local color=overrideColor or st.color
        if category=="Mob" and (target or e.highlight.FillTransparency~=1) then color=streaming.feedback(key,e,health,color) end
        local _,lineBreaks=e.text.Text:gsub("\n","")
        local contentHeight=(lineBreaks+1)*(st.size+5)
        local pad=streaming.elfHat(e,key,contentHeight)
        e.bill.Size=UDim2.fromOffset(math.max(240,st.size*19),math.max(65,contentHeight+pad))
        e.text.TextColor3=color;e.text.TextSize=st.size;e.highlight.OutlineColor=color;e.highlight.Enabled=st.outline
        project(e,part,nil,distance)
    end
    -- The sleigh folder can replicate before the corresponding pickup streams in.
    do
        local candidates={}
        local watching=false
        local function giftName(s)
            s=s:lower()
            return not s:find("mimic",1,true) and (s:find("present",1,true) or s:find("gift",1,true))
        end
        local function track(v)
            if v:IsA("ProximityPrompt") then candidates[v]=true
            elseif v:IsA("Model") or v:IsA("BasePart") or v:IsA("Attachment") then
                local n=v.Name:lower()
                if giftName(n) and (n=="present" or n:find("sleigh") or n:find("xmas") or n:find("drop") or n:find("christmas") or n:find("santa")) then
                    candidates[v]=true
                end
            end
        end
        local function position(v)
            if v:IsA("Attachment") then return v.WorldPosition end
            if v:IsA("BasePart") then return v.Position end
            if v:IsA("Model") and v:FindFirstChildWhichIsA("BasePart",true) then return v:GetPivot().Position end
            if v:IsA("CFrameValue") then return v.Value.Position end
            if v:IsA("Vector3Value") then return v.Value end
            for _,k in ipairs({"Position","Pos","DropPosition","LandingPosition","CFrame"}) do
                local p=v:GetAttribute(k)
                if typeof(p)=="Vector3" then return p end
                if typeof(p)=="CFrame" then return p.Position end
            end
        end
        local function available(v)
            return not (v:GetAttribute("Claimed") or v:GetAttribute("Collected") or v:GetAttribute("Opened") or v:GetAttribute("Taken") or v:GetAttribute("Active")==false)
        end
        local function pickup(v)
            local prompt=v:IsA("ProximityPrompt") and v or v:FindFirstChildWhichIsA("ProximityPrompt",true)
            if prompt and not prompt.Enabled then return end
            local obj=prompt and prompt.Parent or v
            if not obj or obj==workspace.Terrain then return end
            local named=prompt and giftName(prompt.ObjectText.." "..prompt.ActionText.." "..prompt.Name)
            local current=obj
            for _=1,5 do
                if not current or current==workspace or current==workspace.Terrain then break end
                local n=current.Name:lower()
                if n:find("mimic") or n:find("seller") or n:find("shop") or current:GetAttribute("MobId") or not available(current) then return end
                if giftName(n) then named=true end
                current=current.Parent
            end
            if not named then return end
            local model=obj:IsA("Attachment") and obj.Parent or obj
            if model==workspace.Terrain then model=nil end
            return position(obj),model
        end
        local function statePosition(v,folder)
            if v:IsA("Folder") and not giftName(v.Name) and not v.Name:lower():find("drop") then return end
            local node=v
            while node and node~=folder do
                local n=node.Name:lower()
                if not available(node) or n:find("mimic") or n=="sleigh" or n=="santa" or n=="route" or n=="path" then return end
                if node~=v and node:IsA("Model") then return end
                node=node.Parent
            end
            local name=v.Name:lower()
            if not giftName(name) and (name:find("sleigh") or name:find("start") or name:find("finish") or name:find("direction") or name:find("velocity")) then return end
            return position(v)
        end
        -- Room markers use the map, independent of streamed chest models.
        function streaming.drawTrapRooms(origin,seen)
            if game.PlaceId~=95274786237968 or not espEnabled("Trap Room") then return end
            local hw=streaming.heartwood
            if not hw then
                if os.clock()<(streaming.nextHeartwood or 0) then return end
                streaming.nextHeartwood=os.clock()+3
                if not shared:FindFirstChild("HeartwoodData") then return end
                hw=loadModule(shared,"HeartwoodData")
                if not hw or type(hw.Rooms)~="table" or typeof(hw.Origin)~="Vector3"
                    or type(hw.inLabyrinth)~="function" then return end
                streaming.heartwood=hw
            end
            if not hw.inLabyrinth(origin) then return end
            for i,room in ipairs(hw.Rooms) do
                local point=room.chest or room.c
                if typeof(point)=="Vector3" then
                    local pos=hw.Origin+point
                    if inRange("Trap Room",pos,origin) then
                        local title=string.format("Trap Room %d  ·  Level %d",i,room.li)
                        draw("HeartwoodRoom:"..i,nil,"Trap Room",title,origin,seen,nil,nil,nil,nil,pos)
                    end
                end
            end
        end
        function streaming.drawPresents(origin,seen)
            if game.PlaceId~=111863299469979 or not espEnabled("Present") then return end
            if not watching then
                watching=true
                connect(workspace.DescendantAdded,track)
                connect(workspace.DescendantRemoving,function(v) candidates[v]=nil end)
                for _,v in ipairs(workspace:GetDescendants()) do track(v) end
            end
            local points={}
            local function add(key,pos,model)
                if not inRange("Present",pos,origin) then return end
                for _,other in ipairs(points) do if (pos-other).Magnitude<1.5 then return end end
                points[#points+1]=pos
                draw(key,model,"Present","🎁 Christmas Present",origin,seen,nil,nil,nil,nil,pos)
            end
            for v in pairs(candidates) do
                if v.Parent then add(v,pickup(v)) end
            end
            local folder=RS:FindFirstChild("XmasSleighState")
            if folder and available(folder) then
                for _,v in ipairs(folder:GetDescendants()) do add(v,statePosition(v,folder)) end
                for k,p in pairs(folder:GetAttributes()) do
                    if (giftName(k) or k:lower():find("drop")) and not k:lower():find("velocity") then
                        if typeof(p)=="CFrame" then p=p.Position end
                        if typeof(p)=="Vector3" then add("Sleigh:"..k,p) end
                    end
                end
            end
        end
    end
    local function updateFar(origin,nearNPCs,now)
        -- Remove duplicate or disabled markers immediately, even between distant refreshes.
        for key,e in pairs(farEntries) do
            local outside=not inRange(e.category,e.anchor.Position-Vector3.new(0,3,0),origin)
            if not espEnabled(e.category,key) or entries[key] or (e.category=="NPC" and nearNPCs[e.id]) or (e.category=="Mob" and (not key.Parent or key:GetAttribute("Dead")==true)) or outside then
                removeFar(key)
            end
        end
        if farRevision~=streaming.revision then clearFar();farRevision=streaming.revision end
        if now<nextFarUpdate then return end
        nextFarUpdate=now+.45
        local candidates={Mob={},NPC={}}
        local function add(key,category,id,position,title)
            local distance=inRange(category,position,origin)
            if not distance then return end
            table.insert(candidates[category],{key=key,id=id,position=position,title=title,distance=distance})
        end
        if espEnabled("Mob") then
            for _,handle in ipairs(mobState.handles()) do
                if handle.Parent and (handle:IsA("CFrameValue") or handle:IsA("PVInstance")) and handle:GetAttribute("Dead")~=true and not entries[handle] and mobs.accepts(handle) then
                    local id=handle:GetAttribute("MobId");local d=data[id]
                    local pose=mobState.cframeOf(handle)
                    if type(id)=="string" and typeof(pose)=="CFrame" then add(handle,"Mob",id,pose.Position,(d and d.name) or id) end
                end
            end
        end
        if espEnabled("NPC") and npcData then
            local positions=villagerState and villagerState.positions or {}
            local places=RS:FindFirstChild("QuestPlaces")
            if places then
                for name,pos in pairs(places:GetAttributes()) do
                    local id=name:match("^npc_(.+)$")
                    local d=id and npcData[id]
                    if d and d.name and not nearNPCs[id] and not positions[id] then
                        add("farNPC:"..id,"NPC",id,pos,d.name)
                    end
                end
            end
            for id,pos in pairs(positions) do
                local d=npcData[id]
                if not nearNPCs[id] and type(d)=="table" and d.id==id and type(d.name)=="string" then
                    add("farNPC:"..id,"NPC",id,pos,d.name)
                end
            end
        end
        local kept={}
        for category,list in pairs(candidates) do
            local st=settings[category]
            for _,v in ipairs(list) do
                local key=v.key;kept[key]=true
                local e=farEntries[key]
                if not e then
                    -- Attachments are just positional markers, not physics parts or NPC models.
                    local anchor=new("Attachment",workspace.Terrain,{Name="RinDistantESP",Position=v.position+Vector3.new(0,3,0)})
                    local bill=new("BillboardGui",gui,{Adornee=anchor,AlwaysOnTop=true,Size=UDim2.fromOffset(240,50),LightInfluence=0,MaxDistance=math.huge})
                    local txt=new("TextLabel",bill,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextStrokeTransparency=.35,TextWrapped=true})
                    e={anchor=anchor,bill=bill,text=txt,category=category,id=v.id};farEntries[key]=e
                end
                local pos=v.position+Vector3.new(0,3,0)
                if e.anchor.Position~=pos then e.anchor.Position=pos end
                local text=v.title..(st.studs and ("\n"..math.floor(v.distance+.5).." studs") or "")
                if e.text.Text~=text then e.text.Text=text end
                if e.text.TextColor3~=st.color then e.text.TextColor3=st.color end
                local height=(st.studs and 2 or 1)*(st.size+5)
                local pad=streaming.elfHat(e,key,height)
                e.text.TextSize=st.size
                e.bill.Size=UDim2.fromOffset(math.max(240,st.size*19),math.max(50,height+pad))
                project(e,nil,v.position,v.distance)
            end
        end
        for key in pairs(farEntries) do if not kept[key] then removeFar(key) end end
    end
    local nextUpdate=0
    -- Keep the existing throttled ESP loop running in boss instances.
    -- Clear stale positional markers on encounter transitions; live mob rigs
    -- are reconciled below, including newly spawned adds and phase changes.
    connect(Run.Heartbeat,function()
        local now=os.clock();if now<nextUpdate then return end;nextUpdate=now+.15
        local inBoss=player:GetAttribute("BossFight")~=nil
        if inBoss~=bossVisualsActive then
            bossVisualsActive=inBoss
            clearFar()
        end
        updateSpectate()
        local root=target and streaming.root or (not target and player.Character and player.Character:FindFirstChild("HumanoidRootPart"))
        if not root then espCleanup();return end
        local origin=root.Position;local seen={};local nearNPCs={}
        if espEnabled("Player") or target then
            for _,p in ipairs(Players:GetPlayers()) do if p~=player and p.Character then
                local h=p.Character:FindFirstChildOfClass("Humanoid")
                local ally=isAlly(p)
                if (p==target or (settings.Player.on and (not settings.Player.alliesOnly or ally))) and (not h or h.Health>0) and not (playerNames and playerNames.unlisted(p)) then
                    local level=p:GetAttribute("Level") or p.Character:GetAttribute("Level")
                    local display=p.DisplayName
                    local username=nil
                    if playerNames then
                        display=playerNames.of(p)
                        username=playerNames.username(player,p)
                        if not username and not playerNames.hidden(p) and not playerNames.disguised(p) then
                            username=p.Name
                        end
                    end
                    draw(p,p.Character,"Player",display.."  [Lv. "..tostring(level or "?").."]",origin,seen,ally and allyColor or nil,username,h and h.Health,h and h.MaxHealth)
                end
            end end
        end
        if espEnabled("Mob") then
            for _,handle in ipairs(mobState.handles()) do if handle.Parent and handle:GetAttribute("Dead")~=true then
                local m=mobState.resolve(handle);local id=handle:GetAttribute("MobId");local d=data[id]
                local title=(d and d.name) or tostring(id or (m and m.Name) or "Mob")
                local health=handle:GetAttribute("Health")
                local maxHealth=handle:GetAttribute("MaxHealth")
                local h=m and m:FindFirstChildOfClass("Humanoid")
                if type(health)~="number" and h then health=h.Health end
                if type(maxHealth)~="number" and h then maxHealth=h.MaxHealth end
                draw(handle,m,"Mob",title,origin,seen,nil,nil,health,maxHealth)
            end end
        end
        if espEnabled("NPC") or espEnabled("Mob") then
            local function addNPC(n)
                if not n:IsA("Model") or not n:IsDescendantOf(workspace) or seen[n] then return end
                if Players:GetPlayerFromCharacter(n) then return end
                local handle=mobState.handleOf(n)
                if handle and (seen[handle] or not mobs.accepts(handle)) then return end
                local id=n:GetAttribute("NPCId")
                local kind=n:GetAttribute("Fighter")
                local d=npcData and type(id)=="string" and npcData[id]
                local isFighter=kind~=nil
                local category=isFighter and espEnabled("Mob") and "Mob" or "NPC"
                if not espEnabled(category,n) then return end
                if not isFighter and (type(id)~="string" or id=="") then return end
                local fd=isFighter and fighterData and fighterData.Kinds and fighterData.Kinds[kind]
                local title=n:GetAttribute("DisplayName")
                if type(title)~="string" or title=="" then title=(type(d)=="table" and d.name) or (fd and fd.name) or n.Name end
                local health,maxHealth
                if isFighter then
                    local h=n:FindFirstChildOfClass("Humanoid")
                    health=h and h.Health or n:GetAttribute("Health")
                    maxHealth=h and h.MaxHealth or n:GetAttribute("MaxHealth")
                    if n:GetAttribute("Dead")==true or (type(health)=="number" and health<=0) then return end
                end
                draw(n,n,category,title,origin,seen,nil,nil,health,maxHealth)
                if type(id)=="string" and (seen[n] or n:FindFirstChildWhichIsA("BasePart",true)) then nearNPCs[id]=true end
            end
            for _,n in ipairs(cs:GetTagged("NPC")) do addNPC(n) end
            local fighters=workspace:FindFirstChild("Fighters")
            if fighters then for _,n in ipairs(fighters:GetChildren()) do if n:GetAttribute("Fighter")~=nil then addNPC(n) end end end
            if espEnabled("NPC") then
                local villagers=workspace:FindFirstChild("ClientVillagers")
                if villagers then for _,n in ipairs(villagers:GetChildren()) do addNPC(n) end end
            end
        end
        if resourceData and (espEnabled("Ore") or espEnabled("Tree") or espEnabled("Plant")) then
            for _,n in ipairs(cs:GetTagged("GatherNode")) do if n:IsDescendantOf(workspace) and n:GetAttribute("Depleted")~=true then
                local id=n:GetAttribute("Node");local d=type(id)=="string" and resourceData.node(id)
                local cat=d and ({Mining="Ore",Lumbering="Tree",Alchemy="Plant"})[d.skill]
                if d and ore.key(id,d)=="@lesser-crystal-vein" then cat="Ore" end
                local filter=cat and resourceFilters[cat]
                if cat and (not filter or filter.enabled(id,d)) then draw(n,n,cat,d.name,origin,seen) end
            end end
        end
        streaming.drawPresents(origin,seen)
        streaming.drawTrapRooms(origin,seen)
        -- Only live player drops carry this tag. The shared draw path retries
        -- partially streamed models and removes missing markers on the next tick.
        if espEnabled("Loot Bag") then
            local loaded={}
            for _,bag in ipairs(cs:GetTagged("DeathBag")) do
                if bag:IsA("Model") and bag:IsDescendantOf(workspace) then
                    draw(bag,bag,"Loot Bag","Loot Bag",origin,seen)
                    if seen[bag] then loaded[#loaded+1]=entries[bag].bill.Adornee.Position end
                end
            end
            local marks=RS:FindFirstChild("DeathBagMarks")
            if marks then
                for _,mark in ipairs(marks:GetChildren()) do
                    if mark:IsA("Vector3Value") and inRange("Loot Bag",mark.Value,origin) then
                        local duplicate=false
                        for _,pos in ipairs(loaded) do
                            if (pos-mark.Value).Magnitude<4 then duplicate=true;break end
                        end
                        if not duplicate then draw(mark,nil,"Loot Bag","Loot Bag",origin,seen,nil,nil,nil,nil,mark.Value) end
                    end
                end
            end
        end
        for key in pairs(entries) do if not seen[key] then remove(key) end end
        updateFar(origin,nearNPCs,now)
    end)
end)()

startup.stage="Initializing auto fight"
;(function()
    -- NPC-only combat coordinator. Uses normal movement, input and the existing defense/clash controllers.
    local fight={enabled=false,selected={},target=nil,near={},retry={},nextScan=0,nextAttack=0,nextMove=0,phase="Idle",generation=0}
    local pathService=game:GetService("PathfindingService")
    local inventory=loadModule(ps,"InventoryState")
    local hotbar=loadModule(ps,"HotbarState")
    sprintState.leo.hotbar=hotbar
    local items=loadModule(shared,"ItemData")
    local stats=loadModule(shared,"StatSkills")
    local hotbarDef=loadModule(shared,"Hotbar")
    local inventoryRequest=remotes:FindFirstChild("InventoryRequest")
    local lockOn=loadModule(ps:FindFirstChild("CombatClient"),"LockOn")
    local shiftLock=nil
    -- In some places ShiftLock lives directly in PlayerScripts, rather than CombatClient.
    if not shiftLock then local m=ps:FindFirstChild("ShiftLock",true);if m and m:IsA("ModuleScript") then local ok,v=pcall(require,m);if ok then shiftLock=v end end end
    local button=switch(combat,"Auto Fight",4,646,480,"Continuous NPC combat · automatic weapon equip",56)
    heading(combat,"AUTO FIGHT / EXPERIMENTAL",4,610,480)
    local critBtn=switch(combat,"Auto Crit",4,714,480,"Native charged heavy · safe openings only",56)
    local skillBtn=switch(combat,"Auto Skill",4,782,480,"Use equipped hotbar skills · cooldown aware",56)
    local picker=smallButton(combat,"Choose mobs",4,850,480,40,true)
    local status=label(combat,"Choose mobs, then toggle Auto Fight. Weapon equips automatically.",4,900,480,55,12,false,COLORS.dim)
    local note=label(combat,"Potion ≤50% · crystal <30% · retreat if healing unavailable. F7 stops.",4,963,480,36,11,false,COLORS.dim)
    local anchor=smallButton(combat,"Set retreat point here (optional)",4,1011,480,40)
    local drop=new("Frame",combat,{Position=UDim2.fromOffset(4,900),Size=UDim2.fromOffset(480,292),BackgroundColor3=COLORS.surface,BorderSizePixel=0,Visible=false,ZIndex=30})
    round(drop,10);stroke(drop,COLORS.accentStroke)
    local search=new("TextBox",drop,{Position=UDim2.fromOffset(8,8),Size=UDim2.fromOffset(460,32),BackgroundColor3=COLORS.row,BorderSizePixel=0,Text="",PlaceholderText="Search mob names...",TextColor3=COLORS.text,PlaceholderColor3=COLORS.dim,Font=Enum.Font.Gotham,TextSize=13,ClearTextOnFocus=false,ZIndex=31})
    round(search,6)
    local list=new("ScrollingFrame",drop,{Position=UDim2.fromOffset(8,48),Size=UDim2.fromOffset(460,234),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,CanvasSize=UDim2.fromOffset(0,0),ZIndex=31})
    combat.CanvasSize=UDim2.fromOffset(0,1140)
    local names={}
    for id,d in pairs(data) do
        if type(id)=="string" and type(d)=="table" and type(d.name)=="string" and type(d.attacks)=="table" then table.insert(names,{id=id,name=d.name,boss=d.boss~=nil}) end
    end
    table.sort(names,function(a,b) return a.name:lower()<b.name:lower() end)
    local hudStatus=new("TextLabel",gui,{Name="AutoFightStatus",Position=UDim2.fromScale(.5,.09),AnchorPoint=Vector2.new(.5,0),Size=UDim2.fromOffset(420,42),BackgroundColor3=COLORS.panel,BackgroundTransparency=.2,TextColor3=COLORS.text,TextSize=13,Font=Enum.Font.GothamMedium,TextWrapped=true,Visible=false})
    round(hudStatus,8);stroke(hudStatus,COLORS.accentStroke)
    local function say(s)
        fight.phase=s
        if status.Text~=s then status.Text=s end
        hudStatus.Text="AUTO FIGHT"..(not focus and " [BG]" or "").." | "..s.."  [F7: Stop]"
        hudStatus.Visible=fight.enabled
    end
    local function paint()
        paintSwitch(button,fight.enabled);paintSwitch(critBtn,fight.autoCrit==true);paintSwitch(skillBtn,fight.autoSkill==true)
        local picked={}
        for _,m in ipairs(names) do if fight.selected[m.id] then table.insert(picked,m.name) end end
        picker.Text=#picked==0 and "Choose mobs" or (#picked==1 and picked[1] or tostring(#picked).." mobs selected")
    end
    local function rebuild()
        for _,c in ipairs(list:GetChildren()) do c:Destroy() end
        local y=0;local q=search.Text:lower()
        for _,m in ipairs(names) do if q=="" or m.name:lower():find(q,1,true) or m.id:lower():find(q,1,true) then
            local b=smallButton(list,(fight.selected[m.id] and "[x] " or "[ ] ")..m.name..(m.boss and " (Boss)" or ""),4,y,446,30)
            b.ZIndex=32;y=y+34
            b.Activated:Connect(function() fight.selected[m.id]=not fight.selected[m.id] or nil;fight.target=nil;paint();rebuild() end)
        end end
        list.CanvasSize=UDim2.fromOffset(0,y)
    end
    connect(search:GetPropertyChangedSignal("Text"),rebuild)
    connect(picker.Activated,function() drop.Visible=not drop.Visible;if drop.Visible then rebuild() end;combat.CanvasSize=UDim2.fromOffset(0,drop.Visible and 1210 or 1140) end)
    local function horizontal(v) return Vector3.new(v.X,0,v.Z) end
    local function debugFight(text)
        print("[Rin Fight V6.76] "..text)
    end
    local function rayParams()
        local rp=RaycastParams.new();rp.FilterType=Enum.RaycastFilterType.Exclude;rp.RespectCanCollide=true
        local exclude={player.Character}
        -- Path checks are against solid scenery, not moving NPC bodies.
        for _,m in ipairs(fight.near) do local model=mobState.resolve(m.handle);if model and model:IsA("Model") then table.insert(exclude,model) end end
        rp.FilterDescendantsInstances=exclude;return rp
    end
    -- Distance along the facing line to the near side of a large mob's
    -- oriented combat box. Keep ordinary targets and missing box data unchanged.
    function fight.meleePoint(handle,origin,fallback)
        if not mobState.boxOf then return fallback,true end
        local ok,box,size=pcall(sprintState.baseMobBox or mobState.boxOf,handle)
        if not ok or typeof(box)~="CFrame" or typeof(size)~="Vector3"
            or size.X<=0 or size.Z<=0 or size.Y<=0 or math.max(size.X,size.Z)<8 then
            return fallback,true
        end
        local p=box:PointToObjectSpace(origin)
        local vertical=math.abs(p.Y)<=(size.Y+(cfg.HitboxHeight or 7))*.5
        if not vertical then return fallback,false end
        local ratio=math.max(math.abs(p.X)*2/size.X,math.abs(p.Z)*2/size.Z)
        -- Inside the footprint, still face the center, even at zero edge distance.
        return origin+horizontal(box.Position-origin)*math.max(0,1-1/math.max(1,ratio)),true
    end
    local function combatReach()
        local typ,id=player:GetAttribute("WeaponType"),player:GetAttribute("WeaponId")
        if fight.reachId==id and fight.reachType==typ and fight.reach then return fight.reach end
        local combo=cfg.Combos and cfg.Combos[typ]
        if cfg.comboFor then local ok,v=pcall(function() return cfg.comboFor(typ,id,cfg.hasteOf(player),cfg.shieldOf(player)) end);if ok and type(v)=="table" then combo=v end end
        local shortest=math.huge
        for _,move in ipairs(combo or {}) do for _,hit in ipairs(move.hits or {}) do if type(hit.range)=="number" then shortest=math.min(shortest,hit.range) end end end
        -- Do not add target model size to the native weapon's reach. Leave
        -- a buffer for moving targets and the attack windup.
        fight.reach=shortest<math.huge and math.clamp(shortest,3,14) or 6
        local longest=.5
        for _,move in ipairs(combo or {}) do
            local first=move.hits and move.hits[1]
            longest=math.max(longest,(tonumber(move.windup) or .35)+(first and tonumber(first.at) or 0))
        end
        fight.windup=math.clamp(longest,.20,1.3)
        fight.reachId=id;fight.reachType=typ;return fight.reach
    end
    local function humanoid() local c=player.Character;return c and c:FindFirstChildOfClass("Humanoid") end
    local function living(handle)
        if not handle or not handle.Parent or handle:GetAttribute("Dead")==true then return false end
        local hp=handle:GetAttribute("Health")
        return type(hp)~="number" or hp>0
    end
    local function mobHP(handle)
        if not handle then return nil end
        local hp=handle:GetAttribute("Health")
        if type(hp)=="number" then return hp end
        local model=mobState.resolve(handle)
        local hum=model and model:FindFirstChildOfClass("Humanoid")
        return hum and hum.Health or nil
    end
    local function scan(root)
        local all={}
        for _,h in ipairs(mobState.handles()) do if living(h) and not sprintState.friendlyNPC(h) then
            local cf=rawPose(h);local id=h:GetAttribute("MobId")
            if cf and type(id)=="string" then
                local delta=cf.Position-root.Position;local distance=horizontal(delta).Magnitude
                if math.abs(delta.Y)<18 and distance<260 then table.insert(all,{handle=h,id=id,pos=cf.Position,dist=distance}) end
            end
        end end
        table.sort(all,function(a,b) return a.dist<b.dist end);fight.near=all
    end
    local moveBinding="RinHubAutoFightMove"
    function fight.stopSprint()
        if fight.sprintOwned and travelSprintToggle and player:GetAttribute("Sprinting")==true then pcall(travelSprintToggle) end
        fight.sprintOwned=false;fight.sprintWanted=false;fight.nextSprint=0
    end
    function fight.sprint(wanted,now)
        fight.sprintWanted=wanted==true
        if not wanted then if fight.sprintOwned then fight.stopSprint() end;return end
        if player:GetAttribute("Sprinting")==true or now<(fight.nextSprint or 0) then return end
        fight.nextSprint=now+.65
        if not travelSprintToggle then discoverCallbacks() end
        if travelSprintToggle then
            local ok=pcall(travelSprintToggle)
            if ok and player:GetAttribute("Sprinting")==true then fight.sprintOwned=true end
        end
    end
    local function clearPath()
        fight.stopSprint()
        fight.generation=fight.generation+1;fight.pathBusy=false;fight.waypoints=nil;fight.pathGoal=nil;fight.pathIndex=1;fight.pathExpiry=0
        fight.movePoint=nil;fight.moveJump=false
    end
    local function halt(h,root)
        fight.stopSprint()
        fight.movePoint=nil;fight.moveJump=false
        if h and fight.moving then h:Move(Vector3.zero,false) end
        fight.moving=false;fight.progressAt=nil;fight.progressPos=nil
    end
    -- Apply world-relative movement AFTER default Roblox PlayerModule input.
    -- Do not modify WalkSpeed, collision, or bypass native movement restrictions.
    local function drive(point,jump)
        fight.movePoint=point;fight.moveJump=jump==true;fight.moving=true
    end
    local function moveFight()
        if unloaded or not fight.enabled or (not focus and not sprintState.fightBackground()) then return end
        local h,root=humanoid(),getRoot()
        if not h or not root or h.Health<=0 or (focus and UIS:GetFocusedTextBox()) then return end
        if not fight.movePoint then h:Move(Vector3.zero,false)
        else
            local delta=horizontal(fight.movePoint-root.Position)
            if fight.moveJump and delta.Magnitude<9 and h.FloorMaterial~=Enum.Material.Air then h.Jump=true end
            h:Move(delta.Magnitude>.5 and delta.Unit or Vector3.zero,false)
        end
        -- Apply the selected defensive heading AFTER native movement updates.
        if sprintState.fightFaceRender then sprintState.fightFaceRender(root,h,os.clock()) end
    end
    local function unguard()
        if fight.guard then
            fight.guard=false
            if fight.guardNative then if directParryUp then pcall(directParryUp) end
            elseif sendKey then pcall(sendKey,parryKey,false) end
            fight.guardNative=nil
        end
    end
    local function guard()
        if fight.guard or activeKeys[parryKey] or (focus and UIS:IsKeyDown(parryKey)) then return end
        local ok=false
        if directParryDown and directParryUp then fight.guardNative=true;ok=pcall(directParryDown) end
        fight.guard=ok;fight.guardRequested=os.clock();fight.guardUntil=fight.guardRequested+.35
    end
    local function releaseCrit(cancel,ctx)
        local fight=ctx or fight
        if not fight.critHeld then return end
        if cancel then
            local own=feintState.read(os.clock())
            if own and own.kind=="charge" and own.fn then pcall(own.fn)
            end -- Never inject a mouse click to cancel a charge.
        end
        fight.critHeld=false
        if fight.critNative then if sprintState.heavyUp then pcall(sprintState.heavyUp) end
        elseif sendKey then pcall(sendKey,cfg.Keys.Heavy,false) end
        fight.critNative=nil
    end
    local function stop(reason)
        if not fight.enabled then return end
        releaseCrit(true)
        fight.enabled=false;Run:UnbindFromRenderStep(moveBinding);clearPath();unguard();halt(humanoid(),getRoot());clashMouse.release()
        if sprintState.fightReleaseFacing then sprintState.fightReleaseFacing() end
        fight.retreatReason=nil;fight.pauseAfterRecovery=nil;fight.facePoint=nil
        if fight.savedShift and shiftLock and shiftLock.set then pcall(shiftLock.set,true) end
        fight.savedShift=nil;fight.hitAt=nil;fight.attackAttempt=nil;fight.guardUntil=nil
        if fight.heal and hotbar and fight.heal.slot then
            local c=player.Character
            if c and c:GetAttribute("HeldUid")==fight.heal.uid then pcall(hotbar.press,fight.heal.slot) end
        end
        fight.heal=nil;fight.target=nil;fight.retreat=false;fight.near={}
        if fight.saved then
            autoParry=fight.saved.parry;autoDodge=fight.saved.dodge;autoClash=fight.saved.clash
            feintState.enabled=fight.saved.feint;ignorePlayers=fight.saved.ignore
            fight.saved=nil
            if not autoParry and not autoDodge then table.clear(pending);releaseKeys() end
            refresh()
        end
        say(reason or "Stopped.");paint()
    end
    sprintState.fightStop=stop
    sprintState.fightActive=function() return fight.enabled end
    local function route(h,root,goal,now)
        if now<fight.nextMove then return fight.movePoint~=nil end
        fight.nextMove=now+.12
        if fight.moving then
            if not fight.progressAt then fight.progressPos=root.Position;fight.progressAt=now
            elseif now-fight.progressAt>=1.8 then
                if fight.progressPos and (root.Position-fight.progressPos).Magnitude<.8 and horizontal(goal-root.Position).Magnitude>3 then
                    clearPath();fight.pathFailed=(fight.pathFailed or 0)+1;fight.forcePathUntil=now+5
                    warn(string.format("[Rin Fight] No movement: WalkSpeed %.1f, state %s, anchored %s",h.WalkSpeed,h:GetState().Name,tostring(root.Anchored)))
                else fight.pathFailed=0 end
                fight.progressPos=root.Position;fight.progressAt=now
            end
        end
        local rp=rayParams()
        local delta=goal-root.Position
        local flat=horizontal(delta)
        local support=workspace:Raycast(goal+Vector3.new(0,8,0),Vector3.new(0,-26,0),rp)
        local direct=flat.Magnitude<1 or not workspace:Raycast(root.Position,flat,rp)
        if direct and support and math.abs(support.Position.Y-root.Position.Y)<8 and now>=(fight.forcePathUntil or 0) then
            if fight.waypoints or fight.pathBusy then clearPath() end
            drive(goal,false);return true
        end
        -- Ground the destination so sloped ground does not produce a floating goal.
        local destination=support and (support.Position+Vector3.new(0,.1,0)) or goal
        if fight.pathGoal and (fight.pathGoal-destination).Magnitude>8 then clearPath() end
        if fight.waypoints and now>fight.pathExpiry then clearPath() end
        if not fight.waypoints and not fight.pathBusy and now>=(fight.nextPath or 0) then
            fight.nextPath=now+.65;fight.pathBusy=true;fight.pathGoal=destination
            local gen=fight.generation;local from=root.Position
            task.spawn(function()
                local path=pathService:CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=5})
                local ok=pcall(function() path:ComputeAsync(from,destination) end)
                local points=ok and path.Status==Enum.PathStatus.Success and path:GetWaypoints() or nil
                path:Destroy()
                if not fight.enabled or gen~=fight.generation then return end
                fight.pathBusy=false
                if points and #points>0 then fight.waypoints=points;fight.pathIndex=math.min(2,#points);fight.pathExpiry=os.clock()+8
                else fight.pathFailed=(fight.pathFailed or 0)+1 end
            end)
        end
        if fight.waypoints then
            local p=fight.waypoints[fight.pathIndex]
            while p and horizontal(root.Position-p.Position).Magnitude<2.5 and math.abs(root.Position.Y-p.Position.Y)<7 do
                fight.pathIndex=fight.pathIndex+1;p=fight.waypoints[fight.pathIndex]
            end
            if p then drive(p.Position,p.Action==Enum.PathWaypointAction.Jump);return true end
            clearPath();fight.nextPath=0
        end
        halt(h,root);return false
    end
    function fight.rotateRaw(root,pos,precision)
        if not pos then return false end
        local delta=horizontal(pos-root.Position)
        if delta.Magnitude<=.15 then return false end
        local forward=horizontal(root.CFrame.LookVector)
        if forward.Magnitude<.001 or forward.Unit:Dot(delta.Unit)<(precision or .94) then
            root.CFrame=CFrame.lookAt(root.Position,root.Position+delta.Unit)
        end
        return true
    end
    function sprintState.fightReleaseFacing()
        local h=fight.faceHumanoid
        if h and h.Parent and fight.faceAutoRotate~=nil then h.AutoRotate=fight.faceAutoRotate end
        fight.faceHumanoid=nil;fight.faceAutoRotate=nil;fight.faceLock=nil
    end
    function fight.applyFacing(root,h,now)
        local lock=fight.faceLock
        if not lock or now>lock.untilTime or not h or not h.Parent or sprintState.friendlyNPC(lock.entry.handle)
            or (combatHUD and combatHUD.ringOn and combatHUD.ringOn()) then
            if lock then sprintState.fightReleaseFacing() end
            return false
        end
        local point=sprintState.parrySource(lock.entry) or lock.point
        if not point then sprintState.fightReleaseFacing();return false end
        lock.point=point
        if horizontal(point-root.Position).Magnitude<=.15 then
            local pose=lock.entry.handle and lock.entry.handle.Parent and rawPose(lock.entry.handle)
            if pose then
                local direction=horizontal(-pose.LookVector)
                if direction.Magnitude>.001 then point=root.Position+direction.Unit end
            end
        end
        if fight.faceHumanoid~=h then
            local previous=fight.faceHumanoid
            if previous and previous.Parent and fight.faceAutoRotate~=nil then previous.AutoRotate=fight.faceAutoRotate end
            fight.faceHumanoid=h;fight.faceAutoRotate=h.AutoRotate
        end
        h.AutoRotate=false
        return fight.rotateRaw(root,point,.999)
    end
    function fight.lockFacing(root,e,at,now)
        if not e or not e.handle then return false end
        local lock=fight.faceLock
        if lock and lock.committed and lock.entry~=e and now<lock.impact+.045 then
            fight.applyFacing(root,humanoid(),now);return false
        end
        if not lock or lock.entry~=e then
            lock={entry=e,impact=at,untilTime=at+.13,point=sprintState.parrySource(e)}
            fight.faceLock=lock
        else
            lock.impact=at;lock.untilTime=math.max(lock.untilTime,at+.13)
        end
        return fight.applyFacing(root,humanoid(),now)
    end
    sprintState.fightFaceRender=function(root,h,now)
        if fight.enabled and fight.faceLock then fight.applyFacing(root,h,now) end
    end
    local function rotate(root,pos)
        -- Offensive tracking, retreat and charge cannot overwrite a reserved parry heading.
        if fight.faceLock and fight.applyFacing(root,humanoid(),os.clock()) then return end
        fight.rotateRaw(root,pos)
    end
    local function closestDanger(root,now)
        local imminent,at,count,unblockable=nil,math.huge,0,false
        for _,e in ipairs(pending) do
            if not e.other and not sprintState.friendlyNPC(e.handle) and not e.responded and e.impact and now<=e.impact+(e.duration or 0)+.04 then
                local t=e.charge and chargeContact(e,root,now) or (not e.charge and e.impact or nil)
                local pose=e.handle and rawPose(e.handle)
                local near=pose and not e.center and not e.charge and math.abs(pose.Position.Y-root.Position.Y)<7
                    and horizontal(pose.Position-root.Position).Magnitude<=math.clamp((e.attack and tonumber(e.attack.range) or 6)+3,9,20)
                if t and t-now>=-.035 and t-now<1.8 and (threatened(e,root,e.action) or near) then
                    count=count+1
                    if t<at then imminent=e;at=t end
                    if e.action=="dodge" or e.need or e.tell=="unblockable" or e.action=="manual" or not e.action then unblockable=true end
                end
            end
        end
        return imminent,at,count,unblockable
    end
    sprintState.fightFaceExact=function(root,e,at,now)
        if not fight.enabled then return false end
        return fight.lockFacing(root,e,at,now)
    end
    sprintState.fightDefenseRejected=function(e)
        if fight.faceLock and fight.faceLock.entry==e then fight.faceLock.committed=false end
    end
    sprintState.fightGuarded=function() return fight.enabled and fight.guard==true end
    sprintState.fightReleaseGuard=unguard
    sprintState.fightDefenseNote=debugFight
    sprintState.fightDefenseSent=function(now,at,action,e)
        fight.defenseUntil=math.max(fight.defenseUntil or 0,at+.13,now+.12)
        fight.nextAttack=math.max(fight.nextAttack or 0,fight.defenseUntil)
        if action=="parry" and fight.faceLock and fight.faceLock.entry==e then
            fight.faceLock.committed=true
        end
        debugFight(string.format("Defense requested: %s / %s; impact in %.3fs; heading=%s",action,tostring(e and e.name),at-now,fight.faceLock and "reserved" or "free"))
    end
    sprintState.fightFace=function(root,now)
        if not fight.enabled then return end
        local lock=fight.faceLock
        if lock and lock.committed and now<=lock.untilTime then
            fight.applyFacing(root,humanoid(),now);return
        end
        local e,at=closestDanger(root,now)
        if e and at-now<=(e.lobFlight and .80 or .65) and e.handle
            and effectiveAction(e,weaponAway(),root)=="parry" then
            fight.lockFacing(root,e,at,now)
        elseif lock then sprintState.fightReleaseFacing() end
    end
    sprintState.fightFeinted=function(now,kind,ok)
        if not fight.enabled then return end
        fight.nextAttack=math.max(fight.nextAttack,now+.40)
        if kind=="charge" and ok then releaseCrit(false) end
        debugFight("Feint "..kind.." requested: "..tostring(ok))
    end
    local function choose(root,now)
        local candidate,current
        for _,m in ipairs(fight.near) do if fight.selected[m.id] and living(m.handle) and (fight.retry[m.handle] or 0)<=now then
            if m.handle==fight.target and m.dist<180 then current=m end
            if not candidate then candidate=m end
        end end
        -- Prefer a selected enemy already in striking distance over a distant locked target.
        if current and (not candidate or current.dist<=combatReach()+2 or candidate.dist+5>=current.dist) then return current end
        return candidate
    end
    local function escape(root,target)
        local away=Vector3.zero
        for _,m in ipairs(fight.near) do if m.dist<45 then
            local d=horizontal(root.Position-m.pos)
            if d.Magnitude>.1 then away=away+d.Unit*math.max(.15,(45-m.dist)/45) end
        end end
        if away.Magnitude<.15 then away=target and horizontal(root.Position-target.pos) or -horizontal(root.CFrame.LookVector) end
        if away.Magnitude<.15 then away=Vector3.new(1,0,0) end
        local dir=away.Unit
        local rp=rayParams()
        local best,bestScore=nil,-math.huge
        for _,a in ipairs({0,35,-35,70,-70,110,-110,180}) do
            local r=math.rad(a);local v=Vector3.new(dir.X*math.cos(r)-dir.Z*math.sin(r),0,dir.X*math.sin(r)+dir.Z*math.cos(r))
            for _,distance in ipairs({36,22,12}) do
                local p=root.Position+v*distance
                local hit=workspace:Raycast(p+Vector3.new(0,5,0),Vector3.new(0,-16,0),rp)
                if hit and math.abs(hit.Position.Y-root.Position.Y)<8 and not workspace:Raycast(root.Position,v*distance,rp) then
                    p=Vector3.new(p.X,hit.Position.Y+3,p.Z)
                    local min=100
                    for _,m in ipairs(fight.near) do min=math.min(min,horizontal(m.pos-p).Magnitude) end
                    if min>bestScore then best=p;bestScore=min end
                end
            end
        end
        return best or fight.anchor
    end
    function fight.evadeGround(root,h,now)
        if now<(fight.evadeRefresh or 0) and fight.evadePoint and horizontal(fight.evadePoint-root.Position).Magnitude>1 then return fight.evadePoint end
        fight.evadeRefresh=now+.20;fight.evadePoint=nil
        local hazards={}
        for _,e in ipairs(pending) do
            if not e.other and not sprintState.friendlyNPC(e.handle) and not e.responded and e.impact and e.impact-now<1.5 and now<=e.impact+(e.duration or 0)+.035 then
                local shape,cf,size=geometry(e,true)
                if shape then hazards[#hazards+1]={shape=shape,cf=cf,size=size} end
            end
        end
        if #hazards==0 then return nil end
        local rp=rayParams();local speed=math.max(5,math.min(24,h.WalkSpeed));local best,bestScore=nil,-math.huge
        local base=root.Position
        for i=0,11 do
            local angle=i*math.pi/6;local dir=Vector3.new(math.cos(angle),0,math.sin(angle))
            for _,distance in ipairs({5,9,15}) do
                local point=base+dir*distance
                if not workspace:Raycast(base,dir*distance,rp) and not workspace:Raycast(base+Vector3.new(0,1.5,0),dir*distance,rp) then
                    local mid=base+dir*distance*.5
                    local floor=workspace:Raycast(point+Vector3.new(0,3,0),Vector3.new(0,-10,0),rp)
                    local middle=workspace:Raycast(mid+Vector3.new(0,3,0),Vector3.new(0,-10,0),rp)
                    if floor and middle and math.abs(floor.Position.Y-middle.Position.Y)<3 and math.abs(floor.Position.Y-base.Y)<6 then
                        local danger=0;local clearance=100
                        for _,v in ipairs(hazards) do
                            local q=v.cf:PointToObjectSpace(point);local half=v.size*.5
                            local edge
                            if v.shape=="box" then edge=math.max(math.abs(q.X)-half.X,math.abs(q.Z)-half.Z)
                            else edge=Vector3.new(q.X,0,q.Z).Magnitude-half.X end
                            clearance=math.min(clearance,edge)
                            if inside(v.shape,v.cf,v.size,root,point) or edge<1.75 then danger=danger+1 end
                        end
                        local nearest=45
                        for _,m in ipairs(fight.near) do if m.dist<32 then nearest=math.min(nearest,horizontal(m.pos-point).Magnitude) end end
                        local score=-danger*100+math.clamp(clearance,-12,8)*4+math.min(nearest,15)*.7-distance/speed*10
                        if score>bestScore then bestScore=score;best=point end
                    end
                end
            end
        end
        fight.evadePoint=best;return best
    end
    local function tox(c)
        local max=items and items.MaxToxicity or 100
        if stats and stats.maxToxicity then local ok,v=pcall(stats.maxToxicity,player,max);if ok and type(v)=="number" and v>0 then max=v end end
        return tonumber(c:GetAttribute("Toxicity")) or 0,max
    end
    local function itemSlot(crystal,c)
        if not (inventory and hotbar and items and hotbarDef) then return nil end
        local best;local t,max=tox(c)
        for i=1,hotbarDef.Size do
            local s=hotbar.at(i);local inv=s and s.kind=="item" and inventory.find(s.uid)
            local d=inv and items.Items[inv.id]
            local heal
            if d and d.kind=="Consumable" then
                if crystal then heal=d.crystalHeal
                elseif d.icon=="potion" and not d.food then heal=(tonumber(d.regen) or 0)+(tonumber(d.heal) or 0) end
            end
            if type(heal)=="number" and heal>0 and t+(tonumber(d.toxicity) or 0)<max and (not best or heal>best.power) then
                best={slot=i,uid=s.uid,id=inv.id,power=heal,crystal=crystal,regenTime=d.regenTime or 8}
            end
        end
        return best
    end
    local function healAllowed(crystal,health,maxHealth)
        local ratio=health/math.max(1,maxHealth)
        if crystal then return ratio<.30 end
        return ratio<=.50
    end
    local function startHeal(v,c,h,now)
        if not healAllowed(v.crystal,h.Health,h.MaxHealth) then return end
        releaseCrit(true);unguard();v.phase="equip";v.started=now;v.hp=h.Health;v.tox=tox(c);fight.heal=v
        if c:GetAttribute("HeldUid")~=v.uid then pcall(hotbar.press,v.slot) end
        panel.Visible=false
    end
    local function healing(c,h,now)
        local v=fight.heal;if not v then return false end
        if v.phase=="equip" then
            local t,max=tox(c)
            local d=items.Items[v.id]
            if not healAllowed(v.crystal,h.Health,h.MaxHealth) or not d or t+(tonumber(d.toxicity) or 0)>=max or (v.crystal and player:GetAttribute("AntiCrystalSince")~=nil) then
                if c:GetAttribute("HeldUid")==v.uid then pcall(hotbar.press,v.slot) end
                fight.heal=nil;fight.nextAttack=now+.4;return true
            end
            if c:GetAttribute("HeldUid")==v.uid then
                if clashMouse.held then return true end
                local ok=false
                if sprintState.useHeld then ok=pcall(sprintState.useHeld) end
                if ok then v.phase="verify";v.clicked=now else v.phase="failed" end
            elseif now-v.started>3 then v.phase="failed" end
        elseif v.phase=="verify" then
            local hp=h.Health;local t=tox(c)
            if hp>v.hp+.5 or (not v.crystal and t>v.tox+1) or not inventory.find(v.uid) then
                if v.crystal then fight.crystalAt=now+4 else fight.potionAt=now+v.regenTime end
                v.phase="finish"
            elseif now-v.clicked>2.5 then v.phase="failed" end
        end
        if v.phase=="failed" or v.phase=="finish" then
            if v.phase=="failed" then
                if v.crystal then fight.crystalAt=now+10 else fight.potionAt=now+8 end
                say("Heal not confirmed; retreating instead of retrying blindly.");fight.retreat=true;fight.retreatReason="Unconfirmed healing"
            end
            if c:GetAttribute("HeldUid")==v.uid then pcall(hotbar.press,v.slot) end
            fight.heal=nil;fight.nextAttack=now+.65
        end
        return true
    end
    -- Keep the player's selected melee weapon whenever possible. Otherwise
    -- choose an owned, level-eligible melee item using normal inventory data.
    local function meleeEntry(entry)
        local d=entry and items.Items[entry.id]
        if not d or d.kind~="Weapon" or d.slot~="Weapon" or not items.WeaponTypes[d.weaponType] then return nil end
        if (tonumber(d.level) or 0)>(tonumber(player:GetAttribute("Level")) or 0) then return nil end
        if type(entry.durability)=="number" and entry.durability<=0 then return nil end
        return d
    end
    local function chooseWeapon()
        local equipped=inventory.find(inventory.equipment.Weapon)
        if meleeEntry(equipped) then return equipped end
        local preferred=fight.preferredWeapon and inventory.find(fight.preferredWeapon)
        if meleeEntry(preferred) then return preferred end
        local best,bestScore
        for _,entry in pairs(inventory.items) do
            local d=meleeEntry(entry)
            if d then
                local ok,power=pcall(inventory.attack,d,entry)
                local score=ok and type(power)=="number" and power or (tonumber(d.power) or 1)
                if not best or score>bestScore or (score==bestScore and tostring(entry.uid)<tostring(best.uid)) then best,bestScore=entry,score end
            end
        end
        return best
    end
    local function ensureWeapon(c,now)
        local held=c:GetAttribute("HeldUid")
        if held~=nil then
            if fight.equipPhase~="stow" then fight.equipPhase="stow";fight.equipAttempts=0;fight.equipNext=0 end
            local slot=hotbar.slotOfItem(held)
            if now>=(fight.equipNext or 0) then
                fight.equipNext=now+1
                fight.equipAttempts=(fight.equipAttempts or 0)+1
                if fight.equipAttempts>3 or not slot then stop("Cannot put away held item; clear your hands and toggle again.");return false end
                pcall(hotbar.press,slot)
            end
            say("Putting away held item.");return false
        end
        local entry=chooseWeapon()
        if not entry then stop("No usable melee weapon in inventory.");return false end
        local d=meleeEntry(entry)
        fight.preferredWeapon=entry.uid
        local ready=inventory.equipment.Weapon==entry.uid and player:GetAttribute("WeaponId")==entry.id
        if not ready then
            if fight.equipPhase~="equip" then fight.equipPhase="equip";fight.equipAttempts=0;fight.equipNext=0 end
            if now>=(fight.equipNext or 0) then
                fight.equipNext=now+1.2
                fight.equipAttempts=(fight.equipAttempts or 0)+1
                if fight.equipAttempts>3 or not inventoryRequest then stop("Melee equip not acknowledged; check inventory.");return false end
                if inventory.equipment.Weapon~=entry.uid then
                    pcall(function() inventoryRequest:FireServer("Equip",entry.uid) end)
                end
            end
            say("Equipping "..(d.name or entry.id).."...");return false
        end
        if fight.equipPhase~="draw" then fight.equipAttempts=0;fight.equipNext=0;fight.equipPhase="draw" end
        if weaponAway() or hotbar.weaponAway() then
            if now>=(fight.equipNext or 0) then
                fight.equipNext=now+1.2;fight.equipAttempts=fight.equipAttempts+1
                if fight.equipAttempts>3 then stop("Weapon draw not acknowledged.");return false end
                pcall(hotbar.draw)
            end
            say("Drawing "..(d.name or entry.id).."...");return false
        end
        if hotbar.drawnAt and now<hotbar.drawnAt then say("Waiting for weapon draw.");return false end
        fight.equipAttempts=0;fight.equipNext=0;fight.equipPhase=nil
        return true
    end
    local skillFits=loadModule(shared,"SkillFits")
    -- Native advanced attacks are not contingent on private feint-state discovery.
    -- The native controller remains responsible for accepting/rejecting inputs.
    local function advancedNote(which,reason,now)
        fight.advancedNotes=fight.advancedNotes or {}
        local previous=fight.advancedNotes[which]
        if not previous or (now-previous.at>=3 and previous.reason~=reason) or now-previous.at>=12 then
            fight.advancedNotes[which]={reason=reason,at=now}
            debugFight(which..": "..reason)
        end
        return false
    end
    local function safeSkill(now,dist,window,nearCount,ctx)
        local fight=ctx or fight
        local advancedNote=ctx and function() return false end or advancedNote
        if not fight.autoSkill then return false end
        if not skillFits or not hotbar.skillView or not hotbar.skillAt or not hotbar.release then return advancedNote("Auto Skill","Required native module unavailable",now) end
        if now<(fight.nextSkill or 0) then return false end
        local sp=tonumber(player:GetAttribute("SP"))
        if sp and cfg.skillCost and not (cfg.berserkFree and cfg.berserkFree(player)) and sp+.5<cfg.skillCost(false) then return advancedNote("Auto Skill","Not enough SP",now) end
        local ok,typ=pcall(skillFits.ofPlayer,player);if not ok then return advancedNote("Auto Skill","Weapon type unavailable",now) end
        local best,bestScore=nil,-math.huge
        local reason="No compatible skills equipped in hotbar"
        for slot=1,hotbarDef.Size do
            local d=hotbar.skillAt(slot)
            if d and skillFits.fits(d,typ) and type(d.hits)=="table" and #d.hits>0 then
                local unlocked=true
                if hotbar.skillOpen then local valid,value=pcall(hotbar.skillOpen,d);unlocked=valid and value==true end
                local ready,remaining=pcall(hotbar.skillView,d,now)
                local reach=math.huge;local duration=tonumber(d.windup) or .4;local score=0
                for _,hit in ipairs(d.hits) do
                    if type(hit.range)=="number" then reach=math.min(reach,hit.range) end
                    duration=math.max(duration,(tonumber(d.windup) or .4)+(tonumber(hit.at) or 0));score=score+(tonumber(hit.damage) or 1)
                end
                if reach==math.huge then reach=combatReach() end
                duration=duration+(tonumber(d.endlag) or .35)+.18
                local needed=math.min(duration, (tonumber(d.windup) or .4)+.22)+(nearCount>1 and .20 or .10)
                if not unlocked then reason="Skill not unlocked/slotted: "..tostring(d.id)
                elseif not ready or type(remaining)~="number" then reason="Native cooldown unavailable"
                elseif remaining>.01 then reason="Skill cooldown: "..tostring(d.id)
                elseif dist>reach*(ctx and 1 or .92) then reason="Skill out of range: "..tostring(d.id)
                elseif window<needed then reason="Incoming attack leaves insufficient skill opening"
                elseif score>bestScore then best,bestScore={slot=slot,data=d,duration=duration},score end
            end
        end
        if not best then return advancedNote("Auto Skill",reason,now) end
        local sent,err=pcall(hotbar.press,best.slot)
        if not sent then fight.nextSkill=now+.8;return advancedNote("Auto Skill","Native press failed: "..tostring(err),now) end
        local slot=best.slot
        task.delay(.08,function() pcall(hotbar.release,slot) end)
        fight.nextSkill=now+.9;fight.nextAttack=now+math.max(.55,best.duration)
        fight.attackCount=fight.attackCount+1;fight.attackAttempt=now;fight.lastAdvanced="skill"
        if ctx then return true end
        debugFight("Native skill requested: "..tostring(best.data.id).." (slot "..slot..")")
        say("Skill · "..tostring(best.data.name or best.data.id));return true
    end
    local function safeCrit(now,dist,window,nearCount,own,ctx)
        local fight=ctx or fight
        local advancedNote=ctx and function() return false end or advancedNote
        if not fight.autoCrit then return false end
        if not (sprintState.heavyDown and sprintState.heavyUp) then return advancedNote("Auto Crit","Native heavy input unavailable",now) end
        if (own and own.busy) or now<(fight.nextCrit or 0) then return false end
        local key=cfg.Keys.Heavy
        if not key or (focus and UIS:IsKeyDown(key)) or activeKeys[key] then return advancedNote("Auto Crit","Heavy key already held or unavailable",now) end
        local typ,id=player:GetAttribute("WeaponType"),player:GetAttribute("WeaponId")
        local ok,min=pcall(cfg.chargeMinFor,typ,id,cfg.shieldOf(player))
        if not ok or type(min)~="number" or min<=0 then return advancedNote("Auto Crit","No native charged attack for equipped weapon",now) end
        local duration=min+(tonumber(cfg.Charge.full) or .8)+.05
        if dist>combatReach()*(ctx and 1 or .86) then return advancedNote("Auto Crit","Target outside heavy attack range",now) end
        if window<duration+(nearCount>1 and .25 or .15) then return advancedNote("Auto Crit","Incoming attack leaves insufficient charge opening",now) end
        local sent,err
        fight.critNative=true
        sent,err=pcall(sprintState.heavyDown)
        if not sent then fight.critNative=nil;return advancedNote("Auto Crit","Native key press failed: "..tostring(err),now) end
        fight.critHeld=true;fight.critRelease=now+duration;fight.critStarted=now;fight.critSeen=false
        fight.nextCrit=now+duration+(tonumber(cfg.Charge.cooldown) or 2.8)+.2
        fight.nextAttack=now+duration+.55;fight.attackCount=fight.attackCount+1;fight.lastAdvanced="crit"
        if ctx then return true end
        say("Charging critical attack");debugFight("Native heavy key requested: "..key.Name);return true
    end
    ;(function(m)
        local o=m.o
        local ctx={attackCount=0,autoCrit=true,autoSkill=true}
        local nextRoll,lastSwing,plan,nextScan=0,nil,nil,0
        function m.reset()
            releaseCrit(true,ctx)
            plan=nil;lastSwing=nil;nextScan=0;m.echo=nil;m.lastNote=nil
        end
        local function distance(root,h)
            if not living(h) then return end
            local p=rawPose(h)
            if not p then return end
            local offset=p.Position-root.Position
            if math.abs(offset.Y)>5 then return end
            local delta=Vector3.new(offset.X,0,offset.Z)
            if delta.Magnitude>combatReach() or root.CFrame.LookVector:Dot(delta)<delta.Magnitude*.55 then return end
            return delta.Magnitude
        end
        local function target(root)
            local best
            local function consider(h,other)
                local d=distance(root,h)
                if d and (not best or d<best.d) then best={h=h,other=other,d=d} end
            end
            if not ignorePlayers then
                for _,other in ipairs(Players:GetPlayers()) do
                    local c=other.Character
                    local hum=c and c:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health>0 and enemyAllowed(other) then consider(c,other) end
                end
            end
            if not best and o.pve and player:GetAttribute("DuelWith")==nil then
                for _,h in ipairs(mobState.handles()) do
                    if h:GetAttribute("MobId") and not sprintState.friendlyNPC(h) then consider(h) end
                end
            end
            return best
        end
        local function opening(root,now)
            local window=math.huge
            for _,e in ipairs(pending) do
                if not e.responded and e.impact>=now-.04 and e.impact-now<window and threatened(e,root,e.action) then window=e.impact-now end
            end
            return window
        end
        function m.roll(chance)
            return chance>0 and math.random(1,100)<=chance
        end
        function m.affordable(sp)
            if cfg.berserkFree and cfg.berserkFree(player) then return true end
            local cost=cfg.skillCost and cfg.skillCost(false)
            return type(cost)=="number" and sp~=nil and sp>=cost+o.reserve
        end
        connect(Run.Heartbeat,function()
            if not o.enabled or (ignorePlayers and not o.pve) or fight.enabled or unloaded or not focus or UIS:GetFocusedTextBox() or weaponAway()
                or sprintState.leo.pinned() or (combatHUD and combatHUD.ringOn and combatHUD.ringOn())
                or (lifeState and (lifeState.gathering or lifeState.fishing)) then
                if ctx.critHeld or plan or lastSwing then m.reset() end
                return
            end
            local now=os.clock()
            local root=getRoot()
            if not root then m.reset();return end
            if ctx.critHeld then
                if not o.autoCrit or m.guard or now-lastAction<.15 or opening(root,now)<.5
                    or ctx.duel~=player:GetAttribute("DuelWith") or (ctx.pvp and not enemyAllowed(ctx.target)) or (not ctx.pvp and not o.pve) then releaseCrit(true,ctx)
                else
                    local charge=feintState.read(now)
                    if charge and charge.kind=="charge" then
                        if not ctx.critSeen then ctx.critRelease=now+(ctx.critRelease-ctx.critStarted) end
                        ctx.critSeen=true
                    elseif charge and (ctx.critSeen or now-ctx.critStarted>.35) then
                        releaseCrit(false,ctx)
                        if not ctx.critSeen then
                            ctx.nextCrit=now+.35;ctx.nextAttack=now+.15
                            m.note("Charge unavailable · waiting for the next swing")
                        end
                        return
                    end
                    if now>=ctx.critRelease then releaseCrit(false,ctx) end
                end
                return
            end
            if m.guard or activeKeys[parryKey] or UIS:IsKeyDown(parryKey) or now-lastAction<.2 then plan=nil;return end
            local own=feintState.read(now)
            if own then m.echo=nil end
            if not own and m.echo and now<=m.echo.expires then
                own=now<m.echo.ends and {kind="m1",busy=true,hit=m.echo.hit} or {busy=false}
            end
            if not own then
                plan=nil
                m.note("Waiting for swing controls · check your equipped weapon")
                if now>=(m.retryControls or 0) then
                    m.retryControls=now+3;discoverCallbacks()
                end
                return
            end
            if plan and now>plan.expires then plan=nil;m.note("Follow-up expired · waiting for another opening") end
            if own.kind=="m1" and own.hit~=lastSwing and not plan then
                if now<nextRoll or now<(ctx.nextAttack or 0) or now<nextScan then return end
                nextScan=now+.035
                local t=target(root)
                if not t then m.note("Waiting for a target in front and within weapon reach");return end
                if opening(root,now)<.4 then m.note("Defending against an incoming attack");return end
                lastSwing=own.hit
                t.duel=player:GetAttribute("DuelWith")
                t.skill=o.autoSkill and m.roll(o.skillChance)
                t.crit=o.autoCrit and m.roll(o.critChance)
                t.critFirst=t.crit and (not t.skill or math.random(2)==1)
                local feint=o.feint and own.fn and m.roll(o.feintChance)
                if not (feint or t.skill or t.crit) then m.note("Basic swing · no mixup selected");return end
                m.note(feint and "Feint selected" or "Follow-up queued")
                nextRoll=now+o.interval/1000
                if t.skill or t.crit then t.expires=now+1.1;plan=t end
                if feint and now-feintState.attempt>.1 then feintState.attempt=now;pcall(own.fn) end
                return
            end
            if not plan then return end
            local t=plan
            if t.duel~=player:GetAttribute("DuelWith") or (t.other and (not enemyAllowed(t.other) or t.other.Character~=t.h))
                or (not t.other and (not o.pve or sprintState.friendlyNPC(t.h))) then plan=nil;return end
            if own.kind=="skill" or own.kind=="charge" then plan=nil;return end
            -- Basic hits can transition into a skill before full recovery.
            -- Keep the original roll during a buffered M1 instead of erasing it.
            local follow=own.kind=="m1" and t.skill and o.autoSkill and now>=own.hit+.04
            if (own.busy and not follow) or (own.recovery and now<own.recovery) then return end
            if t.other then
                local hum=t.h:FindFirstChildOfClass("Humanoid")
                if not hum or hum.Health<=0 then plan=nil;return end
            end
            local d=distance(root,t.h)
            if not d or feintState.defense(now).block then return end
            if own.kind=="m1" then
                if t.critFirst and own.hit==lastSwing then return end
                lastSwing=own.hit
            end
            plan=nil
            local window=opening(root,now)
            if window<.4 then return end
            ctx.pvp=t.other~=nil;ctx.duel=t.duel;ctx.target=t.other
            local function crit() return o.autoCrit and t.crit and safeCrit(now,d,window,1,own,ctx) end
            if t.critFirst and crit() then m.note("Critical attack requested");return end
            if t.skill and o.autoSkill and hotbar and hotbarDef and hotbar.press and m.affordable(tonumber(player:GetAttribute("SP")))
                and safeSkill(now,d,window,1,ctx) then m.note("Skill requested");return end
            if own.busy and t.crit and o.autoCrit then t.skill=false;plan=t;return end
            if not t.critFirst and crit() then m.note("Critical attack requested") else m.note("No ready follow-up · check cooldowns, range and SP") end
        end)
    end)(sprintState.mix)
    local function start()
        if fight.enabled then stop();return end
        if lifeState and (lifeState.gathering or lifeState.fishing) then say("Stop gathering/fishing before Auto Fight.");return end
        if not next(fight.selected) then say("Select a mob first.");return end
        local root=getRoot();discoverCallbacks()
        if not root or not focus then say("Character unavailable.");return end
        if not sprintState.nativeAttackReady() then say("Native combat input unavailable — no mouse clicks will be sent.");return end
        if not sprintState.useHeld then say("Native healing input unavailable — Auto Fight cannot safely start.");return end
        if not (directParryDown and directParryUp and directDodge) then say("Native defense input unavailable.");return end
        if not (inventory and hotbar and items and hotbarDef) then say("Inventory/hotbar modules unavailable.");return end
        if not chooseWeapon() then say("No usable melee weapon in inventory.");return end
        if travelStop then travelStop("Auto Fight selected.") end
        if resourceStop then resourceStop("Auto Fight selected.") end
        if movementState.stop then movementState.stop("Auto Fight selected.") end
        fight.saved={parry=autoParry,dodge=autoDodge,clash=autoClash,feint=feintState.enabled,ignore=ignorePlayers}
        autoParry=true;autoDodge=true;autoClash=true;feintState.enabled=true;ignorePlayers=true;refresh()
        discoverCallbacks();fight.enabled=true;fight.nextCrit=0;fight.nextSkill=0;fight.critHeld=false;fight.lastAdvanced=nil;fight.advancedNotes={};fight.target=nil;fight.retreat=false;fight.heal=nil;fight.nextScan=0;fight.retry={};fight.potionAt=0;fight.crystalAt=0;fight.nextAttack=0;fight.pathFailed=0
        sprintState.fightReleaseFacing()
        fight.reach=nil;fight.attackAttempt=nil;fight.hitAt=nil;fight.lastLog=0;fight.lastProcessed=nil;fight.guardUntil=0;fight.defenseUntil=0;fight.evadeThreat=nil;fight.evadePoint=nil;fight.evadeRefresh=0
        fight.damageSamples={};fight.lastHP=nil;fight.lastIncoming=nil;fight.retreatReason=nil;fight.pauseAfterRecovery=false
        fight.progressHP=nil;fight.progressTime=nil;fight.attackCount=0;fight.approach=true;fight.engageSince=nil
        fight.escapeGoal=nil;fight.retreatAt=nil;fight.safeSince=nil;fight.missedSince=nil
        if shiftLock and shiftLock.isOn and shiftLock.set then
            local ok,v=pcall(shiftLock.isOn);fight.savedShift=ok and v==true
            if fight.savedShift then pcall(shiftLock.set,false) end
        end
        if lockOn and lockOn.clear then pcall(lockOn.clear) end
        debugFight("Enabled; native combat callbacks only for attacks and healing.")
        if not feintState.read(os.clock()) then debugFight("Native feint state unavailable; advanced attacks use ordinary controller input and may not be cancellable.") end
        fight.equipAttempts=0;fight.equipNext=0;fight.equipPhase=nil
        fight.anchor=fight.manualAnchor or root.Position;fight.nextMove=0;fight.nextPath=0;fight.forcePathUntil=0;fight.progressAt=nil;fight.progressPos=nil;fight.spaceGoal=nil;fight.escapeGoal=nil;fight.nextEscape=0;clearPath()
        Run:BindToRenderStep(moveBinding,Enum.RenderPriority.Last.Value-1,moveFight)
        drop.Visible=false;combat.CanvasSize=UDim2.fromOffset(0,1140);panel.Visible=false;paint();say("Preparing melee weapon...")
    end
    connect(button.Activated,start)
    connect(critBtn.Activated,function() fight.autoCrit=not fight.autoCrit;if not fight.autoCrit then releaseCrit(true) end;paint() end)
    connect(skillBtn.Activated,function() fight.autoSkill=not fight.autoSkill;paint() end)
    connect(anchor.Activated,function() local r=getRoot();if r then fight.manualAnchor=r.Position;fight.anchor=r.Position;say("Retreat point set. Save your profile to keep it on this floor.") end end)
    connect(UIS.InputBegan,function(input,processed)
        if input.KeyCode==Enum.KeyCode.F7 then stop("Stopped with F7.");return end
        if fight.enabled and focus and not processed and (input.KeyCode==Enum.KeyCode.W or input.KeyCode==Enum.KeyCode.A or input.KeyCode==Enum.KeyCode.S or input.KeyCode==Enum.KeyCode.D) then stop("Manual movement — farming stopped.") end
    end)
    connect(UIS.WindowFocusReleased,function()
        if not fight.enabled then return end
        releaseCrit(true);unguard();clashMouse.release();discoverCallbacks()
        fight.nextAttack=math.max(fight.nextAttack,os.clock()+.20)
        say("Background mode — native inputs")
    end)
    connect(UIS.WindowFocused,function()
        if not fight.enabled then return end
        releaseCrit(true);unguard();fight.nextAttack=math.max(fight.nextAttack,os.clock()+.15)
        fight.nextScan=0;fight.nextMove=0;fight.progressAt=nil
        say("Foreground mode — resuming")
    end)
    connect(Run.PreSimulation,function() if not focus then moveFight() end end)
    connect(player.CharacterAdded,function() stop("Respawned — farming stopped.");fight.manualAnchor=nil end)
    local function step()
        if not fight.enabled then return end
        local c=player.Character;local h=humanoid();local root=getRoot();local now=os.clock()
        if not autoParry or not autoDodge or not autoClash or not ignorePlayers then stop("Defense settings changed — farming stopped.");return end
        if not c or not h or not root or player:GetAttribute("InWorld")~=true or h.Health<=0 then stop("Character unavailable.");return end
        if focus and UIS:GetFocusedTextBox() then halt(h,root);releaseCrit(true);unguard();say("Paused while typing.");return end
        if not sprintState.nativeAttackReady() or not sprintState.useHeld or not (directParryDown and directParryUp and directDodge) then
            halt(h,root);releaseCrit(true);unguard();say("Paused — native combat callbacks unavailable (no mouse injection).");return
        end
        if movementState.active or autoResourceActive or sprintState.travelActive() or (lifeState and (lifeState.gathering or lifeState.fishing)) then stop("Other movement/gathering active.");return end
        if sprintState.leo.pinned() or (combatHUD and combatHUD.ringOn and combatHUD.ringOn()) then sprintState.fightReleaseFacing();releaseCrit(false);unguard();halt(h,root);say("Clash — native controller.");return end
        if now>=fight.nextScan then scan(root);fight.nextScan=now+.10 end
        local target=choose(root,now)
        if (target and target.handle or nil)~=fight.target then
            fight.target=target and target.handle or nil;clearPath();fight.pathFailed=0
            fight.m1Due=true
            fight.progressHP=target and mobHP(target.handle) or nil;fight.progressTime=now
            fight.attackCount=0;fight.approach=true;fight.missedSince=nil;fight.engageSince=nil
        end
        local hp=h.Health/math.max(1,h.MaxHealth)
        -- Rolling damage, not net HP change; potion ticks must not hide a burst.
        if fight.lastHP and hp<fight.lastHP then table.insert(fight.damageSamples,{at=now,loss=fight.lastHP-hp}) end
        fight.lastHP=hp
        local burst=0
        for i=#fight.damageSamples,1,-1 do local sample=fight.damageSamples[i]
            if now-sample.at>3 then table.remove(fight.damageSamples,i) else burst=burst+sample.loss end
        end
        local function retreat(reason,pause)
            if not fight.retreat then
                fight.retreatAt=now;fight.escapeGoal=nil;fight.nextEscape=0;fight.safeSince=nil;clearPath()
                debugFight("Retreat: "..reason)
            end
            fight.retreat=true;if not fight.pauseAfterRecovery or pause then fight.retreatReason=reason end
            if pause then fight.pauseAfterRecovery=true end
        end
        if target then
            local current=mobHP(target.handle)
            if current and (not fight.progressHP or current<fight.progressHP-.1) then
                fight.progressTime=now;fight.attackCount=0;fight.missedSince=nil;fight.engageSince=now
            end
            fight.progressHP=current or fight.progressHP
            if target.dist<15 then fight.engageSince=fight.engageSince or now else fight.engageSince=nil end
            if fight.attackCount>=8 and now-(fight.progressTime or now)>10 then
                -- Reacquire rather than entering an HP recovery loop at high health.
                fight.retry[target.handle]=now+5;fight.target=nil;fight.attackCount=0;clearPath();halt(h,root);say("Reacquiring target — no confirmed damage.");return
            end
        end
        local threat,at,count,unblockable=closestDanger(root,now)
        local nearCount,nearest=0,math.huge
        for _,m in ipairs(fight.near) do if m.dist<20 then nearCount=nearCount+1 end;nearest=math.min(nearest,m.dist) end
        local t,max=tox(c);local crystal=itemSlot(true,c);local potion=itemSlot(false,c)
        if hp<.30 then retreat("Critical HP",false)
        elseif hp<=.50 and not potion and now>=fight.potionAt then retreat("No usable healing potion",false) end
        if fight.critHeld then
            local own=feintState.read(now)
            if fight.retreat or (hp<=.50 and potion and now>=fight.potionAt) or (threat and at-now<.75) then releaseCrit(true);fight.nextAttack=math.max(fight.nextAttack,now+.4)
            elseif now>=fight.critRelease then releaseCrit(false)
            elseif own and own.kind=="charge" then fight.critSeen=true;halt(h,root);if target then rotate(root,target.pos) end;say("Charging critical attack");return
            elseif fight.critSeen and own and own.kind~="charge" then releaseCrit(false)
            else halt(h,root);if target then rotate(root,target.pos) end;say("Charging critical attack");return end
        end
        local native=feintState.defense(now)
        if fight.guard and native.block==false and now>=(fight.guardRequested or 0)+.12 then unguard() end
        if fight.guard and (unblockable or (now>=fight.guardUntil and (not threat or at-now>.45))) then unguard() end
        if fight.heal then
            if (threat and at-now<.22 or (hp<.30 and not fight.heal.crystal)) and fight.heal.phase=="equip" then
                local v=fight.heal
                if c:GetAttribute("HeldUid")==v.uid then pcall(hotbar.press,v.slot) end
                fight.heal=nil;fight.nextAttack=now+.25;if hp<.30 then retreat("Critical HP",false) end
            else halt(h,root);healing(c,h,now);return end
        end
        if fight.retreat then
            local st=workspace:GetServerTimeNow()
            local clear=nearest>=28 and not threat
            if clear then unguard() end
            if clear then fight.safeSince=fight.safeSince or now else fight.safeSince=nil end
            local stable=clear and now-(fight.safeSince or now)>=1.25
            local anti=player:GetAttribute("AntiCrystalSince")~=nil
            local paralysed=(tonumber(c:GetAttribute("ParalysedUntil")) or 0)>st
            if stable and not paralysed and crystal and not anti and healAllowed(true,h.Health,h.MaxHealth) and now>=fight.crystalAt then
                halt(h,root);say("Emergency healing crystal.");startHeal(crystal,c,h,now);return
            end
            if stable and potion and not paralysed and healAllowed(false,h.Health,h.MaxHealth) and hp>=.30 and now>=fight.potionAt then halt(h,root);say("Recovering with potion.");startHeal(potion,c,h,now);return end
            if stable and hp>.50 then
                if fight.pauseAfterRecovery then stop("Safety pause after "..(fight.retreatReason or "emergency")..". Review F9 and restart manually.");return end
                fight.retreat=false;fight.retreatAt=nil;fight.safeSince=nil;fight.retreatReason=nil;fight.damageSamples={};fight.attackCount=0;fight.progressTime=now;fight.engageSince=nil;clearPath();say("Recovered — returning to fight.");return
            end
            if clear then
                halt(h,root);say(string.format("Safe recovery: HP %.0f%% / toxicity %.0f%%. %s",hp*100,t/max*100,hp<.30 and "Waiting for usable crystal." or (hp>.50 and "No potion above threshold." or "Waiting.")));return
            end
            fight.retreatAt=fight.retreatAt or now
            -- Keep a retreat destination long enough to make progress. Prefer the
            -- saved safe point if local escape routing repeatedly fails.
            if now>=(fight.nextEscape or 0) or not fight.escapeGoal then
                if (fight.pathFailed or 0)>=2 or now-fight.retreatAt>10 then
                    fight.escapeGoal=fight.anchor or escape(root,target)
                else fight.escapeGoal=escape(root,target) end
                fight.nextEscape=now+2.5
            end
            if fight.escapeGoal then local moving=route(h,root,fight.escapeGoal,now);fight.sprint(moving and not (threat and at-now<.45),now) else halt(h,root) end
            if threat and at-now<.45 and (not weaponAway()) and threat.handle then
                local point=sprintState.parrySource(threat);if point then rotate(root,point) end
                local own=feintState.read(now)
                if own and own.fn and now-feintState.attempt>.10 then
                    feintState.attempt=now;local ok=pcall(own.fn);sprintState.fightFeinted(now,own.kind,ok)
                elseif not unblockable and not (own and own.busy) and effectiveAction(threat,false,root)=="parry" and feintState.readyAt("parry",native)>at-.03 then
                    guard();if fight.guard then fight.guardUntil=math.max(fight.guardUntil,at+.15) end
                end
            end
            say("Retreating · "..(fight.retreatReason or "recovering").." · HP "..math.floor(hp*100).."%");return
        end
        -- At half HP, drink during an opening; do not require a full retreat.
        local potionDue=hp<=.50 and hp>=.30 and potion and now>=fight.potionAt
        if potionDue then
            local own=feintState.read(now)
            if not (own and (own.busy or (own.recovery and own.recovery>now))) and not (threat and at-now<.45) then
                halt(h,root);say("Drinking "..(items.Items[potion.id].name or potion.id));startHeal(potion,c,h,now);return
            end
        end
        if not ensureWeapon(c,now) then halt(h,root);unguard();return end
        if not target then halt(h,root);unguard();say("Waiting for selected mobs in streaming range.");return end
        if (fight.pathFailed or 0)>=3 then fight.retry[target.handle]=now+12;fight.target=nil;clearPath();fight.pathFailed=0;say("Unreachable target — selecting another.");return end
        if lockOn and lockOn.getTarget and lockOn.clear then local locked=lockOn.getTarget();if locked and locked~=mobState.resolve(target.handle) then pcall(lockOn.clear) end end
        local cf=rawPose(target.handle);if not cf then return end
        local point,level=fight.meleePoint(target.handle,root.Position,cf.Position)
        local d=horizontal(point-root.Position);local dist=d.Magnitude
        local reach=combatReach()
        -- Two thresholds prevent oscillation when a moving mob crosses the
        -- attack boundary. Start closer, tolerate modest drift after engaging.
        local enterRange=math.max(2.5,reach*.76)
        local strikeRange=math.max(enterRange,reach*.92)
        if not level or dist>strikeRange then fight.approach=true elseif dist<=enterRange then fight.approach=false end
        local own=feintState.read(now)
        local response=threat and effectiveAction(threat,weaponAway(),root)
        local parryReady=feintState.readyAt("parry",native)
        local dodgeReady=feintState.readyAt("dodge",native)
        local dangerSoon=threat and at-now<=1.05
        local circleParry=threat and threat.center and response=="parry" and parryReady<=math.max(now,at-leadFor("parry",true)*.5)
        local evade=dangerSoon and not circleParry and (unblockable or count>=2 or not response
            or (parryReady>at-.03 and dodgeReady>at-.03))
        if evade then
            if fight.guard then unguard() end
            if own and own.fn and now-feintState.attempt>.12 then
                feintState.attempt=now;local ok=pcall(own.fn);sprintState.fightFeinted(now,own.kind,ok)
            end
            local point=fight.evadeGround(root,h,now)
            if point and horizontal(point-root.Position).Magnitude>1 then
                drive(point,false);fight.nextAttack=math.max(fight.nextAttack,at+.12)
                say("Ground evasion · "..(unblockable and "danger zone" or "overlapping attacks"));return
            end
        end
        local defendLead=response and math.clamp(leadFor(response,threat.center~=nil)+.28,.36,.90) or .50
        if threat and at-now<=defendLead then
            halt(h,root)
            local point=sprintState.parrySource(threat);if point then rotate(root,point) end
            if own and own.busy and own.fn and now-feintState.attempt>.12 then
                feintState.attempt=now
                local ok,err=pcall(own.fn)
                sprintState.fightFeinted(now,own.kind,ok)
                if not ok then debugFight("Feint failed: "..tostring(err)) end
                say("Feinting to defend");return
            end
            local parryAt=feintState.readyAt("parry",native)
            local dodgeAt=feintState.readyAt("dodge",native)
            if not unblockable and not (own and own.busy) and response=="parry" and parryAt>at-.03 and now-lastAction>.14 then
                guard();if fight.guard then fight.guardUntil=math.max(fight.guardUntil,at+.15) end
            elseif (response=="dodge" and dodgeAt>at-.03) or (count>1 and parryAt>at-.03 and dodgeAt>at-.03 and not fight.guard) then
                if not (own and own.busy) and at-now>.10 then
                    if fight.evadeThreat~=threat or now>=(fight.evadeRefresh or 0) then
                        fight.evadeThreat=threat;fight.evadeRefresh=now+.20;fight.evadePoint=escape(root,target)
                    end
                    local p=fight.evadePoint
                    if p and horizontal(p-root.Position).Magnitude>2 then fight.sprint(false,now);drive(p,false);say("Evading overlapping attacks");return end
                end
            end
            -- Reserve the actual imminent response window, not every long windup.
            fight.nextAttack=math.max(fight.nextAttack,at+.07);say("Defending · "..string.format("%.2fs",math.max(0,at-now)));return
        end
        if now<(fight.defenseUntil or 0) or (fight.faceLock and fight.faceLock.committed and now<=fight.faceLock.untilTime) then halt(h,root);say("Finishing defensive response");return end
        unguard()
        if potionDue then halt(h,root);say("Waiting for potion opening.");return end
        -- Avoid standing between two nearby mobs: find a side position with enemies clustered in front.
        if nearCount>=2 and dist>strikeRange and now>=(fight.nextSpace or 0) then
            local bad=false;for _,m in ipairs(fight.near) do if m.handle~=target.handle and m.dist<9 then local md=horizontal(m.pos-root.Position);if md.Magnitude>.1 and d.Magnitude>.1 and md.Unit:Dot(d.Unit)<.15 then bad=true end end end
            if bad then fight.nextSpace=now+.9;local p=escape(root,target);if p and horizontal(p-root.Position).Magnitude>.5 then fight.spaceGoal=root.Position+horizontal(p-root.Position).Unit*8;fight.spaceUntil=now+.6 end end
        end
        if fight.spaceGoal and now<(fight.spaceUntil or 0) then fight.sprint(false,now);route(h,root,fight.spaceGoal,now);say("Spacing multiple mobs.");return end
        fight.spaceGoal=nil
        local los=dist<.1 or not workspace:Raycast(root.Position,d,rayParams())
        if fight.approach or not los then
            local goal=dist>.1 and (point-d.Unit*math.max(1.5,enterRange-1.2)) or cf.Position
            local moving=route(h,root,goal,now)
            fight.sprint(moving and dist>math.max(12,strikeRange+5),now)
            say((moving and (player:GetAttribute("Sprinting")==true and "Running to " or "Approaching ") or "Finding route to ")..((data[target.id] and data[target.id].name) or target.id).." · "..math.floor(dist+.5).." studs");return
        end
        halt(h,root);rotate(root,dist>.1 and point or cf.Position)
        if own and (own.busy or (own.recovery and own.recovery>now)) then say("Attack recovery · "..math.floor(dist+.5).." studs");return end
        if now-fight.lastLog>2 then
            fight.lastLog=now
            debugFight(string.format("Engaged %s: %.1f studs / %.1f range; HP %.0f%%",target.id,dist,strikeRange,hp*100))
        end
        -- Don't start a windup when a known hit will land before it completes.
        if threat and at-now<math.max(.45,math.min(1.05,(fight.windup or .5)+.25)) then
            local point=sprintState.parrySource(threat);if point then rotate(root,point) end
            say("Waiting for safe attack opening.");return
        end
        if now>=fight.nextAttack and now-lastAction>.12 and not clashMouse.held and living(target.handle) and (not hotbar.drawnAt or now>=hotbar.drawnAt) then
            panel.Visible=false;fight.attackAttempt=now;fight.lastProcessed=nil
            -- No known imminent attack is an opening, not an automatic veto
            -- merely because multiple mobs are within the scan radius.
            local opening=threat and math.max(0,at-now) or math.huge
            -- Reserve the first opening and one after each advanced attack.
            -- An unavailable skill or critical must fall through to M1 immediately.
            if not fight.m1Due then
                local used
                if fight.lastAdvanced=="skill" then
                    used=safeCrit(now,dist,opening,nearCount,own) or safeSkill(now,dist,opening,nearCount)
                else
                    used=safeSkill(now,dist,opening,nearCount) or safeCrit(now,dist,opening,nearCount,own)
                end
                if used then fight.m1Due=true;return end
            end
            local ok,err=sprintState.attackInput();fight.nextAttack=now+(ok and (own and .38 or math.max(.65,(fight.windup or .5)+.2)) or .7)
            if ok then
                fight.m1Due=false
                fight.attackCount=fight.attackCount+1
                say("M1 · "..((data[target.id] and data[target.id].name) or target.id).." · "..math.floor(dist+.5).." studs")
            else debugFight("Native attack input failed: "..tostring(err)) end
        end
    end
    connect(event.OnClientEvent,function(kind,hit)
        if fight.enabled and kind=="Hit" and type(hit)=="table" and hit.target==player.Character and hit.result=="hit" then
            local now=os.clock();local own=feintState.read(now)
            debugFight(string.format("Incoming hit: controller=%s; last parry %.3fs; last dodge %.3fs; phase=%s",own and (own.kind or (own.busy and "busy" or "idle")) or "unavailable",now-lastParry,now-lastDodge,fight.phase or "?"))
            fight.lastIncoming=now
            fight.nextAttack=math.max(fight.nextAttack,now+.32)
            local native=feintState.defense(now)
            if native.block==false and fight.guard then unguard() end
            debugFight(string.format("Defense state: block=%s; parry ready=%s; dodge ready=%s; queued=%d",tostring(native.block),native.parryAt and string.format("%.3fs",native.parryAt-now) or "unknown",native.dodgeAt and string.format("%.3fs",native.dodgeAt-now) or "unknown",#pending))
        end
        if fight.enabled and kind=="Hit" and type(hit)=="table" and hit.attacker==player.Character then
            fight.hitAt=os.clock()
            if fight.hitAt-(fight.lastHitLog or 0)>1 then fight.lastHitLog=fight.hitAt;debugFight("Native hit event: "..tostring(hit.result)) end
        end
    end)
    connect(Run.Heartbeat,function()
        if not fight.enabled then return end
        local ok,err=pcall(function() step();if not focus then moveFight() end end)
        if not ok then warn("[Rin Fight] "..tostring(err));stop("Auto Fight stopped on error. Check F9.") end
    end)
    function sprintState.fightSnapshot()
        local out={};for id in pairs(fight.selected) do table.insert(out,id) end;table.sort(out);return out
    end
    function sprintState.fightOptions()
        local point=fight.manualAnchor
        return {crit=fight.autoCrit==true,skill=fight.autoSkill==true,
            retreat=point and {place=tostring(game.PlaceId),x=point.X,y=point.Y,z=point.Z} or nil}
    end
    function sprintState.profileDefense()
        if fight.enabled and fight.saved then return fight.saved end
        return {parry=autoParry,dodge=autoDodge,ignore=ignorePlayers,clash=autoClash,feint=feintState.enabled}
    end
    function sprintState.fightApply(v,options)
        fight.autoCrit=type(options)=="table" and options.crit==true;fight.autoSkill=type(options)=="table" and options.skill==true
        stop("Profile loaded — Auto Fight remains off.");table.clear(fight.selected)
        local point=type(options)=="table" and options.retreat
        fight.manualAnchor=nil
        if type(point)=="table" and point.place==tostring(game.PlaceId) and type(point.x)=="number"
            and type(point.y)=="number" and type(point.z)=="number" then
            fight.manualAnchor=Vector3.new(point.x,point.y,point.z)
        end
        if type(v)=="table" then for _,id in ipairs(v) do if type(id)=="string" and type(data[id])=="table" then fight.selected[id]=true end end end
        paint();if drop.Visible then rebuild() end
    end
    paint()
end)()

startup.stage="Loading profiles"
-- Named profiles; never autostart movement or fishing. Only local preferences.
;(function()
    local http=game:GetService("HttpService")
    local file="RinHub_Profiles.json"
    local persistent=type(readfile)=="function" and type(writefile)=="function"
    local store={profiles={},autoload=""}
    if persistent then
        local ok,raw=pcall(readfile,file)
        if ok and type(raw)=="string" then
            local parsed,data=pcall(function() return http:JSONDecode(raw) end)
            if parsed and type(data)=="table" and type(data.profiles)=="table" then
                store.profiles=data.profiles
                store.autoload=type(data.autoload)=="string" and data.autoload or ""
            end
        end
    end
    local profileCard=aurora.card(config,49,211)
    label(profileCard,"PROFILES",18,10,160,23,11,true,COLORS.white)
    local storage=label(profileCard,"",200,10,258,23,11,false,COLORS.dim,Enum.TextXAlignment.Right)
    local name=new("TextBox",profileCard,{Position=UDim2.fromOffset(18,44),Size=UDim2.fromOffset(267,41),Text="",PlaceholderText="Profile name",ClearTextOnFocus=false,TextColor3=COLORS.text,PlaceholderColor3=COLORS.dim,BackgroundColor3=COLORS.black,BorderSizePixel=0,Font=Enum.Font.GothamMedium,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left})
    round(name,10);local edge=stroke(name,COLORS.stroke)
    new("UIPadding",name,{PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)})
    connect(name.Focused,function() aurora.ease(edge,{Color=COLORS.white}) end)
    connect(name.FocusLost,function() aurora.ease(edge,{Color=COLORS.stroke}) end)
    local browse=smallButton(profileCard,"Saved profiles",297,44,161,41,true)
    local save=smallButton(profileCard,"Save",18,98,105,40)
    save.BackgroundColor3=COLORS.white;save.TextColor3=COLORS.black
    local load=smallButton(profileCard,"Load",134,98,105,40)
    local auto=smallButton(profileCard,"Set autoload",250,98,208,40)
    line(profileCard,18,152,440,1).BackgroundTransparency=.5
    local note=label(profileCard,"",18,158,440,47,12,false,COLORS.dim)
    note.TextTruncate=Enum.TextTruncate.AtEnd
    local function status(t) note.Text=t end
    local dropdown=new("ScrollingFrame",config,{
        Position=UDim2.fromOffset(4,276),Size=UDim2.fromOffset(476,222),
        CanvasSize=UDim2.fromOffset(0,0),BackgroundColor3=COLORS.row,
        BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=COLORS.white,
        ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false,Active=true})
    round(dropdown,14);stroke(dropdown,COLORS.accentStroke)
    local open=false
    local function setOpen(value)
        open=value;dropdown.Visible=value;aurora.keys.Visible=not value
        browse.Text=value and "Close profiles" or "Saved profiles"
        aurora.ease(browse.Chevron.Arrow,{Rotation=value and 180 or 0})
    end
    local function refreshProfiles()
        for _,child in ipairs(dropdown:GetChildren()) do
            if child:IsA("GuiObject") then child:Destroy() end
        end
        local keys={}
        for k,v in pairs(store.profiles) do
            if type(k)=="string" and type(v)=="table" then keys[#keys+1]=k end
        end
        table.sort(keys,function(a,b)
            local al,bl=a:lower(),b:lower()
            if al==bl then return a<b end
            return al<bl
        end)
        dropdown.CanvasPosition=Vector2.new(0,0)
        dropdown.CanvasSize=UDim2.fromOffset(0,math.max(222,#keys*42+16))
        if #keys==0 then
            label(dropdown,"Enter a profile name and click Save to add it here.",12,77,452,68,13,false,COLORS.dim,Enum.TextXAlignment.Center)
            return
        end
        for i,k in ipairs(keys) do
            local suffix=(k==store.autoload and "  [Autoload]" or "")
            local row=smallButton(dropdown,k..suffix,9,8+(i-1)*42,454,36)
            row.TextXAlignment=Enum.TextXAlignment.Left
            new("UIPadding",row,{PaddingLeft=UDim.new(0,20),PaddingRight=UDim.new(0,6)})
            row.BackgroundColor3=k==name.Text and COLORS.active or COLORS.surface
            row.TextColor3=k==name.Text and COLORS.white or COLORS.text
            local selectedMark=new("Frame",row,{Position=UDim2.fromOffset(5,10),Size=UDim2.fromOffset(3,16),BackgroundColor3=COLORS.white,BorderSizePixel=0,Visible=k==name.Text})
            round(selectedMark,2)
            -- The row's connection is disposed when the row is destroyed.
            row.Activated:Connect(function()
                if unloaded then return end
                name.Text=k;setOpen(false);status("Selected "..k.." · click Load")
            end)
        end
    end
    connect(config:GetPropertyChangedSignal("Visible"),function()
        if not config.Visible and open then setOpen(false) end
    end)
    local function updateAuto()
        auto.Text=store.autoload~="" and "Clear autoload" or "Set autoload"
        auto.TextColor3=store.autoload~="" and COLORS.white or COLORS.text
        storage.TextWrapped=false;storage.TextTruncate=Enum.TextTruncate.AtEnd
        storage.Text=store.autoload~="" and ("Autoload  ·  "..store.autoload) or (persistent and "Local storage" or "Session only")
    end
    local function validName()
        local n=name.Text:match("^%s*(.-)%s*$") or ""
        if #n==0 or #n>40 or not n:match("^[%w _%-]+$") then status("Use 1–40 letters, numbers, spaces, underscores or dashes.");return nil end
        name.Text=n;return n
    end
    local function persist()
        if not persistent then return true,"session only" end
        local ok,err=pcall(function() writefile(file,http:JSONEncode(store)) end)
        if not ok then return false,tostring(err) end
        return true,"saved to disk"
    end
    local function snapshot()
        local kb={}
        for k,v in pairs(binds) do kb[k]={key=v.key and v.key.Name or "",mode=v.mode} end
        local defense=sprintState.profileDefense()
        return {utilities=sprintState.utilitiesSnapshot(),npcBounds=sprintState.npcBoundsSnapshot(),expansion=sprintState.expansionSnapshot(),skillTravel=sprintState.skillSnapshot(),
            route=sprintState.routeSnapshot(),resources=sprintState.resourceSnapshot(),
            parry=defense.parry,dodge=defense.dodge,hitboxes=showHitboxes,background=backgroundParry,teamDeathblows=feintState.teamDeathblows,ignorePlayers=defense.ignore,ignoreAllies=ignoreAllies,clash=defense.clash,leoEscape=sprintState.leo.enabled,mixup=table.clone(sprintState.mix.o),gather=autoGather,tame=aurora.tame,feint=defense.feint,sprint=sprintState.enabled,agility={value=agilityState.value,enabled=agilityState.enabled},binds=kb,movement=movementState.snapshot(),visuals=visualProfiles.snapshot(),fightMobs=sprintState.fightSnapshot(),fightOptions=sprintState.fightOptions()}
    end
    local function apply(profile)
        if type(profile)~="table" then return false end
        sprintState.fightApply(profile.fightMobs,profile.fightOptions)
        releaseKeys();table.clear(pending);capture=nil
        local seen={}
        for _,which in ipairs({"parry","dodge"}) do
            releaseHold(which)
            local v=type(profile.binds)=="table" and profile.binds[which] or nil
            local b=binds[which];b.key=nil;b.mode="Toggle";b.held=false
            if type(v)=="table" then
                b.mode=v.mode=="Hold" and "Hold" or "Toggle"
                local ok,key=pcall(function() return Enum.KeyCode[v.key or ""] end)
                if ok and key and key~=Enum.KeyCode.Unknown and key~=Enum.KeyCode.RightShift and key~=Enum.KeyCode.F6 and key~=parryKey and key~=dodgeKey and not seen[key] then b.key=key;seen[key]=true end
            end
        end
        movementState.apply(profile.movement)
        sprintState.resourceLoad(profile.resources)
        sprintState.routeLoad(profile.route)
        sprintState.skillLoad(profile.skillTravel)
        sprintState.expansionLoad(profile.expansion)
        sprintState.npcBoundsLoad(profile.npcBounds)
        sprintState.utilitiesLoad(profile.utilities)
        discoverCallbacks()
        setDefense("parry",profile.parry==true and not (binds.parry.key and binds.parry.mode=="Hold"))
        setDefense("dodge",profile.dodge==true and not (binds.dodge.key and binds.dodge.mode=="Hold"))
        showHitboxes=profile.hitboxes==true;if not showHitboxes then clearVisuals() end
        backgroundParry=profile.background==true and directParryDown~=nil and directParryUp~=nil
        feintState.teamDeathblows=profile.teamDeathblows==true
        ignorePlayers=profile.ignorePlayers~=false;ignoreAllies=profile.ignoreAllies~=false
        sprintState.leo.enabled=profile.leoEscape==true
        sprintState.mix.load(profile.mixup)
        autoClash=profile.clash==true and clashMouse.init()
        if not autoClash then clashMouse.release() end
        feintState.enabled=profile.feint==true
        sprintState.enabled=profile.sprint==true
        if not sprintState.enabled then sprintState.stop() end
        if agilityState.set then
            local a=type(profile.agility)=="table" and profile.agility or {}
            agilityState.set(a.value or agilityState.value,a.enabled==true)
        end
        aurora.setTame(profile.tame==true)
        autoGather=autoResourceActive or (profile.gather==true and (directGather~=nil or sendKey~=nil))
        visualProfiles.apply(profile.visuals)
        refresh();return true
    end
    connect(save.Activated,function()
        local n=validName();if not n then return end
        local previous=store.profiles[n]
        local captured,result=pcall(snapshot)
        if not captured then status("Snapshot failed: "..tostring(result));return end
        store.profiles[n]=result
        local ok,why=persist()
        if not ok then store.profiles[n]=previous end
        status(ok and ("Saved "..n.." · "..why) or ("Save failed: "..why))
        if open then refreshProfiles() end
    end)
    connect(load.Activated,function()
        local n=validName();if not n then return end
        if apply(store.profiles[n]) then status("Loaded "..n) else status("No saved profile named "..n) end
    end)
    connect(browse.Activated,function()
        if open then setOpen(false) else refreshProfiles();setOpen(true) end
    end)
    connect(auto.Activated,function()
        local old=store.autoload
        if old~="" then store.autoload="" else
            local n=validName();if not n then return end
            if type(store.profiles[n])~="table" then status("Save this profile before setting autoload.");return end
            store.autoload=n
        end
        local ok,why=persist()
        if not ok then store.autoload=old;status("Autoload save failed: "..why)
        else status(store.autoload=="" and "Autoload cleared." or ("Autoload: "..store.autoload..(persistent and "" or " · session only"))) end
        updateAuto()
        if open then refreshProfiles() end
    end)
    updateAuto()
    if persistent and store.autoload~="" and apply(store.profiles[store.autoload]) then
        name.Text=store.autoload;status("Autoloaded "..store.autoload)
    else status(persistent and "Enter a name to save, or choose a saved profile to load." or "File storage unavailable · profiles last this session only.") end
end)()

startup.ready=true
startup.stage="Ready"
panel.Visible=true
aurora.reveal()
connect(panel:GetPropertyChangedSignal("Visible"),function()
    if panel.Visible then aurora.reveal() end
end)
print("[Rin Hub V7.53] Startup complete. Right Shift toggles menu.")
end
local function reportStartupFailure(reason)
    local message="Rin Hub V7.53 startup failed during "..startup.stage..": "..tostring(reason)
    warn("[Rin Hub] "..message)
    -- Preserve a visible diagnostic instead of silently removing the only UI.
    local ok,reportError=pcall(function()
        local player=game:GetService("Players").LocalPlayer
        local pg=player and player:FindFirstChildOfClass("PlayerGui")
        if not pg then return end
        local partial=pg:FindFirstChild("RinHubV54")
        if partial then partial:Destroy() end
        local previous=pg:FindFirstChild("RinHubStartupDiagnostic")
        if previous then previous:Destroy() end
        local screen=Instance.new("ScreenGui")
        screen.Name="RinHubStartupDiagnostic";screen.ResetOnSpawn=false;screen.DisplayOrder=100;screen.Parent=pg
        local text=Instance.new("TextLabel")
        text.Size=UDim2.new(.84,0,0,118);text.Position=UDim2.new(.08,0,0,80)
        text.BackgroundColor3=Color3.fromRGB(25,23,26);text.TextColor3=Color3.fromRGB(255,209,174)
        text.TextWrapped=true;text.TextSize=15;text.Font=Enum.Font.GothamMedium
        text.Text=message:sub(1,350).."\nOpen F9 for details. Re-run after reporting the error.";text.Parent=screen
    end)
    if not ok then warn("[Rin Hub] Diagnostic display unavailable: "..tostring(reportError)) end
end
print("[Rin Hub V7.53] Starting...")
local success, startupError = xpcall(startRinHub, function(err)
    if debug and type(debug.traceback)=="function" then return debug.traceback(tostring(err),2) end
    return tostring(err)
end)
if not success then reportStartupFailure(startupError)
elseif not startup.ready then reportStartupFailure("Initialization ended before the menu was ready.") end
