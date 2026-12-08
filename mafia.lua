-- Kitty Hub X | Mafia Edition - standalone Roblox LocalScript
-- V17.16: last living Mafia highlight, stable survivor announcement and exact-role distinction.
-- V17.15: Witch departure and Mafia/Bodyguard slot reconciliation.
-- V17.14: same-night two-survivor Veil action reconciliation, fresh actor priority and poison-cloud evidence.
-- V17.13: Pallbearer-aware fresh Veil role evidence and two-survivor post-Omen deductions (experimental).
-- V17.12: gate Veil role inference on independently established faction ESP membership.
-- V17.11: rename visible voting observations to Eyeing; detection unchanged.
-- V17.10: isolate menu cursor fallback; hide pointer during P mouse release without overriding camera state.
-- V17.09: hide overhead theme titles and reclaim banner spacing; retain all cosmetic presets.
-- V17.08: ten selectable ESP cosmetic themes with preview, role palettes, banners, fonts and config persistence.
-- V17.07: living Veil role elimination using fresh ability observations and likely-role exclusions.
-- V17.06: experimental stab confirmation is notification-only; persistent overlay uses Mafia role label.
-- V17.05: responsive account identity footer, avatar alignment and padded overlay borders.
-- V17.04: single-candidate Witch Silence experiment; no inactivity or missing-source guesses.
-- V17.03: exclude No Scoper, Soviet EMP and Eagle 500KG from the perk encyclopedia.
-- V17.02: show native perk configuration captions and original card art.
-- V17.01: mark voting ESP as experimental and in testing.
-- V17.00: native replicated pointing positions, exact target matching, no head-direction vote guesses.
-- V16.99: Veil-prioritized haunt attribution, forgiving directional history and repeated-effect deduplication.
-- V16.98: silence speculative stab notifications; retain ESP and opt-in experimental event alerts.
-- V16.97: concise experimental stab ESP label; retain testing warnings in settings and notifications.
-- V16.96: opt-in experimental stab confirmations with separate round-scoped labels and explicit testing warning.
-- V16.95: experimental silence labels, broader attribute checks and conversation activity fallback.
-- V16.94: yield meeting cursor ownership to native right-mouse camera drag; retain idle cursor freedom.
-- V16.93: local spectator roster with automatic updates and client camera target selection.
-- V16.92: put the experimental Witch Silence toggle directly beneath Player ESP.
-- V16.91: unified mouse-look camera modes, smooth orbit and explicit authorized spectator selection.
-- V16.90: opt-in experimental silence tracking with discussion chat-source history and diagnostic counters.
-- V16.89: shared faction eligibility, incompatible-role exclusion, and unique recovery attribution.
-- V16.88: strengthen doctor recovery evidence with range, aim history, and distinct audio-correlated revives.
-- V16.87: distinct haunt evidence and directional lock-state evidence, with confidence labels.
-- V16.86: protect against verified immediate haunt effects and report observable Veil ability events without false actor attribution.
-- V16.85: suppress verified Terror screen and audio effects reversibly; retain native camera lifecycle.
-- V16.84: reversible client hallucination protection using the supplied effect module interfaces.
-- V16.83: distinguish verified printed card captions from descriptions; show original card artwork.
-- V16.82: show searchable short perk descriptions below every perk name, preserve full ability descriptions.
-- V16.81: restore role-specific day and night guidance alongside individual role summaries.
-- V16.80: phase-aware cursor ownership, meeting camera handoff and stale mouse-state protection.
-- V16.79: role-specific encyclopedia summaries and reversible Mirage visual-effect reduction.
-- V16.78: native orbital camera, freecam, and server-authorized spectator camera tools.
-- V16.77: bounded three-axis direct movement during combined flight and noclip; preserve normal flight and cleanup.
-- V16.76: explicit idempotent unload; isolate cleanup failures, remove orphan ESP and restore owned game settings.
-- V16.75: walking noclip collision maintenance and bounded horizontal wall-crossing fallback, independent of flight.
-- V16.74: remove native ballot popup entirely; retain overhead vote labels only.
-- V16.73: compact overhead voting observations, separate approximate totals from actual ballots; no Prism graphics.
-- V16.72: inset account identity footer, reserve padding, and keep faction borders unobstructed.
-- V16.71: hide unresolved Mafia faction text while retaining red highlights and existing role evidence.
-- V16.70: remove Prism pointing estimates and colored toggle outlines; retain native vote display and purple switches.
-- V16.69: preserve shared Bodyguard allowance and prevent last-Witch deductions while Bodyguard slots remain unresolved.
-- V16.68: distinguish Mafia faction from exact killer role; require stronger weapon actions and guard last-Witch deductions against roster loss.
-- V16.67: separate Janitor cleanup evidence from ordinary unlock audio, deduplicate correlated observations and improve evidence notices.
-- V16.66 Prism: visible pointing observations, distinct from native ballots; polished overlay cards.
-- V16.65: display known Mafia faction labels even when exact role is unavailable; clarify knife wound attribution.
-- V16.64: validate player-origin weapon effects and use native knife victim/possible attacker pairs.
-- V16.63: observe native public ballot updates, clarify unavailable counts and use named attributed attack alerts only.
-- V16.62: brighter ordinary-frame notifications, knife audio recognition and local flight rollback cleanup.
-- V16.61: customizable amethyst switches and explicit role-required feedback before return actions.
-- V16.60: concise Roles encyclopedia with only native objective summary and original description.
-- V16.59: UI polish, reusable ballot rows, bounded notices, stronger evidence lifecycle checks.
-- V16.58: live public ballot scoreboard, tied leaders, count deltas and lifecycle cleanup.
-- V16.57: distinguish knife impact from attacker inference; reject stale weapon evidence and unrelated targeted shots.
-- V16.56: premium switches, notification cards, ESP styling and Doctor recovery evidence.
-- V16.55: Janitor unlock/cleanup audio clues with shared cooldown and duplicate filtering.
-- V16.54: prioritize in-game role guidance, explicit version marker and scaled detail layout.
-- V16.53: restore every registered configuration setting, retry EMP initialization and verify saved profiles.
-- V16.52: native phase guidance for all roles; immediate local collision tracking and lifecycle cleanup.
-- V16.51: role-compatible recovery and lock clues, round-scoped cooldown and duplicate-event rejection.
-- V16.50: experimental observable chat restriction indicator with stability checks and recovery cleanup.
-- V16.49: shared Bodyguard slot accounting across Mafia, Veil and Town; joint faction deduction.
-- V16.48: distinguish generic Mafia membership from confirmed killer slots; account for Bodyguards.
-- V16.47: Mafia faction notifications and animated notification HUD.
-- V16.46: announce newly identified Veil members independently of local faction.
-- V16.45: separate Roles and Perks encyclopedias with individual search and clipboard copy.
-- V16.44: conservative knife-impact and close-range incapacitation notifications.
-- V16.43: faction-aware door and repeated poison clues, overhead silence status and configurable role highlight colors.
-- V16.42: Mafia lighting options, cursor release and automatic player silence labels.
-- V16.41: lifecycle and UI housekeeping; all V16.40 features and action timing retained.
-- V16.40: confirmation-based Doctor Heal Return and Mafia Stab Return; preserves V16.39 silence tracking.
-- No secondary network wrappers or service reinitialization. Run once per client.
local Players = game:GetService('Players')
local UIS = game:GetService('UserInputService')
local player = Players.LocalPlayer
assert(player, '[Kitty Mafia] Run in the client, not the server')
local pg = player:WaitForChild('PlayerGui')
local old = pg:FindFirstChild('KittyMafiaDashboard')
if old then old:Destroy() end
local oldNotices=pg:FindFirstChild('KittyMafiaNotifications');if oldNotices then oldNotices:Destroy() end
local oldBallots=pg:FindFirstChild('KittyMafiaPublicVotes');if oldBallots then oldBallots:Destroy() end
-- V15.9+ placed labels directly under PlayerGui. Remove only our exact legacy names.
for _,child in ipairs(pg:GetChildren()) do
 if ((child.Name=='KittyOverlayLabel' or child.Name=='KittyEMPMarker' or child.Name=='KittySilenceLabel') and child:IsA('BillboardGui')) or (child.Name=='KittyMafiaOverlay' and child:IsA('Folder')) then child:Destroy() end
end
for _,child in ipairs(workspace:GetChildren()) do
 if child.Name=='KittyMafiaLocalHighlights' and child:IsA('Folder') then child:Destroy() end
end
local function rgb(h) return Color3.fromRGB(tonumber(h:sub(1,2),16),tonumber(h:sub(3,4),16),tonumber(h:sub(5,6),16)) end
local function palette(a,b,c,d,e,f,g,h,i)
 return {shell=rgb(a),nav=rgb(b),surface=rgb(c),raised=rgb(d),line=rgb(e),ink=rgb(f),muted=rgb(g),accent=rgb(h),selected=rgb(i)}
end
local themes={
 Black=palette('000000','050505','090909','141414','383838','FFFFFF','A0A0A0','FFFFFF','252525'),
 Eclipse=palette('18121F','23192D','2D2238','3A2B46','52385E','FFEBF8','C7A7CB','FF7DC0','552D4F'),
 Pearl=palette('FFEEF7','F9DDF0','FFF9FD','F8E5F2','E0AFD3','582B4D','89597E','BE2D78','FFC3E3'),
 Midnight=palette('10131D','181E2C','202838','2A354A','3C506A','E9F4FF','A6B7CF','67B8FF','23476C'),
 Amethyst=palette('1C142B','291B40','33234B','45305F','64478A','F7EAFF','C6ADD9','BA8CFF','513476'),
 Emerald=palette('10251F','17382D','204638','2B5848','3E7460','E7FFF1','A2C9B5','64F3B1','285E4B'),
 Crimson=palette('241318','361B24','44242E','58303B','78414F','FFF0F1','D7A8AE','FF7286','743142'),
 Arctic=palette('E8F3FA','D8EAF5','F7FCFF','E1EFF8','B5D1E4','173B54','456A83','087DAE','B5E3F5'),
 Sunset=palette('2C1B20','3E272A','503232','65403A','8C594C','FFF1DF','DDB8A2','FFB06B','784833'),
 Ocean=palette('10252E','153642','1D4351','285563','3B7180','E8FAFF','A7CDD6','58E0EF','275C70'),
 Monochrome=palette('141414','202020','292929','383838','505050','F3F3F3','B9B9B9','D6D6D6','484848'),
 Gold=palette('211C13','30271A','3C3222','51432B','76623B','FFF5DC','D3BF93','F3C96C','67512B'),
 Sakura=palette('FFEAF0','F9DCE5','FFF7F9','FBE3EC','E8ADC1','682E46','9A516A','CC4777','F7BBD0'),
 Neon=palette('10121A','191C29','23273A','32384D','4C556A','F2FFF9','A6C5BD','A4FF72','345344'),
}
local order={'Black','Eclipse','Pearl','Midnight','Amethyst','Emerald','Crimson','Arctic','Sunset','Ocean','Monochrome','Gold','Sakura','Neon'}
local theme='Black';local overrides={};local p=table.clone(themes[theme]);local paints={};local strokes={};local connections={};local borderWidth=1;local zoom=1
local lifecycle={closed=false,cleanups={},owned=setmetatable({},{__mode='k'})}
local function onUnload(fn) table.insert(lifecycle.cleanups,fn) end
local function new(class,props,parent)
 assert(not lifecycle.closed,'Kitty Hub X is unloaded')
 local o=Instance.new(class);lifecycle.owned[o]=true
 for k,v in pairs(props or {}) do o[k]=v end;o.Parent=parent;return o
end
local function bind(signal,fn)
 local c=signal:Connect(function(...) if not lifecycle.closed then return fn(...) end end)
 if lifecycle.closed then c:Disconnect() else table.insert(connections,c) end
 return c
end
local function paint(o,prop,role) o[prop]=p[role];table.insert(paints,{o,prop,role}) end
local function round(o,n) new('UICorner',{CornerRadius=UDim.new(0,n)},o) end
local function outline(o) local s=new('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=borderWidth},o);paint(s,'Color','line');table.insert(strokes,s) end
local function frame(parent,pos,size,role,r) local o=new('Frame',{Position=pos,Size=size,BorderSizePixel=0},parent);paint(o,'BackgroundColor3',role);if r then round(o,r) end;return o end
local function label(parent,t,pos,size,role,sz,bold) local o=new('TextLabel',{Position=pos,Size=size,Text=t,TextSize=sz,Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},parent);paint(o,'TextColor3',role);return o end
local switchStyle={hex='A879FF',refreshers=setmetatable({},{__mode='k'})}
local function button(parent,t,pos,size,fn)
 local o=new('TextButton',{Position=pos,Size=size,Text=t,TextSize=12,Font=Enum.Font.GothamBold,BorderSizePixel=0,AutoButtonColor=true},parent)
 paint(o,'BackgroundColor3','raised');paint(o,'TextColor3','ink');round(o,8);bind(o.Activated,fn)
 if t=='' or t:match(': ON$') or t:match(': OFF$') or t:match('^ON%s*/') or t:match('^OFF%s*/') then
  local caption,track,knob,edge,glint,animation,lastState
  local function refreshSwitch()
   local value=o.Text
   local name,mode=value:match('^(.-): (O[NF]+)$')
   if not mode then mode=value:match('^(ON)%s*/') or value:match('^(OFF)%s*/');name=mode and (mode=='ON' and 'Enabled' or 'Disabled') end
   local valid=mode=='ON' or mode=='OFF'
   if not valid then
    if caption then caption.Visible=false;track.Visible=false;edge.Enabled=false;glint.Enabled=false;o.TextTransparency=0;o.AutoButtonColor=true end
    return
   end
   local on=mode=='ON'
   if not caption then
    caption=label(o,'',UDim2.fromOffset(11,0),UDim2.new(1,-66,1,0),'ink',12,true);caption.ZIndex=o.ZIndex+1
    track=new('Frame',{Position=UDim2.new(1,-49,.5,-10),Size=UDim2.fromOffset(39,20),BackgroundColor3=rgb('323440'),BorderSizePixel=0,ZIndex=o.ZIndex+1},o);round(track,10)
    knob=new('Frame',{Position=UDim2.fromOffset(3,3),Size=UDim2.fromOffset(14,14),BackgroundColor3=rgb('E2E6F0'),BorderSizePixel=0,ZIndex=o.ZIndex+2},track);round(knob,8)
    edge=new('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1,Transparency=.52,Color=rgb('687080')},o)
    glint=new('UIGradient',{Color=ColorSequence.new(rgb('FFFFFF'),rgb('C4C8D8')),Rotation=105},o)
   end
   caption.Visible=true;track.Visible=true;edge.Enabled=false;glint.Enabled=true;o.TextTransparency=1;caption.Text=name;caption.Active=false;track.Active=false;knob.Active=false
   local accent=rgb(switchStyle.hex)
   edge.Color=rgb('667080');edge.Transparency=.72
   o.AutoButtonColor=not on
   track.BackgroundColor3=on and accent:Lerp(rgb('171222'),.50) or rgb('383C49');knob.BackgroundColor3=on and accent:Lerp(rgb('FFFFFF'),.35) or rgb('BEC5D3')
   local target=UDim2.fromOffset(on and 22 or 3,3)
   if animation then animation:Cancel();animation=nil end
   if lastState~=nil and lastState~=on then
    animation=game:GetService('TweenService'):Create(knob,TweenInfo.new(.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=target});animation:Play()
   else knob.Position=target end
   lastState=on
  end
  switchStyle.refreshers[o]=refreshSwitch
  bind(o:GetPropertyChangedSignal('Text'),refreshSwitch);refreshSwitch()
 end
 return o
end
local gui=new('ScreenGui',{Name='KittyMafiaDashboard',Enabled=false,ResetOnSpawn=false,DisplayOrder=100,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)
local root=frame(gui,UDim2.fromScale(.5,.5),UDim2.fromOffset(820,590),'shell',18);root.AnchorPoint=Vector2.new(.5,.5);outline(root);root.ClipsDescendants=true
local scale=new('UIScale',{Scale=1},root)
local nav=frame(root,UDim2.fromOffset(10,10),UDim2.new(0,170,1,-20),'nav',14);outline(nav)
frame(nav,UDim2.fromOffset(12,10),UDim2.fromOffset(146,3),'accent',2)
label(nav,'Kitty Hub X',UDim2.fromOffset(14,24),UDim2.fromOffset(144,25),'ink',16,true)
label(nav,'MAFIA V17.16',UDim2.fromOffset(14,48),UDim2.fromOffset(144,20),'accent',11,true)
label(nav,'WORKSPACE',UDim2.fromOffset(14,81),UDim2.fromOffset(144,20),'muted',10,true)
local defs={{'ESP','Player overlays, Witch Silence and votes'},{'Disguises','Your collection and character previews'},{'Visuals','Visual settings'},{'Movement','Camera and movement controls'},{'Actions','Role shortcuts and player travel'},{'Identity','Optional account name and avatar'},{'Roles','Role encyclopedia and descriptions'},{'Perks','Perk encyclopedia and descriptions'},{'Customize','Color studio'},{'Config','Save, load and auto-load settings'},{'Interface','Menu preferences'}}
local tabs={};local selected='ESP';local cards={};local configHooks={};local searchUI={}
local refreshInventoryColors
local onDisguisesOpened
local onDisguisesHidden
local onMenuVisibility
local alive=true
local unloadHub
local cursorOwner={teleport=false,sync=nil}
local accountIdentityEnabled=false
local actionToast
local top=frame(root,UDim2.fromOffset(194,10),UDim2.new(1,-204,0,74),'surface',14);outline(top);top.Active=true
local title=label(top,'ESP',UDim2.fromOffset(15,7),UDim2.new(1,-110,0,32),'ink',24,true)
local sub=label(top,'Player and medkit overlays',UDim2.fromOffset(16,42),UDim2.new(1,-110,0,20),'muted',12)
do local closeButton=button(top,'×',UDim2.new(1,-44,0,15),UDim2.fromOffset(30,30),function() gui.Enabled=false end);closeButton.TextSize=20 end
button(top,'◎',UDim2.new(1,-80,0,15),UDim2.fromOffset(30,30),function() root.Position=UDim2.fromScale(.5,.5) end).TextSize=18
local scroll=new('ScrollingFrame',{Position=UDim2.fromOffset(194,96),Size=UDim2.new(1,-204,1,-138),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.fromOffset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=4,Active=true},root);paint(scroll,'ScrollBarImageColor3','accent')
new('UIListLayout',{Padding=UDim.new(0,9),SortOrder=Enum.SortOrder.LayoutOrder},scroll)
local footer=frame(root,UDim2.new(0,194,1,-34),UDim2.new(1,-204,0,24),'nav',7)
label(footer,'RIGHT SHIFT  /  MENU',UDim2.fromOffset(9,0),UDim2.new(1,-220,1,0),'muted',10)
local scaleLabel=label(footer,'100%',UDim2.new(1,-150,0,0),UDim2.fromOffset(50,24),'ink',11,true);scaleLabel.TextXAlignment=Enum.TextXAlignment.Center
local function fit()
 local camera=workspace.CurrentCamera;if not camera then return end;local v=camera.ViewportSize
 local z=math.max(.1,math.min(zoom,(v.X-24)/820,(v.Y-48)/590));scale.Scale=z;scaleLabel.Text=string.format('%d%%',math.floor(z*100+.5))
 local x=root.Position.X.Scale*v.X+root.Position.X.Offset;local y=root.Position.Y.Scale*v.Y+root.Position.Y.Offset
 root.Position=UDim2.fromOffset(math.clamp(x,410*z+10,math.max(410*z+10,v.X-410*z-10)),math.clamp(y,295*z+10,math.max(295*z+10,v.Y-295*z-25)))
end
button(footer,'−',UDim2.new(1,-180,0,0),UDim2.fromOffset(26,24),function() zoom=math.max(.6,zoom-.1);fit() end)
button(footer,'+',UDim2.new(1,-96,0,0),UDim2.fromOffset(26,24),function() zoom=math.min(1.4,zoom+.1);fit() end)
button(footer,'Reset',UDim2.new(1,-66,0,0),UDim2.fromOffset(60,24),function() zoom=1;fit() end)
local function card(tab,t,desc,height)
 local c=frame(scroll,UDim2.fromOffset(0,0),UDim2.new(1,-8,0,height),'surface',12);outline(c);c.LayoutOrder=#cards+1;table.insert(cards,{tab,c,t or '',desc or ''})
 if t and t~='' then label(c,t,UDim2.fromOffset(12,9),UDim2.new(1,-24,0,23),'ink',16,true) end
 if desc and desc~='' then label(c,desc,UDim2.fromOffset(12,34),UDim2.new(1,-24,0,20),'muted',12) end
 return c
end
local function selectTab(name,keepPosition)
 local previous=selected
 selected=name;title.Text=name;local total,count=0,0
 if searchUI.frame then searchUI.frame.Visible=name=='Search' end
 if name~='Search' and searchUI.box and searchUI.box.Text~='' then searchUI.box.Text='' end
 if previous=='Disguises' and name~='Disguises' and onDisguisesHidden then onDisguisesHidden() end
 for _,d in ipairs(defs) do if d[1]==name then sub.Text=d[2] end end
 for _,d in ipairs(cards) do local show=d[1]==name;d[2].Visible=show;if show then total+=d[2].Size.Y.Offset;count+=1 end end
 for k,b in pairs(tabs) do b.BackgroundColor3=p[k==name and 'selected' or 'nav'] end
 if name=='Search' and searchUI.frame then total=searchUI.frame.Size.Y.Offset;count=1 end
 scroll.CanvasSize=UDim2.fromOffset(0,total+math.max(0,count-1)*9+16);if not keepPosition then scroll.CanvasPosition=Vector2.zero end
 if name=='Disguises' and not keepPosition and onDisguisesOpened then onDisguisesOpened() end
end
for i,d in ipairs(defs) do local name=d[1];local b=button(nav,string.format('%02d    %s',i,name),UDim2.fromOffset(9,101+(i-1)*37),UDim2.fromOffset(152,32),function() selectTab(name) end);tabs[name]=b end
local badge=label(nav,'BLACK / UI ONLY',UDim2.new(0,14,1,-32),UDim2.fromOffset(142,20),'muted',10,true)
-- Movement controls: independent state, configurable keys, reversible local changes.
do
 local run=game:GetService('RunService')
 local guiService=game:GetService('GuiService')
 local state={fov=false,speed=false,fly=false,noclip=false,tp=false}
 local values={fov=90,speed=24,fly=45}
 local keys={}
 local names={fov='Field of view',speed='Walk speed',fly='Fly',noclip='Noclip',tp='Click teleport',heal='Doctor Heal Return',stab='Mafia Stab Return'}
 local order={'fov','speed','fly','noclip','tp'}
 local toggles,keyButtons={},{};local sliderRefresh={}
 local capture,sliderDrag=nil,nil
 local captureMouseRelease=nil
 local mouseKeys={[Enum.UserInputType.MouseButton1]=true,[Enum.UserInputType.MouseButton2]=true,[Enum.UserInputType.MouseButton3]=true}
 local mouseNames={[Enum.UserInputType.MouseButton1]='Mouse 1',[Enum.UserInputType.MouseButton2]='Mouse 2',[Enum.UserInputType.MouseButton3]='Mouse 3'}
 local function keyName(key) return mouseNames[key] or (key and key.Name) or 'Unbound' end
 local function inputKey(input)
  if mouseKeys[input.UserInputType] then return input.UserInputType end
  if input.UserInputType==Enum.UserInputType.Keyboard then return input.KeyCode end
  return nil
 end
 -- Capture clicks without also activating the menu controls underneath.
 local captureShield=new('TextButton',{Name='KeyCaptureShield',Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0,0),BackgroundTransparency=1,Text='',AutoButtonColor=false,Active=true,Visible=false,ZIndex=1000},gui)
 local cameraState,speedState,flightState=nil,nil,nil
 local collisions={}
 local flightCast=RaycastParams.new()
 flightCast.FilterType=Enum.RaycastFilterType.Exclude
 flightCast.RespectCanCollide=true
 flightCast.IgnoreWater=true
 local collisionCharacter=nil;local collisionParts={};local collisionHooks={}
 local noclipWalk={root=nil,position=nil,manual=false};local noclipCast=RaycastParams.new()
 noclipCast.FilterType=Enum.RaycastFilterType.Exclude;noclipCast.RespectCanCollide=true;noclipCast.IgnoreWater=true
 local stopped=false
 local actionFns={}
 local function character()
  local c=player.Character
  local h=c and c:FindFirstChildOfClass('Humanoid')
  local r=c and c:FindFirstChild('HumanoidRootPart')
  if not c or not h or not r or h.Health<=0 or player:GetAttribute('Dead')==true or player:GetAttribute('Downed')==true or c:GetAttribute('Downed')==true or player:GetAttribute('Detained')==true then return nil end
  return c,h,r
 end
 local function restoreFov()
  local s=cameraState;cameraState=nil
  if s and s.camera.Parent and s.camera.FieldOfView==s.applied then s.camera.FieldOfView=s.original end
 end
 local function restoreSpeed()
  local s=speedState;speedState=nil
  if s and s.h.Parent and s.h.WalkSpeed==s.applied then s.h.WalkSpeed=s.original end
 end
 local function clearFlightMomentum(r)
  if r and r.Parent and not r.Anchored then
   r.AssemblyLinearVelocity=Vector3.zero
   r.AssemblyAngularVelocity=Vector3.zero
  end
 end
 local function restoreFly()
  local s=flightState;flightState=nil
  if not s then return end
  local r,h=s.root,s.h
  -- Never change anchoring: retain the current position and clear momentum.
  if r.Parent and not r.Anchored then clearFlightMomentum(r) end
  if h.Parent and h.AutoRotate==false then h.AutoRotate=s.autoRotate end
  local _,currentH,currentR=character()
  if currentH==h and currentR==r and not r.Anchored and not h.SeatPart and not h.PlatformStand then
   local st=h:GetState()
   if st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Freefall or st==Enum.HumanoidStateType.Running then
    h:ChangeState(h.FloorMaterial==Enum.Material.Air and Enum.HumanoidStateType.Freefall or Enum.HumanoidStateType.Running)
   end
  end
  clearFlightMomentum(r)
 end
 local function restoreCollision()
  -- Restore local collision properties without moving the character to an old position.
  for _,hook in ipairs(collisionHooks) do hook:Disconnect() end;table.clear(collisionHooks)
  collisionCharacter=nil;noclipWalk.root=nil;noclipWalk.position=nil;noclipWalk.manual=false
  for _,conn in pairs(collisionParts) do conn:Disconnect() end;table.clear(collisionParts)
  for part,original in pairs(collisions) do if part.Parent and not part.CanCollide then part.CanCollide=original end end
  table.clear(collisions)
 end
 local function disablePartCollision(part)
  if not state.noclip or stopped or not alive or not collisionCharacter or player.Character~=collisionCharacter or not part:IsDescendantOf(collisionCharacter) then return end
  if part.CanCollide then
   if collisions[part]==nil then collisions[part]=true end
   part.CanCollide=false
  end
 end
 local function trackCollisionParts(c)
  if collisionCharacter==c then return end
  restoreCollision();collisionCharacter=c
  local function add(part)
   if not part:IsA('BasePart') or collisionParts[part] then return end
   collisionParts[part]=part:GetPropertyChangedSignal('CanCollide'):Connect(function()
    -- Only react to a change on a current, tracked local character part.
    if collisionParts[part] then disablePartCollision(part) end
   end)
   disablePartCollision(part)
  end
  for _,part in ipairs(c:GetDescendants()) do add(part) end
  collisionHooks[1]=c.DescendantAdded:Connect(add)
  collisionHooks[2]=c.DescendantRemoving:Connect(function(part)
   local conn=collisionParts[part];collisionParts[part]=nil
   if conn then conn:Disconnect() end
   local original=collisions[part];collisions[part]=nil
   if original~=nil and part.Parent and not part.CanCollide then part.CanCollide=original end
  end)
 end
 local function refresh(id)
  if toggles[id] then toggles[id].Text=state[id] and 'ON  /  Disable' or 'OFF  /  Enable' end
  if keyButtons[id] then keyButtons[id].Text=capture==id and 'Press key / mouse...' or ('Key: '..keyName(keys[id])) end
 end
 local function set(id,on)
  state[id]=on
  if id=='noclip' and on then local c=character();if c then trackCollisionParts(c) end end
  if id=='tp' then
   cursorOwner.teleport=on
   if cursorOwner.sync then cursorOwner.sync() end
  end
  if not on then
   if id=='fov' then restoreFov() elseif id=='speed' then restoreSpeed() elseif id=='fly' then restoreFly() elseif id=='noclip' then restoreCollision() end
  end
  refresh(id)
 end
 local function cancelCapture()
  local oldCapture=capture;capture=nil;if oldCapture then refresh(oldCapture) end
  captureShield.Visible=captureMouseRelease~=nil
 end
 local function beginCapture(id)
  cancelCapture();capture=id;captureShield.Visible=true;refresh(id)
 end
 local function captureNotice(message)
  if capture and keyButtons[capture] then keyButtons[capture].Text=message end
 end
 local function slider(parent,id,minimum,maximum,suffix)
  local valueLabel=label(parent,'',UDim2.fromOffset(12,91),UDim2.new(1,-24,0,20),'ink',12,true)
  local track=frame(parent,UDim2.fromOffset(16,121),UDim2.new(1,-32,0,8),'raised',4)
  local fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  local thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(17,17),'accent',9);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.fromOffset(8,110),Size=UDim2.new(1,-16,0,31),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},parent)
  local function update()
   local ratio=(values[id]-minimum)/(maximum-minimum)
   valueLabel.Text=string.format('%s: %d%s',names[id],values[id],suffix)
   fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function change(x)
   if track.AbsoluteSize.X<=0 then return end
   values[id]=math.floor(minimum+math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)*(maximum-minimum)+.5)
   update()
   if id~='fly' then set(id,true) end
  end
  bind(hit.InputBegan,function(input)
   if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then sliderDrag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X) end
  end)
  sliderRefresh[id]=update;update()
 end
 local descriptions={fov='Camera field of view. Drag to apply immediately.',speed='Local humanoid speed. Drag to apply immediately.',fly='WASD to move, Space up, Left Control down.',noclip='Disables local character collisions; assists walking through obstructing walls.',tp='Click a surface. If Mouse 1 is bound, hold Left Shift and click.'}
 for _,id in ipairs(order) do
  local feature=id
  local c=card('Movement',names[feature],descriptions[feature],values[feature] and 151 or 94)
  toggles[feature]=button(c,'',UDim2.fromOffset(12,57),feature=='fov' and UDim2.new(1,-24,0,29) or UDim2.new(.5,-18,0,29),function() set(feature,not state[feature]) end)
  if feature~='fov' then keyButtons[feature]=button(c,'',UDim2.new(.5,6,0,57),UDim2.new(.5,-18,0,29),function() beginCapture(feature) end) end
  refresh(feature)
  if feature=='fov' then slider(c,feature,40,120,'°') elseif feature=='speed' then slider(c,feature,8,80,' studs/s') elseif feature=='fly' then slider(c,feature,10,120,' studs/s') end
 end
 local function endDrag() sliderDrag=nil;scroll.ScrollingEnabled=true end
 bind(UIS.InputChanged,function(input)
  if sliderDrag and (input==sliderDrag.input or (sliderDrag.input.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then sliderDrag.change(input.Position.X) end
 end)
 bind(UIS.InputEnded,function(input) if sliderDrag and (input==sliderDrag.input or input.UserInputType==Enum.UserInputType.MouseButton1) then endDrag() end end)
 bind(UIS.InputEnded,function(input)
  if captureMouseRelease and input.UserInputType==captureMouseRelease then
   captureMouseRelease=nil
   captureShield.Visible=capture~=nil
  end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function() if not gui.Enabled then captureMouseRelease=nil;cancelCapture();endDrag() end end)
 local function teleport()
  local c,h,r=character();local cam=workspace.CurrentCamera;if not c or not cam then return end
  local mouse=UIS:GetMouseLocation();local inset=guiService:GetGuiInset()
  local ray=cam:ViewportPointToRay(mouse.X-inset.X,mouse.Y-inset.Y)
  local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude;params.FilterDescendantsInstances={c};params.IgnoreWater=true;params.RespectCanCollide=true
  local hit=workspace:Raycast(ray.Origin,ray.Direction*1000,params)
  if not hit then return end
  local offset=math.max(3,h.HipHeight+r.Size.Y/2)
  local dest=hit.Position+hit.Normal*offset
  r.AssemblyLinearVelocity=Vector3.zero;r.AssemblyAngularVelocity=Vector3.zero
  c:PivotTo(CFrame.new(dest)*(c:GetPivot()-c:GetPivot().Position))
 end

 -- Role actions and player selector share the movement key registry.
 local rs=game:GetService('ReplicatedStorage')
 local selectedUserId=nil
 local currentAction=nil
 local function getTarget(plr,downed)
  if not plr or plr==player or plr.Parent~=Players then return nil end
  local c=plr.Character;local h=c and c:FindFirstChildOfClass('Humanoid');local r=c and c:FindFirstChild('HumanoidRootPart')
  if not c or not h or not r or not c:IsDescendantOf(workspace) or h.Health<=0 or c:GetAttribute('Dead') or plr:GetAttribute('Dead') then return nil end
  local isDown=c:GetAttribute('Downed')==true or plr:GetAttribute('Downed')==true
  if downed~=nil and isDown~=downed then return nil end
  return c,r
 end
 local statusCard=card('Actions','Action status','',76)
 local actionStatus=label(statusCard,'Ready. Choose a target or assign a shortcut.',UDim2.fromOffset(12,35),UDim2.new(1,-24,0,30),'muted',12)
 local function notify(t) if alive then actionStatus.Text=t end end
 local function nativeContext(expected)
  local controllers=rs:FindFirstChild('client') and rs.client:FindFirstChild('controllers')
  local rc=controllers and controllers:FindFirstChild('roleController')
  if not rc then return nil,'Role controller unavailable.' end
  local services=require(rs.shared.utilities.serviceUtil)
  local gs=services.service('gameService')
  local own=require(rc).getCurrentRole()
  local title=expected=='doctor' and 'Doctor' or 'Mafia'
  if type(own)~='string' or string.lower(own)~=expected then return nil,'You must be '..title..' to use this action.' end
  if gs.gameStarted:get()~=true or gs.gamePhase:get()~='Night' then return nil,'Available during an active night only.' end
  local roles=rc:FindFirstChild('roles');local module=roles and roles:FindFirstChild(expected)
  if not module or not module:IsA('ModuleScript') then return nil,'Native role module unavailable.' end
  return require(module)
 end
 local function clearTrip(trip)
  if currentAction~=trip then return end
  currentAction=nil
  if trip.moved and trip.char and player.Character==trip.char and trip.char.Parent and trip.root.Parent and not trip.char:GetAttribute('Dead') and not player:GetAttribute('Dead') then
   pcall(function() trip.char:PivotTo(trip.origin);trip.root.AssemblyLinearVelocity=Vector3.zero;trip.root.AssemblyAngularVelocity=Vector3.zero end)
  end
 end
 local function nearestDowned()
  local c,h,r=character();if not c then return nil end
  local best,dist=nil,math.huge
  for _,plr in ipairs(Players:GetPlayers()) do
   local tc,tr=getTarget(plr,true)
   if tc then local d=(tr.Position-r.Position).Magnitude;if d<dist then best,dist=plr,d end end
  end
  return best
 end
 local function hoveredPlayer()
  local c=character();local cam=workspace.CurrentCamera;if not c or not cam then return nil end
  local mouse=UIS:GetMouseLocation();local inset=guiService:GetGuiInset()
  local ray=cam:ViewportPointToRay(mouse.X-inset.X,mouse.Y-inset.Y)
  local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude;params.FilterDescendantsInstances={c};params.IgnoreWater=true
  local hit=workspace:Raycast(ray.Origin,ray.Direction*1000,params);local inst=hit and hit.Instance
  while inst and inst~=workspace do
   if inst:IsA('Model') then local plr=Players:GetPlayerFromCharacter(inst);if plr then return plr end end
   inst=inst.Parent
  end
 end
 local function runRoleAction(role,target)
  if stopped or not alive or currentAction then notify('An action is already running.');return end
  -- Fail closed before movement if the local role cannot be verified.
  local checked,ctrl,reason=pcall(nativeContext,role)
  if stopped or not alive then return end
  if not checked or not ctrl then
   local message=checked and (reason or 'Role unavailable.') or 'Unable to verify your current role.'
   notify(message);if actionToast then actionToast(role,message,true) end;return
  end
  if currentAction then return end
  local c,h,r=character();if not c or r.Anchored or state.fly then notify('Stand normally and disable Fly first.');return end
  local tc,tr=getTarget(target,role=='doctor');if not tc then
   local message=role=='doctor' and 'No eligible downed players.' or 'Choose a living target.'
   notify(message)
   if actionToast then actionToast(role,message,true) end
   return
  end
  local trip={char=c,root=r,origin=c:GetPivot()};currentAction=trip
  task.spawn(function()
   local ok,result=pcall(function()
    local ctrl,reason=nativeContext(role);if not ctrl then if actionToast then actionToast(role,reason,true) end;return reason end
    local fn=role=='doctor' and ctrl.handledoctorHeal or ctrl.handleMafiaStab
    if type(fn)~='function' or type(ctrl.setTargetCharacter)~='function' then return 'Native action unavailable.' end
    if stopped or not alive or currentAction~=trip or player.Character~=c then return 'Cancelled.' end
    local fresh,rootPart=getTarget(target,role=='doctor');if fresh~=tc then return 'Target changed.' end
    local offset=role=='doctor' and Vector3.new(0,-3.4,0) or (-rootPart.CFrame.LookVector*2.5)
    trip.moved=true;c:PivotTo(CFrame.new(rootPart.Position+offset)*(trip.origin-trip.origin.Position));r.AssemblyLinearVelocity=Vector3.zero;r.AssemblyAngularVelocity=Vector3.zero
    task.wait(role=='mafia' and .18 or .12)
    if stopped or not alive or currentAction~=trip or not character() or getTarget(target,role=='doctor')~=tc then return 'Cancelled.' end
    local stillAllowed,why=nativeContext(role);if not stillAllowed then if actionToast then actionToast(role,why,true) end;return why end
    if stopped or not alive or currentAction~=trip or player.Character~=c then return 'Cancelled.' end
    if role=='doctor' then ctrl.setTargetCharacter(tc) else
     if tc:GetAttribute('Ragdolled')==true then return 'Target is ragdolled.' end
     local config=require(rs.shared.configurations.roles).mafia
     if (c:GetPivot().Position-tc:GetPivot().Position).Magnitude>config.maxKnifeDistance then return 'Target moved out of knife range.' end
     ctrl.setTargetCharacter(tc,true)
    end
    -- Input acceptance alone is not proof that the action succeeded.
    -- Capture the original target state immediately before submission.
    local targetHumanoid=tc:FindFirstChildOfClass('Humanoid')
    if not targetHumanoid then return 'Target humanoid unavailable.' end
    local function targetState()
     local dead=tc:GetAttribute('Dead')==true or target:GetAttribute('Dead')==true or targetHumanoid.Health<=0
     local downed=tc:GetAttribute('Downed')==true or target:GetAttribute('Downed')==true
     return dead,downed
    end
    local wasDead,wasDowned=targetState()
    if wasDead or wasDowned~=(role=='doctor') then return 'Target state changed before action.' end
    local result=fn(role=='doctor' and 'heal' or 'stab',Enum.UserInputState.Begin)
    if stopped or not alive or currentAction~=trip or player.Character~=c then return 'Cancelled.' end
    if result~=Enum.ContextActionResult.Sink then return 'Native '..(role=='doctor' and 'heal' or 'stab')..' did not accept target.' end
    -- Return on the first replicated outcome rather than on a fixed delay.
    -- Allow extra time for replication under latency; never resubmit blindly.
    local untilAt=os.clock()+2.5
    repeat
     if stopped or not alive or currentAction~=trip or player.Character~=c or not character() then return 'Cancelled.' end
     if target.Character~=tc or target.Parent~=Players or targetHumanoid.Parent~=tc then return 'Target changed; action unconfirmed.' end
     local dead,downed=targetState()
     if role=='doctor' then
      if dead then return 'Patient died; heal unconfirmed.' end
      if wasDowned and not downed then return 'Patient recovered; returned.' end
     elseif not wasDowned and (downed or dead) then
      return 'Target downed/dead; returned.'
     end
     run.Heartbeat:Wait()
    until os.clock()>=untilAt
    return (role=='doctor' and 'Heal' or 'Stab')..' not confirmed; returned.'
   end)
   -- A watchdog or character change may have already cancelled this trip.
   if currentAction~=trip then return end
   clearTrip(trip)
   notify(ok and result or ('Action failed: '..tostring(result)))
  end)
  task.delay(6,function() if currentAction==trip then clearTrip(trip);notify('Action timed out; returned unconfirmed.') end end)
 end
 actionFns.heal=function() runRoleAction('doctor',nearestDowned()) end
 actionFns.stab=function() runRoleAction('mafia',hoveredPlayer()) end
 local function actionKeyCard(id,titleText,act)
  local c=card('Actions',titleText,nil,76)
  keyButtons[id]=button(c,'',UDim2.fromOffset(12,37),UDim2.new(.5,-18,0,30),function() beginCapture(id);notify('Press a key or mouse button. Backspace clears; Escape cancels.') end)
  button(c,id=='heal' and 'Rescue nearest' or 'Stab selected',UDim2.new(.5,6,0,37),UDim2.new(.5,-18,0,30),act)
  refresh(id)
 end
 actionKeyCard('heal','Doctor Heal Return',actionFns.heal)
 actionKeyCard('stab','Mafia Stab Return',function() runRoleAction('mafia',selectedUserId and Players:GetPlayerByUserId(selectedUserId)) end)
 local targetCard=card('Actions','Player selector','Used by Stab selected and Teleport to player.',132)
 local dropdown=nil;local listOpen=false
 local list=new('ScrollingFrame',{Position=UDim2.fromOffset(12,87),Size=UDim2.new(1,-24,0,152),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,CanvasSize=UDim2.fromOffset(0,0),Visible=false},targetCard)
 local rows={}
 new('UIListLayout',{Padding=UDim.new(0,3),SortOrder=Enum.SortOrder.LayoutOrder},list)
 local travel
 local function disguiseName(plr)
  local name=plr:GetAttribute('DisguiseName');local c=plr.Character
  if type(name)~='string' or name=='' then name=c and c:GetAttribute('DisguiseName') end
  if type(name)~='string' or name=='' then name=plr.DisplayName end
  return name
 end
 local function updateDropdown()
  local plr=selectedUserId and Players:GetPlayerByUserId(selectedUserId)
  if not plr then selectedUserId=nil end
  if dropdown then dropdown.Text=(plr and disguiseName(plr) or 'Choose a player')..(listOpen and '  ▲' or '  ▼') end
 end
 local function setListOpen(open)
  listOpen=open;list.Visible=open;targetCard.Size=UDim2.new(1,-8,0,open and 290 or 132)
  if travel then travel.Position=UDim2.fromOffset(12,open and 248 or 92) end
  updateDropdown();if selected=='Actions' then selectTab('Actions',true) end
 end
 local function rebuildList()
  for _,o in ipairs(rows) do o:Destroy() end;table.clear(rows)
  local all=Players:GetPlayers();table.sort(all,function(a,b) return disguiseName(a):lower()<disguiseName(b):lower() end)
  local count=0
  for _,plr in ipairs(all) do if plr~=player then
   count+=1;local uid=plr.UserId
   local row=new('TextButton',{Size=UDim2.new(1,-5,0,28),Text=disguiseName(plr),TextSize=12,Font=Enum.Font.Gotham,BorderSizePixel=0,LayoutOrder=count,BackgroundColor3=p.raised,TextColor3=p.ink},list);round(row,6);table.insert(rows,row)
   row.Activated:Connect(function() selectedUserId=uid;setListOpen(false) end)
  end end
  list.CanvasSize=UDim2.fromOffset(0,count*31)
  updateDropdown()
 end
 dropdown=button(targetCard,'Choose a player  ▼',UDim2.fromOffset(12,57),UDim2.new(1,-24,0,29),function() if not listOpen then rebuildList() end;setListOpen(not listOpen) end)
 travel=button(targetCard,'Teleport to player',UDim2.fromOffset(12,92),UDim2.new(1,-24,0,29),function()
  if currentAction or state.fly then notify('Finish the current action and disable Fly first.');return end
  local c,h,r=character();local target=selectedUserId and Players:GetPlayerByUserId(selectedUserId);local tc,tr=getTarget(target,nil)
  if not c or not tc or r.Anchored then notify('Choose a valid player while alive.');return end
  local pos=tr.Position+tr.CFrame.RightVector*4+Vector3.new(0,1,0)
  c:PivotTo(CFrame.new(pos)*(c:GetPivot()-c:GetPivot().Position));r.AssemblyLinearVelocity=Vector3.zero;r.AssemblyAngularVelocity=Vector3.zero
  notify('Teleported to '..disguiseName(target)..'.')
 end)
 bind(Players.PlayerAdded,function() if listOpen then rebuildList() end end)
 bind(Players.PlayerRemoving,function(plr) if selectedUserId==plr.UserId then selectedUserId=nil end;task.defer(function() if alive then if listOpen then rebuildList() else updateDropdown() end end end) end)
 bind(player.CharacterRemoving,function() if currentAction then clearTrip(currentAction) end end)
 onUnload(function() if currentAction then clearTrip(currentAction) end end)
 bind(UIS.InputBegan,function(input,processed)
  if stopped then return end
  local key=inputKey(input)
  if not key then return end
  local isMouse=mouseKeys[key]==true
  if capture then
   if not isMouse then
    if key==Enum.KeyCode.Escape then cancelCapture();return end
    if key==Enum.KeyCode.Backspace then keys[capture]=nil;cancelCapture();return end
    if key==Enum.KeyCode.Unknown or key==Enum.KeyCode.RightShift or key==Enum.KeyCode.W or key==Enum.KeyCode.A or key==Enum.KeyCode.S or key==Enum.KeyCode.D or key==Enum.KeyCode.Space or key==Enum.KeyCode.LeftControl then captureNotice('Reserved - try another');return end
   end
   for id,k in pairs(keys) do
    local shared=(id=='fly' and capture=='noclip') or (id=='noclip' and capture=='fly')
    if id~=capture and k==key and not shared then captureNotice('Already bound - try another');return end
   end
   keys[capture]=key
   if isMouse then captureMouseRelease=key end
   cancelCapture();return
  end
  if UIS:GetFocusedTextBox() or guiService.MenuIsOpen then return end
  -- Mouse shortcuts never activate while interacting with our menu.
  if isMouse and gui.Enabled then return end
  -- Reserve Shift+left click for a destination when left click is a shortcut.
  if key==Enum.UserInputType.MouseButton1 and state.tp and not currentAction and not gui.Enabled and UIS:IsKeyDown(Enum.KeyCode.LeftShift) then
   teleport();return
  end
  if keys.fly==key and keys.noclip==key then
   local enable=not (state.fly and state.noclip)
   set('fly',enable);set('noclip',enable);return
  end
  for _,id in ipairs(order) do
   if keys[id]==key then set(id,not state[id]);return end
  end
  if gui.Enabled then return end
  for id,action in pairs(actionFns) do
   if keys[id]==key then
    if isMouse or not processed then action() end
    return
   end
  end
  if key==Enum.UserInputType.MouseButton1 and not processed and state.tp and not currentAction then teleport() end
 end)
 local function resetMovement()
  for _,id in ipairs({'speed','fly','noclip','tp'}) do set(id,false) end
 end
 bind(player.CharacterRemoving,resetMovement)
 bind(player.CharacterAdded,resetMovement)
 local function render()
  if stopped or not alive then return end
  if state.fov then
   local camera=workspace.CurrentCamera
   if cameraState and cameraState.camera~=camera then restoreFov() end
   if camera then
    if not cameraState then cameraState={camera=camera,original=camera.FieldOfView} elseif camera.FieldOfView~=cameraState.applied then cameraState.original=camera.FieldOfView end
    if camera.FieldOfView~=values.fov then camera.FieldOfView=values.fov end;cameraState.applied=values.fov
   end
  end
 end
 local step='KittyMafiaMovementFOV'
 run:BindToRenderStep(step,Enum.RenderPriority.Last.Value+2,render)
 bind(run.PreSimulation,function(dt)
  if stopped or not alive then return end
  if not (state.speed or state.fly or state.noclip or state.tp) then return end
  local c,h,r=character()
  if not c then if state.speed or state.fly or state.noclip or state.tp then resetMovement() end;return end
  if state.speed then
   if speedState and speedState.h~=h then restoreSpeed() end
   if not speedState then speedState={h=h,original=h.WalkSpeed} elseif h.WalkSpeed~=speedState.applied then speedState.original=h.WalkSpeed end
   if h.WalkSpeed~=values.speed then h.WalkSpeed=values.speed end;speedState.applied=values.speed
  end
  if state.noclip then
   trackCollisionParts(c)
   for part in pairs(collisionParts) do disablePartCollision(part) end
   -- The humanoid may still block movement against terrain or a wall even when
   -- every local character part is noncollidable. Assist only walking, never flight.
   if not state.fly and not r.Anchored and not h.SeatPart and not h.PlatformStand and not gui.Enabled and not guiService.MenuIsOpen and not UIS:GetFocusedTextBox() then
    local st=h:GetState()
    local valid=st~=Enum.HumanoidStateType.Ragdoll and st~=Enum.HumanoidStateType.FallingDown and st~=Enum.HumanoidStateType.Physics and st~=Enum.HumanoidStateType.Dead
    local move=Vector3.new(h.MoveDirection.X,0,h.MoveDirection.Z)
    local stepDt=math.clamp(dt or 1/60,0,.05)
    if valid and move.Magnitude>.01 and stepDt>0 and h.WalkSpeed>0 then
     local direction=move.Unit
     local amount=math.min(h.WalkSpeed*math.min(move.Magnitude,1)*stepDt,3)
     local prior=noclipWalk.root==r and noclipWalk.position or nil
     local progress=prior and (r.Position-prior):Dot(direction) or amount
     noclipCast.FilterDescendantsInstances={c};noclipCast.CollisionGroup=r.CollisionGroup
     local hit=workspace:Raycast(r.Position,direction*(math.max(r.Size.X,r.Size.Z)*.5+amount+.2),noclipCast)
     local wall=hit and math.abs(hit.Normal.Y)<.55
     local stalled=prior and progress<amount*.25
     if (wall or noclipWalk.manual) and stalled then
      -- No vertical displacement, no stored destination, and no changes to fly.
      -- Reset manual carry as soon as movement is no longer blocked.
      r.CFrame=r.CFrame+direction*amount
      local v=r.AssemblyLinearVelocity
      r.AssemblyLinearVelocity=Vector3.new(0,v.Y,0)
      noclipWalk.manual=wall==true
     else
      noclipWalk.manual=wall==true
     end
     noclipWalk.root=r;noclipWalk.position=r.Position
    else noclipWalk.root=nil;noclipWalk.position=nil;noclipWalk.manual=false end
   else noclipWalk.root=nil;noclipWalk.position=nil;noclipWalk.manual=false end
  end
  if state.fly then
   if flightState and flightState.root~=r then restoreFly() end
   if h.SeatPart or h.PlatformStand or h:GetState()==Enum.HumanoidStateType.Ragdoll or h:GetState()==Enum.HumanoidStateType.FallingDown then set('fly',false);return end
   if not flightState then
    if r.Anchored then set('fly',false);return end
    local facing=Vector3.new(r.CFrame.LookVector.X,0,r.CFrame.LookVector.Z)
    if facing.Magnitude<.001 then facing=Vector3.new(0,0,-1) else facing=facing.Unit end
    clearFlightMomentum(r)
    flightState={root=r,h=h,autoRotate=h.AutoRotate,facing=facing}
    h.AutoRotate=false
    r.CFrame=CFrame.lookAt(r.Position,r.Position+facing)
   elseif r.Anchored then
    -- Respect external anchoring and stop flight.
    set('fly',false);return
   end
   local direction=Vector3.zero;local camera=workspace.CurrentCamera
   if camera and lifecycle.cameraMode~='free' and lifecycle.cameraMode~='spectate' and not gui.Enabled and not guiService.MenuIsOpen and not UIS:GetFocusedTextBox() then
    local cf=camera.CFrame
    if UIS:IsKeyDown(Enum.KeyCode.W) then direction=direction+cf.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then direction=direction-cf.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then direction=direction+cf.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then direction=direction-cf.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then direction=direction+Vector3.yAxis end
    if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then direction=direction-Vector3.yAxis end
   end
   -- Direct input: full selected speed on press, zero displacement on release.
   -- No stored velocity, easing, acceleration or deceleration.
   local stepDt=math.clamp(dt or 1/60,0,.05)
   local displacement=direction.Magnitude>.001 and direction.Unit*values.fly*stepDt or Vector3.zero
   -- Unanchored movement: direct velocity, no force objects and no stored momentum.
   if not state.noclip and displacement.Magnitude>.001 then
    flightCast.FilterDescendantsInstances={c};flightCast.CollisionGroup=r.CollisionGroup
    local below=math.max(r.Size.Y/2+h.HipHeight-.25,r.Size.Y*1.15)
    local above=r.Size.Y*1.15
    local castSize=Vector3.new(math.max(.5,r.Size.X*.9),math.max(.5,below+above-.18),math.max(.5,r.Size.Z*.9))
    local castCF=CFrame.new(r.Position+Vector3.new(0,(above-below)/2,0))
    local hit=workspace:Blockcast(castCF,castSize,displacement+displacement.Unit*.08,flightCast)
    if hit then
     displacement=displacement.Unit*math.clamp(hit.Distance-.08,0,displacement.Magnitude)
    end
   end
   local facing=flightState.facing
   if r.CFrame.UpVector.Y<.999 or r.CFrame.LookVector:Dot(facing)<.999 then
    r.CFrame=CFrame.lookAt(r.Position,r.Position+facing)
   end
   r.AssemblyAngularVelocity=Vector3.zero
   if state.noclip then
    -- Combined mode moves the current rig directly along the selected three-axis input.
    -- Do not apply the same displacement as velocity a second time.
    if displacement.Magnitude>.001 then c:PivotTo(c:GetPivot()+displacement) end
    r.AssemblyLinearVelocity=Vector3.new(0,workspace.Gravity*stepDt*.5,0)
   else
    -- Preserve the normal collision-aware flight path.
    local velocity=stepDt>0 and displacement/stepDt or Vector3.zero
    r.AssemblyLinearVelocity=velocity+Vector3.new(0,workspace.Gravity*stepDt*.5,0)
   end
  end
 end)
 configHooks.movement={
  get=function()
   local encoded={};for id,key in pairs(keys) do encoded[id]={kind=mouseKeys[key] and 'mouse' or 'keyboard',name=key.Name} end
   return {values=table.clone(values),keys=encoded,fov=state.fov}
  end,
  apply=function(data)
   if type(data)~='table' then return end
   local limits={fov={40,120},speed={8,80},fly={10,120}}
   if type(data.values)=='table' then for id,range in pairs(limits) do local v=data.values[id];if type(v)=='number' and v==v then values[id]=math.floor(math.clamp(v,range[1],range[2])+.5);sliderRefresh[id]() end end end
   if type(data.keys)=='table' then
    cancelCapture();table.clear(keys)
    local used={}
    for _,id in ipairs({'speed','fly','noclip','tp','heal','stab'}) do
     local entry=data.keys[id];local key=nil
     if type(entry)=='table' and type(entry.name)=='string' then
      local ok,item=pcall(function() return (entry.kind=='mouse' and Enum.UserInputType or Enum.KeyCode)[entry.name] end)
      if ok and item and ((entry.kind=='mouse' and mouseKeys[item]) or (entry.kind=='keyboard' and item~=Enum.KeyCode.Unknown and item~=Enum.KeyCode.Escape and item~=Enum.KeyCode.Backspace and item~=Enum.KeyCode.RightShift and item~=Enum.KeyCode.W and item~=Enum.KeyCode.A and item~=Enum.KeyCode.S and item~=Enum.KeyCode.D and item~=Enum.KeyCode.Space and item~=Enum.KeyCode.LeftControl)) then key=item end
     end
     if key and (not used[key] or (id=='noclip' and used[key]=='fly')) then keys[id]=key;used[key]=id end
     refresh(id)
    end
   end
   -- Never arm movement/role actions automatically on profile load.
   for _,id in ipairs({'speed','fly','noclip','tp'}) do set(id,false) end
   if type(data.fov)=='boolean' then set('fov',data.fov) end
  end}
 onUnload(function()
  stopped=true;run:UnbindFromRenderStep(step);sliderDrag=nil;capture=nil
  for _,restore in ipairs({restoreFov,restoreSpeed,restoreFly,restoreCollision}) do pcall(restore) end
 end)
end

card('Interface','Menu controls','Right Shift opens or closes the menu. Drag the header to move it.',94)
card('Interface','Scale','Use the permanent footer controls to resize or reset the menu.',86)
local unloadCard=card('Interface','Unload','Disconnect menu listeners and restore its visual setting.',100)
button(unloadCard,'Unload Kitty Hub X',UDim2.fromOffset(12,57),UDim2.new(1,-24,0,32),function() if unloadHub then unloadHub(true) else gui:Destroy() end end)
-- Personal collection: use the same read-only observer as DisguisesProvider.
local RS=game:GetService('ReplicatedStorage')
-- Optional visual setting for this project's installed client interface.
local empEnabled=false
local empController=nil
local empBusy=false
local empCard=card('Visuals',nil,nil,56);cards[#cards][3]='EMP-Proof'
local empButton
local empAssist={connection=nil,saved=nil,bus=nil,lighting=game:GetService('Lighting')}
function empAssist.restore()
 local saved=empAssist.saved;empAssist.saved=nil
 if saved then
  for key,entry in pairs(saved) do
   if empAssist.lighting[key]==entry.applied then empAssist.lighting[key]=entry.original end
  end
 end
end
function empAssist.stop()
 if empAssist.connection then empAssist.connection:Disconnect();empAssist.connection=nil end
 empAssist.restore()
end
function empAssist.start()
 if empAssist.connection then return end
 local client=RS:FindFirstChild('client');local modules=client and client:FindFirstChild('modules')
 local module=modules and modules:FindFirstChild('empBlackoutBus')
 if not module then return end
 local ok,bus=pcall(require,module)
 if not ok or type(bus)~='table' or type(bus.get)~='function' then return end
 empAssist.bus=bus
 local floor=Color3.fromRGB(150,150,150)
 local desired={Ambient=floor,OutdoorAmbient=floor,Brightness=2}
 empAssist.connection=game:GetService('RunService').Heartbeat:Connect(function()
  if not alive or not empEnabled or empAssist.fullbright then empAssist.restore();return end
  local success,blackout=pcall(bus.get)
  if not success or not blackout then empAssist.restore();return end
  local lighting=empAssist.lighting
  if not empAssist.saved then empAssist.saved={} end
  for key,value in pairs(desired) do
   local current=lighting[key];local previous=empAssist.saved[key]
   if previous and current~=previous.applied then previous.original=current end
   if typeof(value)=='Color3' then
    value=Color3.new(math.max(current.R,value.R),math.max(current.G,value.G),math.max(current.B,value.B))
   else value=math.max(current,value) end
   if not previous then previous={original=current,applied=value};empAssist.saved[key]=previous end
   previous.applied=value
   if current~=value then lighting[key]=value end
  end
 end)
end
local function setEmpEnabled(value)
 if not alive or empBusy then return false end
 if value==empEnabled then
  if value and not empAssist.connection then empAssist.start() end
  return true
 end
 empBusy=true
 empButton.Text='EMP-Proof: ...'
 local ok,err=pcall(function()
  if not empController then
   local client=RS:FindFirstChild('client')
   local controllers=client and client:FindFirstChild('controllers')
   local module=controllers and controllers:FindFirstChild('nightVisionController')
   assert(module and module:IsA('ModuleScript'),'Night vision controller unavailable in this place')
   local controller=require(module)
   assert(type(controller)=='table' and type(controller.setExposureSuspended)=='function','Exposure suspension API unavailable')
   empController=controller
  end
  if not alive then return end
  empController.setExposureSuspended(value)
 end)
 empBusy=false
 if not alive then return false end
 if ok then
  empEnabled=value
  if value then empAssist.start() else empAssist.stop() end
  empButton.Text=value and 'EMP-Proof: ON' or 'EMP-Proof: OFF'
 else
  empButton.Text=empEnabled and 'EMP-Proof: ON' or 'EMP-Proof: OFF'
  warn('[Kitty Mafia] EMP visual setting: '..tostring(err))
 end
 return ok and empEnabled==value
end
empButton=button(empCard,'EMP-Proof: OFF',UDim2.fromOffset(10,10),UDim2.new(1,-20,0,36),function()
 setEmpEnabled(not empEnabled)
end)
local function releaseEmpSetting()
 empAssist.stop()
 if empEnabled and empController then
  pcall(empController.setExposureSuspended,false)
  empEnabled=false
 end
end
-- Local visual settings. Avoid competing with the existing EMP light override.
do
 local run=game:GetService('RunService')
 local lighting=empAssist.lighting
 local soundService=game:GetService('SoundService')
 local v={full=false,flash=false,mirage=false,saved={},boosts={},effects={},seen={},flashSeen={},clock=0,fxClock=0}
 local desired={Brightness=3,Ambient=rgb('BEBEBE'),OutdoorAmbient=rgb('D2D2D2'),ExposureCompensation=.35,GlobalShadows=false,FogEnd=100000,FogStart=99999}
 local fullButton,flashButton,mirageButton
 local mirageStatus
 local hallucinations={generation=0,patches={},modules={},busy=false,count=0}
 local effectNames={'nameShuffle','shadowPeople','babelHeard','fakeStab','fakeShot','deadStandIn','frozenFrame'}
 local persistent={nameShuffle=true,shadowPeople=true,babelHeard=true}
 local function restoreHallucinations(resume)
  hallucinations.generation+=1;hallucinations.busy=false
  for _,p in ipairs(hallucinations.patches) do
   pcall(function() if p.module[p.key]==p.wrapper then p.module[p.key]=p.original end end)
  end
  if resume then
   for name,record in pairs(hallucinations.modules) do
    if persistent[name] and record.context and type(record.module.update)=='function' then
     local ctx=record.context
     pcall(record.module.update,ctx)
    end
   end
  end
  table.clear(hallucinations.patches);table.clear(hallucinations.modules);hallucinations.count=0
 end
 local function protectHallucinations()
  if hallucinations.busy then return end
  hallucinations.busy=true;hallucinations.generation+=1
  local token=hallucinations.generation
  task.spawn(function()
   local function valid() return alive and v.mirage and token==hallucinations.generation end
   local client=RS:FindFirstChild('client')
   local parent=client and client:FindFirstChild('terrorHallucinations',true)
   if not parent or not parent:IsA('ModuleScript') then
    -- Match the exact observed child layout if the containing module has another name.
    if client then for _,o in ipairs(client:GetDescendants()) do
     if o:IsA('ModuleScript') and o:FindFirstChild('nameShuffle') and o:FindFirstChild('fakeStab') and o:FindFirstChild('frozenFrame') then parent=o;break end
    end end
   end
   if not valid() then return end
   if not parent or not parent:IsA('ModuleScript') then
    hallucinations.busy=false;mirageStatus.Text='Post-effects only: hallucination module not found';return
   end
   for _,name in ipairs(effectNames) do
    if not valid() then return end
    local child=parent:FindFirstChild(name)
    if child and child:IsA('ModuleScript') then
     local ok,mod=pcall(require,child)
     if not valid() then return end
     if ok and type(mod)=='table' and not table.isfrozen(mod) then
      local record={module=mod};local count=0
      local function wrap(key,handler)
       local original=mod[key];if type(original)~='function' then return end
       local wrapper=function(...)
        if alive and v.mirage and token==hallucinations.generation then return handler(...) end
        return original(...)
       end
       local written=pcall(function() mod[key]=wrapper end)
       if written and mod[key]==wrapper then
        table.insert(hallucinations.patches,{module=mod,key=key,original=original,wrapper=wrapper});count+=1
       end
      end
      wrap('canRun',function() return false end)
      wrap('run',function() return nil end)
      wrap('update',function(ctx) if type(ctx)=='table' then record.context=table.clone(ctx) end end)
      wrap('nameFor',function() return nil end)
      wrap('transform',function() return nil end)
      if count>0 then
       hallucinations.modules[name]=record;hallucinations.count+=1
       if type(mod.abort)=='function' then pcall(mod.abort) end
       if type(mod.stop)=='function' then pcall(mod.stop) end
      end
     end
    end
   end
   if valid() then
    hallucinations.busy=false
    mirageStatus.Text=string.format('Hallucination modules protected: %d / 7',hallucinations.count)
   end
  end)
 end
 local function write(o,k,value) if o[k]~=value then o[k]=value end end
 local function apply(o,k,value)
  local ok,current=pcall(function() return o[k] end);if not ok then return end
  local props=v.saved[o];if not props then props={};v.saved[o]=props end
  local e=props[k]
  if not e then e={original=current,last=current};props[k]=e elseif current~=e.last then e.original=current end
  if current~=value then local wrote=pcall(function() o[k]=value end);if not wrote then return end end
  e.last=o[k];v.seen[o]=true
 end
 local function restore(o,props)
  for k,e in pairs(props) do pcall(function() if o[k]==e.last then o[k]=e.original end end) end
 end
 local function restoreLighting()
  for o,props in pairs(v.saved) do restore(o,props) end
  table.clear(v.saved);table.clear(v.effects);table.clear(v.seen);v.fxClock=0
 end
 local function isMirageEffect(o)
  if not o:IsA('PostEffect') then return false end
  local name=o.Name:lower():gsub('[%s_%-]','')
  return name:find('mirage',1,true)~=nil or name:find('terror',1,true)~=nil or name:find('hallucination',1,true)~=nil
 end
 local function terrorProperty(o)
  if o.Parent==soundService then
   if o.Name=='TerrorMuffle' and o:IsA('EqualizerSoundEffect') then return 'Enabled',false end
   if (o.Name=='TerrorBreathing' or o.Name=='TerrorHeartbeat' or o.Name=='HauntBreathSound' or o.Name=='HauntQuakeHeartbeat' or o.Name=='MirageStalkerScare') and o:IsA('Sound') then return 'Volume',0 end
   if (o.Name=='HauntBreathGroup' or o.Name=='MirageStalkerGroup') and o:IsA('SoundGroup') then return 'Volume',0 end
  elseif o.Parent==pg and (o.Name=='TerrorDarkPulse' or o.Name=='HauntBreath') and o:IsA('ScreenGui') then return 'Enabled',false
  elseif o:IsA('BillboardGui') and o.Name=='StalkerBillboard' and o.Parent and o.Parent:IsA('BasePart') and o.Parent.Name=='MirageStalker' and o.Parent.Parent==workspace then return 'Enabled',false end
  return nil
 end
 local function discover()
  table.clear(v.effects)
  local function scan(root)
   if not root then return end
   for _,o in ipairs(root:GetChildren()) do if o:IsA('Atmosphere') or o:IsA('ColorCorrectionEffect') or isMirageEffect(o) then table.insert(v.effects,o) end end
  end
  scan(lighting);scan(workspace.CurrentCamera)
  if v.mirage then
   for _,root in ipairs({soundService,pg}) do
    for _,o in ipairs(root:GetChildren()) do
     if terrorProperty(o) then table.insert(v.effects,o) end
    end
   end
   for _,o in ipairs(workspace:GetChildren()) do
    if o:IsA('BasePart') and o.Name=='MirageStalker' then local billboard=o:FindFirstChild('StalkerBillboard');if billboard and terrorProperty(billboard) then table.insert(v.effects,billboard) end end
   end
  end
 end
 local function brighten()
  table.clear(v.seen)
  if v.full then for k,value in pairs(desired) do apply(lighting,k,value) end end
  for _,o in ipairs(v.effects) do
   if o.Parent==lighting or (workspace.CurrentCamera and o.Parent==workspace.CurrentCamera) then
    if v.full and o:IsA('Atmosphere') then apply(o,'Density',0);apply(o,'Haze',0);apply(o,'Glare',0)
    elseif (v.full and o:IsA('ColorCorrectionEffect')) or (v.mirage and isMirageEffect(o)) then apply(o,'Enabled',false) end
   elseif v.mirage then
    local key,value=terrorProperty(o);if key then apply(o,key,value) end
   end
  end
  for o,props in pairs(v.saved) do if not v.seen[o] then restore(o,props);v.saved[o]=nil end end
 end
 local function isFlash(o,root)
  if not (o:IsA('SpotLight') or o:IsA('SurfaceLight') or o:IsA('PointLight')) or o.Name=='KittyMafiaFlashlightBoost' then return false end
  local node=o
  while node and node~=root do
   local name=node.Name:lower():gsub('[%s_%-]','')
   if name:find('flashlight',1,true) or name:find('torch',1,true) or node:GetAttribute('IsFlashlight')==true or node:GetAttribute('EquippedFlashlight')==true then return true end
   node=node.Parent
  end
  return false
 end
 local function clearFlash()
  for _,light in pairs(v.boosts) do light:Destroy() end
  table.clear(v.boosts);table.clear(v.flashSeen);v.clock=0
 end
 local function boost()
  local seen=v.flashSeen;table.clear(seen)
  local function scan(root)
   if not root then return end
   for _,source in ipairs(root:GetDescendants()) do
    if isFlash(source,root) and source.Parent then
     seen[source]=true
     local light=v.boosts[source]
     if not light or not light.Parent then light=Instance.new(source.ClassName);lifecycle.owned[light]=true;light.Name='KittyMafiaFlashlightBoost';light.Enabled=false;light.Parent=source.Parent;v.boosts[source]=light end
     if light.Parent~=source.Parent then light.Parent=source.Parent end
     write(light,'Color',source.Color);write(light,'Brightness',math.clamp(source.Brightness*2,0,10));write(light,'Range',math.clamp(source.Range*2,0,60));write(light,'Shadows',source.Shadows)
     if source:IsA('SpotLight') or source:IsA('SurfaceLight') then write(light,'Face',source.Face);write(light,'Angle',math.clamp(source.Angle*1.5,0,120)) end
     write(light,'Enabled',source.Enabled)
    end
   end
  end
  scan(player.Character);scan(workspace.CurrentCamera)
  for source,light in pairs(v.boosts) do if not seen[source] then light:Destroy();v.boosts[source]=nil end end
 end
 local function step(dt)
  if not alive then return end
  if v.full or v.mirage then v.fxClock+=dt;if v.fxClock>=.15 then v.fxClock=0;discover() end;brighten() end
  if v.mirage then pcall(function() run:UnbindFromRenderStep('HauntQuakeShake') end) end
  if v.flash then v.clock+=dt;if v.clock>=.1 then v.clock=0;boost() end end
 end
 local function sync()
  if v.full or v.flash or v.mirage then if not v.connection then v.connection=run.RenderStepped:Connect(step) end
  elseif v.connection then v.connection:Disconnect();v.connection=nil end
 end
 local function setFull(value)
  if value==v.full or not alive then return end
  v.full=value
  if value then empAssist.restore();empAssist.fullbright=true;discover();brighten() else empAssist.fullbright=false;if v.mirage then discover();brighten() else restoreLighting() end end
  fullButton.Text='Fullbright: '..(value and 'ON' or 'OFF');sync()
 end
 local function setFlash(value)
  if value==v.flash or not alive then return end
  v.flash=value;if value then boost() else clearFlash() end
  flashButton.Text='Brighter Flashlight: '..(value and 'ON' or 'OFF');sync()
 end
 local c=card('Visuals',nil,nil,56);cards[#cards][3]='Fullbright'
 fullButton=button(c,'Fullbright: OFF',UDim2.fromOffset(10,10),UDim2.new(1,-20,0,36),function() setFull(not v.full) end)
 local f=card('Visuals',nil,nil,56);cards[#cards][3]='Brighter Flashlight'
 flashButton=button(f,'Brighter Flashlight: OFF',UDim2.fromOffset(10,10),UDim2.new(1,-20,0,36),function() setFlash(not v.flash) end)
 local function setMirage(value)
  if not alive or v.mirage==value then return end
  v.mirage=value
  if value then mirageStatus.Text='Checking hallucination modules...';protectHallucinations()
  else restoreHallucinations(true);mirageStatus.Text='Protection off' end
  if value or v.full then discover();brighten() else restoreLighting() end
  mirageButton.Text='Mirage Protection: '..(value and 'ON' or 'OFF');sync()
 end
 local m=card('Visuals','Mirage protection','Local hallucinations, Terror screen and audio effects.',124)
 mirageButton=button(m,'Mirage Protection: OFF',UDim2.fromOffset(12,57),UDim2.new(1,-24,0,30),function() setMirage(not v.mirage) end)
 mirageStatus=label(m,'Protection off',UDim2.fromOffset(12,94),UDim2.new(1,-24,0,21),'muted',11)
 configHooks.visualLighting={get=function() return {full=v.full,flash=v.flash,mirage=v.mirage} end,apply=function(data)
  if type(data)=='table' then if type(data.full)=='boolean' then setFull(data.full) end;if type(data.flash)=='boolean' then setFlash(data.flash) end;if type(data.mirage)=='boolean' then setMirage(data.mirage) end end
 end}
 onUnload(function()
  if v.connection then v.connection:Disconnect();v.connection=nil end
  v.mirage=false;pcall(restoreHallucinations,false)
  pcall(restoreLighting);pcall(clearFlash);empAssist.fullbright=false
 end)
end
local catalogDirty=true
local catalogFolder=RS:FindFirstChild('Disguises')
local inventoryState='Open Disguises to load your inventory'
local owned,favorites={},{}
local browsePool={}
local browseReady=false
local browseVerifiedAt=-math.huge
local browseState=''
local refreshInventory,refreshCatalog,rebuildCollection,refreshBrowsePool
local ownershipReady=false
local catalog={}
local mode='All'
local rarity='All rarities'
local rarityNames={'All rarities'}
local rarityColors={Free='AAAAAA',Common='E0E0E0',Uncommon='58D68D',Rare='55BFFF',Epic='B47AFF',Legendary='FFD700',Distinguished='62C7DD',['Inner Circle']='FF527D',Limited='FF8C42',Seasonal='FF9B65'}
-- Auto selection is opt-in and only runs during the server's selection phase.
local autoEnabled=false
local preferred=nil
local fallback='Skip'
local eligible,taken={},{}
local gameService=nil
local allowed=false
local poolReady,takenReady=false,false
local attempted=false
local generation=0
local serviceStatus='Not connected (off)'
local selectionStatus='Off'
local menuOpen=false
local pickerRows={}
local pickerConnections={}
local pickerSignature=nil
local refreshPicker,maybeChoose,startRoundObserver
local roundStarting,roundConnected,inFlight=false,false,false
local requestPool
local poolRequestPhase=nil
local auto=card('Disguises','Auto Choose Disguise','',120)
local autoButton=button(auto,'Auto Choose: OFF',UDim2.fromOffset(12,36),UDim2.new(1,-24,0,32),function()
 autoEnabled=not autoEnabled
 selectionStatus=autoEnabled and 'Waiting for selection phase' or 'Off'
 refreshPicker()
 if autoEnabled then
  startRoundObserver()
  if allowed and not poolReady and requestPool then requestPool(generation) end
  maybeChoose()
 end
end)
local prefButton=button(auto,'Preferred: None   v',UDim2.fromOffset(12,76),UDim2.new(1,-24,0,32),function()
 menuOpen=not menuOpen
 refreshPicker()
end)
local pickerSearch=new('TextBox',{Position=UDim2.fromOffset(12,115),Size=UDim2.new(1,-24,0,28),Text='',PlaceholderText='Search available disguises...',ClearTextOnFocus=false,Font=Enum.Font.Gotham,TextSize=12,BorderSizePixel=0},auto)
round(pickerSearch,7);paint(pickerSearch,'BackgroundColor3','raised');paint(pickerSearch,'TextColor3','ink');paint(pickerSearch,'PlaceholderColor3','muted')
local pickerList=new('ScrollingFrame',{Position=UDim2.fromOffset(12,149),Size=UDim2.new(1,-24,0,108),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.fromOffset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=4,Active=true},auto)
paint(pickerList,'ScrollBarImageColor3','accent')
new('UIListLayout',{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},pickerList)
local function setOf(data)
 if type(data)~='table' then return nil end
 local out={}
 local recognized=false
 for key,value in pairs(data) do
  if type(value)=='string' and value~='' then out[value]=true;recognized=true
  elseif type(key)=='string' and type(value)=='boolean' then if value then out[key]=true end;recognized=true
  elseif type(value)=='table' then
   local name=value.name or value.Name or value.disguiseName
   if type(name)=='string' and name~='' then out[name]=true;recognized=true end
  end
 end
 if not recognized and next(data)~=nil then return nil end
 return out
end
local function pickerPalette()
 autoButton.BackgroundColor3=p[autoEnabled and 'selected' or 'raised']
 for _,r in ipairs(pickerRows) do r.button.BackgroundColor3=p[r.name==preferred and 'selected' or 'raised'];r.button.TextColor3=p.ink end
end
refreshPicker=function()
 if not alive then return end
 autoButton.Text='Auto Choose: '..(autoEnabled and 'ON' or 'OFF')
 prefButton.Text='Preferred: '..(preferred or 'None')..(menuOpen and '   ^' or '   v')
 pickerSearch.Visible=menuOpen;pickerList.Visible=menuOpen
 local height=menuOpen and 270 or 120
 if auto.Size.Y.Offset~=height then auto.Size=UDim2.new(1,-8,0,height);if selected=='Disguises' then selectTab('Disguises',true) end end
 if not gui.Enabled or selected~='Disguises' or not menuOpen then return end
 if menuOpen then
  local names={};local query=pickerSearch.Text:lower()
  -- Preferences can be selected before the round; verified ownership takes priority.
  local hasPool=poolReady and next(eligible)~=nil
  local hasBrowse=browseReady and next(browsePool)~=nil
  local source=hasPool and eligible or (hasBrowse and browsePool or (ownershipReady and owned or catalog))
  local sourceLabel=(hasPool or hasBrowse) and 'equippable' or (ownershipReady and 'owned' or 'catalog')
  for name in pairs(source) do if name:lower():find(query,1,true) then table.insert(names,name) end end
  table.sort(names)
  local parts={sourceLabel,query,tostring(ownershipReady),tostring(browseReady)}
  for _,name in ipairs(names) do table.insert(parts,name..(taken[name] and ':taken' or ':free')) end
  local signature=table.concat(parts,'\0')
  if signature==pickerSignature then pickerPalette();return end
  pickerSignature=signature
  for _,c in ipairs(pickerConnections) do c:Disconnect() end;table.clear(pickerConnections)
  for _,r in ipairs(pickerRows) do r.button:Destroy() end;table.clear(pickerRows)
  for i,name in ipairs(names) do
   local b=new('TextButton',{Size=UDim2.new(1,-7,0,27),Text=name..(taken[name] and ' (taken)' or (sourceLabel~='owned' and (' ('..sourceLabel..')') or '')),TextSize=12,Font=Enum.Font.Gotham,BackgroundColor3=p.raised,TextColor3=p.ink,BorderSizePixel=0,LayoutOrder=i},pickerList)
   round(b,6);table.insert(pickerRows,{name=name,button=b})
   table.insert(pickerConnections,b.Activated:Connect(function() preferred=name;menuOpen=false;refreshPicker();maybeChoose() end))
  end
  if #names==0 then
   local emptyText=query~='' and 'No matching disguises' or (ownershipReady and 'No owned disguises returned' or (browseReady and 'No equippable disguises returned' or 'Loading inventory / catalog unavailable'))
   local b=new('TextButton',{Size=UDim2.new(1,-7,0,27),Text=emptyText,TextSize=11,Font=Enum.Font.Gotham,BackgroundColor3=p.raised,TextColor3=p.muted,BorderSizePixel=0,Active=false},pickerList)
   table.insert(pickerRows,{button=b})
  end
  pickerList.CanvasSize=UDim2.fromOffset(0,math.max(1,#names)*31+4)
 end
 pickerPalette()
end
maybeChoose=function()
 if not alive or not autoEnabled or not allowed or attempted or inFlight or not takenReady or not gameService then return end
 -- A recent server-verified pool may avoid an extra round trip. Never use catalog guesses.
 local cached=not poolReady and browseReady and os.clock()-browseVerifiedAt<=5 and preferred and browsePool[preferred] and not taken[preferred]
 if not poolReady and not cached then return end
 local candidate
 if cached or (preferred and eligible[preferred] and not taken[preferred]) then candidate=preferred
 elseif fallback~='Skip' then
  local options={}
  for name in pairs(eligible) do if not taken[name] and (fallback~='Random favorite' or favorites[name]) then table.insert(options,name) end end
  if #options>0 then candidate=options[math.random(1,#options)] end
 end
 if not candidate then selectionStatus='No matching available disguise; choose manually';refreshPicker();return end
 attempted=true -- at most one submission per allowed phase, including rejection
 local phase=generation
 selectionStatus='Selecting '..candidate..'...'
 task.spawn(function()
  if not alive or generation~=phase then return end
  if not autoEnabled or not allowed then return end
  inFlight=true
  local ok,accepted=pcall(gameService.pickDisguise,candidate)
  inFlight=false
  if not alive then return end
  if generation~=phase and (allowed or not accepted) then return end
  selectionStatus=ok and accepted and ('Selected: '..candidate) or 'Selection rejected or unavailable; choose manually'
  if not ok or not accepted then warn('[Kitty V16.7 disguise] selection not accepted: '..tostring(accepted)) end
  refreshPicker()
 end)
 task.defer(function() if alive and generation==phase then refreshPicker() end end)
end
local pickerSearchVersion=0
bind(pickerSearch:GetPropertyChangedSignal('Text'),function()
 pickerSearchVersion+=1;local version=pickerSearchVersion
 task.delay(.18,function() if alive and version==pickerSearchVersion then refreshPicker() end end)
end)
refreshPicker()
local filters=card('Disguises','Disguise collection','',161)
button(filters,'Refresh disguises',UDim2.fromOffset(12,118),UDim2.new(1,-24,0,30),function()
 if onDisguisesOpened then onDisguisesOpened(true) end
end)
local searchBox=new('TextBox',{Position=UDim2.fromOffset(12,36),Size=UDim2.new(1,-24,0,33),Text='',PlaceholderText='Search disguise names...',ClearTextOnFocus=false,Font=Enum.Font.Gotham,TextSize=13,BorderSizePixel=0},filters)
round(searchBox,8);paint(searchBox,'BackgroundColor3','raised');paint(searchBox,'TextColor3','ink');paint(searchBox,'PlaceholderColor3','muted')
local filterButtons={}
for i,name in ipairs({'Owned','All','Favorites'}) do
 local choice=name
 filterButtons[choice]=button(filters,choice,UDim2.new((i-1)*.2,12,0,78),UDim2.new(.2,-5,0,30),function() mode=choice;rebuildCollection() end)
end
local rarityButton=button(filters,'All rarities',UDim2.new(.6,12,0,78),UDim2.new(.4,-24,0,30),function()
 local index=table.find(rarityNames,rarity) or 1;rarity=rarityNames[index%#rarityNames+1];rebuildCollection()
end)
local detail=card('Disguises','Character preview','',244)
local viewport=new('ViewportFrame',{Position=UDim2.fromOffset(12,36),Size=UDim2.fromOffset(190,194),BackgroundTransparency=0,BorderSizePixel=0,Ambient=Color3.fromRGB(180,180,180),LightColor=Color3.fromRGB(255,255,255),LightDirection=Vector3.new(-1,-1,-1)},detail)
round(viewport,9);paint(viewport,'BackgroundColor3','raised')
local previewName=label(detail,'No disguise selected',UDim2.fromOffset(217,51),UDim2.new(1,-229,0,28),'ink',17,true)
local previewRarity=label(detail,'',UDim2.fromOffset(217,87),UDim2.new(1,-229,0,25),'muted',13,true)
local previewOwned=label(detail,'',UDim2.fromOffset(217,117),UDim2.new(1,-229,0,25),'muted',12)
local chosen=nil
local function clearPreview()
 viewport.CurrentCamera=nil
 for _,child in ipairs(viewport:GetChildren()) do if child:IsA('Camera') or child:IsA('WorldModel') then child:Destroy() end end
end
local function showPreview(entry)
 chosen=entry;clearPreview()
 previewName.Text=entry.name;previewRarity.Text=entry.rarity
 previewRarity.TextColor3=rgb(rarityColors[entry.rarity] or 'AAAAAA')
 previewOwned.Text=ownershipReady and (owned[entry.name] and 'Owned' or 'Not owned') or 'Ownership not verified'
 if not entry.model then return end
 local ok,err=pcall(function()
  local clone=entry.model:Clone();assert(clone,'Model not cloneable')
  for _,o in ipairs(clone:GetDescendants()) do
   if o:IsA('LuaSourceContainer') then o:Destroy()
   elseif o:IsA('BasePart') then o.Anchored=true;o.CanCollide=false;o.CanTouch=false;o.CanQuery=false
   elseif o:IsA('ParticleEmitter') or o:IsA('Trail') or o:IsA('Beam') or o:IsA('Light') then o.Enabled=false
   elseif o:IsA('Sound') then o:Destroy() end
  end
  local world=new('WorldModel',{},viewport);clone.Parent=world
  clone:PivotTo(CFrame.new())
  local cf,size=clone:GetBoundingBox();local center=cf.Position;local distance=math.max(size.X,size.Y,size.Z,1)*2.05
  local cam=new('Camera',{FieldOfView=35},viewport)
  cam.CFrame=CFrame.lookAt(center+Vector3.new(distance*.2, size.Y*.05,-distance),center)
  viewport.CurrentCamera=cam
 end)
 if not ok then for _,child in ipairs(viewport:GetChildren()) do if child:IsA('Camera') or child:IsA('WorldModel') then child:Destroy() end end;warn('[Kitty Mafia] Model preview unavailable: '..tostring(err)) end
end
local collection=card('Disguises','Collection','',80)
local results=label(collection,'',UDim2.fromOffset(12,36),UDim2.new(1,-24,0,20),'muted',12)
local rows={};local rowConnections={}
local collectionSignature=nil
refreshInventoryColors=function()
 pickerPalette()
 for name,b in pairs(filterButtons) do b.BackgroundColor3=p[name==mode and 'selected' or 'raised'] end
 for _,r in ipairs(rows) do r.button.BackgroundColor3=p[chosen and chosen.name==r.entry.name and 'selected' or 'raised'];r.button.TextColor3=p.ink end
 if chosen then previewRarity.TextColor3=rgb(rarityColors[chosen.rarity] or 'AAAAAA') end
end
refreshCatalog=function()
 if not alive or not gui.Enabled or selected~='Disguises' then catalogDirty=true;return end
 catalogDirty=false
 catalog={};rarityNames={'All rarities'}
 catalogFolder=RS:FindFirstChild('Disguises')
 if catalogFolder then
  for _,folder in ipairs(catalogFolder:GetChildren()) do
   if folder:IsA('Folder') then
    table.insert(rarityNames,folder.Name)
    local function scan(parent)
     for _,model in ipairs(parent:GetChildren()) do
      if model:IsA('Model') then catalog[model.Name]={name=model.Name,rarity=folder.Name,model=model}
      elseif model:IsA('Folder') then scan(model) end
     end
    end
    scan(folder)
   elseif folder:IsA('Model') then catalog[folder.Name]={name=folder.Name,rarity='Unknown',model=folder} end
  end
 end
 for _,source in ipairs({owned,browsePool,eligible}) do
  for name in pairs(source) do if not catalog[name] then catalog[name]={name=name,rarity='Unknown'} end end
 end
 table.sort(rarityNames,function(a,b) if a=='All rarities' then return b~='All rarities' elseif b=='All rarities' then return false end;return a<b end)
 if not table.find(rarityNames,rarity) then rarity='All rarities' end
end
rebuildCollection=function()
 if not alive or not gui.Enabled or selected~='Disguises' then return end
 rarityButton.Text=rarity..'  >'
 local list={};local query=searchBox.Text:lower()
 for name,entry in pairs(catalog) do
  local allowed=mode=='All' or (ownershipReady and ((mode=='Owned' and owned[name]) or (mode=='Favorites' and owned[name] and favorites[name])))
  if allowed and (rarity=='All rarities' or entry.rarity==rarity) and name:lower():find(query,1,true) then table.insert(list,entry) end
 end
 table.sort(list,function(a,b) return a.name:lower()<b.name:lower() end)
 results.Text=tostring(#list)..' results'
 local parts={mode,rarity,query}
 for _,entry in ipairs(list) do table.insert(parts,entry.name..':'..entry.rarity) end
 local signature=table.concat(parts,'\0')
 if signature==collectionSignature then
  -- Keep current buttons but point them at the latest catalog records.
  for _,r in ipairs(rows) do r.entry=catalog[r.entry.name] or r.entry end
  if chosen then previewOwned.Text=ownershipReady and (owned[chosen.name] and 'Owned' or 'Not owned') or 'Ownership not verified' end
  refreshInventoryColors();return
 end
 collectionSignature=signature
 for _,c in ipairs(rowConnections) do c:Disconnect() end;table.clear(rowConnections)
 for _,r in ipairs(rows) do r.button:Destroy() end;table.clear(rows)
 for i,entry in ipairs(list) do
  local col=(i-1)%2;local row=math.floor((i-1)/2)
  local b=new('TextButton',{Position=UDim2.new(col*.5,12-col*7,0,63+row*42),Size=UDim2.new(.5,-17,0,36),Text=entry.name..'  /  '..entry.rarity,Font=Enum.Font.Gotham,TextSize=12,TextColor3=p.ink,BackgroundColor3=p.raised,BorderSizePixel=0,TextTruncate=Enum.TextTruncate.AtEnd},collection)
  round(b,7)
  new('UIStroke',{Color=rgb(rarityColors[entry.rarity] or 'AAAAAA'),Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},b)
  table.insert(rows,{button=b,entry=entry})
  table.insert(rowConnections,b.Activated:Connect(function() showPreview(catalog[entry.name] or entry);refreshInventoryColors() end))
 end
 collection.Size=UDim2.new(1,-8,0,math.max(80,73+math.ceil(#list/2)*42))
 if chosen then previewOwned.Text=ownershipReady and (owned[chosen.name] and 'Owned' or 'Not owned') or 'Ownership not verified' end
 refreshInventoryColors()
 if selected=='Disguises' then selectTab('Disguises',true) end
end
local searchVersion=0
bind(searchBox:GetPropertyChangedSignal('Text'),function()
 searchVersion+=1;local version=searchVersion
 task.delay(.18,function() if alive and version==searchVersion then rebuildCollection() end end)
end)
-- Use only the native service cache. NEVER initialize it here.
local function existingService(name)
 local shared=RS:FindFirstChild('shared')
 local utilities=shared and shared:FindFirstChild('utilities')
 local module=utilities and utilities:FindFirstChild('serviceUtil')
 assert(module and module:IsA('ModuleScript'),'Service module unavailable')
 return require(module).service(name)
end
local function disconnect(c)
 pcall(function()
  if type(c)=='function' then c()
  elseif c and c.Disconnect then c:Disconnect() end
 end)
end
-- Camera ownership: native freecam lifecycle, one late-render mouse-look driver.
do
 local run=game:GetService('RunService');local cas=game:GetService('ContextActionService')
 local gs=game:GetService('GuiService')
 local stepName='KittyMafiaCameraTools';local actionName='KittyMafiaFreecamInput'
 local mode='off';local serial=0;local controller=nil;local saved=nil;local busy=false
 local pos,yaw,pitch,smoothed=nil,0,0,nil;local captured=false;local mouseDelta=Vector2.zero
 local speed,orbitDistance=30,9
 local spectator=nil;local selected=nil;local spectatorList={};local targetClock=0
 local listStatus='Loading players...'
 local third,free,spec,status,speedLabel,selectionLabel,listLabel,list,rows
 local renderList
 local function refresh()
  if not alive then return end
  third.Text='Third Person: '..(mode=='orbit' and 'ON' or 'OFF')
  free.Text='Freecam: '..(mode=='free' and 'ON' or 'OFF')
  spec.Text=mode=='spectate' and spectator==selected and 'Stop Spectating' or 'Spectate selected player'
  speedLabel.Text=tostring(speed)..' studs/s'
  selectionLabel.Text=selected and ('Selected: '..selected.DisplayName) or 'Select a player above'
  listLabel.Text=listStatus
  if mode=='spectate' then status.Text=spectator and ('Watching: '..spectator.DisplayName) or 'Waiting for player character'
  elseif mode=='free' then status.Text='Mouse look • WASD / Space / Ctrl'
  elseif mode=='orbit' then status.Text='Mouse look • scroll to zoom'
  else status.Text='Camera tools off' end
 end
 local function getController()
  if controller then return controller end
  local client=RS:FindFirstChild('client');local modules=client and client:FindFirstChild('controllers')
  local mod=modules and modules:FindFirstChild('cameraController')
  if not mod then return nil end
  local ok,v=pcall(require,mod)
  if ok and type(v)=='table' then controller=v end
  return controller
 end
 local function release()
  serial+=1;local previous=mode;mode='off';lifecycle.cameraMode=nil;busy=false
  run:UnbindFromRenderStep(stepName);cas:UnbindAction(actionName)
  captured=false;mouseDelta=Vector2.zero
  if previous~='off' and controller then
   if type(controller.setFreecamActive)=='function' then pcall(controller.setFreecamActive,false) end
   if type(controller.setScriptable)=='function' then pcall(controller.setScriptable,false) end
  end
  if saved and not lifecycle.meeting then
   local cam=saved.camera
   if cam and cam==workspace.CurrentCamera then
    pcall(function() cam.CameraType=saved.kind;if saved.subject and saved.subject.Parent then cam.CameraSubject=saved.subject end end)
   end
   pcall(function() player.CameraMode=saved.cameraMode end)
  end
  if previous~='off' and not lifecycle.meeting and controller and type(controller.restoreCharacterCamera)=='function' then pcall(controller.restoreCharacterCamera) end
  if previous~='off' and not gs.MenuIsOpen then
   pcall(function()
    if gui.Enabled or cursorOwner.teleport or lifecycle.meeting then UIS.MouseBehavior=Enum.MouseBehavior.Default
    elseif saved then UIS.MouseBehavior=saved.mouse end
   end)
  end
  saved=nil;pos=nil;smoothed=nil;spectator=nil
  if alive then refresh() end
 end
 local function validTarget(p)
  local c=p and p.Character;local h=c and c:FindFirstChildOfClass('Humanoid')
  local root=c and c:FindFirstChild('HumanoidRootPart')
  return p and p~=player and p.Parent==Players and c and c:IsDescendantOf(workspace) and root and root:IsA('BasePart') and h and h.Health>0 and not c:GetAttribute('Dead') and not p:GetAttribute('Dead')
 end
 local function readTargets()
  local nextList={}
  for _,p in ipairs(Players:GetPlayers()) do if p~=player then nextList[#nextList+1]=p end end
  table.sort(nextList,function(a,b) local an,bn=a.DisplayName:lower(),b.DisplayName:lower();if an==bn then return a.UserId<b.UserId end;return an<bn end)
  return nextList
 end
 local function updateTargets()
  if not alive then return end
  local nextList=readTargets()
  spectatorList=nextList
  if selected and not table.find(nextList,selected) then selected=nil end
  local ready=0;for _,p in ipairs(nextList) do if validTarget(p) then ready+=1 end end
  if mode=='spectate' and not validTarget(spectator) then
   release();listStatus='Target unavailable; choose another player'
  else listStatus=string.format('%d players | %d available',#nextList,ready) end
  renderList();refresh()
 end
 local function requestTargets() updateTargets() end
 local function lookCF() return CFrame.fromOrientation(pitch,yaw,0) end
 local function cameraInput(dt)
  local allowed=not gui.Enabled and not cursorOwner.teleport and not gs.MenuIsOpen and not UIS:GetFocusedTextBox() and not lifecycle.meeting
  if not allowed then captured=false;mouseDelta=Vector2.zero;return false end
  if not captured then captured=true;mouseDelta=Vector2.zero;UIS.MouseBehavior=Enum.MouseBehavior.LockCenter;return true end
  local change=mouseDelta;mouseDelta=Vector2.zero
  if change.Magnitude==0 then change=UIS:GetMouseDelta() end
  UIS.MouseBehavior=Enum.MouseBehavior.LockCenter
  yaw-=change.X*.0028;pitch=math.clamp(pitch-change.Y*.0028,-math.rad(85),math.rad(85))
  return true
 end
 local function cameraStep(dt)
  if not alive or not saved or not workspace.CurrentCamera then return end
  local cam=workspace.CurrentCamera
  if cam~=saved.camera then release();return end
  dt=math.clamp(dt,0,.05)
  if mode=='free' or mode=='orbit' then
   local input=cameraInput(dt)
   local rot=lookCF();local goal,focus
   if mode=='free' then
    if input then
     local move=Vector3.zero
     if UIS:IsKeyDown(Enum.KeyCode.W) then move+=rot.LookVector end
     if UIS:IsKeyDown(Enum.KeyCode.S) then move-=rot.LookVector end
     if UIS:IsKeyDown(Enum.KeyCode.D) then move+=rot.RightVector end
     if UIS:IsKeyDown(Enum.KeyCode.A) then move-=rot.RightVector end
     if UIS:IsKeyDown(Enum.KeyCode.Space) then move+=Vector3.yAxis end
     if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then move-=Vector3.yAxis end
     if move.Magnitude>0 then pos+=move.Unit*speed*dt end
    end
    goal=CFrame.new(pos)*rot
   else
    local c=player.Character;local root=c and c:FindFirstChild('HumanoidRootPart')
    if not root then release();return end
    focus=root.Position+Vector3.new(0,2,0)
    local offset=-rot.LookVector*orbitDistance
    local ray=RaycastParams.new();ray.FilterType=Enum.RaycastFilterType.Exclude;ray.FilterDescendantsInstances={c};ray.RespectCanCollide=true;ray.IgnoreWater=true
    local hit=workspace:Raycast(focus,offset,ray)
    if hit then offset=offset.Unit*math.max(.5,hit.Distance-.25) end
    goal=CFrame.new(focus+offset)*rot
   end
   -- Position smoothing only: mouse rotation responds immediately.
   local nextPos=mode=='orbit' and goal.Position or smoothed.Position:Lerp(goal.Position,1-math.exp(-20*dt))
   smoothed=CFrame.new(nextPos)*rot;cam.CameraType=Enum.CameraType.Scriptable;cam.CFrame=smoothed;cam.Focus=focus and CFrame.new(focus) or smoothed*CFrame.new(0,0,-12)
  elseif mode=='spectate' then
   if not validTarget(spectator) then release();return end
   local c=spectator.Character;local root=c:FindFirstChild('HumanoidRootPart');if not root then return end
   local focus=root.Position+Vector3.new(0,2,0)
   local desired=focus-root.CFrame.LookVector*9+Vector3.new(0,3,0)
   local ray=RaycastParams.new();ray.FilterType=Enum.RaycastFilterType.Exclude;ray.FilterDescendantsInstances={c};ray.RespectCanCollide=true
   local hit=workspace:Raycast(focus,desired-focus,ray)
   if hit then desired=focus+(desired-focus).Unit*math.max(.5,hit.Distance-.35) end
   local goal=CFrame.lookAt(desired,focus);smoothed=smoothed:Lerp(goal,1-math.exp(-12*dt))
   cam.CameraType=Enum.CameraType.Scriptable;cam.CFrame=smoothed;cam.Focus=CFrame.new(focus)
  end
 end
 lifecycle.releaseMeetingCamera=function() if mode~='off' or busy then release() end end
 local function setMode(nextMode)
  if not alive or busy then return end
  if mode==nextMode and (nextMode~='spectate' or selected==spectator) then release();return end
  if lifecycle.meeting then status.Text='Camera tools paused during discussion / voting';return end
  if nextMode=='spectate' then
   if not selected then listStatus='Select a player first';refresh();return end
   if not validTarget(selected) then listStatus='Selected character unavailable';refresh();return end
  end
  local chosen=selected
  release();if nextMode=='off' then return end
  busy=true;serial+=1;local token=serial
  task.spawn(function()
   local ctrl=getController();if not alive or serial~=token or lifecycle.meeting then return end
   local cam=workspace.CurrentCamera
   if not ctrl or not cam or type(ctrl.setFreecamActive)~='function' or type(ctrl.setScriptable)~='function' then busy=false;status.Text='Native camera API unavailable';return end
   if nextMode=='spectate' then
    if not validTarget(chosen) then busy=false;listStatus='Selected character unavailable';refresh();return end
    spectator=chosen
   end
   if not alive or serial~=token or lifecycle.meeting then return end
   saved={camera=cam,kind=cam.CameraType,subject=cam.CameraSubject,cameraMode=player.CameraMode,mouse=UIS.MouseBehavior}
   local cf=cam.CFrame;pos=cf.Position;local x,y=cf:ToOrientation();pitch=x;yaw=y;smoothed=cf
   mode=nextMode;lifecycle.cameraMode=nextMode;busy=false
   local ok=pcall(function() ctrl.setFreecamActive(true);ctrl.setScriptable(true) end)
   if not alive or serial~=token or lifecycle.meeting then pcall(ctrl.setFreecamActive,false);pcall(ctrl.setScriptable,false);return end
   if not ok then release();status.Text='Unable to activate camera';return end
   if mode=='free' then
    cas:BindActionAtPriority(actionName,function() return Enum.ContextActionResult.Sink end,false,Enum.ContextActionPriority.High.Value+10,Enum.KeyCode.W,Enum.KeyCode.A,Enum.KeyCode.S,Enum.KeyCode.D,Enum.KeyCode.Space,Enum.KeyCode.LeftControl)
   end
   gui.Enabled=false
   run:BindToRenderStep(stepName,Enum.RenderPriority.Last.Value+3,cameraStep)
   refresh()
  end)
 end
 local c=card('Visuals','Camera tools','Smooth mouse look. Right Shift opens the menu.',166)
 third=button(c,'Third Person: OFF',UDim2.fromOffset(12,58),UDim2.new(1,-24,0,30),function() setMode('orbit') end)
 free=button(c,'Freecam: OFF',UDim2.fromOffset(12,94),UDim2.new(1,-24,0,30),function() setMode('free') end)
 status=label(c,'Camera tools off',UDim2.fromOffset(12,133),UDim2.new(1,-24,0,20),'muted',12)
 local d=card('Visuals','Camera controls','Adjust freecam movement speed.',100)
 button(d,'−',UDim2.fromOffset(12,58),UDim2.fromOffset(36,26),function() speed=math.max(5,speed-5);refresh() end)
 speedLabel=label(d,'30 studs/s',UDim2.fromOffset(55,58),UDim2.fromOffset(110,26),'ink',12,true)
 button(d,'+',UDim2.fromOffset(166,58),UDim2.fromOffset(36,26),function() speed=math.min(150,speed+5);refresh() end)
 local sp=card('Visuals','Spectate players','Choose a player in this server. Local camera only.',308)
 listLabel=label(sp,listStatus,UDim2.fromOffset(12,54),UDim2.new(1,-125,0,26),'muted',11)
 button(sp,'Refresh',UDim2.new(1,-104,0,54),UDim2.fromOffset(92,26),requestTargets)
 list=new('ScrollingFrame',{Position=UDim2.fromOffset(12,86),Size=UDim2.new(1,-24,0,138),CanvasSize=UDim2.fromOffset(0,0),ScrollBarThickness=5,ScrollingDirection=Enum.ScrollingDirection.Y,BorderSizePixel=0},sp);paint(list,'BackgroundColor3','surface');round(list,6)
 rows={}
 renderList=function()
  for index,p in ipairs(spectatorList) do
   local item=rows[index]
   if not item then
    item=button(list,'Player',UDim2.fromOffset(3,(index-1)*31),UDim2.new(1,-12,0,27),function()
     local target=spectatorList[index]
     if target and target.Parent==Players then selected=target;renderList();refresh() end
    end)
    item.TextTruncate=Enum.TextTruncate.AtEnd;rows[index]=item
   end
   local disguise=p:GetAttribute('DisguiseName')
   local name=type(disguise)=='string' and disguise~='' and disguise or p.DisplayName
   item.Text=(selected==p and '✓  ' or '')..name..'  (@'..p.Name..')'..(validTarget(p) and '' or ' • unavailable');item.Visible=true
  end
  for index=#spectatorList+1,#rows do rows[index].Visible=false end
  list.CanvasSize=UDim2.fromOffset(0,#spectatorList*31)
 end
 selectionLabel=label(sp,'Select a player above',UDim2.fromOffset(12,230),UDim2.new(1,-24,0,20),'ink',12)
 spec=button(sp,'Spectate selected player',UDim2.fromOffset(12,258),UDim2.new(1,-24,0,32),function() setMode('spectate') end)
 bind(UIS.InputChanged,function(i)
  if captured and (mode=='free' or mode=='orbit') and not gui.Enabled and not cursorOwner.teleport and not gs.MenuIsOpen then
   if i.UserInputType==Enum.UserInputType.MouseMovement then mouseDelta+=Vector2.new(i.Delta.X,i.Delta.Y)
   elseif mode=='orbit' and i.UserInputType==Enum.UserInputType.MouseWheel then orbitDistance=math.clamp(orbitDistance-i.Position.Z*1.5,3,24) end
  end
 end)
 bind(run.Heartbeat,function(dt)
  if mode=='spectate' or gui.Enabled then
   targetClock+=dt;if targetClock>=.7 then targetClock=0;updateTargets() end
  end
 end)
 bind(player.CharacterRemoving,release);bind(player.CharacterAdded,release)
 onUnload(release)
 updateTargets()
end
local function track(c,group)
 if not c then return end
 if alive then table.insert(group,c) else disconnect(c) end
end
local shopSubscriptions,roundSubscriptions={},{}
local inventoryBusy,inventoryConnected=false,false
local browseBusy=false
local lastBrowse=-math.huge
local lastInventory=-math.huge
-- Read-only fallback for round places without shopService. Never submits selections.
refreshBrowsePool=function(force)
 if not alive or browseBusy or (not force and ((browseReady and next(browsePool)~=nil) or os.clock()-lastBrowse<5)) then return end
 browseBusy=true;lastBrowse=os.clock();browseState='Reading equippable list';rebuildCollection()
 task.spawn(function()
  local ok,data=pcall(function()
   local service=existingService('gameService')
   if not alive then return nil end
   return service.getEquippableDisguises()
  end)
  browseBusy=false
  if not alive then return end
  local normalized=ok and setOf(data) or nil
  if normalized then
   browsePool=normalized;browseReady=true;browseVerifiedAt=os.clock();browseState='Equippable list (not ownership)'
  else browseState='Round list not ready' end
  refreshCatalog();rebuildCollection();refreshPicker()
 end)
end
refreshInventory=function(force)
 if inventoryBusy or inventoryConnected or not alive then
  if alive and not ownershipReady and inventoryConnected then refreshBrowsePool(force==true) end
  return
 end
 if not force and os.clock()-lastInventory<3 then return end
 lastInventory=os.clock()
 inventoryBusy=true;inventoryState='Reading existing inventory service';rebuildCollection()
 task.spawn(function()
  local ok,err=pcall(function()
   local shop=existingService('shopService')
   if not alive then return end
   track(shop.ownedDisguises:observe(function(data)
    if not alive then return end
    local normalized=setOf(data)
    owned=normalized or {};ownershipReady=normalized~=nil
   inventoryState=ownershipReady and 'Inventory verified' or 'Inventory unavailable'
   if ownershipReady then browseState='' end
   refreshCatalog();rebuildCollection();refreshPicker()
   if not ownershipReady then refreshBrowsePool(false) end
   end),shopSubscriptions)
   inventoryConnected=true
   -- Some place variants expose the shop proxy without providing initial inventory.
   task.delay(3,function()
    if alive and not ownershipReady then refreshBrowsePool(false) end
   end)
   pcall(function()
    track(shop.favoritedDisguises:observe(function(data)
     if not alive then return end
     favorites={}
     if type(data)=='table' then for name,rank in pairs(data) do if type(name)=='string' and rank then favorites[name]=true end end end
     rebuildCollection();refreshPicker();maybeChoose()
    end),shopSubscriptions)
   end)
  end)
  inventoryBusy=false
  if not ok and alive then
   for _,c in ipairs(shopSubscriptions) do disconnect(c) end;table.clear(shopSubscriptions)
   inventoryState='Owned inventory not ready';rebuildCollection();refreshPicker();warn('[Kitty Mafia] '..tostring(err))
   refreshBrowsePool(false)
  end
 end)
end
startRoundObserver=function()
 if roundStarting or roundConnected or not alive then return end
 roundStarting=true;serviceStatus='Connecting to existing round service';refreshPicker()
 task.spawn(function()
  local ok,err=pcall(function()
   gameService=existingService('gameService')
   if not alive then return end
   local function refreshPool(phase)
    if not autoEnabled or poolRequestPhase==phase then return end
    poolRequestPhase=phase
    poolReady=false;eligible={}
    task.spawn(function()
     if not alive or not allowed or generation~=phase then return end
     local success,data=pcall(gameService.getEquippableDisguises)
     if not alive or generation~=phase or not allowed then return end
     local normalized=success and setOf(data) or nil
     eligible=normalized or {};poolReady=normalized~=nil
     serviceStatus=poolReady and 'Round pool ready' or 'Round pool unavailable'
     if poolReady then
      browsePool=normalized;browseReady=true;browseVerifiedAt=os.clock()
     else
      poolRequestPhase=nil
      warn('[Kitty V16.7 disguise] equippable pool unavailable: '..tostring(success and type(data) or data))
      task.delay(2,function() if alive and autoEnabled and allowed and generation==phase and not poolReady then refreshPool(phase) end end)
     end
     maybeChoose();refreshPicker()
    end)
   end
   requestPool=refreshPool
   local function receivePicked(data)
    if not alive then return end
    local normalized=setOf(data);taken=normalized or {};takenReady=normalized~=nil
    maybeChoose();refreshPicker()
   end
   local function receiveAllowed(value)
    if not alive then return end
    local nextAllowed=value==true
    if allowed==nextAllowed then return end
    allowed=nextAllowed;generation+=1;attempted=false;poolReady=false;eligible={}
    if allowed then
     selectionStatus=autoEnabled and 'Waiting for available pool' or 'Off'
     -- Prioritize the preferred choice only if current taken state is known.
     local ok,picked=pcall(function() return gameService.pickedDisguises:get() end)
     if ok then local normalized=setOf(picked);taken=normalized or {};takenReady=normalized~=nil end
     maybeChoose()
     if not attempted then refreshPool(generation) end
     refreshPicker()
    else
     if not autoEnabled then selectionStatus='Off' end
     refreshPicker()
    end
   end
   track(gameService.pickedDisguises:observe(receivePicked),roundSubscriptions)
   track(gameService.canPickDisguise:observe(receiveAllowed),roundSubscriptions)
   receivePicked(gameService.pickedDisguises:get())
   receiveAllowed(gameService.canPickDisguise:get())
   roundConnected=true
   serviceStatus='Round observer connected';refreshPicker();maybeChoose()
  end)
  roundStarting=false
  if not ok and alive then
   for _,c in ipairs(roundSubscriptions) do disconnect(c) end;table.clear(roundSubscriptions)
   gameService=nil;allowed=false;poolReady=false;takenReady=false;generation+=1
   autoEnabled=false;selectionStatus='Off';serviceStatus='Round service not ready; enable after loading';refreshPicker();warn('[Kitty Mafia] '..tostring(err))
  end
 end)
end
-- Read the existing services only when the player opens the Disguises tab or picker.
-- Watch catalog replication without requesting or initializing any game service.
local catalogConnections={}
local catalogPending=false
local function scheduleCatalogRefresh()
 catalogDirty=true
 if catalogPending or not alive or not gui.Enabled or selected~='Disguises' then return end
 catalogPending=true
 task.delay(.7,function()
  catalogPending=false
  if alive and gui.Enabled and selected=='Disguises' and catalogDirty then
   catalogDirty=false;refreshCatalog();rebuildCollection();refreshPicker()
  end
 end)
end
local function isCatalogNode(o,folder)
 if not (o:IsA('Folder') or o:IsA('Model')) then return false end
 local parent=o.Parent
 while parent and parent~=folder do
  if not parent:IsA('Folder') then return false end
  parent=parent.Parent
 end
 return parent==folder
end
local function watchCatalog()
 for _,c in ipairs(catalogConnections) do disconnect(c) end
 table.clear(catalogConnections)
 local folder=RS:FindFirstChild('Disguises')
 if folder then
  table.insert(catalogConnections,folder.DescendantAdded:Connect(function(o)
   if isCatalogNode(o,folder) then scheduleCatalogRefresh() end
  end))
  table.insert(catalogConnections,folder.DescendantRemoving:Connect(function(o)
   if isCatalogNode(o,folder) then scheduleCatalogRefresh() end
  end))
 end
 scheduleCatalogRefresh()
end
bind(RS.ChildAdded,function(o) if o.Name=='Disguises' then watchCatalog() end end)
bind(RS.ChildRemoved,function(o) if o.Name=='Disguises' then watchCatalog() end end)
watchCatalog()
onDisguisesOpened=function(force)
 if not alive or not gui.Enabled or selected~='Disguises' then return end
 if catalogDirty or force then catalogDirty=false;refreshCatalog() end
 rebuildCollection();refreshPicker()
 if chosen and not viewport.CurrentCamera then showPreview(catalog[chosen.name] or chosen) end
 refreshInventory(force==true);refreshBrowsePool(force==true)
end
onDisguisesHidden=clearPreview
onMenuVisibility=function()
 if not alive then return end
 if not gui.Enabled then clearPreview()
 elseif selected=='Disguises' then onDisguisesOpened(false) end
end
bind(gui:GetPropertyChangedSignal('Enabled'),onMenuVisibility)
refreshPicker()
-- V15.1: isolate overlay locals from the main menu function.
configHooks.disguise={get=function() return {auto=autoEnabled,preferred=preferred} end,apply=function(data)
 if type(data)~='table' then return end
 preferred=type(data.preferred)=='string' and #data.preferred<=160 and data.preferred or nil
 autoEnabled=data.auto==true;selectionStatus=autoEnabled and 'Waiting for selection phase' or 'Off';refreshPicker()
 if autoEnabled then startRoundObserver();if allowed and not poolReady and requestPool then requestPool(generation) end;maybeChoose() end
end}
configHooks.emp={get=function() return empEnabled end,apply=function(v)
 if type(v)~='boolean' then return false end
 -- On auto-load the game's visual controller may still be initializing.
 for attempt=1,5 do
  if not alive then return false end
  if setEmpEnabled(v) then return true end
  if attempt<5 then task.wait(.6) end
 end
 return false
end}
local identityCard=card('Identity','Roblox account overlay' ,'Displays public username and avatar below player ESP labels.',100)
do
 local toggle
 toggle=button(identityCard,'Account identity: OFF',UDim2.fromOffset(12,58),UDim2.new(1,-24,0,30),function()
  accountIdentityEnabled=not accountIdentityEnabled;toggle.Text='Account identity: '..(accountIdentityEnabled and 'ON' or 'OFF')
 end)
 configHooks.identity={get=function() return accountIdentityEnabled end,apply=function(v) if type(v)=='boolean' then accountIdentityEnabled=v;toggle.Text='Account identity: '..(v and 'ON' or 'OFF') end end}
end
local function setupOverlay()
 local CS=game:GetService('CollectionService')
 local Run=game:GetService('RunService')
 local opts={players=true,medkits=false,votes=false,boxes=true}
 local appearance={playerSize=100,medkitSize=100,playerFill=45,medkitFill=45,sliders={},ranges={},drag=nil}
 local factions={mafia='mafia',witch='mafia',harbinger='veil',mirage='veil',poisoner='veil',saboteur='veil',civilian='town',detective='town',doctor='town',detainer='town',judge='town',suppressor='town',vigilante='town',janitor='town',jester='neutral',bodyguard='dynamic',veil='veil'}
 local factionColors={mafia=rgb('FF3333'),veil=rgb('FFDD00'),town=rgb('44DD77'),neutral=rgb('BB77FF'),dynamic=rgb('AAAAAA')};local doctorColor=rgb('429DFF');local vigilanteColor=rgb('B66BFF')
 appearance.stab={samples={},pending={},events={},roles={},serial=0,experimental=false,testRoles={}}
 appearance.roleColors={};appearance.roleRGB={};appearance.roleDefaults={mafia='FF3333',veil='FFDD00',vigilante='B66BFF',doctor='429DFF',janitor='44DD77'}
 -- Presentation only. Semantic role/faction evidence never reads the palette.
 appearance.theme='Basic'
 appearance.themeOrder={"Basic","Christmas","Sakura","Spooky","1900s Noir","Cyberpunk","Frostbite","Royal Gold","Blood Moon","Oceanic"}
 appearance.themes={
  ["Basic"]={banner="CLASSIC",font=Enum.Font.GothamBold,bg='242235',deep='0A0B13',ink='F5F7FF',footer='242A37',radius=8,stroke=1.2,alpha=0.24,outline=0.4,angle=100,accent=3,rotation=45,colors={mafia='FF3333',veil='FFDD00',town='44DD77',vigilante='B66BFF',doctor='429DFF',janitor='44DD77',neutral='BB77FF',dynamic='AAAAAA',unknown='E7E7E7',medkit='FFD54F'}},
  ["Christmas"]={banner="WINTER HOLIDAY",font=Enum.Font.Cartoon,bg='17372B',deep='0A1714',ink='FFF5DF',footer='244637',radius=10,stroke=2,alpha=0.12,outline=0.24,angle=115,accent=4,rotation=0,colors={mafia='FF525D',veil='FFD268',town='54E5A0',vigilante='C6A4FF',doctor='8DEBFF',janitor='95D66A',neutral='FFB5DC',dynamic='C7D4D1',unknown='F6F7EA',medkit='A4F7C0'}},
  ["Sakura"]={banner="CHERRY BLOSSOM",font=Enum.Font.Garamond,bg='45233B',deep='201223',ink='FFF0F8',footer='4D3047',radius=13,stroke=1.8,alpha=0.12,outline=0.26,angle=115,accent=3,rotation=45,colors={mafia='FF668D',veil='FFDAA0',town='A2E6C5',vigilante='D6ABFF',doctor='93C8FF',janitor='D1EBA0',neutral='F8B6EE',dynamic='D4B6C9',unknown='FFE2EF',medkit='FFBFD7'}},
  ["Spooky"]={banner="MIDNIGHT HAUNT",font=Enum.Font.Fantasy,bg='392544',deep='110E1D',ink='FFF0D6',footer='34213C',radius=4,stroke=2.2,alpha=0.08,outline=0.18,angle=125,accent=4,rotation=45,colors={mafia='FF7845',veil='E5D254',town='93F179',vigilante='CE85FF',doctor='73D7E8',janitor='A8EC63',neutral='FF8ECD',dynamic='C6B9A3',unknown='F2E8D9',medkit='C9F56D'}},
  ["1900s Noir"]={banner="THE NIGHT GAZETTE",font=Enum.Font.Bodoni,bg='3A2D24',deep='16110E',ink='F7E6C7',footer='3D3127',radius=3,stroke=1.7,alpha=0.1,outline=0.32,angle=90,accent=2,rotation=0,colors={mafia='E78B72',veil='E6C16C',town='A9C99A',vigilante='CAB2D9',doctor='A2C8D4',janitor='C6C88A',neutral='D2A3B8',dynamic='B8AE9D',unknown='EADDC7',medkit='E5D6A2'}},
  ["Cyberpunk"]={banner="NEON DISTRICT",font=Enum.Font.SciFi,bg='29205A',deep='090B20',ink='E7F9FF',footer='292953',radius=2,stroke=2.4,alpha=0.03,outline=0.12,angle=30,accent=4,rotation=45,colors={mafia='FF4A99',veil='FFE83D',town='58FFAE',vigilante='BD74FF',doctor='49E6FF',janitor='A7FF50',neutral='FF9DF1',dynamic='A4B2DA',unknown='DAF7FF',medkit='73FFE6'}},
  ["Frostbite"]={banner="ARCTIC SIGNAL",font=Enum.Font.GothamBlack,bg='203A53',deep='0C1928',ink='F0FAFF',footer='294459',radius=10,stroke=1.8,alpha=0.12,outline=0.22,angle=145,accent=3,rotation=45,colors={mafia='FF8295',veil='FFE6A1',town='9EF3D7',vigilante='C0A9FF',doctor='67CFFF',janitor='C5F4AD',neutral='E3C5FF',dynamic='BBCDDC',unknown='E4F6FF',medkit='B0F1FF'}},
  ["Royal Gold"]={banner="IMPERIAL SEAL",font=Enum.Font.Antique,bg='44331C',deep='17120D',ink='FFF1D1',footer='4A3824',radius=7,stroke=2.3,alpha=0.08,outline=0.24,angle=90,accent=4,rotation=45,colors={mafia='F47A7A',veil='FFD35B',town='8BD9A0',vigilante='D4A9F4',doctor='8FC9FC',janitor='C7DD83',neutral='F8B5CF',dynamic='D8C8AE',unknown='FCE9BD',medkit='FFE4A0'}},
  ["Blood Moon"]={banner="CRIMSON ECLIPSE",font=Enum.Font.GothamBlack,bg='491F2D',deep='190B16',ink='FFF0F1',footer='422331',radius=6,stroke=2.1,alpha=0.08,outline=0.16,angle=130,accent=4,rotation=45,colors={mafia='FF4163',veil='FFC66D',town='9EE6AB',vigilante='D28DFF',doctor='72D5EE',janitor='C5E582',neutral='FF8DC6',dynamic='C7B5BF',unknown='FFE0E4',medkit='FFB4C8'}},
  ["Oceanic"]={banner="DEEP SEA",font=Enum.Font.GothamMedium,bg='164454',deep='091C2B',ink='E4FFFF',footer='1D4656',radius=14,stroke=1.9,alpha=0.1,outline=0.2,angle=155,accent=3,rotation=0,colors={mafia='FF8B83',veil='FFE08B',town='60E8BF',vigilante='BAA2FF',doctor='54D6FF',janitor='B3F28E',neutral='F4ACEC',dynamic='A5C8D0',unknown='DDF8FC',medkit='73F5DD'}},
 }
 function appearance.getTheme() return appearance.themes[appearance.theme] or appearance.themes.Basic end
 function appearance.themeColor(key,base)
  local side=factions[key] or key
  local custom=appearance.roleRGB[key] or appearance.roleRGB[side]
  if custom then return custom end
  if appearance.theme=='Basic' then return base end
  local palette=appearance.getTheme().colors
  local color=rgb(palette[key] or palette[side] or palette.unknown)
  local shades={witch=.26,harbinger=.05,mirage=.22,poisoner=-.17,saboteur=-.06,detective=.18,detainer=-.12,judge=.28,suppressor=-.05,bodyguard=.12,jester=.15}
  local tint=not palette[key] and shades[key]
  if tint then color=color:Lerp(tint>0 and rgb('FFFFFF') or rgb('000000'),math.abs(tint)) end
  return color
 end
 function appearance.themeDefault(key) return appearance.theme=='Basic' and appearance.roleDefaults[key] or appearance.getTheme().colors[key] or appearance.roleDefaults[key] end
 local roleTypes={{'teammateWitch','witch'},{'teammateHarbinger','harbinger'},{'teammateMirage','mirage'},{'teammatePoisoner','poisoner'},{'teammateSaboteur','saboteur'},{'teammateBodyguard','bodyguard'},{'teammate','mafia'}}
 local teamRoles={};local teamFaction=nil;local ownTeamRoles={};local ownTeamRequest={role=nil,last=-math.huge,busy=false,revision=0};local roleSourceBusy={};local nativeRoleState={};local revealedRoles={};local roleHooks={};local roleBound={};local redacted=false;local redactionKnown=false;local lastSwaps=nil;local lastRoundStarted=nil
 local function normalizeRole(value)
  if type(value)~='string' then return nil end
  local id=string.lower(value)
  if factions[id] then return id end
  return nil
 end
 local inferred={};local weaponEvidence={};local empEvidence={};local channelEvidence={};local experimentalChannels=true;local doorHooks={};local doorFolder=nil;local doorFolderHooks={};local doorPositions={}
 local notices={enabled=false,duration=5,seen={},recent={},queue={},visible={},guns={},terror={},haunts={},hauntFacing={},lastHaunt=-math.huge,lastHauntActor=nil,lastHauntText=nil,deduced={},roster=nil,layer=nil,holder=nil}
 function notices:name(plr)
  local char=plr.Character;local name=plr:GetAttribute('DisguiseName') or (char and char:GetAttribute('DisguiseName'))
  return type(name)=='string' and name~='' and name or plr.DisplayName
 end
 function notices:clear(reset)
  table.clear(self.queue);table.clear(self.recent)
  for _,entry in ipairs(self.visible) do entry:Destroy() end
  table.clear(self.visible)
  if reset then table.clear(self.seen);table.clear(self.guns);table.clear(self.terror);table.clear(self.haunts);table.clear(self.hauntFacing);self.lastHaunt=-math.huge;self.lastHauntActor=nil;self.lastHauntText=nil;table.clear(self.deduced);if self.deducedSides then table.clear(self.deducedSides) end;self.roster=nil;self.rosterUsers=nil;self.rosterChanged=false;self.veilActions={};self.veilLiving={};self.omenPair=nil;self.veilLoss=false;self.omenReasons={};self.veilPhaseName=nil;self.nightVeil=nil;self.witchLeft=false;self.mafiaDeparted={};self.lastMafia=nil;self.lastMafiaCandidate=nil end
 end
 function notices:pump()
  if not alive or (not self.enabled and not (self.queue[1] and self.queue[1].force)) then return end
  local tween=game:GetService('TweenService')
  if not self.layer or not self.layer.Parent then
   self.layer=new('ScreenGui',{Name='KittyMafiaNotifications',ResetOnSpawn=false,DisplayOrder=101,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)
   self.holder=new('Frame',{AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-16,1,-18),Size=UDim2.fromOffset(342,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1},self.layer)
   new('UIListLayout',{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Bottom},self.holder)
  end
  while #self.visible<5 and #self.queue>0 and (self.enabled or self.queue[1].force) do
   local item=table.remove(self.queue,1)
   local color=item.color or rgb('E6E6E6')
   local titleText=item.title or 'NOTICE'
   local factionNotice=titleText=='MAFIA MEMBER' or titleText=='VEIL MEMBER'
   local glyph=factionNotice and (titleText=='MAFIA MEMBER' and 'M' or 'V') or (titleText:find('STAB',1,true) or titleText:find('KNIFE',1,true)) and '!' or titleText:find('GUN',1,true) and '!' or titleText:find('WITCH',1,true) and 'W' or titleText:find('DOCTOR',1,true) and '+' or titleText:find('JANITOR',1,true) and 'J' or '◆'
   local size=game:GetService('TextService'):GetTextSize(item.text,13,Enum.Font.GothamMedium,Vector2.new(250,1000))
   local height=math.max(86,math.ceil(size.Y)+54)
   local slot=new('Frame',{Size=UDim2.new(1,0,0,height),BackgroundTransparency=1,LayoutOrder=item.order,ClipsDescendants=true},self.holder)
   local box=new('Frame',{Position=UDim2.fromOffset(45,0),Size=UDim2.fromScale(1,1),BackgroundColor3=rgb('FFFFFF'),BorderSizePixel=0},slot);round(box,13)
   new('UIGradient',{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,color:Lerp(rgb('2B2339'),.77)),ColorSequenceKeypoint.new(.45,rgb('292738')),ColorSequenceKeypoint.new(1,rgb('171722'))}),Rotation=35},box)
   new('UIStroke',{Thickness=1.5,Color=color:Lerp(rgb('FFFFFF'),.25),Transparency=.12,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},box)
   local rail=new('Frame',{Position=UDim2.fromOffset(7,12),Size=UDim2.new(0,3,1,-24),BackgroundColor3=color,BorderSizePixel=0},box);round(rail,3)
   new('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.65),NumberSequenceKeypoint.new(.5,0),NumberSequenceKeypoint.new(1,.65)}),Rotation=90},rail)
   local iconBox=new('Frame',{Position=UDim2.fromOffset(18,17),Size=UDim2.fromOffset(42,42),BackgroundColor3=color:Lerp(rgb('414557'),.55),BorderSizePixel=0},box);round(iconBox,12)
   new('UIStroke',{Thickness=1,Color=color,Transparency=.55},iconBox)
   new('TextLabel',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=glyph,Font=Enum.Font.GothamBold,TextSize=19,TextColor3=color:Lerp(rgb('FFFFFF'),.55)},iconBox)
   new('TextLabel',{Position=UDim2.fromOffset(72,23),Size=UDim2.new(1,-86,0,17),BackgroundTransparency=1,Text=titleText,Font=Enum.Font.GothamBold,TextSize=12,TextColor3=color:Lerp(rgb('FFFFFF'),.48),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},box)
   new('TextLabel',{Position=UDim2.fromOffset(72,43),Size=UDim2.new(1,-86,1,-54),BackgroundTransparency=1,Text=item.text,Font=Enum.Font.GothamMedium,TextSize=13,TextColor3=rgb('F4F4F6'),TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top},box)
   new('TextLabel',{Position=UDim2.fromOffset(72,7),Size=UDim2.new(1,-86,0,12),BackgroundTransparency=1,Text='KITTY  /  FIELD INTEL',Font=Enum.Font.GothamMedium,TextSize=9,TextColor3=rgb('D1D7E7'),TextXAlignment=Enum.TextXAlignment.Left},box)
   local track=new('Frame',{Position=UDim2.new(0,13,1,-7),Size=UDim2.new(1,-26,0,3),BackgroundColor3=rgb('30313A'),BorderSizePixel=0},box);round(track,2)
   local progress=new('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=color,BorderSizePixel=0},track);round(progress,2)
   table.insert(self.visible,slot)
   local duration=math.max(2,self.duration)
   tween:Create(box,TweenInfo.new(.24,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.fromOffset(0,0)}):Play()
   tween:Create(progress,TweenInfo.new(duration,Enum.EasingStyle.Linear),{Size=UDim2.fromScale(0,1)}):Play()
   task.delay(duration,function()
    if not table.find(self.visible,slot) or not slot.Parent then return end
    tween:Create(box,TweenInfo.new(.18,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Position=UDim2.fromOffset(360,0)}):Play()
    task.delay(.19,function()
     local index=table.find(self.visible,slot);if not index then return end
     table.remove(self.visible,index);slot:Destroy();self:pump()
    end)
   end)
  end
 end
 function notices:push(key,title,text,color,force)
  if (not self.enabled and not force) or not alive or self.seen[key] then return end
  title=type(title)=='string' and title~='' and title or 'NOTICE'
  text=type(text)=='string' and text~='' and text or 'An event was observed.'
  local now=os.clock()
  -- Repeated action notices expire from the dedupe cache; role discoveries remain round-scoped.
  for k,untilAt in pairs(self.recent) do if untilAt<=now then self.recent[k]=nil end end
  if self.recent[key] or #self.queue>=50 then return end
  if key:match('^role:') or key:match('^deduce:') or key:match('^mafia%-member:') or key:match('^veil%-member:') or key:match('^last%-mafia:') then self.seen[key]=true
  else self.recent[key]=now+20 end
  self.serial=(self.serial or 0)+1
  local item={title=title,text=text,color=color,order=self.serial,force=force==true}
  if force then table.insert(self.queue,1,item) else table.insert(self.queue,item) end;self:pump()
 end
 actionToast=function(role,message,force)
  local now=os.clock();notices.actionTimes=notices.actionTimes or {}
  if now-(notices.actionTimes[role] or -math.huge)<1.2 then return end
  notices.actionTimes[role]=now
  notices:push('action-warning:'..role..':'..tostring(now),role=='doctor' and 'DOCTOR HEAL RETURN' or 'MAFIA STAB RETURN',message,rgb(switchStyle.hex),force)
 end
 local function clearRoleData()
  table.clear(appearance.stab.samples);table.clear(appearance.stab.pending);table.clear(appearance.stab.events);table.clear(appearance.stab.roles);table.clear(appearance.stab.testRoles)
  appearance.poisonEpoch=(appearance.poisonEpoch or 0)+1
  if appearance.janitorActions then table.clear(appearance.janitorActions) end
  if appearance.doctorAudio then table.clear(appearance.doctorAudio) end
  table.clear(teamRoles);teamFaction=nil;table.clear(ownTeamRoles);ownTeamRequest.revision+=1;ownTeamRequest.last=-math.huge;ownTeamRequest.busy=false;ownTeamRequest.role=nil;table.clear(nativeRoleState);table.clear(revealedRoles);table.clear(inferred);table.clear(weaponEvidence);table.clear(empEvidence);table.clear(channelEvidence);table.clear(doorPositions);notices:clear(true)
 end
 local function stopDoors()
  for _,c in pairs(doorHooks) do disconnect(c) end;table.clear(doorHooks)
  for _,c in ipairs(doorFolderHooks) do disconnect(c) end;table.clear(doorFolderHooks);doorFolder=nil;table.clear(doorPositions)
 end
 local function stopRoleHooks()
  for _,c in ipairs(roleHooks) do disconnect(c) end
  table.clear(roleHooks);table.clear(roleBound);table.clear(roleSourceBusy);clearRoleData();redacted=false;redactionKnown=false;lastSwaps=nil;lastRoundStarted=nil
 end
 local playerColor=rgb('E7E7E7');local medColor=rgb('FFD54F')
 local maxHighlights=24;local lightweight=false
 local activePhases={Discussion=true,Night=true,Day=true,Voting=true}
 local overlay=nil;local worldOverlay=nil;local tickConnection=nil;local hooks={};local marks={};local medkits={};local buttons={};local epoch=0
 local svc,hl,empBus,roleCtrl=nil,nil,nil,nil
 local ownRoleCache=nil;local roleServiceCache=nil;local resolvingCore=false;local resolvingOptional=false;local lastErrorAt=-math.huge;local lastError=nil
 local clueConnection=nil;local clues={};local activeNight=false
 local recoveryStates={} -- recent recovery evidence; proximity is never an exact role confirmation
 local silenceNotes={marked={},selfSilenced=false,serial=0,phase=nil,started=nil,connections={},closed=false,experimental=false,history={},samples={},meetingAt=nil,scanPhase=nil,diagnostic=nil,lastPublic={},flags={},speakers={},meetingMessages=0}
 -- Keep real totals separate from visible pointing observations.
 local voteState={previous=nil,changes={},counts={},leaders={},rows={},source=nil,phase=nil,signature=nil,public=nil,received=false,looks={},guesses={},pointPositions={}}
 function voteState:reset()
  self.previous=nil;self.source=nil;self.phase=nil;self.signature=nil;self.public=nil;self.received=false
  table.clear(self.changes);table.clear(self.counts);table.clear(self.leaders);table.clear(self.rows);table.clear(self.looks);table.clear(self.guesses);table.clear(self.pointPositions)
  if self.layer then self.layer:Destroy();self.layer=nil end
 end
 function voteState:observeLooks(players,phase,now)
  if phase~='Voting' then table.clear(self.looks);table.clear(self.guesses);table.clear(self.pointPositions);return end
  local roster={}
  for _,p in ipairs(players) do
   local c=p.Character;local h=c and c:FindFirstChildOfClass('Humanoid');local head=c and c:FindFirstChild('Head');local root=c and c:FindFirstChild('HumanoidRootPart')
   if c and c:IsDescendantOf(workspace) and h and h.Health>0 and head and head:IsA('BasePart') and root and root:IsA('BasePart') and not p:GetAttribute('Dead') and not c:GetAttribute('Dead') and not p:GetAttribute('Downed') and not c:GetAttribute('Downed') and not p:GetAttribute('Detained') and not c:GetAttribute('Detained') then
    local name=p:GetAttribute('RedactedLabel')
    if type(name)~='string' or name=='' then name=p:GetAttribute('DisguiseName') or c:GetAttribute('DisguiseName') end
    if type(name)~='string' or name=='' then name=h.DisplayName end
    roster[p.UserId]={player=p,char=c,head=head,root=root,name=name}
   end
  end
  local function partDistance(part,point)
   local localPoint=part.CFrame:PointToObjectSpace(point);local half=part.Size*.5
   return Vector3.new(math.max(0,math.abs(localPoint.X)-half.X),math.max(0,math.abs(localPoint.Y)-half.Y),math.max(0,math.abs(localPoint.Z)-half.Z)).Magnitude
  end
  local function pickEndpoint(uid,point)
   local best,first,second=nil,math.huge,math.huge
   for tid,v in pairs(roster) do
    if tid~=uid and (v.root.Position-point).Magnitude<8 then
     local distance=math.huge
     for _,part in ipairs(v.char:GetChildren()) do
      if part:IsA('BasePart') and part.Name~='HumanoidRootPart' and part.Transparency<.98 then distance=math.min(distance,partDistance(part,point)) end
     end
     if distance<first then second=first;first=distance;best=tid elseif distance<second then second=distance end
    end
   end
   if best and first<=1.35 and second-first>=.35 then return best end
  end
  local nextLooks,nextCounts={},{}
  for uid,v in pairs(roster) do
   if v.player~=player then
    local c=v.char
    local entry=self.pointPositions[uid]
    if entry and entry.character~=c then self.pointPositions[uid]=nil;entry=nil end
    local target,aimPoint
    if entry then
     -- Native pointingService.updateArmPointing is the same world position
     -- used by pointingController to animate the remote arm. 'r' means release.
     if entry.position then target=pickEndpoint(uid,entry.position);aimPoint=entry.position end
    end
    if not target and (not entry or entry.position~=nil) then
     -- If the public endpoint does not resolve, retry the visible arm ray.
     -- Do not substitute head direction or infer a target from nearby angles.
     local arm=c:FindFirstChild('RightUpperArm');local lower=c:FindFirstChild('RightLowerArm');local hand=c:FindFirstChild('RightHand')
     local joint=arm and arm:FindFirstChild('RightShoulder')
     if arm and arm:IsA('BasePart') and lower and lower:IsA('BasePart') and hand and hand:IsA('BasePart') and joint and joint:IsA('Motor6D') and joint.Part0 and not c:FindFirstChild('Gun') and not c:FindFirstChild('Flashlight') and not c:FindFirstChild('Minigun') then
      local origin=(joint.Part0.CFrame*joint.C0).Position
      local av=hand.Position-origin;local fore=hand.Position-lower.Position
      local _,angle=joint.Transform:ToAxisAngle()
      if av.Magnitude>.25 and fore.Magnitude>.1 and angle>.18 and math.abs(av.Unit.Y)<.92 and av.Unit:Dot(fore.Unit)>.75 then
       local ray=RaycastParams.new();ray.FilterType=Enum.RaycastFilterType.Exclude;ray.FilterDescendantsInstances={c};ray.IgnoreWater=true
       local function trace(direction)
        local hit=workspace:Raycast(hand.Position,direction*120,ray)
        if hit then
         for tid,dest in pairs(roster) do
          if tid~=uid and hit.Instance:IsDescendantOf(dest.char) then return tid,hit.Position end
         end
        end
       end
       local first,firstPoint=trace(fore.Unit)
       local second,secondPoint=trace(av.Unit)
       if first and (not second or first==second) then target=first;aimPoint=firstPoint
       elseif second and not first then target=second;aimPoint=secondPoint end
      end
     end
    end
    if target then
     local old=self.looks[uid];local dest=roster[target]
     local continuous=old and old.target==target and old.char==c and old.targetChar==dest.char and now-old.last<=1.2
     local since=continuous and old.since or now
     local stable=now-since>=.12
     -- A steady visible point is an estimated lock, not a submitted ballot.
      local relativeAim=aimPoint and dest.root.CFrame:PointToObjectSpace(aimPoint) or nil
      local steady=continuous and relativeAim and old.aimAnchor and (relativeAim-old.aimAnchor).Magnitude<=.35
      local aimSince=steady and old.aimSince or now
      local aimAnchor=steady and old.aimAnchor or relativeAim
      local held=relativeAim~=nil and now-aimSince>=1.5
     nextLooks[uid]={target=target,char=c,targetChar=dest.char,name=dest.player==player and 'YOU' or dest.name,since=since,last=now,stable=stable,held=held,aimAnchor=aimAnchor,aimSince=aimSince}
     if held then nextCounts[target]=(nextCounts[target] or 0)+1 end
    end
   end
  end
  self.looks=nextLooks;self.guesses=nextCounts
 end
 function voteState:tick(enabled,tally,players,phase)
  if not enabled then self:reset();return end
  local source=type(tally)=='table' and 'public' or 'waiting'
  local counts={};local entries={};local total,top,leaders=0,0,0
  if source=='public' then
   for uid,count in pairs(tally) do
    uid=tonumber(uid);count=tonumber(count)
    if uid and uid>0 and uid%1==0 and count and count>=0 and count<math.huge and count%1==0 then counts[uid]=count end
   end
  end
  local now=os.clock()
  if self.phase~=phase then table.clear(self.looks);table.clear(self.guesses) end
  -- An observation failure must never break the existing native count path.
  if not pcall(self.observeLooks,self,players,phase,now) then table.clear(self.looks);table.clear(self.guesses) end
  for _,plr in ipairs(players) do
   local char=plr.Character
   if not plr:GetAttribute('Dead') and (not char or not char:GetAttribute('Dead')) then
    local uid=plr.UserId;local n=counts[uid]
    if source=='public' then n=n or 0
    else
     local billboard=char and char:FindFirstChild('voteBillboard')
     local text=billboard and billboard:FindFirstChild('Votes')
     n=text and (text:IsA('TextLabel') or text:IsA('TextButton')) and tonumber(text.Text) or nil
     if n and n>=0 and n<math.huge and n%1==0 then counts[uid]=n else n=nil end
    end
    if n~=nil then
     local name=plr:GetAttribute('RedactedLabel')
     if type(name)~='string' or name=='' then name=plr:GetAttribute('DisguiseName') or (char and char:GetAttribute('DisguiseName')) end
     if type(name)~='string' or name=='' then local h=char and char:FindFirstChildOfClass('Humanoid');name=h and h.DisplayName or plr.DisplayName end
     if plr==player then name=name..' (YOU)' end
     entries[#entries+1]={uid=uid,name=name,count=n};total+=n;top=math.max(top,n)
    end
   end
  end
  if source~='public' and #entries>0 then source='native' end
  if self.source~=source or self.phase~=phase then self.previous=nil;table.clear(self.changes) end
  self.source=source;self.phase=phase;table.clear(self.leaders)
  for _,e in ipairs(entries) do
   if top>0 and e.count==top then leaders+=1;self.leaders[e.uid]=true end
   if self.previous and self.previous[e.uid]~=nil and self.previous[e.uid]~=e.count then
    self.changes[e.uid]={delta=e.count-self.previous[e.uid],untilAt=now+3}
   end
   counts[e.uid]=e.count
  end
  for uid,ch in pairs(self.changes) do if ch.untilAt<=now or counts[uid]==nil then self.changes[uid]=nil end end
  self.previous=table.clone(counts);self.counts=counts;self.tied=leaders>1
  table.sort(entries,function(x,y) if x.count==y.count then return x.uid<y.uid end;return x.count>y.count end)

 end
 function voteState:label(plr)
  local lines={};local uid=plr.UserId;local n=self.counts[uid];local look=self.looks[uid]
  if look and look.stable then lines[#lines+1]=(look.held and 'VOTED ' or 'EYEING ')..look.name end
  local estimated=self.phase=='Voting' and (self.guesses[uid] or 0) or 0
  if n~=nil then
   lines[#lines+1]=string.format('%d %s',n,n==1 and 'VOTE' or 'VOTES')
   if estimated>0 and estimated~=n then lines[#lines+1]=string.format('%d EST. %s',estimated,estimated==1 and 'VOTE' or 'VOTES') end
  elseif estimated>0 then
   lines[#lines+1]=string.format('%d %s (EST.)',estimated,estimated==1 and 'VOTE' or 'VOTES')
  end
  return #lines>0 and table.concat(lines,'\n') or nil
 end
 local function clearClues()
  table.clear(clues);activeNight=false
 end
 local function stopClues()
  if clueConnection then disconnect(clueConnection);clueConnection=nil end
  clearClues()
 end
 local statusText
 local roleDiagnostics={}
 local function reportRole(key,message)
  if roleDiagnostics[key]==message then return end
  roleDiagnostics[key]=message
  print('[Kitty V16.21 roles] '..key..': '..message)
 end
 local function countEntries(t) local n=0;for _ in pairs(t) do n=n+1 end;return n end
 local function releaseNative(m)
  if not m.native then return end
  local h=m.native
  if h.Parent then
   for k,v in pairs(m.nativeOriginal or {}) do
    pcall(function() if m.nativeApplied and h[k]==m.nativeApplied[k] then h[k]=v end end)
   end
  end
  m.native=nil;m.nativeOriginal=nil;m.nativeApplied=nil
 end
 local function styleNative(m,h,color)
  if m.native~=h then releaseNative(m);m.native=h;m.nativeOriginal={};m.nativeApplied={} end
  local desired={FillColor=color,FillTransparency=appearance.playerFill/100,OutlineTransparency=appearance.getTheme().outline,OutlineColor=color,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop}
  for k,v in pairs(desired) do
   if m.nativeApplied[k]==nil or h[k]~=m.nativeApplied[k] then m.nativeOriginal[k]=h[k] end
   if h[k]~=v then h[k]=v end
   m.nativeApplied[k]=v
  end
 end
 local function clearMark(target)
  local m=marks[target];if not m then return end
  marks[target]=nil;pcall(releaseNative,m)
  for _,key in ipairs({'highlight','empMarker','bill'}) do local obj=m[key];if obj then pcall(function() obj:Destroy() end) end;m[key]=nil end
 end
 local function clearMarks()
  for target in pairs(marks) do clearMark(target) end
 end
 local function stop()
  epoch+=1
  if tickConnection then disconnect(tickConnection);tickConnection=nil end
  for _,c in ipairs(hooks) do disconnect(c) end;table.clear(hooks);table.clear(medkits)
  pcall(stopClues);pcall(stopDoors);pcall(function() voteState:reset() end)
  table.clear(recoveryStates);pcall(stopRoleHooks)
  clearMarks();if overlay then pcall(function() overlay:Destroy() end);overlay=nil end
  if worldOverlay then pcall(function() worldOverlay:Destroy() end);worldOverlay=nil end
  svc=nil;hl=nil;empBus=nil;roleCtrl=nil;ownRoleCache=nil;roleServiceCache=nil;table.clear(roleDiagnostics);resolvingCore=false;resolvingOptional=false;lastError=nil
 end
 local function any() return opts.players or opts.medkits end
 local function readRound()
  if not svc then return false,'Waiting for game services' end
  local ok,started,phase,blackout=pcall(function()
   return svc.gameStarted:get(),svc.gamePhase:get(),empBus and empBus.get() or false
  end)
  if not ok then return false,'Waiting for round data' end
  if started~=true or not activePhases[phase] then return false,'Waiting for active round' end
  if blackout and not empEnabled then return false,'Paused during EMP' end
  if player:GetAttribute('Dead') or player:GetAttribute('Detained') then return false,'Paused' end
  local char=player.Character;local hum=char and char:FindFirstChildOfClass('Humanoid')
  if not hum or hum.Health<=0 or char:GetAttribute('Dead') or not char:IsDescendantOf(workspace) then return false,'Waiting for character' end
  return true,'Active',phase
 end
 local function resolveCore(currentEpoch)
  local function valid() return alive and epoch==currentEpoch and any() end
  local client=RS:FindFirstChild('client');local modules=client and client:FindFirstChild('modules')
  if not svc then local ok,v=pcall(existingService,'gameService');if ok and valid() then svc=v end end
  if not valid() then return end
  if not empBus then local m=modules and modules:FindFirstChild('empBlackoutBus');if m then local ok,v=pcall(require,m);if ok and valid() and type(v)=='table' and type(v.get)=='function' then empBus=v end end end
 end
 local function resolveOptional(currentEpoch)
  local function valid() return alive and epoch==currentEpoch and opts.players end
  local client=RS:FindFirstChild('client');local controllers=client and client:FindFirstChild('controllers')
  if not hl then local m=controllers and controllers:FindFirstChild('highlightsController');if m then local ok,v=pcall(require,m);if ok and valid() and type(v)=='table' and type(v.hasType)=='function' then hl=v end end end
  if not valid() then return end
  if not roleCtrl then local m=controllers and controllers:FindFirstChild('roleController');if m then local ok,v=pcall(require,m);if ok and valid() and type(v)=='table' and type(v.getCurrentRole)=='function' then roleCtrl=v end end end
  if not valid() then return end
  local role
  if roleCtrl then local ok,v=pcall(roleCtrl.getCurrentRole);if ok then role=normalizeRole(v) end end
  if not role then local ok,v=pcall(function() return existingService('roleService').role:get() end);if ok then role=normalizeRole(v) end end
  if valid() then ownRoleCache=role or roleServiceCache end
 end
 -- Read the same server-authorized events as PlayersTabProvider.
 -- Subscribe only while overlays are running; never create a second network client.
 local function bindRoleSource(key,subscribe)
  if roleBound[key] or roleSourceBusy[key] then return end
  local currentEpoch=epoch;local token={};roleSourceBusy[key]=token
  task.spawn(function()
   local ok,c=pcall(subscribe)
   if roleSourceBusy[key]~=token or not alive or epoch~=currentEpoch or not opts.players then if ok then disconnect(c) end;return end
   roleSourceBusy[key]=nil
   if ok and c then roleBound[key]=true;table.insert(roleHooks,c);reportRole(key,'subscribed')
   elseif not ok then reportRole(key,'subscription failed: '..tostring(c)) end
  end)
 end
 local function decodeTeamMembers(data,destination)
  table.clear(destination)
  if type(data)~='table' then return end
  local members=type(data.members)=='table' and data.members or data
  for key,ids in pairs(members) do
   local id=normalizeRole(key)
   if key=='witches' then id='witch' elseif key=='bodyguards' then id='bodyguard' end
   if id and type(ids)=='table' then
    for _,uid in pairs(ids) do
     local n=tonumber(uid);if n and n%1==0 then destination[n]=id end
    end
   end
  end
 end
 local function readTeamMembers(data)
  -- CommunionController consumes the existing teamService snapshot: {team, members}.
  -- Never infer awakening from a timer or request another role's network.
  decodeTeamMembers(data,teamRoles)
  local faction=type(data)=='table' and data.team or nil
  teamFaction=(faction=='veil' or faction=='mafia' or faction=='town') and faction or nil
  if teamFaction=='veil' then
   reportRole('veil membership',tostring(countEntries(teamRoles))..' authorized role entries')
  else
   reportRole('veil membership','no Veil team snapshot')
  end
 end
 local function readNativeRoles(data)
  table.clear(nativeRoleState)
  if type(data)~='table' then return end
  for uid,types in pairs(data) do
   local n=tonumber(uid)
   if n and type(types)=='table' then
    for _,d in ipairs(roleTypes) do
     if types[d[1]]==true then nativeRoleState[n]=d[2];break end
    end
   end
  end
 end
 local function refreshCachedRoles()
  local ok,data=pcall(function() return existingService('teamService').teamMembers:get() end)
  if ok then readTeamMembers(data);reportRole('generic team cache',tostring(countEntries(teamRoles))..' entries') end
  local good,types=pcall(function() return existingService('highlightsService').highlights:get() end)
  if good then readNativeRoles(types) end
 end
 local function currentOwnRole()
  return roleServiceCache or ownRoleCache
 end
 -- Read the initial value of the local role's own property exactly as ClientRemoteProperty does.
 -- No new wrapper, no assignment to OnClientInvoke, no reinitialization of serviceUtil.
 local function refreshOwnTeam(phase)
  local own=currentOwnRole()
  if own~='mafia' and own~='witch' then
   if ownTeamRequest.role~=nil then table.clear(ownTeamRoles);ownTeamRequest.role=nil;ownTeamRequest.revision+=1;ownTeamRequest.busy=false end
   return
  end
  if ownTeamRequest.role~=own then
   table.clear(ownTeamRoles);ownTeamRequest.role=own;ownTeamRequest.revision+=1;ownTeamRequest.last=-math.huge;ownTeamRequest.busy=false
  end
  if ownTeamRequest.busy or os.clock()-ownTeamRequest.last<(next(ownTeamRoles) and 8 or 2) then return end
  ownTeamRequest.last=os.clock();ownTeamRequest.busy=true
  local revision,currentEpoch=ownTeamRequest.revision,epoch
  task.spawn(function()
   local ok,result=pcall(function()
    local networks=RS:FindFirstChild('RoleNetworks');local folder=networks and networks:FindFirstChild(own)
    local remote=folder and folder:FindFirstChild('teamMembers')
    assert(remote and remote:IsA('RemoteFunction'),'local role teamMembers property unavailable')
    local packages=RS:FindFirstChild('sharedPackages');local index=packages and packages:FindFirstChild('_Index')
    local package=index and index:FindFirstChild('bubshayz_network@8.1.1')
    local network=package and package:FindFirstChild('network');local utilities=network and network:FindFirstChild('utilities')
    local module=utilities and utilities:FindFirstChild('networkUtil')
    assert(module and module:IsA('ModuleScript'),'networkUtil unavailable')
    local codec=require(module)
    if not alive or epoch~=currentEpoch or ownTeamRequest.revision~=revision then return nil end
    local payload=remote:InvokeServer()
    if payload==nil then return nil end
    return codec.deserializeAndUnpack(remote,payload)
   end)
   if not alive or epoch~=currentEpoch or ownTeamRequest.revision~=revision then return end
   ownTeamRequest.busy=false
   if ok and type(result)=='table' then
    decodeTeamMembers(result,ownTeamRoles)
    reportRole('local '..own..' team',tostring(countEntries(ownTeamRoles))..' entries')
   elseif not ok then reportRole('local '..own..' team','read failed: '..tostring(result))
   else reportRole('local '..own..' team','no data returned') end
  end)
 end
 local function connectRoleSources()
  if not svc then return end
  -- Same read-only public property observed by the native gameController.
  if opts.votes then
   bindRoleSource('nativePointing',function()
    local sourceEpoch=epoch
    return existingService('pointingService').updateArmPointing:connect(function(data)
     if not alive or epoch~=sourceEpoch or not opts.players or not opts.votes or type(data)~='table' then return end
     local ok,phase=pcall(function() return svc.gamePhase:get() end)
     if not ok or phase~='Voting' then return end
     for key,value in pairs(data) do
      local uid=tonumber(key);local p=uid and Players:GetPlayerByUserId(uid)
      if p and p~=player and p.Character then
       if value=='r' then voteState.pointPositions[uid]={character=p.Character,position=nil};voteState.looks[uid]=nil
       elseif typeof(value)=='Vector3' and value.X==value.X and value.Y==value.Y and value.Z==value.Z and value.Magnitude<math.huge then voteState.pointPositions[uid]={character=p.Character,position=value} end
      end
     end
    end)
   end)
   bindRoleSource('publicBallots',function()
    local sourceEpoch=epoch
    return svc.talliedVotes:observe(function(data)
     if not alive or epoch~=sourceEpoch or not opts.players or not opts.votes then return end
     voteState.received=true
     voteState.public=type(data)=='table' and type(data.votes)=='table' and table.clone(data.votes) or nil
    end)
   end)
  end
  bindRoleSource('currentRole',function()
   local sourceEpoch=epoch
   local state=existingService('roleService').role
   if epoch~=sourceEpoch or not opts.players then return nil end
   local function receive(value)
    if alive and epoch==sourceEpoch and opts.players then
     roleServiceCache=normalizeRole(value);ownRoleCache=roleServiceCache
     reportRole('current role',roleServiceCache or 'not available')
    end
   end
   local c=state:observe(receive)
   task.spawn(function() local ok,v=pcall(function() return state:get() end);if ok then receive(v) end end)
   return c
  end)
  -- The native PlayersTabProvider accepts reveals without waiting for gameStarted.
  bindRoleSource('reveal',function() return svc.revealRoles:connect(function(data)
   if type(data)~='table' then return end
   for name,value in pairs(data) do
    if type(name)=='string' then revealedRoles[name]=normalizeRole(value) end
   end
   reportRole('explicit reveals',tostring(countEntries(revealedRoles))..' entries')
  end) end)
  bindRoleSource('round',function() return svc.gameStarted:observe(function(started)
   -- An initial false value is not the end of a round. Preserve early reveals.
   if lastRoundStarted==true and started~=true then clearRoleData();table.clear(recoveryStates) end
   lastRoundStarted=started==true
  end) end)
  bindRoleSource('team',function()
   local sourceEpoch=epoch
   local state=existingService('teamService').teamMembers
   if epoch~=sourceEpoch or not opts.players then return nil end
   local function receive()
    if not alive or epoch~=sourceEpoch or not opts.players then return end
    -- Read the current value rather than a potentially delayed observer argument.
    local ok,data=pcall(function() return state:get() end)
    if ok then
     readTeamMembers(data)
     reportRole('generic team',tostring(countEntries(teamRoles))..' authorized role entries')
    end
   end
   local connection=state:observe(receive)
   receive()
   return connection
  end)
  bindRoleSource('nativeTeamHighlights',function()
   local sourceEpoch=epoch
   local state=existingService('highlightsService').highlights
   if epoch~=sourceEpoch or not opts.players then return nil end
   local function receive(data) if alive and epoch==sourceEpoch and opts.players then readNativeRoles(data);reportRole('native highlights',tostring(countEntries(nativeRoleState))..' role entries') end end
   local connection=state:observe(receive)
   task.spawn(function() local ok,data=pcall(function() return state:get() end);if ok and type(data)=='table' then receive(data) end end)
   return connection
  end)
  -- EMP controller receives actor UID, disguise name and optional variant. This is team evidence only.
  bindRoleSource('empTeamEvidence',function()
   local sourceEpoch=epoch
   return existingService('empService').detonated:connect(function(uid,name,variant)
    if not alive or epoch~=sourceEpoch or not opts.players or type(uid)~='number' or type(name)~='string' then return end
    local ok,started,phase=pcall(function() return svc.gameStarted:get(),svc.gamePhase:get() end)
    if not ok or started~=true or phase~='Night' then return end
    local plr=Players:GetPlayerByUserId(uid)
    if not plr or plr==player then return end
    empEvidence[plr]=true
    reportRole('EMP team evidence',tostring(countEntries(empEvidence))..' actors observed')
   end)
  end)
  bindRoleSource('redacted',function()
   return existingService('redactedService').playerListRedacted:observe(function(v)
    redacted=v==true;redactionKnown=true;reportRole("redaction",redacted and "active" or "inactive")
   end)
  end)
  bindRoleSource('swaps',function()
   return existingService('modifiersService').clientState:observe(function(v)
    if type(v)~='table' or v.swaps==nil then return end
    if lastSwaps~=nil and v.swaps~=lastSwaps then
     table.clear(appearance.stab.samples);table.clear(appearance.stab.pending);table.clear(appearance.stab.events);table.clear(appearance.stab.roles);table.clear(appearance.stab.testRoles)
     table.clear(revealedRoles);table.clear(inferred);table.clear(weaponEvidence);table.clear(empEvidence);table.clear(channelEvidence)
     table.clear(recoveryStates);table.clear(doorPositions);table.clear(silenceNotes.marked);table.clear(silenceNotes.history);table.clear(silenceNotes.samples);table.clear(silenceNotes.lastPublic);table.clear(silenceNotes.flags);table.clear(silenceNotes.speakers);silenceNotes.meetingMessages=0;silenceNotes.scanPhase=nil
     appearance.poisonEpoch=(appearance.poisonEpoch or 0)+1
     if appearance.doctorAudio then table.clear(appearance.doctorAudio) end
     if appearance.janitorActions then table.clear(appearance.janitorActions) end
     notices:clear(true);voteState:reset()
    end
    lastSwaps=v.swaps
   end)
  end)
 end
 -- Only inspect TextSource instances already present on this client. Do not join channels,
 -- send messages, access private message content, or request another player's role network.
 -- The server may withhold all enemy TextSources. Channel membership is not an exact role.
 local function refreshChannelEvidence()
  table.clear(channelEvidence)
  if not experimentalChannels or not opts.players then return end
  local chat=game:GetService('TextChatService'):FindFirstChild('TextChannels')
  if not chat then return end
  local names={Mafia='mafia',Crew='mafia',Syndicate='mafia',Outfit='mafia',Family='mafia',Veil='veil'}
  for _,channel in ipairs(chat:GetChildren()) do
   local faction=names[channel.Name]
   if faction and channel:IsA('TextChannel') then
    for _,source in ipairs(channel:GetChildren()) do
     if source:IsA('TextSource') and source.UserId~=player.UserId then
      -- Preserve V16.11 Mafia precedence if a stale channel overlaps Veil.
      if faction=='mafia' or not channelEvidence[source.UserId] then
       channelEvidence[source.UserId]=faction
      end
     end
    end
   end
  end
  local mafiaCount,veilCount=0,0
  for _,faction in pairs(channelEvidence) do
   if faction=='mafia' then mafiaCount=mafiaCount+1 elseif faction=='veil' then veilCount=veilCount+1 end
  end
  reportRole('visible Mafia channel evidence',tostring(mafiaCount)..' visible sources')
  reportRole('visible Veil channel evidence',tostring(veilCount)..' visible sources')
 end
 local function roleFor(plr,disguiseCounts,myRole)
  if not opts.players then return nil,nil end
  local ownFaction=factions[myRole]
  local nativeId=nativeRoleState[plr.UserId]
  if hl then
   for _,d in ipairs(roleTypes) do
    local ok,yes=pcall(hl.hasType,plr,d[1])
    if ok and yes then nativeId=d[2];break end
   end
  end
  -- Local team identity and direct action observations are independent of player-list redaction.
  local ownId=(myRole=='witch' or myRole=='mafia') and ownTeamRoles[plr.UserId] or nil
  local teamId=ownId or teamRoles[plr.UserId]
  local id=teamId or (nativeId~='mafia' and nativeId or nil)
  if id=='veil' and nativeId and factions[nativeId]=='veil' then id=nativeId end
  local observed=inferred[plr]
  if not id and observed and observed.direct and observed.character==plr.Character and factions[observed.id]~='veil' then id=observed.id end
  local weapon=weaponEvidence[plr]
  if weapon and weapon.character~=plr.Character then weaponEvidence[plr]=nil;weapon=nil end
  -- Equipped weapons and generic faction highlights are not exact role proof.
  if not id and not redacted then
   local name=plr:GetAttribute('DisguiseName')
   if type(name)=='string' and revealedRoles[name] and disguiseCounts[name]==1 then id=revealedRoles[name] end
  end
  if not id and weapon and (weapon.kind=='shot' or weapon.kind=='aimed') then id='mafia' end
  if id then
   local faction=factions[id]
   if faction=='dynamic' and (teamId=='bodyguard' or nativeId=='bodyguard') then
    if ownId=='bodyguard' then faction='mafia'
    elseif teamRoles[plr.UserId]=='bodyguard' and teamFaction then faction=teamFaction
    elseif ownFaction=='mafia' or ownFaction=='veil' or ownFaction=='town' then faction=ownFaction end
   end
   if faction=='dynamic' and id=='bodyguard' then
    faction=empEvidence[plr] and 'mafia' or channelEvidence[plr.UserId] or faction
   end
   local name=string.upper(id)
   if faction=='mafia' and id~='mafia' then name='MAFIA | '..name
   elseif faction=='veil' and id~='veil' then name=name..' | VEIL'
   elseif faction=='town' and id=='bodyguard' then name='TOWN | BODYGUARD' end
   return name,id=='doctor' and doctorColor or id=='vigilante' and vigilanteColor or factionColors[faction],id
  end
  if nativeId=='mafia' or weapon or empEvidence[plr] or channelEvidence[plr.UserId]=='mafia' then return 'MAFIA FACTION',factionColors.mafia end
  if channelEvidence[plr.UserId]=='veil' then return 'VEIL',factionColors.veil end
  if redacted or not redactionKnown then return nil,nil end
  if hl then local ok,v=pcall(hl.hasType,plr,'revealed');if ok and v then return 'REVEALED',rgb('CF10FF') end end
  return nil,nil
 end
 -- Membership notifications use the same evidence as the visible faction ESP.
 -- Do not require a specific role, local Veil membership, or a fresh round.
 function notices:veilMember(plr,label,known,color)
  if not self.enabled or not opts.players or plr==player then return end
  local side=known and factions[known] or nil
  if side and side~='veil' and side~='dynamic' then return end
  local authorized=teamFaction=='veil' and teamRoles[plr.UserId]=='bodyguard'
  local member=side=='veil' or label=='VEIL' or (side==nil and channelEvidence[plr.UserId]=='veil') or (known=='bodyguard' and color==factionColors.veil) or authorized
  if not member then return end
  self:push('veil-member:'..plr.UserId,'VEIL MEMBER',self:name(plr)..' is on the Veil team.',appearance.roleRGB.veil or factionColors.veil)
 end
 -- Faction notices follow the existing Mafia ESP, not an additional detection path.
 function notices:mafiaMember(plr,label,known,color)
  if not self.enabled or not opts.players or plr==player then return end
  if color~=factionColors.mafia then return end
  local side=known and factions[known] or nil
  if side and side~='mafia' and side~='dynamic' then return end
  local suspected=not known and not weaponEvidence[plr] and not empEvidence[plr] and channelEvidence[plr.UserId]~='mafia' and not (label and label:find('MAFIA',1,true))
  if suspected then return end
  self:push('mafia-member:'..plr.UserId,'MAFIA MEMBER',self:name(plr)..' is on the Mafia team.',appearance.roleRGB.mafia or factionColors.mafia)
 end
 function notices:trustVeilTeam(own)
  own=own or currentOwnRole()
  return own~='saboteur' and (factions[own]=='veil' or (own=='bodyguard' and teamFaction=='veil'))
 end
 function notices:trustMafiaTeam(own)
  own=own or currentOwnRole()
  return factions[own]=='mafia' or (own=='bodyguard' and teamFaction=='mafia')
 end
 local function roleContext(list)
  local counts={};local own=currentOwnRole()
  for _,plr in ipairs(list) do local name=plr:GetAttribute('DisguiseName');if type(name)=='string' then counts[name]=(counts[name] or 0)+1 end end
  return counts,own
 end
 local function livingRoot(plr)
  local c=plr.Character;local h=c and c:FindFirstChildOfClass('Humanoid');local root=c and c:FindFirstChild('HumanoidRootPart')
  if not c or not root or not root:IsA('BasePart') or not h or h.Health<=0 or not c:IsDescendantOf(workspace) or plr:GetAttribute('Dead') or c:GetAttribute('Dead') then return nil end
  return root,c
 end
 -- Use semantic identity evidence, never a rendered or user-customized color.
 -- Generic faction membership excludes other factions without asserting a specific role.
 function notices:identity(plr,counts,own)
  if plr==player then return own,factions[own] end
  local label,color,known=roleFor(plr,counts,own)
  local side=known and factions[known] or nil
  if side=='dynamic' then
   if label=='TOWN | BODYGUARD' then side='town'
   elseif color==factionColors.mafia then side='mafia'
   elseif color==factionColors.veil then side='veil'
   else side=nil end
  end
  if not side then
   if label=='MAFIA FACTION' then side='mafia'
   elseif label=='VEIL' then side='veil'
   else side=channelEvidence[plr.UserId] or (empEvidence[plr] and 'mafia') end
  end
  -- Base ESP, not a speculative label, must independently establish Veil membership.
  if side=='veil' and color~=factionColors.veil then side=nil end
  return known,side
 end
 function notices:isVeilMember(plr,counts,own)
  if not opts.players or not plr or plr.Parent~=Players then return false end
  if not counts then counts,own=roleContext(Players:GetPlayers()) end
  local _,side=self:identity(plr,counts,own)
  return side=='veil'
 end
 local function roleCandidate(plr,id,counts,own)
  local known,side=notices:identity(plr,counts,own)
  if known and known~='veil' and known~=id then return false end
  if factions[id]=='veil' and side~='veil' then return false end
  if side and side~=factions[id] then return false end
  return true,known==id
 end
 local function uniqueNearby(position,radius,excluded,list,id,counts,own)
  local found,count=nil,0
  for _,plr in ipairs(list) do
   if plr~=excluded then
    local root,c=livingRoot(plr)
    if root and not c:GetAttribute('Downed') and not plr:GetAttribute('Downed') and not plr:GetAttribute('Detained') and not c:GetAttribute('Detained') and (root.Position-position).Magnitude<=radius then
     if roleCandidate(plr,id,counts,own) then count+=1;found=plr end
    end
   end
  end
  if count==1 then return found,count end
  return nil,count
 end
 -- Require a recent observed visit, not somebody arriving only after the recovery.
 local function recoveryActor(state,current,count,now)
  if count>1 or state.crowded then return nil end
  local recent=state.nearby and now-(state.nearbyAt or -math.huge)<=1.4 and state.nearby or nil
  if not recent or (count==1 and current~=recent) then return nil end
  if (state.visits or 0)<2 and current~=recent then return nil end
  return recent~=player and recent or nil
 end
 local function evidence(plr,id,counts,own)
   if factions[id]=='mafia' and notices:trustMafiaTeam(own) then return end
   if factions[id]=='veil' and notices:trustVeilTeam(own) then return end
  if not opts.players then return end
  local _,c=livingRoot(plr);if not c or plr==player then return end
  if factions[id]=='veil' and not notices:isVeilMember(plr,counts,own) then return end
  local label,_,known=roleFor(plr,counts,own)
  if redacted and not (factions[id]=='veil' and (known=='veil' or label=='VEIL' or channelEvidence[plr.UserId]=='veil')) then return end
  if known and known~=id and not (known=='veil' and factions[id]=='veil') then return end
  if not roleCandidate(plr,id,counts,own) then return end
  local old=inferred[plr]
  if old and old.character==c and old.direct then return end
  if old and old.character==c and old.id~=id then inferred[plr]=nil;return end
  inferred[plr]={id=id,character=c,count=old and old.character==c and old.id==id and old.count+1 or 1,corroborated=old and old.character==c and old.id==id and old.corroborated==true or false,hauntCount=old and old.character==c and old.id==id and old.hauntCount or nil,lockCount=old and old.character==c and old.id==id and old.lockCount or nil,doctorRevives=old and old.character==c and old.id==id and old.doctorRevives or nil,doctorAimed=old and old.character==c and old.id==id and old.doctorAimed or nil,doctorAudioCount=old and old.character==c and old.id==id and old.doctorAudioCount or nil,doctorUnique=old and old.character==c and old.id==id and old.doctorUnique or nil}
  reportRole('action clue '..plr.UserId,id..' evidence '..tostring(inferred[plr].count))
 end
 function notices:team(list,own)
  local side=factions[own]
  if side~='mafia' and side~='veil' then return end
  if side=='veil' and teamFaction~='veil' then return end
  for _,plr in ipairs(list) do
   if plr~=player then
    local id=(side=='mafia' and ownTeamRoles[plr.UserId]) or (teamFaction==side and teamRoles[plr.UserId])
    if id and (factions[id]==side or id=='bodyguard') then
     self:push(side..'-member:'..plr.UserId,string.upper(side)..' MEMBER',self:name(plr)..' is on your team ('..string.upper(id)..')',appearance.roleRGB[side] or factionColors[side])
    end
   end
  end
 end
 function notices:aimTarget(actor,list,maxRange)
  local root,char=livingRoot(actor);if not root then return nil end
  local head=char:FindFirstChild('Head') or root
  if not head:IsA('BasePart') then return nil end
  local best,first,second=nil,.965,.965
  for _,target in ipairs(list) do
   if target~=actor then
    local tr,tc=livingRoot(target)
    if tr then
     local aim=tc:FindFirstChild('Head') or tr
     if not aim:IsA('BasePart') then aim=tr end
     local delta=aim.Position-head.Position
     if delta.Magnitude>0.01 and delta.Magnitude<=maxRange then
      local dot=head.CFrame.LookVector:Dot(delta.Unit)
      if dot>first then second=first;first=dot;best=target elseif dot>second then second=dot end
     end
    end
   end
  end
  if best and first-second>=.008 then return best end
 end
 -- Haunt effects arrive after the targeting action; replicated body facing is approximate.
 function notices:hauntDirection(other,vr,vc)
  local root,c=livingRoot(other)
  if not root or c:GetAttribute('Downed') or other:GetAttribute('Downed') or c:GetAttribute('Detained') or other:GetAttribute('Detained') or (root.Position-vr.Position).Magnitude>40 then return nil end
  local head=c:FindFirstChild('Head') or root;if not head:IsA('BasePart') then head=root end
  local targetHead=vc:FindFirstChild('Head') or vr;if not targetHead:IsA('BasePart') then targetHead=vr end
  local delta=targetHead.Position-head.Position
  if delta.Magnitude<.01 then return nil end
  local flat=Vector3.new(delta.X,0,delta.Z)
  local function horizontalDot(v)
   local h=Vector3.new(v.X,0,v.Z)
   return h.Magnitude>.01 and flat.Magnitude>.01 and h.Unit:Dot(flat.Unit) or -1
  end
  local score=math.max(head.CFrame.LookVector:Dot(delta.Unit),horizontalDot(head.CFrame.LookVector),horizontalDot(root.CFrame.LookVector))
  if score<.82 then return nil end
  -- Occlusion is a ranking hint rather than a hard veto: character parts,
  -- invisible collision volumes, or a door closing after cast can block this ray.
  local ray=RaycastParams.new();ray.FilterType=Enum.RaycastFilterType.Exclude;ray.FilterDescendantsInstances={c};ray.IgnoreWater=true
  local hit=workspace:Raycast(head.Position,delta,ray)
  local clear=not hit or hit.Instance:IsDescendantOf(vc)
  return score+(clear and .03 or 0),c
 end
 -- Pallbearer can abandon a mantle for a dead teammate's role. Keep exact native
 -- roles authoritative; historical inferred roles are not immutable.
 function notices:forgetVeilGuess(p)
  local hint=inferred[p]
  if hint and factions[hint.id]=='veil' and not hint.direct then inferred[p]=nil end
  self.deduced[p]=nil
  if self.deducedSides then self.deducedSides[p]=nil end
  for key in pairs(self.seen) do
   if key:match('^role:'..p.UserId..':') or key:match('^deduce:veil:'..p.UserId..':') then self.seen[key]=nil end
  end
  self.haunts[p]=nil;self.hauntFacing[p]=nil
  if self.lastHauntActor==p then self.lastHauntActor=nil;self.lastHauntText=nil;self.lastHaunt=-math.huge end
 end
 function notices:veilPhase(list,phase,counts,own)
  if not opts.players or RS:GetAttribute('GangWarFamilies') then self.omenPair=nil;return end
  self.veilLiving=self.veilLiving or {};self.omenReasons=self.omenReasons or {}
  local current={}
  for _,p in ipairs(list) do
   if livingRoot(p) and self:isVeilMember(p,counts,own) then current[p]=p.Character end
  end
  local loss=false
  for p,c in pairs(self.veilLiving) do
   local h=c and c:FindFirstChildOfClass('Humanoid')
   if p.Parent~=Players or p:GetAttribute('Dead') or (c and c:GetAttribute('Dead')) or (h and h.Health<=0) then loss=true;self.veilLiving[p]=nil end
  end
  if loss then
   self.veilLoss=true;self.omenPair=nil;self.veilActions={};self.nightVeil=nil
   for p in pairs(current) do self:forgetVeilGuess(p) end
  end
  for p,c in pairs(current) do self.veilLiving[p]=c end
  local pair=self.omenPair
  if pair then
   local n=0;for _ in pairs(current) do n+=1 end
   if n~=2 or current[pair.a]~=pair.ac or current[pair.b]~=pair.bc or (pair.night and phase~='Night') then self.omenPair=nil
   elseif phase=='Night' then pair.night=true end
  end
  if phase~='Night' then self.nightVeil=nil end
  self.veilPhaseName=phase
  -- Optional explicit death-cause attributes, if the game exposes them.
  if phase=='Discussion' then
   for _,p in ipairs(list) do
    local c=p.Character;local reason=p:GetAttribute('DeathReason') or (c and c:GetAttribute('DeathReason'))
    if not livingRoot(p) and (reason=='Omen' or reason=='OmenGuarded') and self.omenReasons[p]~=c and c then
     self.omenReasons[p]=c;self:observeOmen(list,counts,own)
    end
   end
  end
 end
 function notices:observeOmen(list,counts,own)
   if self:trustVeilTeam(own) then return end
  if not opts.players or RS:GetAttribute('GangWarFamilies') then return end
  local pair={}
  for _,p in ipairs(list) do if livingRoot(p) and self:isVeilMember(p,counts,own) then pair[#pair+1]=p end end
  if #pair~=2 then return end
  local a,b=pair[1],pair[2]
  if self.omenPair and ((self.omenPair.a==a and self.omenPair.b==b) or (self.omenPair.a==b and self.omenPair.b==a)) then return end
  self.omenPair={a=a,b=b,ac=a.Character,bc=b.Character,night=false}
  self.veilLoss=true;self.veilActions={}
  self:forgetVeilGuess(a);self:forgetVeilGuess(b)
 end
 -- A fresh night action is stronger than a speculative label from a prior night.
 -- The two-survivor ledger is independent of initial lobby role allocations.
 function notices:veilNightState(list,counts,own)
  if not opts.players or RS:GetAttribute('GangWarFamilies') then return nil end
  local ready,_,phase=readRound()
  if not ready or phase~='Night' then return nil end
  self:veilPhase(list,phase,counts,own)
  local living={}
  for _,p in ipairs(list) do
   if livingRoot(p) and self:isVeilMember(p,counts,own) then living[#living+1]=p end
  end
  if #living~=2 then self.nightVeil=nil;return nil end
  local a,b=living[1],living[2]
  local state=self.nightVeil
  if state and ((state.a==a and state.b==b) or (state.a==b and state.b==a))
   and state.characters[a]==a.Character and state.characters[b]==b.Character then return state end
  state={a=a,b=b,characters={[a]=a.Character,[b]=b.Character},events={},actors={},assigned={},conflict=false}
  self.nightVeil=state
  return state
 end
 function notices:reconcileVeilNight(state,counts,own)
   if self:trustVeilTeam(own) then return end
  if not state then return end
  local roles={}
  for id in pairs(state.events) do roles[#roles+1]=id end
  local a,b=state.a,state.b
  local ka=self:identity(a,counts,own);local kb=self:identity(b,counts,own)
  if ka=='veil' then ka=nil end;if kb=='veil' then kb=nil end
  local ra=state.actors[a] or ka;local rb=state.actors[b] or kb
  local function clearPair(p)
   local hint=inferred[p]
   if hint and hint.pairNight==state then self:forgetVeilGuess(p) end
   state.assigned[p]=nil
  end
  if state.conflict or #roles>2 or (ra and rb and ra==rb) then
   clearPair(a);clearPair(b);return
  end
  if #roles~=2 then return end
  -- An event without an attributed actor is not sufficient by itself.
  -- One fresh, unique actor (or a confirmed role) anchors the other role.
  local function otherRole(id)
   if roles[1]==id then return roles[2] elseif roles[2]==id then return roles[1] end
  end
  local function assign(p,id,known)
   if not id or p==player or known or state.actors[p] or not livingRoot(p) or not self:isVeilMember(p,counts,own) then return end
   local hint=inferred[p]
   if hint and hint.direct then return end
   if hint and hint.id==id and hint.character==p.Character and (hint.count or 0)>=2 then return end
   local previous=hint and hint.id
   self:forgetVeilGuess(p)
   self.veilActions={}
   inferred[p]={id=id,character=p.Character,count=2,pairNight=state}
   state.assigned[p]=id
   self:push('veil-reconcile:'..p.UserId..':'..id..':'..tostring(os.clock()),'LIKELY '..string.upper(id),self:name(p)..(previous and previous~=id and (' — updated from '..string.upper(previous)) or '')..' (two living Veil, two fresh night abilities).',appearance.roleRGB.veil or factionColors.veil)
  end
  if ra and rb then
   if otherRole(ra)~=rb then clearPair(a);clearPair(b) end
   return
  end
  if ra then assign(b,otherRole(ra),kb)
  elseif rb then assign(a,otherRole(rb),ka) end
 end
 function notices:noteVeilActivity(id,actor,counts,own)
   if self:trustVeilTeam(own) then return false end
  if id~='mirage' and id~='saboteur' and id~='poisoner' then return false end
  local list=Players:GetPlayers()
  if not counts then counts,own=roleContext(list) end
  local state=self:veilNightState(list,counts,own)
  if not state then return false end
  state.events[id]=true
  if actor and (actor==state.a or actor==state.b) and roleCandidate(actor,id,counts,own) then
   local old=state.actors[actor]
   if old and old~=id then state.conflict=true end
   state.actors[actor]=id
  end
  self:reconcileVeilNight(state,counts,own)
  return true
 end
 function notices:recordVeilActor(actor,id,counts,own)
   if self:trustVeilTeam(own) then return end
  if not actor or actor==player or not livingRoot(actor) or not roleCandidate(actor,id,counts,own) then return end
  local pair=self.omenPair
  if pair then
   local ready,_,phase=readRound()
   if ready and phase=='Night' then self:veilPhase(Players:GetPlayers(),phase,counts,own) end
  end
  pair=self.omenPair
  if pair and pair.night and not pair.conflict then
   local other=actor==pair.a and pair.b or actor==pair.b and pair.a or nil
   if other and self:isVeilMember(other,counts,own) and livingRoot(other) then
    local known=self:identity(other,counts,own)
    if pair.actor and (pair.actor~=actor or pair.role~=id) then
     local previous=pair.actor==pair.a and pair.b or pair.a
     local old=inferred[previous]
     if old and old.omenPair==pair then self:forgetVeilGuess(previous) end
     pair.conflict=true
    elseif known and known~='veil' and known~='harbinger' then
     pair.conflict=true
    elseif not pair.actor then
     pair.actor=actor;pair.role=id
     if other~=player and (not known or known=='veil') then
      self:forgetVeilGuess(other)
      inferred[other]={id='harbinger',character=other.Character,count=2,omenPair=pair}
      self:push('mantle:'..other.UserId..':'..tostring(os.clock()),'LIKELY HARBINGER',self:name(other)..' — other living Veil after a discussion Omen and fresh '..string.upper(id)..' action.',appearance.roleRGB.veil or factionColors.veil)
     end
     local actorKnown=self:identity(actor,counts,own)
     if not actorKnown or actorKnown=='veil' then
      local h=inferred[actor]
      if not h or h.id~=id or h.character~=actor.Character then h={id=id,character=actor.Character,count=2};inferred[actor]=h else h.count=math.max(h.count or 0,2) end
     end
    end
   end
  end
  local hint=inferred[actor]
  if hint and hint.id~=id and not hint.direct and factions[hint.id]=='veil' then self:forgetVeilGuess(actor);hint=nil end
  local known=self:identity(actor,counts,own)
  if not known or known=='veil' then
   if not hint or hint.character~=actor.Character or hint.id~=id then
    hint={id=id,character=actor.Character,count=2};inferred[actor]=hint
   elseif not hint.direct then
    hint.count=math.max(hint.count or 0,2);hint.pairNight=nil;hint.omenPair=nil
   end
  end
  self:noteVeilActivity(id,actor,counts,own)
 end
 function notices:sampleHauntFacing(list,phase,counts,own)
  if phase~='Night' then table.clear(self.hauntFacing);self.lastHauntActor=nil;self.lastHauntText=nil;self.lastHaunt=-math.huge;return end
  local vr,vc=livingRoot(player);if not vr then table.clear(self.hauntFacing);return end
  local now=os.clock()
  for other,entry in pairs(self.hauntFacing) do if now-entry.time>1.5 or other.Character~=entry.character or other.Parent~=Players then self.hauntFacing[other]=nil end end
  for _,other in ipairs(list) do
   if other~=player then
    local known,side=self:identity(other,counts,own)
    if side=='veil' and roleCandidate(other,'mirage',counts,own) then
     local score,c=self:hauntDirection(other,vr,vc)
     if score then self.hauntFacing[other]={character=c,time=now,score=score,victimCharacter=vc} end
    else self.hauntFacing[other]=nil end
   end
  end
 end
 function notices:observeHaunt(phase)
  if phase~='Night' or not opts.players then return nil end
  local now=os.clock();local vr,vc=livingRoot(player)
  if not vr or vc:GetAttribute('Downed') or player:GetAttribute('Downed') or player:GetAttribute('Detained') or vc:GetAttribute('Detained') then return nil end
  local list=Players:GetPlayers();local counts,own=roleContext(list)
  -- Refresh faction observations before evaluating a newly received effect.
  pcall(refreshChannelEvidence)
  local current,recent={},{}
  for _,other in ipairs(list) do
   if other~=player then
    local known,side=self:identity(other,counts,own)
    if side=='veil' and roleCandidate(other,'mirage',counts,own) then
     local root,c=livingRoot(other)
     if root and not c:GetAttribute('Downed') and not other:GetAttribute('Downed') and not c:GetAttribute('Detained') and not other:GetAttribute('Detained') and (root.Position-vr.Position).Magnitude<=42 then
      local score=self:hauntDirection(other,vr,vc)
      if score then current[#current+1]={player=other,score=score}
      else
       local history=self.hauntFacing[other]
       if history and history.character==c and history.victimCharacter==vc and now-history.time<=1.5 then recent[#recent+1]={player=other,score=history.score} end
      end
     end
    end
   end
  end
  -- Prefer an unambiguous current Veil facing observation, then recent facing.
  -- Unknown-faction bystanders do not cancel a known Veil candidate.
  local pool=#current>0 and current or recent
  local candidate=#pool==1 and pool[1].player or nil
  if #pool>1 then
   table.sort(pool,function(a,b) return a.score>b.score end)
   if pool[1].score>=.96 and pool[1].score-pool[2].score>=.12 then candidate=pool[1].player end
  end
  local cached=self.lastHauntActor
  if now-self.lastHaunt<9 and cached and cached.Parent==Players and cached.Character==self.lastHauntCharacter and self.lastHauntVictim==vc and roleCandidate(cached,'mirage',counts,own) then
   if candidate==cached or (not candidate and #pool==0 and now-self.lastHaunt<=2) then return self.lastHauntText end
  end
  if not candidate then return nil end
  self:recordVeilActor(candidate,'mirage',counts,own)
  local known=self:identity(candidate,counts,own)
  local record=self.haunts[candidate]
  if not record or record.character~=candidate.Character then record={character=candidate.Character,count=0,last=-math.huge};self.haunts[candidate]=record end
  local label
  if known=='mirage' then label=self:name(candidate)..' — known Mirage facing you.'
  else
   -- A correlated received haunt outranks a previous incompatible speculative role hint.
   local old=inferred[candidate]
   if old and old.character==candidate.Character and old.id~='mirage' and not old.direct then inferred[candidate]=nil end
   local fresh=now-record.last>=9
   if fresh or not inferred[candidate] then evidence(candidate,'mirage',counts,own) end
   local hint=inferred[candidate]
   if fresh then record.count+=1;record.last=now end
   if hint and hint.id=='mirage' and hint.character==candidate.Character then hint.hauntCount=math.max(hint.hauntCount or 0,record.count) end
   label=self:name(candidate)..' — '..(record.count>=3 and 'Highly likely Mirage' or 'Likely Mirage')..' ('..math.max(1,record.count)..' distinct haunt clues).'
  end
  self.lastHaunt=record.last>-math.huge and record.last or now;self.lastHauntActor=candidate;self.lastHauntCharacter=candidate.Character;self.lastHauntVictim=vc;self.lastHauntText=label
  return label
 end
 function notices:sampleMirage(list,phase,counts,own)
   if self:trustVeilTeam(own) then table.clear(self.terror);return end
  for _,target in ipairs(list) do
   local char=target.Character
   if char then
    -- Explicit numeric terror status only. No evidence that these attributes are replicated globally.
    local level=target:GetAttribute('Terror') or char:GetAttribute('Terror') or target:GetAttribute('TerrorLevel') or char:GetAttribute('TerrorLevel')
    local previous=self.terror[target]
    if type(level)=='number' and level==level then
     if target~=player and phase=='Night' and previous and previous.character==char and level>previous.value and level-previous.value>=20 then
      local actor,n=nil,0
      for _,other in ipairs(list) do
       if other~=target then
        local _,_,id=roleFor(other,counts,own)
        if other==player then id=own end
        if roleCandidate(other,'mirage',counts,own) and self:aimTarget(other,list,40)==target then
         actor=other;n+=1
        end
       end
      end
      if n==1 and actor~=player then evidence(actor,'mirage',counts,own) end
     end
     self.terror[target]={character=char,value=level}
    else self.terror[target]=nil end
   else self.terror[target]=nil end
  end
 end
 function notices:roleLabel(plr,known,counts,own)
   if self:trustMafiaTeam(own) then
    local id=ownTeamRoles[plr.UserId] or (teamFaction=='mafia' and teamRoles[plr.UserId])
    if id and (factions[id]=='mafia' or id=='bodyguard') then return id,true end
    if factions[known]=='mafia' or (inferred[plr] and factions[inferred[plr].id]=='mafia') then return nil end
   end
   if self:trustVeilTeam(own) and self:isVeilMember(plr,counts,own) then
    if known and known~='veil' then return known,true end
    return nil
   end
  local hint=inferred[plr]
  if known and known~='veil' then
   if factions[known]=='veil' and not self:isVeilMember(plr,counts,own) then return nil end
   return known,true
  end
  if hint and hint.character==plr.Character then
   if factions[hint.id]=='veil' and not self:isVeilMember(plr,counts,own) then inferred[plr]=nil;return nil end
   local supported=(hint.id=='mirage' and (hint.hauntCount or 0)>=1) or (hint.id=='doctor' and (hint.corroborated==true or (hint.doctorUnique or 0)>=1)) or (hint.id=='saboteur' and (hint.lockCount or 0)>=1 and (known=='veil' or channelEvidence[plr.UserId]=='veil')) or (hint.id=='witch' and (channelEvidence[plr.UserId]=='mafia' or empEvidence[plr]))
   return hint.id,hint.direct==true,(hint.count>=2 or supported)
  end
 end
 function notices:roleToast(plr,known,roleColor,counts,own)
  local id,confirmed,likely=self:roleLabel(plr,known,counts,own)
  if not self.enabled or not id or not ({mafia=true,vigilante=true,doctor=true,janitor=true,saboteur=true,witch=true,mirage=true,poisoner=true,harbinger=true,bodyguard=true})[id] then return end
  local hint=inferred[plr]
  local strong=hint and ((id=='mirage' and (hint.hauntCount or 0)>=3) or (id=='saboteur' and (hint.lockCount or 0)>=3) or (id=='doctor' and ((hint.doctorAudioCount or 0)>=2 or (hint.doctorAimed or 0)>=3 or (hint.doctorUnique or 0)>=2)))
  local grade=confirmed and 'Confirmed' or strong and 'Highly likely' or likely and 'Likely' or 'Possible'
  local color=appearance.roleRGB[id] or (id=='bodyguard' and (roleColor or factionColors.dynamic) or id=='doctor' and doctorColor or id=='vigilante' and vigilanteColor or appearance.roleRGB[factions[id]] or factionColors[factions[id]])
  self:push('role:'..plr.UserId..':'..id..':'..grade,'ROLE EVIDENCE',self:name(plr)..' — '..grade..' '..string.upper(id),color or playerColor)
 end
 -- One shared Bodyguard allowance for the entire standard lobby, not per faction.
 -- A generic faction tag is not an exact role. Never assign a Town Bodyguard
 -- merely because a player has no evil faction evidence.
 -- A fresh role-specific action may resolve the last compatible living Veil member.
 -- Capture candidates at the event, not after subsequent deaths. No proximity-only
 -- or generic death/terror/poison damage event is treated as a role action.
 function notices:observeVeilAction(id)
   if self:trustVeilTeam() then return end
  if RS:GetAttribute('GangWarFamilies') or not opts.players then return end
  if self:noteVeilActivity(id) then return end
  if self.omenPair then return end
  if id~='poisoner' and id~='mirage' and id~='saboteur' then return end
  local list=Players:GetPlayers();local counts,own=roleContext(list)
  local candidate,count,alreadyKnown=nil,0,false
  for _,p in ipairs(list) do
   local root,c=livingRoot(p)
   if root and not p:GetAttribute('Downed') and not c:GetAttribute('Downed') and not p:GetAttribute('Detained') and not c:GetAttribute('Detained') then
    local known,side=self:identity(p,counts,own)
    if side=='veil' then
     local label,confirmed,likely=self:roleLabel(p,known,counts,own)
     if label==id and (confirmed or likely) then alreadyKnown=true
     elseif not (label and (confirmed or likely)) and (not known or known=='veil') then
      candidate=p;count+=1
     end
    end
   end
  end
  self.veilActions=self.veilActions or {}
  if not alreadyKnown and count==1 and candidate~=player then
   self.veilActions[id]={player=candidate,character=candidate.Character}
  else
   -- A new ambiguous observation is not evidence for a different actor.
   self.veilActions[id]=nil
  end
 end
 function notices:exactMafiaRole(p,counts,own)
  if p==player then return own end
  local uid=p.UserId
  local explicit=ownTeamRoles[uid] or teamRoles[uid]
  if explicit and explicit~='veil' then return explicit end
  local native=nativeRoleState[uid]
  if native and native~='mafia' and native~='veil' then return native end
  if not redacted then
   local name=p:GetAttribute('DisguiseName')
   if type(name)=='string' and counts[name]==1 and revealedRoles[name] then return revealedRoles[name] end
  end
  local w=weaponEvidence[p]
  if w and w.character==p.Character and w.kind=='shot' then return 'mafia' end
 end
 function notices:rememberMafiaDeparture(p)
  if not lastRoundStarted then return end
  local counts,own=roleContext(Players:GetPlayers())
  local id=self:exactMafiaRole(p,counts,own)
  if id=='mafia' or id=='witch' or id=='bodyguard' then
   self.mafiaDeparted=self.mafiaDeparted or {};self.mafiaDeparted[p.UserId]=id
  end
 end
 function notices:witchDeparture(message)
  if not opts.players or type(message)~='string' or RS:GetAttribute('GangWarFamilies') then return end
  local ready=readRound()
  if not ready then return end
  local plain=message:gsub('<[^>]->',''):lower():gsub('%s+',' '):match('^%s*(.-)%s*$')
  plain=plain:gsub('[%.!]+$','')
  if plain~='witch left the game' and plain~='the witch left the game' and plain~='witch has left the game' and plain~='the witch has left the game' then return end
  if self.witchLeft then return end
  self.witchLeft=true
  self:push('witch-departure','WITCH LEFT','Official departure received. Rechecking killer and Bodyguard slots.',factionColors.mafia)
 end
 -- Independent of the starting-roster solver. Faction is not killer proof.
 function notices:checkLastMafia(list,counts,own,now)
   if self:trustMafiaTeam(own) then self.lastMafia=nil;self.lastMafiaCandidate=nil;return end
  self.lastMafia=nil
  if not opts.players or RS:GetAttribute('GangWarFamilies') then self.lastMafiaCandidate=nil;return end
  local found,n=nil,0
  for _,p in ipairs(list) do
   if livingRoot(p) then
    local member=false
    if p==player then
     member=own=='mafia' or own=='witch' or (own=='bodyguard' and teamFaction=='mafia')
    else
     local _,color,known=roleFor(p,counts,own)
     member=color==factionColors.mafia and (not known or known=='mafia' or known=='witch' or known=='bodyguard')
    end
    if member then found=p;n+=1 end
   end
  end
  if n~=1 or not found or found==player then self.lastMafiaCandidate=nil;return end
  local candidate=self.lastMafiaCandidate
  if not candidate or candidate.player~=found or candidate.character~=found.Character then
   candidate={player=found,character=found.Character,since=now};self.lastMafiaCandidate=candidate
  end
  if now-candidate.since<1 then return end
  local exact=self:exactMafiaRole(found,counts,own)
  local guess=self.deducedSides and self.deducedSides[found]=='mafia' and self.deduced[found] or nil
  local grade=exact=='mafia' and 'confirmed' or exact=='witch' and 'witch' or exact=='bodyguard' and 'bodyguard' or guess=='bodyguard' and 'likely-bodyguard' or guess=='mafia' and 'likely-mafia' or 'faction'
  self.lastMafia={player=found,character=found.Character,grade=grade}
  local title=grade=='confirmed' and 'CONFIRMED MAFIA' or 'LAST KNOWN MAFIA MEMBER'
  local detail=grade=='confirmed' and ' Confirmed Mafia killer.' or grade=='witch' and ' Confirmed Witch.' or grade=='bodyguard' and ' Confirmed Bodyguard.' or grade=='likely-bodyguard' and ' Likely Bodyguard.' or grade=='likely-mafia' and ' Likely Mafia killer.' or ' Mafia faction identified; exact role unknown.'
  self:push('last-mafia:'..found.UserId..':'..grade,title,self:name(found)..' is the last currently identified living Mafia member.'..detail,factionColors.mafia)
 end
 function notices:deduceAfterWitch(list,counts,own,mafiaCaps,maxGuard)
   if self:trustMafiaTeam(own) then return end
  if not self.witchLeft or mafiaCaps.witch[1]~=1 or mafiaCaps.witch[2]~=1 then return end
  local killers,guards=0,0
  local unknown,seen={},{}
  for _,p in ipairs(list) do
   seen[p.UserId]=true
   local exact=self:exactMafiaRole(p,counts,own)
   local _,color,known=roleFor(p,counts,own)
   if exact=='mafia' then killers+=1
   elseif exact=='bodyguard' then guards+=1
   elseif exact=='witch' then
    if livingRoot(p) then return end
   elseif p~=player and livingRoot(p) and color==factionColors.mafia and (not known or known=='mafia') and not exact then
    unknown[#unknown+1]=p
   end
  end
  for uid,id in pairs(self.mafiaDeparted or {}) do
   if not seen[uid] then
    if id=='mafia' then killers+=1 elseif id=='bodyguard' then guards+=1 end
   end
  end
  local remaining=mafiaCaps.mafia[2]-killers;local guardRoom=maxGuard-guards
  if remaining<0 or guardRoom<0 or #unknown==0 then return end
  local id
  if remaining==0 and #unknown<=guardRoom then id='bodyguard'
  elseif guardRoom==0 and #unknown<=remaining then id='mafia' end
  if not id then return end
  for _,p in ipairs(unknown) do
   self.deduced[p]=id;self.deducedSides[p]='mafia'
   self:push('deduce:mafia:'..p.UserId..':'..id,'ROLE DEDUCTION',self:name(p)..' — likely '..string.upper(id)..' (Witch departed; '..killers..'/'..mafiaCaps.mafia[2]..' verified killer slots, '..guards..'/'..maxGuard..' known Bodyguards).',factionColors.mafia)
  end
 end
 function notices:deduce(list,counts,own)
  table.clear(self.deduced)
  self.deducedSides=self.deducedSides or {};table.clear(self.deducedSides)
  if RS:GetAttribute('GangWarFamilies') then return end
  if not self.roster and svc then
   local ok,roster=pcall(function() return svc.players:get() end)
   if ok and type(roster)=='table' then
    local n=0
    for _,entry in pairs(roster) do if type(entry)=='table' and type(entry.name)=='string' then n+=1 end end
    if n>0 then self.roster=n end
   end
  end
  local n=self.roster
  if not n or n<4 or n>50 then return end
  if #list==n and not self.rosterUsers and not self.rosterChanged then
   self.rosterUsers={};for _,p in ipairs(list) do self.rosterUsers[p.UserId]=true end
  end
  if self.rosterUsers then
   if #list~=n then self.rosterChanged=true end
   for _,p in ipairs(list) do if not self.rosterUsers[p.UserId] then self.rosterChanged=true end end
  end
  local maxGuard=n<=10 and 0 or n<=20 and 1 or 2
  local mafiaCaps,veilCaps
  if n<=6 then mafiaCaps={mafia={1,1},witch={0,0}};veilCaps={saboteur={1,1}}
  elseif n<=9 then mafiaCaps={mafia={1,1},witch={1,1}};veilCaps={saboteur={1,1}}
  elseif n==10 then mafiaCaps={mafia={1,1},witch={1,1}};veilCaps={harbinger={1,1},poisoner={1,1}}
  elseif n<=15 then mafiaCaps={mafia={2,2},witch={1,1}};veilCaps={harbinger={1,1},poisoner={1,1},saboteur={0,1},mirage={0,1}}
  elseif n<=20 then mafiaCaps={mafia={3,3},witch={1,1}};veilCaps={harbinger={1,1},poisoner={1,1},saboteur={1,1},mirage={1,1}}
  else mafiaCaps={mafia={8,8},witch={2,2}};veilCaps={saboteur={0,4}} end
  local groups={mafia={assigned={},unknown={},caps=mafiaCaps},veil={assigned={},unknown={},caps=veilCaps}}
  local confirmedGuards=0
  for _,plr in ipairs(list) do
   local label,color,known=roleFor(plr,counts,own)
   local uid=plr.UserId
   local explicit=ownTeamRoles[uid] or teamRoles[uid]
   if explicit=='veil' then explicit=nil end
   local native=nativeRoleState[uid]
   if not explicit and native and native~='mafia' and native~='veil' then explicit=native end
   if not explicit and known and known~='mafia' and known~='veil' then explicit=known end
   if not explicit and not redacted then
    local name=plr:GetAttribute('DisguiseName')
    if type(name)=='string' and counts[name]==1 then explicit=revealedRoles[name] end
   end
   if explicit=='veil' then explicit=nil end
   local weapon=weaponEvidence[plr]
   if not explicit and known=='mafia' then explicit='mafia' end
   if plr==player then explicit=own;known=own end
   if explicit=='bodyguard' then
    -- Count confirmed guards exactly once, including Town and unknown affiliation.
    confirmedGuards+=1
   else
    local side=explicit and factions[explicit] or known and factions[known]
    if not side then
     if color==factionColors.mafia then side='mafia'
     elseif color==factionColors.veil then side='veil'
     else side=channelEvidence[uid] or (empEvidence[plr] and 'mafia') end
    end
    if side=='veil' and not self:isVeilMember(plr,counts,own) then side=nil end
   local group=groups[side]
   if group then
     if not explicit and side=='veil' then
      local id,confirmed,likely=self:roleLabel(plr,known,counts,own)
      if id and group.caps[id] and (confirmed or likely) then explicit=id end
     end
     if explicit then group.assigned[explicit]=(group.assigned[explicit] or 0)+1
     else table.insert(group.unknown,plr) end
    end
   end
  end
  if confirmedGuards>maxGuard then return end
  local guardRoom=maxGuard-confirmedGuards
  -- Enumerate role-count combinations, not player permutations. At most four
  -- native roles and two guard slots; the search stays small even in large lobbies.
  local function options(side,g)
   local keys={}
   for id,count in pairs(g.assigned) do
    local cap=g.caps[id];if not cap or count>cap[2] then return {} end
   end
   for id in pairs(g.caps) do keys[#keys+1]=id end
   table.sort(keys);keys[#keys+1]='bodyguard'
   local out,added={},{}
   local function visit(i,left)
    if i>#keys then
     if left~=0 then return end
     if side=='veil' and n>=11 and n<=15 and (g.assigned.saboteur or 0)+(g.assigned.mirage or 0)+(added.saboteur or 0)+(added.mirage or 0)>1 then return end
     out[#out+1]=table.clone(added);return
    end
    local id=keys[i]
    local lo,hi
    if id=='bodyguard' then lo,hi=0,guardRoom
    else
     local cap=g.caps[id];local have=g.assigned[id] or 0
     lo,hi=math.max(0,cap[1]-have),cap[2]-have
    end
    for k=lo,math.min(hi,left) do added[id]=k;visit(i+1,left-k) end
    added[id]=nil
   end
   visit(1,#g.unknown)
   return out
  end
  local m=options('mafia',groups.mafia);local v=options('veil',groups.veil)
  -- An incompletely observed faction must not prevent deductions on the
  -- other faction. But two complete groups must share the same guard budget.
  local mValid,vValid={},{}
  if #m>0 and #v>0 then
   for _,mo in ipairs(m) do for _,vo in ipairs(v) do
    if (mo.bodyguard or 0)+(vo.bodyguard or 0)<=guardRoom then mValid[mo]=true;vValid[vo]=true end
   end end
  elseif #m>0 then for _,mo in ipairs(m) do mValid[mo]=true end
  elseif #v>0 then for _,vo in ipairs(v) do vValid[vo]=true end end
  local function publish(side,g,valid)
    if side=='mafia' and self:trustMafiaTeam(own) then return end
   local size=#g.unknown;if size==0 or not next(valid) then return end
   local unique
   for option in pairs(valid) do
    local only
    for id,count in pairs(option) do if count==size then only=id;break end end
    if not only or (unique and unique~=only) then return end
    unique=only
   end
   if not unique then return end
   if side=='mafia' then
    -- Never fill a killer slot by elimination. Only a single living Witch candidate is eligible.
    if unique~='witch' or size~=1 or g.caps.witch[1]~=1 or g.caps.witch[2]~=1 or (g.assigned.witch or 0)~=0 or (g.assigned.mafia or 0)~=g.caps.mafia[2] then return end
    -- An unresolved shared Bodyguard slot can make the last red player a Bodyguard,
    -- even if the known killer slots are filled. Do not force a Witch label.
    if guardRoom>0 then return end
    if self.rosterChanged or not self.rosterUsers or #list~=n then return end
    local candidate=g.unknown[1]
    if not candidate or not livingRoot(candidate) or not self.rosterUsers[candidate.UserId] then return end
   end
   for _,plr in ipairs(g.unknown) do
    if plr~=player and (side~='veil' or self:isVeilMember(plr,counts,own)) then
     self.deduced[plr]=unique;self.deducedSides[plr]=side
     if unique~='mafia' then
      self:push('deduce:'..side..':'..plr.UserId..':'..unique,'ROLE DEDUCTION',self:name(plr)..' — likely '..string.upper(unique)..' ('..string.upper(side)..' remaining slot; '..n..' player roster)',appearance.roleRGB[side] or factionColors[side])
     end
    end
   end
  end
  publish('mafia',groups.mafia,mValid)
  self:deduceAfterWitch(list,counts,own,mafiaCaps,maxGuard)
   if self:trustVeilTeam(own) then return end
  -- Starting roster slots stop being authoritative after a Veil loss or Omen.
  if not self.veilLoss and not self.omenPair then publish('veil',groups.veil,vValid) end
  -- A living-role deduction is separate from the complete roster slot solver.
  -- A dead, unresolved member cannot perform a fresh observed role action.
  if n<=20 and not self.nightVeil then
   local proposed,conflict={},{}
   for id,record in pairs(self.veilActions or {}) do
    local p=record.player
    local known,side=self:identity(p,counts,own)
    local hint,confirmed,likely=self:roleLabel(p,known,counts,own)
    local competing=false
    for _,other in ipairs(list) do
     if other~=p and livingRoot(other) then
      local otherKnown,otherSide=self:identity(other,counts,own)
      if otherSide=='veil' then
       local otherLabel,otherConfirmed,otherLikely=self:roleLabel(other,otherKnown,counts,own)
       if otherLabel==id and (otherConfirmed or otherLikely) then competing=true;break end
      end
     end
    end
    if not veilCaps[id] or p.Parent~=Players or p.Character~=record.character or not livingRoot(p) or side~='veil' or competing or (hint and hint~=id and (confirmed or likely)) then
     self.veilActions[id]=nil
    elseif (self.deduced[p] and self.deduced[p]~=id) or (proposed[p] and proposed[p]~=id) then
     conflict[p]=true
    else proposed[p]=id end
   end
   for p,id in pairs(proposed) do
    if not conflict[p] and self:isVeilMember(p,counts,own) then
     self.deduced[p]=id;self.deducedSides[p]='veil'
     self:push('deduce:veil:'..p.UserId..':'..id,'ROLE DEDUCTION',self:name(p)..' — likely '..string.upper(id)..' (unique living Veil candidate at ability event)',appearance.roleRGB.veil or factionColors.veil)
    end
   end
  end
 end
 appearance.doctorAudio=setmetatable({},{__mode='k'})
 function appearance.corroborateDoctor(patient,state,now)
  local actor=state.healer;local hint=actor and inferred[actor]
  local audio=appearance.doctorAudio[patient]
  if not audio or audio.character~=state.character or audio.epoch~=(appearance.poisonEpoch or 0) or not state.healedAt or math.abs(audio.time-state.healedAt)>1.2 then return end
  if not hint or hint.id~='doctor' or hint.character~=actor.Character or state.healerCharacter~=actor.Character then return end
  if state.audioMatched then return end
  state.audioMatched=true;hint.corroborated=true;hint.doctorAudioCount=(hint.doctorAudioCount or 0)+1;appearance.doctorAudio[patient]=nil
  notices:roleToast(actor,nil,doctorColor)
 end
 -- The native Doctor controller accepts patients within strictly less than 7
 -- studs and supports closet fallback. Head facing is corroboration, not proof.
 local function doctorFacing(actor,patientChar,patientRoot)
  local _,c=livingRoot(actor);if not c then return false end
  local head=c:FindFirstChild('Head');if not head or not head:IsA('BasePart') then return false end
  local ray=RaycastParams.new();ray.FilterType=Enum.RaycastFilterType.Exclude;ray.FilterDescendantsInstances={c};ray.IgnoreWater=true
  local targets={patientRoot}
  local patientHead=patientChar:FindFirstChild('Head')
  if patientHead and patientHead:IsA('BasePart') then table.insert(targets,patientHead) end
  for _,target in ipairs(targets) do
   local delta=target.Position-head.Position
   if delta.Magnitude>.05 and head.CFrame.LookVector:Dot(delta.Unit)>=.90 then
    local hit=workspace:Raycast(head.Position,delta,ray)
    if not hit or hit.Instance:IsDescendantOf(patientChar) then return true end
   end
  end
  return false
 end
 local function doctorNearby(position,patient,list,counts,own)
  local found,n,excluded=nil,0,0
  for _,p in ipairs(list) do
   if p~=patient then
    local root,c=livingRoot(p)
    if root and not c:GetAttribute('Downed') and not p:GetAttribute('Downed') and not c:GetAttribute('Detained') and not p:GetAttribute('Detained') and (root.Position-position).Magnitude<7 then
     if roleCandidate(p,'doctor',counts,own) then found=p;n+=1 else excluded+=1 end
    end
   end
  end
  if n==1 then return found,n,excluded end
  return nil,n,excluded
 end
 local function sampleRecoveries(list,now,phase,counts,own)
  for _,patient in ipairs(list) do
   local char=patient.Character
   if char and char:IsDescendantOf(workspace) and not char:GetAttribute('Dead') and not patient:GetAttribute('Dead') then
    local root=char:FindFirstChild('HumanoidRootPart') or char.PrimaryPart
    local downed=char:GetAttribute('Downed')==true or patient:GetAttribute('Downed')==true
    local state=recoveryStates[patient]
    if not state or state.character~=char or now-state.sample>1.5 or state.phase~=phase then
     state={character=char,downed=downed,sample=now,untilTime=0,phase=phase};recoveryStates[patient]=state
    end
    if root and root:IsA('BasePart') and phase=='Night' then
     if downed or state.downed then
      local candidate,count,excluded=doctorNearby(root.Position,patient,list,counts,own)
      if downed then
       if count==1 then
        if state.nearby~=candidate then state.visits=0;state.aimedAt=nil;state.firstVisit=now end
        state.visits=math.min(20,(state.visits or 0)+1);state.nearby=candidate;state.nearbyAt=now;state.crowded=false;state.excluded=excluded
        if doctorFacing(candidate,char,root) then state.aimedAt=now end
       elseif count>1 then state.nearby=nil;state.nearbyAt=nil;state.visits=0;state.aimedAt=nil;state.crowded=true
       elseif state.nearbyAt and now-state.nearbyAt>1.4 then state.nearby=nil;state.nearbyAt=nil;state.visits=0;state.aimedAt=nil end
      else
       local actor=recoveryActor(state,candidate,count,now)
       -- A single newly arrived eligible player may be the healer when all other nearby roles are incompatible.
       local unique=count==1 and excluded>0 and candidate~=player and candidate~=nil and (not state.nearby or state.nearby==candidate)
       if not actor and unique and not state.crowded then actor=candidate end
       if actor then
        local _,actorChar=livingRoot(actor)
        if actorChar and not actorChar:GetAttribute('Downed') and not actor:GetAttribute('Downed') and not actor:GetAttribute('Detained') and not actorChar:GetAttribute('Detained') then
         local hum=char:FindFirstChildOfClass('Humanoid')
         if hum and hum.Health>0 and roleCandidate(actor,'doctor',counts,own) and now-(state.lastRecovery or -math.huge)>=3 then
          local aimed=(state.nearby==actor and state.aimedAt and now-state.aimedAt<=1.4) or doctorFacing(actor,char,root)
          -- A fleeting visit without aim is not enough to attribute recovery.
          if aimed or unique or ((state.visits or 0)>=2 and now-(state.firstVisit or now)>=.15) then
           evidence(actor,'doctor',counts,own)
           local hint=inferred[actor]
           if hint and hint.id=='doctor' and hint.character==actorChar and not hint.direct then
            state.lastRecovery=now;state.healer=actor;state.healerCharacter=actorChar;state.healedAt=now;state.audioMatched=false
            hint.doctorRevives=(hint.doctorRevives or 0)+1
            if aimed then hint.doctorAimed=(hint.doctorAimed or 0)+1 end
            if unique then hint.doctorUnique=(hint.doctorUnique or 0)+1 end
            -- Only independent aimed revives or the role-specific recovery sound
            -- elevate confidence. Repeated generic proximity is not sufficient.
            hint.count=math.max(1,hint.doctorAimed or 0)
            appearance.corroborateDoctor(patient,state,now)
            local grade=((hint.doctorAudioCount or 0)>=2 or (hint.doctorAimed or 0)>=3 or (hint.doctorUnique or 0)>=2) and 'HIGHLY LIKELY DOCTOR' or (hint.corroborated or hint.count>=2 or unique) and 'LIKELY DOCTOR' or 'POSSIBLE DOCTOR'
            notices:push('doctor-recovery:'..actor.UserId..':'..patient.UserId..':'..tostring(now),grade,notices:name(actor)..' near '..notices:name(patient)..' during recovery ('..(unique and tostring(excluded)..' incompatible nearby roles excluded; ' or '')..hint.doctorRevives..' distinct recoveries; estimated healer).',appearance.roleRGB.doctor or doctorColor)
           end
          end
         end
        end
       end
      end
     end
    else state.nearby=nil;state.nearbyAt=nil end
    if state.downed and not downed then state.untilTime=now+6;state.nearby=nil;state.nearbyAt=nil;state.visits=0;state.aimedAt=nil;state.firstVisit=nil end
    if downed then state.untilTime=0;state.healer=nil;state.healerCharacter=nil;state.healedAt=nil end
    state.downed=downed;state.sample=now
   else recoveryStates[patient]=nil end
  end
 end
 -- Per the game rule supplied by the user, a visible equipped gun during Night identifies Mafia.
 -- The gunShot effect explicitly takes the shooter character as its first argument.
 local function recordWeapon(plr,char,kind)
  if not plr or plr==player or plr.Character~=char then return end
  local old=weaponEvidence[plr]
  if old and old.character==char and (old.kind=='shot' or kind=='equipped') then return end
  weaponEvidence[plr]={character=char,kind=kind}
 end
 local function visibleGun(char)
  local gun=char:FindFirstChild('Gun')
  if not gun then return false end
  local function visible(part)
   return part:IsA('BasePart') and part.Transparency<.95
  end
  if visible(gun) then return true end
  for _,part in ipairs(gun:GetDescendants()) do
   if visible(part) then return true end
  end
  return false
 end
 -- Testing results never feed back into confirmed role/faction state.
 function appearance.stab:testConfirm(actor,character,victim)
  if not self.experimental or not actor or actor==player or actor.Character~=character or not victim then return false end
  local now=os.clock();local prior=self.testRoles[actor]
  if prior and prior.character==character and prior.victim==victim and now-prior.time<2.5 then return true end
  self.testRoles[actor]={character=character,victim=victim,time=now}
  self.serial+=1
  notices:push('stab-test:'..self.serial,'STAB CONFIRMED (TEST)',notices:name(actor)..' stabbed '..notices:name(victim)..' (experimental attribution; may be wrong).',appearance.roleRGB.mafia or factionColors.mafia)
  return true
 end
 -- Keep suspected stabs independent of confirmed role state and weapon evidence.
 function appearance.stab:signal(kind,position,victim,named)
  if #self.events>=48 then table.remove(self.events,1) end
  self.events[#self.events+1]={kind=kind,position=position,victim=victim,time=os.clock(),named=named==true}
 end
 function appearance.stab:pause()
  table.clear(self.samples);table.clear(self.pending);table.clear(self.events)
 end
 function appearance.stab:sample(list,now,phase,counts,own)
  if phase~='Night' then self:pause();return end
  for i=#self.events,1,-1 do if now-self.events[i].time>4 then table.remove(self.events,i) end end
  local current={}
  for _,p in ipairs(list) do
   local c=p.Character;local h=c and c:FindFirstChildOfClass('Humanoid');local root=c and c:FindFirstChild('HumanoidRootPart')
   if c and h and root and root:IsA('BasePart') and c:IsDescendantOf(workspace) then
    current[p]={character=c,pos=root.Position,time=now,dead=h.Health<=0 or c:GetAttribute('Dead')==true or p:GetAttribute('Dead')==true,down=c:GetAttribute('Downed')==true or p:GetAttribute('Downed')==true,detained=c:GetAttribute('Detained')==true or p:GetAttribute('Detained')==true}
   end
  end
  for victim,state in pairs(current) do
   local prev=self.samples[victim]
   if prev and prev.character==state.character and now-prev.time<=1.3 and not prev.dead and not prev.down and (state.dead or state.down) and not state.detained then
    local actor,actorChar,actorKnown,ambiguous=nil,nil,false,false
    for _,other in ipairs(list) do
     if other~=victim then
      local a=current[other];local old=self.samples[other]
      if a and not a.dead and not a.down and not a.detained then
       local d=(a.pos-state.pos).Magnitude
       if old and old.character==a.character and not old.dead and not old.down and not old.detained and now-old.time<=1.3 then d=math.min(d,(old.pos-prev.pos).Magnitude) end
       if d<=7 then
        local known,side=notices:identity(other,counts,own)
        if roleCandidate(other,'mafia',counts,own) then
         if actor or other==player then ambiguous=true
         else actor=other;actorChar=a.character;actorKnown=known=='mafia' or side=='mafia' end
        end
       end
      end
     end
    end
    if actor and not ambiguous then self.pending[victim]={actor=actor,character=actorChar,victimChar=state.character,position=state.pos,previousPosition=prev.pos,time=now,known=actorKnown} end
   end
  end
  self.samples=current
  for victim,p in pairs(self.pending) do
   if now-p.time>=.65 then
    self.pending[victim]=nil
    local a=current[p.actor];local v=current[victim]
    if a and a.character==p.character and not a.dead and v and v.character==p.victimChar and (v.dead or v.down) then
     local shot,knife,named=false,false,false
     for _,event in ipairs(self.events) do
      if event.time>=p.time-1.4 and event.time<=p.time+1.3 then
       local near=not event.position or math.min((event.position-p.position).Magnitude,(event.position-p.previousPosition).Magnitude)<=35
       if event.kind=='shot' and (event.victim==victim or (not event.victim and near)) then shot=true
       elseif event.kind=='knife' and (event.victim==victim or (not event.victim and event.position and math.min((event.position-p.position).Magnitude,(event.position-p.previousPosition).Magnitude)<=9)) then knife=true;if event.named then named=true end end
      end
     end
     local known=notices:identity(p.actor,counts,own)
     if not named and not shot and roleCandidate(p.actor,'mafia',counts,own) and (p.known or knife) then
      -- An unknown actor needs corroborating knife impact; never write confirmed faction data.
      if not known and knife then self.roles[p.actor]={character=p.character} end
      self.serial+=1
      if knife then self:testConfirm(p.actor,p.character,victim) end
     end
    end
   end
  end
 end
 local function connectShots()
  if not opts.players then return end
  bindRoleSource('phaseShot',function()
   local sourceEpoch=epoch
   return existingService('effectsService').playEffect:connect(function(name,shooter,target,silenced)
    if not alive or epoch~=sourceEpoch or not opts.players then return end
    local ok,started,phase=pcall(function() return svc.gameStarted:get(),svc.gamePhase:get() end)
    if not ok or started~=true then return end
    -- Exact Omen-specific compatibility aliases only; no generic lightning or death.
    if phase=='Discussion' and (name=='omen' or name=='omenStrike' or name=='harbingerStrike' or name=='harbingerOmen') then
     local list=Players:GetPlayers();local counts,own=roleContext(list)
     notices:observeOmen(list,counts,own);return
    end
    local hauntNames={hauntBreath='Breath',hauntQuake='Quake',hauntStalker='Stalker'}
    if hauntNames[name] then
     if phase=='Night' then notices:observeVeilAction('mirage') end
      if notices:trustVeilTeam() then
       notices:push('haunt:'..name..':'..math.floor(os.clock()/2),'MIRAGE HAUNT',hauntNames[name]..' effect received.',factionColors.veil);return
      end
     local clue=notices:observeHaunt(phase)
     notices:push('haunt:'..name..':'..math.floor(os.clock()/2),'MIRAGE HAUNT',clue or (hauntNames[name]..' effect received. Attacker unknown.'),factionColors.veil);return
    elseif name=='poisonApplied' then
     notices:push('poison-applied:'..math.floor(os.clock()/2),'POISONED','Find a Doctor or Medkit. Poisoner identity unknown.',factionColors.veil);return
    elseif name=='poisonCured' then
     notices:push('poison-cured:'..math.floor(os.clock()/2),'POISON CURED','The poison leaves your veins.',factionColors.town);return
    elseif name=='poisonCloud' and typeof(shooter)=='Vector3' then
     if phase=='Night' then notices:observeVeilAction('poisoner') end
     -- Veil teammates already have team information; suppress redundant cloud alerts.
     local own=currentOwnRole()
     if factions[own]=='veil' or (own=='bodyguard' and teamFaction=='veil') then return end
     local c=player.Character;local root=c and c:FindFirstChild('HumanoidRootPart')
     local distance=root and root:IsA('BasePart') and math.floor((root.Position-shooter).Magnitude+.5)
     notices:push('poison-cloud:'..math.floor(os.clock()/2)..':'..math.floor(shooter.X)..':'..math.floor(shooter.Z),'POISON CLOUD',distance and ('Gas deployed '..distance..' studs away. Attacker unknown.') or 'Gas deployed. Attacker unknown.',factionColors.veil);return
    end
    if name~='gunShot' and name~='knifeWound' then return end
    local function characterPlayer(model)
     if typeof(model)~='Instance' or not model:IsA('Model') then return nil end
     local p=Players:GetPlayerFromCharacter(model)
     return p and p.Character==model and p or nil
    end
    local plr=characterPlayer(shooter)
    local victim=characterPlayer(target)
    if name=='knifeWound' then
     if phase~='Night' or not victim then return end
     local root=target:FindFirstChild('HumanoidRootPart')
     local position=root and root:IsA('BasePart') and root.Position or nil
     -- The victim is verified by the effect module. Its unused first argument
     -- is not documented as an attacker; require a plausible nearby player.
     local named=false
     if plr and plr~=victim then
      local actorRoot=shooter:FindFirstChild('HumanoidRootPart')
      if position and actorRoot and actorRoot:IsA('BasePart') and (actorRoot.Position-position).Magnitude<=12 then
       local list=Players:GetPlayers();local counts,own=roleContext(list)
       local known=notices:identity(plr,counts,own)
       if roleCandidate(plr,'mafia',counts,own) then
        named=true
        if plr~=player and not known then appearance.stab.roles[plr]={character=shooter} end
        appearance.stab:testConfirm(plr,shooter,victim)
       end
      end
     end
     appearance.stab:signal('knife',position,victim,named)
     return
    end
    -- Fake shooter models must never be treated as real player gunfire.
    if not plr then return end
    if phase=='Night' then
     local root=shooter:FindFirstChild('HumanoidRootPart')
     local victim=typeof(target)=='Instance' and target:IsA('Model') and Players:GetPlayerFromCharacter(target) or nil
     appearance.stab:signal('shot',root and root:IsA('BasePart') and root.Position or nil,victim)
    end
    if plr==player then return end
    local counts,own=roleContext(Players:GetPlayers())
    if phase=='Discussion' then
     if not roleCandidate(plr,'vigilante',counts,own) then return end
     inferred[plr]={id='vigilante',character=shooter,count=1,direct=true}
     weaponEvidence[plr]=nil
     notices:roleToast(plr,'vigilante')
    elseif phase=='Night' then
     if not roleCandidate(plr,'mafia',counts,own) then return end
     recordWeapon(plr,shooter,'shot')
     local victim=typeof(target)=='Instance' and target:IsA('Model') and Players:GetPlayerFromCharacter(target) or nil
     if victim then notices:push('shot:'..plr.UserId..':'..victim.UserId..':'..math.floor(os.clock()/2),'GUNSHOT',notices:name(plr)..' fired towards '..notices:name(victim),factionColors.mafia) end
    end
   end)
  end)
 end
 local function sampleDoorPositions(list,now)
  for _,plr in ipairs(list) do
   local root,char=livingRoot(plr)
   if root and not char:GetAttribute('Downed') and not plr:GetAttribute('Detained') and not char:GetAttribute('Detained') then
    local head=char:FindFirstChild('Head') or root;if not head:IsA('BasePart') then head=root end
    doorPositions[plr]={position=root.Position,character=char,time=now,head=head.Position,look=head.CFrame.LookVector}
   else doorPositions[plr]=nil end
  end
 end
 local function doorActor(position,list,id,counts,own)
  local now=os.clock();local closest,first,second=nil,math.huge,math.huge
  for _,plr in ipairs(list) do
   local root,char=livingRoot(plr)
   if root and not char:GetAttribute('Downed') and not plr:GetAttribute('Downed') and not plr:GetAttribute('Detained') and not char:GetAttribute('Detained') and roleCandidate(plr,id,counts,own) then
    local distance=(root.Position-position).Magnitude
    local previous=doorPositions[plr]
    if previous and previous.character==char and now-previous.time<=.85 then
     distance=math.min(distance,(previous.position-position).Magnitude)
    end
    if distance<first then second=first;first=distance;closest=plr elseif distance<second then second=distance end
   end
  end
  -- Both abilities have a configured 15-stud range. Competing unknowns stay ambiguous.
  if not closest or closest==player or first>15 then return nil end
  if second<=15 and not (first<=6 and second-first>=5) then return nil end
  return closest
 end
 local function sabotageActor(node,position,list,counts,own)
  local now=os.clock();local candidate,n=nil,0
  local function faces(origin,look,c)
   local delta=position-origin
   if delta.Magnitude<.01 then return false end
   if look:Dot(delta.Unit)<.90 then return false end
   local ray=RaycastParams.new();ray.FilterType=Enum.RaycastFilterType.Exclude;ray.FilterDescendantsInstances={c};ray.IgnoreWater=true
   local hit=workspace:Raycast(origin,delta,ray)
   return not hit or hit.Instance==node or hit.Instance:IsDescendantOf(node)
  end
  for _,p in ipairs(list) do
   local root,c=livingRoot(p)
   if root and not c:GetAttribute('Downed') and not p:GetAttribute('Downed') and not c:GetAttribute('Detained') and not p:GetAttribute('Detained') and roleCandidate(p,'saboteur',counts,own) then
    local head=c:FindFirstChild('Head') or root;if not head:IsA('BasePart') then head=root end
    local recent=doorPositions[p]
    local current=(root.Position-position).Magnitude<=15 and faces(head.Position,head.CFrame.LookVector,c)
    local prior=recent and recent.character==c and recent.head and recent.look and now-recent.time<=.6 and (recent.position-position).Magnitude<=15 and faces(recent.head,recent.look,c)
    if current or prior then candidate=p;n+=1 end
   end
  end
  if n==1 and candidate~=player then return candidate end
 end
 appearance.janitorActions=setmetatable({},{__mode='k'})
 function appearance.recordJanitor(actor,position,counts,own,kind,sourceKind)
  if not actor or actor==player or typeof(position)~='Vector3' or not roleCandidate(actor,'janitor',counts,own) then return end
  local root,c=livingRoot(actor)
  if not root or c:GetAttribute('Downed') or actor:GetAttribute('Downed') or c:GetAttribute('Detained') or actor:GetAttribute('Detained') then return end
  local ready,_,phase=readRound();if not ready or phase~='Night' then return end
  local now=os.clock();local old=appearance.janitorActions[actor]
  if old and old.character~=c then old=nil end
  local strong=sourceKind=='state' or sourceKind=='cleanup'
  -- A lock change and its audio are the same action, not two independent clues.
  local matched=old and (now-old.time<2.5 or (now-old.time<3 and (old.position-position).Magnitude<=5))
  if matched then
   if strong and not old.strong then old.strong=true;old.strongCount+=1 end
   if sourceKind=='state' then old.state=true elseif sourceKind=='cleanup' then old.cleanup=true else old.audio=true end
  else
   old={character=c,time=now,position=position,strong=strong,strongCount=(old and old.strongCount or 0)+(strong and 1 or 0),state=sourceKind=='state',cleanup=sourceKind=='cleanup',audio=sourceKind=='unlock'}
   appearance.janitorActions[actor]=old
   evidence(actor,'janitor',counts,own)
  end
  local hint=inferred[actor]
  if not hint or hint.id~='janitor' or hint.character~=c or hint.direct then return end
  -- Repeated ordinary unlock sounds alone cannot establish likely Janitor.
  hint.count=old.strongCount>=2 and old.strongCount or 1
  if notices.enabled and not matched then
   local grade=hint.count>=2 and 'LIKELY JANITOR' or 'POSSIBLE JANITOR'
   notices:push('janitor-action:'..actor.UserId..':'..tostring(now),grade,notices:name(actor)..' near '..kind..' (estimated actor; '..old.strongCount..' distinct cleanup/lock clues)',appearance.roleRGB.janitor or factionColors.town)
  end
 end
 local function refreshDoors()
  local map=workspace:FindFirstChild('Map')
  if not opts.players then stopDoors();return end
  if map==doorFolder then return end
  stopDoors();doorFolder=map;if not map then return end
  local names={Doors=true,Closets=true,Lockers=true};local recentLocks={};local actorLocks={};local lockEpoch=appearance.poisonEpoch or 0
  local function inTargetFolder(o)
   local node=o
   while node and node.Parent~=map do node=node.Parent end
   return node and names[node.Name]==true
  end
  local function watch(o)
   if doorHooks[o] or not (o:IsA('Model') or o:IsA('BasePart')) or not inTargetFolder(o) then return end
   if not o:FindFirstChild('Base') and o:GetAttribute('Locked')==nil then return end
   local previous=o:GetAttribute('Locked');local watchedAt=os.clock()
   doorHooks[o]=o:GetAttributeChangedSignal('Locked'):Connect(function()
    local current=o:GetAttribute('Locked');local before=previous;previous=current
    if not alive or not opts.players or before==current then return end
    -- Missing state can be streaming/removal, not a confirmed unlock.
    if current==nil then return end
    if type(current)~='boolean' then return end
    -- New/streamed objects may initialize Locked; do not count initialization as an action.
    if type(before)~='boolean' and not (before==nil and current==true and os.clock()-watchedAt>1) then return end
    local ready,_,phase=readRound();if not ready or phase~='Night' then return end
    local node=o
    while node.Parent and node.Parent~=map and not names[node.Parent.Name] do node=node.Parent end
    local base=node:FindFirstChild('Base',true)
    local position=base and base:IsA('BasePart') and base.Position or o:GetPivot().Position
    local now=os.clock()
    if lockEpoch~=(appearance.poisonEpoch or 0) then table.clear(recentLocks);table.clear(actorLocks);lockEpoch=appearance.poisonEpoch or 0 end
    local last=recentLocks[node]
    if last and last.locked==current and now-last.time<1.0 then return end
    recentLocks[node]={locked=current,time=now}
    local list=Players:GetPlayers();local counts,own=roleContext(list)
    local id=current and 'saboteur' or 'janitor'
     if id=='saboteur' and notices:trustVeilTeam(own) then return end
    if current and before==false then notices:noteVeilActivity('saboteur',nil,counts,own) end
    local actor;if current then actor=sabotageActor(node,position,list,counts,own) else actor=doorActor(position,list,id,counts,own) end
    if not actor then return end
    if id=='saboteur' and not notices:isVeilMember(actor,counts,own) then return end
    if id=='janitor' then appearance.recordJanitor(actor,position,counts,own,'a lock being removed','state');return end
    local previousAction=actorLocks[actor]
    -- Config cooldown is 3s; allow a small replication tolerance.
    if previousAction and previousAction.id==id and previousAction.character==actor.Character and now-previousAction.time<2.5 then return end
    local count=previousAction and previousAction.character==actor.Character and previousAction.count or 0
    actorLocks[actor]={id=id,character=actor.Character,time=now,count=count+1}
    notices:recordVeilActor(actor,id,counts,own)
    evidence(actor,id,counts,own)
    local hint=inferred[actor]
    if hint and hint.id=='saboteur' and hint.character==actor.Character and not hint.direct and notices:isVeilMember(actor,counts,own) then
     hint.lockCount=(hint.lockCount or 0)+1
     local label,_,known=roleFor(actor,counts,own)
     local grade=hint.lockCount>=3 and 'HIGHLY LIKELY SABOTEUR' or (hint.lockCount>=2 or label=='VEIL' or known=='veil') and 'LIKELY SABOTEUR' or 'POSSIBLE SABOTEUR'
     notices:push('sabotage:'..actor.UserId..':'..tostring(now),grade,notices:name(actor)..' facing a newly locked object ('..hint.lockCount..' distinct lock clues; estimated actor).',factionColors.veil)
    end
   end)
  end
  for _,folder in ipairs(map:GetChildren()) do
   if names[folder.Name] then for _,o in ipairs(folder:GetDescendants()) do watch(o) end end
  end
  -- Config describes dropping a potion followed by releasing its gas, but does not
  -- document replicated object names. Exact aliases below are a conservative
  -- compatibility fallback: never treat poison exposure, arbitrary particles or
  -- mere proximity as a completed placement.
  local poisonNames={poisonpotion='drop',poisonflask='drop',placedpoisonpotion='drop',poisonergas='gas',poisongas='gas',poisoncloud='gas',poisonpuddle='gas'}
  local pending,completed={},{}
  local poisonSeen=setmetatable({},{__mode='k'})
  local poisonEpoch=appearance.poisonEpoch or 0
  local function poisonObject(o)
   if not (o:IsA('Model') or o:IsA('BasePart')) then return end
   local kind=poisonNames[o.Name:lower():gsub('[%s_%-]','')]
   if not kind then return end
   if o:IsA('Model') and not o:FindFirstChildWhichIsA('BasePart',true) then return end
   local parent=o.Parent
   while parent and parent~=map and parent~=workspace do
    if poisonNames[parent.Name:lower():gsub('[%s_%-]','')] then return end
    if parent:IsA('Model') and Players:GetPlayerFromCharacter(parent) then return end
    parent=parent.Parent
   end
   if poisonSeen[o] then return end
   poisonSeen[o]=true
   if not alive or not opts.players then return end
   local ready,_,phase=readRound();if not ready or phase~='Night' then return end
   local epochNow=appearance.poisonEpoch or 0
   if poisonEpoch~=epochNow then table.clear(pending);table.clear(completed);poisonEpoch=epochNow end
   local now=os.clock()
   for i=#pending,1,-1 do if now-pending[i].time>30 then table.remove(pending,i) end end
   local pos=o:GetPivot().Position
   if kind=='drop' then
    notices:observeVeilAction('poisoner')
    local list=Players:GetPlayers();local counts,own=roleContext(list)
    local actor,character;local ambiguous=false
    for _,p in ipairs(list) do
     local root,c=livingRoot(p)
     if root and not c:GetAttribute('Downed') and not p:GetAttribute('Downed') and not c:GetAttribute('Detained') and not p:GetAttribute('Detained') then
      local distance=(root.Position-pos).Magnitude
      local recent=doorPositions[p]
      if recent and recent.character==c and now-recent.time<=.85 then distance=math.min(distance,(recent.position-pos).Magnitude) end
      if distance<=7 then
       local known,side=notices:identity(p,counts,own)
      if side=='veil' and roleCandidate(p,'poisoner',counts,own) then
        if actor or p==player then ambiguous=true else actor=p;character=c end
       end
      end
     end
    end
    if not actor or ambiguous then return end
    for _,record in ipairs(pending) do if (record.position-pos).Magnitude<=3 and now-record.time<1.2 then return end end
    if #pending>=20 then table.remove(pending,1) end
    notices:recordVeilActor(actor,'poisoner',counts,own)
    table.insert(pending,{actor=actor,character=character,position=pos,time=now,phaseEpoch=poisonEpoch})
   else
    notices:observeVeilAction('poisoner')
    local index,record
    for i,drop in ipairs(pending) do
     if drop.phaseEpoch==poisonEpoch and (drop.position-pos).Magnitude<=8 then
      if record then return end
      index=i;record=drop
     end
    end
    if not record then return end
    table.remove(pending,index)
    local actor=record.actor
    if actor.Character~=record.character or actor.Parent~=Players then return end
   local list=Players:GetPlayers();local counts,own=roleContext(list)
   if not roleCandidate(actor,'poisoner',counts,own) then completed[actor]=nil;return end
   local tally=completed[actor]
    if not tally or tally.character~=record.character then tally={character=record.character,count=0};completed[actor]=tally end
    tally.count+=1
    notices:recordVeilActor(actor,'poisoner',counts,own)
    if tally.count>=2 then
     local _,_,known=roleFor(actor,counts,own)
     if known and known~='veil' and known~='poisoner' then return end
     evidence(actor,'poisoner',counts,own)
     local hint=inferred[actor]
     if hint and hint.id=='poisoner' and hint.character==record.character and not hint.direct then hint.count=math.max(hint.count,tally.count) end
    end
   end
  end
  table.insert(doorFolderHooks,workspace.DescendantAdded:Connect(function(o)
   if not poisonNames[o.Name:lower():gsub('[%s_%-]','')] then return end
   task.defer(function() if alive and doorFolder==map and o:IsDescendantOf(workspace) then pcall(poisonObject,o) end end)
  end))
  table.insert(doorFolderHooks,map.DescendantAdded:Connect(function(o) watch(o);if o.Parent and o.Name=='Base' then watch(o.Parent) end end))
  table.insert(doorFolderHooks,map.DescendantRemoving:Connect(function(o) if doorHooks[o] then disconnect(doorHooks[o]);doorHooks[o]=nil end;recentLocks[o]=nil end))
 end
 function appearance.apply(target,m)
  local percent=target:IsA('Player') and appearance.playerSize or appearance.medkitSize
  local scaleFactor=percent/100
  local width=m.accountRow and (m.accountWidth or 156) or 156
  local height=m.baseHeight+(m.accountRow and 36 or 0)
  if m.lastHeight~=height or m.lastScale~=percent or m.lastWidth~=width then
   m.panel.Size=UDim2.fromOffset(width,height)
   m.uiScale.Scale=scaleFactor
   -- Reserve a few physical pixels around the centered panel for its outer UIStroke.
   m.bill.Size=UDim2.fromOffset(math.max(1,math.ceil(width*scaleFactor)+6),math.max(1,math.ceil(height*scaleFactor)+6))
   m.lastHeight=height;m.lastScale=percent;m.lastWidth=width
  end
  -- Keep the identity footer entirely inside the card, below all role details.
  if m.lastFooterBase~=m.baseHeight or m.lastFooterRow~=m.accountRow or m.lastFooterTheme~=appearance.theme then
   if m.accountRow then
    m.accountRow.Position=UDim2.fromOffset(10,m.baseHeight+6)
    m.accent.Size=UDim2.fromOffset(appearance.getTheme().accent,math.max(0,m.baseHeight-8))
   else
    m.accent.Size=UDim2.new(0,appearance.getTheme().accent,1,-8)
   end
   m.lastFooterBase=m.baseHeight;m.lastFooterRow=m.accountRow;m.lastFooterTheme=appearance.theme
  end
  if m.lastBoxes~=opts.boxes then
   m.panel.BackgroundTransparency=opts.boxes and .06 or 1
   m.border.Enabled=opts.boxes;m.accent.Visible=opts.boxes;if m.dot then m.dot.Visible=opts.boxes end;if m.rail then m.rail.Visible=opts.boxes end
   m.name.TextStrokeTransparency=opts.boxes and 1 or .35
   m.text.TextStrokeTransparency=opts.boxes and 1 or .35
   m.silenceText.TextStrokeTransparency=opts.boxes and 1 or .35
   m.voteText.TextStrokeTransparency=opts.boxes and 1 or .35
   m.lastBoxes=opts.boxes
  end
  if m.accountRow and m.lastAccountBoxes~=opts.boxes then
   m.accountRow.BackgroundTransparency=opts.boxes and .18 or 1
   if m.accountText then m.accountText.TextStrokeTransparency=opts.boxes and 1 or .35 end
   m.lastAccountBoxes=opts.boxes
  end
 end
 function appearance.refresh()
  for target,m in pairs(marks) do
   if m.bill.Parent then appearance.apply(target,m) end
  end
 end
 local function mark(target,adornee,anchor,color,text,showFill,knownRole,silence,roleColorKey,voteLabel)
  if not alive or lifecycle.closed or not overlay or not worldOverlay then return end
  local baseColor=color
  local theme=appearance.getTheme()
  local key=roleColorKey or (target:IsA('Player') and 'unknown' or 'medkit')
  color=appearance.themeColor(key,color)
  local headerHeight=0
  local fillTransparency=(target:IsA('Player') and appearance.playerFill or appearance.medkitFill)/100
  local m=marks[target]
  if m and not m.bill.Parent then clearMark(target);m=nil end
  if m and (m.adornee~=adornee or m.anchor~=anchor) then
   m.adornee=adornee;m.anchor=anchor;m.bill.Adornee=anchor
   if m.highlight then m.highlight.Adornee=adornee end
  end
  if not m then
   local b=new('BillboardGui',{Name='KittyOverlayLabel',Adornee=anchor,Size=UDim2.fromOffset(156,25),StudsOffsetWorldSpace=target:IsA('Player') and Vector3.new(0,2.8,0) or Vector3.new(0,2.5,0),AlwaysOnTop=true,LightInfluence=0,Enabled=true,MaxDistance=math.huge},pg)
   local panel=new('Frame',{Size=UDim2.fromOffset(156,25),AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BackgroundColor3=rgb('FFFFFF'),BackgroundTransparency=.06,BorderSizePixel=0},b);round(panel,8)
   local gradient=new('UIGradient',{Color=ColorSequence.new(color:Lerp(rgb('242235'),.86),rgb('0A0B13')),Rotation=100},panel)
   local banner=new('TextLabel',{Name='ThemeBanner',Position=UDim2.fromOffset(10,4),Size=UDim2.new(1,-20,0,12),Text='',TextSize=9,Font=Enum.Font.GothamBold,BackgroundColor3=rgb('242A37'),BackgroundTransparency=.12,BorderSizePixel=0,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd,Visible=false},panel);round(banner,4)
   local uiScale=new('UIScale',{Scale=1},panel)
   local border=new('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1.2,Transparency=.24,Color=color},panel)
   local accent=new('Frame',{Position=UDim2.fromOffset(3,4),Size=UDim2.new(0,3,1,-8),BackgroundColor3=color,BorderSizePixel=0},panel);round(accent,2)
   local dot=new('Frame',{Position=UDim2.new(1,-13,0,9),Size=UDim2.fromOffset(6,6),Rotation=45,BackgroundColor3=color,BorderSizePixel=0},panel);round(dot,1)
   local rail=new('Frame',{Position=UDim2.fromOffset(13,0),Size=UDim2.new(1,-26,0,2),BackgroundColor3=color,BorderSizePixel=0},panel);round(rail,2)
   new('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.5,.1),NumberSequenceKeypoint.new(1,1)})},rail)
   local name=new('TextLabel',{Position=UDim2.fromOffset(9,3),Size=UDim2.new(1,-24,0,19),BackgroundTransparency=1,TextSize=13,Font=Enum.Font.GothamBold,TextColor3=rgb('F5F7FF'),TextTruncate=Enum.TextTruncate.AtEnd,TextXAlignment=Enum.TextXAlignment.Center},panel)
   local role=new('TextLabel',{Position=UDim2.fromOffset(6,23),Size=UDim2.new(1,-12,0,0),BackgroundTransparency=1,TextSize=11,Font=Enum.Font.GothamBold,TextColor3=color,TextWrapped=true,TextYAlignment=Enum.TextYAlignment.Top,TextXAlignment=Enum.TextXAlignment.Center,Visible=false},panel)
   local silenceText=new('TextLabel',{Name='SilenceStatus',Position=UDim2.fromOffset(6,23),Size=UDim2.new(1,-12,0,14),BackgroundTransparency=1,Text='',TextSize=10,Font=Enum.Font.GothamBold,TextColor3=rgb('E0B4FF'),TextXAlignment=Enum.TextXAlignment.Center,Visible=false},panel)
   local voteText=new('TextLabel',{Name='VoteObservation',Position=UDim2.fromOffset(8,25),Size=UDim2.new(1,-16,0,0),BackgroundTransparency=1,Text='',TextSize=11,Font=Enum.Font.GothamBold,TextColor3=rgb('F2D878'),TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Top,Visible=false},panel)
   m={bill=b,panel=panel,uiScale=uiScale,border=border,accent=accent,dot=dot,rail=rail,gradient=gradient,banner=banner,name=name,text=role,silenceText=silenceText,voteText=voteText,adornee=adornee,anchor=anchor,baseHeight=25};marks[target]=m
  end
  local showAccount=accountIdentityEnabled and target:IsA('Player')
  if showAccount and not m.accountRow then
   local username='@'..target.Name
   local measured=game:GetService('TextService'):GetTextSize(username,11,Enum.Font.GothamMedium,Vector2.new(1000,100)).X
   -- 20px outer inset + 30px avatar/text lead + 8px right inset + 4px text slack.
   m.accountWidth=math.clamp(math.ceil(measured)+62,156,248)
   local row=new('Frame',{Name='AccountIdentity',Position=UDim2.fromOffset(10,m.baseHeight+6),Size=UDim2.new(1,-20,0,24),BackgroundColor3=rgb('242A37'),BackgroundTransparency=.18,BorderSizePixel=0,ClipsDescendants=true},m.panel);round(row,6)
   local image=new('ImageLabel',{Size=UDim2.fromOffset(18,18),Position=UDim2.fromOffset(5,3),BackgroundTransparency=1,Image='rbxthumb://type=AvatarHeadShot&id='..target.UserId..'&w=100&h=100',ScaleType=Enum.ScaleType.Fit},row);round(image,9)
   m.accountText=new('TextLabel',{Position=UDim2.fromOffset(30,0),Size=UDim2.new(1,-38,1,0),BackgroundTransparency=1,Text=username,TextColor3=rgb('E2E8F4'),TextSize=11,Font=Enum.Font.GothamMedium,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd},row)
   m.accountRow=row;m.lastAccountBoxes=nil;m.lastTheme=nil
  elseif not showAccount and m.accountRow then
   m.accountRow:Destroy();m.accountRow=nil;m.accountText=nil;m.accountWidth=nil;m.lastAccountBoxes=nil
  end
  if m.lastText~=text or m.lastSilence~=silence or m.lastVoteLabel~=voteLabel or m.lastHeader~=headerHeight then
   local name,detail=text:match('^([^\n]*)\n?(.*)$')
   name=name or text;detail=detail or ''
   local height=0
   if detail~='' then
    -- Measure wrapped details only when the label text changes.
    height=math.max(12,math.ceil(game:GetService('TextService'):GetTextSize(detail,11,Enum.Font.GothamBold,Vector2.new(144,10000)).Y)+2)
   end
   local silenceHeight=silence and 15 or 0
   m.name.Position=UDim2.fromOffset(9,3+headerHeight);m.silenceText.Position=UDim2.fromOffset(6,23+headerHeight);m.dot.Position=UDim2.new(1,-13,0,9+headerHeight)
   m.silenceText.Visible=silence~=nil
   m.silenceText.Text=({explicit='SILENCED',possible='POSSIBLY SILENCED (EXP)',transition='SILENCED (EXP)',missing='SILENCED (EXP)',restricted='SILENCED (EXP)',attribute='SILENCED (EXP)',inactive='SILENCED? (EXP)'})[silence] or ''
   m.name.Text=name;m.text.Text=detail;m.text.Visible=detail~='';m.text.Position=UDim2.fromOffset(6,23+headerHeight+silenceHeight);m.text.Size=UDim2.new(1,-12,0,height)
   local voteHeight=voteLabel and math.max(14,math.ceil(game:GetService('TextService'):GetTextSize(voteLabel,11,Enum.Font.GothamBold,Vector2.new(140,10000)).Y)+3) or 0
   m.voteText.Text=voteLabel or '';m.voteText.Visible=voteLabel~=nil;m.voteText.Position=UDim2.fromOffset(8,25+headerHeight+height+silenceHeight);m.voteText.Size=UDim2.new(1,-16,0,voteHeight)
   m.baseHeight=25+headerHeight+height+silenceHeight+voteHeight;m.lastHeader=headerHeight
   m.bill.Enabled=text~='';m.lastText=text;m.lastSilence=silence;m.lastVoteLabel=voteLabel
  end
  appearance.apply(target,m)
  m.banner.Visible=false
  if m.lastTheme~=appearance.theme then
   local corner=m.panel:FindFirstChildOfClass('UICorner');if corner then corner.CornerRadius=UDim.new(0,theme.radius) end
   m.border.Thickness=theme.stroke;m.border.Transparency=theme.alpha
   m.name.Font=theme.font;m.name.TextColor3=rgb(theme.ink)
   m.dot.Rotation=theme.rotation
   m.banner.Text=theme.banner;m.banner.Font=theme.font
   m.gradient.Rotation=theme.angle
   if m.accountRow then m.accountRow.BackgroundColor3=rgb(theme.footer);m.accountText.TextColor3=rgb(theme.ink) end
  end
  local native=target:IsA('Player') and adornee:FindFirstChild('managedHighlight') or nil
  if native and (not native:IsA('Highlight') or not native.Enabled) then native=nil end
  if showFill and native and knownRole then
   if m.highlight then m.highlight:Destroy();m.highlight=nil end
   styleNative(m,native,color)
  elseif showFill then
   releaseNative(m)
   if not m.highlight or not m.highlight.Parent then
    local ok,h=pcall(new,'Highlight',{Name='KittyOverlayHighlight',Adornee=adornee,Enabled=true,OutlineTransparency=theme.outline,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,FillTransparency=fillTransparency,FillColor=color,OutlineColor=color},worldOverlay)
    if ok then m.highlight=h;m.highlightColor=color;m.highlightFill=fillTransparency end
   else
    local h=m.highlight
    if h.OutlineTransparency~=theme.outline then h.OutlineTransparency=theme.outline end
    if m.highlightFill~=fillTransparency then h.FillTransparency=fillTransparency;m.highlightFill=fillTransparency end
    if m.highlightColor~=color then h.FillColor=color;h.OutlineColor=color;m.highlightColor=color end
   end
  else
   releaseNative(m);if m.highlight then m.highlight:Destroy();m.highlight=nil end
  end
  local blackout=false
  if empEnabled and empBus then local ok,value=pcall(empBus.get);blackout=ok and value==true end
  local rendered=m.native or m.highlight
  local fallback=blackout and showFill and (not rendered or not rendered.Enabled)
  if fallback then
   local root=target:IsA('Player') and (adornee:FindFirstChild('HumanoidRootPart') or anchor) or anchor
   if not m.empMarker then
    local guiMarker=new('BillboardGui',{Name='KittyEMPMarker',Adornee=root,Size=UDim2.fromScale(3,4.5),AlwaysOnTop=true,LightInfluence=0,MaxDistance=math.huge},pg)
    local fill=new('Frame',{Size=UDim2.fromScale(1,1),BorderSizePixel=0,BackgroundTransparency=fillTransparency,BackgroundColor3=color},guiMarker)
    local stroke=new('UIStroke',{Thickness=1.5,Color=color,Transparency=.15},fill)
    m.empMarker=guiMarker;m.empFill=fill;m.empStroke=stroke
   end
   if m.empMarker.Adornee~=root then m.empMarker.Adornee=root end
   if not m.empMarker.Enabled then m.empMarker.Enabled=true end
   if m.empFill.BackgroundTransparency~=fillTransparency then m.empFill.BackgroundTransparency=fillTransparency end
   if m.empFill.BackgroundColor3~=color then m.empFill.BackgroundColor3=color;m.empStroke.Color=color end
  elseif m.empMarker then m.empMarker:Destroy();m.empMarker=nil;m.empFill=nil;m.empStroke=nil end
  if m.lastColor~=color or m.lastTheme~=appearance.theme then
   m.text.TextColor3=color;m.accent.BackgroundColor3=color;m.border.Color=color
   m.dot.BackgroundColor3=color;m.rail.BackgroundColor3=color
   m.gradient.Color=ColorSequence.new(color:Lerp(rgb(theme.bg),.86),rgb(theme.deep))
   m.banner.BackgroundColor3=color:Lerp(rgb(theme.bg),.72);m.banner.TextColor3=rgb(theme.ink)
   m.lastColor=color;m.lastTheme=appearance.theme
  end
  if knownRole and target:IsA('Player') and (baseColor==factionColors.mafia or baseColor==factionColors.veil) then
   local rendered=m.native or m.highlight
   reportRole((baseColor==factionColors.mafia and 'mafia ' or 'veil ')..target.UserId,rendered and (rendered.Enabled and 'team fill enabled' or 'team fill disabled by game') or 'team fill unavailable')
  end
 end
 local function anchorFor(o)
  if o:IsA('BasePart') then return o end
  if o:IsA('Model') then return o.PrimaryPart or o:FindFirstChildWhichIsA('BasePart',true) end
 end
 local rayParams=RaycastParams.new();rayParams.FilterType=Enum.RaycastFilterType.Exclude;rayParams.IgnoreWater=true
 local function connectClues()
  if clueConnection or not opts.players then return end
  local client=RS:FindFirstChild('client');local modules=client and client:FindFirstChild('modules')
  local mod=modules and modules:FindFirstChild('soundEmissionBus')
  if not mod then return end
  local ok,bus=pcall(require,mod)
  if not ok or type(bus)~='table' or not bus.emitted then return end
  clueConnection=bus.emitted:Connect(function(event)
   if not alive or not opts.players or type(event)~='table' then return end
   local sound,source=event.sound,event.source
   if typeof(sound)~='Instance' or not sound:IsA('Sound') or typeof(source)~='Instance' or typeof(event.position)~='Vector3' then return end
   local name=string.lower(sound.Name)
   -- A recovery sound confirms the recovery, not the healer. Match only an actual
   -- patient character source and a separately observed downed-to-living transition.
   if name=='doctorsavedwoundedperson' or tostring(sound.SoundId):match('(%d+)$')=='1843054047' then
    if type(event.time)~='number' or math.abs(os.clock()-event.time)>.5 then return end
    local ready,_,phase=readRound();if not ready or phase~='Night' then return end
    local node=source
    while node and node~=workspace do
     if node:IsA('Model') then
      local patient=Players:GetPlayerFromCharacter(node)
      if patient and patient.Character==node then
       appearance.doctorAudio[patient]={character=node,time=os.clock(),epoch=appearance.poisonEpoch or 0}
       local state=recoveryStates[patient]
       if state and state.character==node then appearance.corroborateDoctor(patient,state,os.clock()) end
       break
      end
     end
     node=node.Parent
    end
    return
   end
   -- Exact identifiers and sound IDs from audioConfig. Do not count normal opening.
   local cleanupKind=({janitorcleanup='a cleanup sound',doorunlocked='a door unlocking',closetunlocked='a closet unlocking',lockerunlocked='a locker unlocking'})[name]
   if not cleanupKind then
    local asset=tostring(sound.SoundId):match('(%d+)$')
    cleanupKind=({['9120741236']='a cleanup sound',['6091973938']='a door unlocking',['4381793351']='a closet unlocking',['9116323566']='a locker unlocking'})[asset]
   end
   if cleanupKind then
    if type(event.time)~='number' or math.abs(os.clock()-event.time)>.5 then return end
    local ready,_,phase=readRound();if not ready or phase~='Night' then return end
    local camera=workspace.CurrentCamera
    if not camera or type(event.maxDistance)~='number' or event.maxDistance<=0 or type(event.volume)~='number' or event.volume<=0 or (event.position-camera.CFrame.Position).Magnitude>=event.maxDistance then return end
    local list=Players:GetPlayers();local counts,own=roleContext(list)
    -- The emitting object can be the door or trap, not the actor. Treat it as proximity evidence.
    local actor=doorActor(event.position,list,'janitor',counts,own)
    if actor then appearance.recordJanitor(actor,event.position,counts,own,cleanupKind,cleanupKind=='a cleanup sound' and 'cleanup' or 'unlock') end
    return
   end
   local asset=tostring(sound.SoundId):match('(%d+)$')
   local isShot=name:match('^gunshot%d*$')~=nil or name=='silencergunshot'
   local isKnife=name:match('^knifehit%d*$')~=nil or asset=='4678745096' or asset=='4681190180' or asset=='4471648128' or asset=='125798603935780'
   local clue=isShot and 'Gunshot sound' or isKnife and 'Knife impact sound' or nil
   if not clue or type(event.time)~='number' or math.abs(os.clock()-event.time)>.5 then return end
   -- DeceptionGunShot and CheapTrickShot produce normal audio without a real shooter.
   -- Only player-character sources can contribute gunfire evidence.
   local sourcePlayer=nil;local sourceNode=source
   while sourceNode and sourceNode~=workspace do
    if sourceNode:IsA('Model') then
     local p=Players:GetPlayerFromCharacter(sourceNode)
     if p and p.Character==sourceNode then sourcePlayer=p;break end
    end
    sourceNode=sourceNode.Parent
   end
   if isShot and not sourcePlayer then return end
   if activeNight and not isShot then
    appearance.stab:signal('knife',event.position,sourcePlayer)
   end
   -- Actual gunShot effect carries a target; avoid a duplicate untargeted
   -- sound event that could incorrectly veto another player's knife wound.
   local camera=workspace.CurrentCamera
   if isShot then
    local ok,started,phase=pcall(function() return svc.gameStarted:get(),svc.gamePhase:get() end)
    local model=source:IsA('Model') and source or source:FindFirstAncestorOfClass('Model')
    local shooter=model and Players:GetPlayerFromCharacter(model)
    if ok and started==true and shooter and shooter~=player then
     if phase=='Night' then recordWeapon(shooter,model,'shot')
     elseif phase=='Discussion' then inferred[shooter]={id='vigilante',character=model,count=1,direct=true};weaponEvidence[shooter]=nil end
    end
   end
   if not activeNight then return end
   local hearing=type(event.maxDistance)=='number' and math.min(event.maxDistance,120) or 0
   if not camera or hearing<=0 or type(event.volume)~='number' or event.volume<=0 or (event.position-camera.CFrame.Position).Magnitude>=hearing then return end
   local node=source
   while node and node~=workspace do
    if node:IsA('Model') then
     local plr=Players:GetPlayerFromCharacter(node)
     if plr then
      if plr~=player and node:IsDescendantOf(workspace) then
       local rootPart=node:FindFirstChild('HumanoidRootPart')
       if rootPart and rootPart:IsA('BasePart') then
        rayParams.FilterDescendantsInstances=player.Character and {player.Character,camera} or {camera}
        local result=workspace:Raycast(camera.CFrame.Position,rootPart.Position-camera.CFrame.Position,rayParams)
        if not result or result.Instance:IsDescendantOf(node) then
         clues[plr]={text=clue,expires=os.clock()+6,character=node}
        end
       end
      end
      return
     end
    end
    node=node.Parent
   end
  end)
 end
 local lastResolve=-math.huge;local lastClueResolve=-math.huge
 local function update()
  if not alive or not gui.Parent then stop();return end
  if not any() then return end
  local currentEpoch=epoch
  if os.clock()-lastResolve>=2 then
   lastResolve=os.clock()
   if (not svc or not empBus) and not resolvingCore then
    resolvingCore=true
    task.spawn(function()
     local ok,err=pcall(function()
      resolveCore(currentEpoch)
      -- Subscribe as soon as the existing game service becomes available.
      if alive and epoch==currentEpoch and opts.players and svc then connectRoleSources();connectShots() end
     end)
     if epoch==currentEpoch then resolvingCore=false end
     if not ok then warn('[Kitty Mafia ESP core] '..tostring(err)) end
    end)
   end
   if opts.players and svc then connectRoleSources();connectShots() end
   if opts.players and not resolvingOptional then
    resolvingOptional=true
    task.spawn(function()
     local ok,err=pcall(function()
      resolveOptional(currentEpoch)
      if alive and epoch==currentEpoch and overlay and opts.players then refreshCachedRoles();connectClues() end
     end)
     if epoch==currentEpoch then resolvingOptional=false end
     if not ok then warn('[Kitty Mafia ESP optional] '..tostring(err)) end
    end)
   end
   if opts.players then
    local ok,err=pcall(refreshDoors)
    if not ok then warn('[Kitty Mafia ESP doors] '..tostring(err)) end
   end
  end
  if not alive or currentEpoch~=epoch or not any() or not overlay then return end
  local ready,reason,phase=readRound();if statusText.Text~=reason then statusText.Text=reason end
  if not opts.players then stopClues() end
  if not ready or phase~='Night' then clearClues() else activeNight=opts.players end
  for plr,clue in pairs(clues) do
   if clue.expires<=os.clock() or plr.Character~=clue.character then clues[plr]=nil end
  end
  local camera=workspace.CurrentCamera
  if opts.players and svc then
   local ok,started=pcall(function() return svc.gameStarted:get() end)
   if ok and started==true then refreshOwnTeam(phase);if notices.enabled then notices:team(Players:GetPlayers(),currentOwnRole()) end end
  end
  if not ready then notices.lastMafia=nil;notices.lastMafiaCandidate=nil;appearance.stab:pause();if voteState.phase or voteState.layer then voteState:reset() end;table.clear(recoveryStates);table.clear(doorPositions);table.clear(silenceNotes.marked);table.clear(silenceNotes.samples);silenceNotes.scanPhase=nil;if silenceNotes.experimental and silenceNotes.diagnostic then silenceNotes.diagnostic.Text='Waiting for active round...' end;clearMarks();return end
  if not opts.players then appearance.stab:pause();table.clear(recoveryStates);table.clear(silenceNotes.marked);table.clear(silenceNotes.samples);silenceNotes.scanPhase=nil;if silenceNotes.experimental and silenceNotes.diagnostic then silenceNotes.diagnostic.Text='Enable Player ESP to observe' end end
  if not camera then return end
  local wanted={};local candidates={};local highlightCount=0
  if opts.players then
   local playerList=Players:GetPlayers();local disguiseCounts={};local myRole=currentOwnRole()
   -- Witch Silence experiment: a quiet player is not a silenced player.
   -- At most one label; only explicit status or a stable permission transition can qualify.
   local experimental={}
   local notes=silenceNotes
   local now=os.clock()
   if notes.experimental then
    if phase~=notes.scanPhase then
     local previous=notes.scanPhase;notes.scanPhase=phase
     if phase=='Discussion' then
      notes.meetingAt=now;table.clear(notes.samples);table.clear(notes.flags);table.clear(notes.speakers);notes.meetingMessages=0
     elseif phase~='Voting' or previous~='Discussion' then
      notes.meetingAt=nil;table.clear(notes.samples);table.clear(notes.flags);table.clear(notes.speakers);notes.meetingMessages=0
     end
    end
    local function eligible(p,c)
     local h=c and c:FindFirstChildOfClass('Humanoid')
     return h and h.Health>0 and not p:GetAttribute('Dead') and not c:GetAttribute('Dead') and not p:GetAttribute('Downed') and not c:GetAttribute('Downed') and not p:GetAttribute('Detained') and not c:GetAttribute('Detained')
    end
    local open,blocked,missing,visibleCount=0,0,0,0
    local explicitCandidates,transitionCandidates={},{}
    local visibleCandidates={}
    -- Check exact native overhead text only when normally visible.
    local function visibleSilenceMarker(c)
     local head=c:FindFirstChild('Head')
     if not head or not head:IsA('BasePart') then return false end
     local _,onScreen=camera:WorldToViewportPoint(head.Position)
     if not onScreen then return false end
     local rayParams=RaycastParams.new()
     rayParams.FilterType=Enum.RaycastFilterType.Exclude
     rayParams.FilterDescendantsInstances=player.Character and {player.Character} or {}
     local hit=workspace:Raycast(camera.CFrame.Position,head.Position-camera.CFrame.Position,rayParams)
     if hit and not hit.Instance:IsDescendantOf(c) then return false end
     for _,gui in ipairs(c:GetDescendants()) do
      if gui:IsA('BillboardGui') and gui.Enabled and gui.Name~='KittyOverlayLabel' then
       local adornee=gui.Adornee or gui.Parent
       if adornee and adornee:IsDescendantOf(c) and (gui.MaxDistance==0 or (head.Position-camera.CFrame.Position).Magnitude<=gui.MaxDistance) then
        for _,item in ipairs(gui:GetDescendants()) do
         if item:IsA('TextLabel') and item.Visible and item.TextTransparency<1 then
          local labelText=item.Text:gsub('<[^>]->',''):lower():match('^%s*(.-)%s*$')
          if labelText=='silenced' or labelText=='witch silenced' then
           local visible=true
           local parent=item.Parent
           while parent and parent~=gui do
            if parent:IsA('GuiObject') and not parent.Visible then visible=false;break end
            parent=parent.Parent
           end
           if visible and parent==gui then return true end
          end
         end
        end
       end
      end
     end
     return false
    end
    local selected,kind=nil,nil
    local status='Watching for visible silence...'
    -- Exact public visual evidence may appear before discussion.
    if phase=='Night' or phase=='Day' or phase=='Discussion' or phase=='Voting' then
     for _,p in ipairs(playerList) do
      local uid,ch=p.UserId,p.Character
      if eligible(p,ch) then
       local mark=notes.marked[uid]
       if mark and mark.character~=ch then notes.marked[uid]=nil;mark=nil end
       if not mark or not mark.checkedAt or now-mark.checkedAt>=.45 then
        mark=mark or {character=ch}
        mark.checkedAt=now
        if visibleSilenceMarker(ch) then mark.confirmed=true;mark.source='visible' end
        notes.marked[uid]=mark
       end
      else notes.marked[uid]=nil end
     end
    end
    if phase=='Discussion' then
     local observed={}
     local channels=game:GetService('TextChatService'):FindFirstChild('TextChannels')
     local general=channels and channels:FindFirstChild('RBXGeneral')
     if general and general:IsA('TextChannel') then
      for _,source in ipairs(general:GetChildren()) do
       if source:IsA('TextSource') then
        local p=Players:GetPlayerByUserId(source.UserId)
        if p and eligible(p,p.Character) then
         local ok,canSend=pcall(function() return source.CanSend end)
         if ok and type(canSend)=='boolean' then
          observed[p.UserId]=canSend or observed[p.UserId]==true
         end
        end
       end
      end
     end
     for _,p in ipairs(playerList) do
      local uid,c=p.UserId,p.Character
      if eligible(p,c) then
       local current=observed[uid]
       local state=current==true and 'open' or current==false and 'blocked' or 'missing'
       local history=notes.history[uid]
       if not history or history.character~=c then history={character=c,wasOpen=false};notes.history[uid]=history end
       if state=='open' then open+=1;history.wasOpen=true
       elseif state=='blocked' then blocked+=1 else missing+=1 end
       local sample=notes.samples[uid]
       if not sample or sample.character~=c or sample.state~=state then
        sample={character=c,state=state,since=now};notes.samples[uid]=sample
       end
       if not sample.visualAt or now-sample.visualAt>=0.6 then
        sample.visualAt=now
        sample.visibleSilence=visibleSilenceMarker(c)
       end
       if sample.visibleSilence then
        visibleCount+=1
        visibleCandidates[#visibleCandidates+1]=p
       end
       local msg=notes.lastPublic[uid]
       local spoke=msg and msg.character==c and notes.meetingAt and msg.time>=notes.meetingAt
       if not spoke then
        local explicit=p:GetAttribute('WitchSilenced')==true or c:GetAttribute('WitchSilenced')==true or p:GetAttribute('Silenced')==true or c:GetAttribute('Silenced')==true
        if explicit then
         explicitCandidates[#explicitCandidates+1]=p
        elseif state=='blocked' and history.wasOpen and notes.meetingAt and now-notes.meetingAt>=2 and now-sample.since>=2 then
         transitionCandidates[#transitionCandidates+1]=p
        end
       end
      else notes.samples[uid]=nil;notes.history[uid]=nil end
     end
     table.clear(notes.flags)
     if notes.selfSilenced then status='Your own silence confirmed; no other label'
     elseif #visibleCandidates==1 then selected=visibleCandidates[1];kind='explicit';status='Visible native silence label'
     elseif #visibleCandidates>1 then status='Multiple visible markers; no label'
     elseif #explicitCandidates==1 then selected=explicitCandidates[1];kind='explicit';status='One explicit silence flag'
     elseif #explicitCandidates>1 then status='Conflicting flags; no label'
     elseif open>=2 and #transitionCandidates==1 then selected=transitionCandidates[1];kind='possible';status='One possible permission transition'
     elseif #transitionCandidates>1 then status='Multiple candidates; no label'
     else status=string.format('Visible %d | open %d | blocked %d | unknown %d',visibleCount,open,blocked,missing) end
     if selected and selected~=player then
      experimental[selected.UserId]=kind
      notes.flags[selected.UserId]={character=selected.Character,kind=kind}
     end
    elseif phase=='Voting' then
     if not notes.selfSilenced then
      local count=0
      for _,p in ipairs(playerList) do
       local flag=notes.flags[p.UserId]
       local c=p.Character
       local msg=notes.lastPublic[p.UserId]
       local spoke=msg and msg.character==c and notes.meetingAt and msg.time>=notes.meetingAt
       if flag and c==flag.character and eligible(p,c) and not spoke then
        count+=1;selected=p;kind=flag.kind
       end
      end
      if count==1 and selected~=player then experimental[selected.UserId]=kind;status='Voting | one retained candidate'
      else status='Voting | no unique evidence' end
     else status='Voting | your own silence confirmed' end
    end
    local retained,announcements=0,0
    for _,p in ipairs(playerList) do
     local mark=notes.marked[p.UserId]
     if p~=player and mark and mark.confirmed and mark.character==p.Character and eligible(p,p.Character) then
      experimental[p.UserId]='explicit'
      retained+=1
      if mark.source=='announcement' then announcements+=1 end
     end
    end
    if retained>0 then status=string.format('Public status %d | announcements %d',retained,announcements) end
    if notes.diagnostic and notes.diagnostic.Text~=status then notes.diagnostic.Text=status end
   elseif notes.diagnostic and notes.diagnostic.Text~='Experiment off' then notes.diagnostic.Text='Experiment off' end
   -- gameController.onTalliedVotes reads gameService.talliedVotes.votes (target UID -> count).
   -- Use only the public tally or visible native vote counters.
   local meetingVotes=nil
   local showMeetingVotes=opts.votes and (phase=='Discussion' or phase=='Voting')
   if showMeetingVotes then
    if voteState.received and type(voteState.public)=='table' then meetingVotes=voteState.public
    else
     local ok,tally=pcall(function() return svc.talliedVotes:get() end)
     if ok and type(tally)=='table' and type(tally.votes)=='table' then meetingVotes=tally.votes end
    end
   end
   voteState:tick(showMeetingVotes,meetingVotes,playerList,phase)
   local channelOK=pcall(refreshChannelEvidence)
   if not channelOK then table.clear(channelEvidence) end
   if not redacted then
    if next(revealedRoles) then
     for _,other in ipairs(playerList) do
      local name=other:GetAttribute('DisguiseName')
      if type(name)=='string' then disguiseCounts[name]=(disguiseCounts[name] or 0)+1 end
     end
    end
   end
   local sampleTime=os.clock()
   if phase=='Night' then
    sampleDoorPositions(playerList,sampleTime)
    -- Establish weapon-based faction membership before evaluating nearby healers.
    for _,p in ipairs(playerList) do local _,c=livingRoot(p);if p~=player and c and visibleGun(c) and roleCandidate(p,'mafia',disguiseCounts,myRole) then recordWeapon(p,c,'equipped') end end
   else table.clear(doorPositions) end
   sampleRecoveries(playerList,sampleTime,phase,disguiseCounts,myRole)
   appearance.stab:sample(playerList,sampleTime,phase,disguiseCounts,myRole)
   notices:veilPhase(playerList,phase,disguiseCounts,myRole)
    notices:sampleHauntFacing(playerList,phase,disguiseCounts,myRole)
   notices:sampleMirage(playerList,phase,disguiseCounts,myRole)
   notices:deduce(playerList,disguiseCounts,myRole)
    notices:checkLastMafia(playerList,disguiseCounts,myRole,sampleTime)
   for _,plr in ipairs(playerList) do
    if plr~=player then
     local targetOk,targetErr=pcall(function()
     local char=plr.Character;local hum=char and char:FindFirstChildOfClass('Humanoid');local rootPart=char and (char:FindFirstChild('HumanoidRootPart') or char.PrimaryPart)
     local recovery=recoveryStates[plr]
     local recovered=recovery and recovery.character==char and not recovery.downed and recovery.untilTime>sampleTime
     if char and rootPart and rootPart:IsA('BasePart') and hum and hum.Health>0 and not char:GetAttribute('Dead') and not plr:GetAttribute('Dead') and char:IsDescendantOf(workspace) then
      local gunOut=phase=='Night' and visibleGun(char) and roleCandidate(plr,'mafia',disguiseCounts,myRole)
      if gunOut then
       recordWeapon(plr,char,'equipped')
        local target=notices:aimTarget(plr,playerList,150)
        local arm=char:FindFirstChild('RightUpperArm');local hand=char:FindFirstChild('RightHand');local joint=arm and arm:FindFirstChild('RightShoulder')
        local tr=target and livingRoot(target) or nil
        local aimed=false
        if tr and hand and hand:IsA('BasePart') and joint and joint:IsA('Motor6D') and joint.Part0 then
         local origin=(joint.Part0.CFrame*joint.C0).Position
         local av=hand.Position-origin;local tv=tr.Position-origin
         aimed=av.Magnitude>.25 and tv.Magnitude>1 and av.Unit.Y>-.65 and av.Unit:Dot(tv.Unit)>=.92
        end
        local w=weaponEvidence[plr]
        if w and w.character==char and w.kind=='equipped' then
         if aimed then
          if w.aimTarget==target and sampleTime-(w.aimAt or 0)<=1.3 then recordWeapon(plr,char,'aimed') else w.aimTarget=target;w.aimAt=sampleTime end
         else w.aimTarget=nil;w.aimAt=nil end
        end
       if notices.enabled and notices.guns[plr]~=char then
        notices.guns[plr]=char
        notices.serialGun=(notices.serialGun or 0)+1
        notices:push('equip:'..plr.UserId..':'..notices.serialGun,'WEAPON DRAWN',notices:name(plr)..' pulled out a gun'..(target and (' towards '..notices:name(target)..' (estimated aim)') or ''),factionColors.mafia)
       end
      else notices.guns[plr]=nil;local w=weaponEvidence[plr];if w and w.kind=='equipped' then w.aimTarget=nil;w.aimAt=nil end end
      local role,color,known=roleFor(plr,disguiseCounts,myRole);local parts={};local effectiveRole=known
      local priorHint=inferred[plr]
      if priorHint and (priorHint.character~=char or (factions[priorHint.id]=='veil' and not notices:isVeilMember(plr,disguiseCounts,myRole)) or (not priorHint.direct and not roleCandidate(plr,priorHint.id,disguiseCounts,myRole))) then inferred[plr]=nil end
      if notices.enabled then notices:veilMember(plr,role,known,color);notices:mafiaMember(plr,role,known,color);notices:roleToast(plr,known,color,disguiseCounts,myRole) end
      local weapon=weaponEvidence[plr]
      -- Weapon observations must match the current character and round.
      local hint=opts.players and (not redacted or known=='veil' or role=='VEIL') and inferred[plr]
       if hint and factions[hint.id]=='veil' and notices:trustVeilTeam(myRole) then hint=nil end
       if hint and factions[hint.id]=='mafia' and notices:trustMafiaTeam(myRole) then hint=nil end
      if hint and (hint.character~=char or (known and known~=hint.id and not (known=='veil' and factions[hint.id]=='veil'))) then inferred[plr]=nil;hint=nil end
      local deduction=notices.deduced[plr]
      local deductionSide=notices.deducedSides and notices.deducedSides[plr]
      if not notices:trustMafiaTeam(myRole) and (deduction=='mafia' or deduction=='bodyguard') and deductionSide=='mafia' and color==factionColors.mafia and (not known or (known=='mafia' and not notices:exactMafiaRole(plr,disguiseCounts,myRole))) then
       effectiveRole=deduction
       table.insert(parts,deduction=='bodyguard' and 'MAFIA | LIKELY BODYGUARD' or 'LIKELY MAFIA');color=factionColors.mafia
      elseif not notices:trustMafiaTeam(myRole) and deduction=='witch' and deductionSide=='mafia' and not known and color==factionColors.mafia then
       effectiveRole=deduction
       table.insert(parts,'MAFIA | LIKELY WITCH');color=factionColors.mafia
      elseif not notices:trustVeilTeam(myRole) and deduction and deductionSide=='veil' and notices:isVeilMember(plr,disguiseCounts,myRole) and (not known or known=='veil') and (not hint or (hint.id~=deduction and not hint.direct and hint.count<2 and not (hint.id=='mirage' and (hint.hauntCount or 0)>=1) and not (hint.id=='saboteur' and (hint.lockCount or 0)>=1))) then
       effectiveRole=deduction
       table.insert(parts,'VEIL | LIKELY '..string.upper(deduction));color=factionColors.veil
      elseif weapon and weapon.character==char and not known and not (hint and hint.direct) and not hint then
       color=factionColors.mafia
      elseif hint and (factions[hint.id]~='veil' or notices:isVeilMember(plr,disguiseCounts,myRole)) and (not known or known=='veil') and (not empEvidence[plr] or factions[hint.id]=='mafia') and (not channelEvidence[plr.UserId] or channelEvidence[plr.UserId]==factions[hint.id]) then
       local supported=(hint.id=='mirage' and (hint.hauntCount or 0)>=1) or (hint.id=='doctor' and (hint.corroborated==true or (hint.doctorUnique or 0)>=1)) or (hint.id=='saboteur' and (hint.lockCount or 0)>=1 and (known=='veil' or channelEvidence[plr.UserId]=='veil')) or (hint.id=='witch' and (channelEvidence[plr.UserId]=='mafia' or empEvidence[plr]))
       local strong=(hint.id=='mirage' and (hint.hauntCount or 0)>=3) or (hint.id=='saboteur' and (hint.lockCount or 0)>=3) or (hint.id=='doctor' and ((hint.doctorAudioCount or 0)>=2 or (hint.doctorAimed or 0)>=3 or (hint.doctorUnique or 0)>=2))
       local prefix=hint.direct and '' or strong and 'HIGHLY LIKELY ' or ((hint.count>=2 or supported) and 'LIKELY ' or 'POSSIBLE ')
       table.insert(parts,(factions[hint.id]=='veil' and 'VEIL | ' or hint.id=='witch' and 'MAFIA | ' or '')..prefix..string.upper(hint.id))
       color=hint.id=='doctor' and doctorColor or hint.id=='vigilante' and vigilanteColor or factionColors[factions[hint.id]];effectiveRole=hint.id
      elseif role and (opts.players or (hint and known==hint.id)) then
       if role~='MAFIA FACTION' then table.insert(parts,role) end
      elseif not notices:trustMafiaTeam(myRole) and not known and not channelEvidence[plr.UserId] and not empEvidence[plr] and appearance.stab.roles[plr] and appearance.stab.roles[plr].character==char then
       color=factionColors.mafia;effectiveRole='mafia'
      end
      local testStab=not notices:trustMafiaTeam(myRole) and appearance.stab.experimental and appearance.stab.testRoles[plr]
      if testStab then
       if testStab.character~=char or not roleCandidate(plr,'mafia',disguiseCounts,myRole) then appearance.stab.testRoles[plr]=nil;testStab=nil
       else
        -- Keep the action in the notification; show only the round-scoped role label.
        -- A native confirmed Mafia role takes precedence over experimental attribution.
        if not known then
         table.clear(parts);table.insert(parts,'MAFIA (EXP)')
        elseif #parts==0 then
         table.insert(parts,'MAFIA')
        end
        color=factionColors.mafia;effectiveRole=known or 'mafia'
       end
      end
      local last=notices.lastMafia
      if last and last.player==plr and last.character==char and color==factionColors.mafia then
       if last.grade=='confirmed' then table.clear(parts);table.insert(parts,'CONFIRMED MAFIA');effectiveRole='mafia'
       elseif last.grade=='faction' then table.clear(parts);table.insert(parts,'MAFIA FACTION');effectiveRole=nil end
       table.insert(parts,'LAST KNOWN MEMBER')
      end
      if opts.players then
       local display=plr:GetAttribute('DisguiseName')
       if type(display)~='string' or display=='' then display=char:GetAttribute('DisguiseName') end
       if type(display)~='string' or display=='' then display=hum.DisplayName end
       if type(display)=='string' and display~='' then table.insert(parts,1,display) end
      end
      local distance=(rootPart.Position-camera.CFrame.Position).Magnitude
      if opts.players and (plr:GetAttribute('Detained')==true or char:GetAttribute('Detained')==true) then table.insert(parts,'DETAINED') end
      -- All silence labels go through the single-candidate experiment.
      local silence=experimental[plr.UserId]
      local voteLabel=showMeetingVotes and voteState:label(plr) or nil
      local clue=opts.players and clues[plr]
      if clue then table.insert(parts,clue.text) end
      if recovered then table.insert(parts,'Recovered from downed') end
      if opts.players and #parts==0 then table.insert(parts,'•') end
      local native=char:FindFirstChild('managedHighlight')
      local hasNative=native and native:IsA('Highlight') and native.Enabled
      local anchor=char:FindFirstChild('Head') or rootPart
      if not anchor:IsA('BasePart') then anchor=rootPart end
      local factionPriority=color==factionColors.mafia or color==factionColors.veil
      local colorKey=effectiveRole or (color==factionColors.mafia and 'mafia' or color==factionColors.veil and 'veil' or color==factionColors.town and 'town' or nil)
      if effectiveRole=='bodyguard' and (color==factionColors.mafia or color==factionColors.veil) then colorKey=color==factionColors.mafia and 'mafia' or 'veil' end
      local shade=opts.players and (factionPriority or not lightweight)
      if shade then highlightCount=highlightCount+1 end
      table.insert(candidates,{target=plr,model=char,anchor=anchor,color=color or playerColor,text=table.concat(parts,'\n'),shade=shade,distance=distance,knownRole=known~=nil,teamPriority=factionPriority,silence=silence,roleColorKey=colorKey,voteLabel=voteLabel})
     end
     end)
     if not targetOk and os.clock()-lastErrorAt>=3 then lastErrorAt=os.clock();warn('[Kitty Mafia ESP player] '..tostring(targetErr)) end
    end
   end
  end
  if opts.medkits then
   for o in pairs(medkits) do
    if o:IsDescendantOf(workspace) then
     local a=anchorFor(o)
     if a then
      local distance=(a.Position-camera.CFrame.Position).Magnitude
      local text='Medkit'
      if not lightweight then highlightCount=highlightCount+1 end
      table.insert(candidates,{target=o,model=o,anchor=a,color=medColor,text=text,shade=not lightweight,distance=distance})
     end
    end
   end
  end
  -- Discard stale work if an asynchronous service read outlived the overlay.
  if not alive or currentEpoch~=epoch or not overlay or not any() then return end
  -- Labels have no range or count cap; sort highlights only if over budget.
  if highlightCount>maxHighlights then
   for _,v in ipairs(candidates) do
    local previous=marks[v.target]
    v.score=v.distance-(v.knownRole and 100 or 0)-(previous and previous.highlight and 60 or 0)
   end
   table.sort(candidates,function(a,b) if (a.teamPriority==true)~=(b.teamPriority==true) then return a.teamPriority==true end;return a.score<b.score end)
  end
  local n=0
  for _,v in ipairs(candidates) do
   if not alive or currentEpoch~=epoch or not overlay then return end
   local shade=v.shade and n<maxHighlights
   if shade then n+=1 end
   if shade or v.text~='' then
    local ok,err=pcall(mark,v.target,v.model,v.anchor,v.color,v.text,shade,v.knownRole,v.silence,v.roleColorKey,v.voteLabel)
    if ok then wanted[v.target]=true elseif os.clock()-lastErrorAt>=3 then lastErrorAt=os.clock();warn('[Kitty Mafia ESP mark] '..tostring(err)) end
   end
  end
  if not alive or currentEpoch~=epoch or not overlay then return end
  for target in pairs(marks) do if not wanted[target] then clearMark(target) end end
 end
 local function sync()
  if not alive or lifecycle.closed then return end
  if not opts.votes or not opts.players then voteState:reset() end
  if not opts.players and notices.enabled then notices.enabled=false;notices:clear(false);if notices.refreshSetting then notices.refreshSetting() end end
  if not any() then stop();statusText.Text='All overlays off';return end
  if not opts.players then
   stopClues();stopDoors();stopRoleHooks();table.clear(recoveryStates);hl=nil;roleCtrl=nil;ownRoleCache=nil;roleServiceCache=nil
  end
  -- Remove switched-off categories immediately without affecting the other ESP.
  for target in pairs(marks) do
   if (target:IsA('Player') and not opts.players) or (not target:IsA('Player') and not opts.medkits) then clearMark(target) end
  end
  lastResolve=-math.huge;lastClueResolve=-math.huge
  if tickConnection then return end
  overlay=new('Folder',{Name='KittyMafiaOverlay'},pg)
  worldOverlay=new('Folder',{Name='KittyMafiaLocalHighlights'},workspace)
  for _,o in ipairs(CS:GetTagged('MedkitPickup')) do medkits[o]=true end
  table.insert(hooks,CS:GetInstanceAddedSignal('MedkitPickup'):Connect(function(o) medkits[o]=true end))
  table.insert(hooks,CS:GetInstanceRemovedSignal('MedkitPickup'):Connect(function(o) medkits[o]=nil;clearMark(o) end))
  table.insert(hooks,Players.PlayerRemoving:Connect(function(plr) notices:rememberMafiaDeparture(plr);if lastRoundStarted==true or notices.rosterUsers then notices.rosterChanged=true end;appearance.stab.samples[plr]=nil;appearance.stab.pending[plr]=nil;appearance.stab.roles[plr]=nil;appearance.stab.testRoles[plr]=nil;clearMark(plr);clues[plr]=nil;notices.guns[plr]=nil;notices.terror[plr]=nil;notices.haunts[plr]=nil;notices.hauntFacing[plr]=nil;if notices.lastHauntActor==plr then notices.lastHauntActor=nil;notices.lastHauntText=nil end;notices.deduced[plr]=nil;recoveryStates[plr]=nil;doorPositions[plr]=nil;inferred[plr]=nil;weaponEvidence[plr]=nil;empEvidence[plr]=nil;channelEvidence[plr.UserId]=nil;teamRoles[plr.UserId]=nil;ownTeamRoles[plr.UserId]=nil;nativeRoleState[plr.UserId]=nil end))
  table.insert(hooks,workspace.ChildRemoved:Connect(function(o) if o.Name=='Map' then stopDoors();table.clear(recoveryStates);clearMarks();local ok,started=pcall(function() return svc.gameStarted:get() end);if not ok or started~=true then clearRoleData() end end end))
  lastResolve=-math.huge
  local elapsed=.5;local busy=false
  local tickEpoch=epoch
  tickConnection=Run.Heartbeat:Connect(function(dt)
   if not alive or tickEpoch~=epoch then return end
   elapsed+=dt;if elapsed<(lightweight and .65 or .4) or busy then return end;elapsed=0;busy=true
   local ok,err=pcall(update);busy=false
   if not ok and alive and tickEpoch==epoch then
    local message=tostring(err);statusText.Text='ESP retrying; see Output'
    if lastError~=message or os.clock()-lastErrorAt>=3 then lastError=message;lastErrorAt=os.clock();warn('[Kitty Mafia ESP] '..message) end
   else lastError=nil end
  end)
 end
 local c=card('ESP','Player & item overlay','',143)
 statusText=label(c,'All overlays off',UDim2.fromOffset(12,110),UDim2.new(1,-24,0,24),'muted',12)
 for i,d in ipairs({{'players','Player ESP'},{'medkits','Medkit ESP'}}) do
  local key,name=d[1],d[2];local b
  b=button(c,name..(opts[key] and ': ON' or ': OFF'),UDim2.fromOffset(12,36+(i-1)*37),UDim2.new(1,-24,0,32),function() opts[key]=not opts[key];b.Text=name..(opts[key] and ': ON' or ': OFF');sync() end)
  buttons[key]={b,name}
 end
 do
  local notes=silenceNotes
  local c=card('ESP','Witch Silence (Experimental)','IN TESTING — round-wide visible status + public announcements.',112)
  local b
  local function apply(value)
   notes.experimental=value==true;table.clear(notes.marked);table.clear(notes.history);table.clear(notes.samples);table.clear(notes.lastPublic);table.clear(notes.flags);table.clear(notes.speakers);notes.meetingMessages=0;notes.scanPhase=nil;notes.meetingAt=nil
   b.Text='Witch Silence: '..(notes.experimental and 'ON' or 'OFF')
   notes.diagnostic.Text=notes.experimental and 'Waiting for discussion...' or 'Experiment off'
   if notes.experimental and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
  end
  b=button(c,'Witch Silence: OFF',UDim2.fromOffset(12,55),UDim2.new(1,-24,0,30),function() apply(not notes.experimental) end)
  notes.diagnostic=label(c,'Experiment off',UDim2.fromOffset(12,87),UDim2.new(1,-24,0,19),'muted',11)
  -- Only public messages received normally by this client can contradict a guess.
  local ok,conn=pcall(function()
   return game:GetService('TextChatService').MessageReceived:Connect(function(msg)
    if alive and not notes.closed and not msg.TextSource then notices:witchDeparture(msg.Text) end
    if not alive or notes.closed or not notes.experimental or not msg.TextChannel or msg.TextChannel.Name~='RBXGeneral' then return end
    if not msg.TextSource then
     -- Explicit public system announcements only; no private messages or player claims.
     local raw=type(msg.Text)=='string' and msg.Text:gsub('<[^>]->',''):gsub('’',"'"):lower():gsub('%s+',' '):match('^%s*(.-)%s*
    local uid=msg.TextSource.UserId;local p=Players:GetPlayerByUserId(uid)
    if p and p.Character then notes.lastPublic[uid]={character=p.Character,time=os.clock()};if notes.scanPhase=='Discussion' then notes.speakers[uid]=true;notes.meetingMessages+=1 end;notes.flags[uid]=nil;notes.marked[uid]=nil end
   end)
  end)
  if ok and conn then table.insert(notes.connections,conn) end
  configHooks.experimentalSilence={get=function() return notes.experimental end,apply=function(value) if type(value)=='boolean' then apply(value) end end}
 end
 do
  local stab=appearance.stab
  local c=card('ESP','Stab Confirmation (Experimental)','TESTING ONLY — speculative results can be incorrect.',112)
  local b
  local function apply(value)
   stab.experimental=value==true;table.clear(stab.testRoles)
   b.Text='Stab Confirmation: '..(stab.experimental and 'ON' or 'OFF')
   if stab.experimental and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
  end
  b=button(c,'Stab Confirmation: OFF',UDim2.fromOffset(12,57),UDim2.new(1,-24,0,32),function() apply(not stab.experimental) end)
  label(c,'Mafia (EXP) label; stab details in notifications.',UDim2.fromOffset(12,91),UDim2.new(1,-24,0,17),'muted',10)
  configHooks.experimentalStab={get=function() return stab.experimental end,apply=function(value) if type(value)=='boolean' then apply(value) end end}
 end
 local notificationCard=card('ESP','Ingame Notifications','',112)
 do
  local toggle,readout,fill,thumb
  local function render()
   toggle.Text='Notifications: '..(notices.enabled and 'ON' or 'OFF')
   readout.Text=string.format('%ds',notices.duration)
   local ratio=(notices.duration-2)/13;fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function apply(v,duration)
   if type(duration)=='number' and duration==duration then notices.duration=math.floor(math.clamp(duration,2,15)+.5) end
   if type(v)=='boolean' then
    notices.enabled=v
    if not v then notices:clear(false) end
    if v and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
   end
   render()
  end
  toggle=button(notificationCard,'Notifications: OFF',UDim2.fromOffset(12,36),UDim2.new(.5,-18,0,32),function() apply(not notices.enabled) end)
  label(notificationCard,'Duration',UDim2.new(.5,5,0,37),UDim2.new(.5,-65,0,20),'muted',12,true)
  readout=label(notificationCard,'',UDim2.new(1,-60,0,37),UDim2.fromOffset(48,20),'ink',12,true);readout.TextXAlignment=Enum.TextXAlignment.Right
  local track=frame(notificationCard,UDim2.new(.5,8,0,76),UDim2.new(.5,-25,0,8),'raised',4)
  fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(16,16),'accent',8);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.new(.5,0,0,64),Size=UDim2.new(.5,-8,0,32),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},notificationCard)
  local function change(x) if track.AbsoluteSize.X>0 then apply(nil,2+13*math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)) end end
  bind(hit.InputBegan,function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then appearance.drag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X) end end)
  configHooks.notifications={get=function() return {enabled=notices.enabled,duration=notices.duration} end,apply=function(data) if type(data)=='table' then apply(data.enabled,data.duration) end end}
  notices.refreshSetting=render;render()
 end
 do
  local notes=silenceNotes
  local function clear()
   notes.selfSilenced=false;notes.serial+=1;table.clear(notes.marked);table.clear(notes.samples);table.clear(notes.flags);table.clear(notes.speakers);notes.meetingMessages=0;notes.scanPhase=nil;notes.meetingAt=nil
  end
  -- Observe the same local system-message feed used by chatController.
  -- Personal notification only; no hidden relay or actor inference.
  task.spawn(function()
   local chatBound,roundBound=false,false
   while alive and not notes.closed and not (chatBound and roundBound) do
    if not chatBound then
     local ok,conn=pcall(function()
      return existingService('chatService').onSystemMessage:connect(function(message,body,source)
       if notes.closed or not alive then return end
       if notes.experimental and notes.scanPhase=='Discussion' and type(body)=='string' and body~='' and typeof(source)=='Instance' then
        local p=source:IsA('Player') and source or source:IsA('Model') and Players:GetPlayerFromCharacter(source) or nil
        if p and p.Character then notes.lastPublic[p.UserId]={character=p.Character,time=os.clock()};notes.speakers[p.UserId]=true;notes.meetingMessages+=1;notes.flags[p.UserId]=nil end
       end
       if body or type(message)~='string' then return end
       notices:witchDeparture(message)
       local plain=message:gsub('<[^>]->',''):gsub('’',"'"):lower()
       if not plain:find("the witch's hex has sealed your lips",1,true) then return end
       if not notes.selfSilenced then
        notes.selfSilenced=true;notes.serial+=1
        notices:push('self-silence:'..notes.serial,'WITCH SILENCE','You have been silenced until the next discussion.',rgb('C084FC'))
       end
      end)
     end)
     if ok and conn then if notes.closed or not alive then disconnect(conn);return end;table.insert(notes.connections,conn);chatBound=true end
    end
    if not roundBound then
     local pending={}
     local ok=pcall(function()
      local gs=existingService('gameService')
      notes.phase=gs.gamePhase:get();notes.started=gs.gameStarted:get()
      local phaseConn=gs.gamePhase:observe(function(phase)
       if notes.closed or not alive then return end
       local previous=notes.phase;notes.phase=phase
       if phase=='Night' and previous~=nil and previous~='Night' then clear() end
      end)
      assert(phaseConn,'No phase subscription');table.insert(pending,phaseConn)
      local roundConn=gs.gameStarted:observe(function(started)
       if notes.closed or not alive then return end
       local previous=notes.started;notes.started=started
       if previous==true and started~=true then clear();table.clear(notes.history);table.clear(notes.lastPublic) end
      end)
      assert(roundConn,'No round subscription');table.insert(pending,roundConn)
     end)
     if ok and alive and not notes.closed then
      for _,conn in ipairs(pending) do table.insert(notes.connections,conn) end
      roundBound=true;notes.phaseReady=true
     else for _,conn in ipairs(pending) do disconnect(conn) end end
    end
    if not (chatBound and roundBound) then task.wait(2) end
   end
  end)
  onUnload(function()
   notes.closed=true;table.clear(notes.marked);table.clear(notes.history);table.clear(notes.samples);table.clear(notes.lastPublic);table.clear(notes.flags);table.clear(notes.speakers)
   for _,conn in ipairs(notes.connections) do disconnect(conn) end
   table.clear(notes.connections)
  end)
 end

 local votesCard=card('ESP','Voting ESP (Experimental)','IN TESTING — native totals and marked pose estimates.',96)
 do
  local b
  b=button(votesCard,'Show Votes: OFF',UDim2.fromOffset(12,55),UDim2.new(1,-24,0,32),function()
   opts.votes=not opts.votes;b.Text='Show Votes'..(opts.votes and ': ON' or ': OFF')
   if opts.votes and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON' end
   sync()
  end)
  buttons.votes={b,'Show Votes'}
 end
 -- Independent label sizes; use existing UI input events, not a render loop.
 function appearance.addSlider(id,titleText,minValue,maxValue)
  minValue=minValue or 50;maxValue=maxValue or 150;appearance.ranges[id]={minValue,maxValue}
  local c=card('ESP',titleText,'',83)
  local readout=label(c,'',UDim2.new(1,-84,0,10),UDim2.fromOffset(68,22),'ink',12,true)
  readout.TextXAlignment=Enum.TextXAlignment.Right
  local track=frame(c,UDim2.fromOffset(16,50),UDim2.new(1,-32,0,8),'raised',4)
  local fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  local thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(16,16),'accent',8);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.fromOffset(8,38),Size=UDim2.new(1,-16,0,32),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},c)
  local function render()
   local ratio=(appearance[id]-minValue)/(maxValue-minValue)
   readout.Text=tostring(appearance[id])..'%';fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function change(x)
   if track.AbsoluteSize.X<=0 then return end
   local value=math.floor((minValue+math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)*(maxValue-minValue))/5+.5)*5
   if value==appearance[id] then return end
   appearance[id]=value;render();appearance.refresh()
  end
  appearance.sliders[id]=render;render()
  bind(hit.InputBegan,function(input)
   if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
    appearance.drag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X)
   end
  end)
 end
 appearance.addSlider('playerSize','Player ESP size')
 appearance.addSlider('medkitSize','Medkit ESP size')
 do
  local c=card('ESP','Nameplate boxes','',76)
  local b
  b=button(c,'Show boxes: ON',UDim2.fromOffset(12,36),UDim2.new(1,-24,0,32),function()
   opts.boxes=not opts.boxes;b.Text='Show boxes'..(opts.boxes and ': ON' or ': OFF');appearance.refresh()
  end)
  buttons.boxes={b,'Show boxes'}
 end
 function appearance.endDrag()
  if appearance.drag then appearance.drag=nil;scroll.ScrollingEnabled=true end
 end
 bind(UIS.InputChanged,function(input)
  local drag=appearance.drag
  if drag and (input==drag.input or (drag.input.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then drag.change(input.Position.X) end
 end)
 bind(UIS.InputEnded,function(input)
  local drag=appearance.drag
  if drag and (input==drag.input or input.UserInputType==Enum.UserInputType.MouseButton1) then appearance.endDrag() end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function() if not gui.Enabled then appearance.endDrag() end end)
 appearance.addSlider('playerFill','Player fill transparency',0,100)
 appearance.addSlider('medkitFill','Medkit fill transparency',0,100)
 -- ESP theme gallery: separate from main menu styling.
 do
  local c=card('ESP','ESP Themes','10 built-in presets - live preview - cosmetic only',370)
  local preview=new('Frame',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,0,94),BackgroundColor3=rgb('12131B'),BorderSizePixel=0},c);round(preview,9)
  local previewBorder=new('UIStroke',{Thickness=1,Color=rgb('AAAAAA'),ApplyStrokeMode=Enum.ApplyStrokeMode.Border},preview)
  local previewBanner=new('TextLabel',{Position=UDim2.fromOffset(9,5),Size=UDim2.new(1,-18,0,15),BackgroundTransparency=1,Text='',TextSize=11,TextColor3=rgb('FFFFFF'),Font=Enum.Font.GothamBold},preview)
  local samples={}
  for index,spec in ipairs({{'mafia','MAFIA'},{'veil','VEIL'},{'doctor','DOCTOR'},{'vigilante','VIGILANTE'},{'janitor','JANITOR'}}) do
   local key,name=spec[1],spec[2]
   local tile=new('Frame',{Position=UDim2.new((index-1)/5,9-(index-1)*3.6,0,26),Size=UDim2.new(.2,-6,0,57),BackgroundColor3=rgb('15151F'),BorderSizePixel=0},preview);round(tile,6)
   local stroke=new('UIStroke',{Thickness=1.5,Color=rgb('FFFFFF'),ApplyStrokeMode=Enum.ApplyStrokeMode.Border},tile)
   local playerLabel=new('TextLabel',{Position=UDim2.fromOffset(2,4),Size=UDim2.new(1,-4,0,24),Text='Player',TextSize=13,Font=Enum.Font.GothamBold,TextColor3=rgb('FFFFFF'),BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},tile)
   local roleLabel=new('TextLabel',{Position=UDim2.fromOffset(2,29),Size=UDim2.new(1,-4,0,20),Text=name,TextSize=10,Font=Enum.Font.GothamBold,TextColor3=rgb('FFFFFF'),BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},tile)
   samples[key]={tile=tile,stroke=stroke,playerLabel=playerLabel,roleLabel=roleLabel}
  end
  local chosen=label(c,'',UDim2.fromOffset(12,158),UDim2.new(1,-24,0,20),'ink',12,true)
  local themeButtons={}
  local function render()
   local t=appearance.getTheme()
   chosen.Text='Active: '..appearance.theme..'  /  custom HEX overrides take priority'
   preview.BackgroundColor3=rgb(t.deep);previewBorder.Color=rgb(t.colors.veil);previewBorder.Thickness=t.stroke
   previewBanner.Text=t.banner;previewBanner.TextColor3=rgb(t.ink);previewBanner.Font=t.font
   for key,item in pairs(samples) do
    local col=appearance.themeColor(key,rgb(appearance.roleDefaults[key]))
    item.tile.BackgroundColor3=col:Lerp(rgb(t.bg),.86);item.stroke.Color=col;item.stroke.Thickness=t.stroke;item.stroke.Transparency=t.alpha
    item.tile:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,t.radius)
    item.playerLabel.Font=t.font;item.playerLabel.TextColor3=rgb(t.ink);item.roleLabel.TextColor3=col
   end
   for name,b in pairs(themeButtons) do b.Text=(name==appearance.theme and '• ' or '')..name end
  end
  local function apply(name)
   if type(name)~='string' or not appearance.themes[name] then return end
   appearance.theme=name;render()
   if appearance.refreshRoleEditors then appearance.refreshRoleEditors() end
   appearance.refresh()
  end
  for index,name in ipairs(appearance.themeOrder) do
   local themeName=name;local column=(index-1)%2;local row=math.floor((index-1)/2)
   themeButtons[name]=button(c,name,UDim2.new(column*.5,12-column*8,0,185+row*33),UDim2.new(.5,-16,0,28),function() apply(themeName) end)
  end
  appearance.refreshThemePreview=render
  configHooks.espTheme={get=function() return appearance.theme end,apply=apply}
  render()
 end
 -- Role colors are presentation-only; keep base faction values for detection and priority.
 do
  local c=card('ESP','Role highlight colors','Custom HEX overrides themes; Reset restores active preset.',282)
  local editors={}
  local function refresh(key)
   local e=editors[key];if not e then return end
   local hex=appearance.roleColors[key] or appearance.themeDefault(key)
   e.input.Text='#'..hex;e.swatch.BackgroundColor3=rgb(hex)
  end
  local function apply(key,raw)
   local hex=type(raw)=='string' and raw:match('^%s*#?(%x%x%x%x%x%x)%s*$')
   if not hex then refresh(key);return end
   hex=hex:upper()
   appearance.roleColors[key]=hex;appearance.roleRGB[key]=rgb(hex)
   refresh(key);if appearance.refreshThemePreview then appearance.refreshThemePreview() end
  end
  local function reset(key)
   appearance.roleColors[key]=nil;appearance.roleRGB[key]=nil;refresh(key)
   if appearance.refreshThemePreview then appearance.refreshThemePreview() end
  end
  appearance.refreshRoleEditors=function() for key in pairs(editors) do refresh(key) end end
  for index,spec in ipairs({{'mafia','Mafia'},{'vigilante','Vigilante'},{'veil','Veil'},{'doctor','Doctor'},{'janitor','Janitor'}}) do
   local key,name=spec[1],spec[2];local y=64+(index-1)*35
   label(c,name,UDim2.fromOffset(12,y),UDim2.fromOffset(100,27),'ink',13,true)
   local swatch=new('Frame',{Position=UDim2.fromOffset(112,y+3),Size=UDim2.fromOffset(23,23),BorderSizePixel=0},c);round(swatch,5);outline(swatch)
   local input=new('TextBox',{Position=UDim2.fromOffset(142,y),Size=UDim2.new(1,-285,0,27),Text='',ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=13,BorderSizePixel=0},c);round(input,6);paint(input,'TextColor3','ink');paint(input,'BackgroundColor3','raised')
   editors[key]={input=input,swatch=swatch}
   button(c,'Apply',UDim2.new(1,-136,0,y),UDim2.fromOffset(58,27),function() apply(key,input.Text) end)
   button(c,'Reset',UDim2.new(1,-71,0,y),UDim2.fromOffset(59,27),function() reset(key) end)
   bind(input.FocusLost,function(enter) if enter then apply(key,input.Text) end end)
   refresh(key)
  end
  button(c,'Reset all role colors',UDim2.fromOffset(12,242),UDim2.new(1,-24,0,28),function()
   for key in pairs(appearance.roleDefaults) do reset(key) end
  end)
  configHooks.roleColors={get=function() return table.clone(appearance.roleColors) end,apply=function(data)
   if type(data)~='table' then return end
   for key,hex in pairs(appearance.roleDefaults) do
    reset(key)
    if type(data[key])=='string' then apply(key,data[key]) end
   end
  end}
 end
 -- Team channel evidence remains enabled; no separate UI switch.
 configHooks.esp={get=function() return {players=opts.players,medkits=opts.medkits,votes=opts.votes,boxes=opts.boxes,playerSize=appearance.playerSize,medkitSize=appearance.medkitSize,playerFill=appearance.playerFill,medkitFill=appearance.medkitFill} end,apply=function(data)
  if type(data)~='table' then return end
  for key,entry in pairs(buttons) do if type(data[key])=='boolean' then opts[key]=data[key];entry[1].Text=entry[2]..(opts[key] and ': ON' or ': OFF') end end
  for id,render in pairs(appearance.sliders) do
   local value=data[id]
   if value==nil and (id=='playerFill' or id=='medkitFill') and type(data.transparency)=='number' then value=data.transparency*100 end
   local bounds=appearance.ranges[id]
   if type(value)=='number' and value==value and value<math.huge and value>-math.huge then appearance[id]=math.floor(math.clamp(value,bounds[1],bounds[2])/5+.5)*5;render() end
  end
  sync();appearance.refresh()
 end}
 onUnload(function()
  opts.players=false;opts.medkits=false;opts.votes=false;notices.enabled=false;appearance.stab.experimental=false;table.clear(appearance.stab.testRoles)
  pcall(stop);pcall(function() notices:clear(true) end)
  if notices.layer then pcall(function() notices.layer:Destroy() end);notices.layer=nil;notices.holder=nil end
 end)
 sync()
end
setupOverlay()

local themeCard=card('Customize','Theme gallery','Select a preset. Black is the default.',235)
local themeButtons={};local refreshPalette
for i,name in ipairs(order) do local chosen=name;local col=(i-1)%3;local row=math.floor((i-1)/3)
 local b=button(themeCard,name,UDim2.new(col/3,12-col*4,0,60+row*33),UDim2.new(1/3,-16,0,28),function() theme=chosen;overrides={};refreshPalette() end);themeButtons[chosen]=b
 local sw=new('Frame',{Position=UDim2.fromOffset(6,9),Size=UDim2.fromOffset(10,10),BackgroundColor3=themes[chosen].accent,BorderSizePixel=0},b);round(sw,5)
end
local studio=card('Customize','Custom colors','Select a menu element and enter any six-digit HEX color.',250)
local roles={{'ink','Main text'},{'muted','Muted text'},{'accent','Accent'},{'shell','Window'},{'nav','Sidebar'},{'surface','Cards'},{'raised','Buttons'},{'selected','Selection'},{'line','Borders'}}
local selectedRole='ink';local roleButtons={}
local preview=new('Frame',{Position=UDim2.fromOffset(12,161),Size=UDim2.fromOffset(32,30),BorderSizePixel=0},studio);round(preview,6);outline(preview)
local input=new('TextBox',{Position=UDim2.fromOffset(52,161),Size=UDim2.new(1,-156,0,30),Text='',PlaceholderText='#RRGGBB',ClearTextOnFocus=false,Font=Enum.Font.Gotham,TextSize=13,BorderSizePixel=0},studio);round(input,7);paint(input,'BackgroundColor3','raised');paint(input,'TextColor3','ink');paint(input,'PlaceholderColor3','muted')
local status=label(studio,'',UDim2.fromOffset(12,195),UDim2.new(1,-24,0,20),'muted',11)
local function refreshEditor() local c=p[selectedRole];preview.BackgroundColor3=c;input.Text=string.format('#%02X%02X%02X',math.floor(c.R*255+.5),math.floor(c.G*255+.5),math.floor(c.B*255+.5));status.Text=overrides[selectedRole] and 'Custom color' or 'Preset color';for k,b in pairs(roleButtons) do b.BackgroundColor3=p[k==selectedRole and 'selected' or 'raised'] end end
for i,d in ipairs(roles) do local key,name=d[1],d[2];local col=(i-1)%3;local row=math.floor((i-1)/3);roleButtons[key]=button(studio,name,UDim2.new(col/3,12-col*4,0,60+row*32),UDim2.new(1/3,-16,0,27),function() selectedRole=key;refreshEditor() end) end
local function apply() local h=input.Text:match('^%s*#?(%x%x%x%x%x%x)%s*$');if not h then status.Text='Enter six HEX digits';return end;overrides[selectedRole]=rgb(h);refreshPalette() end
button(studio,'Apply',UDim2.new(1,-96,0,161),UDim2.fromOffset(84,30),apply);bind(input.FocusLost,function(enter) if enter then apply() end end)
button(studio,'Reset selected',UDim2.fromOffset(12,218),UDim2.new(.5,-17,0,25),function() overrides[selectedRole]=nil;refreshPalette() end)
button(studio,'Reset colors',UDim2.new(.5,5,0,218),UDim2.new(.5,-17,0,25),function() overrides={};refreshPalette() end)
do
 local c=card('Customize','Toggle accent color','Set the glow, border and active switch color.',152)
 local swatch=new('Frame',{Position=UDim2.fromOffset(12,62),Size=UDim2.fromOffset(32,30),BorderSizePixel=0},c);round(swatch,6);outline(swatch)
 local input=new('TextBox',{Position=UDim2.fromOffset(52,62),Size=UDim2.new(1,-206,0,30),Text='#'..switchStyle.hex,ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=14,BorderSizePixel=0},c);round(input,6);paint(input,'TextColor3','ink');paint(input,'BackgroundColor3','raised')
 local function apply(raw)
  local hex=type(raw)=='string' and raw:match('^%s*#?(%x%x%x%x%x%x)%s*$')
  if not hex then input.Text='#'..switchStyle.hex;return false end
  switchStyle.hex=hex:upper();input.Text='#'..switchStyle.hex;swatch.BackgroundColor3=rgb(switchStyle.hex)
  for obj,refresh in pairs(switchStyle.refreshers) do if obj.Parent then refresh() else switchStyle.refreshers[obj]=nil end end
  return true
 end
 button(c,'Apply',UDim2.new(1,-145,0,62),UDim2.fromOffset(62,30),function() apply(input.Text) end)
 button(c,'Reset',UDim2.new(1,-76,0,62),UDim2.fromOffset(64,30),function() apply('A879FF') end)
 for i,hex in ipairs({'A879FF','7254F3','FF78C8','59D7FF','65F5C0','FF596F','EFC86A','E8EDF5'}) do
  local b=new('TextButton',{Position=UDim2.new((i-1)/8,12-(i-1)*24/8,0,106),Size=UDim2.new(1/8,-8,0,28),Text='',BackgroundColor3=rgb(hex),BorderSizePixel=0},c);round(b,6)
  bind(b.Activated,function() apply(hex) end)
 end
 bind(input.FocusLost,function(enter) if enter then apply(input.Text) end end)
 configHooks.switchColor={get=function() return switchStyle.hex end,apply=apply}
 apply(switchStyle.hex)
end
local edge=card('Customize','Borders','Adjust menu outline thickness.',100)
local edgeLabel=label(edge,'1 px',UDim2.fromOffset(55,60),UDim2.fromOffset(80,27),'ink',12,true);edgeLabel.TextXAlignment=Enum.TextXAlignment.Center
local function edgeUpdate() for i=#strokes,1,-1 do local s=strokes[i];if s.Parent then s.Thickness=borderWidth;s.Enabled=borderWidth>0 else table.remove(strokes,i) end end;edgeLabel.Text=string.format('%g px',borderWidth) end
button(edge,'−',UDim2.fromOffset(12,60),UDim2.fromOffset(35,27),function() borderWidth=math.max(0,borderWidth-.5);edgeUpdate() end)
button(edge,'+',UDim2.fromOffset(143,60),UDim2.fromOffset(35,27),function() borderWidth=math.min(4,borderWidth+.5);edgeUpdate() end)
refreshPalette=function() p=table.clone(themes[theme]);for k,v in pairs(overrides) do p[k]=v end;for i=#paints,1,-1 do if not paints[i][1].Parent then table.remove(paints,i) end end;for _,d in ipairs(paints) do d[1][d[2]]=p[d[3]] end;for k,b in pairs(tabs) do b.BackgroundColor3=p[k==selected and 'selected' or 'nav'] end;for k,b in pairs(themeButtons) do b.BackgroundColor3=p[k==theme and 'selected' or 'raised'] end;badge.Text=(next(overrides) and 'CUSTOM' or theme:upper())..' / MAFIA';refreshEditor();if refreshInventoryColors then refreshInventoryColors() end end

-- Configuration profile: local file storage when available, JSON otherwise.
do
 local http=game:GetService('HttpService')
 local path='KittyVisionMafia.config.json'
 local autoload=false;local saved=nil;local autoButton;local busy=false;local sessionNewer=false
 local cfg=card('Config','Configuration','Save preferences and keybinds. Movement actions are never auto-armed.',135)
 local transfer=card('Config','Import / export','Copy or paste a JSON profile if local file storage is unavailable.',140)
 local text=new('TextBox',{Position=UDim2.fromOffset(12,57),Size=UDim2.new(1,-24,0,40),Text='',PlaceholderText='Profile JSON',ClearTextOnFocus=false,TextSize=12,Font=Enum.Font.Code,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},transfer)
 round(text,7);paint(text,'BackgroundColor3','raised');paint(text,'TextColor3','ink');paint(text,'PlaceholderColor3','muted')
 local message=label(cfg,'',UDim2.fromOffset(12,108),UDim2.new(1,-24,0,20),'muted',11)
 local function tell(t) if alive then message.Text=t end end
 local function updateAuto() autoButton.Text='Auto-load: '..(autoload and 'ON' or 'OFF') end
 local function snapshot()
  local colors={};for k,v in pairs(overrides) do colors[k]={v.R,v.G,v.B} end
  local data={version=1,autoload=autoload,appearance={theme=theme,colors=colors,border=borderWidth,zoom=zoom},settings={}}
  for k,hook in pairs(configHooks) do data.settings[k]=hook.get() end
  return data
 end
 local function decode(raw)
  if type(raw)~='string' or #raw>65536 then return nil end
  local ok,data=pcall(http.JSONDecode,http,raw)
  if ok and type(data)=='table' and data.version==1 and type(data.settings)=='table' then return data end
  return nil
 end
 local function readProfile()
  if type(readfile)~='function' then return nil end
  local ok,raw=pcall(readfile,path);return ok and decode(raw) or nil
 end
 local function persist(data)
  local ok,raw=pcall(http.JSONEncode,http,data)
  if not ok then tell('Could not encode configuration.');return false end
  saved=data;text.Text=raw;sessionNewer=true
  if type(writefile)~='function' then tell('Session saved. Copy JSON for future sessions.');return false end
  local written=pcall(writefile,path,raw)
  if not written then tell('File write failed. Copy JSON instead.');return false end
  if type(readfile)=='function' then
   local readOK,check=pcall(readfile,path)
   if not readOK or check~=raw then tell('Save could not be verified. Copy JSON.');return false end
   sessionNewer=false;tell('Configuration saved and verified.')
  else
   tell('File written; read-back unavailable. Copy JSON as backup.')
  end
  return true
 end
 local function applyProfile(data)
  if busy then return end;busy=true
  local errors=0;local a=data.appearance
  if type(a)=='table' then
   if type(a.theme)=='string' and themes[a.theme] then theme=a.theme end
   overrides={}
   if type(a.colors)=='table' then for k,v in pairs(a.colors) do if p[k] and type(v)=='table' and type(v[1])=='number' and type(v[2])=='number' and type(v[3])=='number' and v[1]==v[1] and v[2]==v[2] and v[3]==v[3] then overrides[k]=Color3.new(math.clamp(v[1],0,1),math.clamp(v[2],0,1),math.clamp(v[3],0,1)) end end end
   if type(a.border)=='number' and a.border==a.border then borderWidth=math.clamp(a.border,0,4) end
   if type(a.zoom)=='number' and a.zoom==a.zoom then zoom=math.clamp(a.zoom,.6,1.4) end
   refreshPalette();edgeUpdate();fit()
  end
  autoload=data.autoload==true;updateAuto()
  local done={};local failed={}
  local function loadSetting(k)
   if done[k] then return end;done[k]=true
   local hook=configHooks[k]
   if not alive or not hook or data.settings[k]==nil then return end
   local ok,result=pcall(hook.apply,data.settings[k])
   if not ok or result==false then
    errors+=1;table.insert(failed,k);warn('[Kitty Config] '..k..': '..tostring(result))
   end
  end
  -- Preserve dependency order, then restore any newly registered settings automatically.
  for _,k in ipairs({'movement','esp','identity','disguise','notifications','espTheme','roleColors','visualLighting','emp'}) do loadSetting(k) end
  local extra={}
  for k in pairs(configHooks) do if not done[k] then table.insert(extra,k) end end
  table.sort(extra)
  for _,k in ipairs(extra) do loadSetting(k) end
  busy=false;tell(errors==0 and 'Configuration loaded.' or ('Load failed: '..table.concat(failed,', ')))
 end
 button(cfg,'Save config',UDim2.fromOffset(12,56),UDim2.new(1/3,-12,0,34),function() if not busy then persist(snapshot()) end end)
 button(cfg,'Load config',UDim2.new(1/3,4,0,56),UDim2.new(1/3,-12,0,34),function() local data=(sessionNewer and saved) or readProfile() or saved;if data then applyProfile(data) else tell('No saved configuration.') end end)
 autoButton=button(cfg,'Auto-load: OFF',UDim2.new(2/3,-4,0,56),UDim2.new(1/3,-8,0,34),function()
  if busy then return end;autoload=not autoload;updateAuto();local data=(sessionNewer and saved) or readProfile() or saved or snapshot();data.autoload=autoload;persist(data)
 end)
 button(transfer,'Export JSON',UDim2.fromOffset(12,103),UDim2.new(.5,-18,0,27),function() local ok,raw=pcall(http.JSONEncode,http,snapshot());if ok then text.Text=raw;tell('JSON ready to copy.') end end)
 button(transfer,'Import JSON',UDim2.new(.5,6,0,103),UDim2.new(.5,-18,0,27),function() local data=decode(text.Text);if data then applyProfile(data) else tell('Invalid configuration JSON.') end end)
 saved=readProfile()
 if saved then autoload=saved.autoload==true;updateAuto();if autoload then task.defer(function() if alive then applyProfile(saved) end end) end
 elseif type(writefile)~='function' or type(readfile)~='function' then tell('Local storage unavailable; use JSON import/export.') end
end
-- Local reference snapshot: roles and perksConfig, 2026-12-07.
do
 local encyclopedia=game:GetService('HttpService'):JSONDecode([===[{"Roles":[{"id":"civilian","name":"Civilian","description":"Trust is a death sentence. Unmask the liars and vote out every member of the Mafia to secure a Town victory.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Do not guess out loud without a reason.","Discussion":"Say what you saw and where you saw it.","Night":"You have no power tonight. Stay near other people and watch who walks off alone.","Day":"Look at the body and remember where it was.","Voting":"Vote for the person you have a reason to doubt."}},{"id":"detainer","name":"Detainer","description":"Caged souls tell no lies. Lock a suspect away each night to isolate threats and help the Town purge the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Locking up an innocent helps the Mafia.","Discussion":"Press {detain} on your suspect. They spend tonight in your cell.","Night":"If you locked someone up, they are in your cell. Question them. They cannot act or be killed.","Day":"Watch the room. You pick who to lock up in the discussion.","Voting":"Vote for whoever would not explain themselves."}},{"id":"detective","name":"Detective","description":"Shadows leave scars. Scan the footprints of the players to expose their location and guarantee a Town victory.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"If the Mafia learn what you are, you are next.","Discussion":"Say what you found. Do not say that you are the Detective.","Night":"Press {investigate} for night vision. Hold {scan} on fresh footprints to see who made them.","Day":"Your tools only work at night. Remember whose tracks you followed.","Voting":"Vote for the name your scanner gave you."}},{"id":"doctor","name":"Doctor","description":"Defy the grave. Stitch the wounded back together to keep your allies alive and outnumber the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"A hurt stranger can be bait.","Discussion":"If you saved someone, think hard before you say so.","Night":"Press {heal} on a downed player to revive them. One revive a night, but cures are unlimited.","Day":"Say nothing about who you saved yet. It marks you both.","Voting":"Vote with the people you know are real."}},{"id":"jester","name":"Jester","description":"Paint a target on your back. Trick the Town into executing you at the voting phase to claim a solo victory from beyond the grave.","category":"Neutral","seasonal":false,"guide":{"objective":"Get the Town to vote you out. That is the whole job.","warning":"Do not get killed at night. That is a loss.","Discussion":"Argue badly on purpose. Make them want you gone.","Night":"Do something odd where people can see you.","Day":"Act guilty. You want them to pick you.","Voting":"Get them to vote you out. That is a win."}},{"id":"mafia","name":"Mafia","description":"Hunt in silence. Blend with the sheep, then extinguish every last Town member until the night belongs entirely to you.","category":"Mafia","seasonal":false,"guide":{"objective":"Kill someone each night until your side has the numbers.","warning":"Kill someone every night.","Discussion":"Give a normal answer. Do not defend your partners too hard.","Night":"Press {shoot} to shoot or {stab} to stab. Press {emp} to cut the lights. If nobody kills for two nights, one of you dies instead.","Day":"Act like everyone else. Look at the body.","Voting":"Vote with the crowd, not against it."}},{"id":"vigilante","name":"Vigilante","description":"Rogue justice. Execute who you believe is Mafia to save the Town, but a mistaken shot will cost your own life.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Only shoot when you are sure.","Discussion":"Press {shoot} to fire once. Everyone sees who fired. Hitting Town or the Jester kills you.","Night":"Your gun only works in the discussion. Tonight, watch who acts suspicious.","Day":"Look for a reason before you use your shot.","Voting":"Voting is safer than shooting. Use it."}},{"id":"witch","name":"Witch","description":"Weave a hex. Silence a player's voice each night to dismantle the Town and ensure you and the Mafia win.","category":"Mafia","seasonal":false,"guide":{"objective":"Kill someone each night until your side has the numbers.","warning":"A silenced player still points fingers.","Discussion":"Blend in. Nobody knows the Witch is here.","Night":"Press {silence} to shut someone up until the next night. Press {emp} to cut the lights.","Day":"Your target cannot speak. Let them look guilty.","Voting":"Vote with the Mafia, but not too obviously."}},{"id":"judge","name":"Judge","description":"The final arbiter. Every ballot is laid bare before you. Break voting ties to force executions and cleanse the Town of the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Save your call for a real tie.","Discussion":"Stay quiet about being the Judge until you need to be.","Night":"You have no power tonight. Keep track of who talks to who.","Day":"Watch the room. You may have to settle the vote.","Voting":"You can see every vote as it is cast. If the vote ties, press {verdict} to break it."}},{"id":"suppressor","name":"Suppressor","description":"Cut the strings. Strip a player's right to vote during trials in order to swing the ballots in favour of the Town.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Block the wrong person and you silence your own side.","Discussion":"Press {suppress} to stop one person voting today.","Night":"You have no power tonight. Work out whose vote you want gone.","Day":"Pick the person whose vote you trust least.","Voting":"One blocked vote can change the whole result."}},{"id":"bodyguard","name":"Bodyguard","description":"Bound by blood. Protect your assigned target at all costs; if they die, you perish. Keep them breathing to win with your team, albeit the Mafia or the Town.","category":"Dynamic","seasonal":false,"guide":{"objective":"You win with the player you guard. If they die, you die.","warning":"You die when they die.","Discussion":"Do not say who you are guarding.","Night":"Stay close to the player you guard.","Day":"Keep them alive and keep them calm.","Voting":"Vote to protect them."}},{"id":"phantom","name":"Phantom","description":"Arbiter of the dying. When blood is spilled, reap the soul to grow stronger or spare the body to bind it to you. Survive with two souls or a spared player still breathing.","category":"Neutral","seasonal":true,"guide":{"objective":"Reap two souls, or keep someone you spared alive. And survive.","warning":"Invisibility creeps back slowly. A reaped soul refills it at once.","Discussion":"You can be voted out. Keep suspicion off you and off anyone you spared.","Night":"When blood is spilled, hold {kill} on the body to reap it or press {save} to spare it. {invisible} vanishes, and doors won't stop you. The bar creeps back slowly; a reap refills it.","Day":"Every reap is announced. Act like you were never there.","Voting":"Vote to keep yourself and your Haunted alive."}},{"id":"snowspirit","name":"Snow Spirit","description":"An icy gaze. Numb the abilities of those around you from the shadows. Outlast the frost and survive until the very end to win.","category":"Neutral","seasonal":true,"guide":{"objective":"Freeze the ones who would act, and outlast everyone.","warning":"Freezing lasts one day only.","Discussion":"Let the frozen one struggle to explain.","Night":"Press {freeze} to freeze someone's power for the next day.","Day":"Your target cannot use their ability.","Voting":"Vote to keep yourself alive."}},{"id":"saboteur","name":"Saboteur","description":"Feed the paranoia. Seal doors, closets and lockers to cage them where they stand, and litter the floor with traps. Every door you lock drives the Veil's corruption deeper.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Every door you lock can be unlocked again.","Discussion":"Blame the locked doors on somebody else.","Night":"Press {lock} on doors to lock them. Every lock fills your bar.","Day":"Your locks stay shut. The Janitor can only undo them at night.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"janitor","name":"Janitor","description":"Clean up the carnage. Wipe away the wreckage left behind by the Saboteur and protect them; survive with the Town to win.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Cleaning takes time. Do not get caught doing it.","Discussion":"Say where you saw the mess. Do not say that you are the Janitor.","Night":"Press {cleanup} on locked doors, traps and gas to clear them away.","Day":"Your tools only work at night. Remember where the mess is.","Voting":"Vote for whoever was near what you cleaned."}},{"id":"harbinger","name":"Harbinger","description":"Herald of what is coming. Call a player's role aloud before the Town. Call it truly and the sky strikes them down. Call it falsely and it takes you instead.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Only call a role you are sure of.","Discussion":"Press {guess} to call a player's role. Right kills them, wrong kills you.","Night":"Your omen only works in the discussion. Tonight, work out who is what.","Day":"Listen for someone claiming a role. Get people to say what they are.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"mirage","name":"Mirage","description":"No blade, no poison. Only dread. Haunt the Town night after night and let a rising Terror pull their minds apart while your hands stay clean.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"You cannot kill. Do not get cornered.","Discussion":"Agree with whoever you haunted. It makes them worse.","Night":"Press {haunt} to haunt someone. You never need a weapon.","Day":"Your target sees things. Let them sound mad.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"poisoner","name":"Poisoner","description":"Patience kills slower. Draw a toxin from the Veil's power, detonate it into a lingering gas, and let anyone who stays inside rot. Stepping out slows the rot. It never undoes it.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Your own gas will kill you too.","Discussion":"Say you were nowhere near the gas.","Night":"Press {use} to drop the potion, then {use} again to set it off.","Day":"Gas keeps working after people walk out of it.","Voting":"Keep the bar climbing. The vote matters less to you."}}],"Perks":[{"name":"Cheap Trick","description":"Stage an attack on yourself to sell your innocence.\n\n    - Once per game, shared between the stab and shot choices.\n    - Uses the Mafia's attack for the night and puts you into the normal wounded state.\n    - A Doctor must save you before you bleed out.\n    - PC: tap the perk key or card to get stabbed; hold for 0.6 seconds to automatically get shot.\n    - Console: tap D-pad Down to get stabbed; hold for 0.6 seconds to automatically get shot.\n    - Mobile: use the separate stab and shot buttons on the left.\n    - Works for Mafia and Witch. Unavailable while detained.","image":"rbxassetid://128726172764892","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"Stage an attack on yourself to sell your innocence."},{"name":"The Boogeyman","description":"You slip from one hiding place into another.\n\n    - While hidden in a locker, look at another one and activate to blink into it.\n    - Once per night.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://122565116012829","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"You slip from one hiding place into another."},{"name":"Hardened Vitality","description":"Your body resists collapse against all odds.\n\n    - You survive longer while wounded before dying.\n    - Gives the Doctor more time to save you.","image":"rbxassetid://104313089589843","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your body resists collapse against all odds.","cardText":"A stubborn heart takes its time."},{"name":"Stronger Flashlight","description":"Your light cuts deeper into the dark.\n\n    - Flashlight beam strength increased by 66%.","image":"rbxassetid://100631285673187","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your light cuts deeper into the dark."},{"name":"Paranoia","description":"Your senses sharpen around the fallen.\n\n    - Heartbeats pound when a corpse or wounded player is near.\n    - Helps you locate dead and dying bodies.","image":"rbxassetid://132925575925070","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Your senses sharpen around the fallen."},{"name":"Adapted Eyesight","description":"Your eyes strain to pierce the dark.\n\n    - Activate at night for a short burst of night vision that even an EMP cannot blind.\n    - Your sight turns blurred and noisy while it lasts.\n    - The Mafia see your eyes glow bright green. Once per night.","image":"rbxassetid://112951184726183","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"Your eyes strain to pierce the dark."},{"name":"SOS","description":"Your desperate call alerts your saviors.\n\n    - When attacked, a signal appears over your wounded body.\n    - Visible to the Doctor, giving them a chance to save you.","image":"rbxassetid://132025110975121","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Your desperate call alerts your saviors."},{"name":"Paramedic","description":"Your care keeps allies clinging to life.\n\n    - Aim at a wounded player and activate to stabilize them.\n    - Extends their wounded state by 4 seconds.\n    - Only one Paramedic can stabilize each wounded player.","image":"rbxassetid://93010464314432","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your care keeps allies clinging to life."},{"name":"Reverberate","description":"The walls whisper back everything that moves.\n\n    - After hiding in a locker for 10 seconds, nearby players are slowly revealed through walls.\n    - Reaches 40 studs and lingers on the dead.","image":"rbxassetid://82067217636166","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"The walls whisper back everything that moves."},{"name":"Solitary Thoughts","description":"In perfect isolation, your mind reaches out.\n\n    - After 15 seconds completely alone, you enter Solitude.\n    - In Solitude, every player is slowly revealed through walls.\n    - Ends when anyone comes close or into view.","image":"rbxassetid://94507805686210","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"In perfect isolation, your mind reaches out."},{"name":"Beneath the Radar","description":"You slip beneath every watchful eye.\n\n    - Attempts to reveal your location to the Mafia are blocked.\n    - You are notified each time an attempt is blocked.","image":"rbxassetid://113090549517367","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"You slip beneath every watchful eye."},{"name":"Silencer","description":"Your firearm strikes with deadly silence.\n\n    - Gunshots are suppressed, quiet and show no screen flash to others.\n    - Your target stays downed for longer. Does not stack with the victim's Hardened Vitality.\n\n    For witch:\n    - Players you silence can still type, but their messages are silently dropped and never reach anyone.","image":"rbxassetid://93580669119751","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your firearm strikes with deadly silence."},{"name":"Deception","description":"Your enemies hear danger where there is none.\n\n    - Activate to play a fake gunshot away from all Mafia, drawing attention elsewhere.\n    - Twice per night per Mafia member.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://78619492284167","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your enemies hear danger where there is none."},{"name":"Bloodlust","description":"Your hunger for blood fuels deadly precision.\n\n    - Knife attacks kill instantly, skipping the wounded phase.\n    - Your stabs are louder and unmistakable.\n    - Shared cooldown: once anyone's Bloodlust stab kills instantly, stabs wound normally for the next two nights.\n\n    For witch:\n    - You may silence two different players each night instead of one.","image":"rbxassetid://81464163936517","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"Your hunger for blood fuels deadly precision."},{"name":"Advanced EMP Device","description":"Overclock the syndicate's EMP.\n\n    - Every Mafia member carries an EMP that cuts every flashlight on the map, twice per night, shared across the team.\n    - With this perk equipped, the blackouts you set off last 5 seconds instead of 3.5.\n\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://131701719312543","category":"Mafia","rarity":"Enhanced","vaulted":false,"classic":"Plunge the night into darkness.\n\n    - Activate to disable every flashlight on the map for 5 seconds.\n    - Twice per night, shared across the Mafia.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","shortDescription":"Overclock the syndicate's EMP."},{"name":"Dead Hard","description":"Activatable Perk. You can take a beating.\n\n    - Once per night, tap into your adrenaline bank to avoid damage.\n    - Activate to gain Endurance for the next 0.5 seconds: one hit that would drop you is shrugged off entirely.\n    - Tanking a hit sets off the endurance glow and a burst of speed, as tradition demands.\n    - Yes, this is from the wrong game. No, we are not adding hooks.\n\n    \"I swear he could dodge bullets.\" - Unknown, Notebook","image":"rbxassetid://87017471181854","category":"Town","rarity":"Elite","vaulted":true,"shortDescription":"Activatable Perk. You can take a beating."},{"name":"Hard Edit","description":"Passive. Your shot deserves an audience.\n\n    - Massively boosts your chances of rolling Vigilante.\n    - As the Vigilante, your shot becomes a 15 second edit on everyone's screen. Phonk, speed ramps, whip pans, the works.\n    - The bullet lands on the beat drop. Obviously.\n    - Not the Vigilante? It does nothing. Skill issue.\n\n    \"bro really thought nobody was watching\" - the comments","image":"rbxassetid://103885420338045","category":"Town","rarity":"Elite","vaulted":true,"shortDescription":"Passive. Your shot deserves an audience."},{"name":"Death Marked","description":"Once chosen, your prey has nowhere to hide.\n\n    - Aim at a player and activate to mark them. Once per night.\n    - Marked players stay highlighted to evil players through walls.\n    - Marked players can be shot inside lockers.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://85377680110385","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"Once chosen, your prey has nowhere to hide."},{"name":"Quick Draw","description":"Your shots come faster than they expect.\n\n    - Your gun fires almost the instant you draw it.\n    - 1 in 6 chance to misfire. A misfire costs nothing: line up the shot again.\n\n    For witch:\n    - Your silence has unlimited range, but a 1 in 6 chance to fail.","image":"rbxassetid://81279842689306","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your shots come faster than they expect."},{"name":"Without a Trace","description":"Your actions leave no evidence behind.\n\n    - Victims' corpses turn pitch black, unidentifiable and impossible to report.\n    - They leave no corpse outline, even to the Detective.\n    - While active, you leave no footprints or handprints.\n\n    For witch:\n    - Activate to wipe ALL footprints and handprints (from every role) within 50 studs. Once per night.","image":"rbxassetid://136453229089706","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your actions leave no evidence behind."},{"name":"Identity Fraud","description":"You wear your victims like a mask.\n\n    - Once per match, activate near the corpse of someone you killed.\n    - You take their appearance and name; the body wears your old face.\n\n    For witch:\n    - Activate during the day to permanently become a regular Mafia (you gain the kill kit and lose your silence). Once per match.","image":"rbxassetid://126410490636086","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"You wear your victims like a mask."},{"name":"[REDACTED]","description":"Your identity is struck from the record.\n\n    - Activate at night to hide yourself behind a glitched black box until morning.\n    - Once per night, for every Mafia member who has it.\n\n    For witch:\n    - Players you silence are censored: their head is hidden so they cannot even nod during the discussion. Expires at night.","image":"rbxassetid://113329104670705","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"Your identity is struck from the record."},{"name":"Survivor's Surge","description":"Adrenaline floods your veins.\n\n    - When wounded, you stay upright in a faster hurting walk instead of crawling.\n    - A pulsing red aura marks your struggle to everyone around you.\n    - But your body gives out a few seconds sooner.","image":"rbxassetid://135717947285626","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Adrenaline floods your veins."},{"name":"All Seeing Eye","description":"The dark hides nothing from your gaze.\n\n    - Once per night, send out a pulse that reveals every player within 200 studs for 12 seconds.\n    - Revealed players can be shot inside lockers.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://94124941688185","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"The dark hides nothing from your gaze."},{"name":"Parting Dread","description":"Your last breath leaves fear behind.\n\n    - When you die, living players within 24 studs rise to at least 65% Terror.\n    - At the table, only your five nearest living neighbors are affected, at 55% Terror.\n    - Your kin in the Veil are spared.\n    - Higher Terror is preserved. A Doctor can calm the fear.\n    - The Terror feeds the Veil's Corruption as usual.","image":"rbxassetid://84221439378931","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"Your last breath leaves fear behind."},{"name":"Communion","description":"You are given, so that you may give.\n\n    - Aim at a living member of the Veil and activate to channel your power into them.\n    - Two of your charges become one of theirs. The Veil taxes every gift.\n    - Give as often as you can afford. You cannot channel into yourself.","image":"rbxassetid://89537488942891","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"You are given, so that you may give."},{"name":"I, Puppeteer","description":"Their strings were always yours to pull.\n\n    - Activate, then press a player to seize their body for 10 seconds.\n    - You walk as them and wield their light; they can only watch.\n    - Their perks and abilities stay beyond your reach.\n    - Kin revealed when the Veil parts cannot be seized.\n    - They can fight the strings: every mark they time cleanly cuts up to a second off your hold.\n    - Once per night.","image":"rbxassetid://89115093554827","category":"Veil","rarity":"Elite","vaulted":false,"shortDescription":"Their strings were always yours to pull."},{"name":"Pallbearer","description":"No mantle of the Congregation is buried with its bearer.\n\n    - When a Veil member dies or leaves, their role lies unclaimed.\n    - Activate at night to open the list of unclaimed mantles and take one as your own.\n    - Your old role is abandoned forever; there is no switching back.\n    - A mantle whose bearer still lives cannot be claimed.","image":"rbxassetid://120568478447659","category":"Veil","rarity":"Enhanced","vaulted":false,"shortDescription":"No mantle of the Congregation is buried with its bearer.","cardText":"The mask outlives the mourner."},{"name":"Minigun","description":"A perfectly balanced addition to the Congregation's toolkit.\n\n    - Activate to exchange your flashlight for a minigun. Activate again to put it away.\n    - Hold LMB to spin up and fire. Anyone hit dies instantly, with no wounded phase.\n    - Clearly audible across the entire map, which is a fair and proportionate drawback.\n    - The community said the Veil \"might as well have a minigun\". We listened. You're welcome.","image":"rbxassetid://139262800101880","category":"Veil","rarity":"Elite","vaulted":true,"shortDescription":"A perfectly balanced addition to the Congregation's toolkit."},{"name":"Perception","description":"At night, nearby sounds leave a trace.\n\n    - Rings mark where gunshots, stabs and other sounds came from.\n    - Sounds behind you appear at the edge of the screen.\n    - Only sounds within 60 studs leave a mark.\n    - Steady background noise leaves no trace.","image":"rbxassetid://102931477079177","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"At night, nearby sounds leave a trace."},{"name":"Sixth Sense","description":"A psychic echo answers every kill.\n\n    - When you kill a player, their true role is whispered only to the Mafia.\n    - The reveal appears in the syndicate (Mafia) chat, seen by no one else.\n\n    For witch:\n    - Activate on a teammate to grant THEM Sixth Sense for the night (their kills reveal roles to the Mafia).","image":"rbxassetid://115878581414712","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"A psychic echo answers every kill."},{"name":"Face Value","description":"Even in death, no secrets remain.\n\n    - On death, a blue flame over your corpse reveals your name and role to all.","image":"rbxassetid://124758019727020","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"Even in death, no secrets remain."},{"name":"Strange Encounters","description":"A presence lingers just beyond the dark.\n\n    - At night, players you can directly see within 75 studs are scanned and outlined in gold.\n    - At the table, you know who you previously saw.","image":"rbxassetid://129592983718085","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"A presence lingers just beyond the dark."},{"name":"Sinking Ship","description":"If you go down, you do not go down alone.\n\n    - A Doctor who pulls you off the ground dies where they kneel.\n    - You die with them, instantly, before the revive ever lands.\n    - Poison and terror can still be treated safely.","image":"rbxassetid://109478461857693","category":"Veil","rarity":"Enhanced","vaulted":false,"shortDescription":"If you go down, you do not go down alone."},{"name":"Last Rites","description":"Every death in the Congregation is owed back to you.\n\n    - Each Veil member who dies, by any means, grants you a surge of bonus power charges.\n    - On top of the charge every death already feeds the Veil.","image":"rbxassetid://140095347484306","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"Every death in the Congregation is owed back to you."},{"name":"No Rest For The Damned","description":"Death cannot dismiss you from the Congregation.\n\n    - When you die, your voice still carries to the Veil, marked [DEAD].\n    - You keep reading the main channel, but you can never speak in it.\n    - You may only spectate your surviving kin.","image":"rbxassetid://129980540151183","category":"Veil","rarity":"Elite","vaulted":false,"shortDescription":"Death cannot dismiss you from the Congregation."}]}]===])
 -- Public perk definitions only; no player inventory reads.
 local function perkIntro(description)
  if type(description)~='string' then return nil end
  local line=description:match('^%s*([^\r\n]+)')
  return line and line:gsub('%s+$','') or nil
 end
 local nativeConfig,nativeUI
 pcall(function() nativeConfig=require(RS.shared.configurations.perksConfig) end)
 pcall(function() nativeUI=require(RS.client.reactScreens.NoirApp.PerksUI) end)
 local excludedPerkIds={noscoper=true,sovietEmp=true,eagle500kg=true}
 local excludedPerkNames={['xXx_N0SC0P3R_xXx']=true,['Soviet EMP']=true,['Eagle 500KG']=true}
 local byName={}
 for _,entry in ipairs(encyclopedia.Perks) do byName[entry.name]=entry end
 if type(nativeConfig)=='table' and type(nativeConfig.perks)=='table' then
  for id,definition in pairs(nativeConfig.perks) do
   if not excludedPerkIds[id] and type(definition)=='table' and type(definition.perkName)=='string' and not excludedPerkNames[definition.perkName] and type(definition.description)=='string' then
    local entry=byName[definition.perkName]
    if not entry then
     entry={name=definition.perkName};table.insert(encyclopedia.Perks,entry);byName[entry.name]=entry
    end
    entry.id=id
    entry.description=definition.description:gsub('%s+$','')
    entry.shortDescription=perkIntro(entry.description)
    entry.image=definition.image or entry.image
    entry.rarity=definition.rarity or entry.rarity
    entry.category=definition.category or (definition.positive and 'Town' or 'Mafia')
    entry.vaulted=definition.vaulted==true
    if type(definition.classic)=='table' and type(definition.classic.description)=='string' then
     entry.classic=definition.classic.description:gsub('%s+$','')
    end
   end
  end
 end
 for _,entry in ipairs(encyclopedia.Perks) do
  entry.shortDescription=entry.shortDescription or perkIntro(entry.description) or ''
  if entry.id and type(nativeUI)=='table' then
   pcall(function()
    local image=nativeUI.getCardImage(entry.id)
    if type(image)=='string' and image~='' then
     local offset,rect=Vector2.zero,Vector2.zero
     if type(nativeUI.CardImages)=='table' and nativeUI.CardImages[entry.id]~=nil then
      offset=nativeUI.cardArtOffset(entry.id)
      rect=nativeUI.CardArtRectSize
     end
     entry.cardImage=image;entry.cardOffset=offset;entry.cardRect=rect
    end
   end)
  end
 end
 local ts=game:GetService('TextService')
 local factionTint={Town=rgb('44DD77'),Mafia=rgb('FF5555'),Veil=rgb('FFDD00'),Neutral=rgb('BB77FF'),Dynamic=rgb('AAAAAA')}
 -- Concise summaries derived from each role's original guide and description.
 local summaries={
  civilian="Observe suspicious behavior, share evidence and vote out the Mafia. You have no special night ability.",
  detainer="Choose a suspect during discussion to lock up for the night. They cannot act or be killed while detained.",
  detective="Use night vision and scan fresh footprints at night to identify who left them. Share your findings with Town.",
  doctor="Revive one downed player per night and cure harmful conditions. Keep Town members alive.",
  jester="Convince the Town to execute you by voting. Being killed at night does not win the game.",
  mafia="Shoot or stab players at night and use EMP to cut the lights. Eliminate Town until your team has the numbers.",
  vigilante="Shoot one suspect during discussion. Killing a Town member or Jester costs you your own life.",
  witch="Silence a player at night until the next night. Use EMP and help the Mafia win.",
  judge="See the live vote totals during voting and break a tie with your verdict.",
  suppressor="During discussion, block a chosen player's vote for that day.",
  bodyguard="Protect your assigned player. You win with their team and die if they die.",
  phantom="Reap two souls or keep a spared player alive, then survive. Use invisibility to move undetected.",
  snowspirit="Freeze a player's ability for the next day and survive until the end.",
  saboteur="Lock doors, closets and lockers and place traps at night to build the Veil's corruption.",
  janitor="Clear locked doors, traps and gas at night. Undo the Saboteur's work and help Town win.",
  harbinger="During discussion, guess another player's role. A correct guess kills them; an incorrect one kills you.",
  mirage="Haunt players at night to raise Terror and fill the Veil's corruption bar. You cannot kill directly.",
  poisoner="Place a potion and detonate it into lingering poisonous gas. Build the Veil's corruption; your gas can hurt you too."
 }
 local function guideText(entry)
  local summary=summaries[entry.id]
  if not summary then return '' end
  local sections={'IN-GAME SUMMARY\n'..summary}
  local g=entry.guide
  local function readable(value)
   return (value:gsub('{([%w_]+)}',function(action) return action:sub(1,1):upper()..action:sub(2) end))
  end
  if type(g)=='table' then
   if type(g.Day)=='string' and g.Day~='' then
    local day={'DAY SUMMARY',readable(g.Day)}
    if type(g.Discussion)=='string' and g.Discussion~='' then day[#day+1]='Discussion: '..readable(g.Discussion) end
    if type(g.Voting)=='string' and g.Voting~='' then day[#day+1]='Voting: '..readable(g.Voting) end
    sections[#sections+1]=table.concat(day,'\n')
   end
   if type(g.Night)=='string' and g.Night~='' then sections[#sections+1]='NIGHT SUMMARY\n'..readable(g.Night) end
  end
  return table.concat(sections,'\n\n')
 end
 local function entryText(entry,classic)
  local desc=classic and entry.classic or entry.description
  if entry.shortDescription and not classic then
   local intro=desc:match('^[^\n]+')
   local body=entry.shortDescription==intro and desc:sub(#intro+1):gsub('^%s+','') or desc
   local caption=entry.cardText and ('PRINTED CARD CAPTION\n'..entry.cardText..'\n\n') or ''
   return caption..'CONFIGURATION CAPTION\n'..entry.shortDescription..'\n\nPERK DETAILS\n'..body
  end
  local guide=guideText(entry)
  return guide~='' and (guide..'\n\nROLE DESCRIPTION\n'..desc) or desc
 end
 local function plain(entry,classic)
  return entry.name..(classic and ' (Classic): ' or ': ')..entryText(entry,classic)
 end
 local function copyText(value)
  local fn=type(setclipboard)=='function' and setclipboard or (type(toclipboard)=='function' and toclipboard)
  if not fn then return false end
  return pcall(fn,value)
 end
 local function make(tab)
  local entries=encyclopedia[tab]
  table.sort(entries,function(a,b) return a.name:lower()<b.name:lower() end)
  local c=card(tab,tab..' encyclopedia',tab=='Roles' and 'Role summary, day and night guidance, and original description.' or 'Search perk captions, details, factions and rarity.',440)
  local search=new('TextBox',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,0,31),Text='',PlaceholderText='Search '..tab:lower()..'...',ClearTextOnFocus=false,TextSize=14,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},c);round(search,7);paint(search,'BackgroundColor3','raised');paint(search,'TextColor3','ink');paint(search,'PlaceholderColor3','muted')
  new('UIPadding',{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},search)
  local filters=tab=='Roles' and {'All','Town','Mafia','Veil','Neutral','Dynamic'} or {'All','Town','Mafia','Veil','Vaulted'}
  local chosenFilter='All';local filterButtons={}
  local left=frame(c,UDim2.fromOffset(12,134),UDim2.new(.41,-15,0,265),'nav',8)
  local list=new('ScrollingFrame',{Position=UDim2.fromOffset(5,5),Size=UDim2.new(1,-10,1,-10),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,0),Active=true},left);paint(list,'ScrollBarImageColor3','accent')
  local right=frame(c,UDim2.new(.41,4,0,134),UDim2.new(.59,-16,0,265),'nav',8)
  local heading=label(right,'Select an entry',UDim2.fromOffset(11,6),UDim2.new(1,-55,0,22),'ink',15,true)
  local meta=label(right,'',UDim2.fromOffset(11,30),UDim2.new(1,-20,0,18),'muted',11)
  local detailScroll=new('ScrollingFrame',{Position=UDim2.fromOffset(9,53),Size=UDim2.new(1,-18,1,-64),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.fromOffset(0,0),ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,Active=true},right);paint(detailScroll,'ScrollBarImageColor3','accent')
  local detail=new('TextBox',{Position=UDim2.fromOffset(3,0),Size=UDim2.new(1,-10,0,30),Text='',TextEditable=false,ClearTextOnFocus=false,MultiLine=true,TextWrapped=true,TextSize=13,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,BackgroundTransparency=1,BorderSizePixel=0},detailScroll);paint(detail,'TextColor3','ink')
  local status=label(c,'Select a result to read its description. ⧉ copies it.',UDim2.fromOffset(12,408),UDim2.new(1,-24,0,21),'muted',11)
  local current=nil;local usingClassic=false;local manualCopy=false;local rows={}
  local cardArt=tab=='Perks' and new('ImageLabel',{Position=UDim2.fromOffset(3,4),Size=UDim2.new(1,-12,0,300),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,Visible=false},detailScroll) or nil
  local classicButton
  local function layoutDetail()
   local width=math.max(100,detail.AbsoluteSize.X/math.max(.1,scale.Scale))
   local height=math.max(35,math.ceil(ts:GetTextSize(detail.Text,13,Enum.Font.Gotham,Vector2.new(width,100000)).Y)+18)
   local artHeight=cardArt and cardArt.Visible and 308 or 0
   detail.Position=UDim2.fromOffset(3,artHeight);detail.Size=UDim2.new(1,-10,0,height);detailScroll.CanvasSize=UDim2.fromOffset(0,height+artHeight+4)
  end
  local function show(entry,classic)
   current=entry;usingClassic=classic==true and entry.classic~=nil;manualCopy=false
   heading.Text=entry.name
   meta.Text=entry.category..(entry.rarity and ('  /  '..entry.rarity) or '')..(entry.vaulted and '  /  VAULTED' or '')..(entry.seasonal and '  /  SEASONAL (disabled in snapshot)' or '')
   if cardArt then
    cardArt.Image=entry.cardImage or entry.image or ''
    cardArt.ImageRectOffset=entry.cardOffset or Vector2.zero
    cardArt.ImageRectSize=entry.cardRect or Vector2.zero
    cardArt.Visible=(entry.cardImage~=nil or entry.image~=nil) and not usingClassic
   end
   detail.TextEditable=false;detail.Text=entryText(entry,usingClassic)
   classicButton.Visible=entry.classic~=nil;classicButton.Text=usingClassic and 'Standard' or 'Classic'
   detailScroll.CanvasPosition=Vector2.zero;layoutDetail()
  end
  local function copy(entry,classic)
   show(entry,classic)
   local value=plain(entry,classic)
   if copyText(value) then
    status.Text='Copied '..entry.name..(classic and ' (Classic)' or '')..' — paste in chat with Ctrl+V.'
   else
    manualCopy=true;detail.TextEditable=true;detail.Text=value;layoutDetail()
    status.Text='Clipboard unavailable. Select the text and press Ctrl+C.'
    detail:CaptureFocus()
    pcall(function() detail.CursorPosition=#value+1;detail.SelectionStart=1 end)
   end
  end
  button(right,'⧉',UDim2.new(1,-43,0,5),UDim2.fromOffset(34,28),function() if current then copy(current,usingClassic) end end).TextSize=19
  classicButton=button(c,'Classic',UDim2.new(1,-106,0,105),UDim2.fromOffset(94,22),function() if current and current.classic then show(current,not usingClassic) end end);classicButton.Visible=false
  bind(detailScroll:GetPropertyChangedSignal('AbsoluteSize'),layoutDetail)
  bind(scale:GetPropertyChangedSignal('Scale'),layoutDetail)
  bind(detail.FocusLost,function() if manualCopy and current then show(current,usingClassic) end end)
  local rowHeight=tab=='Perks' and 88 or 39;local rowStep=rowHeight+4
  for index,e in ipairs(entries) do
   local entry=e
   local row=frame(list,UDim2.fromOffset(0,0),UDim2.new(1,-5,0,rowHeight),'surface',6)
   if entry.image then
    new('ImageLabel',{Position=UDim2.fromOffset(5,5),Size=UDim2.fromOffset(28,28),BackgroundTransparency=1,Image=entry.image,ScaleType=Enum.ScaleType.Fit},row)
   else
    local chip=new('TextLabel',{Position=UDim2.fromOffset(5,5),Size=UDim2.fromOffset(28,28),BackgroundColor3=factionTint[entry.category] or rgb('AAAAAA'),Text=entry.name:sub(1,1),TextColor3=rgb('101010'),Font=Enum.Font.GothamBold,TextSize=14,BorderSizePixel=0},row);round(chip,6)
   end
   local titleButton=new('TextButton',{Position=UDim2.fromOffset(38,2),Size=UDim2.new(1,-76,0,20),Text=entry.name,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,AutoButtonColor=false,BorderSizePixel=0},row);paint(titleButton,'TextColor3','ink')
   bind(titleButton.Activated,function() show(entry,false) end)
   local group=label(row,entry.category..(entry.rarity and (' / '..entry.rarity) or ''),UDim2.fromOffset(38,20),UDim2.new(1,-76,0,15),'muted',10)
   if tab=='Perks' then
    local short=label(row,entry.cardText or entry.shortDescription,UDim2.fromOffset(8,37),UDim2.new(1,-16,0,rowHeight-41),'muted',11)
    short.TextWrapped=true;short.TextYAlignment=Enum.TextYAlignment.Top;short.TextTruncate=Enum.TextTruncate.AtEnd
   end
   local cp=button(row,'⧉',UDim2.new(1,-34,0,6),UDim2.fromOffset(28,27),function() copy(entry,false) end);cp.TextSize=17
   rows[#rows+1]={entry=entry,frame=row,words=(entry.name..' '..entry.category..' '..(entry.rarity or '')..' '..entry.description..' '..(entry.shortDescription or '')..' '..(entry.cardText or '')..' '..guideText(entry)..' '..(entry.classic or '')..(entry.vaulted and ' vaulted' or '')..(entry.seasonal and ' seasonal' or '')):lower()}
  end
  local countLabel=label(c,'',UDim2.fromOffset(12,105),UDim2.new(1,-128,0,22),'muted',11)
  local function filter()
   local query=search.Text:lower();local count=0;local first=nil;local retained=false
   for _,row in ipairs(rows) do
    local entry=row.entry;local match=chosenFilter=='All' or chosenFilter==entry.category or (chosenFilter=='Vaulted' and entry.vaulted)
    if match then for word in query:gmatch('%S+') do if not row.words:find(word,1,true) then match=false;break end end end
    row.frame.Visible=match
    if match then
     row.frame.Position=UDim2.fromOffset(0,count*rowStep);count+=1;first=first or entry
     if entry==current then retained=true end
    end
   end
   countLabel.Text=string.format('%d / %d entries',count,#entries)
   list.CanvasSize=UDim2.fromOffset(0,count*rowStep);list.CanvasPosition=Vector2.zero
   if not retained then
    if first then show(first,false) else current=nil;heading.Text='No results';meta.Text='';detail.Text='Try a different search or filter.';classicButton.Visible=false;if cardArt then cardArt.Visible=false;cardArt.Image='' end;layoutDetail() end
   end
  end
  countLabel.Position=UDim2.fromOffset(12,404)
  status.Position=UDim2.fromOffset(12,430);c.Size=UDim2.new(1,-8,0,456)
  classicButton.Position=UDim2.new(1,-106,0,404)
  local function showFilter()
   for name,b in pairs(filterButtons) do b.Text=(name==chosenFilter and '• ' or '')..name end
  end
  for i,name in ipairs(filters) do
   local filterName=name
   local b=button(c,name,UDim2.new((i-1)/#filters,12-(i-1)*24/#filters,0,97),UDim2.new(1/#filters,-28/#filters,0,25),function()
    chosenFilter=filterName;showFilter();filter();status.Text='Filter: '..filterName..' — select an entry to copy.'
   end)
   filterButtons[filterName]=b
  end
  showFilter()
  bind(search:GetPropertyChangedSignal('Text'),filter)
  filter()
 end
 make('Roles');make('Perks')
end

-- Search is a lightweight index of static feature cards, not a per-frame scan.
do
 searchUI.box=new('TextBox',{Position=UDim2.new(1,-306,0,15),Size=UDim2.fromOffset(216,30),Text='',PlaceholderText='Search all features...',ClearTextOnFocus=false,TextSize=12,Font=Enum.Font.Gotham,BorderSizePixel=0},top)
 round(searchUI.box,7);paint(searchUI.box,'BackgroundColor3','raised');paint(searchUI.box,'TextColor3','ink');paint(searchUI.box,'PlaceholderColor3','muted')
 title.Size=UDim2.new(1,-322,0,32)
 local results=frame(scroll,UDim2.fromOffset(0,0),UDim2.new(1,-8,0,60),'surface',12);outline(results);results.LayoutOrder=0;results.Visible=false;searchUI.frame=results
 local info=label(results,'Search results',UDim2.fromOffset(12,9),UDim2.new(1,-24,0,22),'muted',12,true)
 local index={};local previous='ESP'
 for _,entry in ipairs(cards) do
  local tab,c,name,desc=entry[1],entry[2],entry[3],entry[4]
  local keywords={tab,name,desc}
  for _,obj in ipairs(c:GetChildren()) do if obj:IsA('TextButton') or obj:IsA('TextLabel') or obj:IsA('TextBox') then table.insert(keywords,obj:IsA('TextBox') and obj.PlaceholderText or obj.Text) end end
  local record={entry=entry,keywords=table.concat(keywords,' '):lower()}
  record.button=button(results,tab..'  /  '..(name~='' and name or 'Settings'),UDim2.fromOffset(12,40),UDim2.new(1,-24,0,30),function()
   selectTab(tab);local offset=0
   for _,row in ipairs(cards) do if row==entry then break elseif row[1]==tab then offset+=row[2].Size.Y.Offset+9 end end
   scroll.CanvasPosition=Vector2.new(0,math.max(0,offset))
  end)
  record.button.Visible=false;table.insert(index,record)
 end
 bind(searchUI.box:GetPropertyChangedSignal('Text'),function()
  local q=searchUI.box.Text:lower():match('^%s*(.-)%s*$')
  if q=='' then if selected=='Search' then selectTab(previous) end;return end
  if selected~='Search' then previous=selected end
  local count=0
  for _,record in ipairs(index) do
   local match=true;for word in q:gmatch('%S+') do if not record.keywords:find(word,1,true) then match=false;break end end
   record.button.Visible=match;if match then count+=1;record.button.Position=UDim2.fromOffset(12,36+(count-1)*36) end
  end
  info.Text=count==0 and 'No matching features' or (tostring(count)..' matching features')
  results.Size=UDim2.new(1,-8,0,math.max(60,42+count*36))
  selectTab('Search');sub.Text='Select a result to open its setting.'
 end)
end

local drag
bind(top.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag={i.Position,root.Position} end end)
bind(UIS.InputChanged,function(i) if drag and i.UserInputType==Enum.UserInputType.MouseMovement then local d=i.Position-drag[1];local o=drag[2];root.Position=UDim2.new(o.X.Scale,o.X.Offset+d.X,o.Y.Scale,o.Y.Offset+d.Y) end end)
bind(UIS.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 and drag then drag=nil;fit() end end)
-- Share one cursor owner between the menu and armed click teleport.
-- Restore the original state only when both are inactive.
do
 local run=game:GetService('RunService')
 local guiService=game:GetService('GuiService')
 local stepName='KittyMafiaMenuCursor'
 local meetingStep='KittyMafiaMeetingCursor';local phaseConnection=nil
 local saved=nil;local currentPhase=nil
 local pHidden=false;local pWasFree=false;local pDeadline=0
 local pStep='KittyMafiaHiddenPointer'
 local pointerState=nil
 local function restorePointer(restoreVisible)
  local old=pointerState;pointerState=nil
  if not old then return end
  if restoreVisible then
   if UIS.MouseIconEnabled==false then UIS.MouseIconEnabled=old.icon end
   if old.pointer and old.pointer.Parent and old.pointer.Visible==false then old.pointer.Visible=old.visible end
  end
 end
 local function stopHiddenPointer(restoreVisible)
  pHidden=false;pWasFree=false;run:UnbindFromRenderStep(pStep);restorePointer(restoreVisible)
 end
 local function hideReleasedPointer()
  if not alive or not pHidden then return end
  if gui.Enabled or guiService.MenuIsOpen or UIS:GetFocusedTextBox() then
   restorePointer(true);return
  end
  if UIS.MouseBehavior~=Enum.MouseBehavior.Default then
   if pWasFree or os.clock()>pDeadline then stopHiddenPointer(false) end
   return
  end
  pWasFree=true
  local native=pg:FindFirstChild('CustomCursorGui')
  local pointer=native and native:IsA('ScreenGui') and native:FindFirstChild('Cursor')
  if pointer and not pointer:IsA('GuiObject') then pointer=nil end
  if not pointerState then pointerState={icon=UIS.MouseIconEnabled,pointer=pointer,visible=pointer and pointer.Visible or false}
  elseif pointerState.pointer~=pointer then
   restorePointer(true);pointerState={icon=UIS.MouseIconEnabled,pointer=pointer,visible=pointer and pointer.Visible or false}
  end
  if UIS.MouseIconEnabled then pointerState.icon=true;UIS.MouseIconEnabled=false end
  if pointer and pointer.Visible then pointerState.visible=true;pointer.Visible=false end
 end
 local stale=pg:FindFirstChild('KittyMafiaCursorLayer');if stale then stale:Destroy() end
 local cursorLayer=new('ScreenGui',{Name='KittyMafiaCursorLayer',Enabled=false,ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=101,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)
 -- A visible modal button also prevents the default Roblox camera from
 -- recapturing the mouse. Keep its hit region outside the playable area.
 new('TextButton',{Name='CursorModal',Size=UDim2.fromOffset(1,1),Position=UDim2.fromOffset(-4,-4),BackgroundTransparency=1,Text='',AutoButtonColor=false,Active=false,Selectable=false,Modal=true},cursorLayer)
 local fallback=new('TextLabel',{Name='MenuCursorFallback',Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Text='↖',TextSize=24,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Active=false,Selectable=false,Visible=false,ZIndex=100},cursorLayer)
 local function prepareCursor()
  if not saved then saved={behavior=UIS.MouseBehavior,icon=UIS.MouseIconEnabled,phase=currentPhase} end
 end
 local function applyCursor()
  if not alive or not (gui.Enabled or cursorOwner.teleport) or not saved then return end
  if guiService.MenuIsOpen then fallback.Visible=false;cursorLayer.Enabled=false;return end
  if not cursorLayer.Enabled then cursorLayer.Enabled=true end
  if UIS.MouseBehavior~=Enum.MouseBehavior.Default then
   -- Do not overwrite the initial snapshot with a later camera lock request.
   UIS.MouseBehavior=Enum.MouseBehavior.Default
  end
  -- Only draw a fallback for actual Kitty menu interaction, not P release or teleport.
  local native=pg:FindFirstChild('CustomCursorGui')
  local nativePointer=native and native:IsA('ScreenGui') and native.Enabled and native:FindFirstChild('Cursor')
  fallback.Visible=gui.Enabled and not UIS.MouseIconEnabled and not (nativePointer and nativePointer:IsA('GuiObject') and nativePointer.Visible)
  if fallback.Visible then
   local pos=UIS:GetMouseLocation()
   fallback.Position=UDim2.fromOffset(pos.X,pos.Y)
  end
 end
 local bound=false
 local function releaseCursor()
  if bound then run:UnbindFromRenderStep(stepName);bound=false end
  local previous=saved;saved=nil;drag=nil;fallback.Visible=false;cursorLayer.Enabled=false
  -- Respect a native camera/menu that has already chosen a new mouse state.
  if previous and not lifecycle.meeting and currentPhase~=nil and previous.phase==currentPhase and not guiService.MenuIsOpen then
   if UIS.MouseBehavior==Enum.MouseBehavior.Default then UIS.MouseBehavior=previous.behavior end
  end
 end
 local function syncCursor()
  if (gui.Enabled or cursorOwner.teleport) and alive then
   prepareCursor()
   if bound then return end
   applyCursor()
   run:BindToRenderStep(stepName,Enum.RenderPriority.Last.Value+1,applyCursor);bound=true
  else releaseCursor() end
 end
 local function openMenu()
  prepareCursor() -- capture before any visible modal can release the game camera
  gui.Enabled=true
  syncCursor()
 end
 cursorOwner.sync=syncCursor
 local function onPhase(phase)
  if not alive or phase==currentPhase then return end
  stopHiddenPointer(true)
  currentPhase=phase;lifecycle.meeting=phase=='Discussion' or phase=='Voting'
  -- Never replay a mouse snapshot captured during a different game phase.
  saved=nil
  if lifecycle.meeting then
   if lifecycle.releaseMeetingCamera then pcall(lifecycle.releaseMeetingCamera) end
   run:BindToRenderStep(meetingStep,Enum.RenderPriority.Last.Value+5,function()
    if not alive or not lifecycle.meeting or guiService.MenuIsOpen then return end
    -- The native Roblox meeting camera captures the pointer during RMB drag.
    -- Forcing Default here every frame interrupts that capture and causes stutter.
    -- Menu / teleport ownership is handled separately by applyCursor.
    if gui.Enabled or cursorOwner.teleport or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return end
    if UIS.MouseBehavior~=Enum.MouseBehavior.Default then UIS.MouseBehavior=Enum.MouseBehavior.Default end
   end)
  else run:UnbindFromRenderStep(meetingStep) end
  if gui.Enabled or cursorOwner.teleport then prepareCursor() end
  syncCursor()
 end
 task.spawn(function()
  while alive and not phaseConnection do
   local ok,c=pcall(function()
    local svc=existingService('gameService')
    if not alive then return nil end
    local state=svc.gamePhase
    local connection=state:observe(onPhase)
    if not alive then disconnect(connection);return nil end
    return connection
   end)
   if ok and c then if alive then phaseConnection=c else disconnect(c) end;return end
   if alive then task.wait(2) end
  end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function()
  if not gui.Enabled then
   drag=nil
   local focused=UIS:GetFocusedTextBox()
   if focused and focused:IsDescendantOf(gui) then focused:ReleaseFocus() end
  end
  syncCursor()
 end)
 bind(UIS.InputBegan,function(i)
  if i.KeyCode==Enum.KeyCode.P and not gui.Enabled and not guiService.MenuIsOpen and not UIS:GetFocusedTextBox() then
   if pHidden then stopHiddenPointer(true)
   else
    pHidden=true;pWasFree=false;pDeadline=os.clock()+.75
    run:BindToRenderStep(pStep,Enum.RenderPriority.Last.Value+10,hideReleasedPointer)
   end
   return
  end
  if i.KeyCode~=Enum.KeyCode.RightShift or UIS:GetFocusedTextBox() then return end
  if gui.Enabled then gui.Enabled=false else openMenu();fit() end
 end)
 onUnload(function()
  run:UnbindFromRenderStep(meetingStep);if phaseConnection then disconnect(phaseConnection);phaseConnection=nil end
  stopHiddenPointer(true);cursorOwner.sync=nil;cursorOwner.teleport=false;pcall(releaseCursor);pcall(function() cursorLayer:Destroy() end)
 end)
 openMenu()
end
local cameraConnection
local function watchCamera() if cameraConnection then cameraConnection:Disconnect() end;local camera=workspace.CurrentCamera;if camera then cameraConnection=camera:GetPropertyChangedSignal('ViewportSize'):Connect(fit) end;fit() end
bind(workspace:GetPropertyChangedSignal('CurrentCamera'),watchCamera)
unloadHub=function(destroyMenu)
 if lifecycle.closed then return end
 lifecycle.closed=true;alive=false;autoEnabled=false;generation+=1
 -- Explicit teardown before menu destruction, even with deferred Roblox signals.
 for _,group in ipairs({connections,shopSubscriptions,roundSubscriptions,rowConnections,pickerConnections,catalogConnections}) do
  for _,c in pairs(group) do disconnect(c) end;table.clear(group)
 end
 if cameraConnection then disconnect(cameraConnection);cameraConnection=nil end
 for _,cleanup in ipairs(lifecycle.cleanups) do
  local ok,err=pcall(cleanup);if not ok then warn('[Kitty Hub X unload] '..tostring(err)) end
 end
 table.clear(lifecycle.cleanups)
 pcall(releaseEmpSetting)
 -- Destroy only our own objects, including any created before mark registration failed.
 for obj in pairs(lifecycle.owned) do
  if obj~=gui then pcall(function() obj:Destroy() end) end
 end
 table.clear(lifecycle.owned)
 -- Exact-name fallback for orphaned objects from prior versions.
 local guiNames={KittyOverlayLabel=true,KittyEMPMarker=true,KittySilenceLabel=true,KittyMafiaOverlay=true,KittyMafiaNotifications=true,KittyMafiaPublicVotes=true,KittyMafiaCursorLayer=true}
 for _,obj in ipairs(pg:GetDescendants()) do
  if guiNames[obj.Name] and (obj:IsA('BillboardGui') or obj:IsA('ScreenGui') or obj:IsA('Folder')) then pcall(function() obj:Destroy() end) end
 end
 for _,obj in ipairs(workspace:GetChildren()) do
  if obj.Name=='KittyMafiaLocalHighlights' and obj:IsA('Folder') then pcall(function() obj:Destroy() end) end
 end
 for _,root in ipairs({player.Character or workspace.CurrentCamera,workspace.CurrentCamera}) do
  if root then for _,obj in ipairs(root:GetDescendants()) do
   if obj.Name=='KittyMafiaFlashlightBoost' and obj:IsA('Light') then pcall(function() obj:Destroy() end) end
  end end
 end
 if destroyMenu then pcall(function() gui:Destroy() end) end
 print('[Kitty Hub X] Unloaded.')
end
gui.Destroying:Connect(function() unloadHub(false) end)
refreshPalette();selectTab('ESP');watchCamera()
) or ''
     raw=raw:gsub('[%.!]+
    local uid=msg.TextSource.UserId;local p=Players:GetPlayerByUserId(uid)
    if p and p.Character then notes.lastPublic[uid]={character=p.Character,time=os.clock()};if notes.scanPhase=='Discussion' then notes.speakers[uid]=true;notes.meetingMessages+=1 end;notes.flags[uid]=nil end
   end)
  end)
  if ok and conn then table.insert(notes.connections,conn) end
  configHooks.experimentalSilence={get=function() return notes.experimental end,apply=function(value) if type(value)=='boolean' then apply(value) end end}
 end
 do
  local stab=appearance.stab
  local c=card('ESP','Stab Confirmation (Experimental)','TESTING ONLY — speculative results can be incorrect.',112)
  local b
  local function apply(value)
   stab.experimental=value==true;table.clear(stab.testRoles)
   b.Text='Stab Confirmation: '..(stab.experimental and 'ON' or 'OFF')
   if stab.experimental and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
  end
  b=button(c,'Stab Confirmation: OFF',UDim2.fromOffset(12,57),UDim2.new(1,-24,0,32),function() apply(not stab.experimental) end)
  label(c,'Mafia (EXP) label; stab details in notifications.',UDim2.fromOffset(12,91),UDim2.new(1,-24,0,17),'muted',10)
  configHooks.experimentalStab={get=function() return stab.experimental end,apply=function(value) if type(value)=='boolean' then apply(value) end end}
 end
 local notificationCard=card('ESP','Ingame Notifications','',112)
 do
  local toggle,readout,fill,thumb
  local function render()
   toggle.Text='Notifications: '..(notices.enabled and 'ON' or 'OFF')
   readout.Text=string.format('%ds',notices.duration)
   local ratio=(notices.duration-2)/13;fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function apply(v,duration)
   if type(duration)=='number' and duration==duration then notices.duration=math.floor(math.clamp(duration,2,15)+.5) end
   if type(v)=='boolean' then
    notices.enabled=v
    if not v then notices:clear(false) end
    if v and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
   end
   render()
  end
  toggle=button(notificationCard,'Notifications: OFF',UDim2.fromOffset(12,36),UDim2.new(.5,-18,0,32),function() apply(not notices.enabled) end)
  label(notificationCard,'Duration',UDim2.new(.5,5,0,37),UDim2.new(.5,-65,0,20),'muted',12,true)
  readout=label(notificationCard,'',UDim2.new(1,-60,0,37),UDim2.fromOffset(48,20),'ink',12,true);readout.TextXAlignment=Enum.TextXAlignment.Right
  local track=frame(notificationCard,UDim2.new(.5,8,0,76),UDim2.new(.5,-25,0,8),'raised',4)
  fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(16,16),'accent',8);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.new(.5,0,0,64),Size=UDim2.new(.5,-8,0,32),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},notificationCard)
  local function change(x) if track.AbsoluteSize.X>0 then apply(nil,2+13*math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)) end end
  bind(hit.InputBegan,function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then appearance.drag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X) end end)
  configHooks.notifications={get=function() return {enabled=notices.enabled,duration=notices.duration} end,apply=function(data) if type(data)=='table' then apply(data.enabled,data.duration) end end}
  notices.refreshSetting=render;render()
 end
 do
  local notes=silenceNotes
  local function clear()
   notes.selfSilenced=false;notes.serial+=1;table.clear(notes.marked);table.clear(notes.samples);table.clear(notes.flags);table.clear(notes.speakers);notes.meetingMessages=0;notes.scanPhase=nil;notes.meetingAt=nil
  end
  -- Observe the same local system-message feed used by chatController.
  -- Personal notification only; no hidden relay or actor inference.
  task.spawn(function()
   local chatBound,roundBound=false,false
   while alive and not notes.closed and not (chatBound and roundBound) do
    if not chatBound then
     local ok,conn=pcall(function()
      return existingService('chatService').onSystemMessage:connect(function(message,body,source)
       if notes.closed or not alive then return end
       if notes.experimental and notes.scanPhase=='Discussion' and type(body)=='string' and body~='' and typeof(source)=='Instance' then
        local p=source:IsA('Player') and source or source:IsA('Model') and Players:GetPlayerFromCharacter(source) or nil
        if p and p.Character then notes.lastPublic[p.UserId]={character=p.Character,time=os.clock()};notes.speakers[p.UserId]=true;notes.meetingMessages+=1;notes.flags[p.UserId]=nil end
       end
       if body or type(message)~='string' then return end
       notices:witchDeparture(message)
       local plain=message:gsub('<[^>]->',''):gsub('’',"'"):lower()
       if not plain:find("the witch's hex has sealed your lips",1,true) then return end
       if not notes.selfSilenced then
        notes.selfSilenced=true;notes.serial+=1
        notices:push('self-silence:'..notes.serial,'WITCH SILENCE','You have been silenced until the next discussion.',rgb('C084FC'))
       end
      end)
     end)
     if ok and conn then if notes.closed or not alive then disconnect(conn);return end;table.insert(notes.connections,conn);chatBound=true end
    end
    if not roundBound then
     local pending={}
     local ok=pcall(function()
      local gs=existingService('gameService')
      notes.phase=gs.gamePhase:get();notes.started=gs.gameStarted:get()
      local phaseConn=gs.gamePhase:observe(function(phase)
       if notes.closed or not alive then return end
       local previous=notes.phase;notes.phase=phase
       if phase=='Night' and previous~=nil and previous~='Night' then clear() end
      end)
      assert(phaseConn,'No phase subscription');table.insert(pending,phaseConn)
      local roundConn=gs.gameStarted:observe(function(started)
       if notes.closed or not alive then return end
       local previous=notes.started;notes.started=started
       if previous==true and started~=true then clear();table.clear(notes.history);table.clear(notes.lastPublic) end
      end)
      assert(roundConn,'No round subscription');table.insert(pending,roundConn)
     end)
     if ok and alive and not notes.closed then
      for _,conn in ipairs(pending) do table.insert(notes.connections,conn) end
      roundBound=true;notes.phaseReady=true
     else for _,conn in ipairs(pending) do disconnect(conn) end end
    end
    if not (chatBound and roundBound) then task.wait(2) end
   end
  end)
  onUnload(function()
   notes.closed=true;table.clear(notes.marked);table.clear(notes.history);table.clear(notes.samples);table.clear(notes.lastPublic);table.clear(notes.flags);table.clear(notes.speakers)
   for _,conn in ipairs(notes.connections) do disconnect(conn) end
   table.clear(notes.connections)
  end)
 end

 local votesCard=card('ESP','Voting ESP (Experimental)','IN TESTING — native totals and marked pose estimates.',96)
 do
  local b
  b=button(votesCard,'Show Votes: OFF',UDim2.fromOffset(12,55),UDim2.new(1,-24,0,32),function()
   opts.votes=not opts.votes;b.Text='Show Votes'..(opts.votes and ': ON' or ': OFF')
   if opts.votes and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON' end
   sync()
  end)
  buttons.votes={b,'Show Votes'}
 end
 -- Independent label sizes; use existing UI input events, not a render loop.
 function appearance.addSlider(id,titleText,minValue,maxValue)
  minValue=minValue or 50;maxValue=maxValue or 150;appearance.ranges[id]={minValue,maxValue}
  local c=card('ESP',titleText,'',83)
  local readout=label(c,'',UDim2.new(1,-84,0,10),UDim2.fromOffset(68,22),'ink',12,true)
  readout.TextXAlignment=Enum.TextXAlignment.Right
  local track=frame(c,UDim2.fromOffset(16,50),UDim2.new(1,-32,0,8),'raised',4)
  local fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  local thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(16,16),'accent',8);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.fromOffset(8,38),Size=UDim2.new(1,-16,0,32),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},c)
  local function render()
   local ratio=(appearance[id]-minValue)/(maxValue-minValue)
   readout.Text=tostring(appearance[id])..'%';fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function change(x)
   if track.AbsoluteSize.X<=0 then return end
   local value=math.floor((minValue+math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)*(maxValue-minValue))/5+.5)*5
   if value==appearance[id] then return end
   appearance[id]=value;render();appearance.refresh()
  end
  appearance.sliders[id]=render;render()
  bind(hit.InputBegan,function(input)
   if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
    appearance.drag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X)
   end
  end)
 end
 appearance.addSlider('playerSize','Player ESP size')
 appearance.addSlider('medkitSize','Medkit ESP size')
 do
  local c=card('ESP','Nameplate boxes','',76)
  local b
  b=button(c,'Show boxes: ON',UDim2.fromOffset(12,36),UDim2.new(1,-24,0,32),function()
   opts.boxes=not opts.boxes;b.Text='Show boxes'..(opts.boxes and ': ON' or ': OFF');appearance.refresh()
  end)
  buttons.boxes={b,'Show boxes'}
 end
 function appearance.endDrag()
  if appearance.drag then appearance.drag=nil;scroll.ScrollingEnabled=true end
 end
 bind(UIS.InputChanged,function(input)
  local drag=appearance.drag
  if drag and (input==drag.input or (drag.input.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then drag.change(input.Position.X) end
 end)
 bind(UIS.InputEnded,function(input)
  local drag=appearance.drag
  if drag and (input==drag.input or input.UserInputType==Enum.UserInputType.MouseButton1) then appearance.endDrag() end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function() if not gui.Enabled then appearance.endDrag() end end)
 appearance.addSlider('playerFill','Player fill transparency',0,100)
 appearance.addSlider('medkitFill','Medkit fill transparency',0,100)
 -- ESP theme gallery: separate from main menu styling.
 do
  local c=card('ESP','ESP Themes','10 built-in presets - live preview - cosmetic only',370)
  local preview=new('Frame',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,0,94),BackgroundColor3=rgb('12131B'),BorderSizePixel=0},c);round(preview,9)
  local previewBorder=new('UIStroke',{Thickness=1,Color=rgb('AAAAAA'),ApplyStrokeMode=Enum.ApplyStrokeMode.Border},preview)
  local previewBanner=new('TextLabel',{Position=UDim2.fromOffset(9,5),Size=UDim2.new(1,-18,0,15),BackgroundTransparency=1,Text='',TextSize=11,TextColor3=rgb('FFFFFF'),Font=Enum.Font.GothamBold},preview)
  local samples={}
  for index,spec in ipairs({{'mafia','MAFIA'},{'veil','VEIL'},{'doctor','DOCTOR'},{'vigilante','VIGILANTE'},{'janitor','JANITOR'}}) do
   local key,name=spec[1],spec[2]
   local tile=new('Frame',{Position=UDim2.new((index-1)/5,9-(index-1)*3.6,0,26),Size=UDim2.new(.2,-6,0,57),BackgroundColor3=rgb('15151F'),BorderSizePixel=0},preview);round(tile,6)
   local stroke=new('UIStroke',{Thickness=1.5,Color=rgb('FFFFFF'),ApplyStrokeMode=Enum.ApplyStrokeMode.Border},tile)
   local playerLabel=new('TextLabel',{Position=UDim2.fromOffset(2,4),Size=UDim2.new(1,-4,0,24),Text='Player',TextSize=13,Font=Enum.Font.GothamBold,TextColor3=rgb('FFFFFF'),BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},tile)
   local roleLabel=new('TextLabel',{Position=UDim2.fromOffset(2,29),Size=UDim2.new(1,-4,0,20),Text=name,TextSize=10,Font=Enum.Font.GothamBold,TextColor3=rgb('FFFFFF'),BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},tile)
   samples[key]={tile=tile,stroke=stroke,playerLabel=playerLabel,roleLabel=roleLabel}
  end
  local chosen=label(c,'',UDim2.fromOffset(12,158),UDim2.new(1,-24,0,20),'ink',12,true)
  local themeButtons={}
  local function render()
   local t=appearance.getTheme()
   chosen.Text='Active: '..appearance.theme..'  /  custom HEX overrides take priority'
   preview.BackgroundColor3=rgb(t.deep);previewBorder.Color=rgb(t.colors.veil);previewBorder.Thickness=t.stroke
   previewBanner.Text=t.banner;previewBanner.TextColor3=rgb(t.ink);previewBanner.Font=t.font
   for key,item in pairs(samples) do
    local col=appearance.themeColor(key,rgb(appearance.roleDefaults[key]))
    item.tile.BackgroundColor3=col:Lerp(rgb(t.bg),.86);item.stroke.Color=col;item.stroke.Thickness=t.stroke;item.stroke.Transparency=t.alpha
    item.tile:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,t.radius)
    item.playerLabel.Font=t.font;item.playerLabel.TextColor3=rgb(t.ink);item.roleLabel.TextColor3=col
   end
   for name,b in pairs(themeButtons) do b.Text=(name==appearance.theme and '• ' or '')..name end
  end
  local function apply(name)
   if type(name)~='string' or not appearance.themes[name] then return end
   appearance.theme=name;render()
   if appearance.refreshRoleEditors then appearance.refreshRoleEditors() end
   appearance.refresh()
  end
  for index,name in ipairs(appearance.themeOrder) do
   local themeName=name;local column=(index-1)%2;local row=math.floor((index-1)/2)
   themeButtons[name]=button(c,name,UDim2.new(column*.5,12-column*8,0,185+row*33),UDim2.new(.5,-16,0,28),function() apply(themeName) end)
  end
  appearance.refreshThemePreview=render
  configHooks.espTheme={get=function() return appearance.theme end,apply=apply}
  render()
 end
 -- Role colors are presentation-only; keep base faction values for detection and priority.
 do
  local c=card('ESP','Role highlight colors','Custom HEX overrides themes; Reset restores active preset.',282)
  local editors={}
  local function refresh(key)
   local e=editors[key];if not e then return end
   local hex=appearance.roleColors[key] or appearance.themeDefault(key)
   e.input.Text='#'..hex;e.swatch.BackgroundColor3=rgb(hex)
  end
  local function apply(key,raw)
   local hex=type(raw)=='string' and raw:match('^%s*#?(%x%x%x%x%x%x)%s*$')
   if not hex then refresh(key);return end
   hex=hex:upper()
   appearance.roleColors[key]=hex;appearance.roleRGB[key]=rgb(hex)
   refresh(key);if appearance.refreshThemePreview then appearance.refreshThemePreview() end
  end
  local function reset(key)
   appearance.roleColors[key]=nil;appearance.roleRGB[key]=nil;refresh(key)
   if appearance.refreshThemePreview then appearance.refreshThemePreview() end
  end
  appearance.refreshRoleEditors=function() for key in pairs(editors) do refresh(key) end end
  for index,spec in ipairs({{'mafia','Mafia'},{'vigilante','Vigilante'},{'veil','Veil'},{'doctor','Doctor'},{'janitor','Janitor'}}) do
   local key,name=spec[1],spec[2];local y=64+(index-1)*35
   label(c,name,UDim2.fromOffset(12,y),UDim2.fromOffset(100,27),'ink',13,true)
   local swatch=new('Frame',{Position=UDim2.fromOffset(112,y+3),Size=UDim2.fromOffset(23,23),BorderSizePixel=0},c);round(swatch,5);outline(swatch)
   local input=new('TextBox',{Position=UDim2.fromOffset(142,y),Size=UDim2.new(1,-285,0,27),Text='',ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=13,BorderSizePixel=0},c);round(input,6);paint(input,'TextColor3','ink');paint(input,'BackgroundColor3','raised')
   editors[key]={input=input,swatch=swatch}
   button(c,'Apply',UDim2.new(1,-136,0,y),UDim2.fromOffset(58,27),function() apply(key,input.Text) end)
   button(c,'Reset',UDim2.new(1,-71,0,y),UDim2.fromOffset(59,27),function() reset(key) end)
   bind(input.FocusLost,function(enter) if enter then apply(key,input.Text) end end)
   refresh(key)
  end
  button(c,'Reset all role colors',UDim2.fromOffset(12,242),UDim2.new(1,-24,0,28),function()
   for key in pairs(appearance.roleDefaults) do reset(key) end
  end)
  configHooks.roleColors={get=function() return table.clone(appearance.roleColors) end,apply=function(data)
   if type(data)~='table' then return end
   for key,hex in pairs(appearance.roleDefaults) do
    reset(key)
    if type(data[key])=='string' then apply(key,data[key]) end
   end
  end}
 end
 -- Team channel evidence remains enabled; no separate UI switch.
 configHooks.esp={get=function() return {players=opts.players,medkits=opts.medkits,votes=opts.votes,boxes=opts.boxes,playerSize=appearance.playerSize,medkitSize=appearance.medkitSize,playerFill=appearance.playerFill,medkitFill=appearance.medkitFill} end,apply=function(data)
  if type(data)~='table' then return end
  for key,entry in pairs(buttons) do if type(data[key])=='boolean' then opts[key]=data[key];entry[1].Text=entry[2]..(opts[key] and ': ON' or ': OFF') end end
  for id,render in pairs(appearance.sliders) do
   local value=data[id]
   if value==nil and (id=='playerFill' or id=='medkitFill') and type(data.transparency)=='number' then value=data.transparency*100 end
   local bounds=appearance.ranges[id]
   if type(value)=='number' and value==value and value<math.huge and value>-math.huge then appearance[id]=math.floor(math.clamp(value,bounds[1],bounds[2])/5+.5)*5;render() end
  end
  sync();appearance.refresh()
 end}
 onUnload(function()
  opts.players=false;opts.medkits=false;opts.votes=false;notices.enabled=false;appearance.stab.experimental=false;table.clear(appearance.stab.testRoles)
  pcall(stop);pcall(function() notices:clear(true) end)
  if notices.layer then pcall(function() notices.layer:Destroy() end);notices.layer=nil;notices.holder=nil end
 end)
 sync()
end
setupOverlay()

local themeCard=card('Customize','Theme gallery','Select a preset. Black is the default.',235)
local themeButtons={};local refreshPalette
for i,name in ipairs(order) do local chosen=name;local col=(i-1)%3;local row=math.floor((i-1)/3)
 local b=button(themeCard,name,UDim2.new(col/3,12-col*4,0,60+row*33),UDim2.new(1/3,-16,0,28),function() theme=chosen;overrides={};refreshPalette() end);themeButtons[chosen]=b
 local sw=new('Frame',{Position=UDim2.fromOffset(6,9),Size=UDim2.fromOffset(10,10),BackgroundColor3=themes[chosen].accent,BorderSizePixel=0},b);round(sw,5)
end
local studio=card('Customize','Custom colors','Select a menu element and enter any six-digit HEX color.',250)
local roles={{'ink','Main text'},{'muted','Muted text'},{'accent','Accent'},{'shell','Window'},{'nav','Sidebar'},{'surface','Cards'},{'raised','Buttons'},{'selected','Selection'},{'line','Borders'}}
local selectedRole='ink';local roleButtons={}
local preview=new('Frame',{Position=UDim2.fromOffset(12,161),Size=UDim2.fromOffset(32,30),BorderSizePixel=0},studio);round(preview,6);outline(preview)
local input=new('TextBox',{Position=UDim2.fromOffset(52,161),Size=UDim2.new(1,-156,0,30),Text='',PlaceholderText='#RRGGBB',ClearTextOnFocus=false,Font=Enum.Font.Gotham,TextSize=13,BorderSizePixel=0},studio);round(input,7);paint(input,'BackgroundColor3','raised');paint(input,'TextColor3','ink');paint(input,'PlaceholderColor3','muted')
local status=label(studio,'',UDim2.fromOffset(12,195),UDim2.new(1,-24,0,20),'muted',11)
local function refreshEditor() local c=p[selectedRole];preview.BackgroundColor3=c;input.Text=string.format('#%02X%02X%02X',math.floor(c.R*255+.5),math.floor(c.G*255+.5),math.floor(c.B*255+.5));status.Text=overrides[selectedRole] and 'Custom color' or 'Preset color';for k,b in pairs(roleButtons) do b.BackgroundColor3=p[k==selectedRole and 'selected' or 'raised'] end end
for i,d in ipairs(roles) do local key,name=d[1],d[2];local col=(i-1)%3;local row=math.floor((i-1)/3);roleButtons[key]=button(studio,name,UDim2.new(col/3,12-col*4,0,60+row*32),UDim2.new(1/3,-16,0,27),function() selectedRole=key;refreshEditor() end) end
local function apply() local h=input.Text:match('^%s*#?(%x%x%x%x%x%x)%s*$');if not h then status.Text='Enter six HEX digits';return end;overrides[selectedRole]=rgb(h);refreshPalette() end
button(studio,'Apply',UDim2.new(1,-96,0,161),UDim2.fromOffset(84,30),apply);bind(input.FocusLost,function(enter) if enter then apply() end end)
button(studio,'Reset selected',UDim2.fromOffset(12,218),UDim2.new(.5,-17,0,25),function() overrides[selectedRole]=nil;refreshPalette() end)
button(studio,'Reset colors',UDim2.new(.5,5,0,218),UDim2.new(.5,-17,0,25),function() overrides={};refreshPalette() end)
do
 local c=card('Customize','Toggle accent color','Set the glow, border and active switch color.',152)
 local swatch=new('Frame',{Position=UDim2.fromOffset(12,62),Size=UDim2.fromOffset(32,30),BorderSizePixel=0},c);round(swatch,6);outline(swatch)
 local input=new('TextBox',{Position=UDim2.fromOffset(52,62),Size=UDim2.new(1,-206,0,30),Text='#'..switchStyle.hex,ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=14,BorderSizePixel=0},c);round(input,6);paint(input,'TextColor3','ink');paint(input,'BackgroundColor3','raised')
 local function apply(raw)
  local hex=type(raw)=='string' and raw:match('^%s*#?(%x%x%x%x%x%x)%s*$')
  if not hex then input.Text='#'..switchStyle.hex;return false end
  switchStyle.hex=hex:upper();input.Text='#'..switchStyle.hex;swatch.BackgroundColor3=rgb(switchStyle.hex)
  for obj,refresh in pairs(switchStyle.refreshers) do if obj.Parent then refresh() else switchStyle.refreshers[obj]=nil end end
  return true
 end
 button(c,'Apply',UDim2.new(1,-145,0,62),UDim2.fromOffset(62,30),function() apply(input.Text) end)
 button(c,'Reset',UDim2.new(1,-76,0,62),UDim2.fromOffset(64,30),function() apply('A879FF') end)
 for i,hex in ipairs({'A879FF','7254F3','FF78C8','59D7FF','65F5C0','FF596F','EFC86A','E8EDF5'}) do
  local b=new('TextButton',{Position=UDim2.new((i-1)/8,12-(i-1)*24/8,0,106),Size=UDim2.new(1/8,-8,0,28),Text='',BackgroundColor3=rgb(hex),BorderSizePixel=0},c);round(b,6)
  bind(b.Activated,function() apply(hex) end)
 end
 bind(input.FocusLost,function(enter) if enter then apply(input.Text) end end)
 configHooks.switchColor={get=function() return switchStyle.hex end,apply=apply}
 apply(switchStyle.hex)
end
local edge=card('Customize','Borders','Adjust menu outline thickness.',100)
local edgeLabel=label(edge,'1 px',UDim2.fromOffset(55,60),UDim2.fromOffset(80,27),'ink',12,true);edgeLabel.TextXAlignment=Enum.TextXAlignment.Center
local function edgeUpdate() for i=#strokes,1,-1 do local s=strokes[i];if s.Parent then s.Thickness=borderWidth;s.Enabled=borderWidth>0 else table.remove(strokes,i) end end;edgeLabel.Text=string.format('%g px',borderWidth) end
button(edge,'−',UDim2.fromOffset(12,60),UDim2.fromOffset(35,27),function() borderWidth=math.max(0,borderWidth-.5);edgeUpdate() end)
button(edge,'+',UDim2.fromOffset(143,60),UDim2.fromOffset(35,27),function() borderWidth=math.min(4,borderWidth+.5);edgeUpdate() end)
refreshPalette=function() p=table.clone(themes[theme]);for k,v in pairs(overrides) do p[k]=v end;for i=#paints,1,-1 do if not paints[i][1].Parent then table.remove(paints,i) end end;for _,d in ipairs(paints) do d[1][d[2]]=p[d[3]] end;for k,b in pairs(tabs) do b.BackgroundColor3=p[k==selected and 'selected' or 'nav'] end;for k,b in pairs(themeButtons) do b.BackgroundColor3=p[k==theme and 'selected' or 'raised'] end;badge.Text=(next(overrides) and 'CUSTOM' or theme:upper())..' / MAFIA';refreshEditor();if refreshInventoryColors then refreshInventoryColors() end end

-- Configuration profile: local file storage when available, JSON otherwise.
do
 local http=game:GetService('HttpService')
 local path='KittyVisionMafia.config.json'
 local autoload=false;local saved=nil;local autoButton;local busy=false;local sessionNewer=false
 local cfg=card('Config','Configuration','Save preferences and keybinds. Movement actions are never auto-armed.',135)
 local transfer=card('Config','Import / export','Copy or paste a JSON profile if local file storage is unavailable.',140)
 local text=new('TextBox',{Position=UDim2.fromOffset(12,57),Size=UDim2.new(1,-24,0,40),Text='',PlaceholderText='Profile JSON',ClearTextOnFocus=false,TextSize=12,Font=Enum.Font.Code,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},transfer)
 round(text,7);paint(text,'BackgroundColor3','raised');paint(text,'TextColor3','ink');paint(text,'PlaceholderColor3','muted')
 local message=label(cfg,'',UDim2.fromOffset(12,108),UDim2.new(1,-24,0,20),'muted',11)
 local function tell(t) if alive then message.Text=t end end
 local function updateAuto() autoButton.Text='Auto-load: '..(autoload and 'ON' or 'OFF') end
 local function snapshot()
  local colors={};for k,v in pairs(overrides) do colors[k]={v.R,v.G,v.B} end
  local data={version=1,autoload=autoload,appearance={theme=theme,colors=colors,border=borderWidth,zoom=zoom},settings={}}
  for k,hook in pairs(configHooks) do data.settings[k]=hook.get() end
  return data
 end
 local function decode(raw)
  if type(raw)~='string' or #raw>65536 then return nil end
  local ok,data=pcall(http.JSONDecode,http,raw)
  if ok and type(data)=='table' and data.version==1 and type(data.settings)=='table' then return data end
  return nil
 end
 local function readProfile()
  if type(readfile)~='function' then return nil end
  local ok,raw=pcall(readfile,path);return ok and decode(raw) or nil
 end
 local function persist(data)
  local ok,raw=pcall(http.JSONEncode,http,data)
  if not ok then tell('Could not encode configuration.');return false end
  saved=data;text.Text=raw;sessionNewer=true
  if type(writefile)~='function' then tell('Session saved. Copy JSON for future sessions.');return false end
  local written=pcall(writefile,path,raw)
  if not written then tell('File write failed. Copy JSON instead.');return false end
  if type(readfile)=='function' then
   local readOK,check=pcall(readfile,path)
   if not readOK or check~=raw then tell('Save could not be verified. Copy JSON.');return false end
   sessionNewer=false;tell('Configuration saved and verified.')
  else
   tell('File written; read-back unavailable. Copy JSON as backup.')
  end
  return true
 end
 local function applyProfile(data)
  if busy then return end;busy=true
  local errors=0;local a=data.appearance
  if type(a)=='table' then
   if type(a.theme)=='string' and themes[a.theme] then theme=a.theme end
   overrides={}
   if type(a.colors)=='table' then for k,v in pairs(a.colors) do if p[k] and type(v)=='table' and type(v[1])=='number' and type(v[2])=='number' and type(v[3])=='number' and v[1]==v[1] and v[2]==v[2] and v[3]==v[3] then overrides[k]=Color3.new(math.clamp(v[1],0,1),math.clamp(v[2],0,1),math.clamp(v[3],0,1)) end end end
   if type(a.border)=='number' and a.border==a.border then borderWidth=math.clamp(a.border,0,4) end
   if type(a.zoom)=='number' and a.zoom==a.zoom then zoom=math.clamp(a.zoom,.6,1.4) end
   refreshPalette();edgeUpdate();fit()
  end
  autoload=data.autoload==true;updateAuto()
  local done={};local failed={}
  local function loadSetting(k)
   if done[k] then return end;done[k]=true
   local hook=configHooks[k]
   if not alive or not hook or data.settings[k]==nil then return end
   local ok,result=pcall(hook.apply,data.settings[k])
   if not ok or result==false then
    errors+=1;table.insert(failed,k);warn('[Kitty Config] '..k..': '..tostring(result))
   end
  end
  -- Preserve dependency order, then restore any newly registered settings automatically.
  for _,k in ipairs({'movement','esp','identity','disguise','notifications','espTheme','roleColors','visualLighting','emp'}) do loadSetting(k) end
  local extra={}
  for k in pairs(configHooks) do if not done[k] then table.insert(extra,k) end end
  table.sort(extra)
  for _,k in ipairs(extra) do loadSetting(k) end
  busy=false;tell(errors==0 and 'Configuration loaded.' or ('Load failed: '..table.concat(failed,', ')))
 end
 button(cfg,'Save config',UDim2.fromOffset(12,56),UDim2.new(1/3,-12,0,34),function() if not busy then persist(snapshot()) end end)
 button(cfg,'Load config',UDim2.new(1/3,4,0,56),UDim2.new(1/3,-12,0,34),function() local data=(sessionNewer and saved) or readProfile() or saved;if data then applyProfile(data) else tell('No saved configuration.') end end)
 autoButton=button(cfg,'Auto-load: OFF',UDim2.new(2/3,-4,0,56),UDim2.new(1/3,-8,0,34),function()
  if busy then return end;autoload=not autoload;updateAuto();local data=(sessionNewer and saved) or readProfile() or saved or snapshot();data.autoload=autoload;persist(data)
 end)
 button(transfer,'Export JSON',UDim2.fromOffset(12,103),UDim2.new(.5,-18,0,27),function() local ok,raw=pcall(http.JSONEncode,http,snapshot());if ok then text.Text=raw;tell('JSON ready to copy.') end end)
 button(transfer,'Import JSON',UDim2.new(.5,6,0,103),UDim2.new(.5,-18,0,27),function() local data=decode(text.Text);if data then applyProfile(data) else tell('Invalid configuration JSON.') end end)
 saved=readProfile()
 if saved then autoload=saved.autoload==true;updateAuto();if autoload then task.defer(function() if alive then applyProfile(saved) end end) end
 elseif type(writefile)~='function' or type(readfile)~='function' then tell('Local storage unavailable; use JSON import/export.') end
end
-- Local reference snapshot: roles and perksConfig, 2026-12-07.
do
 local encyclopedia=game:GetService('HttpService'):JSONDecode([===[{"Roles":[{"id":"civilian","name":"Civilian","description":"Trust is a death sentence. Unmask the liars and vote out every member of the Mafia to secure a Town victory.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Do not guess out loud without a reason.","Discussion":"Say what you saw and where you saw it.","Night":"You have no power tonight. Stay near other people and watch who walks off alone.","Day":"Look at the body and remember where it was.","Voting":"Vote for the person you have a reason to doubt."}},{"id":"detainer","name":"Detainer","description":"Caged souls tell no lies. Lock a suspect away each night to isolate threats and help the Town purge the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Locking up an innocent helps the Mafia.","Discussion":"Press {detain} on your suspect. They spend tonight in your cell.","Night":"If you locked someone up, they are in your cell. Question them. They cannot act or be killed.","Day":"Watch the room. You pick who to lock up in the discussion.","Voting":"Vote for whoever would not explain themselves."}},{"id":"detective","name":"Detective","description":"Shadows leave scars. Scan the footprints of the players to expose their location and guarantee a Town victory.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"If the Mafia learn what you are, you are next.","Discussion":"Say what you found. Do not say that you are the Detective.","Night":"Press {investigate} for night vision. Hold {scan} on fresh footprints to see who made them.","Day":"Your tools only work at night. Remember whose tracks you followed.","Voting":"Vote for the name your scanner gave you."}},{"id":"doctor","name":"Doctor","description":"Defy the grave. Stitch the wounded back together to keep your allies alive and outnumber the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"A hurt stranger can be bait.","Discussion":"If you saved someone, think hard before you say so.","Night":"Press {heal} on a downed player to revive them. One revive a night, but cures are unlimited.","Day":"Say nothing about who you saved yet. It marks you both.","Voting":"Vote with the people you know are real."}},{"id":"jester","name":"Jester","description":"Paint a target on your back. Trick the Town into executing you at the voting phase to claim a solo victory from beyond the grave.","category":"Neutral","seasonal":false,"guide":{"objective":"Get the Town to vote you out. That is the whole job.","warning":"Do not get killed at night. That is a loss.","Discussion":"Argue badly on purpose. Make them want you gone.","Night":"Do something odd where people can see you.","Day":"Act guilty. You want them to pick you.","Voting":"Get them to vote you out. That is a win."}},{"id":"mafia","name":"Mafia","description":"Hunt in silence. Blend with the sheep, then extinguish every last Town member until the night belongs entirely to you.","category":"Mafia","seasonal":false,"guide":{"objective":"Kill someone each night until your side has the numbers.","warning":"Kill someone every night.","Discussion":"Give a normal answer. Do not defend your partners too hard.","Night":"Press {shoot} to shoot or {stab} to stab. Press {emp} to cut the lights. If nobody kills for two nights, one of you dies instead.","Day":"Act like everyone else. Look at the body.","Voting":"Vote with the crowd, not against it."}},{"id":"vigilante","name":"Vigilante","description":"Rogue justice. Execute who you believe is Mafia to save the Town, but a mistaken shot will cost your own life.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Only shoot when you are sure.","Discussion":"Press {shoot} to fire once. Everyone sees who fired. Hitting Town or the Jester kills you.","Night":"Your gun only works in the discussion. Tonight, watch who acts suspicious.","Day":"Look for a reason before you use your shot.","Voting":"Voting is safer than shooting. Use it."}},{"id":"witch","name":"Witch","description":"Weave a hex. Silence a player's voice each night to dismantle the Town and ensure you and the Mafia win.","category":"Mafia","seasonal":false,"guide":{"objective":"Kill someone each night until your side has the numbers.","warning":"A silenced player still points fingers.","Discussion":"Blend in. Nobody knows the Witch is here.","Night":"Press {silence} to shut someone up until the next night. Press {emp} to cut the lights.","Day":"Your target cannot speak. Let them look guilty.","Voting":"Vote with the Mafia, but not too obviously."}},{"id":"judge","name":"Judge","description":"The final arbiter. Every ballot is laid bare before you. Break voting ties to force executions and cleanse the Town of the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Save your call for a real tie.","Discussion":"Stay quiet about being the Judge until you need to be.","Night":"You have no power tonight. Keep track of who talks to who.","Day":"Watch the room. You may have to settle the vote.","Voting":"You can see every vote as it is cast. If the vote ties, press {verdict} to break it."}},{"id":"suppressor","name":"Suppressor","description":"Cut the strings. Strip a player's right to vote during trials in order to swing the ballots in favour of the Town.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Block the wrong person and you silence your own side.","Discussion":"Press {suppress} to stop one person voting today.","Night":"You have no power tonight. Work out whose vote you want gone.","Day":"Pick the person whose vote you trust least.","Voting":"One blocked vote can change the whole result."}},{"id":"bodyguard","name":"Bodyguard","description":"Bound by blood. Protect your assigned target at all costs; if they die, you perish. Keep them breathing to win with your team, albeit the Mafia or the Town.","category":"Dynamic","seasonal":false,"guide":{"objective":"You win with the player you guard. If they die, you die.","warning":"You die when they die.","Discussion":"Do not say who you are guarding.","Night":"Stay close to the player you guard.","Day":"Keep them alive and keep them calm.","Voting":"Vote to protect them."}},{"id":"phantom","name":"Phantom","description":"Arbiter of the dying. When blood is spilled, reap the soul to grow stronger or spare the body to bind it to you. Survive with two souls or a spared player still breathing.","category":"Neutral","seasonal":true,"guide":{"objective":"Reap two souls, or keep someone you spared alive. And survive.","warning":"Invisibility creeps back slowly. A reaped soul refills it at once.","Discussion":"You can be voted out. Keep suspicion off you and off anyone you spared.","Night":"When blood is spilled, hold {kill} on the body to reap it or press {save} to spare it. {invisible} vanishes, and doors won't stop you. The bar creeps back slowly; a reap refills it.","Day":"Every reap is announced. Act like you were never there.","Voting":"Vote to keep yourself and your Haunted alive."}},{"id":"snowspirit","name":"Snow Spirit","description":"An icy gaze. Numb the abilities of those around you from the shadows. Outlast the frost and survive until the very end to win.","category":"Neutral","seasonal":true,"guide":{"objective":"Freeze the ones who would act, and outlast everyone.","warning":"Freezing lasts one day only.","Discussion":"Let the frozen one struggle to explain.","Night":"Press {freeze} to freeze someone's power for the next day.","Day":"Your target cannot use their ability.","Voting":"Vote to keep yourself alive."}},{"id":"saboteur","name":"Saboteur","description":"Feed the paranoia. Seal doors, closets and lockers to cage them where they stand, and litter the floor with traps. Every door you lock drives the Veil's corruption deeper.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Every door you lock can be unlocked again.","Discussion":"Blame the locked doors on somebody else.","Night":"Press {lock} on doors to lock them. Every lock fills your bar.","Day":"Your locks stay shut. The Janitor can only undo them at night.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"janitor","name":"Janitor","description":"Clean up the carnage. Wipe away the wreckage left behind by the Saboteur and protect them; survive with the Town to win.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Cleaning takes time. Do not get caught doing it.","Discussion":"Say where you saw the mess. Do not say that you are the Janitor.","Night":"Press {cleanup} on locked doors, traps and gas to clear them away.","Day":"Your tools only work at night. Remember where the mess is.","Voting":"Vote for whoever was near what you cleaned."}},{"id":"harbinger","name":"Harbinger","description":"Herald of what is coming. Call a player's role aloud before the Town. Call it truly and the sky strikes them down. Call it falsely and it takes you instead.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Only call a role you are sure of.","Discussion":"Press {guess} to call a player's role. Right kills them, wrong kills you.","Night":"Your omen only works in the discussion. Tonight, work out who is what.","Day":"Listen for someone claiming a role. Get people to say what they are.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"mirage","name":"Mirage","description":"No blade, no poison. Only dread. Haunt the Town night after night and let a rising Terror pull their minds apart while your hands stay clean.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"You cannot kill. Do not get cornered.","Discussion":"Agree with whoever you haunted. It makes them worse.","Night":"Press {haunt} to haunt someone. You never need a weapon.","Day":"Your target sees things. Let them sound mad.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"poisoner","name":"Poisoner","description":"Patience kills slower. Draw a toxin from the Veil's power, detonate it into a lingering gas, and let anyone who stays inside rot. Stepping out slows the rot. It never undoes it.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Your own gas will kill you too.","Discussion":"Say you were nowhere near the gas.","Night":"Press {use} to drop the potion, then {use} again to set it off.","Day":"Gas keeps working after people walk out of it.","Voting":"Keep the bar climbing. The vote matters less to you."}}],"Perks":[{"name":"Cheap Trick","description":"Stage an attack on yourself to sell your innocence.\n\n    - Once per game, shared between the stab and shot choices.\n    - Uses the Mafia's attack for the night and puts you into the normal wounded state.\n    - A Doctor must save you before you bleed out.\n    - PC: tap the perk key or card to get stabbed; hold for 0.6 seconds to automatically get shot.\n    - Console: tap D-pad Down to get stabbed; hold for 0.6 seconds to automatically get shot.\n    - Mobile: use the separate stab and shot buttons on the left.\n    - Works for Mafia and Witch. Unavailable while detained.","image":"rbxassetid://128726172764892","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"Stage an attack on yourself to sell your innocence."},{"name":"The Boogeyman","description":"You slip from one hiding place into another.\n\n    - While hidden in a locker, look at another one and activate to blink into it.\n    - Once per night.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://122565116012829","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"You slip from one hiding place into another."},{"name":"Hardened Vitality","description":"Your body resists collapse against all odds.\n\n    - You survive longer while wounded before dying.\n    - Gives the Doctor more time to save you.","image":"rbxassetid://104313089589843","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your body resists collapse against all odds.","cardText":"A stubborn heart takes its time."},{"name":"Stronger Flashlight","description":"Your light cuts deeper into the dark.\n\n    - Flashlight beam strength increased by 66%.","image":"rbxassetid://100631285673187","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your light cuts deeper into the dark."},{"name":"Paranoia","description":"Your senses sharpen around the fallen.\n\n    - Heartbeats pound when a corpse or wounded player is near.\n    - Helps you locate dead and dying bodies.","image":"rbxassetid://132925575925070","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Your senses sharpen around the fallen."},{"name":"Adapted Eyesight","description":"Your eyes strain to pierce the dark.\n\n    - Activate at night for a short burst of night vision that even an EMP cannot blind.\n    - Your sight turns blurred and noisy while it lasts.\n    - The Mafia see your eyes glow bright green. Once per night.","image":"rbxassetid://112951184726183","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"Your eyes strain to pierce the dark."},{"name":"SOS","description":"Your desperate call alerts your saviors.\n\n    - When attacked, a signal appears over your wounded body.\n    - Visible to the Doctor, giving them a chance to save you.","image":"rbxassetid://132025110975121","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Your desperate call alerts your saviors."},{"name":"Paramedic","description":"Your care keeps allies clinging to life.\n\n    - Aim at a wounded player and activate to stabilize them.\n    - Extends their wounded state by 4 seconds.\n    - Only one Paramedic can stabilize each wounded player.","image":"rbxassetid://93010464314432","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your care keeps allies clinging to life."},{"name":"Reverberate","description":"The walls whisper back everything that moves.\n\n    - After hiding in a locker for 10 seconds, nearby players are slowly revealed through walls.\n    - Reaches 40 studs and lingers on the dead.","image":"rbxassetid://82067217636166","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"The walls whisper back everything that moves."},{"name":"Solitary Thoughts","description":"In perfect isolation, your mind reaches out.\n\n    - After 15 seconds completely alone, you enter Solitude.\n    - In Solitude, every player is slowly revealed through walls.\n    - Ends when anyone comes close or into view.","image":"rbxassetid://94507805686210","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"In perfect isolation, your mind reaches out."},{"name":"Beneath the Radar","description":"You slip beneath every watchful eye.\n\n    - Attempts to reveal your location to the Mafia are blocked.\n    - You are notified each time an attempt is blocked.","image":"rbxassetid://113090549517367","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"You slip beneath every watchful eye."},{"name":"Silencer","description":"Your firearm strikes with deadly silence.\n\n    - Gunshots are suppressed, quiet and show no screen flash to others.\n    - Your target stays downed for longer. Does not stack with the victim's Hardened Vitality.\n\n    For witch:\n    - Players you silence can still type, but their messages are silently dropped and never reach anyone.","image":"rbxassetid://93580669119751","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your firearm strikes with deadly silence."},{"name":"Deception","description":"Your enemies hear danger where there is none.\n\n    - Activate to play a fake gunshot away from all Mafia, drawing attention elsewhere.\n    - Twice per night per Mafia member.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://78619492284167","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your enemies hear danger where there is none."},{"name":"Bloodlust","description":"Your hunger for blood fuels deadly precision.\n\n    - Knife attacks kill instantly, skipping the wounded phase.\n    - Your stabs are louder and unmistakable.\n    - Shared cooldown: once anyone's Bloodlust stab kills instantly, stabs wound normally for the next two nights.\n\n    For witch:\n    - You may silence two different players each night instead of one.","image":"rbxassetid://81464163936517","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"Your hunger for blood fuels deadly precision."},{"name":"Advanced EMP Device","description":"Overclock the syndicate's EMP.\n\n    - Every Mafia member carries an EMP that cuts every flashlight on the map, twice per night, shared across the team.\n    - With this perk equipped, the blackouts you set off last 5 seconds instead of 3.5.\n\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://131701719312543","category":"Mafia","rarity":"Enhanced","vaulted":false,"classic":"Plunge the night into darkness.\n\n    - Activate to disable every flashlight on the map for 5 seconds.\n    - Twice per night, shared across the Mafia.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","shortDescription":"Overclock the syndicate's EMP."},{"name":"Dead Hard","description":"Activatable Perk. You can take a beating.\n\n    - Once per night, tap into your adrenaline bank to avoid damage.\n    - Activate to gain Endurance for the next 0.5 seconds: one hit that would drop you is shrugged off entirely.\n    - Tanking a hit sets off the endurance glow and a burst of speed, as tradition demands.\n    - Yes, this is from the wrong game. No, we are not adding hooks.\n\n    \"I swear he could dodge bullets.\" - Unknown, Notebook","image":"rbxassetid://87017471181854","category":"Town","rarity":"Elite","vaulted":true,"shortDescription":"Activatable Perk. You can take a beating."},{"name":"Hard Edit","description":"Passive. Your shot deserves an audience.\n\n    - Massively boosts your chances of rolling Vigilante.\n    - As the Vigilante, your shot becomes a 15 second edit on everyone's screen. Phonk, speed ramps, whip pans, the works.\n    - The bullet lands on the beat drop. Obviously.\n    - Not the Vigilante? It does nothing. Skill issue.\n\n    \"bro really thought nobody was watching\" - the comments","image":"rbxassetid://103885420338045","category":"Town","rarity":"Elite","vaulted":true,"shortDescription":"Passive. Your shot deserves an audience."},{"name":"Death Marked","description":"Once chosen, your prey has nowhere to hide.\n\n    - Aim at a player and activate to mark them. Once per night.\n    - Marked players stay highlighted to evil players through walls.\n    - Marked players can be shot inside lockers.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://85377680110385","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"Once chosen, your prey has nowhere to hide."},{"name":"Quick Draw","description":"Your shots come faster than they expect.\n\n    - Your gun fires almost the instant you draw it.\n    - 1 in 6 chance to misfire. A misfire costs nothing: line up the shot again.\n\n    For witch:\n    - Your silence has unlimited range, but a 1 in 6 chance to fail.","image":"rbxassetid://81279842689306","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your shots come faster than they expect."},{"name":"Without a Trace","description":"Your actions leave no evidence behind.\n\n    - Victims' corpses turn pitch black, unidentifiable and impossible to report.\n    - They leave no corpse outline, even to the Detective.\n    - While active, you leave no footprints or handprints.\n\n    For witch:\n    - Activate to wipe ALL footprints and handprints (from every role) within 50 studs. Once per night.","image":"rbxassetid://136453229089706","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your actions leave no evidence behind."},{"name":"Identity Fraud","description":"You wear your victims like a mask.\n\n    - Once per match, activate near the corpse of someone you killed.\n    - You take their appearance and name; the body wears your old face.\n\n    For witch:\n    - Activate during the day to permanently become a regular Mafia (you gain the kill kit and lose your silence). Once per match.","image":"rbxassetid://126410490636086","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"You wear your victims like a mask."},{"name":"[REDACTED]","description":"Your identity is struck from the record.\n\n    - Activate at night to hide yourself behind a glitched black box until morning.\n    - Once per night, for every Mafia member who has it.\n\n    For witch:\n    - Players you silence are censored: their head is hidden so they cannot even nod during the discussion. Expires at night.","image":"rbxassetid://113329104670705","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"Your identity is struck from the record."},{"name":"Survivor's Surge","description":"Adrenaline floods your veins.\n\n    - When wounded, you stay upright in a faster hurting walk instead of crawling.\n    - A pulsing red aura marks your struggle to everyone around you.\n    - But your body gives out a few seconds sooner.","image":"rbxassetid://135717947285626","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Adrenaline floods your veins."},{"name":"All Seeing Eye","description":"The dark hides nothing from your gaze.\n\n    - Once per night, send out a pulse that reveals every player within 200 studs for 12 seconds.\n    - Revealed players can be shot inside lockers.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://94124941688185","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"The dark hides nothing from your gaze."},{"name":"Parting Dread","description":"Your last breath leaves fear behind.\n\n    - When you die, living players within 24 studs rise to at least 65% Terror.\n    - At the table, only your five nearest living neighbors are affected, at 55% Terror.\n    - Your kin in the Veil are spared.\n    - Higher Terror is preserved. A Doctor can calm the fear.\n    - The Terror feeds the Veil's Corruption as usual.","image":"rbxassetid://84221439378931","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"Your last breath leaves fear behind."},{"name":"Communion","description":"You are given, so that you may give.\n\n    - Aim at a living member of the Veil and activate to channel your power into them.\n    - Two of your charges become one of theirs. The Veil taxes every gift.\n    - Give as often as you can afford. You cannot channel into yourself.","image":"rbxassetid://89537488942891","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"You are given, so that you may give."},{"name":"I, Puppeteer","description":"Their strings were always yours to pull.\n\n    - Activate, then press a player to seize their body for 10 seconds.\n    - You walk as them and wield their light; they can only watch.\n    - Their perks and abilities stay beyond your reach.\n    - Kin revealed when the Veil parts cannot be seized.\n    - They can fight the strings: every mark they time cleanly cuts up to a second off your hold.\n    - Once per night.","image":"rbxassetid://89115093554827","category":"Veil","rarity":"Elite","vaulted":false,"shortDescription":"Their strings were always yours to pull."},{"name":"Pallbearer","description":"No mantle of the Congregation is buried with its bearer.\n\n    - When a Veil member dies or leaves, their role lies unclaimed.\n    - Activate at night to open the list of unclaimed mantles and take one as your own.\n    - Your old role is abandoned forever; there is no switching back.\n    - A mantle whose bearer still lives cannot be claimed.","image":"rbxassetid://120568478447659","category":"Veil","rarity":"Enhanced","vaulted":false,"shortDescription":"No mantle of the Congregation is buried with its bearer.","cardText":"The mask outlives the mourner."},{"name":"Minigun","description":"A perfectly balanced addition to the Congregation's toolkit.\n\n    - Activate to exchange your flashlight for a minigun. Activate again to put it away.\n    - Hold LMB to spin up and fire. Anyone hit dies instantly, with no wounded phase.\n    - Clearly audible across the entire map, which is a fair and proportionate drawback.\n    - The community said the Veil \"might as well have a minigun\". We listened. You're welcome.","image":"rbxassetid://139262800101880","category":"Veil","rarity":"Elite","vaulted":true,"shortDescription":"A perfectly balanced addition to the Congregation's toolkit."},{"name":"Perception","description":"At night, nearby sounds leave a trace.\n\n    - Rings mark where gunshots, stabs and other sounds came from.\n    - Sounds behind you appear at the edge of the screen.\n    - Only sounds within 60 studs leave a mark.\n    - Steady background noise leaves no trace.","image":"rbxassetid://102931477079177","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"At night, nearby sounds leave a trace."},{"name":"Sixth Sense","description":"A psychic echo answers every kill.\n\n    - When you kill a player, their true role is whispered only to the Mafia.\n    - The reveal appears in the syndicate (Mafia) chat, seen by no one else.\n\n    For witch:\n    - Activate on a teammate to grant THEM Sixth Sense for the night (their kills reveal roles to the Mafia).","image":"rbxassetid://115878581414712","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"A psychic echo answers every kill."},{"name":"Face Value","description":"Even in death, no secrets remain.\n\n    - On death, a blue flame over your corpse reveals your name and role to all.","image":"rbxassetid://124758019727020","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"Even in death, no secrets remain."},{"name":"Strange Encounters","description":"A presence lingers just beyond the dark.\n\n    - At night, players you can directly see within 75 studs are scanned and outlined in gold.\n    - At the table, you know who you previously saw.","image":"rbxassetid://129592983718085","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"A presence lingers just beyond the dark."},{"name":"Sinking Ship","description":"If you go down, you do not go down alone.\n\n    - A Doctor who pulls you off the ground dies where they kneel.\n    - You die with them, instantly, before the revive ever lands.\n    - Poison and terror can still be treated safely.","image":"rbxassetid://109478461857693","category":"Veil","rarity":"Enhanced","vaulted":false,"shortDescription":"If you go down, you do not go down alone."},{"name":"Last Rites","description":"Every death in the Congregation is owed back to you.\n\n    - Each Veil member who dies, by any means, grants you a surge of bonus power charges.\n    - On top of the charge every death already feeds the Veil.","image":"rbxassetid://140095347484306","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"Every death in the Congregation is owed back to you."},{"name":"No Rest For The Damned","description":"Death cannot dismiss you from the Congregation.\n\n    - When you die, your voice still carries to the Veil, marked [DEAD].\n    - You keep reading the main channel, but you can never speak in it.\n    - You may only spectate your surviving kin.","image":"rbxassetid://129980540151183","category":"Veil","rarity":"Elite","vaulted":false,"shortDescription":"Death cannot dismiss you from the Congregation."}]}]===])
 -- Public perk definitions only; no player inventory reads.
 local function perkIntro(description)
  if type(description)~='string' then return nil end
  local line=description:match('^%s*([^\r\n]+)')
  return line and line:gsub('%s+$','') or nil
 end
 local nativeConfig,nativeUI
 pcall(function() nativeConfig=require(RS.shared.configurations.perksConfig) end)
 pcall(function() nativeUI=require(RS.client.reactScreens.NoirApp.PerksUI) end)
 local excludedPerkIds={noscoper=true,sovietEmp=true,eagle500kg=true}
 local excludedPerkNames={['xXx_N0SC0P3R_xXx']=true,['Soviet EMP']=true,['Eagle 500KG']=true}
 local byName={}
 for _,entry in ipairs(encyclopedia.Perks) do byName[entry.name]=entry end
 if type(nativeConfig)=='table' and type(nativeConfig.perks)=='table' then
  for id,definition in pairs(nativeConfig.perks) do
   if not excludedPerkIds[id] and type(definition)=='table' and type(definition.perkName)=='string' and not excludedPerkNames[definition.perkName] and type(definition.description)=='string' then
    local entry=byName[definition.perkName]
    if not entry then
     entry={name=definition.perkName};table.insert(encyclopedia.Perks,entry);byName[entry.name]=entry
    end
    entry.id=id
    entry.description=definition.description:gsub('%s+$','')
    entry.shortDescription=perkIntro(entry.description)
    entry.image=definition.image or entry.image
    entry.rarity=definition.rarity or entry.rarity
    entry.category=definition.category or (definition.positive and 'Town' or 'Mafia')
    entry.vaulted=definition.vaulted==true
    if type(definition.classic)=='table' and type(definition.classic.description)=='string' then
     entry.classic=definition.classic.description:gsub('%s+$','')
    end
   end
  end
 end
 for _,entry in ipairs(encyclopedia.Perks) do
  entry.shortDescription=entry.shortDescription or perkIntro(entry.description) or ''
  if entry.id and type(nativeUI)=='table' then
   pcall(function()
    local image=nativeUI.getCardImage(entry.id)
    if type(image)=='string' and image~='' then
     local offset,rect=Vector2.zero,Vector2.zero
     if type(nativeUI.CardImages)=='table' and nativeUI.CardImages[entry.id]~=nil then
      offset=nativeUI.cardArtOffset(entry.id)
      rect=nativeUI.CardArtRectSize
     end
     entry.cardImage=image;entry.cardOffset=offset;entry.cardRect=rect
    end
   end)
  end
 end
 local ts=game:GetService('TextService')
 local factionTint={Town=rgb('44DD77'),Mafia=rgb('FF5555'),Veil=rgb('FFDD00'),Neutral=rgb('BB77FF'),Dynamic=rgb('AAAAAA')}
 -- Concise summaries derived from each role's original guide and description.
 local summaries={
  civilian="Observe suspicious behavior, share evidence and vote out the Mafia. You have no special night ability.",
  detainer="Choose a suspect during discussion to lock up for the night. They cannot act or be killed while detained.",
  detective="Use night vision and scan fresh footprints at night to identify who left them. Share your findings with Town.",
  doctor="Revive one downed player per night and cure harmful conditions. Keep Town members alive.",
  jester="Convince the Town to execute you by voting. Being killed at night does not win the game.",
  mafia="Shoot or stab players at night and use EMP to cut the lights. Eliminate Town until your team has the numbers.",
  vigilante="Shoot one suspect during discussion. Killing a Town member or Jester costs you your own life.",
  witch="Silence a player at night until the next night. Use EMP and help the Mafia win.",
  judge="See the live vote totals during voting and break a tie with your verdict.",
  suppressor="During discussion, block a chosen player's vote for that day.",
  bodyguard="Protect your assigned player. You win with their team and die if they die.",
  phantom="Reap two souls or keep a spared player alive, then survive. Use invisibility to move undetected.",
  snowspirit="Freeze a player's ability for the next day and survive until the end.",
  saboteur="Lock doors, closets and lockers and place traps at night to build the Veil's corruption.",
  janitor="Clear locked doors, traps and gas at night. Undo the Saboteur's work and help Town win.",
  harbinger="During discussion, guess another player's role. A correct guess kills them; an incorrect one kills you.",
  mirage="Haunt players at night to raise Terror and fill the Veil's corruption bar. You cannot kill directly.",
  poisoner="Place a potion and detonate it into lingering poisonous gas. Build the Veil's corruption; your gas can hurt you too."
 }
 local function guideText(entry)
  local summary=summaries[entry.id]
  if not summary then return '' end
  local sections={'IN-GAME SUMMARY\n'..summary}
  local g=entry.guide
  local function readable(value)
   return (value:gsub('{([%w_]+)}',function(action) return action:sub(1,1):upper()..action:sub(2) end))
  end
  if type(g)=='table' then
   if type(g.Day)=='string' and g.Day~='' then
    local day={'DAY SUMMARY',readable(g.Day)}
    if type(g.Discussion)=='string' and g.Discussion~='' then day[#day+1]='Discussion: '..readable(g.Discussion) end
    if type(g.Voting)=='string' and g.Voting~='' then day[#day+1]='Voting: '..readable(g.Voting) end
    sections[#sections+1]=table.concat(day,'\n')
   end
   if type(g.Night)=='string' and g.Night~='' then sections[#sections+1]='NIGHT SUMMARY\n'..readable(g.Night) end
  end
  return table.concat(sections,'\n\n')
 end
 local function entryText(entry,classic)
  local desc=classic and entry.classic or entry.description
  if entry.shortDescription and not classic then
   local intro=desc:match('^[^\n]+')
   local body=entry.shortDescription==intro and desc:sub(#intro+1):gsub('^%s+','') or desc
   local caption=entry.cardText and ('PRINTED CARD CAPTION\n'..entry.cardText..'\n\n') or ''
   return caption..'CONFIGURATION CAPTION\n'..entry.shortDescription..'\n\nPERK DETAILS\n'..body
  end
  local guide=guideText(entry)
  return guide~='' and (guide..'\n\nROLE DESCRIPTION\n'..desc) or desc
 end
 local function plain(entry,classic)
  return entry.name..(classic and ' (Classic): ' or ': ')..entryText(entry,classic)
 end
 local function copyText(value)
  local fn=type(setclipboard)=='function' and setclipboard or (type(toclipboard)=='function' and toclipboard)
  if not fn then return false end
  return pcall(fn,value)
 end
 local function make(tab)
  local entries=encyclopedia[tab]
  table.sort(entries,function(a,b) return a.name:lower()<b.name:lower() end)
  local c=card(tab,tab..' encyclopedia',tab=='Roles' and 'Role summary, day and night guidance, and original description.' or 'Search perk captions, details, factions and rarity.',440)
  local search=new('TextBox',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,0,31),Text='',PlaceholderText='Search '..tab:lower()..'...',ClearTextOnFocus=false,TextSize=14,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},c);round(search,7);paint(search,'BackgroundColor3','raised');paint(search,'TextColor3','ink');paint(search,'PlaceholderColor3','muted')
  new('UIPadding',{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},search)
  local filters=tab=='Roles' and {'All','Town','Mafia','Veil','Neutral','Dynamic'} or {'All','Town','Mafia','Veil','Vaulted'}
  local chosenFilter='All';local filterButtons={}
  local left=frame(c,UDim2.fromOffset(12,134),UDim2.new(.41,-15,0,265),'nav',8)
  local list=new('ScrollingFrame',{Position=UDim2.fromOffset(5,5),Size=UDim2.new(1,-10,1,-10),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,0),Active=true},left);paint(list,'ScrollBarImageColor3','accent')
  local right=frame(c,UDim2.new(.41,4,0,134),UDim2.new(.59,-16,0,265),'nav',8)
  local heading=label(right,'Select an entry',UDim2.fromOffset(11,6),UDim2.new(1,-55,0,22),'ink',15,true)
  local meta=label(right,'',UDim2.fromOffset(11,30),UDim2.new(1,-20,0,18),'muted',11)
  local detailScroll=new('ScrollingFrame',{Position=UDim2.fromOffset(9,53),Size=UDim2.new(1,-18,1,-64),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.fromOffset(0,0),ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,Active=true},right);paint(detailScroll,'ScrollBarImageColor3','accent')
  local detail=new('TextBox',{Position=UDim2.fromOffset(3,0),Size=UDim2.new(1,-10,0,30),Text='',TextEditable=false,ClearTextOnFocus=false,MultiLine=true,TextWrapped=true,TextSize=13,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,BackgroundTransparency=1,BorderSizePixel=0},detailScroll);paint(detail,'TextColor3','ink')
  local status=label(c,'Select a result to read its description. ⧉ copies it.',UDim2.fromOffset(12,408),UDim2.new(1,-24,0,21),'muted',11)
  local current=nil;local usingClassic=false;local manualCopy=false;local rows={}
  local cardArt=tab=='Perks' and new('ImageLabel',{Position=UDim2.fromOffset(3,4),Size=UDim2.new(1,-12,0,300),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,Visible=false},detailScroll) or nil
  local classicButton
  local function layoutDetail()
   local width=math.max(100,detail.AbsoluteSize.X/math.max(.1,scale.Scale))
   local height=math.max(35,math.ceil(ts:GetTextSize(detail.Text,13,Enum.Font.Gotham,Vector2.new(width,100000)).Y)+18)
   local artHeight=cardArt and cardArt.Visible and 308 or 0
   detail.Position=UDim2.fromOffset(3,artHeight);detail.Size=UDim2.new(1,-10,0,height);detailScroll.CanvasSize=UDim2.fromOffset(0,height+artHeight+4)
  end
  local function show(entry,classic)
   current=entry;usingClassic=classic==true and entry.classic~=nil;manualCopy=false
   heading.Text=entry.name
   meta.Text=entry.category..(entry.rarity and ('  /  '..entry.rarity) or '')..(entry.vaulted and '  /  VAULTED' or '')..(entry.seasonal and '  /  SEASONAL (disabled in snapshot)' or '')
   if cardArt then
    cardArt.Image=entry.cardImage or entry.image or ''
    cardArt.ImageRectOffset=entry.cardOffset or Vector2.zero
    cardArt.ImageRectSize=entry.cardRect or Vector2.zero
    cardArt.Visible=(entry.cardImage~=nil or entry.image~=nil) and not usingClassic
   end
   detail.TextEditable=false;detail.Text=entryText(entry,usingClassic)
   classicButton.Visible=entry.classic~=nil;classicButton.Text=usingClassic and 'Standard' or 'Classic'
   detailScroll.CanvasPosition=Vector2.zero;layoutDetail()
  end
  local function copy(entry,classic)
   show(entry,classic)
   local value=plain(entry,classic)
   if copyText(value) then
    status.Text='Copied '..entry.name..(classic and ' (Classic)' or '')..' — paste in chat with Ctrl+V.'
   else
    manualCopy=true;detail.TextEditable=true;detail.Text=value;layoutDetail()
    status.Text='Clipboard unavailable. Select the text and press Ctrl+C.'
    detail:CaptureFocus()
    pcall(function() detail.CursorPosition=#value+1;detail.SelectionStart=1 end)
   end
  end
  button(right,'⧉',UDim2.new(1,-43,0,5),UDim2.fromOffset(34,28),function() if current then copy(current,usingClassic) end end).TextSize=19
  classicButton=button(c,'Classic',UDim2.new(1,-106,0,105),UDim2.fromOffset(94,22),function() if current and current.classic then show(current,not usingClassic) end end);classicButton.Visible=false
  bind(detailScroll:GetPropertyChangedSignal('AbsoluteSize'),layoutDetail)
  bind(scale:GetPropertyChangedSignal('Scale'),layoutDetail)
  bind(detail.FocusLost,function() if manualCopy and current then show(current,usingClassic) end end)
  local rowHeight=tab=='Perks' and 88 or 39;local rowStep=rowHeight+4
  for index,e in ipairs(entries) do
   local entry=e
   local row=frame(list,UDim2.fromOffset(0,0),UDim2.new(1,-5,0,rowHeight),'surface',6)
   if entry.image then
    new('ImageLabel',{Position=UDim2.fromOffset(5,5),Size=UDim2.fromOffset(28,28),BackgroundTransparency=1,Image=entry.image,ScaleType=Enum.ScaleType.Fit},row)
   else
    local chip=new('TextLabel',{Position=UDim2.fromOffset(5,5),Size=UDim2.fromOffset(28,28),BackgroundColor3=factionTint[entry.category] or rgb('AAAAAA'),Text=entry.name:sub(1,1),TextColor3=rgb('101010'),Font=Enum.Font.GothamBold,TextSize=14,BorderSizePixel=0},row);round(chip,6)
   end
   local titleButton=new('TextButton',{Position=UDim2.fromOffset(38,2),Size=UDim2.new(1,-76,0,20),Text=entry.name,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,AutoButtonColor=false,BorderSizePixel=0},row);paint(titleButton,'TextColor3','ink')
   bind(titleButton.Activated,function() show(entry,false) end)
   local group=label(row,entry.category..(entry.rarity and (' / '..entry.rarity) or ''),UDim2.fromOffset(38,20),UDim2.new(1,-76,0,15),'muted',10)
   if tab=='Perks' then
    local short=label(row,entry.cardText or entry.shortDescription,UDim2.fromOffset(8,37),UDim2.new(1,-16,0,rowHeight-41),'muted',11)
    short.TextWrapped=true;short.TextYAlignment=Enum.TextYAlignment.Top;short.TextTruncate=Enum.TextTruncate.AtEnd
   end
   local cp=button(row,'⧉',UDim2.new(1,-34,0,6),UDim2.fromOffset(28,27),function() copy(entry,false) end);cp.TextSize=17
   rows[#rows+1]={entry=entry,frame=row,words=(entry.name..' '..entry.category..' '..(entry.rarity or '')..' '..entry.description..' '..(entry.shortDescription or '')..' '..(entry.cardText or '')..' '..guideText(entry)..' '..(entry.classic or '')..(entry.vaulted and ' vaulted' or '')..(entry.seasonal and ' seasonal' or '')):lower()}
  end
  local countLabel=label(c,'',UDim2.fromOffset(12,105),UDim2.new(1,-128,0,22),'muted',11)
  local function filter()
   local query=search.Text:lower();local count=0;local first=nil;local retained=false
   for _,row in ipairs(rows) do
    local entry=row.entry;local match=chosenFilter=='All' or chosenFilter==entry.category or (chosenFilter=='Vaulted' and entry.vaulted)
    if match then for word in query:gmatch('%S+') do if not row.words:find(word,1,true) then match=false;break end end end
    row.frame.Visible=match
    if match then
     row.frame.Position=UDim2.fromOffset(0,count*rowStep);count+=1;first=first or entry
     if entry==current then retained=true end
    end
   end
   countLabel.Text=string.format('%d / %d entries',count,#entries)
   list.CanvasSize=UDim2.fromOffset(0,count*rowStep);list.CanvasPosition=Vector2.zero
   if not retained then
    if first then show(first,false) else current=nil;heading.Text='No results';meta.Text='';detail.Text='Try a different search or filter.';classicButton.Visible=false;if cardArt then cardArt.Visible=false;cardArt.Image='' end;layoutDetail() end
   end
  end
  countLabel.Position=UDim2.fromOffset(12,404)
  status.Position=UDim2.fromOffset(12,430);c.Size=UDim2.new(1,-8,0,456)
  classicButton.Position=UDim2.new(1,-106,0,404)
  local function showFilter()
   for name,b in pairs(filterButtons) do b.Text=(name==chosenFilter and '• ' or '')..name end
  end
  for i,name in ipairs(filters) do
   local filterName=name
   local b=button(c,name,UDim2.new((i-1)/#filters,12-(i-1)*24/#filters,0,97),UDim2.new(1/#filters,-28/#filters,0,25),function()
    chosenFilter=filterName;showFilter();filter();status.Text='Filter: '..filterName..' — select an entry to copy.'
   end)
   filterButtons[filterName]=b
  end
  showFilter()
  bind(search:GetPropertyChangedSignal('Text'),filter)
  filter()
 end
 make('Roles');make('Perks')
end

-- Search is a lightweight index of static feature cards, not a per-frame scan.
do
 searchUI.box=new('TextBox',{Position=UDim2.new(1,-306,0,15),Size=UDim2.fromOffset(216,30),Text='',PlaceholderText='Search all features...',ClearTextOnFocus=false,TextSize=12,Font=Enum.Font.Gotham,BorderSizePixel=0},top)
 round(searchUI.box,7);paint(searchUI.box,'BackgroundColor3','raised');paint(searchUI.box,'TextColor3','ink');paint(searchUI.box,'PlaceholderColor3','muted')
 title.Size=UDim2.new(1,-322,0,32)
 local results=frame(scroll,UDim2.fromOffset(0,0),UDim2.new(1,-8,0,60),'surface',12);outline(results);results.LayoutOrder=0;results.Visible=false;searchUI.frame=results
 local info=label(results,'Search results',UDim2.fromOffset(12,9),UDim2.new(1,-24,0,22),'muted',12,true)
 local index={};local previous='ESP'
 for _,entry in ipairs(cards) do
  local tab,c,name,desc=entry[1],entry[2],entry[3],entry[4]
  local keywords={tab,name,desc}
  for _,obj in ipairs(c:GetChildren()) do if obj:IsA('TextButton') or obj:IsA('TextLabel') or obj:IsA('TextBox') then table.insert(keywords,obj:IsA('TextBox') and obj.PlaceholderText or obj.Text) end end
  local record={entry=entry,keywords=table.concat(keywords,' '):lower()}
  record.button=button(results,tab..'  /  '..(name~='' and name or 'Settings'),UDim2.fromOffset(12,40),UDim2.new(1,-24,0,30),function()
   selectTab(tab);local offset=0
   for _,row in ipairs(cards) do if row==entry then break elseif row[1]==tab then offset+=row[2].Size.Y.Offset+9 end end
   scroll.CanvasPosition=Vector2.new(0,math.max(0,offset))
  end)
  record.button.Visible=false;table.insert(index,record)
 end
 bind(searchUI.box:GetPropertyChangedSignal('Text'),function()
  local q=searchUI.box.Text:lower():match('^%s*(.-)%s*$')
  if q=='' then if selected=='Search' then selectTab(previous) end;return end
  if selected~='Search' then previous=selected end
  local count=0
  for _,record in ipairs(index) do
   local match=true;for word in q:gmatch('%S+') do if not record.keywords:find(word,1,true) then match=false;break end end
   record.button.Visible=match;if match then count+=1;record.button.Position=UDim2.fromOffset(12,36+(count-1)*36) end
  end
  info.Text=count==0 and 'No matching features' or (tostring(count)..' matching features')
  results.Size=UDim2.new(1,-8,0,math.max(60,42+count*36))
  selectTab('Search');sub.Text='Select a result to open its setting.'
 end)
end

local drag
bind(top.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag={i.Position,root.Position} end end)
bind(UIS.InputChanged,function(i) if drag and i.UserInputType==Enum.UserInputType.MouseMovement then local d=i.Position-drag[1];local o=drag[2];root.Position=UDim2.new(o.X.Scale,o.X.Offset+d.X,o.Y.Scale,o.Y.Offset+d.Y) end end)
bind(UIS.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 and drag then drag=nil;fit() end end)
-- Share one cursor owner between the menu and armed click teleport.
-- Restore the original state only when both are inactive.
do
 local run=game:GetService('RunService')
 local guiService=game:GetService('GuiService')
 local stepName='KittyMafiaMenuCursor'
 local meetingStep='KittyMafiaMeetingCursor';local phaseConnection=nil
 local saved=nil;local currentPhase=nil
 local pHidden=false;local pWasFree=false;local pDeadline=0
 local pStep='KittyMafiaHiddenPointer'
 local pointerState=nil
 local function restorePointer(restoreVisible)
  local old=pointerState;pointerState=nil
  if not old then return end
  if restoreVisible then
   if UIS.MouseIconEnabled==false then UIS.MouseIconEnabled=old.icon end
   if old.pointer and old.pointer.Parent and old.pointer.Visible==false then old.pointer.Visible=old.visible end
  end
 end
 local function stopHiddenPointer(restoreVisible)
  pHidden=false;pWasFree=false;run:UnbindFromRenderStep(pStep);restorePointer(restoreVisible)
 end
 local function hideReleasedPointer()
  if not alive or not pHidden then return end
  if gui.Enabled or guiService.MenuIsOpen or UIS:GetFocusedTextBox() then
   restorePointer(true);return
  end
  if UIS.MouseBehavior~=Enum.MouseBehavior.Default then
   if pWasFree or os.clock()>pDeadline then stopHiddenPointer(false) end
   return
  end
  pWasFree=true
  local native=pg:FindFirstChild('CustomCursorGui')
  local pointer=native and native:IsA('ScreenGui') and native:FindFirstChild('Cursor')
  if pointer and not pointer:IsA('GuiObject') then pointer=nil end
  if not pointerState then pointerState={icon=UIS.MouseIconEnabled,pointer=pointer,visible=pointer and pointer.Visible or false}
  elseif pointerState.pointer~=pointer then
   restorePointer(true);pointerState={icon=UIS.MouseIconEnabled,pointer=pointer,visible=pointer and pointer.Visible or false}
  end
  if UIS.MouseIconEnabled then pointerState.icon=true;UIS.MouseIconEnabled=false end
  if pointer and pointer.Visible then pointerState.visible=true;pointer.Visible=false end
 end
 local stale=pg:FindFirstChild('KittyMafiaCursorLayer');if stale then stale:Destroy() end
 local cursorLayer=new('ScreenGui',{Name='KittyMafiaCursorLayer',Enabled=false,ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=101,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)
 -- A visible modal button also prevents the default Roblox camera from
 -- recapturing the mouse. Keep its hit region outside the playable area.
 new('TextButton',{Name='CursorModal',Size=UDim2.fromOffset(1,1),Position=UDim2.fromOffset(-4,-4),BackgroundTransparency=1,Text='',AutoButtonColor=false,Active=false,Selectable=false,Modal=true},cursorLayer)
 local fallback=new('TextLabel',{Name='MenuCursorFallback',Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Text='↖',TextSize=24,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Active=false,Selectable=false,Visible=false,ZIndex=100},cursorLayer)
 local function prepareCursor()
  if not saved then saved={behavior=UIS.MouseBehavior,icon=UIS.MouseIconEnabled,phase=currentPhase} end
 end
 local function applyCursor()
  if not alive or not (gui.Enabled or cursorOwner.teleport) or not saved then return end
  if guiService.MenuIsOpen then fallback.Visible=false;cursorLayer.Enabled=false;return end
  if not cursorLayer.Enabled then cursorLayer.Enabled=true end
  if UIS.MouseBehavior~=Enum.MouseBehavior.Default then
   -- Do not overwrite the initial snapshot with a later camera lock request.
   UIS.MouseBehavior=Enum.MouseBehavior.Default
  end
  -- Only draw a fallback for actual Kitty menu interaction, not P release or teleport.
  local native=pg:FindFirstChild('CustomCursorGui')
  local nativePointer=native and native:IsA('ScreenGui') and native.Enabled and native:FindFirstChild('Cursor')
  fallback.Visible=gui.Enabled and not UIS.MouseIconEnabled and not (nativePointer and nativePointer:IsA('GuiObject') and nativePointer.Visible)
  if fallback.Visible then
   local pos=UIS:GetMouseLocation()
   fallback.Position=UDim2.fromOffset(pos.X,pos.Y)
  end
 end
 local bound=false
 local function releaseCursor()
  if bound then run:UnbindFromRenderStep(stepName);bound=false end
  local previous=saved;saved=nil;drag=nil;fallback.Visible=false;cursorLayer.Enabled=false
  -- Respect a native camera/menu that has already chosen a new mouse state.
  if previous and not lifecycle.meeting and currentPhase~=nil and previous.phase==currentPhase and not guiService.MenuIsOpen then
   if UIS.MouseBehavior==Enum.MouseBehavior.Default then UIS.MouseBehavior=previous.behavior end
  end
 end
 local function syncCursor()
  if (gui.Enabled or cursorOwner.teleport) and alive then
   prepareCursor()
   if bound then return end
   applyCursor()
   run:BindToRenderStep(stepName,Enum.RenderPriority.Last.Value+1,applyCursor);bound=true
  else releaseCursor() end
 end
 local function openMenu()
  prepareCursor() -- capture before any visible modal can release the game camera
  gui.Enabled=true
  syncCursor()
 end
 cursorOwner.sync=syncCursor
 local function onPhase(phase)
  if not alive or phase==currentPhase then return end
  stopHiddenPointer(true)
  currentPhase=phase;lifecycle.meeting=phase=='Discussion' or phase=='Voting'
  -- Never replay a mouse snapshot captured during a different game phase.
  saved=nil
  if lifecycle.meeting then
   if lifecycle.releaseMeetingCamera then pcall(lifecycle.releaseMeetingCamera) end
   run:BindToRenderStep(meetingStep,Enum.RenderPriority.Last.Value+5,function()
    if not alive or not lifecycle.meeting or guiService.MenuIsOpen then return end
    -- The native Roblox meeting camera captures the pointer during RMB drag.
    -- Forcing Default here every frame interrupts that capture and causes stutter.
    -- Menu / teleport ownership is handled separately by applyCursor.
    if gui.Enabled or cursorOwner.teleport or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return end
    if UIS.MouseBehavior~=Enum.MouseBehavior.Default then UIS.MouseBehavior=Enum.MouseBehavior.Default end
   end)
  else run:UnbindFromRenderStep(meetingStep) end
  if gui.Enabled or cursorOwner.teleport then prepareCursor() end
  syncCursor()
 end
 task.spawn(function()
  while alive and not phaseConnection do
   local ok,c=pcall(function()
    local svc=existingService('gameService')
    if not alive then return nil end
    local state=svc.gamePhase
    local connection=state:observe(onPhase)
    if not alive then disconnect(connection);return nil end
    return connection
   end)
   if ok and c then if alive then phaseConnection=c else disconnect(c) end;return end
   if alive then task.wait(2) end
  end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function()
  if not gui.Enabled then
   drag=nil
   local focused=UIS:GetFocusedTextBox()
   if focused and focused:IsDescendantOf(gui) then focused:ReleaseFocus() end
  end
  syncCursor()
 end)
 bind(UIS.InputBegan,function(i)
  if i.KeyCode==Enum.KeyCode.P and not gui.Enabled and not guiService.MenuIsOpen and not UIS:GetFocusedTextBox() then
   if pHidden then stopHiddenPointer(true)
   else
    pHidden=true;pWasFree=false;pDeadline=os.clock()+.75
    run:BindToRenderStep(pStep,Enum.RenderPriority.Last.Value+10,hideReleasedPointer)
   end
   return
  end
  if i.KeyCode~=Enum.KeyCode.RightShift or UIS:GetFocusedTextBox() then return end
  if gui.Enabled then gui.Enabled=false else openMenu();fit() end
 end)
 onUnload(function()
  run:UnbindFromRenderStep(meetingStep);if phaseConnection then disconnect(phaseConnection);phaseConnection=nil end
  stopHiddenPointer(true);cursorOwner.sync=nil;cursorOwner.teleport=false;pcall(releaseCursor);pcall(function() cursorLayer:Destroy() end)
 end)
 openMenu()
end
local cameraConnection
local function watchCamera() if cameraConnection then cameraConnection:Disconnect() end;local camera=workspace.CurrentCamera;if camera then cameraConnection=camera:GetPropertyChangedSignal('ViewportSize'):Connect(fit) end;fit() end
bind(workspace:GetPropertyChangedSignal('CurrentCamera'),watchCamera)
unloadHub=function(destroyMenu)
 if lifecycle.closed then return end
 lifecycle.closed=true;alive=false;autoEnabled=false;generation+=1
 -- Explicit teardown before menu destruction, even with deferred Roblox signals.
 for _,group in ipairs({connections,shopSubscriptions,roundSubscriptions,rowConnections,pickerConnections,catalogConnections}) do
  for _,c in pairs(group) do disconnect(c) end;table.clear(group)
 end
 if cameraConnection then disconnect(cameraConnection);cameraConnection=nil end
 for _,cleanup in ipairs(lifecycle.cleanups) do
  local ok,err=pcall(cleanup);if not ok then warn('[Kitty Hub X unload] '..tostring(err)) end
 end
 table.clear(lifecycle.cleanups)
 pcall(releaseEmpSetting)
 -- Destroy only our own objects, including any created before mark registration failed.
 for obj in pairs(lifecycle.owned) do
  if obj~=gui then pcall(function() obj:Destroy() end) end
 end
 table.clear(lifecycle.owned)
 -- Exact-name fallback for orphaned objects from prior versions.
 local guiNames={KittyOverlayLabel=true,KittyEMPMarker=true,KittySilenceLabel=true,KittyMafiaOverlay=true,KittyMafiaNotifications=true,KittyMafiaPublicVotes=true,KittyMafiaCursorLayer=true}
 for _,obj in ipairs(pg:GetDescendants()) do
  if guiNames[obj.Name] and (obj:IsA('BillboardGui') or obj:IsA('ScreenGui') or obj:IsA('Folder')) then pcall(function() obj:Destroy() end) end
 end
 for _,obj in ipairs(workspace:GetChildren()) do
  if obj.Name=='KittyMafiaLocalHighlights' and obj:IsA('Folder') then pcall(function() obj:Destroy() end) end
 end
 for _,root in ipairs({player.Character or workspace.CurrentCamera,workspace.CurrentCamera}) do
  if root then for _,obj in ipairs(root:GetDescendants()) do
   if obj.Name=='KittyMafiaFlashlightBoost' and obj:IsA('Light') then pcall(function() obj:Destroy() end) end
  end end
 end
 if destroyMenu then pcall(function() gui:Destroy() end) end
 print('[Kitty Hub X] Unloaded.')
end
gui.Destroying:Connect(function() unloadHub(false) end)
refreshPalette();selectTab('ESP');watchCamera()
,'')
     local named=raw:match('^(.+) has been silenced by the witch
    local uid=msg.TextSource.UserId;local p=Players:GetPlayerByUserId(uid)
    if p and p.Character then notes.lastPublic[uid]={character=p.Character,time=os.clock()};if notes.scanPhase=='Discussion' then notes.speakers[uid]=true;notes.meetingMessages+=1 end;notes.flags[uid]=nil end
   end)
  end)
  if ok and conn then table.insert(notes.connections,conn) end
  configHooks.experimentalSilence={get=function() return notes.experimental end,apply=function(value) if type(value)=='boolean' then apply(value) end end}
 end
 do
  local stab=appearance.stab
  local c=card('ESP','Stab Confirmation (Experimental)','TESTING ONLY — speculative results can be incorrect.',112)
  local b
  local function apply(value)
   stab.experimental=value==true;table.clear(stab.testRoles)
   b.Text='Stab Confirmation: '..(stab.experimental and 'ON' or 'OFF')
   if stab.experimental and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
  end
  b=button(c,'Stab Confirmation: OFF',UDim2.fromOffset(12,57),UDim2.new(1,-24,0,32),function() apply(not stab.experimental) end)
  label(c,'Mafia (EXP) label; stab details in notifications.',UDim2.fromOffset(12,91),UDim2.new(1,-24,0,17),'muted',10)
  configHooks.experimentalStab={get=function() return stab.experimental end,apply=function(value) if type(value)=='boolean' then apply(value) end end}
 end
 local notificationCard=card('ESP','Ingame Notifications','',112)
 do
  local toggle,readout,fill,thumb
  local function render()
   toggle.Text='Notifications: '..(notices.enabled and 'ON' or 'OFF')
   readout.Text=string.format('%ds',notices.duration)
   local ratio=(notices.duration-2)/13;fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function apply(v,duration)
   if type(duration)=='number' and duration==duration then notices.duration=math.floor(math.clamp(duration,2,15)+.5) end
   if type(v)=='boolean' then
    notices.enabled=v
    if not v then notices:clear(false) end
    if v and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
   end
   render()
  end
  toggle=button(notificationCard,'Notifications: OFF',UDim2.fromOffset(12,36),UDim2.new(.5,-18,0,32),function() apply(not notices.enabled) end)
  label(notificationCard,'Duration',UDim2.new(.5,5,0,37),UDim2.new(.5,-65,0,20),'muted',12,true)
  readout=label(notificationCard,'',UDim2.new(1,-60,0,37),UDim2.fromOffset(48,20),'ink',12,true);readout.TextXAlignment=Enum.TextXAlignment.Right
  local track=frame(notificationCard,UDim2.new(.5,8,0,76),UDim2.new(.5,-25,0,8),'raised',4)
  fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(16,16),'accent',8);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.new(.5,0,0,64),Size=UDim2.new(.5,-8,0,32),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},notificationCard)
  local function change(x) if track.AbsoluteSize.X>0 then apply(nil,2+13*math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)) end end
  bind(hit.InputBegan,function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then appearance.drag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X) end end)
  configHooks.notifications={get=function() return {enabled=notices.enabled,duration=notices.duration} end,apply=function(data) if type(data)=='table' then apply(data.enabled,data.duration) end end}
  notices.refreshSetting=render;render()
 end
 do
  local notes=silenceNotes
  local function clear()
   notes.selfSilenced=false;notes.serial+=1;table.clear(notes.marked);table.clear(notes.samples);table.clear(notes.flags);table.clear(notes.speakers);notes.meetingMessages=0;notes.scanPhase=nil;notes.meetingAt=nil
  end
  -- Observe the same local system-message feed used by chatController.
  -- Personal notification only; no hidden relay or actor inference.
  task.spawn(function()
   local chatBound,roundBound=false,false
   while alive and not notes.closed and not (chatBound and roundBound) do
    if not chatBound then
     local ok,conn=pcall(function()
      return existingService('chatService').onSystemMessage:connect(function(message,body,source)
       if notes.closed or not alive then return end
       if notes.experimental and notes.scanPhase=='Discussion' and type(body)=='string' and body~='' and typeof(source)=='Instance' then
        local p=source:IsA('Player') and source or source:IsA('Model') and Players:GetPlayerFromCharacter(source) or nil
        if p and p.Character then notes.lastPublic[p.UserId]={character=p.Character,time=os.clock()};notes.speakers[p.UserId]=true;notes.meetingMessages+=1;notes.flags[p.UserId]=nil end
       end
       if body or type(message)~='string' then return end
       notices:witchDeparture(message)
       local plain=message:gsub('<[^>]->',''):gsub('’',"'"):lower()
       if not plain:find("the witch's hex has sealed your lips",1,true) then return end
       if not notes.selfSilenced then
        notes.selfSilenced=true;notes.serial+=1
        notices:push('self-silence:'..notes.serial,'WITCH SILENCE','You have been silenced until the next discussion.',rgb('C084FC'))
       end
      end)
     end)
     if ok and conn then if notes.closed or not alive then disconnect(conn);return end;table.insert(notes.connections,conn);chatBound=true end
    end
    if not roundBound then
     local pending={}
     local ok=pcall(function()
      local gs=existingService('gameService')
      notes.phase=gs.gamePhase:get();notes.started=gs.gameStarted:get()
      local phaseConn=gs.gamePhase:observe(function(phase)
       if notes.closed or not alive then return end
       local previous=notes.phase;notes.phase=phase
       if phase=='Night' and previous~=nil and previous~='Night' then clear() end
      end)
      assert(phaseConn,'No phase subscription');table.insert(pending,phaseConn)
      local roundConn=gs.gameStarted:observe(function(started)
       if notes.closed or not alive then return end
       local previous=notes.started;notes.started=started
       if previous==true and started~=true then clear();table.clear(notes.history);table.clear(notes.lastPublic) end
      end)
      assert(roundConn,'No round subscription');table.insert(pending,roundConn)
     end)
     if ok and alive and not notes.closed then
      for _,conn in ipairs(pending) do table.insert(notes.connections,conn) end
      roundBound=true;notes.phaseReady=true
     else for _,conn in ipairs(pending) do disconnect(conn) end end
    end
    if not (chatBound and roundBound) then task.wait(2) end
   end
  end)
  onUnload(function()
   notes.closed=true;table.clear(notes.marked);table.clear(notes.history);table.clear(notes.samples);table.clear(notes.lastPublic);table.clear(notes.flags);table.clear(notes.speakers)
   for _,conn in ipairs(notes.connections) do disconnect(conn) end
   table.clear(notes.connections)
  end)
 end

 local votesCard=card('ESP','Voting ESP (Experimental)','IN TESTING — native totals and marked pose estimates.',96)
 do
  local b
  b=button(votesCard,'Show Votes: OFF',UDim2.fromOffset(12,55),UDim2.new(1,-24,0,32),function()
   opts.votes=not opts.votes;b.Text='Show Votes'..(opts.votes and ': ON' or ': OFF')
   if opts.votes and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON' end
   sync()
  end)
  buttons.votes={b,'Show Votes'}
 end
 -- Independent label sizes; use existing UI input events, not a render loop.
 function appearance.addSlider(id,titleText,minValue,maxValue)
  minValue=minValue or 50;maxValue=maxValue or 150;appearance.ranges[id]={minValue,maxValue}
  local c=card('ESP',titleText,'',83)
  local readout=label(c,'',UDim2.new(1,-84,0,10),UDim2.fromOffset(68,22),'ink',12,true)
  readout.TextXAlignment=Enum.TextXAlignment.Right
  local track=frame(c,UDim2.fromOffset(16,50),UDim2.new(1,-32,0,8),'raised',4)
  local fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  local thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(16,16),'accent',8);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.fromOffset(8,38),Size=UDim2.new(1,-16,0,32),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},c)
  local function render()
   local ratio=(appearance[id]-minValue)/(maxValue-minValue)
   readout.Text=tostring(appearance[id])..'%';fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function change(x)
   if track.AbsoluteSize.X<=0 then return end
   local value=math.floor((minValue+math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)*(maxValue-minValue))/5+.5)*5
   if value==appearance[id] then return end
   appearance[id]=value;render();appearance.refresh()
  end
  appearance.sliders[id]=render;render()
  bind(hit.InputBegan,function(input)
   if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
    appearance.drag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X)
   end
  end)
 end
 appearance.addSlider('playerSize','Player ESP size')
 appearance.addSlider('medkitSize','Medkit ESP size')
 do
  local c=card('ESP','Nameplate boxes','',76)
  local b
  b=button(c,'Show boxes: ON',UDim2.fromOffset(12,36),UDim2.new(1,-24,0,32),function()
   opts.boxes=not opts.boxes;b.Text='Show boxes'..(opts.boxes and ': ON' or ': OFF');appearance.refresh()
  end)
  buttons.boxes={b,'Show boxes'}
 end
 function appearance.endDrag()
  if appearance.drag then appearance.drag=nil;scroll.ScrollingEnabled=true end
 end
 bind(UIS.InputChanged,function(input)
  local drag=appearance.drag
  if drag and (input==drag.input or (drag.input.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then drag.change(input.Position.X) end
 end)
 bind(UIS.InputEnded,function(input)
  local drag=appearance.drag
  if drag and (input==drag.input or input.UserInputType==Enum.UserInputType.MouseButton1) then appearance.endDrag() end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function() if not gui.Enabled then appearance.endDrag() end end)
 appearance.addSlider('playerFill','Player fill transparency',0,100)
 appearance.addSlider('medkitFill','Medkit fill transparency',0,100)
 -- ESP theme gallery: separate from main menu styling.
 do
  local c=card('ESP','ESP Themes','10 built-in presets - live preview - cosmetic only',370)
  local preview=new('Frame',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,0,94),BackgroundColor3=rgb('12131B'),BorderSizePixel=0},c);round(preview,9)
  local previewBorder=new('UIStroke',{Thickness=1,Color=rgb('AAAAAA'),ApplyStrokeMode=Enum.ApplyStrokeMode.Border},preview)
  local previewBanner=new('TextLabel',{Position=UDim2.fromOffset(9,5),Size=UDim2.new(1,-18,0,15),BackgroundTransparency=1,Text='',TextSize=11,TextColor3=rgb('FFFFFF'),Font=Enum.Font.GothamBold},preview)
  local samples={}
  for index,spec in ipairs({{'mafia','MAFIA'},{'veil','VEIL'},{'doctor','DOCTOR'},{'vigilante','VIGILANTE'},{'janitor','JANITOR'}}) do
   local key,name=spec[1],spec[2]
   local tile=new('Frame',{Position=UDim2.new((index-1)/5,9-(index-1)*3.6,0,26),Size=UDim2.new(.2,-6,0,57),BackgroundColor3=rgb('15151F'),BorderSizePixel=0},preview);round(tile,6)
   local stroke=new('UIStroke',{Thickness=1.5,Color=rgb('FFFFFF'),ApplyStrokeMode=Enum.ApplyStrokeMode.Border},tile)
   local playerLabel=new('TextLabel',{Position=UDim2.fromOffset(2,4),Size=UDim2.new(1,-4,0,24),Text='Player',TextSize=13,Font=Enum.Font.GothamBold,TextColor3=rgb('FFFFFF'),BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},tile)
   local roleLabel=new('TextLabel',{Position=UDim2.fromOffset(2,29),Size=UDim2.new(1,-4,0,20),Text=name,TextSize=10,Font=Enum.Font.GothamBold,TextColor3=rgb('FFFFFF'),BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},tile)
   samples[key]={tile=tile,stroke=stroke,playerLabel=playerLabel,roleLabel=roleLabel}
  end
  local chosen=label(c,'',UDim2.fromOffset(12,158),UDim2.new(1,-24,0,20),'ink',12,true)
  local themeButtons={}
  local function render()
   local t=appearance.getTheme()
   chosen.Text='Active: '..appearance.theme..'  /  custom HEX overrides take priority'
   preview.BackgroundColor3=rgb(t.deep);previewBorder.Color=rgb(t.colors.veil);previewBorder.Thickness=t.stroke
   previewBanner.Text=t.banner;previewBanner.TextColor3=rgb(t.ink);previewBanner.Font=t.font
   for key,item in pairs(samples) do
    local col=appearance.themeColor(key,rgb(appearance.roleDefaults[key]))
    item.tile.BackgroundColor3=col:Lerp(rgb(t.bg),.86);item.stroke.Color=col;item.stroke.Thickness=t.stroke;item.stroke.Transparency=t.alpha
    item.tile:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,t.radius)
    item.playerLabel.Font=t.font;item.playerLabel.TextColor3=rgb(t.ink);item.roleLabel.TextColor3=col
   end
   for name,b in pairs(themeButtons) do b.Text=(name==appearance.theme and '• ' or '')..name end
  end
  local function apply(name)
   if type(name)~='string' or not appearance.themes[name] then return end
   appearance.theme=name;render()
   if appearance.refreshRoleEditors then appearance.refreshRoleEditors() end
   appearance.refresh()
  end
  for index,name in ipairs(appearance.themeOrder) do
   local themeName=name;local column=(index-1)%2;local row=math.floor((index-1)/2)
   themeButtons[name]=button(c,name,UDim2.new(column*.5,12-column*8,0,185+row*33),UDim2.new(.5,-16,0,28),function() apply(themeName) end)
  end
  appearance.refreshThemePreview=render
  configHooks.espTheme={get=function() return appearance.theme end,apply=apply}
  render()
 end
 -- Role colors are presentation-only; keep base faction values for detection and priority.
 do
  local c=card('ESP','Role highlight colors','Custom HEX overrides themes; Reset restores active preset.',282)
  local editors={}
  local function refresh(key)
   local e=editors[key];if not e then return end
   local hex=appearance.roleColors[key] or appearance.themeDefault(key)
   e.input.Text='#'..hex;e.swatch.BackgroundColor3=rgb(hex)
  end
  local function apply(key,raw)
   local hex=type(raw)=='string' and raw:match('^%s*#?(%x%x%x%x%x%x)%s*$')
   if not hex then refresh(key);return end
   hex=hex:upper()
   appearance.roleColors[key]=hex;appearance.roleRGB[key]=rgb(hex)
   refresh(key);if appearance.refreshThemePreview then appearance.refreshThemePreview() end
  end
  local function reset(key)
   appearance.roleColors[key]=nil;appearance.roleRGB[key]=nil;refresh(key)
   if appearance.refreshThemePreview then appearance.refreshThemePreview() end
  end
  appearance.refreshRoleEditors=function() for key in pairs(editors) do refresh(key) end end
  for index,spec in ipairs({{'mafia','Mafia'},{'vigilante','Vigilante'},{'veil','Veil'},{'doctor','Doctor'},{'janitor','Janitor'}}) do
   local key,name=spec[1],spec[2];local y=64+(index-1)*35
   label(c,name,UDim2.fromOffset(12,y),UDim2.fromOffset(100,27),'ink',13,true)
   local swatch=new('Frame',{Position=UDim2.fromOffset(112,y+3),Size=UDim2.fromOffset(23,23),BorderSizePixel=0},c);round(swatch,5);outline(swatch)
   local input=new('TextBox',{Position=UDim2.fromOffset(142,y),Size=UDim2.new(1,-285,0,27),Text='',ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=13,BorderSizePixel=0},c);round(input,6);paint(input,'TextColor3','ink');paint(input,'BackgroundColor3','raised')
   editors[key]={input=input,swatch=swatch}
   button(c,'Apply',UDim2.new(1,-136,0,y),UDim2.fromOffset(58,27),function() apply(key,input.Text) end)
   button(c,'Reset',UDim2.new(1,-71,0,y),UDim2.fromOffset(59,27),function() reset(key) end)
   bind(input.FocusLost,function(enter) if enter then apply(key,input.Text) end end)
   refresh(key)
  end
  button(c,'Reset all role colors',UDim2.fromOffset(12,242),UDim2.new(1,-24,0,28),function()
   for key in pairs(appearance.roleDefaults) do reset(key) end
  end)
  configHooks.roleColors={get=function() return table.clone(appearance.roleColors) end,apply=function(data)
   if type(data)~='table' then return end
   for key,hex in pairs(appearance.roleDefaults) do
    reset(key)
    if type(data[key])=='string' then apply(key,data[key]) end
   end
  end}
 end
 -- Team channel evidence remains enabled; no separate UI switch.
 configHooks.esp={get=function() return {players=opts.players,medkits=opts.medkits,votes=opts.votes,boxes=opts.boxes,playerSize=appearance.playerSize,medkitSize=appearance.medkitSize,playerFill=appearance.playerFill,medkitFill=appearance.medkitFill} end,apply=function(data)
  if type(data)~='table' then return end
  for key,entry in pairs(buttons) do if type(data[key])=='boolean' then opts[key]=data[key];entry[1].Text=entry[2]..(opts[key] and ': ON' or ': OFF') end end
  for id,render in pairs(appearance.sliders) do
   local value=data[id]
   if value==nil and (id=='playerFill' or id=='medkitFill') and type(data.transparency)=='number' then value=data.transparency*100 end
   local bounds=appearance.ranges[id]
   if type(value)=='number' and value==value and value<math.huge and value>-math.huge then appearance[id]=math.floor(math.clamp(value,bounds[1],bounds[2])/5+.5)*5;render() end
  end
  sync();appearance.refresh()
 end}
 onUnload(function()
  opts.players=false;opts.medkits=false;opts.votes=false;notices.enabled=false;appearance.stab.experimental=false;table.clear(appearance.stab.testRoles)
  pcall(stop);pcall(function() notices:clear(true) end)
  if notices.layer then pcall(function() notices.layer:Destroy() end);notices.layer=nil;notices.holder=nil end
 end)
 sync()
end
setupOverlay()

local themeCard=card('Customize','Theme gallery','Select a preset. Black is the default.',235)
local themeButtons={};local refreshPalette
for i,name in ipairs(order) do local chosen=name;local col=(i-1)%3;local row=math.floor((i-1)/3)
 local b=button(themeCard,name,UDim2.new(col/3,12-col*4,0,60+row*33),UDim2.new(1/3,-16,0,28),function() theme=chosen;overrides={};refreshPalette() end);themeButtons[chosen]=b
 local sw=new('Frame',{Position=UDim2.fromOffset(6,9),Size=UDim2.fromOffset(10,10),BackgroundColor3=themes[chosen].accent,BorderSizePixel=0},b);round(sw,5)
end
local studio=card('Customize','Custom colors','Select a menu element and enter any six-digit HEX color.',250)
local roles={{'ink','Main text'},{'muted','Muted text'},{'accent','Accent'},{'shell','Window'},{'nav','Sidebar'},{'surface','Cards'},{'raised','Buttons'},{'selected','Selection'},{'line','Borders'}}
local selectedRole='ink';local roleButtons={}
local preview=new('Frame',{Position=UDim2.fromOffset(12,161),Size=UDim2.fromOffset(32,30),BorderSizePixel=0},studio);round(preview,6);outline(preview)
local input=new('TextBox',{Position=UDim2.fromOffset(52,161),Size=UDim2.new(1,-156,0,30),Text='',PlaceholderText='#RRGGBB',ClearTextOnFocus=false,Font=Enum.Font.Gotham,TextSize=13,BorderSizePixel=0},studio);round(input,7);paint(input,'BackgroundColor3','raised');paint(input,'TextColor3','ink');paint(input,'PlaceholderColor3','muted')
local status=label(studio,'',UDim2.fromOffset(12,195),UDim2.new(1,-24,0,20),'muted',11)
local function refreshEditor() local c=p[selectedRole];preview.BackgroundColor3=c;input.Text=string.format('#%02X%02X%02X',math.floor(c.R*255+.5),math.floor(c.G*255+.5),math.floor(c.B*255+.5));status.Text=overrides[selectedRole] and 'Custom color' or 'Preset color';for k,b in pairs(roleButtons) do b.BackgroundColor3=p[k==selectedRole and 'selected' or 'raised'] end end
for i,d in ipairs(roles) do local key,name=d[1],d[2];local col=(i-1)%3;local row=math.floor((i-1)/3);roleButtons[key]=button(studio,name,UDim2.new(col/3,12-col*4,0,60+row*32),UDim2.new(1/3,-16,0,27),function() selectedRole=key;refreshEditor() end) end
local function apply() local h=input.Text:match('^%s*#?(%x%x%x%x%x%x)%s*$');if not h then status.Text='Enter six HEX digits';return end;overrides[selectedRole]=rgb(h);refreshPalette() end
button(studio,'Apply',UDim2.new(1,-96,0,161),UDim2.fromOffset(84,30),apply);bind(input.FocusLost,function(enter) if enter then apply() end end)
button(studio,'Reset selected',UDim2.fromOffset(12,218),UDim2.new(.5,-17,0,25),function() overrides[selectedRole]=nil;refreshPalette() end)
button(studio,'Reset colors',UDim2.new(.5,5,0,218),UDim2.new(.5,-17,0,25),function() overrides={};refreshPalette() end)
do
 local c=card('Customize','Toggle accent color','Set the glow, border and active switch color.',152)
 local swatch=new('Frame',{Position=UDim2.fromOffset(12,62),Size=UDim2.fromOffset(32,30),BorderSizePixel=0},c);round(swatch,6);outline(swatch)
 local input=new('TextBox',{Position=UDim2.fromOffset(52,62),Size=UDim2.new(1,-206,0,30),Text='#'..switchStyle.hex,ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=14,BorderSizePixel=0},c);round(input,6);paint(input,'TextColor3','ink');paint(input,'BackgroundColor3','raised')
 local function apply(raw)
  local hex=type(raw)=='string' and raw:match('^%s*#?(%x%x%x%x%x%x)%s*$')
  if not hex then input.Text='#'..switchStyle.hex;return false end
  switchStyle.hex=hex:upper();input.Text='#'..switchStyle.hex;swatch.BackgroundColor3=rgb(switchStyle.hex)
  for obj,refresh in pairs(switchStyle.refreshers) do if obj.Parent then refresh() else switchStyle.refreshers[obj]=nil end end
  return true
 end
 button(c,'Apply',UDim2.new(1,-145,0,62),UDim2.fromOffset(62,30),function() apply(input.Text) end)
 button(c,'Reset',UDim2.new(1,-76,0,62),UDim2.fromOffset(64,30),function() apply('A879FF') end)
 for i,hex in ipairs({'A879FF','7254F3','FF78C8','59D7FF','65F5C0','FF596F','EFC86A','E8EDF5'}) do
  local b=new('TextButton',{Position=UDim2.new((i-1)/8,12-(i-1)*24/8,0,106),Size=UDim2.new(1/8,-8,0,28),Text='',BackgroundColor3=rgb(hex),BorderSizePixel=0},c);round(b,6)
  bind(b.Activated,function() apply(hex) end)
 end
 bind(input.FocusLost,function(enter) if enter then apply(input.Text) end end)
 configHooks.switchColor={get=function() return switchStyle.hex end,apply=apply}
 apply(switchStyle.hex)
end
local edge=card('Customize','Borders','Adjust menu outline thickness.',100)
local edgeLabel=label(edge,'1 px',UDim2.fromOffset(55,60),UDim2.fromOffset(80,27),'ink',12,true);edgeLabel.TextXAlignment=Enum.TextXAlignment.Center
local function edgeUpdate() for i=#strokes,1,-1 do local s=strokes[i];if s.Parent then s.Thickness=borderWidth;s.Enabled=borderWidth>0 else table.remove(strokes,i) end end;edgeLabel.Text=string.format('%g px',borderWidth) end
button(edge,'−',UDim2.fromOffset(12,60),UDim2.fromOffset(35,27),function() borderWidth=math.max(0,borderWidth-.5);edgeUpdate() end)
button(edge,'+',UDim2.fromOffset(143,60),UDim2.fromOffset(35,27),function() borderWidth=math.min(4,borderWidth+.5);edgeUpdate() end)
refreshPalette=function() p=table.clone(themes[theme]);for k,v in pairs(overrides) do p[k]=v end;for i=#paints,1,-1 do if not paints[i][1].Parent then table.remove(paints,i) end end;for _,d in ipairs(paints) do d[1][d[2]]=p[d[3]] end;for k,b in pairs(tabs) do b.BackgroundColor3=p[k==selected and 'selected' or 'nav'] end;for k,b in pairs(themeButtons) do b.BackgroundColor3=p[k==theme and 'selected' or 'raised'] end;badge.Text=(next(overrides) and 'CUSTOM' or theme:upper())..' / MAFIA';refreshEditor();if refreshInventoryColors then refreshInventoryColors() end end

-- Configuration profile: local file storage when available, JSON otherwise.
do
 local http=game:GetService('HttpService')
 local path='KittyVisionMafia.config.json'
 local autoload=false;local saved=nil;local autoButton;local busy=false;local sessionNewer=false
 local cfg=card('Config','Configuration','Save preferences and keybinds. Movement actions are never auto-armed.',135)
 local transfer=card('Config','Import / export','Copy or paste a JSON profile if local file storage is unavailable.',140)
 local text=new('TextBox',{Position=UDim2.fromOffset(12,57),Size=UDim2.new(1,-24,0,40),Text='',PlaceholderText='Profile JSON',ClearTextOnFocus=false,TextSize=12,Font=Enum.Font.Code,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},transfer)
 round(text,7);paint(text,'BackgroundColor3','raised');paint(text,'TextColor3','ink');paint(text,'PlaceholderColor3','muted')
 local message=label(cfg,'',UDim2.fromOffset(12,108),UDim2.new(1,-24,0,20),'muted',11)
 local function tell(t) if alive then message.Text=t end end
 local function updateAuto() autoButton.Text='Auto-load: '..(autoload and 'ON' or 'OFF') end
 local function snapshot()
  local colors={};for k,v in pairs(overrides) do colors[k]={v.R,v.G,v.B} end
  local data={version=1,autoload=autoload,appearance={theme=theme,colors=colors,border=borderWidth,zoom=zoom},settings={}}
  for k,hook in pairs(configHooks) do data.settings[k]=hook.get() end
  return data
 end
 local function decode(raw)
  if type(raw)~='string' or #raw>65536 then return nil end
  local ok,data=pcall(http.JSONDecode,http,raw)
  if ok and type(data)=='table' and data.version==1 and type(data.settings)=='table' then return data end
  return nil
 end
 local function readProfile()
  if type(readfile)~='function' then return nil end
  local ok,raw=pcall(readfile,path);return ok and decode(raw) or nil
 end
 local function persist(data)
  local ok,raw=pcall(http.JSONEncode,http,data)
  if not ok then tell('Could not encode configuration.');return false end
  saved=data;text.Text=raw;sessionNewer=true
  if type(writefile)~='function' then tell('Session saved. Copy JSON for future sessions.');return false end
  local written=pcall(writefile,path,raw)
  if not written then tell('File write failed. Copy JSON instead.');return false end
  if type(readfile)=='function' then
   local readOK,check=pcall(readfile,path)
   if not readOK or check~=raw then tell('Save could not be verified. Copy JSON.');return false end
   sessionNewer=false;tell('Configuration saved and verified.')
  else
   tell('File written; read-back unavailable. Copy JSON as backup.')
  end
  return true
 end
 local function applyProfile(data)
  if busy then return end;busy=true
  local errors=0;local a=data.appearance
  if type(a)=='table' then
   if type(a.theme)=='string' and themes[a.theme] then theme=a.theme end
   overrides={}
   if type(a.colors)=='table' then for k,v in pairs(a.colors) do if p[k] and type(v)=='table' and type(v[1])=='number' and type(v[2])=='number' and type(v[3])=='number' and v[1]==v[1] and v[2]==v[2] and v[3]==v[3] then overrides[k]=Color3.new(math.clamp(v[1],0,1),math.clamp(v[2],0,1),math.clamp(v[3],0,1)) end end end
   if type(a.border)=='number' and a.border==a.border then borderWidth=math.clamp(a.border,0,4) end
   if type(a.zoom)=='number' and a.zoom==a.zoom then zoom=math.clamp(a.zoom,.6,1.4) end
   refreshPalette();edgeUpdate();fit()
  end
  autoload=data.autoload==true;updateAuto()
  local done={};local failed={}
  local function loadSetting(k)
   if done[k] then return end;done[k]=true
   local hook=configHooks[k]
   if not alive or not hook or data.settings[k]==nil then return end
   local ok,result=pcall(hook.apply,data.settings[k])
   if not ok or result==false then
    errors+=1;table.insert(failed,k);warn('[Kitty Config] '..k..': '..tostring(result))
   end
  end
  -- Preserve dependency order, then restore any newly registered settings automatically.
  for _,k in ipairs({'movement','esp','identity','disguise','notifications','espTheme','roleColors','visualLighting','emp'}) do loadSetting(k) end
  local extra={}
  for k in pairs(configHooks) do if not done[k] then table.insert(extra,k) end end
  table.sort(extra)
  for _,k in ipairs(extra) do loadSetting(k) end
  busy=false;tell(errors==0 and 'Configuration loaded.' or ('Load failed: '..table.concat(failed,', ')))
 end
 button(cfg,'Save config',UDim2.fromOffset(12,56),UDim2.new(1/3,-12,0,34),function() if not busy then persist(snapshot()) end end)
 button(cfg,'Load config',UDim2.new(1/3,4,0,56),UDim2.new(1/3,-12,0,34),function() local data=(sessionNewer and saved) or readProfile() or saved;if data then applyProfile(data) else tell('No saved configuration.') end end)
 autoButton=button(cfg,'Auto-load: OFF',UDim2.new(2/3,-4,0,56),UDim2.new(1/3,-8,0,34),function()
  if busy then return end;autoload=not autoload;updateAuto();local data=(sessionNewer and saved) or readProfile() or saved or snapshot();data.autoload=autoload;persist(data)
 end)
 button(transfer,'Export JSON',UDim2.fromOffset(12,103),UDim2.new(.5,-18,0,27),function() local ok,raw=pcall(http.JSONEncode,http,snapshot());if ok then text.Text=raw;tell('JSON ready to copy.') end end)
 button(transfer,'Import JSON',UDim2.new(.5,6,0,103),UDim2.new(.5,-18,0,27),function() local data=decode(text.Text);if data then applyProfile(data) else tell('Invalid configuration JSON.') end end)
 saved=readProfile()
 if saved then autoload=saved.autoload==true;updateAuto();if autoload then task.defer(function() if alive then applyProfile(saved) end end) end
 elseif type(writefile)~='function' or type(readfile)~='function' then tell('Local storage unavailable; use JSON import/export.') end
end
-- Local reference snapshot: roles and perksConfig, 2026-12-07.
do
 local encyclopedia=game:GetService('HttpService'):JSONDecode([===[{"Roles":[{"id":"civilian","name":"Civilian","description":"Trust is a death sentence. Unmask the liars and vote out every member of the Mafia to secure a Town victory.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Do not guess out loud without a reason.","Discussion":"Say what you saw and where you saw it.","Night":"You have no power tonight. Stay near other people and watch who walks off alone.","Day":"Look at the body and remember where it was.","Voting":"Vote for the person you have a reason to doubt."}},{"id":"detainer","name":"Detainer","description":"Caged souls tell no lies. Lock a suspect away each night to isolate threats and help the Town purge the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Locking up an innocent helps the Mafia.","Discussion":"Press {detain} on your suspect. They spend tonight in your cell.","Night":"If you locked someone up, they are in your cell. Question them. They cannot act or be killed.","Day":"Watch the room. You pick who to lock up in the discussion.","Voting":"Vote for whoever would not explain themselves."}},{"id":"detective","name":"Detective","description":"Shadows leave scars. Scan the footprints of the players to expose their location and guarantee a Town victory.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"If the Mafia learn what you are, you are next.","Discussion":"Say what you found. Do not say that you are the Detective.","Night":"Press {investigate} for night vision. Hold {scan} on fresh footprints to see who made them.","Day":"Your tools only work at night. Remember whose tracks you followed.","Voting":"Vote for the name your scanner gave you."}},{"id":"doctor","name":"Doctor","description":"Defy the grave. Stitch the wounded back together to keep your allies alive and outnumber the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"A hurt stranger can be bait.","Discussion":"If you saved someone, think hard before you say so.","Night":"Press {heal} on a downed player to revive them. One revive a night, but cures are unlimited.","Day":"Say nothing about who you saved yet. It marks you both.","Voting":"Vote with the people you know are real."}},{"id":"jester","name":"Jester","description":"Paint a target on your back. Trick the Town into executing you at the voting phase to claim a solo victory from beyond the grave.","category":"Neutral","seasonal":false,"guide":{"objective":"Get the Town to vote you out. That is the whole job.","warning":"Do not get killed at night. That is a loss.","Discussion":"Argue badly on purpose. Make them want you gone.","Night":"Do something odd where people can see you.","Day":"Act guilty. You want them to pick you.","Voting":"Get them to vote you out. That is a win."}},{"id":"mafia","name":"Mafia","description":"Hunt in silence. Blend with the sheep, then extinguish every last Town member until the night belongs entirely to you.","category":"Mafia","seasonal":false,"guide":{"objective":"Kill someone each night until your side has the numbers.","warning":"Kill someone every night.","Discussion":"Give a normal answer. Do not defend your partners too hard.","Night":"Press {shoot} to shoot or {stab} to stab. Press {emp} to cut the lights. If nobody kills for two nights, one of you dies instead.","Day":"Act like everyone else. Look at the body.","Voting":"Vote with the crowd, not against it."}},{"id":"vigilante","name":"Vigilante","description":"Rogue justice. Execute who you believe is Mafia to save the Town, but a mistaken shot will cost your own life.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Only shoot when you are sure.","Discussion":"Press {shoot} to fire once. Everyone sees who fired. Hitting Town or the Jester kills you.","Night":"Your gun only works in the discussion. Tonight, watch who acts suspicious.","Day":"Look for a reason before you use your shot.","Voting":"Voting is safer than shooting. Use it."}},{"id":"witch","name":"Witch","description":"Weave a hex. Silence a player's voice each night to dismantle the Town and ensure you and the Mafia win.","category":"Mafia","seasonal":false,"guide":{"objective":"Kill someone each night until your side has the numbers.","warning":"A silenced player still points fingers.","Discussion":"Blend in. Nobody knows the Witch is here.","Night":"Press {silence} to shut someone up until the next night. Press {emp} to cut the lights.","Day":"Your target cannot speak. Let them look guilty.","Voting":"Vote with the Mafia, but not too obviously."}},{"id":"judge","name":"Judge","description":"The final arbiter. Every ballot is laid bare before you. Break voting ties to force executions and cleanse the Town of the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Save your call for a real tie.","Discussion":"Stay quiet about being the Judge until you need to be.","Night":"You have no power tonight. Keep track of who talks to who.","Day":"Watch the room. You may have to settle the vote.","Voting":"You can see every vote as it is cast. If the vote ties, press {verdict} to break it."}},{"id":"suppressor","name":"Suppressor","description":"Cut the strings. Strip a player's right to vote during trials in order to swing the ballots in favour of the Town.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Block the wrong person and you silence your own side.","Discussion":"Press {suppress} to stop one person voting today.","Night":"You have no power tonight. Work out whose vote you want gone.","Day":"Pick the person whose vote you trust least.","Voting":"One blocked vote can change the whole result."}},{"id":"bodyguard","name":"Bodyguard","description":"Bound by blood. Protect your assigned target at all costs; if they die, you perish. Keep them breathing to win with your team, albeit the Mafia or the Town.","category":"Dynamic","seasonal":false,"guide":{"objective":"You win with the player you guard. If they die, you die.","warning":"You die when they die.","Discussion":"Do not say who you are guarding.","Night":"Stay close to the player you guard.","Day":"Keep them alive and keep them calm.","Voting":"Vote to protect them."}},{"id":"phantom","name":"Phantom","description":"Arbiter of the dying. When blood is spilled, reap the soul to grow stronger or spare the body to bind it to you. Survive with two souls or a spared player still breathing.","category":"Neutral","seasonal":true,"guide":{"objective":"Reap two souls, or keep someone you spared alive. And survive.","warning":"Invisibility creeps back slowly. A reaped soul refills it at once.","Discussion":"You can be voted out. Keep suspicion off you and off anyone you spared.","Night":"When blood is spilled, hold {kill} on the body to reap it or press {save} to spare it. {invisible} vanishes, and doors won't stop you. The bar creeps back slowly; a reap refills it.","Day":"Every reap is announced. Act like you were never there.","Voting":"Vote to keep yourself and your Haunted alive."}},{"id":"snowspirit","name":"Snow Spirit","description":"An icy gaze. Numb the abilities of those around you from the shadows. Outlast the frost and survive until the very end to win.","category":"Neutral","seasonal":true,"guide":{"objective":"Freeze the ones who would act, and outlast everyone.","warning":"Freezing lasts one day only.","Discussion":"Let the frozen one struggle to explain.","Night":"Press {freeze} to freeze someone's power for the next day.","Day":"Your target cannot use their ability.","Voting":"Vote to keep yourself alive."}},{"id":"saboteur","name":"Saboteur","description":"Feed the paranoia. Seal doors, closets and lockers to cage them where they stand, and litter the floor with traps. Every door you lock drives the Veil's corruption deeper.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Every door you lock can be unlocked again.","Discussion":"Blame the locked doors on somebody else.","Night":"Press {lock} on doors to lock them. Every lock fills your bar.","Day":"Your locks stay shut. The Janitor can only undo them at night.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"janitor","name":"Janitor","description":"Clean up the carnage. Wipe away the wreckage left behind by the Saboteur and protect them; survive with the Town to win.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Cleaning takes time. Do not get caught doing it.","Discussion":"Say where you saw the mess. Do not say that you are the Janitor.","Night":"Press {cleanup} on locked doors, traps and gas to clear them away.","Day":"Your tools only work at night. Remember where the mess is.","Voting":"Vote for whoever was near what you cleaned."}},{"id":"harbinger","name":"Harbinger","description":"Herald of what is coming. Call a player's role aloud before the Town. Call it truly and the sky strikes them down. Call it falsely and it takes you instead.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Only call a role you are sure of.","Discussion":"Press {guess} to call a player's role. Right kills them, wrong kills you.","Night":"Your omen only works in the discussion. Tonight, work out who is what.","Day":"Listen for someone claiming a role. Get people to say what they are.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"mirage","name":"Mirage","description":"No blade, no poison. Only dread. Haunt the Town night after night and let a rising Terror pull their minds apart while your hands stay clean.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"You cannot kill. Do not get cornered.","Discussion":"Agree with whoever you haunted. It makes them worse.","Night":"Press {haunt} to haunt someone. You never need a weapon.","Day":"Your target sees things. Let them sound mad.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"poisoner","name":"Poisoner","description":"Patience kills slower. Draw a toxin from the Veil's power, detonate it into a lingering gas, and let anyone who stays inside rot. Stepping out slows the rot. It never undoes it.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Your own gas will kill you too.","Discussion":"Say you were nowhere near the gas.","Night":"Press {use} to drop the potion, then {use} again to set it off.","Day":"Gas keeps working after people walk out of it.","Voting":"Keep the bar climbing. The vote matters less to you."}}],"Perks":[{"name":"Cheap Trick","description":"Stage an attack on yourself to sell your innocence.\n\n    - Once per game, shared between the stab and shot choices.\n    - Uses the Mafia's attack for the night and puts you into the normal wounded state.\n    - A Doctor must save you before you bleed out.\n    - PC: tap the perk key or card to get stabbed; hold for 0.6 seconds to automatically get shot.\n    - Console: tap D-pad Down to get stabbed; hold for 0.6 seconds to automatically get shot.\n    - Mobile: use the separate stab and shot buttons on the left.\n    - Works for Mafia and Witch. Unavailable while detained.","image":"rbxassetid://128726172764892","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"Stage an attack on yourself to sell your innocence."},{"name":"The Boogeyman","description":"You slip from one hiding place into another.\n\n    - While hidden in a locker, look at another one and activate to blink into it.\n    - Once per night.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://122565116012829","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"You slip from one hiding place into another."},{"name":"Hardened Vitality","description":"Your body resists collapse against all odds.\n\n    - You survive longer while wounded before dying.\n    - Gives the Doctor more time to save you.","image":"rbxassetid://104313089589843","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your body resists collapse against all odds.","cardText":"A stubborn heart takes its time."},{"name":"Stronger Flashlight","description":"Your light cuts deeper into the dark.\n\n    - Flashlight beam strength increased by 66%.","image":"rbxassetid://100631285673187","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your light cuts deeper into the dark."},{"name":"Paranoia","description":"Your senses sharpen around the fallen.\n\n    - Heartbeats pound when a corpse or wounded player is near.\n    - Helps you locate dead and dying bodies.","image":"rbxassetid://132925575925070","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Your senses sharpen around the fallen."},{"name":"Adapted Eyesight","description":"Your eyes strain to pierce the dark.\n\n    - Activate at night for a short burst of night vision that even an EMP cannot blind.\n    - Your sight turns blurred and noisy while it lasts.\n    - The Mafia see your eyes glow bright green. Once per night.","image":"rbxassetid://112951184726183","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"Your eyes strain to pierce the dark."},{"name":"SOS","description":"Your desperate call alerts your saviors.\n\n    - When attacked, a signal appears over your wounded body.\n    - Visible to the Doctor, giving them a chance to save you.","image":"rbxassetid://132025110975121","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Your desperate call alerts your saviors."},{"name":"Paramedic","description":"Your care keeps allies clinging to life.\n\n    - Aim at a wounded player and activate to stabilize them.\n    - Extends their wounded state by 4 seconds.\n    - Only one Paramedic can stabilize each wounded player.","image":"rbxassetid://93010464314432","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your care keeps allies clinging to life."},{"name":"Reverberate","description":"The walls whisper back everything that moves.\n\n    - After hiding in a locker for 10 seconds, nearby players are slowly revealed through walls.\n    - Reaches 40 studs and lingers on the dead.","image":"rbxassetid://82067217636166","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"The walls whisper back everything that moves."},{"name":"Solitary Thoughts","description":"In perfect isolation, your mind reaches out.\n\n    - After 15 seconds completely alone, you enter Solitude.\n    - In Solitude, every player is slowly revealed through walls.\n    - Ends when anyone comes close or into view.","image":"rbxassetid://94507805686210","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"In perfect isolation, your mind reaches out."},{"name":"Beneath the Radar","description":"You slip beneath every watchful eye.\n\n    - Attempts to reveal your location to the Mafia are blocked.\n    - You are notified each time an attempt is blocked.","image":"rbxassetid://113090549517367","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"You slip beneath every watchful eye."},{"name":"Silencer","description":"Your firearm strikes with deadly silence.\n\n    - Gunshots are suppressed, quiet and show no screen flash to others.\n    - Your target stays downed for longer. Does not stack with the victim's Hardened Vitality.\n\n    For witch:\n    - Players you silence can still type, but their messages are silently dropped and never reach anyone.","image":"rbxassetid://93580669119751","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your firearm strikes with deadly silence."},{"name":"Deception","description":"Your enemies hear danger where there is none.\n\n    - Activate to play a fake gunshot away from all Mafia, drawing attention elsewhere.\n    - Twice per night per Mafia member.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://78619492284167","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your enemies hear danger where there is none."},{"name":"Bloodlust","description":"Your hunger for blood fuels deadly precision.\n\n    - Knife attacks kill instantly, skipping the wounded phase.\n    - Your stabs are louder and unmistakable.\n    - Shared cooldown: once anyone's Bloodlust stab kills instantly, stabs wound normally for the next two nights.\n\n    For witch:\n    - You may silence two different players each night instead of one.","image":"rbxassetid://81464163936517","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"Your hunger for blood fuels deadly precision."},{"name":"Advanced EMP Device","description":"Overclock the syndicate's EMP.\n\n    - Every Mafia member carries an EMP that cuts every flashlight on the map, twice per night, shared across the team.\n    - With this perk equipped, the blackouts you set off last 5 seconds instead of 3.5.\n\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://131701719312543","category":"Mafia","rarity":"Enhanced","vaulted":false,"classic":"Plunge the night into darkness.\n\n    - Activate to disable every flashlight on the map for 5 seconds.\n    - Twice per night, shared across the Mafia.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","shortDescription":"Overclock the syndicate's EMP."},{"name":"Dead Hard","description":"Activatable Perk. You can take a beating.\n\n    - Once per night, tap into your adrenaline bank to avoid damage.\n    - Activate to gain Endurance for the next 0.5 seconds: one hit that would drop you is shrugged off entirely.\n    - Tanking a hit sets off the endurance glow and a burst of speed, as tradition demands.\n    - Yes, this is from the wrong game. No, we are not adding hooks.\n\n    \"I swear he could dodge bullets.\" - Unknown, Notebook","image":"rbxassetid://87017471181854","category":"Town","rarity":"Elite","vaulted":true,"shortDescription":"Activatable Perk. You can take a beating."},{"name":"Hard Edit","description":"Passive. Your shot deserves an audience.\n\n    - Massively boosts your chances of rolling Vigilante.\n    - As the Vigilante, your shot becomes a 15 second edit on everyone's screen. Phonk, speed ramps, whip pans, the works.\n    - The bullet lands on the beat drop. Obviously.\n    - Not the Vigilante? It does nothing. Skill issue.\n\n    \"bro really thought nobody was watching\" - the comments","image":"rbxassetid://103885420338045","category":"Town","rarity":"Elite","vaulted":true,"shortDescription":"Passive. Your shot deserves an audience."},{"name":"Death Marked","description":"Once chosen, your prey has nowhere to hide.\n\n    - Aim at a player and activate to mark them. Once per night.\n    - Marked players stay highlighted to evil players through walls.\n    - Marked players can be shot inside lockers.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://85377680110385","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"Once chosen, your prey has nowhere to hide."},{"name":"Quick Draw","description":"Your shots come faster than they expect.\n\n    - Your gun fires almost the instant you draw it.\n    - 1 in 6 chance to misfire. A misfire costs nothing: line up the shot again.\n\n    For witch:\n    - Your silence has unlimited range, but a 1 in 6 chance to fail.","image":"rbxassetid://81279842689306","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your shots come faster than they expect."},{"name":"Without a Trace","description":"Your actions leave no evidence behind.\n\n    - Victims' corpses turn pitch black, unidentifiable and impossible to report.\n    - They leave no corpse outline, even to the Detective.\n    - While active, you leave no footprints or handprints.\n\n    For witch:\n    - Activate to wipe ALL footprints and handprints (from every role) within 50 studs. Once per night.","image":"rbxassetid://136453229089706","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your actions leave no evidence behind."},{"name":"Identity Fraud","description":"You wear your victims like a mask.\n\n    - Once per match, activate near the corpse of someone you killed.\n    - You take their appearance and name; the body wears your old face.\n\n    For witch:\n    - Activate during the day to permanently become a regular Mafia (you gain the kill kit and lose your silence). Once per match.","image":"rbxassetid://126410490636086","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"You wear your victims like a mask."},{"name":"[REDACTED]","description":"Your identity is struck from the record.\n\n    - Activate at night to hide yourself behind a glitched black box until morning.\n    - Once per night, for every Mafia member who has it.\n\n    For witch:\n    - Players you silence are censored: their head is hidden so they cannot even nod during the discussion. Expires at night.","image":"rbxassetid://113329104670705","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"Your identity is struck from the record."},{"name":"Survivor's Surge","description":"Adrenaline floods your veins.\n\n    - When wounded, you stay upright in a faster hurting walk instead of crawling.\n    - A pulsing red aura marks your struggle to everyone around you.\n    - But your body gives out a few seconds sooner.","image":"rbxassetid://135717947285626","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Adrenaline floods your veins."},{"name":"All Seeing Eye","description":"The dark hides nothing from your gaze.\n\n    - Once per night, send out a pulse that reveals every player within 200 studs for 12 seconds.\n    - Revealed players can be shot inside lockers.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://94124941688185","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"The dark hides nothing from your gaze."},{"name":"Parting Dread","description":"Your last breath leaves fear behind.\n\n    - When you die, living players within 24 studs rise to at least 65% Terror.\n    - At the table, only your five nearest living neighbors are affected, at 55% Terror.\n    - Your kin in the Veil are spared.\n    - Higher Terror is preserved. A Doctor can calm the fear.\n    - The Terror feeds the Veil's Corruption as usual.","image":"rbxassetid://84221439378931","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"Your last breath leaves fear behind."},{"name":"Communion","description":"You are given, so that you may give.\n\n    - Aim at a living member of the Veil and activate to channel your power into them.\n    - Two of your charges become one of theirs. The Veil taxes every gift.\n    - Give as often as you can afford. You cannot channel into yourself.","image":"rbxassetid://89537488942891","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"You are given, so that you may give."},{"name":"I, Puppeteer","description":"Their strings were always yours to pull.\n\n    - Activate, then press a player to seize their body for 10 seconds.\n    - You walk as them and wield their light; they can only watch.\n    - Their perks and abilities stay beyond your reach.\n    - Kin revealed when the Veil parts cannot be seized.\n    - They can fight the strings: every mark they time cleanly cuts up to a second off your hold.\n    - Once per night.","image":"rbxassetid://89115093554827","category":"Veil","rarity":"Elite","vaulted":false,"shortDescription":"Their strings were always yours to pull."},{"name":"Pallbearer","description":"No mantle of the Congregation is buried with its bearer.\n\n    - When a Veil member dies or leaves, their role lies unclaimed.\n    - Activate at night to open the list of unclaimed mantles and take one as your own.\n    - Your old role is abandoned forever; there is no switching back.\n    - A mantle whose bearer still lives cannot be claimed.","image":"rbxassetid://120568478447659","category":"Veil","rarity":"Enhanced","vaulted":false,"shortDescription":"No mantle of the Congregation is buried with its bearer.","cardText":"The mask outlives the mourner."},{"name":"Minigun","description":"A perfectly balanced addition to the Congregation's toolkit.\n\n    - Activate to exchange your flashlight for a minigun. Activate again to put it away.\n    - Hold LMB to spin up and fire. Anyone hit dies instantly, with no wounded phase.\n    - Clearly audible across the entire map, which is a fair and proportionate drawback.\n    - The community said the Veil \"might as well have a minigun\". We listened. You're welcome.","image":"rbxassetid://139262800101880","category":"Veil","rarity":"Elite","vaulted":true,"shortDescription":"A perfectly balanced addition to the Congregation's toolkit."},{"name":"Perception","description":"At night, nearby sounds leave a trace.\n\n    - Rings mark where gunshots, stabs and other sounds came from.\n    - Sounds behind you appear at the edge of the screen.\n    - Only sounds within 60 studs leave a mark.\n    - Steady background noise leaves no trace.","image":"rbxassetid://102931477079177","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"At night, nearby sounds leave a trace."},{"name":"Sixth Sense","description":"A psychic echo answers every kill.\n\n    - When you kill a player, their true role is whispered only to the Mafia.\n    - The reveal appears in the syndicate (Mafia) chat, seen by no one else.\n\n    For witch:\n    - Activate on a teammate to grant THEM Sixth Sense for the night (their kills reveal roles to the Mafia).","image":"rbxassetid://115878581414712","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"A psychic echo answers every kill."},{"name":"Face Value","description":"Even in death, no secrets remain.\n\n    - On death, a blue flame over your corpse reveals your name and role to all.","image":"rbxassetid://124758019727020","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"Even in death, no secrets remain."},{"name":"Strange Encounters","description":"A presence lingers just beyond the dark.\n\n    - At night, players you can directly see within 75 studs are scanned and outlined in gold.\n    - At the table, you know who you previously saw.","image":"rbxassetid://129592983718085","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"A presence lingers just beyond the dark."},{"name":"Sinking Ship","description":"If you go down, you do not go down alone.\n\n    - A Doctor who pulls you off the ground dies where they kneel.\n    - You die with them, instantly, before the revive ever lands.\n    - Poison and terror can still be treated safely.","image":"rbxassetid://109478461857693","category":"Veil","rarity":"Enhanced","vaulted":false,"shortDescription":"If you go down, you do not go down alone."},{"name":"Last Rites","description":"Every death in the Congregation is owed back to you.\n\n    - Each Veil member who dies, by any means, grants you a surge of bonus power charges.\n    - On top of the charge every death already feeds the Veil.","image":"rbxassetid://140095347484306","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"Every death in the Congregation is owed back to you."},{"name":"No Rest For The Damned","description":"Death cannot dismiss you from the Congregation.\n\n    - When you die, your voice still carries to the Veil, marked [DEAD].\n    - You keep reading the main channel, but you can never speak in it.\n    - You may only spectate your surviving kin.","image":"rbxassetid://129980540151183","category":"Veil","rarity":"Elite","vaulted":false,"shortDescription":"Death cannot dismiss you from the Congregation."}]}]===])
 -- Public perk definitions only; no player inventory reads.
 local function perkIntro(description)
  if type(description)~='string' then return nil end
  local line=description:match('^%s*([^\r\n]+)')
  return line and line:gsub('%s+$','') or nil
 end
 local nativeConfig,nativeUI
 pcall(function() nativeConfig=require(RS.shared.configurations.perksConfig) end)
 pcall(function() nativeUI=require(RS.client.reactScreens.NoirApp.PerksUI) end)
 local excludedPerkIds={noscoper=true,sovietEmp=true,eagle500kg=true}
 local excludedPerkNames={['xXx_N0SC0P3R_xXx']=true,['Soviet EMP']=true,['Eagle 500KG']=true}
 local byName={}
 for _,entry in ipairs(encyclopedia.Perks) do byName[entry.name]=entry end
 if type(nativeConfig)=='table' and type(nativeConfig.perks)=='table' then
  for id,definition in pairs(nativeConfig.perks) do
   if not excludedPerkIds[id] and type(definition)=='table' and type(definition.perkName)=='string' and not excludedPerkNames[definition.perkName] and type(definition.description)=='string' then
    local entry=byName[definition.perkName]
    if not entry then
     entry={name=definition.perkName};table.insert(encyclopedia.Perks,entry);byName[entry.name]=entry
    end
    entry.id=id
    entry.description=definition.description:gsub('%s+$','')
    entry.shortDescription=perkIntro(entry.description)
    entry.image=definition.image or entry.image
    entry.rarity=definition.rarity or entry.rarity
    entry.category=definition.category or (definition.positive and 'Town' or 'Mafia')
    entry.vaulted=definition.vaulted==true
    if type(definition.classic)=='table' and type(definition.classic.description)=='string' then
     entry.classic=definition.classic.description:gsub('%s+$','')
    end
   end
  end
 end
 for _,entry in ipairs(encyclopedia.Perks) do
  entry.shortDescription=entry.shortDescription or perkIntro(entry.description) or ''
  if entry.id and type(nativeUI)=='table' then
   pcall(function()
    local image=nativeUI.getCardImage(entry.id)
    if type(image)=='string' and image~='' then
     local offset,rect=Vector2.zero,Vector2.zero
     if type(nativeUI.CardImages)=='table' and nativeUI.CardImages[entry.id]~=nil then
      offset=nativeUI.cardArtOffset(entry.id)
      rect=nativeUI.CardArtRectSize
     end
     entry.cardImage=image;entry.cardOffset=offset;entry.cardRect=rect
    end
   end)
  end
 end
 local ts=game:GetService('TextService')
 local factionTint={Town=rgb('44DD77'),Mafia=rgb('FF5555'),Veil=rgb('FFDD00'),Neutral=rgb('BB77FF'),Dynamic=rgb('AAAAAA')}
 -- Concise summaries derived from each role's original guide and description.
 local summaries={
  civilian="Observe suspicious behavior, share evidence and vote out the Mafia. You have no special night ability.",
  detainer="Choose a suspect during discussion to lock up for the night. They cannot act or be killed while detained.",
  detective="Use night vision and scan fresh footprints at night to identify who left them. Share your findings with Town.",
  doctor="Revive one downed player per night and cure harmful conditions. Keep Town members alive.",
  jester="Convince the Town to execute you by voting. Being killed at night does not win the game.",
  mafia="Shoot or stab players at night and use EMP to cut the lights. Eliminate Town until your team has the numbers.",
  vigilante="Shoot one suspect during discussion. Killing a Town member or Jester costs you your own life.",
  witch="Silence a player at night until the next night. Use EMP and help the Mafia win.",
  judge="See the live vote totals during voting and break a tie with your verdict.",
  suppressor="During discussion, block a chosen player's vote for that day.",
  bodyguard="Protect your assigned player. You win with their team and die if they die.",
  phantom="Reap two souls or keep a spared player alive, then survive. Use invisibility to move undetected.",
  snowspirit="Freeze a player's ability for the next day and survive until the end.",
  saboteur="Lock doors, closets and lockers and place traps at night to build the Veil's corruption.",
  janitor="Clear locked doors, traps and gas at night. Undo the Saboteur's work and help Town win.",
  harbinger="During discussion, guess another player's role. A correct guess kills them; an incorrect one kills you.",
  mirage="Haunt players at night to raise Terror and fill the Veil's corruption bar. You cannot kill directly.",
  poisoner="Place a potion and detonate it into lingering poisonous gas. Build the Veil's corruption; your gas can hurt you too."
 }
 local function guideText(entry)
  local summary=summaries[entry.id]
  if not summary then return '' end
  local sections={'IN-GAME SUMMARY\n'..summary}
  local g=entry.guide
  local function readable(value)
   return (value:gsub('{([%w_]+)}',function(action) return action:sub(1,1):upper()..action:sub(2) end))
  end
  if type(g)=='table' then
   if type(g.Day)=='string' and g.Day~='' then
    local day={'DAY SUMMARY',readable(g.Day)}
    if type(g.Discussion)=='string' and g.Discussion~='' then day[#day+1]='Discussion: '..readable(g.Discussion) end
    if type(g.Voting)=='string' and g.Voting~='' then day[#day+1]='Voting: '..readable(g.Voting) end
    sections[#sections+1]=table.concat(day,'\n')
   end
   if type(g.Night)=='string' and g.Night~='' then sections[#sections+1]='NIGHT SUMMARY\n'..readable(g.Night) end
  end
  return table.concat(sections,'\n\n')
 end
 local function entryText(entry,classic)
  local desc=classic and entry.classic or entry.description
  if entry.shortDescription and not classic then
   local intro=desc:match('^[^\n]+')
   local body=entry.shortDescription==intro and desc:sub(#intro+1):gsub('^%s+','') or desc
   local caption=entry.cardText and ('PRINTED CARD CAPTION\n'..entry.cardText..'\n\n') or ''
   return caption..'CONFIGURATION CAPTION\n'..entry.shortDescription..'\n\nPERK DETAILS\n'..body
  end
  local guide=guideText(entry)
  return guide~='' and (guide..'\n\nROLE DESCRIPTION\n'..desc) or desc
 end
 local function plain(entry,classic)
  return entry.name..(classic and ' (Classic): ' or ': ')..entryText(entry,classic)
 end
 local function copyText(value)
  local fn=type(setclipboard)=='function' and setclipboard or (type(toclipboard)=='function' and toclipboard)
  if not fn then return false end
  return pcall(fn,value)
 end
 local function make(tab)
  local entries=encyclopedia[tab]
  table.sort(entries,function(a,b) return a.name:lower()<b.name:lower() end)
  local c=card(tab,tab..' encyclopedia',tab=='Roles' and 'Role summary, day and night guidance, and original description.' or 'Search perk captions, details, factions and rarity.',440)
  local search=new('TextBox',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,0,31),Text='',PlaceholderText='Search '..tab:lower()..'...',ClearTextOnFocus=false,TextSize=14,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},c);round(search,7);paint(search,'BackgroundColor3','raised');paint(search,'TextColor3','ink');paint(search,'PlaceholderColor3','muted')
  new('UIPadding',{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},search)
  local filters=tab=='Roles' and {'All','Town','Mafia','Veil','Neutral','Dynamic'} or {'All','Town','Mafia','Veil','Vaulted'}
  local chosenFilter='All';local filterButtons={}
  local left=frame(c,UDim2.fromOffset(12,134),UDim2.new(.41,-15,0,265),'nav',8)
  local list=new('ScrollingFrame',{Position=UDim2.fromOffset(5,5),Size=UDim2.new(1,-10,1,-10),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,0),Active=true},left);paint(list,'ScrollBarImageColor3','accent')
  local right=frame(c,UDim2.new(.41,4,0,134),UDim2.new(.59,-16,0,265),'nav',8)
  local heading=label(right,'Select an entry',UDim2.fromOffset(11,6),UDim2.new(1,-55,0,22),'ink',15,true)
  local meta=label(right,'',UDim2.fromOffset(11,30),UDim2.new(1,-20,0,18),'muted',11)
  local detailScroll=new('ScrollingFrame',{Position=UDim2.fromOffset(9,53),Size=UDim2.new(1,-18,1,-64),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.fromOffset(0,0),ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,Active=true},right);paint(detailScroll,'ScrollBarImageColor3','accent')
  local detail=new('TextBox',{Position=UDim2.fromOffset(3,0),Size=UDim2.new(1,-10,0,30),Text='',TextEditable=false,ClearTextOnFocus=false,MultiLine=true,TextWrapped=true,TextSize=13,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,BackgroundTransparency=1,BorderSizePixel=0},detailScroll);paint(detail,'TextColor3','ink')
  local status=label(c,'Select a result to read its description. ⧉ copies it.',UDim2.fromOffset(12,408),UDim2.new(1,-24,0,21),'muted',11)
  local current=nil;local usingClassic=false;local manualCopy=false;local rows={}
  local cardArt=tab=='Perks' and new('ImageLabel',{Position=UDim2.fromOffset(3,4),Size=UDim2.new(1,-12,0,300),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,Visible=false},detailScroll) or nil
  local classicButton
  local function layoutDetail()
   local width=math.max(100,detail.AbsoluteSize.X/math.max(.1,scale.Scale))
   local height=math.max(35,math.ceil(ts:GetTextSize(detail.Text,13,Enum.Font.Gotham,Vector2.new(width,100000)).Y)+18)
   local artHeight=cardArt and cardArt.Visible and 308 or 0
   detail.Position=UDim2.fromOffset(3,artHeight);detail.Size=UDim2.new(1,-10,0,height);detailScroll.CanvasSize=UDim2.fromOffset(0,height+artHeight+4)
  end
  local function show(entry,classic)
   current=entry;usingClassic=classic==true and entry.classic~=nil;manualCopy=false
   heading.Text=entry.name
   meta.Text=entry.category..(entry.rarity and ('  /  '..entry.rarity) or '')..(entry.vaulted and '  /  VAULTED' or '')..(entry.seasonal and '  /  SEASONAL (disabled in snapshot)' or '')
   if cardArt then
    cardArt.Image=entry.cardImage or entry.image or ''
    cardArt.ImageRectOffset=entry.cardOffset or Vector2.zero
    cardArt.ImageRectSize=entry.cardRect or Vector2.zero
    cardArt.Visible=(entry.cardImage~=nil or entry.image~=nil) and not usingClassic
   end
   detail.TextEditable=false;detail.Text=entryText(entry,usingClassic)
   classicButton.Visible=entry.classic~=nil;classicButton.Text=usingClassic and 'Standard' or 'Classic'
   detailScroll.CanvasPosition=Vector2.zero;layoutDetail()
  end
  local function copy(entry,classic)
   show(entry,classic)
   local value=plain(entry,classic)
   if copyText(value) then
    status.Text='Copied '..entry.name..(classic and ' (Classic)' or '')..' — paste in chat with Ctrl+V.'
   else
    manualCopy=true;detail.TextEditable=true;detail.Text=value;layoutDetail()
    status.Text='Clipboard unavailable. Select the text and press Ctrl+C.'
    detail:CaptureFocus()
    pcall(function() detail.CursorPosition=#value+1;detail.SelectionStart=1 end)
   end
  end
  button(right,'⧉',UDim2.new(1,-43,0,5),UDim2.fromOffset(34,28),function() if current then copy(current,usingClassic) end end).TextSize=19
  classicButton=button(c,'Classic',UDim2.new(1,-106,0,105),UDim2.fromOffset(94,22),function() if current and current.classic then show(current,not usingClassic) end end);classicButton.Visible=false
  bind(detailScroll:GetPropertyChangedSignal('AbsoluteSize'),layoutDetail)
  bind(scale:GetPropertyChangedSignal('Scale'),layoutDetail)
  bind(detail.FocusLost,function() if manualCopy and current then show(current,usingClassic) end end)
  local rowHeight=tab=='Perks' and 88 or 39;local rowStep=rowHeight+4
  for index,e in ipairs(entries) do
   local entry=e
   local row=frame(list,UDim2.fromOffset(0,0),UDim2.new(1,-5,0,rowHeight),'surface',6)
   if entry.image then
    new('ImageLabel',{Position=UDim2.fromOffset(5,5),Size=UDim2.fromOffset(28,28),BackgroundTransparency=1,Image=entry.image,ScaleType=Enum.ScaleType.Fit},row)
   else
    local chip=new('TextLabel',{Position=UDim2.fromOffset(5,5),Size=UDim2.fromOffset(28,28),BackgroundColor3=factionTint[entry.category] or rgb('AAAAAA'),Text=entry.name:sub(1,1),TextColor3=rgb('101010'),Font=Enum.Font.GothamBold,TextSize=14,BorderSizePixel=0},row);round(chip,6)
   end
   local titleButton=new('TextButton',{Position=UDim2.fromOffset(38,2),Size=UDim2.new(1,-76,0,20),Text=entry.name,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,AutoButtonColor=false,BorderSizePixel=0},row);paint(titleButton,'TextColor3','ink')
   bind(titleButton.Activated,function() show(entry,false) end)
   local group=label(row,entry.category..(entry.rarity and (' / '..entry.rarity) or ''),UDim2.fromOffset(38,20),UDim2.new(1,-76,0,15),'muted',10)
   if tab=='Perks' then
    local short=label(row,entry.cardText or entry.shortDescription,UDim2.fromOffset(8,37),UDim2.new(1,-16,0,rowHeight-41),'muted',11)
    short.TextWrapped=true;short.TextYAlignment=Enum.TextYAlignment.Top;short.TextTruncate=Enum.TextTruncate.AtEnd
   end
   local cp=button(row,'⧉',UDim2.new(1,-34,0,6),UDim2.fromOffset(28,27),function() copy(entry,false) end);cp.TextSize=17
   rows[#rows+1]={entry=entry,frame=row,words=(entry.name..' '..entry.category..' '..(entry.rarity or '')..' '..entry.description..' '..(entry.shortDescription or '')..' '..(entry.cardText or '')..' '..guideText(entry)..' '..(entry.classic or '')..(entry.vaulted and ' vaulted' or '')..(entry.seasonal and ' seasonal' or '')):lower()}
  end
  local countLabel=label(c,'',UDim2.fromOffset(12,105),UDim2.new(1,-128,0,22),'muted',11)
  local function filter()
   local query=search.Text:lower();local count=0;local first=nil;local retained=false
   for _,row in ipairs(rows) do
    local entry=row.entry;local match=chosenFilter=='All' or chosenFilter==entry.category or (chosenFilter=='Vaulted' and entry.vaulted)
    if match then for word in query:gmatch('%S+') do if not row.words:find(word,1,true) then match=false;break end end end
    row.frame.Visible=match
    if match then
     row.frame.Position=UDim2.fromOffset(0,count*rowStep);count+=1;first=first or entry
     if entry==current then retained=true end
    end
   end
   countLabel.Text=string.format('%d / %d entries',count,#entries)
   list.CanvasSize=UDim2.fromOffset(0,count*rowStep);list.CanvasPosition=Vector2.zero
   if not retained then
    if first then show(first,false) else current=nil;heading.Text='No results';meta.Text='';detail.Text='Try a different search or filter.';classicButton.Visible=false;if cardArt then cardArt.Visible=false;cardArt.Image='' end;layoutDetail() end
   end
  end
  countLabel.Position=UDim2.fromOffset(12,404)
  status.Position=UDim2.fromOffset(12,430);c.Size=UDim2.new(1,-8,0,456)
  classicButton.Position=UDim2.new(1,-106,0,404)
  local function showFilter()
   for name,b in pairs(filterButtons) do b.Text=(name==chosenFilter and '• ' or '')..name end
  end
  for i,name in ipairs(filters) do
   local filterName=name
   local b=button(c,name,UDim2.new((i-1)/#filters,12-(i-1)*24/#filters,0,97),UDim2.new(1/#filters,-28/#filters,0,25),function()
    chosenFilter=filterName;showFilter();filter();status.Text='Filter: '..filterName..' — select an entry to copy.'
   end)
   filterButtons[filterName]=b
  end
  showFilter()
  bind(search:GetPropertyChangedSignal('Text'),filter)
  filter()
 end
 make('Roles');make('Perks')
end

-- Search is a lightweight index of static feature cards, not a per-frame scan.
do
 searchUI.box=new('TextBox',{Position=UDim2.new(1,-306,0,15),Size=UDim2.fromOffset(216,30),Text='',PlaceholderText='Search all features...',ClearTextOnFocus=false,TextSize=12,Font=Enum.Font.Gotham,BorderSizePixel=0},top)
 round(searchUI.box,7);paint(searchUI.box,'BackgroundColor3','raised');paint(searchUI.box,'TextColor3','ink');paint(searchUI.box,'PlaceholderColor3','muted')
 title.Size=UDim2.new(1,-322,0,32)
 local results=frame(scroll,UDim2.fromOffset(0,0),UDim2.new(1,-8,0,60),'surface',12);outline(results);results.LayoutOrder=0;results.Visible=false;searchUI.frame=results
 local info=label(results,'Search results',UDim2.fromOffset(12,9),UDim2.new(1,-24,0,22),'muted',12,true)
 local index={};local previous='ESP'
 for _,entry in ipairs(cards) do
  local tab,c,name,desc=entry[1],entry[2],entry[3],entry[4]
  local keywords={tab,name,desc}
  for _,obj in ipairs(c:GetChildren()) do if obj:IsA('TextButton') or obj:IsA('TextLabel') or obj:IsA('TextBox') then table.insert(keywords,obj:IsA('TextBox') and obj.PlaceholderText or obj.Text) end end
  local record={entry=entry,keywords=table.concat(keywords,' '):lower()}
  record.button=button(results,tab..'  /  '..(name~='' and name or 'Settings'),UDim2.fromOffset(12,40),UDim2.new(1,-24,0,30),function()
   selectTab(tab);local offset=0
   for _,row in ipairs(cards) do if row==entry then break elseif row[1]==tab then offset+=row[2].Size.Y.Offset+9 end end
   scroll.CanvasPosition=Vector2.new(0,math.max(0,offset))
  end)
  record.button.Visible=false;table.insert(index,record)
 end
 bind(searchUI.box:GetPropertyChangedSignal('Text'),function()
  local q=searchUI.box.Text:lower():match('^%s*(.-)%s*$')
  if q=='' then if selected=='Search' then selectTab(previous) end;return end
  if selected~='Search' then previous=selected end
  local count=0
  for _,record in ipairs(index) do
   local match=true;for word in q:gmatch('%S+') do if not record.keywords:find(word,1,true) then match=false;break end end
   record.button.Visible=match;if match then count+=1;record.button.Position=UDim2.fromOffset(12,36+(count-1)*36) end
  end
  info.Text=count==0 and 'No matching features' or (tostring(count)..' matching features')
  results.Size=UDim2.new(1,-8,0,math.max(60,42+count*36))
  selectTab('Search');sub.Text='Select a result to open its setting.'
 end)
end

local drag
bind(top.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag={i.Position,root.Position} end end)
bind(UIS.InputChanged,function(i) if drag and i.UserInputType==Enum.UserInputType.MouseMovement then local d=i.Position-drag[1];local o=drag[2];root.Position=UDim2.new(o.X.Scale,o.X.Offset+d.X,o.Y.Scale,o.Y.Offset+d.Y) end end)
bind(UIS.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 and drag then drag=nil;fit() end end)
-- Share one cursor owner between the menu and armed click teleport.
-- Restore the original state only when both are inactive.
do
 local run=game:GetService('RunService')
 local guiService=game:GetService('GuiService')
 local stepName='KittyMafiaMenuCursor'
 local meetingStep='KittyMafiaMeetingCursor';local phaseConnection=nil
 local saved=nil;local currentPhase=nil
 local pHidden=false;local pWasFree=false;local pDeadline=0
 local pStep='KittyMafiaHiddenPointer'
 local pointerState=nil
 local function restorePointer(restoreVisible)
  local old=pointerState;pointerState=nil
  if not old then return end
  if restoreVisible then
   if UIS.MouseIconEnabled==false then UIS.MouseIconEnabled=old.icon end
   if old.pointer and old.pointer.Parent and old.pointer.Visible==false then old.pointer.Visible=old.visible end
  end
 end
 local function stopHiddenPointer(restoreVisible)
  pHidden=false;pWasFree=false;run:UnbindFromRenderStep(pStep);restorePointer(restoreVisible)
 end
 local function hideReleasedPointer()
  if not alive or not pHidden then return end
  if gui.Enabled or guiService.MenuIsOpen or UIS:GetFocusedTextBox() then
   restorePointer(true);return
  end
  if UIS.MouseBehavior~=Enum.MouseBehavior.Default then
   if pWasFree or os.clock()>pDeadline then stopHiddenPointer(false) end
   return
  end
  pWasFree=true
  local native=pg:FindFirstChild('CustomCursorGui')
  local pointer=native and native:IsA('ScreenGui') and native:FindFirstChild('Cursor')
  if pointer and not pointer:IsA('GuiObject') then pointer=nil end
  if not pointerState then pointerState={icon=UIS.MouseIconEnabled,pointer=pointer,visible=pointer and pointer.Visible or false}
  elseif pointerState.pointer~=pointer then
   restorePointer(true);pointerState={icon=UIS.MouseIconEnabled,pointer=pointer,visible=pointer and pointer.Visible or false}
  end
  if UIS.MouseIconEnabled then pointerState.icon=true;UIS.MouseIconEnabled=false end
  if pointer and pointer.Visible then pointerState.visible=true;pointer.Visible=false end
 end
 local stale=pg:FindFirstChild('KittyMafiaCursorLayer');if stale then stale:Destroy() end
 local cursorLayer=new('ScreenGui',{Name='KittyMafiaCursorLayer',Enabled=false,ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=101,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)
 -- A visible modal button also prevents the default Roblox camera from
 -- recapturing the mouse. Keep its hit region outside the playable area.
 new('TextButton',{Name='CursorModal',Size=UDim2.fromOffset(1,1),Position=UDim2.fromOffset(-4,-4),BackgroundTransparency=1,Text='',AutoButtonColor=false,Active=false,Selectable=false,Modal=true},cursorLayer)
 local fallback=new('TextLabel',{Name='MenuCursorFallback',Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Text='↖',TextSize=24,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Active=false,Selectable=false,Visible=false,ZIndex=100},cursorLayer)
 local function prepareCursor()
  if not saved then saved={behavior=UIS.MouseBehavior,icon=UIS.MouseIconEnabled,phase=currentPhase} end
 end
 local function applyCursor()
  if not alive or not (gui.Enabled or cursorOwner.teleport) or not saved then return end
  if guiService.MenuIsOpen then fallback.Visible=false;cursorLayer.Enabled=false;return end
  if not cursorLayer.Enabled then cursorLayer.Enabled=true end
  if UIS.MouseBehavior~=Enum.MouseBehavior.Default then
   -- Do not overwrite the initial snapshot with a later camera lock request.
   UIS.MouseBehavior=Enum.MouseBehavior.Default
  end
  -- Only draw a fallback for actual Kitty menu interaction, not P release or teleport.
  local native=pg:FindFirstChild('CustomCursorGui')
  local nativePointer=native and native:IsA('ScreenGui') and native.Enabled and native:FindFirstChild('Cursor')
  fallback.Visible=gui.Enabled and not UIS.MouseIconEnabled and not (nativePointer and nativePointer:IsA('GuiObject') and nativePointer.Visible)
  if fallback.Visible then
   local pos=UIS:GetMouseLocation()
   fallback.Position=UDim2.fromOffset(pos.X,pos.Y)
  end
 end
 local bound=false
 local function releaseCursor()
  if bound then run:UnbindFromRenderStep(stepName);bound=false end
  local previous=saved;saved=nil;drag=nil;fallback.Visible=false;cursorLayer.Enabled=false
  -- Respect a native camera/menu that has already chosen a new mouse state.
  if previous and not lifecycle.meeting and currentPhase~=nil and previous.phase==currentPhase and not guiService.MenuIsOpen then
   if UIS.MouseBehavior==Enum.MouseBehavior.Default then UIS.MouseBehavior=previous.behavior end
  end
 end
 local function syncCursor()
  if (gui.Enabled or cursorOwner.teleport) and alive then
   prepareCursor()
   if bound then return end
   applyCursor()
   run:BindToRenderStep(stepName,Enum.RenderPriority.Last.Value+1,applyCursor);bound=true
  else releaseCursor() end
 end
 local function openMenu()
  prepareCursor() -- capture before any visible modal can release the game camera
  gui.Enabled=true
  syncCursor()
 end
 cursorOwner.sync=syncCursor
 local function onPhase(phase)
  if not alive or phase==currentPhase then return end
  stopHiddenPointer(true)
  currentPhase=phase;lifecycle.meeting=phase=='Discussion' or phase=='Voting'
  -- Never replay a mouse snapshot captured during a different game phase.
  saved=nil
  if lifecycle.meeting then
   if lifecycle.releaseMeetingCamera then pcall(lifecycle.releaseMeetingCamera) end
   run:BindToRenderStep(meetingStep,Enum.RenderPriority.Last.Value+5,function()
    if not alive or not lifecycle.meeting or guiService.MenuIsOpen then return end
    -- The native Roblox meeting camera captures the pointer during RMB drag.
    -- Forcing Default here every frame interrupts that capture and causes stutter.
    -- Menu / teleport ownership is handled separately by applyCursor.
    if gui.Enabled or cursorOwner.teleport or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return end
    if UIS.MouseBehavior~=Enum.MouseBehavior.Default then UIS.MouseBehavior=Enum.MouseBehavior.Default end
   end)
  else run:UnbindFromRenderStep(meetingStep) end
  if gui.Enabled or cursorOwner.teleport then prepareCursor() end
  syncCursor()
 end
 task.spawn(function()
  while alive and not phaseConnection do
   local ok,c=pcall(function()
    local svc=existingService('gameService')
    if not alive then return nil end
    local state=svc.gamePhase
    local connection=state:observe(onPhase)
    if not alive then disconnect(connection);return nil end
    return connection
   end)
   if ok and c then if alive then phaseConnection=c else disconnect(c) end;return end
   if alive then task.wait(2) end
  end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function()
  if not gui.Enabled then
   drag=nil
   local focused=UIS:GetFocusedTextBox()
   if focused and focused:IsDescendantOf(gui) then focused:ReleaseFocus() end
  end
  syncCursor()
 end)
 bind(UIS.InputBegan,function(i)
  if i.KeyCode==Enum.KeyCode.P and not gui.Enabled and not guiService.MenuIsOpen and not UIS:GetFocusedTextBox() then
   if pHidden then stopHiddenPointer(true)
   else
    pHidden=true;pWasFree=false;pDeadline=os.clock()+.75
    run:BindToRenderStep(pStep,Enum.RenderPriority.Last.Value+10,hideReleasedPointer)
   end
   return
  end
  if i.KeyCode~=Enum.KeyCode.RightShift or UIS:GetFocusedTextBox() then return end
  if gui.Enabled then gui.Enabled=false else openMenu();fit() end
 end)
 onUnload(function()
  run:UnbindFromRenderStep(meetingStep);if phaseConnection then disconnect(phaseConnection);phaseConnection=nil end
  stopHiddenPointer(true);cursorOwner.sync=nil;cursorOwner.teleport=false;pcall(releaseCursor);pcall(function() cursorLayer:Destroy() end)
 end)
 openMenu()
end
local cameraConnection
local function watchCamera() if cameraConnection then cameraConnection:Disconnect() end;local camera=workspace.CurrentCamera;if camera then cameraConnection=camera:GetPropertyChangedSignal('ViewportSize'):Connect(fit) end;fit() end
bind(workspace:GetPropertyChangedSignal('CurrentCamera'),watchCamera)
unloadHub=function(destroyMenu)
 if lifecycle.closed then return end
 lifecycle.closed=true;alive=false;autoEnabled=false;generation+=1
 -- Explicit teardown before menu destruction, even with deferred Roblox signals.
 for _,group in ipairs({connections,shopSubscriptions,roundSubscriptions,rowConnections,pickerConnections,catalogConnections}) do
  for _,c in pairs(group) do disconnect(c) end;table.clear(group)
 end
 if cameraConnection then disconnect(cameraConnection);cameraConnection=nil end
 for _,cleanup in ipairs(lifecycle.cleanups) do
  local ok,err=pcall(cleanup);if not ok then warn('[Kitty Hub X unload] '..tostring(err)) end
 end
 table.clear(lifecycle.cleanups)
 pcall(releaseEmpSetting)
 -- Destroy only our own objects, including any created before mark registration failed.
 for obj in pairs(lifecycle.owned) do
  if obj~=gui then pcall(function() obj:Destroy() end) end
 end
 table.clear(lifecycle.owned)
 -- Exact-name fallback for orphaned objects from prior versions.
 local guiNames={KittyOverlayLabel=true,KittyEMPMarker=true,KittySilenceLabel=true,KittyMafiaOverlay=true,KittyMafiaNotifications=true,KittyMafiaPublicVotes=true,KittyMafiaCursorLayer=true}
 for _,obj in ipairs(pg:GetDescendants()) do
  if guiNames[obj.Name] and (obj:IsA('BillboardGui') or obj:IsA('ScreenGui') or obj:IsA('Folder')) then pcall(function() obj:Destroy() end) end
 end
 for _,obj in ipairs(workspace:GetChildren()) do
  if obj.Name=='KittyMafiaLocalHighlights' and obj:IsA('Folder') then pcall(function() obj:Destroy() end) end
 end
 for _,root in ipairs({player.Character or workspace.CurrentCamera,workspace.CurrentCamera}) do
  if root then for _,obj in ipairs(root:GetDescendants()) do
   if obj.Name=='KittyMafiaFlashlightBoost' and obj:IsA('Light') then pcall(function() obj:Destroy() end) end
  end end
 end
 if destroyMenu then pcall(function() gui:Destroy() end) end
 print('[Kitty Hub X] Unloaded.')
end
gui.Destroying:Connect(function() unloadHub(false) end)
refreshPalette();selectTab('ESP');watchCamera()
) or raw:match('^the witch has silenced (.+)
    local uid=msg.TextSource.UserId;local p=Players:GetPlayerByUserId(uid)
    if p and p.Character then notes.lastPublic[uid]={character=p.Character,time=os.clock()};if notes.scanPhase=='Discussion' then notes.speakers[uid]=true;notes.meetingMessages+=1 end;notes.flags[uid]=nil end
   end)
  end)
  if ok and conn then table.insert(notes.connections,conn) end
  configHooks.experimentalSilence={get=function() return notes.experimental end,apply=function(value) if type(value)=='boolean' then apply(value) end end}
 end
 do
  local stab=appearance.stab
  local c=card('ESP','Stab Confirmation (Experimental)','TESTING ONLY — speculative results can be incorrect.',112)
  local b
  local function apply(value)
   stab.experimental=value==true;table.clear(stab.testRoles)
   b.Text='Stab Confirmation: '..(stab.experimental and 'ON' or 'OFF')
   if stab.experimental and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
  end
  b=button(c,'Stab Confirmation: OFF',UDim2.fromOffset(12,57),UDim2.new(1,-24,0,32),function() apply(not stab.experimental) end)
  label(c,'Mafia (EXP) label; stab details in notifications.',UDim2.fromOffset(12,91),UDim2.new(1,-24,0,17),'muted',10)
  configHooks.experimentalStab={get=function() return stab.experimental end,apply=function(value) if type(value)=='boolean' then apply(value) end end}
 end
 local notificationCard=card('ESP','Ingame Notifications','',112)
 do
  local toggle,readout,fill,thumb
  local function render()
   toggle.Text='Notifications: '..(notices.enabled and 'ON' or 'OFF')
   readout.Text=string.format('%ds',notices.duration)
   local ratio=(notices.duration-2)/13;fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function apply(v,duration)
   if type(duration)=='number' and duration==duration then notices.duration=math.floor(math.clamp(duration,2,15)+.5) end
   if type(v)=='boolean' then
    notices.enabled=v
    if not v then notices:clear(false) end
    if v and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
   end
   render()
  end
  toggle=button(notificationCard,'Notifications: OFF',UDim2.fromOffset(12,36),UDim2.new(.5,-18,0,32),function() apply(not notices.enabled) end)
  label(notificationCard,'Duration',UDim2.new(.5,5,0,37),UDim2.new(.5,-65,0,20),'muted',12,true)
  readout=label(notificationCard,'',UDim2.new(1,-60,0,37),UDim2.fromOffset(48,20),'ink',12,true);readout.TextXAlignment=Enum.TextXAlignment.Right
  local track=frame(notificationCard,UDim2.new(.5,8,0,76),UDim2.new(.5,-25,0,8),'raised',4)
  fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(16,16),'accent',8);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.new(.5,0,0,64),Size=UDim2.new(.5,-8,0,32),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},notificationCard)
  local function change(x) if track.AbsoluteSize.X>0 then apply(nil,2+13*math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)) end end
  bind(hit.InputBegan,function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then appearance.drag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X) end end)
  configHooks.notifications={get=function() return {enabled=notices.enabled,duration=notices.duration} end,apply=function(data) if type(data)=='table' then apply(data.enabled,data.duration) end end}
  notices.refreshSetting=render;render()
 end
 do
  local notes=silenceNotes
  local function clear()
   notes.selfSilenced=false;notes.serial+=1;table.clear(notes.marked);table.clear(notes.samples);table.clear(notes.flags);table.clear(notes.speakers);notes.meetingMessages=0;notes.scanPhase=nil;notes.meetingAt=nil
  end
  -- Observe the same local system-message feed used by chatController.
  -- Personal notification only; no hidden relay or actor inference.
  task.spawn(function()
   local chatBound,roundBound=false,false
   while alive and not notes.closed and not (chatBound and roundBound) do
    if not chatBound then
     local ok,conn=pcall(function()
      return existingService('chatService').onSystemMessage:connect(function(message,body,source)
       if notes.closed or not alive then return end
       if notes.experimental and notes.scanPhase=='Discussion' and type(body)=='string' and body~='' and typeof(source)=='Instance' then
        local p=source:IsA('Player') and source or source:IsA('Model') and Players:GetPlayerFromCharacter(source) or nil
        if p and p.Character then notes.lastPublic[p.UserId]={character=p.Character,time=os.clock()};notes.speakers[p.UserId]=true;notes.meetingMessages+=1;notes.flags[p.UserId]=nil end
       end
       if body or type(message)~='string' then return end
       notices:witchDeparture(message)
       local plain=message:gsub('<[^>]->',''):gsub('’',"'"):lower()
       if not plain:find("the witch's hex has sealed your lips",1,true) then return end
       if not notes.selfSilenced then
        notes.selfSilenced=true;notes.serial+=1
        notices:push('self-silence:'..notes.serial,'WITCH SILENCE','You have been silenced until the next discussion.',rgb('C084FC'))
       end
      end)
     end)
     if ok and conn then if notes.closed or not alive then disconnect(conn);return end;table.insert(notes.connections,conn);chatBound=true end
    end
    if not roundBound then
     local pending={}
     local ok=pcall(function()
      local gs=existingService('gameService')
      notes.phase=gs.gamePhase:get();notes.started=gs.gameStarted:get()
      local phaseConn=gs.gamePhase:observe(function(phase)
       if notes.closed or not alive then return end
       local previous=notes.phase;notes.phase=phase
       if phase=='Night' and previous~=nil and previous~='Night' then clear() end
      end)
      assert(phaseConn,'No phase subscription');table.insert(pending,phaseConn)
      local roundConn=gs.gameStarted:observe(function(started)
       if notes.closed or not alive then return end
       local previous=notes.started;notes.started=started
       if previous==true and started~=true then clear();table.clear(notes.history);table.clear(notes.lastPublic) end
      end)
      assert(roundConn,'No round subscription');table.insert(pending,roundConn)
     end)
     if ok and alive and not notes.closed then
      for _,conn in ipairs(pending) do table.insert(notes.connections,conn) end
      roundBound=true;notes.phaseReady=true
     else for _,conn in ipairs(pending) do disconnect(conn) end end
    end
    if not (chatBound and roundBound) then task.wait(2) end
   end
  end)
  onUnload(function()
   notes.closed=true;table.clear(notes.marked);table.clear(notes.history);table.clear(notes.samples);table.clear(notes.lastPublic);table.clear(notes.flags);table.clear(notes.speakers)
   for _,conn in ipairs(notes.connections) do disconnect(conn) end
   table.clear(notes.connections)
  end)
 end

 local votesCard=card('ESP','Voting ESP (Experimental)','IN TESTING — native totals and marked pose estimates.',96)
 do
  local b
  b=button(votesCard,'Show Votes: OFF',UDim2.fromOffset(12,55),UDim2.new(1,-24,0,32),function()
   opts.votes=not opts.votes;b.Text='Show Votes'..(opts.votes and ': ON' or ': OFF')
   if opts.votes and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON' end
   sync()
  end)
  buttons.votes={b,'Show Votes'}
 end
 -- Independent label sizes; use existing UI input events, not a render loop.
 function appearance.addSlider(id,titleText,minValue,maxValue)
  minValue=minValue or 50;maxValue=maxValue or 150;appearance.ranges[id]={minValue,maxValue}
  local c=card('ESP',titleText,'',83)
  local readout=label(c,'',UDim2.new(1,-84,0,10),UDim2.fromOffset(68,22),'ink',12,true)
  readout.TextXAlignment=Enum.TextXAlignment.Right
  local track=frame(c,UDim2.fromOffset(16,50),UDim2.new(1,-32,0,8),'raised',4)
  local fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  local thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(16,16),'accent',8);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.fromOffset(8,38),Size=UDim2.new(1,-16,0,32),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},c)
  local function render()
   local ratio=(appearance[id]-minValue)/(maxValue-minValue)
   readout.Text=tostring(appearance[id])..'%';fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function change(x)
   if track.AbsoluteSize.X<=0 then return end
   local value=math.floor((minValue+math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)*(maxValue-minValue))/5+.5)*5
   if value==appearance[id] then return end
   appearance[id]=value;render();appearance.refresh()
  end
  appearance.sliders[id]=render;render()
  bind(hit.InputBegan,function(input)
   if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
    appearance.drag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X)
   end
  end)
 end
 appearance.addSlider('playerSize','Player ESP size')
 appearance.addSlider('medkitSize','Medkit ESP size')
 do
  local c=card('ESP','Nameplate boxes','',76)
  local b
  b=button(c,'Show boxes: ON',UDim2.fromOffset(12,36),UDim2.new(1,-24,0,32),function()
   opts.boxes=not opts.boxes;b.Text='Show boxes'..(opts.boxes and ': ON' or ': OFF');appearance.refresh()
  end)
  buttons.boxes={b,'Show boxes'}
 end
 function appearance.endDrag()
  if appearance.drag then appearance.drag=nil;scroll.ScrollingEnabled=true end
 end
 bind(UIS.InputChanged,function(input)
  local drag=appearance.drag
  if drag and (input==drag.input or (drag.input.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then drag.change(input.Position.X) end
 end)
 bind(UIS.InputEnded,function(input)
  local drag=appearance.drag
  if drag and (input==drag.input or input.UserInputType==Enum.UserInputType.MouseButton1) then appearance.endDrag() end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function() if not gui.Enabled then appearance.endDrag() end end)
 appearance.addSlider('playerFill','Player fill transparency',0,100)
 appearance.addSlider('medkitFill','Medkit fill transparency',0,100)
 -- ESP theme gallery: separate from main menu styling.
 do
  local c=card('ESP','ESP Themes','10 built-in presets - live preview - cosmetic only',370)
  local preview=new('Frame',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,0,94),BackgroundColor3=rgb('12131B'),BorderSizePixel=0},c);round(preview,9)
  local previewBorder=new('UIStroke',{Thickness=1,Color=rgb('AAAAAA'),ApplyStrokeMode=Enum.ApplyStrokeMode.Border},preview)
  local previewBanner=new('TextLabel',{Position=UDim2.fromOffset(9,5),Size=UDim2.new(1,-18,0,15),BackgroundTransparency=1,Text='',TextSize=11,TextColor3=rgb('FFFFFF'),Font=Enum.Font.GothamBold},preview)
  local samples={}
  for index,spec in ipairs({{'mafia','MAFIA'},{'veil','VEIL'},{'doctor','DOCTOR'},{'vigilante','VIGILANTE'},{'janitor','JANITOR'}}) do
   local key,name=spec[1],spec[2]
   local tile=new('Frame',{Position=UDim2.new((index-1)/5,9-(index-1)*3.6,0,26),Size=UDim2.new(.2,-6,0,57),BackgroundColor3=rgb('15151F'),BorderSizePixel=0},preview);round(tile,6)
   local stroke=new('UIStroke',{Thickness=1.5,Color=rgb('FFFFFF'),ApplyStrokeMode=Enum.ApplyStrokeMode.Border},tile)
   local playerLabel=new('TextLabel',{Position=UDim2.fromOffset(2,4),Size=UDim2.new(1,-4,0,24),Text='Player',TextSize=13,Font=Enum.Font.GothamBold,TextColor3=rgb('FFFFFF'),BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},tile)
   local roleLabel=new('TextLabel',{Position=UDim2.fromOffset(2,29),Size=UDim2.new(1,-4,0,20),Text=name,TextSize=10,Font=Enum.Font.GothamBold,TextColor3=rgb('FFFFFF'),BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},tile)
   samples[key]={tile=tile,stroke=stroke,playerLabel=playerLabel,roleLabel=roleLabel}
  end
  local chosen=label(c,'',UDim2.fromOffset(12,158),UDim2.new(1,-24,0,20),'ink',12,true)
  local themeButtons={}
  local function render()
   local t=appearance.getTheme()
   chosen.Text='Active: '..appearance.theme..'  /  custom HEX overrides take priority'
   preview.BackgroundColor3=rgb(t.deep);previewBorder.Color=rgb(t.colors.veil);previewBorder.Thickness=t.stroke
   previewBanner.Text=t.banner;previewBanner.TextColor3=rgb(t.ink);previewBanner.Font=t.font
   for key,item in pairs(samples) do
    local col=appearance.themeColor(key,rgb(appearance.roleDefaults[key]))
    item.tile.BackgroundColor3=col:Lerp(rgb(t.bg),.86);item.stroke.Color=col;item.stroke.Thickness=t.stroke;item.stroke.Transparency=t.alpha
    item.tile:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,t.radius)
    item.playerLabel.Font=t.font;item.playerLabel.TextColor3=rgb(t.ink);item.roleLabel.TextColor3=col
   end
   for name,b in pairs(themeButtons) do b.Text=(name==appearance.theme and '• ' or '')..name end
  end
  local function apply(name)
   if type(name)~='string' or not appearance.themes[name] then return end
   appearance.theme=name;render()
   if appearance.refreshRoleEditors then appearance.refreshRoleEditors() end
   appearance.refresh()
  end
  for index,name in ipairs(appearance.themeOrder) do
   local themeName=name;local column=(index-1)%2;local row=math.floor((index-1)/2)
   themeButtons[name]=button(c,name,UDim2.new(column*.5,12-column*8,0,185+row*33),UDim2.new(.5,-16,0,28),function() apply(themeName) end)
  end
  appearance.refreshThemePreview=render
  configHooks.espTheme={get=function() return appearance.theme end,apply=apply}
  render()
 end
 -- Role colors are presentation-only; keep base faction values for detection and priority.
 do
  local c=card('ESP','Role highlight colors','Custom HEX overrides themes; Reset restores active preset.',282)
  local editors={}
  local function refresh(key)
   local e=editors[key];if not e then return end
   local hex=appearance.roleColors[key] or appearance.themeDefault(key)
   e.input.Text='#'..hex;e.swatch.BackgroundColor3=rgb(hex)
  end
  local function apply(key,raw)
   local hex=type(raw)=='string' and raw:match('^%s*#?(%x%x%x%x%x%x)%s*$')
   if not hex then refresh(key);return end
   hex=hex:upper()
   appearance.roleColors[key]=hex;appearance.roleRGB[key]=rgb(hex)
   refresh(key);if appearance.refreshThemePreview then appearance.refreshThemePreview() end
  end
  local function reset(key)
   appearance.roleColors[key]=nil;appearance.roleRGB[key]=nil;refresh(key)
   if appearance.refreshThemePreview then appearance.refreshThemePreview() end
  end
  appearance.refreshRoleEditors=function() for key in pairs(editors) do refresh(key) end end
  for index,spec in ipairs({{'mafia','Mafia'},{'vigilante','Vigilante'},{'veil','Veil'},{'doctor','Doctor'},{'janitor','Janitor'}}) do
   local key,name=spec[1],spec[2];local y=64+(index-1)*35
   label(c,name,UDim2.fromOffset(12,y),UDim2.fromOffset(100,27),'ink',13,true)
   local swatch=new('Frame',{Position=UDim2.fromOffset(112,y+3),Size=UDim2.fromOffset(23,23),BorderSizePixel=0},c);round(swatch,5);outline(swatch)
   local input=new('TextBox',{Position=UDim2.fromOffset(142,y),Size=UDim2.new(1,-285,0,27),Text='',ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=13,BorderSizePixel=0},c);round(input,6);paint(input,'TextColor3','ink');paint(input,'BackgroundColor3','raised')
   editors[key]={input=input,swatch=swatch}
   button(c,'Apply',UDim2.new(1,-136,0,y),UDim2.fromOffset(58,27),function() apply(key,input.Text) end)
   button(c,'Reset',UDim2.new(1,-71,0,y),UDim2.fromOffset(59,27),function() reset(key) end)
   bind(input.FocusLost,function(enter) if enter then apply(key,input.Text) end end)
   refresh(key)
  end
  button(c,'Reset all role colors',UDim2.fromOffset(12,242),UDim2.new(1,-24,0,28),function()
   for key in pairs(appearance.roleDefaults) do reset(key) end
  end)
  configHooks.roleColors={get=function() return table.clone(appearance.roleColors) end,apply=function(data)
   if type(data)~='table' then return end
   for key,hex in pairs(appearance.roleDefaults) do
    reset(key)
    if type(data[key])=='string' then apply(key,data[key]) end
   end
  end}
 end
 -- Team channel evidence remains enabled; no separate UI switch.
 configHooks.esp={get=function() return {players=opts.players,medkits=opts.medkits,votes=opts.votes,boxes=opts.boxes,playerSize=appearance.playerSize,medkitSize=appearance.medkitSize,playerFill=appearance.playerFill,medkitFill=appearance.medkitFill} end,apply=function(data)
  if type(data)~='table' then return end
  for key,entry in pairs(buttons) do if type(data[key])=='boolean' then opts[key]=data[key];entry[1].Text=entry[2]..(opts[key] and ': ON' or ': OFF') end end
  for id,render in pairs(appearance.sliders) do
   local value=data[id]
   if value==nil and (id=='playerFill' or id=='medkitFill') and type(data.transparency)=='number' then value=data.transparency*100 end
   local bounds=appearance.ranges[id]
   if type(value)=='number' and value==value and value<math.huge and value>-math.huge then appearance[id]=math.floor(math.clamp(value,bounds[1],bounds[2])/5+.5)*5;render() end
  end
  sync();appearance.refresh()
 end}
 onUnload(function()
  opts.players=false;opts.medkits=false;opts.votes=false;notices.enabled=false;appearance.stab.experimental=false;table.clear(appearance.stab.testRoles)
  pcall(stop);pcall(function() notices:clear(true) end)
  if notices.layer then pcall(function() notices.layer:Destroy() end);notices.layer=nil;notices.holder=nil end
 end)
 sync()
end
setupOverlay()

local themeCard=card('Customize','Theme gallery','Select a preset. Black is the default.',235)
local themeButtons={};local refreshPalette
for i,name in ipairs(order) do local chosen=name;local col=(i-1)%3;local row=math.floor((i-1)/3)
 local b=button(themeCard,name,UDim2.new(col/3,12-col*4,0,60+row*33),UDim2.new(1/3,-16,0,28),function() theme=chosen;overrides={};refreshPalette() end);themeButtons[chosen]=b
 local sw=new('Frame',{Position=UDim2.fromOffset(6,9),Size=UDim2.fromOffset(10,10),BackgroundColor3=themes[chosen].accent,BorderSizePixel=0},b);round(sw,5)
end
local studio=card('Customize','Custom colors','Select a menu element and enter any six-digit HEX color.',250)
local roles={{'ink','Main text'},{'muted','Muted text'},{'accent','Accent'},{'shell','Window'},{'nav','Sidebar'},{'surface','Cards'},{'raised','Buttons'},{'selected','Selection'},{'line','Borders'}}
local selectedRole='ink';local roleButtons={}
local preview=new('Frame',{Position=UDim2.fromOffset(12,161),Size=UDim2.fromOffset(32,30),BorderSizePixel=0},studio);round(preview,6);outline(preview)
local input=new('TextBox',{Position=UDim2.fromOffset(52,161),Size=UDim2.new(1,-156,0,30),Text='',PlaceholderText='#RRGGBB',ClearTextOnFocus=false,Font=Enum.Font.Gotham,TextSize=13,BorderSizePixel=0},studio);round(input,7);paint(input,'BackgroundColor3','raised');paint(input,'TextColor3','ink');paint(input,'PlaceholderColor3','muted')
local status=label(studio,'',UDim2.fromOffset(12,195),UDim2.new(1,-24,0,20),'muted',11)
local function refreshEditor() local c=p[selectedRole];preview.BackgroundColor3=c;input.Text=string.format('#%02X%02X%02X',math.floor(c.R*255+.5),math.floor(c.G*255+.5),math.floor(c.B*255+.5));status.Text=overrides[selectedRole] and 'Custom color' or 'Preset color';for k,b in pairs(roleButtons) do b.BackgroundColor3=p[k==selectedRole and 'selected' or 'raised'] end end
for i,d in ipairs(roles) do local key,name=d[1],d[2];local col=(i-1)%3;local row=math.floor((i-1)/3);roleButtons[key]=button(studio,name,UDim2.new(col/3,12-col*4,0,60+row*32),UDim2.new(1/3,-16,0,27),function() selectedRole=key;refreshEditor() end) end
local function apply() local h=input.Text:match('^%s*#?(%x%x%x%x%x%x)%s*$');if not h then status.Text='Enter six HEX digits';return end;overrides[selectedRole]=rgb(h);refreshPalette() end
button(studio,'Apply',UDim2.new(1,-96,0,161),UDim2.fromOffset(84,30),apply);bind(input.FocusLost,function(enter) if enter then apply() end end)
button(studio,'Reset selected',UDim2.fromOffset(12,218),UDim2.new(.5,-17,0,25),function() overrides[selectedRole]=nil;refreshPalette() end)
button(studio,'Reset colors',UDim2.new(.5,5,0,218),UDim2.new(.5,-17,0,25),function() overrides={};refreshPalette() end)
do
 local c=card('Customize','Toggle accent color','Set the glow, border and active switch color.',152)
 local swatch=new('Frame',{Position=UDim2.fromOffset(12,62),Size=UDim2.fromOffset(32,30),BorderSizePixel=0},c);round(swatch,6);outline(swatch)
 local input=new('TextBox',{Position=UDim2.fromOffset(52,62),Size=UDim2.new(1,-206,0,30),Text='#'..switchStyle.hex,ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=14,BorderSizePixel=0},c);round(input,6);paint(input,'TextColor3','ink');paint(input,'BackgroundColor3','raised')
 local function apply(raw)
  local hex=type(raw)=='string' and raw:match('^%s*#?(%x%x%x%x%x%x)%s*$')
  if not hex then input.Text='#'..switchStyle.hex;return false end
  switchStyle.hex=hex:upper();input.Text='#'..switchStyle.hex;swatch.BackgroundColor3=rgb(switchStyle.hex)
  for obj,refresh in pairs(switchStyle.refreshers) do if obj.Parent then refresh() else switchStyle.refreshers[obj]=nil end end
  return true
 end
 button(c,'Apply',UDim2.new(1,-145,0,62),UDim2.fromOffset(62,30),function() apply(input.Text) end)
 button(c,'Reset',UDim2.new(1,-76,0,62),UDim2.fromOffset(64,30),function() apply('A879FF') end)
 for i,hex in ipairs({'A879FF','7254F3','FF78C8','59D7FF','65F5C0','FF596F','EFC86A','E8EDF5'}) do
  local b=new('TextButton',{Position=UDim2.new((i-1)/8,12-(i-1)*24/8,0,106),Size=UDim2.new(1/8,-8,0,28),Text='',BackgroundColor3=rgb(hex),BorderSizePixel=0},c);round(b,6)
  bind(b.Activated,function() apply(hex) end)
 end
 bind(input.FocusLost,function(enter) if enter then apply(input.Text) end end)
 configHooks.switchColor={get=function() return switchStyle.hex end,apply=apply}
 apply(switchStyle.hex)
end
local edge=card('Customize','Borders','Adjust menu outline thickness.',100)
local edgeLabel=label(edge,'1 px',UDim2.fromOffset(55,60),UDim2.fromOffset(80,27),'ink',12,true);edgeLabel.TextXAlignment=Enum.TextXAlignment.Center
local function edgeUpdate() for i=#strokes,1,-1 do local s=strokes[i];if s.Parent then s.Thickness=borderWidth;s.Enabled=borderWidth>0 else table.remove(strokes,i) end end;edgeLabel.Text=string.format('%g px',borderWidth) end
button(edge,'−',UDim2.fromOffset(12,60),UDim2.fromOffset(35,27),function() borderWidth=math.max(0,borderWidth-.5);edgeUpdate() end)
button(edge,'+',UDim2.fromOffset(143,60),UDim2.fromOffset(35,27),function() borderWidth=math.min(4,borderWidth+.5);edgeUpdate() end)
refreshPalette=function() p=table.clone(themes[theme]);for k,v in pairs(overrides) do p[k]=v end;for i=#paints,1,-1 do if not paints[i][1].Parent then table.remove(paints,i) end end;for _,d in ipairs(paints) do d[1][d[2]]=p[d[3]] end;for k,b in pairs(tabs) do b.BackgroundColor3=p[k==selected and 'selected' or 'nav'] end;for k,b in pairs(themeButtons) do b.BackgroundColor3=p[k==theme and 'selected' or 'raised'] end;badge.Text=(next(overrides) and 'CUSTOM' or theme:upper())..' / MAFIA';refreshEditor();if refreshInventoryColors then refreshInventoryColors() end end

-- Configuration profile: local file storage when available, JSON otherwise.
do
 local http=game:GetService('HttpService')
 local path='KittyVisionMafia.config.json'
 local autoload=false;local saved=nil;local autoButton;local busy=false;local sessionNewer=false
 local cfg=card('Config','Configuration','Save preferences and keybinds. Movement actions are never auto-armed.',135)
 local transfer=card('Config','Import / export','Copy or paste a JSON profile if local file storage is unavailable.',140)
 local text=new('TextBox',{Position=UDim2.fromOffset(12,57),Size=UDim2.new(1,-24,0,40),Text='',PlaceholderText='Profile JSON',ClearTextOnFocus=false,TextSize=12,Font=Enum.Font.Code,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},transfer)
 round(text,7);paint(text,'BackgroundColor3','raised');paint(text,'TextColor3','ink');paint(text,'PlaceholderColor3','muted')
 local message=label(cfg,'',UDim2.fromOffset(12,108),UDim2.new(1,-24,0,20),'muted',11)
 local function tell(t) if alive then message.Text=t end end
 local function updateAuto() autoButton.Text='Auto-load: '..(autoload and 'ON' or 'OFF') end
 local function snapshot()
  local colors={};for k,v in pairs(overrides) do colors[k]={v.R,v.G,v.B} end
  local data={version=1,autoload=autoload,appearance={theme=theme,colors=colors,border=borderWidth,zoom=zoom},settings={}}
  for k,hook in pairs(configHooks) do data.settings[k]=hook.get() end
  return data
 end
 local function decode(raw)
  if type(raw)~='string' or #raw>65536 then return nil end
  local ok,data=pcall(http.JSONDecode,http,raw)
  if ok and type(data)=='table' and data.version==1 and type(data.settings)=='table' then return data end
  return nil
 end
 local function readProfile()
  if type(readfile)~='function' then return nil end
  local ok,raw=pcall(readfile,path);return ok and decode(raw) or nil
 end
 local function persist(data)
  local ok,raw=pcall(http.JSONEncode,http,data)
  if not ok then tell('Could not encode configuration.');return false end
  saved=data;text.Text=raw;sessionNewer=true
  if type(writefile)~='function' then tell('Session saved. Copy JSON for future sessions.');return false end
  local written=pcall(writefile,path,raw)
  if not written then tell('File write failed. Copy JSON instead.');return false end
  if type(readfile)=='function' then
   local readOK,check=pcall(readfile,path)
   if not readOK or check~=raw then tell('Save could not be verified. Copy JSON.');return false end
   sessionNewer=false;tell('Configuration saved and verified.')
  else
   tell('File written; read-back unavailable. Copy JSON as backup.')
  end
  return true
 end
 local function applyProfile(data)
  if busy then return end;busy=true
  local errors=0;local a=data.appearance
  if type(a)=='table' then
   if type(a.theme)=='string' and themes[a.theme] then theme=a.theme end
   overrides={}
   if type(a.colors)=='table' then for k,v in pairs(a.colors) do if p[k] and type(v)=='table' and type(v[1])=='number' and type(v[2])=='number' and type(v[3])=='number' and v[1]==v[1] and v[2]==v[2] and v[3]==v[3] then overrides[k]=Color3.new(math.clamp(v[1],0,1),math.clamp(v[2],0,1),math.clamp(v[3],0,1)) end end end
   if type(a.border)=='number' and a.border==a.border then borderWidth=math.clamp(a.border,0,4) end
   if type(a.zoom)=='number' and a.zoom==a.zoom then zoom=math.clamp(a.zoom,.6,1.4) end
   refreshPalette();edgeUpdate();fit()
  end
  autoload=data.autoload==true;updateAuto()
  local done={};local failed={}
  local function loadSetting(k)
   if done[k] then return end;done[k]=true
   local hook=configHooks[k]
   if not alive or not hook or data.settings[k]==nil then return end
   local ok,result=pcall(hook.apply,data.settings[k])
   if not ok or result==false then
    errors+=1;table.insert(failed,k);warn('[Kitty Config] '..k..': '..tostring(result))
   end
  end
  -- Preserve dependency order, then restore any newly registered settings automatically.
  for _,k in ipairs({'movement','esp','identity','disguise','notifications','espTheme','roleColors','visualLighting','emp'}) do loadSetting(k) end
  local extra={}
  for k in pairs(configHooks) do if not done[k] then table.insert(extra,k) end end
  table.sort(extra)
  for _,k in ipairs(extra) do loadSetting(k) end
  busy=false;tell(errors==0 and 'Configuration loaded.' or ('Load failed: '..table.concat(failed,', ')))
 end
 button(cfg,'Save config',UDim2.fromOffset(12,56),UDim2.new(1/3,-12,0,34),function() if not busy then persist(snapshot()) end end)
 button(cfg,'Load config',UDim2.new(1/3,4,0,56),UDim2.new(1/3,-12,0,34),function() local data=(sessionNewer and saved) or readProfile() or saved;if data then applyProfile(data) else tell('No saved configuration.') end end)
 autoButton=button(cfg,'Auto-load: OFF',UDim2.new(2/3,-4,0,56),UDim2.new(1/3,-8,0,34),function()
  if busy then return end;autoload=not autoload;updateAuto();local data=(sessionNewer and saved) or readProfile() or saved or snapshot();data.autoload=autoload;persist(data)
 end)
 button(transfer,'Export JSON',UDim2.fromOffset(12,103),UDim2.new(.5,-18,0,27),function() local ok,raw=pcall(http.JSONEncode,http,snapshot());if ok then text.Text=raw;tell('JSON ready to copy.') end end)
 button(transfer,'Import JSON',UDim2.new(.5,6,0,103),UDim2.new(.5,-18,0,27),function() local data=decode(text.Text);if data then applyProfile(data) else tell('Invalid configuration JSON.') end end)
 saved=readProfile()
 if saved then autoload=saved.autoload==true;updateAuto();if autoload then task.defer(function() if alive then applyProfile(saved) end end) end
 elseif type(writefile)~='function' or type(readfile)~='function' then tell('Local storage unavailable; use JSON import/export.') end
end
-- Local reference snapshot: roles and perksConfig, 2026-12-07.
do
 local encyclopedia=game:GetService('HttpService'):JSONDecode([===[{"Roles":[{"id":"civilian","name":"Civilian","description":"Trust is a death sentence. Unmask the liars and vote out every member of the Mafia to secure a Town victory.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Do not guess out loud without a reason.","Discussion":"Say what you saw and where you saw it.","Night":"You have no power tonight. Stay near other people and watch who walks off alone.","Day":"Look at the body and remember where it was.","Voting":"Vote for the person you have a reason to doubt."}},{"id":"detainer","name":"Detainer","description":"Caged souls tell no lies. Lock a suspect away each night to isolate threats and help the Town purge the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Locking up an innocent helps the Mafia.","Discussion":"Press {detain} on your suspect. They spend tonight in your cell.","Night":"If you locked someone up, they are in your cell. Question them. They cannot act or be killed.","Day":"Watch the room. You pick who to lock up in the discussion.","Voting":"Vote for whoever would not explain themselves."}},{"id":"detective","name":"Detective","description":"Shadows leave scars. Scan the footprints of the players to expose their location and guarantee a Town victory.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"If the Mafia learn what you are, you are next.","Discussion":"Say what you found. Do not say that you are the Detective.","Night":"Press {investigate} for night vision. Hold {scan} on fresh footprints to see who made them.","Day":"Your tools only work at night. Remember whose tracks you followed.","Voting":"Vote for the name your scanner gave you."}},{"id":"doctor","name":"Doctor","description":"Defy the grave. Stitch the wounded back together to keep your allies alive and outnumber the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"A hurt stranger can be bait.","Discussion":"If you saved someone, think hard before you say so.","Night":"Press {heal} on a downed player to revive them. One revive a night, but cures are unlimited.","Day":"Say nothing about who you saved yet. It marks you both.","Voting":"Vote with the people you know are real."}},{"id":"jester","name":"Jester","description":"Paint a target on your back. Trick the Town into executing you at the voting phase to claim a solo victory from beyond the grave.","category":"Neutral","seasonal":false,"guide":{"objective":"Get the Town to vote you out. That is the whole job.","warning":"Do not get killed at night. That is a loss.","Discussion":"Argue badly on purpose. Make them want you gone.","Night":"Do something odd where people can see you.","Day":"Act guilty. You want them to pick you.","Voting":"Get them to vote you out. That is a win."}},{"id":"mafia","name":"Mafia","description":"Hunt in silence. Blend with the sheep, then extinguish every last Town member until the night belongs entirely to you.","category":"Mafia","seasonal":false,"guide":{"objective":"Kill someone each night until your side has the numbers.","warning":"Kill someone every night.","Discussion":"Give a normal answer. Do not defend your partners too hard.","Night":"Press {shoot} to shoot or {stab} to stab. Press {emp} to cut the lights. If nobody kills for two nights, one of you dies instead.","Day":"Act like everyone else. Look at the body.","Voting":"Vote with the crowd, not against it."}},{"id":"vigilante","name":"Vigilante","description":"Rogue justice. Execute who you believe is Mafia to save the Town, but a mistaken shot will cost your own life.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Only shoot when you are sure.","Discussion":"Press {shoot} to fire once. Everyone sees who fired. Hitting Town or the Jester kills you.","Night":"Your gun only works in the discussion. Tonight, watch who acts suspicious.","Day":"Look for a reason before you use your shot.","Voting":"Voting is safer than shooting. Use it."}},{"id":"witch","name":"Witch","description":"Weave a hex. Silence a player's voice each night to dismantle the Town and ensure you and the Mafia win.","category":"Mafia","seasonal":false,"guide":{"objective":"Kill someone each night until your side has the numbers.","warning":"A silenced player still points fingers.","Discussion":"Blend in. Nobody knows the Witch is here.","Night":"Press {silence} to shut someone up until the next night. Press {emp} to cut the lights.","Day":"Your target cannot speak. Let them look guilty.","Voting":"Vote with the Mafia, but not too obviously."}},{"id":"judge","name":"Judge","description":"The final arbiter. Every ballot is laid bare before you. Break voting ties to force executions and cleanse the Town of the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Save your call for a real tie.","Discussion":"Stay quiet about being the Judge until you need to be.","Night":"You have no power tonight. Keep track of who talks to who.","Day":"Watch the room. You may have to settle the vote.","Voting":"You can see every vote as it is cast. If the vote ties, press {verdict} to break it."}},{"id":"suppressor","name":"Suppressor","description":"Cut the strings. Strip a player's right to vote during trials in order to swing the ballots in favour of the Town.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Block the wrong person and you silence your own side.","Discussion":"Press {suppress} to stop one person voting today.","Night":"You have no power tonight. Work out whose vote you want gone.","Day":"Pick the person whose vote you trust least.","Voting":"One blocked vote can change the whole result."}},{"id":"bodyguard","name":"Bodyguard","description":"Bound by blood. Protect your assigned target at all costs; if they die, you perish. Keep them breathing to win with your team, albeit the Mafia or the Town.","category":"Dynamic","seasonal":false,"guide":{"objective":"You win with the player you guard. If they die, you die.","warning":"You die when they die.","Discussion":"Do not say who you are guarding.","Night":"Stay close to the player you guard.","Day":"Keep them alive and keep them calm.","Voting":"Vote to protect them."}},{"id":"phantom","name":"Phantom","description":"Arbiter of the dying. When blood is spilled, reap the soul to grow stronger or spare the body to bind it to you. Survive with two souls or a spared player still breathing.","category":"Neutral","seasonal":true,"guide":{"objective":"Reap two souls, or keep someone you spared alive. And survive.","warning":"Invisibility creeps back slowly. A reaped soul refills it at once.","Discussion":"You can be voted out. Keep suspicion off you and off anyone you spared.","Night":"When blood is spilled, hold {kill} on the body to reap it or press {save} to spare it. {invisible} vanishes, and doors won't stop you. The bar creeps back slowly; a reap refills it.","Day":"Every reap is announced. Act like you were never there.","Voting":"Vote to keep yourself and your Haunted alive."}},{"id":"snowspirit","name":"Snow Spirit","description":"An icy gaze. Numb the abilities of those around you from the shadows. Outlast the frost and survive until the very end to win.","category":"Neutral","seasonal":true,"guide":{"objective":"Freeze the ones who would act, and outlast everyone.","warning":"Freezing lasts one day only.","Discussion":"Let the frozen one struggle to explain.","Night":"Press {freeze} to freeze someone's power for the next day.","Day":"Your target cannot use their ability.","Voting":"Vote to keep yourself alive."}},{"id":"saboteur","name":"Saboteur","description":"Feed the paranoia. Seal doors, closets and lockers to cage them where they stand, and litter the floor with traps. Every door you lock drives the Veil's corruption deeper.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Every door you lock can be unlocked again.","Discussion":"Blame the locked doors on somebody else.","Night":"Press {lock} on doors to lock them. Every lock fills your bar.","Day":"Your locks stay shut. The Janitor can only undo them at night.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"janitor","name":"Janitor","description":"Clean up the carnage. Wipe away the wreckage left behind by the Saboteur and protect them; survive with the Town to win.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Cleaning takes time. Do not get caught doing it.","Discussion":"Say where you saw the mess. Do not say that you are the Janitor.","Night":"Press {cleanup} on locked doors, traps and gas to clear them away.","Day":"Your tools only work at night. Remember where the mess is.","Voting":"Vote for whoever was near what you cleaned."}},{"id":"harbinger","name":"Harbinger","description":"Herald of what is coming. Call a player's role aloud before the Town. Call it truly and the sky strikes them down. Call it falsely and it takes you instead.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Only call a role you are sure of.","Discussion":"Press {guess} to call a player's role. Right kills them, wrong kills you.","Night":"Your omen only works in the discussion. Tonight, work out who is what.","Day":"Listen for someone claiming a role. Get people to say what they are.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"mirage","name":"Mirage","description":"No blade, no poison. Only dread. Haunt the Town night after night and let a rising Terror pull their minds apart while your hands stay clean.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"You cannot kill. Do not get cornered.","Discussion":"Agree with whoever you haunted. It makes them worse.","Night":"Press {haunt} to haunt someone. You never need a weapon.","Day":"Your target sees things. Let them sound mad.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"poisoner","name":"Poisoner","description":"Patience kills slower. Draw a toxin from the Veil's power, detonate it into a lingering gas, and let anyone who stays inside rot. Stepping out slows the rot. It never undoes it.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Your own gas will kill you too.","Discussion":"Say you were nowhere near the gas.","Night":"Press {use} to drop the potion, then {use} again to set it off.","Day":"Gas keeps working after people walk out of it.","Voting":"Keep the bar climbing. The vote matters less to you."}}],"Perks":[{"name":"Cheap Trick","description":"Stage an attack on yourself to sell your innocence.\n\n    - Once per game, shared between the stab and shot choices.\n    - Uses the Mafia's attack for the night and puts you into the normal wounded state.\n    - A Doctor must save you before you bleed out.\n    - PC: tap the perk key or card to get stabbed; hold for 0.6 seconds to automatically get shot.\n    - Console: tap D-pad Down to get stabbed; hold for 0.6 seconds to automatically get shot.\n    - Mobile: use the separate stab and shot buttons on the left.\n    - Works for Mafia and Witch. Unavailable while detained.","image":"rbxassetid://128726172764892","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"Stage an attack on yourself to sell your innocence."},{"name":"The Boogeyman","description":"You slip from one hiding place into another.\n\n    - While hidden in a locker, look at another one and activate to blink into it.\n    - Once per night.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://122565116012829","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"You slip from one hiding place into another."},{"name":"Hardened Vitality","description":"Your body resists collapse against all odds.\n\n    - You survive longer while wounded before dying.\n    - Gives the Doctor more time to save you.","image":"rbxassetid://104313089589843","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your body resists collapse against all odds.","cardText":"A stubborn heart takes its time."},{"name":"Stronger Flashlight","description":"Your light cuts deeper into the dark.\n\n    - Flashlight beam strength increased by 66%.","image":"rbxassetid://100631285673187","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your light cuts deeper into the dark."},{"name":"Paranoia","description":"Your senses sharpen around the fallen.\n\n    - Heartbeats pound when a corpse or wounded player is near.\n    - Helps you locate dead and dying bodies.","image":"rbxassetid://132925575925070","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Your senses sharpen around the fallen."},{"name":"Adapted Eyesight","description":"Your eyes strain to pierce the dark.\n\n    - Activate at night for a short burst of night vision that even an EMP cannot blind.\n    - Your sight turns blurred and noisy while it lasts.\n    - The Mafia see your eyes glow bright green. Once per night.","image":"rbxassetid://112951184726183","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"Your eyes strain to pierce the dark."},{"name":"SOS","description":"Your desperate call alerts your saviors.\n\n    - When attacked, a signal appears over your wounded body.\n    - Visible to the Doctor, giving them a chance to save you.","image":"rbxassetid://132025110975121","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Your desperate call alerts your saviors."},{"name":"Paramedic","description":"Your care keeps allies clinging to life.\n\n    - Aim at a wounded player and activate to stabilize them.\n    - Extends their wounded state by 4 seconds.\n    - Only one Paramedic can stabilize each wounded player.","image":"rbxassetid://93010464314432","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your care keeps allies clinging to life."},{"name":"Reverberate","description":"The walls whisper back everything that moves.\n\n    - After hiding in a locker for 10 seconds, nearby players are slowly revealed through walls.\n    - Reaches 40 studs and lingers on the dead.","image":"rbxassetid://82067217636166","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"The walls whisper back everything that moves."},{"name":"Solitary Thoughts","description":"In perfect isolation, your mind reaches out.\n\n    - After 15 seconds completely alone, you enter Solitude.\n    - In Solitude, every player is slowly revealed through walls.\n    - Ends when anyone comes close or into view.","image":"rbxassetid://94507805686210","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"In perfect isolation, your mind reaches out."},{"name":"Beneath the Radar","description":"You slip beneath every watchful eye.\n\n    - Attempts to reveal your location to the Mafia are blocked.\n    - You are notified each time an attempt is blocked.","image":"rbxassetid://113090549517367","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"You slip beneath every watchful eye."},{"name":"Silencer","description":"Your firearm strikes with deadly silence.\n\n    - Gunshots are suppressed, quiet and show no screen flash to others.\n    - Your target stays downed for longer. Does not stack with the victim's Hardened Vitality.\n\n    For witch:\n    - Players you silence can still type, but their messages are silently dropped and never reach anyone.","image":"rbxassetid://93580669119751","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your firearm strikes with deadly silence."},{"name":"Deception","description":"Your enemies hear danger where there is none.\n\n    - Activate to play a fake gunshot away from all Mafia, drawing attention elsewhere.\n    - Twice per night per Mafia member.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://78619492284167","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your enemies hear danger where there is none."},{"name":"Bloodlust","description":"Your hunger for blood fuels deadly precision.\n\n    - Knife attacks kill instantly, skipping the wounded phase.\n    - Your stabs are louder and unmistakable.\n    - Shared cooldown: once anyone's Bloodlust stab kills instantly, stabs wound normally for the next two nights.\n\n    For witch:\n    - You may silence two different players each night instead of one.","image":"rbxassetid://81464163936517","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"Your hunger for blood fuels deadly precision."},{"name":"Advanced EMP Device","description":"Overclock the syndicate's EMP.\n\n    - Every Mafia member carries an EMP that cuts every flashlight on the map, twice per night, shared across the team.\n    - With this perk equipped, the blackouts you set off last 5 seconds instead of 3.5.\n\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://131701719312543","category":"Mafia","rarity":"Enhanced","vaulted":false,"classic":"Plunge the night into darkness.\n\n    - Activate to disable every flashlight on the map for 5 seconds.\n    - Twice per night, shared across the Mafia.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","shortDescription":"Overclock the syndicate's EMP."},{"name":"Dead Hard","description":"Activatable Perk. You can take a beating.\n\n    - Once per night, tap into your adrenaline bank to avoid damage.\n    - Activate to gain Endurance for the next 0.5 seconds: one hit that would drop you is shrugged off entirely.\n    - Tanking a hit sets off the endurance glow and a burst of speed, as tradition demands.\n    - Yes, this is from the wrong game. No, we are not adding hooks.\n\n    \"I swear he could dodge bullets.\" - Unknown, Notebook","image":"rbxassetid://87017471181854","category":"Town","rarity":"Elite","vaulted":true,"shortDescription":"Activatable Perk. You can take a beating."},{"name":"Hard Edit","description":"Passive. Your shot deserves an audience.\n\n    - Massively boosts your chances of rolling Vigilante.\n    - As the Vigilante, your shot becomes a 15 second edit on everyone's screen. Phonk, speed ramps, whip pans, the works.\n    - The bullet lands on the beat drop. Obviously.\n    - Not the Vigilante? It does nothing. Skill issue.\n\n    \"bro really thought nobody was watching\" - the comments","image":"rbxassetid://103885420338045","category":"Town","rarity":"Elite","vaulted":true,"shortDescription":"Passive. Your shot deserves an audience."},{"name":"Death Marked","description":"Once chosen, your prey has nowhere to hide.\n\n    - Aim at a player and activate to mark them. Once per night.\n    - Marked players stay highlighted to evil players through walls.\n    - Marked players can be shot inside lockers.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://85377680110385","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"Once chosen, your prey has nowhere to hide."},{"name":"Quick Draw","description":"Your shots come faster than they expect.\n\n    - Your gun fires almost the instant you draw it.\n    - 1 in 6 chance to misfire. A misfire costs nothing: line up the shot again.\n\n    For witch:\n    - Your silence has unlimited range, but a 1 in 6 chance to fail.","image":"rbxassetid://81279842689306","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your shots come faster than they expect."},{"name":"Without a Trace","description":"Your actions leave no evidence behind.\n\n    - Victims' corpses turn pitch black, unidentifiable and impossible to report.\n    - They leave no corpse outline, even to the Detective.\n    - While active, you leave no footprints or handprints.\n\n    For witch:\n    - Activate to wipe ALL footprints and handprints (from every role) within 50 studs. Once per night.","image":"rbxassetid://136453229089706","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your actions leave no evidence behind."},{"name":"Identity Fraud","description":"You wear your victims like a mask.\n\n    - Once per match, activate near the corpse of someone you killed.\n    - You take their appearance and name; the body wears your old face.\n\n    For witch:\n    - Activate during the day to permanently become a regular Mafia (you gain the kill kit and lose your silence). Once per match.","image":"rbxassetid://126410490636086","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"You wear your victims like a mask."},{"name":"[REDACTED]","description":"Your identity is struck from the record.\n\n    - Activate at night to hide yourself behind a glitched black box until morning.\n    - Once per night, for every Mafia member who has it.\n\n    For witch:\n    - Players you silence are censored: their head is hidden so they cannot even nod during the discussion. Expires at night.","image":"rbxassetid://113329104670705","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"Your identity is struck from the record."},{"name":"Survivor's Surge","description":"Adrenaline floods your veins.\n\n    - When wounded, you stay upright in a faster hurting walk instead of crawling.\n    - A pulsing red aura marks your struggle to everyone around you.\n    - But your body gives out a few seconds sooner.","image":"rbxassetid://135717947285626","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Adrenaline floods your veins."},{"name":"All Seeing Eye","description":"The dark hides nothing from your gaze.\n\n    - Once per night, send out a pulse that reveals every player within 200 studs for 12 seconds.\n    - Revealed players can be shot inside lockers.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://94124941688185","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"The dark hides nothing from your gaze."},{"name":"Parting Dread","description":"Your last breath leaves fear behind.\n\n    - When you die, living players within 24 studs rise to at least 65% Terror.\n    - At the table, only your five nearest living neighbors are affected, at 55% Terror.\n    - Your kin in the Veil are spared.\n    - Higher Terror is preserved. A Doctor can calm the fear.\n    - The Terror feeds the Veil's Corruption as usual.","image":"rbxassetid://84221439378931","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"Your last breath leaves fear behind."},{"name":"Communion","description":"You are given, so that you may give.\n\n    - Aim at a living member of the Veil and activate to channel your power into them.\n    - Two of your charges become one of theirs. The Veil taxes every gift.\n    - Give as often as you can afford. You cannot channel into yourself.","image":"rbxassetid://89537488942891","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"You are given, so that you may give."},{"name":"I, Puppeteer","description":"Their strings were always yours to pull.\n\n    - Activate, then press a player to seize their body for 10 seconds.\n    - You walk as them and wield their light; they can only watch.\n    - Their perks and abilities stay beyond your reach.\n    - Kin revealed when the Veil parts cannot be seized.\n    - They can fight the strings: every mark they time cleanly cuts up to a second off your hold.\n    - Once per night.","image":"rbxassetid://89115093554827","category":"Veil","rarity":"Elite","vaulted":false,"shortDescription":"Their strings were always yours to pull."},{"name":"Pallbearer","description":"No mantle of the Congregation is buried with its bearer.\n\n    - When a Veil member dies or leaves, their role lies unclaimed.\n    - Activate at night to open the list of unclaimed mantles and take one as your own.\n    - Your old role is abandoned forever; there is no switching back.\n    - A mantle whose bearer still lives cannot be claimed.","image":"rbxassetid://120568478447659","category":"Veil","rarity":"Enhanced","vaulted":false,"shortDescription":"No mantle of the Congregation is buried with its bearer.","cardText":"The mask outlives the mourner."},{"name":"Minigun","description":"A perfectly balanced addition to the Congregation's toolkit.\n\n    - Activate to exchange your flashlight for a minigun. Activate again to put it away.\n    - Hold LMB to spin up and fire. Anyone hit dies instantly, with no wounded phase.\n    - Clearly audible across the entire map, which is a fair and proportionate drawback.\n    - The community said the Veil \"might as well have a minigun\". We listened. You're welcome.","image":"rbxassetid://139262800101880","category":"Veil","rarity":"Elite","vaulted":true,"shortDescription":"A perfectly balanced addition to the Congregation's toolkit."},{"name":"Perception","description":"At night, nearby sounds leave a trace.\n\n    - Rings mark where gunshots, stabs and other sounds came from.\n    - Sounds behind you appear at the edge of the screen.\n    - Only sounds within 60 studs leave a mark.\n    - Steady background noise leaves no trace.","image":"rbxassetid://102931477079177","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"At night, nearby sounds leave a trace."},{"name":"Sixth Sense","description":"A psychic echo answers every kill.\n\n    - When you kill a player, their true role is whispered only to the Mafia.\n    - The reveal appears in the syndicate (Mafia) chat, seen by no one else.\n\n    For witch:\n    - Activate on a teammate to grant THEM Sixth Sense for the night (their kills reveal roles to the Mafia).","image":"rbxassetid://115878581414712","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"A psychic echo answers every kill."},{"name":"Face Value","description":"Even in death, no secrets remain.\n\n    - On death, a blue flame over your corpse reveals your name and role to all.","image":"rbxassetid://124758019727020","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"Even in death, no secrets remain."},{"name":"Strange Encounters","description":"A presence lingers just beyond the dark.\n\n    - At night, players you can directly see within 75 studs are scanned and outlined in gold.\n    - At the table, you know who you previously saw.","image":"rbxassetid://129592983718085","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"A presence lingers just beyond the dark."},{"name":"Sinking Ship","description":"If you go down, you do not go down alone.\n\n    - A Doctor who pulls you off the ground dies where they kneel.\n    - You die with them, instantly, before the revive ever lands.\n    - Poison and terror can still be treated safely.","image":"rbxassetid://109478461857693","category":"Veil","rarity":"Enhanced","vaulted":false,"shortDescription":"If you go down, you do not go down alone."},{"name":"Last Rites","description":"Every death in the Congregation is owed back to you.\n\n    - Each Veil member who dies, by any means, grants you a surge of bonus power charges.\n    - On top of the charge every death already feeds the Veil.","image":"rbxassetid://140095347484306","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"Every death in the Congregation is owed back to you."},{"name":"No Rest For The Damned","description":"Death cannot dismiss you from the Congregation.\n\n    - When you die, your voice still carries to the Veil, marked [DEAD].\n    - You keep reading the main channel, but you can never speak in it.\n    - You may only spectate your surviving kin.","image":"rbxassetid://129980540151183","category":"Veil","rarity":"Elite","vaulted":false,"shortDescription":"Death cannot dismiss you from the Congregation."}]}]===])
 -- Public perk definitions only; no player inventory reads.
 local function perkIntro(description)
  if type(description)~='string' then return nil end
  local line=description:match('^%s*([^\r\n]+)')
  return line and line:gsub('%s+$','') or nil
 end
 local nativeConfig,nativeUI
 pcall(function() nativeConfig=require(RS.shared.configurations.perksConfig) end)
 pcall(function() nativeUI=require(RS.client.reactScreens.NoirApp.PerksUI) end)
 local excludedPerkIds={noscoper=true,sovietEmp=true,eagle500kg=true}
 local excludedPerkNames={['xXx_N0SC0P3R_xXx']=true,['Soviet EMP']=true,['Eagle 500KG']=true}
 local byName={}
 for _,entry in ipairs(encyclopedia.Perks) do byName[entry.name]=entry end
 if type(nativeConfig)=='table' and type(nativeConfig.perks)=='table' then
  for id,definition in pairs(nativeConfig.perks) do
   if not excludedPerkIds[id] and type(definition)=='table' and type(definition.perkName)=='string' and not excludedPerkNames[definition.perkName] and type(definition.description)=='string' then
    local entry=byName[definition.perkName]
    if not entry then
     entry={name=definition.perkName};table.insert(encyclopedia.Perks,entry);byName[entry.name]=entry
    end
    entry.id=id
    entry.description=definition.description:gsub('%s+$','')
    entry.shortDescription=perkIntro(entry.description)
    entry.image=definition.image or entry.image
    entry.rarity=definition.rarity or entry.rarity
    entry.category=definition.category or (definition.positive and 'Town' or 'Mafia')
    entry.vaulted=definition.vaulted==true
    if type(definition.classic)=='table' and type(definition.classic.description)=='string' then
     entry.classic=definition.classic.description:gsub('%s+$','')
    end
   end
  end
 end
 for _,entry in ipairs(encyclopedia.Perks) do
  entry.shortDescription=entry.shortDescription or perkIntro(entry.description) or ''
  if entry.id and type(nativeUI)=='table' then
   pcall(function()
    local image=nativeUI.getCardImage(entry.id)
    if type(image)=='string' and image~='' then
     local offset,rect=Vector2.zero,Vector2.zero
     if type(nativeUI.CardImages)=='table' and nativeUI.CardImages[entry.id]~=nil then
      offset=nativeUI.cardArtOffset(entry.id)
      rect=nativeUI.CardArtRectSize
     end
     entry.cardImage=image;entry.cardOffset=offset;entry.cardRect=rect
    end
   end)
  end
 end
 local ts=game:GetService('TextService')
 local factionTint={Town=rgb('44DD77'),Mafia=rgb('FF5555'),Veil=rgb('FFDD00'),Neutral=rgb('BB77FF'),Dynamic=rgb('AAAAAA')}
 -- Concise summaries derived from each role's original guide and description.
 local summaries={
  civilian="Observe suspicious behavior, share evidence and vote out the Mafia. You have no special night ability.",
  detainer="Choose a suspect during discussion to lock up for the night. They cannot act or be killed while detained.",
  detective="Use night vision and scan fresh footprints at night to identify who left them. Share your findings with Town.",
  doctor="Revive one downed player per night and cure harmful conditions. Keep Town members alive.",
  jester="Convince the Town to execute you by voting. Being killed at night does not win the game.",
  mafia="Shoot or stab players at night and use EMP to cut the lights. Eliminate Town until your team has the numbers.",
  vigilante="Shoot one suspect during discussion. Killing a Town member or Jester costs you your own life.",
  witch="Silence a player at night until the next night. Use EMP and help the Mafia win.",
  judge="See the live vote totals during voting and break a tie with your verdict.",
  suppressor="During discussion, block a chosen player's vote for that day.",
  bodyguard="Protect your assigned player. You win with their team and die if they die.",
  phantom="Reap two souls or keep a spared player alive, then survive. Use invisibility to move undetected.",
  snowspirit="Freeze a player's ability for the next day and survive until the end.",
  saboteur="Lock doors, closets and lockers and place traps at night to build the Veil's corruption.",
  janitor="Clear locked doors, traps and gas at night. Undo the Saboteur's work and help Town win.",
  harbinger="During discussion, guess another player's role. A correct guess kills them; an incorrect one kills you.",
  mirage="Haunt players at night to raise Terror and fill the Veil's corruption bar. You cannot kill directly.",
  poisoner="Place a potion and detonate it into lingering poisonous gas. Build the Veil's corruption; your gas can hurt you too."
 }
 local function guideText(entry)
  local summary=summaries[entry.id]
  if not summary then return '' end
  local sections={'IN-GAME SUMMARY\n'..summary}
  local g=entry.guide
  local function readable(value)
   return (value:gsub('{([%w_]+)}',function(action) return action:sub(1,1):upper()..action:sub(2) end))
  end
  if type(g)=='table' then
   if type(g.Day)=='string' and g.Day~='' then
    local day={'DAY SUMMARY',readable(g.Day)}
    if type(g.Discussion)=='string' and g.Discussion~='' then day[#day+1]='Discussion: '..readable(g.Discussion) end
    if type(g.Voting)=='string' and g.Voting~='' then day[#day+1]='Voting: '..readable(g.Voting) end
    sections[#sections+1]=table.concat(day,'\n')
   end
   if type(g.Night)=='string' and g.Night~='' then sections[#sections+1]='NIGHT SUMMARY\n'..readable(g.Night) end
  end
  return table.concat(sections,'\n\n')
 end
 local function entryText(entry,classic)
  local desc=classic and entry.classic or entry.description
  if entry.shortDescription and not classic then
   local intro=desc:match('^[^\n]+')
   local body=entry.shortDescription==intro and desc:sub(#intro+1):gsub('^%s+','') or desc
   local caption=entry.cardText and ('PRINTED CARD CAPTION\n'..entry.cardText..'\n\n') or ''
   return caption..'CONFIGURATION CAPTION\n'..entry.shortDescription..'\n\nPERK DETAILS\n'..body
  end
  local guide=guideText(entry)
  return guide~='' and (guide..'\n\nROLE DESCRIPTION\n'..desc) or desc
 end
 local function plain(entry,classic)
  return entry.name..(classic and ' (Classic): ' or ': ')..entryText(entry,classic)
 end
 local function copyText(value)
  local fn=type(setclipboard)=='function' and setclipboard or (type(toclipboard)=='function' and toclipboard)
  if not fn then return false end
  return pcall(fn,value)
 end
 local function make(tab)
  local entries=encyclopedia[tab]
  table.sort(entries,function(a,b) return a.name:lower()<b.name:lower() end)
  local c=card(tab,tab..' encyclopedia',tab=='Roles' and 'Role summary, day and night guidance, and original description.' or 'Search perk captions, details, factions and rarity.',440)
  local search=new('TextBox',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,0,31),Text='',PlaceholderText='Search '..tab:lower()..'...',ClearTextOnFocus=false,TextSize=14,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},c);round(search,7);paint(search,'BackgroundColor3','raised');paint(search,'TextColor3','ink');paint(search,'PlaceholderColor3','muted')
  new('UIPadding',{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},search)
  local filters=tab=='Roles' and {'All','Town','Mafia','Veil','Neutral','Dynamic'} or {'All','Town','Mafia','Veil','Vaulted'}
  local chosenFilter='All';local filterButtons={}
  local left=frame(c,UDim2.fromOffset(12,134),UDim2.new(.41,-15,0,265),'nav',8)
  local list=new('ScrollingFrame',{Position=UDim2.fromOffset(5,5),Size=UDim2.new(1,-10,1,-10),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,0),Active=true},left);paint(list,'ScrollBarImageColor3','accent')
  local right=frame(c,UDim2.new(.41,4,0,134),UDim2.new(.59,-16,0,265),'nav',8)
  local heading=label(right,'Select an entry',UDim2.fromOffset(11,6),UDim2.new(1,-55,0,22),'ink',15,true)
  local meta=label(right,'',UDim2.fromOffset(11,30),UDim2.new(1,-20,0,18),'muted',11)
  local detailScroll=new('ScrollingFrame',{Position=UDim2.fromOffset(9,53),Size=UDim2.new(1,-18,1,-64),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.fromOffset(0,0),ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,Active=true},right);paint(detailScroll,'ScrollBarImageColor3','accent')
  local detail=new('TextBox',{Position=UDim2.fromOffset(3,0),Size=UDim2.new(1,-10,0,30),Text='',TextEditable=false,ClearTextOnFocus=false,MultiLine=true,TextWrapped=true,TextSize=13,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,BackgroundTransparency=1,BorderSizePixel=0},detailScroll);paint(detail,'TextColor3','ink')
  local status=label(c,'Select a result to read its description. ⧉ copies it.',UDim2.fromOffset(12,408),UDim2.new(1,-24,0,21),'muted',11)
  local current=nil;local usingClassic=false;local manualCopy=false;local rows={}
  local cardArt=tab=='Perks' and new('ImageLabel',{Position=UDim2.fromOffset(3,4),Size=UDim2.new(1,-12,0,300),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,Visible=false},detailScroll) or nil
  local classicButton
  local function layoutDetail()
   local width=math.max(100,detail.AbsoluteSize.X/math.max(.1,scale.Scale))
   local height=math.max(35,math.ceil(ts:GetTextSize(detail.Text,13,Enum.Font.Gotham,Vector2.new(width,100000)).Y)+18)
   local artHeight=cardArt and cardArt.Visible and 308 or 0
   detail.Position=UDim2.fromOffset(3,artHeight);detail.Size=UDim2.new(1,-10,0,height);detailScroll.CanvasSize=UDim2.fromOffset(0,height+artHeight+4)
  end
  local function show(entry,classic)
   current=entry;usingClassic=classic==true and entry.classic~=nil;manualCopy=false
   heading.Text=entry.name
   meta.Text=entry.category..(entry.rarity and ('  /  '..entry.rarity) or '')..(entry.vaulted and '  /  VAULTED' or '')..(entry.seasonal and '  /  SEASONAL (disabled in snapshot)' or '')
   if cardArt then
    cardArt.Image=entry.cardImage or entry.image or ''
    cardArt.ImageRectOffset=entry.cardOffset or Vector2.zero
    cardArt.ImageRectSize=entry.cardRect or Vector2.zero
    cardArt.Visible=(entry.cardImage~=nil or entry.image~=nil) and not usingClassic
   end
   detail.TextEditable=false;detail.Text=entryText(entry,usingClassic)
   classicButton.Visible=entry.classic~=nil;classicButton.Text=usingClassic and 'Standard' or 'Classic'
   detailScroll.CanvasPosition=Vector2.zero;layoutDetail()
  end
  local function copy(entry,classic)
   show(entry,classic)
   local value=plain(entry,classic)
   if copyText(value) then
    status.Text='Copied '..entry.name..(classic and ' (Classic)' or '')..' — paste in chat with Ctrl+V.'
   else
    manualCopy=true;detail.TextEditable=true;detail.Text=value;layoutDetail()
    status.Text='Clipboard unavailable. Select the text and press Ctrl+C.'
    detail:CaptureFocus()
    pcall(function() detail.CursorPosition=#value+1;detail.SelectionStart=1 end)
   end
  end
  button(right,'⧉',UDim2.new(1,-43,0,5),UDim2.fromOffset(34,28),function() if current then copy(current,usingClassic) end end).TextSize=19
  classicButton=button(c,'Classic',UDim2.new(1,-106,0,105),UDim2.fromOffset(94,22),function() if current and current.classic then show(current,not usingClassic) end end);classicButton.Visible=false
  bind(detailScroll:GetPropertyChangedSignal('AbsoluteSize'),layoutDetail)
  bind(scale:GetPropertyChangedSignal('Scale'),layoutDetail)
  bind(detail.FocusLost,function() if manualCopy and current then show(current,usingClassic) end end)
  local rowHeight=tab=='Perks' and 88 or 39;local rowStep=rowHeight+4
  for index,e in ipairs(entries) do
   local entry=e
   local row=frame(list,UDim2.fromOffset(0,0),UDim2.new(1,-5,0,rowHeight),'surface',6)
   if entry.image then
    new('ImageLabel',{Position=UDim2.fromOffset(5,5),Size=UDim2.fromOffset(28,28),BackgroundTransparency=1,Image=entry.image,ScaleType=Enum.ScaleType.Fit},row)
   else
    local chip=new('TextLabel',{Position=UDim2.fromOffset(5,5),Size=UDim2.fromOffset(28,28),BackgroundColor3=factionTint[entry.category] or rgb('AAAAAA'),Text=entry.name:sub(1,1),TextColor3=rgb('101010'),Font=Enum.Font.GothamBold,TextSize=14,BorderSizePixel=0},row);round(chip,6)
   end
   local titleButton=new('TextButton',{Position=UDim2.fromOffset(38,2),Size=UDim2.new(1,-76,0,20),Text=entry.name,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,AutoButtonColor=false,BorderSizePixel=0},row);paint(titleButton,'TextColor3','ink')
   bind(titleButton.Activated,function() show(entry,false) end)
   local group=label(row,entry.category..(entry.rarity and (' / '..entry.rarity) or ''),UDim2.fromOffset(38,20),UDim2.new(1,-76,0,15),'muted',10)
   if tab=='Perks' then
    local short=label(row,entry.cardText or entry.shortDescription,UDim2.fromOffset(8,37),UDim2.new(1,-16,0,rowHeight-41),'muted',11)
    short.TextWrapped=true;short.TextYAlignment=Enum.TextYAlignment.Top;short.TextTruncate=Enum.TextTruncate.AtEnd
   end
   local cp=button(row,'⧉',UDim2.new(1,-34,0,6),UDim2.fromOffset(28,27),function() copy(entry,false) end);cp.TextSize=17
   rows[#rows+1]={entry=entry,frame=row,words=(entry.name..' '..entry.category..' '..(entry.rarity or '')..' '..entry.description..' '..(entry.shortDescription or '')..' '..(entry.cardText or '')..' '..guideText(entry)..' '..(entry.classic or '')..(entry.vaulted and ' vaulted' or '')..(entry.seasonal and ' seasonal' or '')):lower()}
  end
  local countLabel=label(c,'',UDim2.fromOffset(12,105),UDim2.new(1,-128,0,22),'muted',11)
  local function filter()
   local query=search.Text:lower();local count=0;local first=nil;local retained=false
   for _,row in ipairs(rows) do
    local entry=row.entry;local match=chosenFilter=='All' or chosenFilter==entry.category or (chosenFilter=='Vaulted' and entry.vaulted)
    if match then for word in query:gmatch('%S+') do if not row.words:find(word,1,true) then match=false;break end end end
    row.frame.Visible=match
    if match then
     row.frame.Position=UDim2.fromOffset(0,count*rowStep);count+=1;first=first or entry
     if entry==current then retained=true end
    end
   end
   countLabel.Text=string.format('%d / %d entries',count,#entries)
   list.CanvasSize=UDim2.fromOffset(0,count*rowStep);list.CanvasPosition=Vector2.zero
   if not retained then
    if first then show(first,false) else current=nil;heading.Text='No results';meta.Text='';detail.Text='Try a different search or filter.';classicButton.Visible=false;if cardArt then cardArt.Visible=false;cardArt.Image='' end;layoutDetail() end
   end
  end
  countLabel.Position=UDim2.fromOffset(12,404)
  status.Position=UDim2.fromOffset(12,430);c.Size=UDim2.new(1,-8,0,456)
  classicButton.Position=UDim2.new(1,-106,0,404)
  local function showFilter()
   for name,b in pairs(filterButtons) do b.Text=(name==chosenFilter and '• ' or '')..name end
  end
  for i,name in ipairs(filters) do
   local filterName=name
   local b=button(c,name,UDim2.new((i-1)/#filters,12-(i-1)*24/#filters,0,97),UDim2.new(1/#filters,-28/#filters,0,25),function()
    chosenFilter=filterName;showFilter();filter();status.Text='Filter: '..filterName..' — select an entry to copy.'
   end)
   filterButtons[filterName]=b
  end
  showFilter()
  bind(search:GetPropertyChangedSignal('Text'),filter)
  filter()
 end
 make('Roles');make('Perks')
end

-- Search is a lightweight index of static feature cards, not a per-frame scan.
do
 searchUI.box=new('TextBox',{Position=UDim2.new(1,-306,0,15),Size=UDim2.fromOffset(216,30),Text='',PlaceholderText='Search all features...',ClearTextOnFocus=false,TextSize=12,Font=Enum.Font.Gotham,BorderSizePixel=0},top)
 round(searchUI.box,7);paint(searchUI.box,'BackgroundColor3','raised');paint(searchUI.box,'TextColor3','ink');paint(searchUI.box,'PlaceholderColor3','muted')
 title.Size=UDim2.new(1,-322,0,32)
 local results=frame(scroll,UDim2.fromOffset(0,0),UDim2.new(1,-8,0,60),'surface',12);outline(results);results.LayoutOrder=0;results.Visible=false;searchUI.frame=results
 local info=label(results,'Search results',UDim2.fromOffset(12,9),UDim2.new(1,-24,0,22),'muted',12,true)
 local index={};local previous='ESP'
 for _,entry in ipairs(cards) do
  local tab,c,name,desc=entry[1],entry[2],entry[3],entry[4]
  local keywords={tab,name,desc}
  for _,obj in ipairs(c:GetChildren()) do if obj:IsA('TextButton') or obj:IsA('TextLabel') or obj:IsA('TextBox') then table.insert(keywords,obj:IsA('TextBox') and obj.PlaceholderText or obj.Text) end end
  local record={entry=entry,keywords=table.concat(keywords,' '):lower()}
  record.button=button(results,tab..'  /  '..(name~='' and name or 'Settings'),UDim2.fromOffset(12,40),UDim2.new(1,-24,0,30),function()
   selectTab(tab);local offset=0
   for _,row in ipairs(cards) do if row==entry then break elseif row[1]==tab then offset+=row[2].Size.Y.Offset+9 end end
   scroll.CanvasPosition=Vector2.new(0,math.max(0,offset))
  end)
  record.button.Visible=false;table.insert(index,record)
 end
 bind(searchUI.box:GetPropertyChangedSignal('Text'),function()
  local q=searchUI.box.Text:lower():match('^%s*(.-)%s*$')
  if q=='' then if selected=='Search' then selectTab(previous) end;return end
  if selected~='Search' then previous=selected end
  local count=0
  for _,record in ipairs(index) do
   local match=true;for word in q:gmatch('%S+') do if not record.keywords:find(word,1,true) then match=false;break end end
   record.button.Visible=match;if match then count+=1;record.button.Position=UDim2.fromOffset(12,36+(count-1)*36) end
  end
  info.Text=count==0 and 'No matching features' or (tostring(count)..' matching features')
  results.Size=UDim2.new(1,-8,0,math.max(60,42+count*36))
  selectTab('Search');sub.Text='Select a result to open its setting.'
 end)
end

local drag
bind(top.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag={i.Position,root.Position} end end)
bind(UIS.InputChanged,function(i) if drag and i.UserInputType==Enum.UserInputType.MouseMovement then local d=i.Position-drag[1];local o=drag[2];root.Position=UDim2.new(o.X.Scale,o.X.Offset+d.X,o.Y.Scale,o.Y.Offset+d.Y) end end)
bind(UIS.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 and drag then drag=nil;fit() end end)
-- Share one cursor owner between the menu and armed click teleport.
-- Restore the original state only when both are inactive.
do
 local run=game:GetService('RunService')
 local guiService=game:GetService('GuiService')
 local stepName='KittyMafiaMenuCursor'
 local meetingStep='KittyMafiaMeetingCursor';local phaseConnection=nil
 local saved=nil;local currentPhase=nil
 local pHidden=false;local pWasFree=false;local pDeadline=0
 local pStep='KittyMafiaHiddenPointer'
 local pointerState=nil
 local function restorePointer(restoreVisible)
  local old=pointerState;pointerState=nil
  if not old then return end
  if restoreVisible then
   if UIS.MouseIconEnabled==false then UIS.MouseIconEnabled=old.icon end
   if old.pointer and old.pointer.Parent and old.pointer.Visible==false then old.pointer.Visible=old.visible end
  end
 end
 local function stopHiddenPointer(restoreVisible)
  pHidden=false;pWasFree=false;run:UnbindFromRenderStep(pStep);restorePointer(restoreVisible)
 end
 local function hideReleasedPointer()
  if not alive or not pHidden then return end
  if gui.Enabled or guiService.MenuIsOpen or UIS:GetFocusedTextBox() then
   restorePointer(true);return
  end
  if UIS.MouseBehavior~=Enum.MouseBehavior.Default then
   if pWasFree or os.clock()>pDeadline then stopHiddenPointer(false) end
   return
  end
  pWasFree=true
  local native=pg:FindFirstChild('CustomCursorGui')
  local pointer=native and native:IsA('ScreenGui') and native:FindFirstChild('Cursor')
  if pointer and not pointer:IsA('GuiObject') then pointer=nil end
  if not pointerState then pointerState={icon=UIS.MouseIconEnabled,pointer=pointer,visible=pointer and pointer.Visible or false}
  elseif pointerState.pointer~=pointer then
   restorePointer(true);pointerState={icon=UIS.MouseIconEnabled,pointer=pointer,visible=pointer and pointer.Visible or false}
  end
  if UIS.MouseIconEnabled then pointerState.icon=true;UIS.MouseIconEnabled=false end
  if pointer and pointer.Visible then pointerState.visible=true;pointer.Visible=false end
 end
 local stale=pg:FindFirstChild('KittyMafiaCursorLayer');if stale then stale:Destroy() end
 local cursorLayer=new('ScreenGui',{Name='KittyMafiaCursorLayer',Enabled=false,ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=101,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)
 -- A visible modal button also prevents the default Roblox camera from
 -- recapturing the mouse. Keep its hit region outside the playable area.
 new('TextButton',{Name='CursorModal',Size=UDim2.fromOffset(1,1),Position=UDim2.fromOffset(-4,-4),BackgroundTransparency=1,Text='',AutoButtonColor=false,Active=false,Selectable=false,Modal=true},cursorLayer)
 local fallback=new('TextLabel',{Name='MenuCursorFallback',Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Text='↖',TextSize=24,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Active=false,Selectable=false,Visible=false,ZIndex=100},cursorLayer)
 local function prepareCursor()
  if not saved then saved={behavior=UIS.MouseBehavior,icon=UIS.MouseIconEnabled,phase=currentPhase} end
 end
 local function applyCursor()
  if not alive or not (gui.Enabled or cursorOwner.teleport) or not saved then return end
  if guiService.MenuIsOpen then fallback.Visible=false;cursorLayer.Enabled=false;return end
  if not cursorLayer.Enabled then cursorLayer.Enabled=true end
  if UIS.MouseBehavior~=Enum.MouseBehavior.Default then
   -- Do not overwrite the initial snapshot with a later camera lock request.
   UIS.MouseBehavior=Enum.MouseBehavior.Default
  end
  -- Only draw a fallback for actual Kitty menu interaction, not P release or teleport.
  local native=pg:FindFirstChild('CustomCursorGui')
  local nativePointer=native and native:IsA('ScreenGui') and native.Enabled and native:FindFirstChild('Cursor')
  fallback.Visible=gui.Enabled and not UIS.MouseIconEnabled and not (nativePointer and nativePointer:IsA('GuiObject') and nativePointer.Visible)
  if fallback.Visible then
   local pos=UIS:GetMouseLocation()
   fallback.Position=UDim2.fromOffset(pos.X,pos.Y)
  end
 end
 local bound=false
 local function releaseCursor()
  if bound then run:UnbindFromRenderStep(stepName);bound=false end
  local previous=saved;saved=nil;drag=nil;fallback.Visible=false;cursorLayer.Enabled=false
  -- Respect a native camera/menu that has already chosen a new mouse state.
  if previous and not lifecycle.meeting and currentPhase~=nil and previous.phase==currentPhase and not guiService.MenuIsOpen then
   if UIS.MouseBehavior==Enum.MouseBehavior.Default then UIS.MouseBehavior=previous.behavior end
  end
 end
 local function syncCursor()
  if (gui.Enabled or cursorOwner.teleport) and alive then
   prepareCursor()
   if bound then return end
   applyCursor()
   run:BindToRenderStep(stepName,Enum.RenderPriority.Last.Value+1,applyCursor);bound=true
  else releaseCursor() end
 end
 local function openMenu()
  prepareCursor() -- capture before any visible modal can release the game camera
  gui.Enabled=true
  syncCursor()
 end
 cursorOwner.sync=syncCursor
 local function onPhase(phase)
  if not alive or phase==currentPhase then return end
  stopHiddenPointer(true)
  currentPhase=phase;lifecycle.meeting=phase=='Discussion' or phase=='Voting'
  -- Never replay a mouse snapshot captured during a different game phase.
  saved=nil
  if lifecycle.meeting then
   if lifecycle.releaseMeetingCamera then pcall(lifecycle.releaseMeetingCamera) end
   run:BindToRenderStep(meetingStep,Enum.RenderPriority.Last.Value+5,function()
    if not alive or not lifecycle.meeting or guiService.MenuIsOpen then return end
    -- The native Roblox meeting camera captures the pointer during RMB drag.
    -- Forcing Default here every frame interrupts that capture and causes stutter.
    -- Menu / teleport ownership is handled separately by applyCursor.
    if gui.Enabled or cursorOwner.teleport or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return end
    if UIS.MouseBehavior~=Enum.MouseBehavior.Default then UIS.MouseBehavior=Enum.MouseBehavior.Default end
   end)
  else run:UnbindFromRenderStep(meetingStep) end
  if gui.Enabled or cursorOwner.teleport then prepareCursor() end
  syncCursor()
 end
 task.spawn(function()
  while alive and not phaseConnection do
   local ok,c=pcall(function()
    local svc=existingService('gameService')
    if not alive then return nil end
    local state=svc.gamePhase
    local connection=state:observe(onPhase)
    if not alive then disconnect(connection);return nil end
    return connection
   end)
   if ok and c then if alive then phaseConnection=c else disconnect(c) end;return end
   if alive then task.wait(2) end
  end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function()
  if not gui.Enabled then
   drag=nil
   local focused=UIS:GetFocusedTextBox()
   if focused and focused:IsDescendantOf(gui) then focused:ReleaseFocus() end
  end
  syncCursor()
 end)
 bind(UIS.InputBegan,function(i)
  if i.KeyCode==Enum.KeyCode.P and not gui.Enabled and not guiService.MenuIsOpen and not UIS:GetFocusedTextBox() then
   if pHidden then stopHiddenPointer(true)
   else
    pHidden=true;pWasFree=false;pDeadline=os.clock()+.75
    run:BindToRenderStep(pStep,Enum.RenderPriority.Last.Value+10,hideReleasedPointer)
   end
   return
  end
  if i.KeyCode~=Enum.KeyCode.RightShift or UIS:GetFocusedTextBox() then return end
  if gui.Enabled then gui.Enabled=false else openMenu();fit() end
 end)
 onUnload(function()
  run:UnbindFromRenderStep(meetingStep);if phaseConnection then disconnect(phaseConnection);phaseConnection=nil end
  stopHiddenPointer(true);cursorOwner.sync=nil;cursorOwner.teleport=false;pcall(releaseCursor);pcall(function() cursorLayer:Destroy() end)
 end)
 openMenu()
end
local cameraConnection
local function watchCamera() if cameraConnection then cameraConnection:Disconnect() end;local camera=workspace.CurrentCamera;if camera then cameraConnection=camera:GetPropertyChangedSignal('ViewportSize'):Connect(fit) end;fit() end
bind(workspace:GetPropertyChangedSignal('CurrentCamera'),watchCamera)
unloadHub=function(destroyMenu)
 if lifecycle.closed then return end
 lifecycle.closed=true;alive=false;autoEnabled=false;generation+=1
 -- Explicit teardown before menu destruction, even with deferred Roblox signals.
 for _,group in ipairs({connections,shopSubscriptions,roundSubscriptions,rowConnections,pickerConnections,catalogConnections}) do
  for _,c in pairs(group) do disconnect(c) end;table.clear(group)
 end
 if cameraConnection then disconnect(cameraConnection);cameraConnection=nil end
 for _,cleanup in ipairs(lifecycle.cleanups) do
  local ok,err=pcall(cleanup);if not ok then warn('[Kitty Hub X unload] '..tostring(err)) end
 end
 table.clear(lifecycle.cleanups)
 pcall(releaseEmpSetting)
 -- Destroy only our own objects, including any created before mark registration failed.
 for obj in pairs(lifecycle.owned) do
  if obj~=gui then pcall(function() obj:Destroy() end) end
 end
 table.clear(lifecycle.owned)
 -- Exact-name fallback for orphaned objects from prior versions.
 local guiNames={KittyOverlayLabel=true,KittyEMPMarker=true,KittySilenceLabel=true,KittyMafiaOverlay=true,KittyMafiaNotifications=true,KittyMafiaPublicVotes=true,KittyMafiaCursorLayer=true}
 for _,obj in ipairs(pg:GetDescendants()) do
  if guiNames[obj.Name] and (obj:IsA('BillboardGui') or obj:IsA('ScreenGui') or obj:IsA('Folder')) then pcall(function() obj:Destroy() end) end
 end
 for _,obj in ipairs(workspace:GetChildren()) do
  if obj.Name=='KittyMafiaLocalHighlights' and obj:IsA('Folder') then pcall(function() obj:Destroy() end) end
 end
 for _,root in ipairs({player.Character or workspace.CurrentCamera,workspace.CurrentCamera}) do
  if root then for _,obj in ipairs(root:GetDescendants()) do
   if obj.Name=='KittyMafiaFlashlightBoost' and obj:IsA('Light') then pcall(function() obj:Destroy() end) end
  end end
 end
 if destroyMenu then pcall(function() gui:Destroy() end) end
 print('[Kitty Hub X] Unloaded.')
end
gui.Destroying:Connect(function() unloadHub(false) end)
refreshPalette();selectTab('ESP');watchCamera()
) or raw:match("^the witch's hex has sealed (.+)'s lips$")
     if named then
      local found,count=nil,0
      for _,p in ipairs(Players:GetPlayers()) do
       local ch=p.Character;local hum=ch and ch:FindFirstChildOfClass('Humanoid')
       local display=p:GetAttribute('DisguiseName') or (ch and ch:GetAttribute('DisguiseName')) or (hum and hum.DisplayName)
       if type(display)=='string' and display:lower()==named and hum and hum.Health>0 then found=p;count+=1 end
      end
      if count==1 and found and found~=player then
       notes.marked[found.UserId]={character=found.Character,confirmed=true,source='announcement'}
      end
     end
     return
    end
    local uid=msg.TextSource.UserId;local p=Players:GetPlayerByUserId(uid)
    if p and p.Character then notes.lastPublic[uid]={character=p.Character,time=os.clock()};if notes.scanPhase=='Discussion' then notes.speakers[uid]=true;notes.meetingMessages+=1 end;notes.flags[uid]=nil end
   end)
  end)
  if ok and conn then table.insert(notes.connections,conn) end
  configHooks.experimentalSilence={get=function() return notes.experimental end,apply=function(value) if type(value)=='boolean' then apply(value) end end}
 end
 do
  local stab=appearance.stab
  local c=card('ESP','Stab Confirmation (Experimental)','TESTING ONLY — speculative results can be incorrect.',112)
  local b
  local function apply(value)
   stab.experimental=value==true;table.clear(stab.testRoles)
   b.Text='Stab Confirmation: '..(stab.experimental and 'ON' or 'OFF')
   if stab.experimental and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
  end
  b=button(c,'Stab Confirmation: OFF',UDim2.fromOffset(12,57),UDim2.new(1,-24,0,32),function() apply(not stab.experimental) end)
  label(c,'Mafia (EXP) label; stab details in notifications.',UDim2.fromOffset(12,91),UDim2.new(1,-24,0,17),'muted',10)
  configHooks.experimentalStab={get=function() return stab.experimental end,apply=function(value) if type(value)=='boolean' then apply(value) end end}
 end
 local notificationCard=card('ESP','Ingame Notifications','',112)
 do
  local toggle,readout,fill,thumb
  local function render()
   toggle.Text='Notifications: '..(notices.enabled and 'ON' or 'OFF')
   readout.Text=string.format('%ds',notices.duration)
   local ratio=(notices.duration-2)/13;fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function apply(v,duration)
   if type(duration)=='number' and duration==duration then notices.duration=math.floor(math.clamp(duration,2,15)+.5) end
   if type(v)=='boolean' then
    notices.enabled=v
    if not v then notices:clear(false) end
    if v and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON';sync() end
   end
   render()
  end
  toggle=button(notificationCard,'Notifications: OFF',UDim2.fromOffset(12,36),UDim2.new(.5,-18,0,32),function() apply(not notices.enabled) end)
  label(notificationCard,'Duration',UDim2.new(.5,5,0,37),UDim2.new(.5,-65,0,20),'muted',12,true)
  readout=label(notificationCard,'',UDim2.new(1,-60,0,37),UDim2.fromOffset(48,20),'ink',12,true);readout.TextXAlignment=Enum.TextXAlignment.Right
  local track=frame(notificationCard,UDim2.new(.5,8,0,76),UDim2.new(.5,-25,0,8),'raised',4)
  fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(16,16),'accent',8);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.new(.5,0,0,64),Size=UDim2.new(.5,-8,0,32),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},notificationCard)
  local function change(x) if track.AbsoluteSize.X>0 then apply(nil,2+13*math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)) end end
  bind(hit.InputBegan,function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then appearance.drag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X) end end)
  configHooks.notifications={get=function() return {enabled=notices.enabled,duration=notices.duration} end,apply=function(data) if type(data)=='table' then apply(data.enabled,data.duration) end end}
  notices.refreshSetting=render;render()
 end
 do
  local notes=silenceNotes
  local function clear()
   notes.selfSilenced=false;notes.serial+=1;table.clear(notes.marked);table.clear(notes.samples);table.clear(notes.flags);table.clear(notes.speakers);notes.meetingMessages=0;notes.scanPhase=nil;notes.meetingAt=nil
  end
  -- Observe the same local system-message feed used by chatController.
  -- Personal notification only; no hidden relay or actor inference.
  task.spawn(function()
   local chatBound,roundBound=false,false
   while alive and not notes.closed and not (chatBound and roundBound) do
    if not chatBound then
     local ok,conn=pcall(function()
      return existingService('chatService').onSystemMessage:connect(function(message,body,source)
       if notes.closed or not alive then return end
       if notes.experimental and notes.scanPhase=='Discussion' and type(body)=='string' and body~='' and typeof(source)=='Instance' then
        local p=source:IsA('Player') and source or source:IsA('Model') and Players:GetPlayerFromCharacter(source) or nil
        if p and p.Character then notes.lastPublic[p.UserId]={character=p.Character,time=os.clock()};notes.speakers[p.UserId]=true;notes.meetingMessages+=1;notes.flags[p.UserId]=nil end
       end
       if body or type(message)~='string' then return end
       notices:witchDeparture(message)
       local plain=message:gsub('<[^>]->',''):gsub('’',"'"):lower()
       if not plain:find("the witch's hex has sealed your lips",1,true) then return end
       if not notes.selfSilenced then
        notes.selfSilenced=true;notes.serial+=1
        notices:push('self-silence:'..notes.serial,'WITCH SILENCE','You have been silenced until the next discussion.',rgb('C084FC'))
       end
      end)
     end)
     if ok and conn then if notes.closed or not alive then disconnect(conn);return end;table.insert(notes.connections,conn);chatBound=true end
    end
    if not roundBound then
     local pending={}
     local ok=pcall(function()
      local gs=existingService('gameService')
      notes.phase=gs.gamePhase:get();notes.started=gs.gameStarted:get()
      local phaseConn=gs.gamePhase:observe(function(phase)
       if notes.closed or not alive then return end
       local previous=notes.phase;notes.phase=phase
       if phase=='Night' and previous~=nil and previous~='Night' then clear() end
      end)
      assert(phaseConn,'No phase subscription');table.insert(pending,phaseConn)
      local roundConn=gs.gameStarted:observe(function(started)
       if notes.closed or not alive then return end
       local previous=notes.started;notes.started=started
       if previous==true and started~=true then clear();table.clear(notes.history);table.clear(notes.lastPublic) end
      end)
      assert(roundConn,'No round subscription');table.insert(pending,roundConn)
     end)
     if ok and alive and not notes.closed then
      for _,conn in ipairs(pending) do table.insert(notes.connections,conn) end
      roundBound=true;notes.phaseReady=true
     else for _,conn in ipairs(pending) do disconnect(conn) end end
    end
    if not (chatBound and roundBound) then task.wait(2) end
   end
  end)
  onUnload(function()
   notes.closed=true;table.clear(notes.marked);table.clear(notes.history);table.clear(notes.samples);table.clear(notes.lastPublic);table.clear(notes.flags);table.clear(notes.speakers)
   for _,conn in ipairs(notes.connections) do disconnect(conn) end
   table.clear(notes.connections)
  end)
 end

 local votesCard=card('ESP','Voting ESP (Experimental)','IN TESTING — native totals and marked pose estimates.',96)
 do
  local b
  b=button(votesCard,'Show Votes: OFF',UDim2.fromOffset(12,55),UDim2.new(1,-24,0,32),function()
   opts.votes=not opts.votes;b.Text='Show Votes'..(opts.votes and ': ON' or ': OFF')
   if opts.votes and not opts.players then opts.players=true;buttons.players[1].Text='Player ESP: ON' end
   sync()
  end)
  buttons.votes={b,'Show Votes'}
 end
 -- Independent label sizes; use existing UI input events, not a render loop.
 function appearance.addSlider(id,titleText,minValue,maxValue)
  minValue=minValue or 50;maxValue=maxValue or 150;appearance.ranges[id]={minValue,maxValue}
  local c=card('ESP',titleText,'',83)
  local readout=label(c,'',UDim2.new(1,-84,0,10),UDim2.fromOffset(68,22),'ink',12,true)
  readout.TextXAlignment=Enum.TextXAlignment.Right
  local track=frame(c,UDim2.fromOffset(16,50),UDim2.new(1,-32,0,8),'raised',4)
  local fill=frame(track,UDim2.fromScale(0,0),UDim2.fromScale(0,1),'accent',4)
  local thumb=frame(track,UDim2.fromScale(0,.5),UDim2.fromOffset(16,16),'accent',8);thumb.AnchorPoint=Vector2.new(.5,.5)
  local hit=new('TextButton',{Position=UDim2.fromOffset(8,38),Size=UDim2.new(1,-16,0,32),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5},c)
  local function render()
   local ratio=(appearance[id]-minValue)/(maxValue-minValue)
   readout.Text=tostring(appearance[id])..'%';fill.Size=UDim2.fromScale(ratio,1);thumb.Position=UDim2.fromScale(ratio,.5)
  end
  local function change(x)
   if track.AbsoluteSize.X<=0 then return end
   local value=math.floor((minValue+math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)*(maxValue-minValue))/5+.5)*5
   if value==appearance[id] then return end
   appearance[id]=value;render();appearance.refresh()
  end
  appearance.sliders[id]=render;render()
  bind(hit.InputBegan,function(input)
   if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
    appearance.drag={input=input,change=change};scroll.ScrollingEnabled=false;change(input.Position.X)
   end
  end)
 end
 appearance.addSlider('playerSize','Player ESP size')
 appearance.addSlider('medkitSize','Medkit ESP size')
 do
  local c=card('ESP','Nameplate boxes','',76)
  local b
  b=button(c,'Show boxes: ON',UDim2.fromOffset(12,36),UDim2.new(1,-24,0,32),function()
   opts.boxes=not opts.boxes;b.Text='Show boxes'..(opts.boxes and ': ON' or ': OFF');appearance.refresh()
  end)
  buttons.boxes={b,'Show boxes'}
 end
 function appearance.endDrag()
  if appearance.drag then appearance.drag=nil;scroll.ScrollingEnabled=true end
 end
 bind(UIS.InputChanged,function(input)
  local drag=appearance.drag
  if drag and (input==drag.input or (drag.input.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then drag.change(input.Position.X) end
 end)
 bind(UIS.InputEnded,function(input)
  local drag=appearance.drag
  if drag and (input==drag.input or input.UserInputType==Enum.UserInputType.MouseButton1) then appearance.endDrag() end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function() if not gui.Enabled then appearance.endDrag() end end)
 appearance.addSlider('playerFill','Player fill transparency',0,100)
 appearance.addSlider('medkitFill','Medkit fill transparency',0,100)
 -- ESP theme gallery: separate from main menu styling.
 do
  local c=card('ESP','ESP Themes','10 built-in presets - live preview - cosmetic only',370)
  local preview=new('Frame',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,0,94),BackgroundColor3=rgb('12131B'),BorderSizePixel=0},c);round(preview,9)
  local previewBorder=new('UIStroke',{Thickness=1,Color=rgb('AAAAAA'),ApplyStrokeMode=Enum.ApplyStrokeMode.Border},preview)
  local previewBanner=new('TextLabel',{Position=UDim2.fromOffset(9,5),Size=UDim2.new(1,-18,0,15),BackgroundTransparency=1,Text='',TextSize=11,TextColor3=rgb('FFFFFF'),Font=Enum.Font.GothamBold},preview)
  local samples={}
  for index,spec in ipairs({{'mafia','MAFIA'},{'veil','VEIL'},{'doctor','DOCTOR'},{'vigilante','VIGILANTE'},{'janitor','JANITOR'}}) do
   local key,name=spec[1],spec[2]
   local tile=new('Frame',{Position=UDim2.new((index-1)/5,9-(index-1)*3.6,0,26),Size=UDim2.new(.2,-6,0,57),BackgroundColor3=rgb('15151F'),BorderSizePixel=0},preview);round(tile,6)
   local stroke=new('UIStroke',{Thickness=1.5,Color=rgb('FFFFFF'),ApplyStrokeMode=Enum.ApplyStrokeMode.Border},tile)
   local playerLabel=new('TextLabel',{Position=UDim2.fromOffset(2,4),Size=UDim2.new(1,-4,0,24),Text='Player',TextSize=13,Font=Enum.Font.GothamBold,TextColor3=rgb('FFFFFF'),BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},tile)
   local roleLabel=new('TextLabel',{Position=UDim2.fromOffset(2,29),Size=UDim2.new(1,-4,0,20),Text=name,TextSize=10,Font=Enum.Font.GothamBold,TextColor3=rgb('FFFFFF'),BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd},tile)
   samples[key]={tile=tile,stroke=stroke,playerLabel=playerLabel,roleLabel=roleLabel}
  end
  local chosen=label(c,'',UDim2.fromOffset(12,158),UDim2.new(1,-24,0,20),'ink',12,true)
  local themeButtons={}
  local function render()
   local t=appearance.getTheme()
   chosen.Text='Active: '..appearance.theme..'  /  custom HEX overrides take priority'
   preview.BackgroundColor3=rgb(t.deep);previewBorder.Color=rgb(t.colors.veil);previewBorder.Thickness=t.stroke
   previewBanner.Text=t.banner;previewBanner.TextColor3=rgb(t.ink);previewBanner.Font=t.font
   for key,item in pairs(samples) do
    local col=appearance.themeColor(key,rgb(appearance.roleDefaults[key]))
    item.tile.BackgroundColor3=col:Lerp(rgb(t.bg),.86);item.stroke.Color=col;item.stroke.Thickness=t.stroke;item.stroke.Transparency=t.alpha
    item.tile:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,t.radius)
    item.playerLabel.Font=t.font;item.playerLabel.TextColor3=rgb(t.ink);item.roleLabel.TextColor3=col
   end
   for name,b in pairs(themeButtons) do b.Text=(name==appearance.theme and '• ' or '')..name end
  end
  local function apply(name)
   if type(name)~='string' or not appearance.themes[name] then return end
   appearance.theme=name;render()
   if appearance.refreshRoleEditors then appearance.refreshRoleEditors() end
   appearance.refresh()
  end
  for index,name in ipairs(appearance.themeOrder) do
   local themeName=name;local column=(index-1)%2;local row=math.floor((index-1)/2)
   themeButtons[name]=button(c,name,UDim2.new(column*.5,12-column*8,0,185+row*33),UDim2.new(.5,-16,0,28),function() apply(themeName) end)
  end
  appearance.refreshThemePreview=render
  configHooks.espTheme={get=function() return appearance.theme end,apply=apply}
  render()
 end
 -- Role colors are presentation-only; keep base faction values for detection and priority.
 do
  local c=card('ESP','Role highlight colors','Custom HEX overrides themes; Reset restores active preset.',282)
  local editors={}
  local function refresh(key)
   local e=editors[key];if not e then return end
   local hex=appearance.roleColors[key] or appearance.themeDefault(key)
   e.input.Text='#'..hex;e.swatch.BackgroundColor3=rgb(hex)
  end
  local function apply(key,raw)
   local hex=type(raw)=='string' and raw:match('^%s*#?(%x%x%x%x%x%x)%s*$')
   if not hex then refresh(key);return end
   hex=hex:upper()
   appearance.roleColors[key]=hex;appearance.roleRGB[key]=rgb(hex)
   refresh(key);if appearance.refreshThemePreview then appearance.refreshThemePreview() end
  end
  local function reset(key)
   appearance.roleColors[key]=nil;appearance.roleRGB[key]=nil;refresh(key)
   if appearance.refreshThemePreview then appearance.refreshThemePreview() end
  end
  appearance.refreshRoleEditors=function() for key in pairs(editors) do refresh(key) end end
  for index,spec in ipairs({{'mafia','Mafia'},{'vigilante','Vigilante'},{'veil','Veil'},{'doctor','Doctor'},{'janitor','Janitor'}}) do
   local key,name=spec[1],spec[2];local y=64+(index-1)*35
   label(c,name,UDim2.fromOffset(12,y),UDim2.fromOffset(100,27),'ink',13,true)
   local swatch=new('Frame',{Position=UDim2.fromOffset(112,y+3),Size=UDim2.fromOffset(23,23),BorderSizePixel=0},c);round(swatch,5);outline(swatch)
   local input=new('TextBox',{Position=UDim2.fromOffset(142,y),Size=UDim2.new(1,-285,0,27),Text='',ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=13,BorderSizePixel=0},c);round(input,6);paint(input,'TextColor3','ink');paint(input,'BackgroundColor3','raised')
   editors[key]={input=input,swatch=swatch}
   button(c,'Apply',UDim2.new(1,-136,0,y),UDim2.fromOffset(58,27),function() apply(key,input.Text) end)
   button(c,'Reset',UDim2.new(1,-71,0,y),UDim2.fromOffset(59,27),function() reset(key) end)
   bind(input.FocusLost,function(enter) if enter then apply(key,input.Text) end end)
   refresh(key)
  end
  button(c,'Reset all role colors',UDim2.fromOffset(12,242),UDim2.new(1,-24,0,28),function()
   for key in pairs(appearance.roleDefaults) do reset(key) end
  end)
  configHooks.roleColors={get=function() return table.clone(appearance.roleColors) end,apply=function(data)
   if type(data)~='table' then return end
   for key,hex in pairs(appearance.roleDefaults) do
    reset(key)
    if type(data[key])=='string' then apply(key,data[key]) end
   end
  end}
 end
 -- Team channel evidence remains enabled; no separate UI switch.
 configHooks.esp={get=function() return {players=opts.players,medkits=opts.medkits,votes=opts.votes,boxes=opts.boxes,playerSize=appearance.playerSize,medkitSize=appearance.medkitSize,playerFill=appearance.playerFill,medkitFill=appearance.medkitFill} end,apply=function(data)
  if type(data)~='table' then return end
  for key,entry in pairs(buttons) do if type(data[key])=='boolean' then opts[key]=data[key];entry[1].Text=entry[2]..(opts[key] and ': ON' or ': OFF') end end
  for id,render in pairs(appearance.sliders) do
   local value=data[id]
   if value==nil and (id=='playerFill' or id=='medkitFill') and type(data.transparency)=='number' then value=data.transparency*100 end
   local bounds=appearance.ranges[id]
   if type(value)=='number' and value==value and value<math.huge and value>-math.huge then appearance[id]=math.floor(math.clamp(value,bounds[1],bounds[2])/5+.5)*5;render() end
  end
  sync();appearance.refresh()
 end}
 onUnload(function()
  opts.players=false;opts.medkits=false;opts.votes=false;notices.enabled=false;appearance.stab.experimental=false;table.clear(appearance.stab.testRoles)
  pcall(stop);pcall(function() notices:clear(true) end)
  if notices.layer then pcall(function() notices.layer:Destroy() end);notices.layer=nil;notices.holder=nil end
 end)
 sync()
end
setupOverlay()

local themeCard=card('Customize','Theme gallery','Select a preset. Black is the default.',235)
local themeButtons={};local refreshPalette
for i,name in ipairs(order) do local chosen=name;local col=(i-1)%3;local row=math.floor((i-1)/3)
 local b=button(themeCard,name,UDim2.new(col/3,12-col*4,0,60+row*33),UDim2.new(1/3,-16,0,28),function() theme=chosen;overrides={};refreshPalette() end);themeButtons[chosen]=b
 local sw=new('Frame',{Position=UDim2.fromOffset(6,9),Size=UDim2.fromOffset(10,10),BackgroundColor3=themes[chosen].accent,BorderSizePixel=0},b);round(sw,5)
end
local studio=card('Customize','Custom colors','Select a menu element and enter any six-digit HEX color.',250)
local roles={{'ink','Main text'},{'muted','Muted text'},{'accent','Accent'},{'shell','Window'},{'nav','Sidebar'},{'surface','Cards'},{'raised','Buttons'},{'selected','Selection'},{'line','Borders'}}
local selectedRole='ink';local roleButtons={}
local preview=new('Frame',{Position=UDim2.fromOffset(12,161),Size=UDim2.fromOffset(32,30),BorderSizePixel=0},studio);round(preview,6);outline(preview)
local input=new('TextBox',{Position=UDim2.fromOffset(52,161),Size=UDim2.new(1,-156,0,30),Text='',PlaceholderText='#RRGGBB',ClearTextOnFocus=false,Font=Enum.Font.Gotham,TextSize=13,BorderSizePixel=0},studio);round(input,7);paint(input,'BackgroundColor3','raised');paint(input,'TextColor3','ink');paint(input,'PlaceholderColor3','muted')
local status=label(studio,'',UDim2.fromOffset(12,195),UDim2.new(1,-24,0,20),'muted',11)
local function refreshEditor() local c=p[selectedRole];preview.BackgroundColor3=c;input.Text=string.format('#%02X%02X%02X',math.floor(c.R*255+.5),math.floor(c.G*255+.5),math.floor(c.B*255+.5));status.Text=overrides[selectedRole] and 'Custom color' or 'Preset color';for k,b in pairs(roleButtons) do b.BackgroundColor3=p[k==selectedRole and 'selected' or 'raised'] end end
for i,d in ipairs(roles) do local key,name=d[1],d[2];local col=(i-1)%3;local row=math.floor((i-1)/3);roleButtons[key]=button(studio,name,UDim2.new(col/3,12-col*4,0,60+row*32),UDim2.new(1/3,-16,0,27),function() selectedRole=key;refreshEditor() end) end
local function apply() local h=input.Text:match('^%s*#?(%x%x%x%x%x%x)%s*$');if not h then status.Text='Enter six HEX digits';return end;overrides[selectedRole]=rgb(h);refreshPalette() end
button(studio,'Apply',UDim2.new(1,-96,0,161),UDim2.fromOffset(84,30),apply);bind(input.FocusLost,function(enter) if enter then apply() end end)
button(studio,'Reset selected',UDim2.fromOffset(12,218),UDim2.new(.5,-17,0,25),function() overrides[selectedRole]=nil;refreshPalette() end)
button(studio,'Reset colors',UDim2.new(.5,5,0,218),UDim2.new(.5,-17,0,25),function() overrides={};refreshPalette() end)
do
 local c=card('Customize','Toggle accent color','Set the glow, border and active switch color.',152)
 local swatch=new('Frame',{Position=UDim2.fromOffset(12,62),Size=UDim2.fromOffset(32,30),BorderSizePixel=0},c);round(swatch,6);outline(swatch)
 local input=new('TextBox',{Position=UDim2.fromOffset(52,62),Size=UDim2.new(1,-206,0,30),Text='#'..switchStyle.hex,ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=14,BorderSizePixel=0},c);round(input,6);paint(input,'TextColor3','ink');paint(input,'BackgroundColor3','raised')
 local function apply(raw)
  local hex=type(raw)=='string' and raw:match('^%s*#?(%x%x%x%x%x%x)%s*$')
  if not hex then input.Text='#'..switchStyle.hex;return false end
  switchStyle.hex=hex:upper();input.Text='#'..switchStyle.hex;swatch.BackgroundColor3=rgb(switchStyle.hex)
  for obj,refresh in pairs(switchStyle.refreshers) do if obj.Parent then refresh() else switchStyle.refreshers[obj]=nil end end
  return true
 end
 button(c,'Apply',UDim2.new(1,-145,0,62),UDim2.fromOffset(62,30),function() apply(input.Text) end)
 button(c,'Reset',UDim2.new(1,-76,0,62),UDim2.fromOffset(64,30),function() apply('A879FF') end)
 for i,hex in ipairs({'A879FF','7254F3','FF78C8','59D7FF','65F5C0','FF596F','EFC86A','E8EDF5'}) do
  local b=new('TextButton',{Position=UDim2.new((i-1)/8,12-(i-1)*24/8,0,106),Size=UDim2.new(1/8,-8,0,28),Text='',BackgroundColor3=rgb(hex),BorderSizePixel=0},c);round(b,6)
  bind(b.Activated,function() apply(hex) end)
 end
 bind(input.FocusLost,function(enter) if enter then apply(input.Text) end end)
 configHooks.switchColor={get=function() return switchStyle.hex end,apply=apply}
 apply(switchStyle.hex)
end
local edge=card('Customize','Borders','Adjust menu outline thickness.',100)
local edgeLabel=label(edge,'1 px',UDim2.fromOffset(55,60),UDim2.fromOffset(80,27),'ink',12,true);edgeLabel.TextXAlignment=Enum.TextXAlignment.Center
local function edgeUpdate() for i=#strokes,1,-1 do local s=strokes[i];if s.Parent then s.Thickness=borderWidth;s.Enabled=borderWidth>0 else table.remove(strokes,i) end end;edgeLabel.Text=string.format('%g px',borderWidth) end
button(edge,'−',UDim2.fromOffset(12,60),UDim2.fromOffset(35,27),function() borderWidth=math.max(0,borderWidth-.5);edgeUpdate() end)
button(edge,'+',UDim2.fromOffset(143,60),UDim2.fromOffset(35,27),function() borderWidth=math.min(4,borderWidth+.5);edgeUpdate() end)
refreshPalette=function() p=table.clone(themes[theme]);for k,v in pairs(overrides) do p[k]=v end;for i=#paints,1,-1 do if not paints[i][1].Parent then table.remove(paints,i) end end;for _,d in ipairs(paints) do d[1][d[2]]=p[d[3]] end;for k,b in pairs(tabs) do b.BackgroundColor3=p[k==selected and 'selected' or 'nav'] end;for k,b in pairs(themeButtons) do b.BackgroundColor3=p[k==theme and 'selected' or 'raised'] end;badge.Text=(next(overrides) and 'CUSTOM' or theme:upper())..' / MAFIA';refreshEditor();if refreshInventoryColors then refreshInventoryColors() end end

-- Configuration profile: local file storage when available, JSON otherwise.
do
 local http=game:GetService('HttpService')
 local path='KittyVisionMafia.config.json'
 local autoload=false;local saved=nil;local autoButton;local busy=false;local sessionNewer=false
 local cfg=card('Config','Configuration','Save preferences and keybinds. Movement actions are never auto-armed.',135)
 local transfer=card('Config','Import / export','Copy or paste a JSON profile if local file storage is unavailable.',140)
 local text=new('TextBox',{Position=UDim2.fromOffset(12,57),Size=UDim2.new(1,-24,0,40),Text='',PlaceholderText='Profile JSON',ClearTextOnFocus=false,TextSize=12,Font=Enum.Font.Code,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},transfer)
 round(text,7);paint(text,'BackgroundColor3','raised');paint(text,'TextColor3','ink');paint(text,'PlaceholderColor3','muted')
 local message=label(cfg,'',UDim2.fromOffset(12,108),UDim2.new(1,-24,0,20),'muted',11)
 local function tell(t) if alive then message.Text=t end end
 local function updateAuto() autoButton.Text='Auto-load: '..(autoload and 'ON' or 'OFF') end
 local function snapshot()
  local colors={};for k,v in pairs(overrides) do colors[k]={v.R,v.G,v.B} end
  local data={version=1,autoload=autoload,appearance={theme=theme,colors=colors,border=borderWidth,zoom=zoom},settings={}}
  for k,hook in pairs(configHooks) do data.settings[k]=hook.get() end
  return data
 end
 local function decode(raw)
  if type(raw)~='string' or #raw>65536 then return nil end
  local ok,data=pcall(http.JSONDecode,http,raw)
  if ok and type(data)=='table' and data.version==1 and type(data.settings)=='table' then return data end
  return nil
 end
 local function readProfile()
  if type(readfile)~='function' then return nil end
  local ok,raw=pcall(readfile,path);return ok and decode(raw) or nil
 end
 local function persist(data)
  local ok,raw=pcall(http.JSONEncode,http,data)
  if not ok then tell('Could not encode configuration.');return false end
  saved=data;text.Text=raw;sessionNewer=true
  if type(writefile)~='function' then tell('Session saved. Copy JSON for future sessions.');return false end
  local written=pcall(writefile,path,raw)
  if not written then tell('File write failed. Copy JSON instead.');return false end
  if type(readfile)=='function' then
   local readOK,check=pcall(readfile,path)
   if not readOK or check~=raw then tell('Save could not be verified. Copy JSON.');return false end
   sessionNewer=false;tell('Configuration saved and verified.')
  else
   tell('File written; read-back unavailable. Copy JSON as backup.')
  end
  return true
 end
 local function applyProfile(data)
  if busy then return end;busy=true
  local errors=0;local a=data.appearance
  if type(a)=='table' then
   if type(a.theme)=='string' and themes[a.theme] then theme=a.theme end
   overrides={}
   if type(a.colors)=='table' then for k,v in pairs(a.colors) do if p[k] and type(v)=='table' and type(v[1])=='number' and type(v[2])=='number' and type(v[3])=='number' and v[1]==v[1] and v[2]==v[2] and v[3]==v[3] then overrides[k]=Color3.new(math.clamp(v[1],0,1),math.clamp(v[2],0,1),math.clamp(v[3],0,1)) end end end
   if type(a.border)=='number' and a.border==a.border then borderWidth=math.clamp(a.border,0,4) end
   if type(a.zoom)=='number' and a.zoom==a.zoom then zoom=math.clamp(a.zoom,.6,1.4) end
   refreshPalette();edgeUpdate();fit()
  end
  autoload=data.autoload==true;updateAuto()
  local done={};local failed={}
  local function loadSetting(k)
   if done[k] then return end;done[k]=true
   local hook=configHooks[k]
   if not alive or not hook or data.settings[k]==nil then return end
   local ok,result=pcall(hook.apply,data.settings[k])
   if not ok or result==false then
    errors+=1;table.insert(failed,k);warn('[Kitty Config] '..k..': '..tostring(result))
   end
  end
  -- Preserve dependency order, then restore any newly registered settings automatically.
  for _,k in ipairs({'movement','esp','identity','disguise','notifications','espTheme','roleColors','visualLighting','emp'}) do loadSetting(k) end
  local extra={}
  for k in pairs(configHooks) do if not done[k] then table.insert(extra,k) end end
  table.sort(extra)
  for _,k in ipairs(extra) do loadSetting(k) end
  busy=false;tell(errors==0 and 'Configuration loaded.' or ('Load failed: '..table.concat(failed,', ')))
 end
 button(cfg,'Save config',UDim2.fromOffset(12,56),UDim2.new(1/3,-12,0,34),function() if not busy then persist(snapshot()) end end)
 button(cfg,'Load config',UDim2.new(1/3,4,0,56),UDim2.new(1/3,-12,0,34),function() local data=(sessionNewer and saved) or readProfile() or saved;if data then applyProfile(data) else tell('No saved configuration.') end end)
 autoButton=button(cfg,'Auto-load: OFF',UDim2.new(2/3,-4,0,56),UDim2.new(1/3,-8,0,34),function()
  if busy then return end;autoload=not autoload;updateAuto();local data=(sessionNewer and saved) or readProfile() or saved or snapshot();data.autoload=autoload;persist(data)
 end)
 button(transfer,'Export JSON',UDim2.fromOffset(12,103),UDim2.new(.5,-18,0,27),function() local ok,raw=pcall(http.JSONEncode,http,snapshot());if ok then text.Text=raw;tell('JSON ready to copy.') end end)
 button(transfer,'Import JSON',UDim2.new(.5,6,0,103),UDim2.new(.5,-18,0,27),function() local data=decode(text.Text);if data then applyProfile(data) else tell('Invalid configuration JSON.') end end)
 saved=readProfile()
 if saved then autoload=saved.autoload==true;updateAuto();if autoload then task.defer(function() if alive then applyProfile(saved) end end) end
 elseif type(writefile)~='function' or type(readfile)~='function' then tell('Local storage unavailable; use JSON import/export.') end
end
-- Local reference snapshot: roles and perksConfig, 2026-12-07.
do
 local encyclopedia=game:GetService('HttpService'):JSONDecode([===[{"Roles":[{"id":"civilian","name":"Civilian","description":"Trust is a death sentence. Unmask the liars and vote out every member of the Mafia to secure a Town victory.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Do not guess out loud without a reason.","Discussion":"Say what you saw and where you saw it.","Night":"You have no power tonight. Stay near other people and watch who walks off alone.","Day":"Look at the body and remember where it was.","Voting":"Vote for the person you have a reason to doubt."}},{"id":"detainer","name":"Detainer","description":"Caged souls tell no lies. Lock a suspect away each night to isolate threats and help the Town purge the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Locking up an innocent helps the Mafia.","Discussion":"Press {detain} on your suspect. They spend tonight in your cell.","Night":"If you locked someone up, they are in your cell. Question them. They cannot act or be killed.","Day":"Watch the room. You pick who to lock up in the discussion.","Voting":"Vote for whoever would not explain themselves."}},{"id":"detective","name":"Detective","description":"Shadows leave scars. Scan the footprints of the players to expose their location and guarantee a Town victory.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"If the Mafia learn what you are, you are next.","Discussion":"Say what you found. Do not say that you are the Detective.","Night":"Press {investigate} for night vision. Hold {scan} on fresh footprints to see who made them.","Day":"Your tools only work at night. Remember whose tracks you followed.","Voting":"Vote for the name your scanner gave you."}},{"id":"doctor","name":"Doctor","description":"Defy the grave. Stitch the wounded back together to keep your allies alive and outnumber the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"A hurt stranger can be bait.","Discussion":"If you saved someone, think hard before you say so.","Night":"Press {heal} on a downed player to revive them. One revive a night, but cures are unlimited.","Day":"Say nothing about who you saved yet. It marks you both.","Voting":"Vote with the people you know are real."}},{"id":"jester","name":"Jester","description":"Paint a target on your back. Trick the Town into executing you at the voting phase to claim a solo victory from beyond the grave.","category":"Neutral","seasonal":false,"guide":{"objective":"Get the Town to vote you out. That is the whole job.","warning":"Do not get killed at night. That is a loss.","Discussion":"Argue badly on purpose. Make them want you gone.","Night":"Do something odd where people can see you.","Day":"Act guilty. You want them to pick you.","Voting":"Get them to vote you out. That is a win."}},{"id":"mafia","name":"Mafia","description":"Hunt in silence. Blend with the sheep, then extinguish every last Town member until the night belongs entirely to you.","category":"Mafia","seasonal":false,"guide":{"objective":"Kill someone each night until your side has the numbers.","warning":"Kill someone every night.","Discussion":"Give a normal answer. Do not defend your partners too hard.","Night":"Press {shoot} to shoot or {stab} to stab. Press {emp} to cut the lights. If nobody kills for two nights, one of you dies instead.","Day":"Act like everyone else. Look at the body.","Voting":"Vote with the crowd, not against it."}},{"id":"vigilante","name":"Vigilante","description":"Rogue justice. Execute who you believe is Mafia to save the Town, but a mistaken shot will cost your own life.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Only shoot when you are sure.","Discussion":"Press {shoot} to fire once. Everyone sees who fired. Hitting Town or the Jester kills you.","Night":"Your gun only works in the discussion. Tonight, watch who acts suspicious.","Day":"Look for a reason before you use your shot.","Voting":"Voting is safer than shooting. Use it."}},{"id":"witch","name":"Witch","description":"Weave a hex. Silence a player's voice each night to dismantle the Town and ensure you and the Mafia win.","category":"Mafia","seasonal":false,"guide":{"objective":"Kill someone each night until your side has the numbers.","warning":"A silenced player still points fingers.","Discussion":"Blend in. Nobody knows the Witch is here.","Night":"Press {silence} to shut someone up until the next night. Press {emp} to cut the lights.","Day":"Your target cannot speak. Let them look guilty.","Voting":"Vote with the Mafia, but not too obviously."}},{"id":"judge","name":"Judge","description":"The final arbiter. Every ballot is laid bare before you. Break voting ties to force executions and cleanse the Town of the Mafia.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Save your call for a real tie.","Discussion":"Stay quiet about being the Judge until you need to be.","Night":"You have no power tonight. Keep track of who talks to who.","Day":"Watch the room. You may have to settle the vote.","Voting":"You can see every vote as it is cast. If the vote ties, press {verdict} to break it."}},{"id":"suppressor","name":"Suppressor","description":"Cut the strings. Strip a player's right to vote during trials in order to swing the ballots in favour of the Town.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Block the wrong person and you silence your own side.","Discussion":"Press {suppress} to stop one person voting today.","Night":"You have no power tonight. Work out whose vote you want gone.","Day":"Pick the person whose vote you trust least.","Voting":"One blocked vote can change the whole result."}},{"id":"bodyguard","name":"Bodyguard","description":"Bound by blood. Protect your assigned target at all costs; if they die, you perish. Keep them breathing to win with your team, albeit the Mafia or the Town.","category":"Dynamic","seasonal":false,"guide":{"objective":"You win with the player you guard. If they die, you die.","warning":"You die when they die.","Discussion":"Do not say who you are guarding.","Night":"Stay close to the player you guard.","Day":"Keep them alive and keep them calm.","Voting":"Vote to protect them."}},{"id":"phantom","name":"Phantom","description":"Arbiter of the dying. When blood is spilled, reap the soul to grow stronger or spare the body to bind it to you. Survive with two souls or a spared player still breathing.","category":"Neutral","seasonal":true,"guide":{"objective":"Reap two souls, or keep someone you spared alive. And survive.","warning":"Invisibility creeps back slowly. A reaped soul refills it at once.","Discussion":"You can be voted out. Keep suspicion off you and off anyone you spared.","Night":"When blood is spilled, hold {kill} on the body to reap it or press {save} to spare it. {invisible} vanishes, and doors won't stop you. The bar creeps back slowly; a reap refills it.","Day":"Every reap is announced. Act like you were never there.","Voting":"Vote to keep yourself and your Haunted alive."}},{"id":"snowspirit","name":"Snow Spirit","description":"An icy gaze. Numb the abilities of those around you from the shadows. Outlast the frost and survive until the very end to win.","category":"Neutral","seasonal":true,"guide":{"objective":"Freeze the ones who would act, and outlast everyone.","warning":"Freezing lasts one day only.","Discussion":"Let the frozen one struggle to explain.","Night":"Press {freeze} to freeze someone's power for the next day.","Day":"Your target cannot use their ability.","Voting":"Vote to keep yourself alive."}},{"id":"saboteur","name":"Saboteur","description":"Feed the paranoia. Seal doors, closets and lockers to cage them where they stand, and litter the floor with traps. Every door you lock drives the Veil's corruption deeper.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Every door you lock can be unlocked again.","Discussion":"Blame the locked doors on somebody else.","Night":"Press {lock} on doors to lock them. Every lock fills your bar.","Day":"Your locks stay shut. The Janitor can only undo them at night.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"janitor","name":"Janitor","description":"Clean up the carnage. Wipe away the wreckage left behind by the Saboteur and protect them; survive with the Town to win.","category":"Town","seasonal":false,"guide":{"objective":"Work out who the killers are, then vote them out in the day.","warning":"Cleaning takes time. Do not get caught doing it.","Discussion":"Say where you saw the mess. Do not say that you are the Janitor.","Night":"Press {cleanup} on locked doors, traps and gas to clear them away.","Day":"Your tools only work at night. Remember where the mess is.","Voting":"Vote for whoever was near what you cleaned."}},{"id":"harbinger","name":"Harbinger","description":"Herald of what is coming. Call a player's role aloud before the Town. Call it truly and the sky strikes them down. Call it falsely and it takes you instead.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Only call a role you are sure of.","Discussion":"Press {guess} to call a player's role. Right kills them, wrong kills you.","Night":"Your omen only works in the discussion. Tonight, work out who is what.","Day":"Listen for someone claiming a role. Get people to say what they are.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"mirage","name":"Mirage","description":"No blade, no poison. Only dread. Haunt the Town night after night and let a rising Terror pull their minds apart while your hands stay clean.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"You cannot kill. Do not get cornered.","Discussion":"Agree with whoever you haunted. It makes them worse.","Night":"Press {haunt} to haunt someone. You never need a weapon.","Day":"Your target sees things. Let them sound mad.","Voting":"Keep the bar climbing. The vote matters less to you."}},{"id":"poisoner","name":"Poisoner","description":"Patience kills slower. Draw a toxin from the Veil's power, detonate it into a lingering gas, and let anyone who stays inside rot. Stepping out slows the rot. It never undoes it.","category":"Veil","seasonal":false,"guide":{"objective":"Fill the corruption bar. Kills and staying alive do not win it.","warning":"Your own gas will kill you too.","Discussion":"Say you were nowhere near the gas.","Night":"Press {use} to drop the potion, then {use} again to set it off.","Day":"Gas keeps working after people walk out of it.","Voting":"Keep the bar climbing. The vote matters less to you."}}],"Perks":[{"name":"Cheap Trick","description":"Stage an attack on yourself to sell your innocence.\n\n    - Once per game, shared between the stab and shot choices.\n    - Uses the Mafia's attack for the night and puts you into the normal wounded state.\n    - A Doctor must save you before you bleed out.\n    - PC: tap the perk key or card to get stabbed; hold for 0.6 seconds to automatically get shot.\n    - Console: tap D-pad Down to get stabbed; hold for 0.6 seconds to automatically get shot.\n    - Mobile: use the separate stab and shot buttons on the left.\n    - Works for Mafia and Witch. Unavailable while detained.","image":"rbxassetid://128726172764892","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"Stage an attack on yourself to sell your innocence."},{"name":"The Boogeyman","description":"You slip from one hiding place into another.\n\n    - While hidden in a locker, look at another one and activate to blink into it.\n    - Once per night.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://122565116012829","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"You slip from one hiding place into another."},{"name":"Hardened Vitality","description":"Your body resists collapse against all odds.\n\n    - You survive longer while wounded before dying.\n    - Gives the Doctor more time to save you.","image":"rbxassetid://104313089589843","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your body resists collapse against all odds.","cardText":"A stubborn heart takes its time."},{"name":"Stronger Flashlight","description":"Your light cuts deeper into the dark.\n\n    - Flashlight beam strength increased by 66%.","image":"rbxassetid://100631285673187","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your light cuts deeper into the dark."},{"name":"Paranoia","description":"Your senses sharpen around the fallen.\n\n    - Heartbeats pound when a corpse or wounded player is near.\n    - Helps you locate dead and dying bodies.","image":"rbxassetid://132925575925070","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Your senses sharpen around the fallen."},{"name":"Adapted Eyesight","description":"Your eyes strain to pierce the dark.\n\n    - Activate at night for a short burst of night vision that even an EMP cannot blind.\n    - Your sight turns blurred and noisy while it lasts.\n    - The Mafia see your eyes glow bright green. Once per night.","image":"rbxassetid://112951184726183","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"Your eyes strain to pierce the dark."},{"name":"SOS","description":"Your desperate call alerts your saviors.\n\n    - When attacked, a signal appears over your wounded body.\n    - Visible to the Doctor, giving them a chance to save you.","image":"rbxassetid://132025110975121","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Your desperate call alerts your saviors."},{"name":"Paramedic","description":"Your care keeps allies clinging to life.\n\n    - Aim at a wounded player and activate to stabilize them.\n    - Extends their wounded state by 4 seconds.\n    - Only one Paramedic can stabilize each wounded player.","image":"rbxassetid://93010464314432","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"Your care keeps allies clinging to life."},{"name":"Reverberate","description":"The walls whisper back everything that moves.\n\n    - After hiding in a locker for 10 seconds, nearby players are slowly revealed through walls.\n    - Reaches 40 studs and lingers on the dead.","image":"rbxassetid://82067217636166","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"The walls whisper back everything that moves."},{"name":"Solitary Thoughts","description":"In perfect isolation, your mind reaches out.\n\n    - After 15 seconds completely alone, you enter Solitude.\n    - In Solitude, every player is slowly revealed through walls.\n    - Ends when anyone comes close or into view.","image":"rbxassetid://94507805686210","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"In perfect isolation, your mind reaches out."},{"name":"Beneath the Radar","description":"You slip beneath every watchful eye.\n\n    - Attempts to reveal your location to the Mafia are blocked.\n    - You are notified each time an attempt is blocked.","image":"rbxassetid://113090549517367","category":"Town","rarity":"Basic","vaulted":false,"shortDescription":"You slip beneath every watchful eye."},{"name":"Silencer","description":"Your firearm strikes with deadly silence.\n\n    - Gunshots are suppressed, quiet and show no screen flash to others.\n    - Your target stays downed for longer. Does not stack with the victim's Hardened Vitality.\n\n    For witch:\n    - Players you silence can still type, but their messages are silently dropped and never reach anyone.","image":"rbxassetid://93580669119751","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your firearm strikes with deadly silence."},{"name":"Deception","description":"Your enemies hear danger where there is none.\n\n    - Activate to play a fake gunshot away from all Mafia, drawing attention elsewhere.\n    - Twice per night per Mafia member.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://78619492284167","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your enemies hear danger where there is none."},{"name":"Bloodlust","description":"Your hunger for blood fuels deadly precision.\n\n    - Knife attacks kill instantly, skipping the wounded phase.\n    - Your stabs are louder and unmistakable.\n    - Shared cooldown: once anyone's Bloodlust stab kills instantly, stabs wound normally for the next two nights.\n\n    For witch:\n    - You may silence two different players each night instead of one.","image":"rbxassetid://81464163936517","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"Your hunger for blood fuels deadly precision."},{"name":"Advanced EMP Device","description":"Overclock the syndicate's EMP.\n\n    - Every Mafia member carries an EMP that cuts every flashlight on the map, twice per night, shared across the team.\n    - With this perk equipped, the blackouts you set off last 5 seconds instead of 3.5.\n\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://131701719312543","category":"Mafia","rarity":"Enhanced","vaulted":false,"classic":"Plunge the night into darkness.\n\n    - Activate to disable every flashlight on the map for 5 seconds.\n    - Twice per night, shared across the Mafia.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","shortDescription":"Overclock the syndicate's EMP."},{"name":"Dead Hard","description":"Activatable Perk. You can take a beating.\n\n    - Once per night, tap into your adrenaline bank to avoid damage.\n    - Activate to gain Endurance for the next 0.5 seconds: one hit that would drop you is shrugged off entirely.\n    - Tanking a hit sets off the endurance glow and a burst of speed, as tradition demands.\n    - Yes, this is from the wrong game. No, we are not adding hooks.\n\n    \"I swear he could dodge bullets.\" - Unknown, Notebook","image":"rbxassetid://87017471181854","category":"Town","rarity":"Elite","vaulted":true,"shortDescription":"Activatable Perk. You can take a beating."},{"name":"Hard Edit","description":"Passive. Your shot deserves an audience.\n\n    - Massively boosts your chances of rolling Vigilante.\n    - As the Vigilante, your shot becomes a 15 second edit on everyone's screen. Phonk, speed ramps, whip pans, the works.\n    - The bullet lands on the beat drop. Obviously.\n    - Not the Vigilante? It does nothing. Skill issue.\n\n    \"bro really thought nobody was watching\" - the comments","image":"rbxassetid://103885420338045","category":"Town","rarity":"Elite","vaulted":true,"shortDescription":"Passive. Your shot deserves an audience."},{"name":"Death Marked","description":"Once chosen, your prey has nowhere to hide.\n\n    - Aim at a player and activate to mark them. Once per night.\n    - Marked players stay highlighted to evil players through walls.\n    - Marked players can be shot inside lockers.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://85377680110385","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"Once chosen, your prey has nowhere to hide."},{"name":"Quick Draw","description":"Your shots come faster than they expect.\n\n    - Your gun fires almost the instant you draw it.\n    - 1 in 6 chance to misfire. A misfire costs nothing: line up the shot again.\n\n    For witch:\n    - Your silence has unlimited range, but a 1 in 6 chance to fail.","image":"rbxassetid://81279842689306","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your shots come faster than they expect."},{"name":"Without a Trace","description":"Your actions leave no evidence behind.\n\n    - Victims' corpses turn pitch black, unidentifiable and impossible to report.\n    - They leave no corpse outline, even to the Detective.\n    - While active, you leave no footprints or handprints.\n\n    For witch:\n    - Activate to wipe ALL footprints and handprints (from every role) within 50 studs. Once per night.","image":"rbxassetid://136453229089706","category":"Mafia","rarity":"Basic","vaulted":false,"shortDescription":"Your actions leave no evidence behind."},{"name":"Identity Fraud","description":"You wear your victims like a mask.\n\n    - Once per match, activate near the corpse of someone you killed.\n    - You take their appearance and name; the body wears your old face.\n\n    For witch:\n    - Activate during the day to permanently become a regular Mafia (you gain the kill kit and lose your silence). Once per match.","image":"rbxassetid://126410490636086","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"You wear your victims like a mask."},{"name":"[REDACTED]","description":"Your identity is struck from the record.\n\n    - Activate at night to hide yourself behind a glitched black box until morning.\n    - Once per night, for every Mafia member who has it.\n\n    For witch:\n    - Players you silence are censored: their head is hidden so they cannot even nod during the discussion. Expires at night.","image":"rbxassetid://113329104670705","category":"Mafia","rarity":"Elite","vaulted":false,"shortDescription":"Your identity is struck from the record."},{"name":"Survivor's Surge","description":"Adrenaline floods your veins.\n\n    - When wounded, you stay upright in a faster hurting walk instead of crawling.\n    - A pulsing red aura marks your struggle to everyone around you.\n    - But your body gives out a few seconds sooner.","image":"rbxassetid://135717947285626","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"Adrenaline floods your veins."},{"name":"All Seeing Eye","description":"The dark hides nothing from your gaze.\n\n    - Once per night, send out a pulse that reveals every player within 200 studs for 12 seconds.\n    - Revealed players can be shot inside lockers.\n\n    For witch:\n    - Works exactly as it does for the Mafia.","image":"rbxassetid://94124941688185","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"The dark hides nothing from your gaze."},{"name":"Parting Dread","description":"Your last breath leaves fear behind.\n\n    - When you die, living players within 24 studs rise to at least 65% Terror.\n    - At the table, only your five nearest living neighbors are affected, at 55% Terror.\n    - Your kin in the Veil are spared.\n    - Higher Terror is preserved. A Doctor can calm the fear.\n    - The Terror feeds the Veil's Corruption as usual.","image":"rbxassetid://84221439378931","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"Your last breath leaves fear behind."},{"name":"Communion","description":"You are given, so that you may give.\n\n    - Aim at a living member of the Veil and activate to channel your power into them.\n    - Two of your charges become one of theirs. The Veil taxes every gift.\n    - Give as often as you can afford. You cannot channel into yourself.","image":"rbxassetid://89537488942891","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"You are given, so that you may give."},{"name":"I, Puppeteer","description":"Their strings were always yours to pull.\n\n    - Activate, then press a player to seize their body for 10 seconds.\n    - You walk as them and wield their light; they can only watch.\n    - Their perks and abilities stay beyond your reach.\n    - Kin revealed when the Veil parts cannot be seized.\n    - They can fight the strings: every mark they time cleanly cuts up to a second off your hold.\n    - Once per night.","image":"rbxassetid://89115093554827","category":"Veil","rarity":"Elite","vaulted":false,"shortDescription":"Their strings were always yours to pull."},{"name":"Pallbearer","description":"No mantle of the Congregation is buried with its bearer.\n\n    - When a Veil member dies or leaves, their role lies unclaimed.\n    - Activate at night to open the list of unclaimed mantles and take one as your own.\n    - Your old role is abandoned forever; there is no switching back.\n    - A mantle whose bearer still lives cannot be claimed.","image":"rbxassetid://120568478447659","category":"Veil","rarity":"Enhanced","vaulted":false,"shortDescription":"No mantle of the Congregation is buried with its bearer.","cardText":"The mask outlives the mourner."},{"name":"Minigun","description":"A perfectly balanced addition to the Congregation's toolkit.\n\n    - Activate to exchange your flashlight for a minigun. Activate again to put it away.\n    - Hold LMB to spin up and fire. Anyone hit dies instantly, with no wounded phase.\n    - Clearly audible across the entire map, which is a fair and proportionate drawback.\n    - The community said the Veil \"might as well have a minigun\". We listened. You're welcome.","image":"rbxassetid://139262800101880","category":"Veil","rarity":"Elite","vaulted":true,"shortDescription":"A perfectly balanced addition to the Congregation's toolkit."},{"name":"Perception","description":"At night, nearby sounds leave a trace.\n\n    - Rings mark where gunshots, stabs and other sounds came from.\n    - Sounds behind you appear at the edge of the screen.\n    - Only sounds within 60 studs leave a mark.\n    - Steady background noise leaves no trace.","image":"rbxassetid://102931477079177","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"At night, nearby sounds leave a trace."},{"name":"Sixth Sense","description":"A psychic echo answers every kill.\n\n    - When you kill a player, their true role is whispered only to the Mafia.\n    - The reveal appears in the syndicate (Mafia) chat, seen by no one else.\n\n    For witch:\n    - Activate on a teammate to grant THEM Sixth Sense for the night (their kills reveal roles to the Mafia).","image":"rbxassetid://115878581414712","category":"Mafia","rarity":"Enhanced","vaulted":false,"shortDescription":"A psychic echo answers every kill."},{"name":"Face Value","description":"Even in death, no secrets remain.\n\n    - On death, a blue flame over your corpse reveals your name and role to all.","image":"rbxassetid://124758019727020","category":"Town","rarity":"Elite","vaulted":false,"shortDescription":"Even in death, no secrets remain."},{"name":"Strange Encounters","description":"A presence lingers just beyond the dark.\n\n    - At night, players you can directly see within 75 studs are scanned and outlined in gold.\n    - At the table, you know who you previously saw.","image":"rbxassetid://129592983718085","category":"Town","rarity":"Enhanced","vaulted":false,"shortDescription":"A presence lingers just beyond the dark."},{"name":"Sinking Ship","description":"If you go down, you do not go down alone.\n\n    - A Doctor who pulls you off the ground dies where they kneel.\n    - You die with them, instantly, before the revive ever lands.\n    - Poison and terror can still be treated safely.","image":"rbxassetid://109478461857693","category":"Veil","rarity":"Enhanced","vaulted":false,"shortDescription":"If you go down, you do not go down alone."},{"name":"Last Rites","description":"Every death in the Congregation is owed back to you.\n\n    - Each Veil member who dies, by any means, grants you a surge of bonus power charges.\n    - On top of the charge every death already feeds the Veil.","image":"rbxassetid://140095347484306","category":"Veil","rarity":"Basic","vaulted":false,"shortDescription":"Every death in the Congregation is owed back to you."},{"name":"No Rest For The Damned","description":"Death cannot dismiss you from the Congregation.\n\n    - When you die, your voice still carries to the Veil, marked [DEAD].\n    - You keep reading the main channel, but you can never speak in it.\n    - You may only spectate your surviving kin.","image":"rbxassetid://129980540151183","category":"Veil","rarity":"Elite","vaulted":false,"shortDescription":"Death cannot dismiss you from the Congregation."}]}]===])
 -- Public perk definitions only; no player inventory reads.
 local function perkIntro(description)
  if type(description)~='string' then return nil end
  local line=description:match('^%s*([^\r\n]+)')
  return line and line:gsub('%s+$','') or nil
 end
 local nativeConfig,nativeUI
 pcall(function() nativeConfig=require(RS.shared.configurations.perksConfig) end)
 pcall(function() nativeUI=require(RS.client.reactScreens.NoirApp.PerksUI) end)
 local excludedPerkIds={noscoper=true,sovietEmp=true,eagle500kg=true}
 local excludedPerkNames={['xXx_N0SC0P3R_xXx']=true,['Soviet EMP']=true,['Eagle 500KG']=true}
 local byName={}
 for _,entry in ipairs(encyclopedia.Perks) do byName[entry.name]=entry end
 if type(nativeConfig)=='table' and type(nativeConfig.perks)=='table' then
  for id,definition in pairs(nativeConfig.perks) do
   if not excludedPerkIds[id] and type(definition)=='table' and type(definition.perkName)=='string' and not excludedPerkNames[definition.perkName] and type(definition.description)=='string' then
    local entry=byName[definition.perkName]
    if not entry then
     entry={name=definition.perkName};table.insert(encyclopedia.Perks,entry);byName[entry.name]=entry
    end
    entry.id=id
    entry.description=definition.description:gsub('%s+$','')
    entry.shortDescription=perkIntro(entry.description)
    entry.image=definition.image or entry.image
    entry.rarity=definition.rarity or entry.rarity
    entry.category=definition.category or (definition.positive and 'Town' or 'Mafia')
    entry.vaulted=definition.vaulted==true
    if type(definition.classic)=='table' and type(definition.classic.description)=='string' then
     entry.classic=definition.classic.description:gsub('%s+$','')
    end
   end
  end
 end
 for _,entry in ipairs(encyclopedia.Perks) do
  entry.shortDescription=entry.shortDescription or perkIntro(entry.description) or ''
  if entry.id and type(nativeUI)=='table' then
   pcall(function()
    local image=nativeUI.getCardImage(entry.id)
    if type(image)=='string' and image~='' then
     local offset,rect=Vector2.zero,Vector2.zero
     if type(nativeUI.CardImages)=='table' and nativeUI.CardImages[entry.id]~=nil then
      offset=nativeUI.cardArtOffset(entry.id)
      rect=nativeUI.CardArtRectSize
     end
     entry.cardImage=image;entry.cardOffset=offset;entry.cardRect=rect
    end
   end)
  end
 end
 local ts=game:GetService('TextService')
 local factionTint={Town=rgb('44DD77'),Mafia=rgb('FF5555'),Veil=rgb('FFDD00'),Neutral=rgb('BB77FF'),Dynamic=rgb('AAAAAA')}
 -- Concise summaries derived from each role's original guide and description.
 local summaries={
  civilian="Observe suspicious behavior, share evidence and vote out the Mafia. You have no special night ability.",
  detainer="Choose a suspect during discussion to lock up for the night. They cannot act or be killed while detained.",
  detective="Use night vision and scan fresh footprints at night to identify who left them. Share your findings with Town.",
  doctor="Revive one downed player per night and cure harmful conditions. Keep Town members alive.",
  jester="Convince the Town to execute you by voting. Being killed at night does not win the game.",
  mafia="Shoot or stab players at night and use EMP to cut the lights. Eliminate Town until your team has the numbers.",
  vigilante="Shoot one suspect during discussion. Killing a Town member or Jester costs you your own life.",
  witch="Silence a player at night until the next night. Use EMP and help the Mafia win.",
  judge="See the live vote totals during voting and break a tie with your verdict.",
  suppressor="During discussion, block a chosen player's vote for that day.",
  bodyguard="Protect your assigned player. You win with their team and die if they die.",
  phantom="Reap two souls or keep a spared player alive, then survive. Use invisibility to move undetected.",
  snowspirit="Freeze a player's ability for the next day and survive until the end.",
  saboteur="Lock doors, closets and lockers and place traps at night to build the Veil's corruption.",
  janitor="Clear locked doors, traps and gas at night. Undo the Saboteur's work and help Town win.",
  harbinger="During discussion, guess another player's role. A correct guess kills them; an incorrect one kills you.",
  mirage="Haunt players at night to raise Terror and fill the Veil's corruption bar. You cannot kill directly.",
  poisoner="Place a potion and detonate it into lingering poisonous gas. Build the Veil's corruption; your gas can hurt you too."
 }
 local function guideText(entry)
  local summary=summaries[entry.id]
  if not summary then return '' end
  local sections={'IN-GAME SUMMARY\n'..summary}
  local g=entry.guide
  local function readable(value)
   return (value:gsub('{([%w_]+)}',function(action) return action:sub(1,1):upper()..action:sub(2) end))
  end
  if type(g)=='table' then
   if type(g.Day)=='string' and g.Day~='' then
    local day={'DAY SUMMARY',readable(g.Day)}
    if type(g.Discussion)=='string' and g.Discussion~='' then day[#day+1]='Discussion: '..readable(g.Discussion) end
    if type(g.Voting)=='string' and g.Voting~='' then day[#day+1]='Voting: '..readable(g.Voting) end
    sections[#sections+1]=table.concat(day,'\n')
   end
   if type(g.Night)=='string' and g.Night~='' then sections[#sections+1]='NIGHT SUMMARY\n'..readable(g.Night) end
  end
  return table.concat(sections,'\n\n')
 end
 local function entryText(entry,classic)
  local desc=classic and entry.classic or entry.description
  if entry.shortDescription and not classic then
   local intro=desc:match('^[^\n]+')
   local body=entry.shortDescription==intro and desc:sub(#intro+1):gsub('^%s+','') or desc
   local caption=entry.cardText and ('PRINTED CARD CAPTION\n'..entry.cardText..'\n\n') or ''
   return caption..'CONFIGURATION CAPTION\n'..entry.shortDescription..'\n\nPERK DETAILS\n'..body
  end
  local guide=guideText(entry)
  return guide~='' and (guide..'\n\nROLE DESCRIPTION\n'..desc) or desc
 end
 local function plain(entry,classic)
  return entry.name..(classic and ' (Classic): ' or ': ')..entryText(entry,classic)
 end
 local function copyText(value)
  local fn=type(setclipboard)=='function' and setclipboard or (type(toclipboard)=='function' and toclipboard)
  if not fn then return false end
  return pcall(fn,value)
 end
 local function make(tab)
  local entries=encyclopedia[tab]
  table.sort(entries,function(a,b) return a.name:lower()<b.name:lower() end)
  local c=card(tab,tab..' encyclopedia',tab=='Roles' and 'Role summary, day and night guidance, and original description.' or 'Search perk captions, details, factions and rarity.',440)
  local search=new('TextBox',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,0,31),Text='',PlaceholderText='Search '..tab:lower()..'...',ClearTextOnFocus=false,TextSize=14,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},c);round(search,7);paint(search,'BackgroundColor3','raised');paint(search,'TextColor3','ink');paint(search,'PlaceholderColor3','muted')
  new('UIPadding',{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},search)
  local filters=tab=='Roles' and {'All','Town','Mafia','Veil','Neutral','Dynamic'} or {'All','Town','Mafia','Veil','Vaulted'}
  local chosenFilter='All';local filterButtons={}
  local left=frame(c,UDim2.fromOffset(12,134),UDim2.new(.41,-15,0,265),'nav',8)
  local list=new('ScrollingFrame',{Position=UDim2.fromOffset(5,5),Size=UDim2.new(1,-10,1,-10),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,0),Active=true},left);paint(list,'ScrollBarImageColor3','accent')
  local right=frame(c,UDim2.new(.41,4,0,134),UDim2.new(.59,-16,0,265),'nav',8)
  local heading=label(right,'Select an entry',UDim2.fromOffset(11,6),UDim2.new(1,-55,0,22),'ink',15,true)
  local meta=label(right,'',UDim2.fromOffset(11,30),UDim2.new(1,-20,0,18),'muted',11)
  local detailScroll=new('ScrollingFrame',{Position=UDim2.fromOffset(9,53),Size=UDim2.new(1,-18,1,-64),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.fromOffset(0,0),ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,Active=true},right);paint(detailScroll,'ScrollBarImageColor3','accent')
  local detail=new('TextBox',{Position=UDim2.fromOffset(3,0),Size=UDim2.new(1,-10,0,30),Text='',TextEditable=false,ClearTextOnFocus=false,MultiLine=true,TextWrapped=true,TextSize=13,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,BackgroundTransparency=1,BorderSizePixel=0},detailScroll);paint(detail,'TextColor3','ink')
  local status=label(c,'Select a result to read its description. ⧉ copies it.',UDim2.fromOffset(12,408),UDim2.new(1,-24,0,21),'muted',11)
  local current=nil;local usingClassic=false;local manualCopy=false;local rows={}
  local cardArt=tab=='Perks' and new('ImageLabel',{Position=UDim2.fromOffset(3,4),Size=UDim2.new(1,-12,0,300),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,Visible=false},detailScroll) or nil
  local classicButton
  local function layoutDetail()
   local width=math.max(100,detail.AbsoluteSize.X/math.max(.1,scale.Scale))
   local height=math.max(35,math.ceil(ts:GetTextSize(detail.Text,13,Enum.Font.Gotham,Vector2.new(width,100000)).Y)+18)
   local artHeight=cardArt and cardArt.Visible and 308 or 0
   detail.Position=UDim2.fromOffset(3,artHeight);detail.Size=UDim2.new(1,-10,0,height);detailScroll.CanvasSize=UDim2.fromOffset(0,height+artHeight+4)
  end
  local function show(entry,classic)
   current=entry;usingClassic=classic==true and entry.classic~=nil;manualCopy=false
   heading.Text=entry.name
   meta.Text=entry.category..(entry.rarity and ('  /  '..entry.rarity) or '')..(entry.vaulted and '  /  VAULTED' or '')..(entry.seasonal and '  /  SEASONAL (disabled in snapshot)' or '')
   if cardArt then
    cardArt.Image=entry.cardImage or entry.image or ''
    cardArt.ImageRectOffset=entry.cardOffset or Vector2.zero
    cardArt.ImageRectSize=entry.cardRect or Vector2.zero
    cardArt.Visible=(entry.cardImage~=nil or entry.image~=nil) and not usingClassic
   end
   detail.TextEditable=false;detail.Text=entryText(entry,usingClassic)
   classicButton.Visible=entry.classic~=nil;classicButton.Text=usingClassic and 'Standard' or 'Classic'
   detailScroll.CanvasPosition=Vector2.zero;layoutDetail()
  end
  local function copy(entry,classic)
   show(entry,classic)
   local value=plain(entry,classic)
   if copyText(value) then
    status.Text='Copied '..entry.name..(classic and ' (Classic)' or '')..' — paste in chat with Ctrl+V.'
   else
    manualCopy=true;detail.TextEditable=true;detail.Text=value;layoutDetail()
    status.Text='Clipboard unavailable. Select the text and press Ctrl+C.'
    detail:CaptureFocus()
    pcall(function() detail.CursorPosition=#value+1;detail.SelectionStart=1 end)
   end
  end
  button(right,'⧉',UDim2.new(1,-43,0,5),UDim2.fromOffset(34,28),function() if current then copy(current,usingClassic) end end).TextSize=19
  classicButton=button(c,'Classic',UDim2.new(1,-106,0,105),UDim2.fromOffset(94,22),function() if current and current.classic then show(current,not usingClassic) end end);classicButton.Visible=false
  bind(detailScroll:GetPropertyChangedSignal('AbsoluteSize'),layoutDetail)
  bind(scale:GetPropertyChangedSignal('Scale'),layoutDetail)
  bind(detail.FocusLost,function() if manualCopy and current then show(current,usingClassic) end end)
  local rowHeight=tab=='Perks' and 88 or 39;local rowStep=rowHeight+4
  for index,e in ipairs(entries) do
   local entry=e
   local row=frame(list,UDim2.fromOffset(0,0),UDim2.new(1,-5,0,rowHeight),'surface',6)
   if entry.image then
    new('ImageLabel',{Position=UDim2.fromOffset(5,5),Size=UDim2.fromOffset(28,28),BackgroundTransparency=1,Image=entry.image,ScaleType=Enum.ScaleType.Fit},row)
   else
    local chip=new('TextLabel',{Position=UDim2.fromOffset(5,5),Size=UDim2.fromOffset(28,28),BackgroundColor3=factionTint[entry.category] or rgb('AAAAAA'),Text=entry.name:sub(1,1),TextColor3=rgb('101010'),Font=Enum.Font.GothamBold,TextSize=14,BorderSizePixel=0},row);round(chip,6)
   end
   local titleButton=new('TextButton',{Position=UDim2.fromOffset(38,2),Size=UDim2.new(1,-76,0,20),Text=entry.name,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,AutoButtonColor=false,BorderSizePixel=0},row);paint(titleButton,'TextColor3','ink')
   bind(titleButton.Activated,function() show(entry,false) end)
   local group=label(row,entry.category..(entry.rarity and (' / '..entry.rarity) or ''),UDim2.fromOffset(38,20),UDim2.new(1,-76,0,15),'muted',10)
   if tab=='Perks' then
    local short=label(row,entry.cardText or entry.shortDescription,UDim2.fromOffset(8,37),UDim2.new(1,-16,0,rowHeight-41),'muted',11)
    short.TextWrapped=true;short.TextYAlignment=Enum.TextYAlignment.Top;short.TextTruncate=Enum.TextTruncate.AtEnd
   end
   local cp=button(row,'⧉',UDim2.new(1,-34,0,6),UDim2.fromOffset(28,27),function() copy(entry,false) end);cp.TextSize=17
   rows[#rows+1]={entry=entry,frame=row,words=(entry.name..' '..entry.category..' '..(entry.rarity or '')..' '..entry.description..' '..(entry.shortDescription or '')..' '..(entry.cardText or '')..' '..guideText(entry)..' '..(entry.classic or '')..(entry.vaulted and ' vaulted' or '')..(entry.seasonal and ' seasonal' or '')):lower()}
  end
  local countLabel=label(c,'',UDim2.fromOffset(12,105),UDim2.new(1,-128,0,22),'muted',11)
  local function filter()
   local query=search.Text:lower();local count=0;local first=nil;local retained=false
   for _,row in ipairs(rows) do
    local entry=row.entry;local match=chosenFilter=='All' or chosenFilter==entry.category or (chosenFilter=='Vaulted' and entry.vaulted)
    if match then for word in query:gmatch('%S+') do if not row.words:find(word,1,true) then match=false;break end end end
    row.frame.Visible=match
    if match then
     row.frame.Position=UDim2.fromOffset(0,count*rowStep);count+=1;first=first or entry
     if entry==current then retained=true end
    end
   end
   countLabel.Text=string.format('%d / %d entries',count,#entries)
   list.CanvasSize=UDim2.fromOffset(0,count*rowStep);list.CanvasPosition=Vector2.zero
   if not retained then
    if first then show(first,false) else current=nil;heading.Text='No results';meta.Text='';detail.Text='Try a different search or filter.';classicButton.Visible=false;if cardArt then cardArt.Visible=false;cardArt.Image='' end;layoutDetail() end
   end
  end
  countLabel.Position=UDim2.fromOffset(12,404)
  status.Position=UDim2.fromOffset(12,430);c.Size=UDim2.new(1,-8,0,456)
  classicButton.Position=UDim2.new(1,-106,0,404)
  local function showFilter()
   for name,b in pairs(filterButtons) do b.Text=(name==chosenFilter and '• ' or '')..name end
  end
  for i,name in ipairs(filters) do
   local filterName=name
   local b=button(c,name,UDim2.new((i-1)/#filters,12-(i-1)*24/#filters,0,97),UDim2.new(1/#filters,-28/#filters,0,25),function()
    chosenFilter=filterName;showFilter();filter();status.Text='Filter: '..filterName..' — select an entry to copy.'
   end)
   filterButtons[filterName]=b
  end
  showFilter()
  bind(search:GetPropertyChangedSignal('Text'),filter)
  filter()
 end
 make('Roles');make('Perks')
end

-- Search is a lightweight index of static feature cards, not a per-frame scan.
do
 searchUI.box=new('TextBox',{Position=UDim2.new(1,-306,0,15),Size=UDim2.fromOffset(216,30),Text='',PlaceholderText='Search all features...',ClearTextOnFocus=false,TextSize=12,Font=Enum.Font.Gotham,BorderSizePixel=0},top)
 round(searchUI.box,7);paint(searchUI.box,'BackgroundColor3','raised');paint(searchUI.box,'TextColor3','ink');paint(searchUI.box,'PlaceholderColor3','muted')
 title.Size=UDim2.new(1,-322,0,32)
 local results=frame(scroll,UDim2.fromOffset(0,0),UDim2.new(1,-8,0,60),'surface',12);outline(results);results.LayoutOrder=0;results.Visible=false;searchUI.frame=results
 local info=label(results,'Search results',UDim2.fromOffset(12,9),UDim2.new(1,-24,0,22),'muted',12,true)
 local index={};local previous='ESP'
 for _,entry in ipairs(cards) do
  local tab,c,name,desc=entry[1],entry[2],entry[3],entry[4]
  local keywords={tab,name,desc}
  for _,obj in ipairs(c:GetChildren()) do if obj:IsA('TextButton') or obj:IsA('TextLabel') or obj:IsA('TextBox') then table.insert(keywords,obj:IsA('TextBox') and obj.PlaceholderText or obj.Text) end end
  local record={entry=entry,keywords=table.concat(keywords,' '):lower()}
  record.button=button(results,tab..'  /  '..(name~='' and name or 'Settings'),UDim2.fromOffset(12,40),UDim2.new(1,-24,0,30),function()
   selectTab(tab);local offset=0
   for _,row in ipairs(cards) do if row==entry then break elseif row[1]==tab then offset+=row[2].Size.Y.Offset+9 end end
   scroll.CanvasPosition=Vector2.new(0,math.max(0,offset))
  end)
  record.button.Visible=false;table.insert(index,record)
 end
 bind(searchUI.box:GetPropertyChangedSignal('Text'),function()
  local q=searchUI.box.Text:lower():match('^%s*(.-)%s*$')
  if q=='' then if selected=='Search' then selectTab(previous) end;return end
  if selected~='Search' then previous=selected end
  local count=0
  for _,record in ipairs(index) do
   local match=true;for word in q:gmatch('%S+') do if not record.keywords:find(word,1,true) then match=false;break end end
   record.button.Visible=match;if match then count+=1;record.button.Position=UDim2.fromOffset(12,36+(count-1)*36) end
  end
  info.Text=count==0 and 'No matching features' or (tostring(count)..' matching features')
  results.Size=UDim2.new(1,-8,0,math.max(60,42+count*36))
  selectTab('Search');sub.Text='Select a result to open its setting.'
 end)
end

local drag
bind(top.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag={i.Position,root.Position} end end)
bind(UIS.InputChanged,function(i) if drag and i.UserInputType==Enum.UserInputType.MouseMovement then local d=i.Position-drag[1];local o=drag[2];root.Position=UDim2.new(o.X.Scale,o.X.Offset+d.X,o.Y.Scale,o.Y.Offset+d.Y) end end)
bind(UIS.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 and drag then drag=nil;fit() end end)
-- Share one cursor owner between the menu and armed click teleport.
-- Restore the original state only when both are inactive.
do
 local run=game:GetService('RunService')
 local guiService=game:GetService('GuiService')
 local stepName='KittyMafiaMenuCursor'
 local meetingStep='KittyMafiaMeetingCursor';local phaseConnection=nil
 local saved=nil;local currentPhase=nil
 local pHidden=false;local pWasFree=false;local pDeadline=0
 local pStep='KittyMafiaHiddenPointer'
 local pointerState=nil
 local function restorePointer(restoreVisible)
  local old=pointerState;pointerState=nil
  if not old then return end
  if restoreVisible then
   if UIS.MouseIconEnabled==false then UIS.MouseIconEnabled=old.icon end
   if old.pointer and old.pointer.Parent and old.pointer.Visible==false then old.pointer.Visible=old.visible end
  end
 end
 local function stopHiddenPointer(restoreVisible)
  pHidden=false;pWasFree=false;run:UnbindFromRenderStep(pStep);restorePointer(restoreVisible)
 end
 local function hideReleasedPointer()
  if not alive or not pHidden then return end
  if gui.Enabled or guiService.MenuIsOpen or UIS:GetFocusedTextBox() then
   restorePointer(true);return
  end
  if UIS.MouseBehavior~=Enum.MouseBehavior.Default then
   if pWasFree or os.clock()>pDeadline then stopHiddenPointer(false) end
   return
  end
  pWasFree=true
  local native=pg:FindFirstChild('CustomCursorGui')
  local pointer=native and native:IsA('ScreenGui') and native:FindFirstChild('Cursor')
  if pointer and not pointer:IsA('GuiObject') then pointer=nil end
  if not pointerState then pointerState={icon=UIS.MouseIconEnabled,pointer=pointer,visible=pointer and pointer.Visible or false}
  elseif pointerState.pointer~=pointer then
   restorePointer(true);pointerState={icon=UIS.MouseIconEnabled,pointer=pointer,visible=pointer and pointer.Visible or false}
  end
  if UIS.MouseIconEnabled then pointerState.icon=true;UIS.MouseIconEnabled=false end
  if pointer and pointer.Visible then pointerState.visible=true;pointer.Visible=false end
 end
 local stale=pg:FindFirstChild('KittyMafiaCursorLayer');if stale then stale:Destroy() end
 local cursorLayer=new('ScreenGui',{Name='KittyMafiaCursorLayer',Enabled=false,ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=101,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)
 -- A visible modal button also prevents the default Roblox camera from
 -- recapturing the mouse. Keep its hit region outside the playable area.
 new('TextButton',{Name='CursorModal',Size=UDim2.fromOffset(1,1),Position=UDim2.fromOffset(-4,-4),BackgroundTransparency=1,Text='',AutoButtonColor=false,Active=false,Selectable=false,Modal=true},cursorLayer)
 local fallback=new('TextLabel',{Name='MenuCursorFallback',Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Text='↖',TextSize=24,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Active=false,Selectable=false,Visible=false,ZIndex=100},cursorLayer)
 local function prepareCursor()
  if not saved then saved={behavior=UIS.MouseBehavior,icon=UIS.MouseIconEnabled,phase=currentPhase} end
 end
 local function applyCursor()
  if not alive or not (gui.Enabled or cursorOwner.teleport) or not saved then return end
  if guiService.MenuIsOpen then fallback.Visible=false;cursorLayer.Enabled=false;return end
  if not cursorLayer.Enabled then cursorLayer.Enabled=true end
  if UIS.MouseBehavior~=Enum.MouseBehavior.Default then
   -- Do not overwrite the initial snapshot with a later camera lock request.
   UIS.MouseBehavior=Enum.MouseBehavior.Default
  end
  -- Only draw a fallback for actual Kitty menu interaction, not P release or teleport.
  local native=pg:FindFirstChild('CustomCursorGui')
  local nativePointer=native and native:IsA('ScreenGui') and native.Enabled and native:FindFirstChild('Cursor')
  fallback.Visible=gui.Enabled and not UIS.MouseIconEnabled and not (nativePointer and nativePointer:IsA('GuiObject') and nativePointer.Visible)
  if fallback.Visible then
   local pos=UIS:GetMouseLocation()
   fallback.Position=UDim2.fromOffset(pos.X,pos.Y)
  end
 end
 local bound=false
 local function releaseCursor()
  if bound then run:UnbindFromRenderStep(stepName);bound=false end
  local previous=saved;saved=nil;drag=nil;fallback.Visible=false;cursorLayer.Enabled=false
  -- Respect a native camera/menu that has already chosen a new mouse state.
  if previous and not lifecycle.meeting and currentPhase~=nil and previous.phase==currentPhase and not guiService.MenuIsOpen then
   if UIS.MouseBehavior==Enum.MouseBehavior.Default then UIS.MouseBehavior=previous.behavior end
  end
 end
 local function syncCursor()
  if (gui.Enabled or cursorOwner.teleport) and alive then
   prepareCursor()
   if bound then return end
   applyCursor()
   run:BindToRenderStep(stepName,Enum.RenderPriority.Last.Value+1,applyCursor);bound=true
  else releaseCursor() end
 end
 local function openMenu()
  prepareCursor() -- capture before any visible modal can release the game camera
  gui.Enabled=true
  syncCursor()
 end
 cursorOwner.sync=syncCursor
 local function onPhase(phase)
  if not alive or phase==currentPhase then return end
  stopHiddenPointer(true)
  currentPhase=phase;lifecycle.meeting=phase=='Discussion' or phase=='Voting'
  -- Never replay a mouse snapshot captured during a different game phase.
  saved=nil
  if lifecycle.meeting then
   if lifecycle.releaseMeetingCamera then pcall(lifecycle.releaseMeetingCamera) end
   run:BindToRenderStep(meetingStep,Enum.RenderPriority.Last.Value+5,function()
    if not alive or not lifecycle.meeting or guiService.MenuIsOpen then return end
    -- The native Roblox meeting camera captures the pointer during RMB drag.
    -- Forcing Default here every frame interrupts that capture and causes stutter.
    -- Menu / teleport ownership is handled separately by applyCursor.
    if gui.Enabled or cursorOwner.teleport or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return end
    if UIS.MouseBehavior~=Enum.MouseBehavior.Default then UIS.MouseBehavior=Enum.MouseBehavior.Default end
   end)
  else run:UnbindFromRenderStep(meetingStep) end
  if gui.Enabled or cursorOwner.teleport then prepareCursor() end
  syncCursor()
 end
 task.spawn(function()
  while alive and not phaseConnection do
   local ok,c=pcall(function()
    local svc=existingService('gameService')
    if not alive then return nil end
    local state=svc.gamePhase
    local connection=state:observe(onPhase)
    if not alive then disconnect(connection);return nil end
    return connection
   end)
   if ok and c then if alive then phaseConnection=c else disconnect(c) end;return end
   if alive then task.wait(2) end
  end
 end)
 bind(gui:GetPropertyChangedSignal('Enabled'),function()
  if not gui.Enabled then
   drag=nil
   local focused=UIS:GetFocusedTextBox()
   if focused and focused:IsDescendantOf(gui) then focused:ReleaseFocus() end
  end
  syncCursor()
 end)
 bind(UIS.InputBegan,function(i)
  if i.KeyCode==Enum.KeyCode.P and not gui.Enabled and not guiService.MenuIsOpen and not UIS:GetFocusedTextBox() then
   if pHidden then stopHiddenPointer(true)
   else
    pHidden=true;pWasFree=false;pDeadline=os.clock()+.75
    run:BindToRenderStep(pStep,Enum.RenderPriority.Last.Value+10,hideReleasedPointer)
   end
   return
  end
  if i.KeyCode~=Enum.KeyCode.RightShift or UIS:GetFocusedTextBox() then return end
  if gui.Enabled then gui.Enabled=false else openMenu();fit() end
 end)
 onUnload(function()
  run:UnbindFromRenderStep(meetingStep);if phaseConnection then disconnect(phaseConnection);phaseConnection=nil end
  stopHiddenPointer(true);cursorOwner.sync=nil;cursorOwner.teleport=false;pcall(releaseCursor);pcall(function() cursorLayer:Destroy() end)
 end)
 openMenu()
end
local cameraConnection
local function watchCamera() if cameraConnection then cameraConnection:Disconnect() end;local camera=workspace.CurrentCamera;if camera then cameraConnection=camera:GetPropertyChangedSignal('ViewportSize'):Connect(fit) end;fit() end
bind(workspace:GetPropertyChangedSignal('CurrentCamera'),watchCamera)
unloadHub=function(destroyMenu)
 if lifecycle.closed then return end
 lifecycle.closed=true;alive=false;autoEnabled=false;generation+=1
 -- Explicit teardown before menu destruction, even with deferred Roblox signals.
 for _,group in ipairs({connections,shopSubscriptions,roundSubscriptions,rowConnections,pickerConnections,catalogConnections}) do
  for _,c in pairs(group) do disconnect(c) end;table.clear(group)
 end
 if cameraConnection then disconnect(cameraConnection);cameraConnection=nil end
 for _,cleanup in ipairs(lifecycle.cleanups) do
  local ok,err=pcall(cleanup);if not ok then warn('[Kitty Hub X unload] '..tostring(err)) end
 end
 table.clear(lifecycle.cleanups)
 pcall(releaseEmpSetting)
 -- Destroy only our own objects, including any created before mark registration failed.
 for obj in pairs(lifecycle.owned) do
  if obj~=gui then pcall(function() obj:Destroy() end) end
 end
 table.clear(lifecycle.owned)
 -- Exact-name fallback for orphaned objects from prior versions.
 local guiNames={KittyOverlayLabel=true,KittyEMPMarker=true,KittySilenceLabel=true,KittyMafiaOverlay=true,KittyMafiaNotifications=true,KittyMafiaPublicVotes=true,KittyMafiaCursorLayer=true}
 for _,obj in ipairs(pg:GetDescendants()) do
  if guiNames[obj.Name] and (obj:IsA('BillboardGui') or obj:IsA('ScreenGui') or obj:IsA('Folder')) then pcall(function() obj:Destroy() end) end
 end
 for _,obj in ipairs(workspace:GetChildren()) do
  if obj.Name=='KittyMafiaLocalHighlights' and obj:IsA('Folder') then pcall(function() obj:Destroy() end) end
 end
 for _,root in ipairs({player.Character or workspace.CurrentCamera,workspace.CurrentCamera}) do
  if root then for _,obj in ipairs(root:GetDescendants()) do
   if obj.Name=='KittyMafiaFlashlightBoost' and obj:IsA('Light') then pcall(function() obj:Destroy() end) end
  end end
 end
 if destroyMenu then pcall(function() gui:Destroy() end) end
 print('[Kitty Hub X] Unloaded.')
end
gui.Destroying:Connect(function() unloadHub(false) end)
refreshPalette();selectTab('ESP');watchCamera()
