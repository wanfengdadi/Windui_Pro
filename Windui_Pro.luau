--[[
     _      ___         ____  ______
    | | /| / (_)__  ___/ / / / /  _/
    | |/ |/ / / _ \/ _  / /_/ // /  
    |__/|__/_/_//_/\_,_/\____/___/
    
    Windui_Pro - c2.3.95  |  2026-11-16  |  Roblox UI Library for scripts
    
    To view the source code, see the `src/` folder on the official GitHub repository.
    
    Author: Footagesus (Footages, .ftgs, oftgs)
    Github: https://github.com/Footagesus/WindUI
    Discord: https://discord.gg/ftgs-development-hub-1300692552005189632
    License: MIT
]]

type ConfigType__DARKLUA_TYPE_a={
Object:Instance,
Camera:Instance?,
Interactive:boolean?,
Height:number?,
Focused:boolean,

Window:any,
WindUI:any,
Tab:any,
Parent:Instance,
}local a a={cache={}, load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}end return a.cache[b].c end}do function a.a()

local b

local d={
New=nil,
Init=nil,
Shapes={
Circle={
Image="rbxassetid://111665032676235",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleOutline={
Image="rbxassetid://108556680453287",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleGlass={
Image="rbxassetid://95600044758841",
Rect=Rect.new(512,512,512,512),
Radius=512,
},



SquircleH={
Image="rbxassetid://125083578015333",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHOutline={
Image="rbxassetid://107043713170567",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHGlass={
Image="rbxassetid://84819521201001",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
["SquircleH-TL-TR"]={
Image="rbxassetid://90680657206619",
Rect=Rect.new(807,512,807,512),
Radius=325,
AutoChange=false,
},
["SquircleH-BL-BR"]={
Image="rbxassetid://99216342056719",
Rect=Rect.new(0,512,0,512),
Radius=325,
AutoChange=false,
},

SquircleV={
Image="rbxassetid://124965260437653",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVOutline={
Image="rbxassetid://88808835404198",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVGlass={
Image="rbxassetid://124982801466667",
Rect=Rect.new(325,512,325,512),
Radius=325,
},

Squircle={
Image="rbxassetid://89641024074289",
Rect=Rect.new(460,460,460,460),
Radius=310,
},
SquircleOutline={
Image="rbxassetid://74029063732681",
Rect=Rect.new(512,512,512,512),
Radius=310,
},
SquircleGlass={
Image="rbxassetid://131126436897551",
Rect=Rect.new(512,512,512,512),
Radius=310,
},

["Squircle-TL-TR"]={
Image="rbxassetid://75712142040725",
Rect=Rect.new(512,512,512,512),
Radius=310,
AutoChange=false,
},
["Squircle-BL-BR"]={
Image="rbxassetid://83676684425544",
Rect=Rect.new(512,0,512,0),
Radius=310,
AutoChange=false,
},Square=
{
Image="rbxassetid://82909646051652",
Rect=Rect.new(512,512,512,512),
Radius=512,
AutoChange=false,
},
},
}

function d.Init(e,f)
b=f
return e.New
end

function d.New(e,f,g,h,i,j,l)
local m={
Radius=f or 0,
Type=g or"Circle",
GetRadius=nil,
GetType=nil,
SetRadius=nil,
SetType=nil,
}

local p={
["Glass-0.7"]="SquircleGlass",
["Glass-1"]="SquircleGlass",
["Glass-1.4"]="SquircleGlass",
["Squircle-Outline"]="SquircleOutline",
}

local function GetShape(r)
return d.Shapes[p[r]or r]or d.Shapes.Circle
end

local r=b.New(j and"ImageButton"or"ImageLabel",{
Image="",
ScaleType=l~=false and"Slice"or nil,
SliceCenter=m.Type~="Squircle"and Rect.new(512,512,512,512)or nil,
SliceScale=1,
ThemeTag=h and h.ThemeTag or nil,
BackgroundTransparency=1,
},i)

for u,v in next,h do
if not table.find({"ThemeTag"},u)then
r[u]=v
end
end

function m.SetRadius(u,v)
m.Radius=v
r.SliceScale=math.max(v/GetShape(m.Type).Radius,0.0001)
return m
end

function m.SetType(u,v)
m.Type=v
local x=GetShape(v)
r.Image=x.Image
r.SliceCenter=x.Rect
m:SetRadius(m.Radius)
return m
end

function m.GetRadius(u)
return m.Radius
end

function m.GetType(u)
return m.Type
end

m:SetRadius(f)
m:SetType(g)

b.AddSignal(r:GetPropertyChangedSignal"AbsoluteSize",function()
local u=GetShape(m.Type)
if u.AutoChange==false or m.AutoChange==false then
return
end

if string.find(m.Type,"Squircle")then
local v=string.find(m.Type,"Glass")and"Glass"or nil
local x=string.find(m.Type,"Outline")and"Outline"or nil

local z=math.round(r.AbsoluteSize.X/b.UIScale)
local A=math.round(r.AbsoluteSize.Y/b.UIScale)

local B=m.Radius~=0 and m.Radius or math.min(z,A)/2
local C=d.Shapes.Squircle.Radius/1024
local F=B/math.min(z,A)

local G

if z>A then
if F>=C then
G="SquircleH"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
elseif z<A then
if F>=C then
G="SquircleV"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
else
if F>=C then
G="Circle"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
end

if G~=m:GetType()then
m:SetType(G)
end
end
end)

return r,m
end

return d end function a.b()

local b=(cloneref or clonereference or function(b)return b end)

local d
do
local rf=game:GetService"ReplicatedStorage":FindFirstChild("GetIcons")
local ok,res=false,nil
if rf then
ok,res=pcall(function()
return rf:InvokeServer()
end)
end
if ok and type(res)=="table"then
d=res
else
d={Icons={},Spritesheets={}}
end
end

local function parseIconString(e)
if type(e)=="string"then
local f=e:find":"
if f then
local g=e:sub(1,f-1)
local h=e:sub(f+1)
return g,h
end
end
return nil,e
end

function d.AddIcons(e,f)
if type(e)~="string"or type(f)~="table"then
error"AddIcons: packName must be string, iconsData must be table"
return
end

if not d.Icons[e]then
d.Icons[e]={
Icons={},
Spritesheets={}
}
end

for g,h in pairs(f)do
if type(h)=="number"or(type(h)=="string"and h:match"^rbxassetid://")then
local i=h
if type(h)=="number"then
i="rbxassetid://"..tostring(h)
end

d.Icons[e].Icons[g]={
Image=i,
ImageRectSize=Vector2.new(0,0),
ImageRectPosition=Vector2.new(0,0),
Parts=nil
}
d.Icons[e].Spritesheets[i]=i

elseif type(h)=="table"then
if h.Image and h.ImageRectSize and h.ImageRectPosition then
local i=h.Image
if type(i)=="number"then
i="rbxassetid://"..tostring(i)
end

d.Icons[e].Icons[g]={
Image=i,
ImageRectSize=h.ImageRectSize,
ImageRectPosition=h.ImageRectPosition,
Parts=h.Parts
}

if not d.Icons[e].Spritesheets[i]then
d.Icons[e].Spritesheets[i]=i
end
else
warn("AddIcons: Invalid spritesheet data format for icon '"..g.."'")
end
else
warn("AddIcons: Unsupported data type for icon '"..g.."': "..type(h))
end
end
end

function d.SetIconsType(e)
d.IconsType=e
end

local e
function d.Init(f,g)
d.New=f
d.IconThemeTag=g

e=f
return d
end

function d.Icon(f,g,h)
h=h~=false
local i,j=parseIconString(f)

local l=i or g or d.IconsType
local m=j

local p=d.Icons[l]

if p and p.Icons and p.Icons[m]then
return{
p.Spritesheets[tostring(p.Icons[m].Image)],
p.Icons[m],
}
elseif p and p[m]and string.find(p[m],"rbxassetid://")then
return h and{
p[m],
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)}
}or p[m]
end
return nil
end

function d.GetIcon(f,g)
return d.Icon(f,g,false)
end


function d.Icon2(f,g,h)
return d.Icon(f,g,true)
end

function d.Image(f)
local g={
Icon=f.Icon or nil,
Type=f.Type,
Colors=f.Colors or{(d.IconThemeTag or Color3.new(1,1,1)),Color3.new(1,1,1)},
Transparency=f.Transparency or{0,0},
Size=f.Size or UDim2.new(0,24,0,24),

IconFrame=nil,
}

local h={}
local i={}

for j,l in next,g.Colors do
h[j]={
ThemeTag=typeof(l)=="string"and l,
Color=typeof(l)=="Color3"and l,
}
end

for j,l in next,g.Transparency do
i[j]={
ThemeTag=typeof(l)=="string"and l,
Value=typeof(l)=="number"and l,
}
end


local j=d.Icon2(g.Icon,g.Type)
local l=typeof(j)=="string"and string.find(j,'rbxassetid://')

if d.New then
local m=e or d.New



local p=m("ImageLabel",{
Size=g.Size,
BackgroundTransparency=1,
ImageColor3=h[1].Color or nil,
ImageTransparency=i[1].Value or nil,
ThemeTag=h[1].ThemeTag and{
ImageColor3=h[1].ThemeTag,
ImageTransparency=i[1].ThemeTag,
},
Image=l and j or j[1],
ImageRectSize=l and nil or j[2].ImageRectSize,
ImageRectOffset=l and nil or j[2].ImageRectPosition,
})


if not l and j[2].Parts then
for r,u in next,j[2].Parts do
local v=d.Icon(u,g.Type)

m("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ImageColor3=h[1+r].Color or nil,
ImageTransparency=i[1+r].Value or nil,
ThemeTag=h[1+r].ThemeTag and{
ImageColor3=h[1+r].ThemeTag,
ImageTransparency=i[1+r].ThemeTag,
},
Image=v[1],
ImageRectSize=v[2].ImageRectSize,
ImageRectOffset=v[2].ImageRectPosition,
Parent=p,
})
end
end

g.IconFrame=p
else
local m=Instance.new"ImageLabel"
m.Size=g.Size
m.BackgroundTransparency=1
m.ImageColor3=h[1].Color
m.ImageTransparency=i[1].Value or nil
m.Image=l and j or j[1]
m.ImageRectSize=l and nil or j[2].ImageRectSize
m.ImageRectOffset=l and nil or j[2].ImageRectPosition


if not l and j[2].Parts then
for p,r in next,j[2].Parts do
local u=d.Icon(r,g.Type)

local v=Instance.new"ImageLabel"
v.Size=UDim2.new(1,0,1,0)
v.BackgroundTransparency=1
v.ImageColor3=h[1+p].Color
v.ImageTransparency=i[1+p].Value or nil
v.Image=u[1]
v.ImageRectSize=u[2].ImageRectSize
v.ImageRectOffset=u[2].ImageRectPosition
v.Parent=m
end
end

g.IconFrame=m
end


return g
end

return d end function a.c()
return function(b)
return{


Primary="Icon",

White=Color3.new(1,1,1),
Black=Color3.new(0,0,0),

Dialog="Accent",

Background="Accent",
BackgroundTransparency=0,
Hover="Text",

PanelBackground="White",
PanelBackgroundTransparency=0.95,

WindowBackground="Background",

WindowShadow="Black",


WindowTopbarTitle="Text",
WindowTopbarAuthor="Text",
WindowTopbarIcon="Icon",
WindowTopbarButtonIcon="Icon",


WindowSearchBarBackground="Dialog",

TabBackground="Hover",
TabBackgroundHover="Hover",
TabBackgroundHoverTransparency=0.97,
TabBackgroundActive="Hover",
TabBackgroundActiveTransparency=0.93,
TabText="Text",
TabTextTransparency=0.3,
TabTextTransparencyActive=0,
TabTitle="Text",
TabIcon="Icon",
TabIconTransparency=0.4,
TabIconTransparencyActive=0.1,
TabBorderTransparency=1,
TabBorderTransparencyActive=0.75,
TabBorder="White",

ElementBackground="Text",
ElementBackgroundTransparency=0.93,
ElementBackgroundHover=b:AddColor("ElementBackground","#ffffff",0.1),
ElementTitle="Text",
ElementDesc="Text",
ElementIcon="Icon",

PopupBackground="Background",
PopupBackgroundTransparency="BackgroundTransparency",
PopupTitle="Text",
PopupContent="Text",
PopupIcon="Icon",

DialogBackground="Dialog",
DialogBackgroundTransparency="BackgroundTransparency",
DialogTitle="Text",
DialogContent="Text",
DialogIcon="Icon",

Toggle="Button",
ToggleBar="White",

Checkbox="Primary",
CheckboxIcon="White",
CheckboxBorder="White",
CheckboxBorderTransparency=0.75,

SliderIcon="Icon",

Slider="Primary",
SliderThumb="White",
SliderIconFrom="SliderIcon",
SliderIconTo="SliderIcon",

ProgressBar="Primary",
ProgressBarTrack="Text",
ProgressBarTrackTransparency=0.9,
ProgressBarText="Text",

Tooltip=Color3.fromHex"4C4C4C",
TooltipText="White",
TooltipSecondary="Primary",
TooltipSecondaryText="White",

TabSectionIcon="Icon",

SectionIcon="Icon",

SectionExpandIcon="Icon",
SectionExpandIconTransparency=0.4,
SectionBox="Text",
SectionBoxTransparency=0.95,
SectionBoxBorder="White",
SectionBoxBorderTransparency=0.75,
SectionBoxBackground="Text",
SectionBoxBackgroundTransparency=0.97,

SearchBarBorder="White",
SearchBarBorderTransparency=0.75,

Notification="Background",
Notification2="White",
Notification2Transparency=0.92,
NotificationTitle="Text",
NotificationTitleTransparency=0,
NotificationContent="Text",
NotificationContentTransparency=0.4,
NotificationDuration="White",
NotificationDurationTransparency=0.95,
NotificationBorder="White",
NotificationBorderTransparency=0.75,

DropdownTabBorder="White",
DropdownTabBackground="ElementBackground",
DropdownBackground="Background",

LabelBackground="White",
LabelBackgroundTransparency=0.95,

ViewportBackground="ElementBackground",
ViewportBackgroundTransparency="ElementBackgroundTransparency",
}
end end function a.d()

local b=(cloneref or clonereference or function(b)
return b
end)

local d=b(game:GetService"RunService")
local e=b(game:GetService"UserInputService")
local f=b(game:GetService"TweenService")
local g=b(game:GetService"LocalizationService")
local h=b(game:GetService"HttpService")

local i=a.load'a'local j=

d.Heartbeat

local l="https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"

local m
if d:IsStudio()or not writefile then
m=a.load'b'
else
m=loadstring(
game.HttpGet and game:HttpGet(l)or h:GetAsync(l)
)()
end

m.SetIconsType"lucide"

local p

local r
r={
Font="rbxassetid://12187365364",
Localization=nil,
CanDraggable=true,
Theme=nil,
Themes=nil,
Icons=m,
Signals={},
Objects={},
LocalizationObjects={},
UIScale=1,
FontObjects={},
Language=string.match(g.SystemLocaleId,"^[a-z]+"),
Request=http_request or(syn and syn.request)or request,
DefaultProperties={
ScreenGui={
ResetOnSpawn=false,
ZIndexBehavior="Sibling",
},
CanvasGroup={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
Frame={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
TextLabel={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
RichText=true,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextBox={
BackgroundColor3=Color3.new(1,1,1),
BorderColor3=Color3.new(0,0,0),
ClearTextOnFocus=false,
Text="",
TextColor3=Color3.new(0,0,0),
TextSize=14,
},
ImageLabel={
BackgroundTransparency=1,
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
},
ImageButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
AutoButtonColor=false,
},
UIListLayout={
SortOrder="LayoutOrder",
},
ScrollingFrame={
ScrollBarImageTransparency=1,
BorderSizePixel=0,
},
VideoFrame={
BorderSizePixel=0,
},
},
Colors={
Red="#e53935",
Orange="#f57c00",
Green="#43a047",
Blue="#039be5",
White="#ffffff",
Grey="#484848",
},
ThemeFallbacks=nil,





















ThemeChangeCallbacks={},
}

function r.Init(u)
p=u

r.ThemeFallbacks=a.load'c'(r)

r.UIScale=u.UIScale

i:Init(r)
end

function r.AddSignal(u,v)
local x=u:Connect(v)
table.insert(r.Signals,x)
return x
end

function r.DisconnectAll()
for i=#r.Signals,1,-1 do
local x=r.Signals[i]
r.Signals[i]=nil
if x then
pcall(function()
x:Disconnect()
end)
end
end
end

function r.SafeCallback(u,...)
if not u then
return
end

local v,x=pcall(u,...)
if not v then
if p and p.Window and p.Window.Debug then local
z, A=x:find":%d+: "

warn("[ WindUI: DEBUG Mode ] "..x)

return p:Notify{
Title="DEBUG Mode: Error",
Content=not A and x or x:sub(A+1),
Duration=8,
}
end
end
end

function r.Gradient(u,v)
if p and p.Gradient then
return p:Gradient(u,v)
end

local x={}
local z={}

for A,B in next,u do
local C=tonumber(A)
if C then
C=math.clamp(C/100,0,1)
table.insert(x,ColorSequenceKeypoint.new(C,B.Color))
table.insert(z,NumberSequenceKeypoint.new(C,B.Transparency or 0))
end
end

table.sort(x,function(A,B)
return A.Time<B.Time
end)
table.sort(z,function(A,B)
return A.Time<B.Time
end)

if#x<2 then
error"ColorSequence requires at least 2 keypoints"
end

local A={
Color=ColorSequence.new(x),
Transparency=NumberSequence.new(z),
}

if v then
for B,C in pairs(v)do
A[B]=C
end
end

return A
end

r.ThemeTransition={
	Duration=0.55,
	Easing=Enum.EasingStyle.Quint,
	Direction=Enum.EasingDirection.Out,
	Sweep=true,
	SweepDuration=0.85,
	SweepTransparency=0.86,
	SweepColor=nil,
}

function r.SampleColorSequence(u,v)
	local w=u.Keypoints
	if v<=w[1].Time then
		return w[1].Value
	end
	for x=2,#w do
		local y,z=w[x-1],w[x]
		if v<=z.Time then
			local A=z.Time-y.Time
			return y.Value:Lerp(z.Value,A>0 and(v-y.Time)/A or 0)
		end
	end
	return w[#w].Value
end

function r.SampleNumberSequence(u,v)
	local w=u.Keypoints
	if v<=w[1].Time then
		return w[1].Value
	end
	for x=2,#w do
		local y,z=w[x-1],w[x]
		if v<=z.Time then
			local A=z.Time-y.Time
			return y.Value+(z.Value-y.Value)*(A>0 and(v-y.Time)/A or 0)
		end
	end
	return w[#w].Value
end

function r.GetSequenceKeyTimes(u,v)
	local w={0,1}
	for _,y in ipairs(u.Keypoints)do
		table.insert(w,y.Time)
	end
	for _,y in ipairs(v.Keypoints)do
		table.insert(w,y.Time)
	end
	table.sort(w)
	local x={}
	local y=-1
	for _,A in ipairs(w)do
		A=math.floor(A*10000+0.5)/10000
		if A>=0 and A<=1 and A~=y then
			table.insert(x,A)
			y=A
		end
	end
	if x[1]~=0 then
		table.insert(x,1,0)
	end
	if x[#x]~=1 then
		x[#x+1]=1
	end
	return x
end

function r.BlendColorSequence(u,v,x)
	if x>=1 then
		return v
	end
	if x<=0 then
		return u
	end
	local w=r.GetSequenceKeyTimes(u,v)
	local y={}
	for _,A in ipairs(w)do
		table.insert(y,ColorSequenceKeypoint.new(A,r.SampleColorSequence(u,A):Lerp(r.SampleColorSequence(v,A),x)))
	end
	return ColorSequence.new(y)
end

function r.BlendNumberSequence(u,v,x)
	if x>=1 then
		return v
	end
	if x<=0 then
		return u
	end
	local w=r.GetSequenceKeyTimes(u,v)
	local y={}
	for _,A in ipairs(w)do
		local B=r.SampleNumberSequence(u,A)
		table.insert(y,NumberSequenceKeypoint.new(A,B+(r.SampleNumberSequence(v,A)-B)*x))
	end
	return NumberSequence.new(y)
end

function r.TweenGradient(u,v,x,z,A,B,C)
	if not u or not u.Parent then
		return
	end
	local D=u.Color or ColorSequence.new(Color3.new(1,1,1))
	local F=u.Transparency or NumberSequence.new(0)
	if typeof(v)=="Color3"then
		v=ColorSequence.new(v)
	end
	if typeof(x)=="number"then
		x=NumberSequence.new(x)
	end
	r.GradientTokens=r.GradientTokens or setmetatable({},{__mode="k"})
	r.GradientTokens[u]=(r.GradientTokens[u] or 0)+1
	local K=r.GradientTokens[u]
	local G=u:FindFirstChild"WindUIThemeGradientTween"
	if G then
		G:Destroy()
	end
	G=Instance.new"NumberValue"
	G.Name="WindUIThemeGradientTween"
	G.Value=0
	G.Parent=u
	local lastUpdate=0
	local H
	H=G:GetPropertyChangedSignal"Value":Connect(function()
		if r.GradientTokens[u]~=K then
			return
		end
		local progress=G.Value
		local now=os.clock()
		if progress<1 and now-lastUpdate<0.03 then
			return
		end
		lastUpdate=now
		u.Color=r.BlendColorSequence(D,v,progress)
		u.Transparency=r.BlendNumberSequence(F,x,progress)
	end)
	local I=f:Create(G,TweenInfo.new(z or 0.5,A or Enum.EasingStyle.Quint,B or Enum.EasingDirection.Out),{Value=1})
	I.Completed:Connect(function()
		if r.GradientTokens[u]~=K then
			return
		end
		if H then
			H:Disconnect()
		end
		u.Color=v
		u.Transparency=x
		if G and G.Parent then
			G:Destroy()
		end
		if C then
			C()
		end
	end)
	I:Play()
	return I
end

function r.PlayThemeSweep(u,v,x)
	local y=p and p.Window
	if not y or not y.UIElements or not y.UIElements.Main then
		return
	end
	local z=y.UIElements.Main
	v=math.clamp(tonumber(v)or 0.85,0.05,10)
	x=math.clamp(tonumber(x)or 0.86,0,1)
	local A=u
	if typeof(A)~="Color3"then
		local E=r.GetThemeProperty("Accent",r.Theme)
		if typeof(E)=="table"and E.Color then
			A=r.GetAverageColor(E)
		elseif typeof(E)=="Color3"then
			A=E
		end
		if typeof(A)=="Color3"then
			local G=r.GetPerceivedBrightness(A)
			if G<0.25 or G>0.85 then
				local F=r.GetThemeProperty("Primary",r.Theme)
				if typeof(F)=="Color3"then
					A=F
				end
			end
		end
	end
	if typeof(A)~="Color3"then
		A=Color3.new(1,1,1)
	end
	local B=z:FindFirstChild"WindUIThemeSweep"
	if B then
		B:Destroy()
	end
	B=r.New("Frame",{
		Name="WindUIThemeSweep",
		Size=UDim2.new(1,0,1,0),
		BackgroundColor3=Color3.new(1,1,1),
		BackgroundTransparency=0,
		BorderSizePixel=0,
		ZIndex=99998,
		Active=false,
		Selectable=false,
	})
	r.New("UICorner",{
		CornerRadius=UDim.new(0,y.UICorner or 16),
		Parent=B,
	})
	local C=Instance.new"UIGradient"
	C.Rotation=18
	C.Color=ColorSequence.new(A,A)
	C.Transparency=NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.3,0.98),
		NumberSequenceKeypoint.new(0.5,x or 0.86),
		NumberSequenceKeypoint.new(0.7,0.98),
		NumberSequenceKeypoint.new(1,1),
	}
	C.Offset=Vector2.new(-1.6,-1.6)
	C.Parent=B
	B.Parent=z
	local D=r.Tween(C,v or 0.85,{
		Offset=Vector2.new(1.6,1.6),
	},Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
	D.Completed:Connect(function()
		if B and B.Parent then
			B:Destroy()
		end
	end)
	D:Play()
end

function r.IsThemeObjectVisible(u)
	local v=u
	for x=1,12 do
		if not v then
			return false
		end
		if v:IsA"GuiObject"and v.Visible==false then
			return false
		end
		if v:IsA"ScreenGui"then
			return true
		end
		v=v.Parent
	end
	return true
end

function r.GetThemePropertyCached(u)
	local v=r.ThemeValueCache
	if not v then
		return r.GetThemeProperty(u,r.Theme)
	end

	local x=v[u]
	if x~=nil then
		if x==false then
			return nil
		end
		return x
	end

	x=r.GetThemeProperty(u,r.Theme)
	v[u]=x==nil and false or x
	return x
end

function r.AnimateTheme(z,A,B)
	r.ThemeTransitionToken=(r.ThemeTransitionToken or 0)+1
	r.ThemeValueCache={}
	local C=r.ThemeTransitionToken

	local D={}
	local E={}
	for F,G in pairs(r.Objects)do
		if G.Object then
			if G.Object.Parent and r.IsThemeObjectVisible(G.Object)then
				table.insert(D,G)
			else
				table.insert(E,G)
			end
		end
	end

	local F=#D
	for G=1,#E do
		D[F+G]=E[G]
	end

	if#D==0 then
		return
	end

	local G=os.clock()
	local H=0
	local I

	I=d.RenderStepped:Connect(function()
		if C~=r.ThemeTransitionToken then
			I:Disconnect()
			return
		end

		local J=os.clock()
		while H<#D do
			H=H+1
			r.ApplyThemeEntry(D[H],false,H<=F,math.max((z or 0.55)-(J-G),0.05),A,B)
			if os.clock()-J>=0.004 then
				break
			end
		end

		if H>=#D then
			I:Disconnect()
		end
	end)
end

function r.SetTheme(u,v)
if not u then
return
end

local x=r.Theme
r.Theme=u

local z=r.ThemeTransition or{}
local A=z.Duration or 0.55
local B=z.Easing or Enum.EasingStyle.Quint
local C=z.Direction or Enum.EasingDirection.Out

if typeof(v)=="number"then
A=v
v=nil
end

if typeof(v)=="table"then
A=v.Duration or A
B=v.Easing or B
C=v.Direction or C
end

A=math.clamp(tonumber(A)or 0.55,0,10)

r.AnimateTheme(A,B,C)

local D=z.Sweep~=false
if typeof(v)=="table"and v.Sweep==false then
D=false
end

if D then
r.PlayThemeSweep(
(typeof(v)=="table"and v.SweepColor)or z.SweepColor,
(typeof(v)=="table"and v.SweepDuration)or z.SweepDuration,
(typeof(v)=="table"and v.SweepTransparency)or z.SweepTransparency
)
end

for E,F in next,r.ThemeChangeCallbacks do
r.SafeCallback(F,u,x)
end
end

function r.AddFontObject(u)
table.insert(r.FontObjects,u)
r.UpdateFont(r.Font)
end

function r.UpdateFont(u)
r.Font=u
for v,x in next,r.FontObjects do
x.FontFace=Font.new(u,x.FontFace.Weight,x.FontFace.Style)
end
end

function r.GetThemeProperty(u,v)
local function getValue(x,z)
local A=z[x]

if A==nil then
return nil
end

if typeof(A)=="string"and string.sub(A,1,1)=="#"then
return Color3.fromHex(A)
end

if typeof(A)=="Color3"then
return A
end

if typeof(A)=="number"then
return A
end

if typeof(A)=="table"and A.Color and A.Transparency then
return A
end

if typeof(A)=="function"then
return A(z)
end

return A
end

local x=getValue(u,v)
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
local z=r.GetThemeProperty(x,v)
if z~=nil then
return z
end
else
return x
end
end

local z=r.ThemeFallbacks[u]
if z~=nil then
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
return r.GetThemeProperty(z,v)
else
return getValue(u,{[u]=z})
end
end

x=getValue(u,r.Themes.Dark)
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
local A=r.GetThemeProperty(x,r.Themes.Dark)
if A~=nil then
return A
end
else
return x
end
end

if z~=nil then
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
return r.GetThemeProperty(z,r.Themes.Dark)
else
return getValue(u,{[u]=z})
end
end

return nil
end

function r.AddThemeObject(u,v,x)
if r.Objects[u]then
for z,A in pairs(v)do
r.Objects[u].Properties[z]=A
end
else
r.Objects[u]={Object=u,Properties=v}
end

if not x then
r.UpdateTheme(u,false)
end
return u
end

function r.AddLangObject(u)
local v=r.LocalizationObjects[u]
if not v then
return
end

local x=v.Object

r.SetLangForObject(u)

return x
end

r.AnimatedGradients=r.AnimatedGradients or{}
if not r.GradientLoopConnected then
r.GradientLoopConnected=true
local lastPulse=0
d.RenderStepped:Connect(function()
if not next(r.AnimatedGradients)then
return
end
-- 渐变主题下这个循环每帧给每个渐变推 Offset。限到 ~30fps，并且只推可见对象，
-- 不然开关、小按钮这类小控件会跟着一起闪，手机端还会掉帧（渐变主题"卡"的主因之一）。
local now=os.clock()
if now-lastPulse<0.032 then
return
end
lastPulse=now
local offsetVal=math.sin(tick()*1.5)*0.6
for grad in pairs(r.AnimatedGradients)do
if not grad or not grad.Parent then
r.AnimatedGradients[grad]=nil
elseif r.IsThemeObjectVisible(grad.Parent)then
grad.Offset=Vector2.new(offsetVal,0)
end
end
end)
end

function r.ApplyThemeEntry(C,v,x,z,A,B)
	for F,G in pairs(C.Properties or{})do
		local H=r.GetThemePropertyCached(G)
		if H~=nil then
			if typeof(H)=="Color3"then
				local J=C.Object:FindFirstChild"LibraryGradient"

				if J then
					r.AnimatedGradients[J]=nil
					local oldTween=C.Object:FindFirstChild"WindUIThemeGradientTween"
					if oldTween then
						oldTween:Destroy()
					end
					r.GradientTokens=r.GradientTokens or setmetatable({},{__mode="k"})
					r.GradientTokens[C.Object]=(r.GradientTokens[C.Object]or 0)+1

					if x and C.Object.Parent then
						r.TweenGradient(J,H,NumberSequence.new(0),z or 0.2,A or Enum.EasingStyle.Quint,B or Enum.EasingDirection.Out,function()
							if J and J.Parent then
								J:Destroy()
							end
						end)
						C.Object[F]=H
					else
						J:Destroy()
						C.Object[F]=H
					end
				elseif C.Object[F]~=H then
					if x then
						r.Tween(C.Object,z or 0.2,{[F]=H},A or Enum.EasingStyle.Quint,B or Enum.EasingDirection.Out):Play()
					elseif v then
						r.Tween(C.Object,0.08,{[F]=H}):Play()
					else
						C.Object[F]=H
					end
				end
			elseif typeof(H)=="table"and H.Color and H.Transparency then
				local N=C.Object[F]
				C.Object[F]=Color3.new(1,1,1)

				local J=C.Object:FindFirstChild"LibraryGradient"
				if not J then
					J=Instance.new"UIGradient"
					J.Name="LibraryGradient"
					J.Parent=C.Object
					J.Color=typeof(N)=="Color3"and ColorSequence.new(N)or ColorSequence.new(Color3.new(1,1,1))
					J.Transparency=NumberSequence.new(0)
				end

				if x and J.Parent and C.Object.Parent then
					r.TweenGradient(J,H.Color,H.Transparency,z or 0.2,A or Enum.EasingStyle.Quint,B or Enum.EasingDirection.Out)
				else
					J.Color=H.Color
					J.Transparency=H.Transparency
				end

				for L,M in pairs(H)do
					if L~="Color"and L~="Transparency"and J[L]~=nil then
						J[L]=M
					end
				end

				local isText=C.Object:IsA"TextLabel"or C.Object:IsA"TextBox"or F=="TextColor3"
				local isStatic=false
				local node=C.Object
				for L=1,6 do
					if not node then
						break
					end
					if node.GetAttribute and node:GetAttribute("WindUIStaticGradient")then
						isStatic=true
						break
					end
					node=node.Parent
				end
				if not isText and not isStatic then
					r.AnimatedGradients[J]=true
				else
					r.AnimatedGradients[J]=nil
					J.Offset=Vector2.new(0,0)
				end
			elseif typeof(H)=="number"then
				if C.Object[F]~=H then
					if x then
						r.Tween(C.Object,z or 0.2,{[F]=H},A or Enum.EasingStyle.Quint,B or Enum.EasingDirection.Out):Play()
					elseif v then
						r.Tween(C.Object,0.08,{[F]=H}):Play()
					else
						C.Object[F]=H
					end
				end
			end
		else
			local J=C.Object:FindFirstChild"LibraryGradient"
			if J then
				r.AnimatedGradients[J]=nil
				J:Destroy()
			end
		end
	end
end

function r.UpdateTheme(u,v,x,z,A,B)
	if u then
		local C=r.Objects[u]
		if C then
			r.ApplyThemeEntry(C,v,x,z,A,B)
		end
	else
		for C,F in pairs(r.Objects)do
			if F.Object then
				pcall(r.ApplyThemeEntry,F,v,x,z,A,B)
			end
		end
	end
end

function r.SetThemeTag(u,v,x,z,A)
r.AddThemeObject(u,v)
r.UpdateTheme(u,false,true,x,z,A)
end

function r.SetLangForObject(u)
if r.Localization and r.Localization.Enabled then
local v=r.LocalizationObjects[u]
if not v then
return
end

local x=v.Object
local z=v.TranslationId

local A=r.Localization.Translations[r.Language]
if A and A[z]then
x.Text=A[z]
else
local B=r.Localization
and r.Localization.Translations
and r.Localization.Translations.en
or nil
if B and B[z]then
x.Text=B[z]
else
x.Text="["..z.."]"
end
end
end
end

function r.ChangeTranslationKey(u,v,x)
if r.Localization and r.Localization.Enabled then
local z=string.match(x,"^"..r.Localization.Prefix.."(.+)")
if z then
for A,B in ipairs(r.LocalizationObjects)do
if B.Object==v then
B.TranslationId=z
r.SetLangForObject(A)
return
end
end

table.insert(r.LocalizationObjects,{
TranslationId=z,
Object=v,
})
r.SetLangForObject(#r.LocalizationObjects)
end
end
end

function r.UpdateLang(u)
if u then
r.Language=u
end

for v=1,#r.LocalizationObjects do
local x=r.LocalizationObjects[v]
if x.Object and x.Object.Parent~=nil then
r.SetLangForObject(v)
else
r.LocalizationObjects[v]=nil
end
end
end

function r.SetLanguage(u)
r.Language=u
r.UpdateLang()
end

function r.Icon(u,v)
return m.Icon2(u,nil,v~=false)
end

function r.AddIcons(u,v)
return m.AddIcons(u,v)
end

function r.New(u,v,x)
local z=Instance.new(u)

for A,B in next,r.DefaultProperties[u]or{}do
z[A]=B
end

for A,B in next,v or{}do
if A~="ThemeTag"then
z[A]=B
end
if r.Localization and r.Localization.Enabled and A=="Text"then
local C=string.match(B,"^"..r.Localization.Prefix.."(.+)")
if C then
local F=#r.LocalizationObjects+1
r.LocalizationObjects[F]={TranslationId=C,Object=z}

r.SetLangForObject(F)
end
end
end

for A,B in next,x or{}do
B.Parent=z
end

if v and v.ThemeTag then
r.AddThemeObject(z,v.ThemeTag)
end
if v and v.FontFace then
r.AddFontObject(z)
end
return z
end

function r.Tween(u,v,x,...)
return f:Create(u,TweenInfo.new(v,...),x)
end








































































function r.NewRoundFrame(u,v,x,z,A,B)
return i:New(u,v,x,z,A,nil)
end

local u=r.New local v=
r.Tween

function r.SetDraggable(x)
r.CanDraggable=x
end

function r.Drag(x,z,A)
local B=p.GenerateGUID()

local C
local F=false
local G,H
local J

local L={
CanDraggable=true,
}

if not z or typeof(z)~="table"then
z={x}
end

local function update(M)
if not F or not L.CanDraggable then
return
end

local N=M.Position-G
r.Tween(x,0.02,{
Position=UDim2.new(
H.X.Scale,
H.X.Offset+N.X,
H.Y.Scale,
H.Y.Offset+N.Y
),
}):Play()
end

for M,N in pairs(z)do
N.InputBegan:Connect(function(O)
if not L.CanDraggable or F then
return
end

if
O.UserInputType==Enum.UserInputType.MouseButton1
or O.UserInputType==Enum.UserInputType.Touch
then
if p and p.CurrentInput and p.CurrentInput~=B then
return
end

p.CurrentInput=B

F=true
J=O
C=N
G=O.Position
H=x.Position

if A and typeof(A)=="function"then
A(true,C)
end
end
end)
end

e.InputChanged:Connect(function(M)
if not F then
return
end
if p.CurrentInput and p.CurrentInput~=B then
return
end

if J.UserInputType==Enum.UserInputType.MouseButton1 then
if M.UserInputType==Enum.UserInputType.MouseMovement then
update(M)
end
elseif J.UserInputType==Enum.UserInputType.Touch then
if M==J then
update(M)
end
end
end)

e.InputEnded:Connect(function(M)
if not F or p.CurrentInput~=B then
return
end

if
M==J
or(
J.UserInputType==Enum.UserInputType.MouseButton1
and M.UserInputType==Enum.UserInputType.MouseButton1
)
then
p.CurrentInput=nil
F=false
J=nil
C=nil

if A and typeof(A)=="function"then
A(false,nil)
end
end
end)

function L.Set(M,N)
L.CanDraggable=N
end

return L
end

m.Init(u,"Icon")

function r.SanitizeFilename(x)
local z=x:match"([^/]+)$"or x

z=z:gsub("%.[^%.]+$","")

z=z:gsub("[^%w%-_]","_")

if#z>50 then
z=z:sub(1,50)
end

return z
end

function r.Image(x,z,A,B,C,F,G,H)
B=B or"Temp"
z=r.SanitizeFilename(z)

local J=u("Frame",{
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
},{
u("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ScaleType="Crop",
ThemeTag=(r.Icon(x)or G)and{
ImageColor3=F and(H or"Icon")or nil,
}or nil,
},{
u("UICorner",{
CornerRadius=UDim.new(0,A),
}),
}),
})
if r.Icon(x)then
J.ImageLabel:Destroy()

local L=m.Image{
Icon=x,
Size=UDim2.new(1,0,1,0),
Colors={
(F and(H or"Icon")or false),
"Button",
},
}.IconFrame
L.Parent=J
elseif string.find(x,"http")and not string.find(x,"roblox.com")then
local L="WindUI/"..B.."/assets/."..C.."-"..z..".png"
local M,N=pcall(function()
task.spawn(function()
local M=r.Request
and r.Request{
Url=x,
Method="GET",
}.Body
or{}

if not d:IsStudio()and writefile then
writefile(L,M)
end


local N,O=pcall(getcustomasset,L)
if N then
J.ImageLabel.Image=O
else
warn(
string.format(
"[ WindUI.Creator ] Failed to load custom asset '%s': %s",
L,
tostring(O)
)
)
J:Destroy()

return
end
end)
end)
if not M then

warn(
"[ WindUI.Creator ]  '"
..tostring(identifyexecutor and identifyexecutor()or"Studio")
.."' doesnt support the URL Images. Error: "
..tostring(N)
)


J:Destroy()
end
elseif x==""then
J.Visible=false
else
J.ImageLabel.Image=x
end

return J
end

function r.Color3ToHSB(x)
local z,A,B=x.R,x.G,x.B
local C=math.max(z,A,B)
local F=math.min(z,A,B)
local G=C-F

local H=0
if G~=0 then
if C==z then
H=(A-B)/G%6
elseif C==A then
H=(B-z)/G+2
else
H=(z-A)/G+4
end
H=H*60
else
H=0
end

local J=(C==0)and 0 or(G/C)
local L=C

return{
h=math.floor(H+0.5),
s=J,
b=L,
}
end

function r.GetPerceivedBrightness(x)
local z=x.R
local A=x.G
local B=x.B
return 0.299*z+0.587*A+0.114*B
end

function r.GetTextColorForHSB(x,z)
local A=r.Color3ToHSB(x)local
B, C, F=A.h, A.s, A.b
if r.GetPerceivedBrightness(x)>(z or 0.5)then
return Color3.fromHSV(B/360,0,0.05)
else
return Color3.fromHSV(B/360,0,0.98)
end
end

function r.GetAverageColor(x)
local z,A,B=0,0,0
local C=x.Color.Keypoints
for F,G in ipairs(C)do

z=z+G.Value.R
A=A+G.Value.G
B=B+G.Value.B
end
local F=#C
return Color3.new(z/F,A/F,B/F)
end

function r.GenerateUniqueID(x)
return h:GenerateGUID(false)
end

function r.OnThemeChange(x,z)
if typeof(z)~="function"then
return
end

local A=h:GenerateGUID(false)
r.ThemeChangeCallbacks[A]=z

return{
Disconnect=function()
r.ThemeChangeCallbacks[A]=nil
end,
}
end

function r.AddColor(x,z,A,B)
B=math.clamp(B or 1,0,1)
if typeof(A)=="string"then
A=Color3.fromHex(A)
end

return function(C)
local F
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
F=r.GetThemeProperty(z,C)
elseif typeof(z)=="string"then
F=Color3.fromHex(z)
else
F=z
end

if not F or typeof(F)~="Color3"then
return nil
end

return Color3.new(
math.clamp(F.R+A.R*B,0,1),
math.clamp(F.G+A.G*B,0,1),
math.clamp(F.B+A.B*B,0,1)
)
end
end

function r.GetElementPosition(x,z,A,B)
if type(A)~="number"or A~=math.floor(A)then
return nil,1
end






local C=#z


if C==0 or A<1 or A>C then
return nil,2
end

local function isDelimiter(F)
if F==nil then
return true
end
local G=F.__type
return G=="Divider"or G=="Space"or G=="Section"
end

if isDelimiter(z[A])then
return nil,3
end

local function calculate(F,G)
if G==1 then
return"Squircle"
end
if F==1 then
return B and"SquircleH-TL-TR"or"Squircle-TL-TR"
end
if F==G then
return B and"SquircleH-BL-BR"or"Squircle-BL-BR"
end
return"Square"
end

local F=1
local G=0

for H=1,C do
local J=z[H]
if isDelimiter(J)then
if A>=F and A<=H-1 then
local L=A-F+1
return calculate(L,G)
end
F=H+1
G=0
else
G=G+1
end
end

if A>=F and A<=C then
local H=A-F+1
return calculate(H,G)
end

return nil,4
end

return r end function a.e()

local b={}







function b.New(d,e,f)
local g={
Enabled=e.Enabled or false,
Translations=e.Translations or{},
Prefix=e.Prefix or"loc:",
DefaultLanguage=e.DefaultLanguage or"en"
}

f.Localization=g

return g
end



return b end function a.f()
local b=a.load'd'
local d=b.New
local e=b.Tween

local f={
Size=UDim2.new(0,300,1,-156),
SizeLower=UDim2.new(0,300,1,-56),
UICorner=18,
UIPadding=14,

Holder=nil,
NotificationIndex=0,
Notifications={},
}

function f.Init(g)
local h={
Lower=false,
Holders={},
}

local function createHolder(name,anchor,pos,vAlign,pTop,pBottom)
return d("Frame",{
Name=name,
Position=pos,
AnchorPoint=anchor,
Size=f.Size,
Parent=g,
BackgroundTransparency=1,
},{
d("UIListLayout",{
HorizontalAlignment="Center",
SortOrder="LayoutOrder",
VerticalAlignment=vAlign,
Padding=UDim.new(0,8),
}),
d("UIPadding",{
PaddingTop=UDim.new(0,pTop or 0),
PaddingBottom=UDim.new(0,pBottom or 0),
}),
})
end

h.Holders.TopLeft=createHolder("TopLeft",Vector2.new(0,0),UDim2.new(0,29,0,56),"Top",10,0)
h.Holders.BottomLeft=createHolder("BottomLeft",Vector2.new(0,1),UDim2.new(0,29,1,-29),"Bottom",0,29)
h.Holders.TopRight=createHolder("TopRight",Vector2.new(1,0),UDim2.new(1,-29,0,56),"Top",10,0)
h.Holders.BottomRight=createHolder("BottomRight",Vector2.new(1,1),UDim2.new(1,-29,1,-29),"Bottom",0,29)

h.Frame=h.Holders.BottomRight

function h.SetLower(i)
h.Lower=i
for _,holder in pairs(h.Holders) do
holder.Size=i and f.SizeLower or f.Size
end
end

return h
end

function f.New(g)
local h={
Title=g.Title or"Notification",
Content=g.Content or nil,
Icon=g.Icon or nil,
IconThemed=g.IconThemed,
Background=g.Background,
BackgroundImageTransparency=g.BackgroundImageTransparency,
Duration=g.Duration or 5,
Buttons=g.Buttons or{},
CanClose=g.CanClose~=false,
Position=g.Position or"BottomRight",
UIElements={},
Closed=false,
}

f.NotificationIndex=f.NotificationIndex+1
f.Notifications[f.NotificationIndex]=h

local posStr=string.lower(tostring(h.Position))
local isLeft=string.find(posStr,"left")~=nil or posStr=="tl" or posStr=="lt" or posStr=="bl" or posStr=="lb"
local isTop=string.find(posStr,"top")~=nil or posStr=="tl" or posStr=="lt" or posStr=="tr" or posStr=="rt"

local holderKey=(isTop and"Top"or"Bottom")..(isLeft and"Left"or"Right")
local targetHolder=(g.Holders and g.Holders[holderKey])or g.Holder or(g.Holders and g.Holders.BottomRight)

local i
if h.Icon then
i=b.Image(
h.Icon,
h.Title..":"..h.Icon,
0,
g.Window,
"Notification",
h.IconThemed
)
i.Size=UDim2.new(0,26,0,26)
i.Position=UDim2.new(0,f.UIPadding,0,f.UIPadding)
end

local l
if h.CanClose then
l=d("ImageButton",{
Image=b.Icon"x"[1],
ImageRectSize=b.Icon"x"[2].ImageRectSize,
ImageRectOffset=b.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
Size=UDim2.new(0,16,0,16),
Position=UDim2.new(1,-f.UIPadding,0,f.UIPadding),
AnchorPoint=Vector2.new(1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.4,
},{
d("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})
end

local m=b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(0,0,1,0),
ThemeTag={
ImageTransparency="NotificationDurationTransparency",
ImageColor3="NotificationDuration",
},
})

local p=d("Frame",{
Size=UDim2.new(1,h.Icon and-28-f.UIPadding or 0,1,0),
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
AutomaticSize="Y",
},{
d("UIPadding",{
PaddingTop=UDim.new(0,f.UIPadding),
PaddingLeft=UDim.new(0,f.UIPadding),
PaddingRight=UDim.new(0,f.UIPadding),
PaddingBottom=UDim.new(0,f.UIPadding),
}),
d("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,-30-f.UIPadding,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextSize=18,
ThemeTag={
TextColor3="NotificationTitle",
TextTransparency="NotificationTitleTransparency",
},
Text=h.Title,
FontFace=Font.new(b.Font,Enum.FontWeight.SemiBold),
}),
d("UIListLayout",{
Padding=UDim.new(0,f.UIPadding/3),
}),
})

if h.Content then
d("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextSize=15,
ThemeTag={
TextColor3="NotificationContent",
TextTransparency="NotificationContentTransparency",
},
Text=h.Content,
FontFace=Font.new(b.Font,Enum.FontWeight.Medium),
Parent=p,
})
end

local startX=isLeft and -2 or 2
local startY=isTop and 0 or 1
local anchorY=isTop and 0 or 1

local r=b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(startX,0,startY,0),
AnchorPoint=Vector2.new(0,anchorY),
AutomaticSize="Y",
ImageTransparency=0.05,
ThemeTag={
ImageColor3="Notification",
},
},{
b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Notification2",
ImageTransparency="Notification2Transparency",
},
}),
d("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="DurationFrame",
},{
d("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ClipsDescendants=true,
},{
m,
}),
}),
d("ImageLabel",{
Name="Background",
Image=h.Background,
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
ScaleType="Crop",
ImageTransparency=h.BackgroundImageTransparency,
},{
d("UICorner",{
CornerRadius=UDim.new(0,f.UICorner),
}),
}),
p,
i,
l,
})

local u=d("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
Parent=targetHolder,
},{
r,
})

local n=b.NewRoundFrame(f.UICorner,"Squircle",{
	Name="HoverLight",
	Size=UDim2.new(1,0,1,0),
	ImageTransparency=1,
	Active=false,
	ZIndex=5,
	ThemeTag={ImageColor3="Text"},
},{
	d("UIGradient",{
		Name="HoverGradient",
		Color=ColorSequence.new{
			ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
			ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
			ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
		},
		Transparency=NumberSequence.new{
			NumberSequenceKeypoint.new(0,1),
			NumberSequenceKeypoint.new(0.25,0.9),
			NumberSequenceKeypoint.new(0.5,0.3),
			NumberSequenceKeypoint.new(0.75,0.9),
			NumberSequenceKeypoint.new(1,1),
		},
	}),
})
n.Parent=r

local function UpdateLight(x)
	n.HoverGradient.Offset=Vector2.new(
		math.clamp((x-r.AbsolutePosition.X)/math.max(r.AbsoluteSize.X,1),0,1)-0.5,
		0
	)
end

b.AddSignal(r.MouseEnter,function(x)
	UpdateLight(x)
	e(n,0.12,{ImageTransparency=0.9}):Play()
end)

b.AddSignal(r.MouseMoved,function(x)
	UpdateLight(x)
end)

b.AddSignal(r.MouseLeave,function()
	e(n,0.18,{ImageTransparency=1}):Play()
end)

function h.Close(v)
if not h.Closed then
h.Closed=true
local exitX=isLeft and -2 or 2
e(
u,
0.45,
{Size=UDim2.new(1,0,0,-8)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
e(r,0.55,{Position=UDim2.new(exitX,0,startY,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
task.wait(0.45)
u:Destroy()
end
end

task.spawn(function()
task.wait()
e(
u,
0.45,
{Size=UDim2.new(1,0,0,r.AbsoluteSize.Y)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
e(r,0.45,{Position=UDim2.new(0,0,startY,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if h.Duration then
m.Size=UDim2.new(0,r.DurationFrame.AbsoluteSize.X,1,0)
e(
r.DurationFrame.Frame,
h.Duration,
{Size=UDim2.new(0,0,1,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut
):Play()
task.wait(h.Duration)
h:Close()
end
end)

if l then
b.AddSignal(l.TextButton.MouseButton1Click,function()
h:Close()
end)
end

return h
end

return f end function a.g()












local b=4294967296;local d=b-1;local function c(e,f)local g,h=0,1;while e~=0 or f~=0 do local i,l=e%2,f%2;local m=(i+l)%2;g=g+m*h;e=math.floor(e/2)f=math.floor(f/2)h=h*2 end;return g%b end;local function k(e,f,g,...)local h;if f then e=e%b;f=f%b;h=c(e,f)if g then h=k(h,g,...)end;return h elseif e then return e%b else return 0 end end;local function n(e,f,g,...)local h;if f then e=e%b;f=f%b;h=(e+f-c(e,f))/2;if g then h=n(h,g,...)end;return h elseif e then return e%b else return d end end;local function o(e)return d-e end;local function q(e,f)if f<0 then return lshift(e,-f)end;return math.floor(e%4294967296/2^f)end;local function s(e,f)if f>31 or f<-31 then return 0 end;return q(e%b,f)end;local function lshift(e,f)if f<0 then return s(e,-f)end;return e*2^f%4294967296 end;local function t(e,f)e=e%b;f=f%32;local g=n(e,2^f-1)return s(e,f)+lshift(g,32-f)end;local e={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(f)return string.gsub(f,".",function(g)return string.format("%02x",string.byte(g))end)end;local function y(f,g)local h=""for i=1,g do local l=f%256;h=string.char(l)..h;f=(f-l)/256 end;return h end;local function D(f,g)local h=0;for i=g,g+3 do h=h*256+string.byte(f,i)end;return h end;local function E(f,g)local h=64-(g+9)%64;g=y(8*g,8)f=f.."\128"..string.rep("\0",h)..g;assert(#f%64==0)return f end;local function I(f)f[1]=0x6a09e667;f[2]=0xbb67ae85;f[3]=0x3c6ef372;f[4]=0xa54ff53a;f[5]=0x510e527f;f[6]=0x9b05688c;f[7]=0x1f83d9ab;f[8]=0x5be0cd19;return f end;local function K(f,g,h)local i={}for l=1,16 do i[l]=D(f,g+(l-1)*4)end;for l=17,64 do local m=i[l-15]local p=k(t(m,7),t(m,18),s(m,3))m=i[l-2]i[l]=(i[l-16]+p+i[l-7]+k(t(m,17),t(m,19),s(m,10)))%b end;local l,m,p,r,u,v,x,z=h[1],h[2],h[3],h[4],h[5],h[6],h[7],h[8]for A=1,64 do local B=k(t(l,2),t(l,13),t(l,22))local C=k(n(l,m),n(l,p),n(m,p))local F=(B+C)%b;local G=k(t(u,6),t(u,11),t(u,25))local H=k(n(u,v),n(o(u),x))local J=(z+G+H+e[A]+i[A])%b;z=x;x=v;v=u;u=(r+J)%b;r=p;p=m;m=l;l=(J+F)%b end;h[1]=(h[1]+l)%b;h[2]=(h[2]+m)%b;h[3]=(h[3]+p)%b;h[4]=(h[4]+r)%b;h[5]=(h[5]+u)%b;h[6]=(h[6]+v)%b;h[7]=(h[7]+x)%b;h[8]=(h[8]+z)%b end;local function Z(f)f=E(f,#f)local g=I{}for h=1,#f,64 do K(f,h,g)end;return w(y(g[1],4)..y(g[2],4)..y(g[3],4)..y(g[4],4)..y(g[5],4)..y(g[6],4)..y(g[7],4)..y(g[8],4))end;local f;local g={["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}local h={["/"]="/"}for i,l in pairs(g)do h[l]=i end;local i=function(i)return"\\"..(g[i]or string.format("u%04x",i:byte()))end;local l=function(l)return"null"end;local m=function(m,p)local r={}p=p or{}if p[m]then error"circular reference"end;p[m]=true;if rawget(m,1)~=nil or next(m)==nil then local u=0;for v in pairs(m)do if type(v)~="number"then error"invalid table: mixed or invalid key types"end;u=u+1 end;if u~=#m then error"invalid table: sparse array"end;for v,x in ipairs(m)do table.insert(r,f(x,p))end;p[m]=nil;return"["..table.concat(r,",").."]"else for u,v in pairs(m)do if type(u)~="string"then error"invalid table: mixed or invalid key types"end;table.insert(r,f(u,p)..":"..f(v,p))end;p[m]=nil;return"{"..table.concat(r,",").."}"end end;local p=function(p)return'"'..p:gsub('[%z\1-\31\\"]',i)..'"'end;local r=function(r)if r~=r or r<=-math.huge or r>=math.huge then error("unexpected number value '"..tostring(r).."'")end;return string.format("%.14g",r)end;local u={["nil"]=l,table=m,string=p,number=r,boolean=tostring}f=function(v,x)local z=type(v)local A=u[z]if A then return A(v,x)end;error("unexpected type '"..z.."'")end;local v=function(v)return f(v)end;local x;local z=function(...)local z={}for A=1,select("#",...)do z[select(A,...)]=true end;return z end;local A=z(" ","\t","\r","\n")local B=z(" ","\t","\r","\n","]","}",",")local C=z("\\","/",'"',"b","f","n","r","t","u")local F=z("true","false","null")local G={["true"]=true,["false"]=false,null=nil}local H=function(H,J,L,M)for N=J,#H do if L[H:sub(N,N)]~=M then return N end end;return#H+1 end;local J=function(J,L,M)local N=1;local O=1;for P=1,L-1 do O=O+1;if J:sub(P,P)=="\n"then N=N+1;O=1 end end;error(string.format("%s at line %d col %d",M,N,O))end;local L=function(L)local M=math.floor;if L<=0x7f then return string.char(L)elseif L<=0x7ff then return string.char(M(L/64)+192,L%64+128)elseif L<=0xffff then return string.char(M(L/4096)+224,M(L%4096/64)+128,L%64+128)elseif L<=0x10ffff then return string.char(M(L/262144)+240,M(L%262144/4096)+128,M(L%4096/64)+128,L%64+128)end;error(string.format("invalid unicode codepoint '%x'",L))end;local M=function(M)local N=tonumber(M:sub(1,4),16)local O=tonumber(M:sub(7,10),16)if O then return L((N-0xd800)*0x400+O-0xdc00+0x10000)else return L(N)end end;local N=function(N,O)local P=""local Q=O+1;local R=Q;while Q<=#N do local S=N:byte(Q)if S<32 then J(N,Q,"control character in string")elseif S==92 then P=P..N:sub(R,Q-1)Q=Q+1;local T=N:sub(Q,Q)if T=="u"then local U=N:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",Q+1)or N:match("^%x%x%x%x",Q+1)or J(N,Q-1,"invalid unicode escape in string")P=P..M(U)Q=Q+#U else if not C[T]then J(N,Q-1,"invalid escape char '"..T.."' in string")end;P=P..h[T]end;R=Q+1 elseif S==34 then P=P..N:sub(R,Q-1)return P,Q+1 end;Q=Q+1 end;J(N,O,"expected closing quote for string")end;local O=function(O,P)local Q=H(O,P,B)local R=O:sub(P,Q-1)local S=tonumber(R)if not S then J(O,P,"invalid number '"..R.."'")end;return S,Q end;local P=function(P,Q)local R=H(P,Q,B)local S=P:sub(Q,R-1)if not F[S]then J(P,Q,"invalid literal '"..S.."'")end;return G[S],R end;local Q=function(Q,R)local S={}local T=1;R=R+1;while 1 do local U;R=H(Q,R,A,true)if Q:sub(R,R)=="]"then R=R+1;break end;U,R=x(Q,R)S[T]=U;T=T+1;R=H(Q,R,A,true)local V=Q:sub(R,R)R=R+1;if V=="]"then break end;if V~=","then J(Q,R,"expected ']' or ','")end end;return S,R end;local R=function(R,S)local T={}S=S+1;while 1 do local U,V;S=H(R,S,A,true)if R:sub(S,S)=="}"then S=S+1;break end;if R:sub(S,S)~='"'then J(R,S,"expected string for key")end;U,S=x(R,S)S=H(R,S,A,true)if R:sub(S,S)~=":"then J(R,S,"expected ':' after key")end;S=H(R,S+1,A,true)V,S=x(R,S)T[U]=V;S=H(R,S,A,true)local W=R:sub(S,S)S=S+1;if W=="}"then break end;if W~=","then J(R,S,"expected '}' or ','")end end;return T,S end;local S={['"']=N,["0"]=O,["1"]=O,["2"]=O,["3"]=O,["4"]=O,["5"]=O,["6"]=O,["7"]=O,["8"]=O,["9"]=O,["-"]=O,t=P,f=P,n=P,["["]=Q,["{"]=R}x=function(T,U)local V=T:sub(U,U)local W=S[V]if W then return W(T,U)end;J(T,U,"unexpected character '"..V.."'")end;local T=function(T)if type(T)~="string"then error("expected argument of type string, got "..type(T))end;local U,V=x(T,H(T,1,A,true))V=H(T,V,A,true)if V<=#T then J(T,V,"trailing garbage")end;return U end;
local U,V,W=v,T,Z;





local X={}

local Y=(cloneref or clonereference or function(Y)return Y end)


function X.New(_,aa)

local ab=_;
local ac=aa;
local ad=true;


local ae=function(ae)end;


repeat task.wait(1)until game:IsLoaded();


local af=false;
local ag,ah,ai,aj,ak,al,am,an,ao=setclipboard or toclipboard,request or http_request or syn_request,string.char,tostring,string.sub,os.time,math.random,math.floor,gethwid or function()return Y(game:GetService"Players").LocalPlayer.UserId end
local ap,aq="",0;


local ar="https://api.platoboost.app";
local as=ah{
Url=ar.."/public/connectivity",
Method="GET"
};
if as.StatusCode~=200 and as.StatusCode~=429 then
ar="https://api.platoboost.net";
end


function cacheLink()
if aq+(600)<al()then
local at=ah{
Url=ar.."/public/start",
Method="POST",
Body=U{
service=ab,
identifier=W(ao())
},
Headers={
["Content-Type"]="application/json",
["User-Agent"]="Roblox/Exploit"
}
};

if at.StatusCode==200 then
local au=V(at.Body);

if au.success==true then
ap=au.data.url;
aq=al();
return true,ap
else
ae(au.message);
return false,au.message
end
elseif at.StatusCode==429 then
local au="you are being rate limited, please wait 20 seconds and try again.";
ae(au);
return false,au
end

local au="Failed to cache link.";
ae(au);
return false,au
else
return true,ap
end
end

cacheLink();


local at=function()
local at=""
for au=1,16 do
at=at..ai(an(am()*(26))+97)
end
return at
end


for au=1,5 do
local av=at();
task.wait(0.2)
if at()==av then
local aw="platoboost nonce error.";
ae(aw);
error(aw);
end
end


local au=function()
local au,av=cacheLink();

if au then
ag(av);
end
end


local av=function(av)
local aw=at();
local ax=ar.."/public/redeem/"..aj(ab);

local ay={
identifier=W(ao()),
key=av
}

if ad then
ay.nonce=aw;
end

local az=ah{
Url=ax,
Method="POST",
Body=U(ay),
Headers={
["Content-Type"]="application/json"
}
};

if az.StatusCode==200 then
local aA=V(az.Body);

if aA.success==true then
if aA.data.valid==true then
if ad then
if aA.data.hash==W("true".."-"..aw.."-"..ac)then
return true
else
ae"failed to verify integrity.";
return false
end
else
return true
end
else
ae"key is invalid.";
return false
end
else
if ak(aA.message,1,27)=="unique constraint violation"then
ae"you already have an active key, please wait for it to expire before redeeming it.";
return false
else
ae(aA.message);
return false
end
end
elseif az.StatusCode==429 then
ae"you are being rate limited, please wait 20 seconds and try again.";
return false
else
ae"server returned an invalid status code, please try again later.";
return false
end
end


local aw=function(aw)
if af==true then
return false,("A request is already being sent, please slow down.")
else
af=true;
end

local ax=at();
local ay=ar.."/public/whitelist/"..aj(ab).."?identifier="..W(ao()).."&key="..aw;

if ad then
ay=ay.."&nonce="..ax;
end

local az=ah{
Url=ay,
Method="GET",
};

af=false;

if az.StatusCode==200 then
local aA=V(az.Body);

if aA.success==true then
if aA.data.valid==true then
if ad then
if aA.data.hash==W("true".."-"..ax.."-"..ac)then
return true,""
else
return false,("failed to verify integrity.")
end
else
return true
end
else
if ak(aw,1,4)=="KEY_"then
return true,av(aw)
else
return false,("Key is invalid.")
end
end
else
return false,(aA.message)
end
elseif az.StatusCode==429 then
return false,("You are being rate limited, please wait 20 seconds and try again.")
else
return false,("Server returned an invalid status code, please try again later.")
end
end


local ax=function(ax)
local ay=at();
local az=ar.."/public/flag/"..aj(ab).."?name="..ax;

if ad then
az=az.."&nonce="..ay;
end

local aA=ah{
Url=az,
Method="GET",
};

if aA.StatusCode==200 then
local aB=V(aA.Body);

if aB.success==true then
if ad then
if aB.data.hash==W(aj(aB.data.value).."-"..ay.."-"..ac)then
return aB.data.value
else
ae"failed to verify integrity.";
return nil
end
else
return aB.data.value
end
else
ae(aB.message);
return nil
end
else
return nil
end
end


return{
Verify=aw,
GetFlag=ax,
Copy=au,
}
end


return X end function a.h()






local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ab=aa(game:GetService"HttpService")
local ac={}

function ac.New(ad)
local ae=gethwid or function()
return aa(game:GetService"Players").LocalPlayer.UserId
end
local af,ag=request or http_request or syn_request,setclipboard or toclipboard

function ValidateKey(ah)
local ai="https://api.pandauth.com/api/v1/keys/validate"

local aj={
ServiceID=ad,
HWID=tostring(ae()),
Key=tostring(ah),
}

local ak=ab:JSONEncode(aj)
local al,am=pcall(function()
return af{
Url=ai,
Method="POST",
Headers={
["User-Agent"]="Roblox/Exploit",
["Content-Type"]="application/json",
},
Body=ak,
}
end)

if al and am then
if am.Success then
local an,ao=pcall(function()
return ab:JSONDecode(am.Body)
end)

if an and ao then
if ao.Authenticated_Status and ao.Authenticated_Status=="Success"then
return true,"Authenticated"
else
local ap=ao.Note or"Unknown reason"
return false,"Authentication failed: "..ap
end
else
return false,"JSON decode error"
end
else
warn(
" HTTP request was not successful. Code: "
..tostring(am.StatusCode)
.." Message: "
..am.StatusMessage
)
return false,"HTTP request failed: "..am.StatusMessage
end
else
return false,"Request pcall error"
end
end

function GetKeyLink()
return"https://new.pandadevelopment.net/getkey/"..tostring(ad).."?hwid="..tostring(ae())
end

function CopyLink()
return ag(GetKeyLink())
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return ac end function a.i()







local aa={}

function aa.New(ab,ac)
local ad="https://sdkapi-public.luarmor.net/library.lua"

local ae=loadstring(game.HttpGet and game:HttpGet(ad)or HttpService:GetAsync(ad))()
local af=setclipboard or toclipboard

ae.script_id=ab

function ValidateKey(ag)
local ah=ae.check_key(ag)


if ah.code=="KEY_VALID"then
return true,"Whitelisted!"
elseif ah.code=="KEY_HWID_LOCKED"then
return false,"Key linked to a different HWID. Please reset it using our bot"
elseif ah.code=="KEY_INCORRECT"then
return false,"Key is wrong or deleted!"
else
return false,"Key check failed:"..ah.message.." Code: "..ah.code
end
end

function CopyLink()
af(tostring(ac))
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return aa end function a.j()









local aa={}

function aa.New(ab,ac,ad)
JunkieProtected.API_KEY=ac
JunkieProtected.PROVIDER=ad
JunkieProtected.SERVICE_ID=ab

local function ValidateKey(ae)
if not ae or ae==""then
print"No key provided!"

return false,"No key provided. Please get a key."
end

local af=JunkieProtected.IsKeylessMode()
if af and af.keyless_mode then
print"Keyless mode enabled. Starting script..."
return true,"Keyless mode enabled. Starting script..."
end

local ag=JunkieProtected.ValidateKey{Key=ae}
if ag=="valid"then
print"Key is valid! Starting script..."
load()
if _G.JD_IsPremium then
print"Premium user detected!"
else
print"Standard user"
end

return true,"Key is valid!"
else
local ah=JunkieProtected.GetKeyLink()
print"Invalid key!"

return false,"Invalid key. Get one from:"..ah
end
end

local function copyLink()
local ae=JunkieProtected.GetKeyLink()

if setclipboard then
setclipboard(ae)
end
end
return{
Verify=ValidateKey,
Copy=copyLink
}
end

return aa end function a.k()



return{
platoboost={
Name="Platoboost",
Icon="rbxassetid://75920162824531",
Args={"ServiceId","Secret"},

New=a.load'g'.New
},
pandadevelopment={
Name="Panda Development",
Icon="panda",
Args={"ServiceId"},

New=a.load'h'.New
},
luarmor={
Name="Luarmor",
Icon="rbxassetid://130918283130165",
Args={"ScriptId","Discord"},

New=a.load'i'.New
},
junkiedevelopment={
Name="Junkie Development",
Icon="rbxassetid://106310347705078",
Args={"ServiceId","ApiKey","Provider"},

New=a.load'j'.New
},


}end function a.l()



return[[
{
    "name": "windui",
    "version": "1.6.65",
    "main": "./dist/main.lua",
    "repository": "https://github.com/Footagesus/WindUI",
    "discord": "https://discord.gg/ftgs-development-hub-1300692552005189632",
    "author": "Footagesus",
    "description": "Roblox UI Library for scripts",
    "license": "MIT",
    "scripts": {
        "dev": "bash build/build.sh dev $INPUT_FILE",
        "build": "bash build/build.sh build $INPUT_FILE",
        "live": "python3 -m http.server 8642",
        "watch": "chokidar . -i 'node_modules' -i 'dist' -i 'build' -c 'npm run dev --'",
        "live-build": "concurrently \"npm run live\" \"npm run watch --\"",
        "example-live-build": "INPUT_FILE=main_example.lua npm run live-build",
        "updater": "python3 updater/main.py"
    },
    "keywords": [
        "ui-library",
        "ui-design",
        "script",
        "script-hub",
        "exploiting"
    ],
    "devDependencies": {
        "chokidar-cli": "^3.0.0",
        "concurrently": "^9.2.0"
    }
}
]]end function a.m()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al)
ah=ah or"Primary"
local am=al or(not ak and 10 or 999)
local an
if af and af~=""then
an=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=ah=="White"and 0.4 or 0,
ThemeTag={
ImageColor3=ah~="White"and"Icon"or nil,
},
})
end

local ao=ac("TextButton",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=ai,
BackgroundTransparency=1,
},{
ab.NewRoundFrame(am,"Squircle",{
ThemeTag={
ImageColor3=ah~="White"and"Button"or nil,
},
ImageColor3=ah=="White"and Color3.new(1,1,1)or nil,
Size=UDim2.new(1,0,1,0),
Name="Squircle",
ImageTransparency=ah=="Primary"and 0 or ah=="White"and 0 or 0.9,
}),

ab.NewRoundFrame(am,"Squircle",{



ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(1,0,1,0),
Name="Special",
ImageTransparency=ah=="Secondary"and 0.95 or 1,
}),

ab.NewRoundFrame(am,"Shadow-sm",{



ImageColor3=Color3.new(0,0,0),
Size=UDim2.new(1,3,1,3),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Shadow",

ImageTransparency=1,
Visible=not ak,
}),

ab.NewRoundFrame(am,"SquircleGlass",{
ThemeTag={
ImageColor3="White",
},
Size=UDim2.new(1,1,1,1),

ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Outline",
},{













}),

ab.NewRoundFrame(am,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3=ah~="White"and"Text"or nil,
},
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=1,
},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
an,
ac("TextLabel",{
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ae or"Button",
ThemeTag={
TextColor3=(ah~="Primary"and ah~="White")and"Text",
},
TextColor3=ah=="Primary"and Color3.new(1,1,1)
or ah=="White"and Color3.new(0,0,0)
or nil,
AutomaticSize="XY",
TextSize=18,
}),
}),
})

ab.AddSignal(ao.MouseEnter,function()
ad(ao.Frame,0.047,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(ao.MouseLeave,function()
ad(ao.Frame,0.047,{ImageTransparency=1}):Play()
end)
ab.AddSignal(ao.MouseButton1Click,function()
if aj then
aj:Close()()
end
if ag then
ab.SafeCallback(ag)
end
end)

return ao
end

return aa end function a.n()

local aa={}

local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al,am)
ah=ah or"Input"
local an=ak or 10
local ao
if af and af~=""then
ao=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local ap=ah=="Textarea"

local aq=ac("TextBox",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,ao and-29 or 0,1,0),
PlaceholderText=ae,
ClearTextOnFocus=al or false,
ClipsDescendants=true,
TextWrapped=ap,
MultiLine=ap,
TextXAlignment="Left",
TextYAlignment=ah~="Textarea"and"Center"or"Top",

ThemeTag={
PlaceholderColor3="PlaceholderText",
TextColor3="Text",
},
})

local ar=ac("Frame",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(an,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not am and ab.NewRoundFrame(an-1,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=0.8,
})or nil,
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
ac("UIPadding",{
PaddingTop=UDim.new(0,ah~="Textarea"and 0 or 12),
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
PaddingBottom=UDim.new(0,ah~="Textarea"and 0 or 12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment=ah~="Textarea"and"Center"or"Top",
HorizontalAlignment="Left",
}),
ao,
aq,
}),
}),
})










if aj then
ab.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
else
ab.AddSignal(aq.FocusLost,function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
end

return ar
end

return aa end function a.o()
local aa=a.load'd'
local ab=aa.New
local ac=aa.Tween

local ad={
Holder=nil,
Parent=nil,
}

function ad.Create(ae,af,ag,ah,ai)
local aj={
UICorner=28,
UIPadding=12,
Window=ag,
WindUI=ah,
UIElements={},
_isClosing=false,
}

if ae then
aj.UIPadding=0
aj.UICorner=26
end

af=af or"Dialog"

if not ae then
aj.UIElements.FullScreen=ab("Frame",{
ZIndex=999,
BackgroundTransparency=1,
BackgroundColor3=Color3.fromHex"#000000",
Size=UDim2.new(1,0,1,0),
Active=true,
Visible=false,
Parent=ad.Parent or(ag and ag.UIElements and ag.UIElements.Main and ag.UIElements.Main.Main),
},{
ab("UICorner",{
CornerRadius=UDim.new(0,ag and ag.UICorner or 16),
}),
})
end

aj.UIElements.Main=ab("CanvasGroup",{
Size=UDim2.new(0,280,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
GroupTransparency=1,
Visible=true,
ZIndex=99999,
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,aj.UIPadding),
PaddingLeft=UDim.new(0,aj.UIPadding),
PaddingRight=UDim.new(0,aj.UIPadding),
PaddingBottom=UDim.new(0,aj.UIPadding+8),
}),
})

local function refreshCanvasHeight()
    task.defer(function()
        if aj.UIElements.Main and aj.UIElements.Main.Parent then
            local layout = aj.UIElements.Main:FindFirstChildOfClass("UIListLayout")
            if layout then
                local contentH = layout.AbsoluteContentSize.Y
                if contentH > 0 then
                    aj.UIElements.Main.Size = UDim2.new(0, 280, 0, contentH + (aj.UIPadding * 2) + 8)
                end
            end
        end
    end)
end
aa.AddSignal(aj.UIElements.Main.ChildAdded, refreshCanvasHeight)

local cardScale=ab("UIScale",{
Scale=0.92,
})

aj.UIElements.MainContainer=aa.NewRoundFrame(aj.UICorner,"Squircle",{
Visible=false,
ImageTransparency=1,
Parent=ai or aj.UIElements.FullScreen,
Position=UDim2.new(0.5,0,0.5,18),
AnchorPoint=Vector2.new(0.5,0.5),
AutomaticSize="XY",
ThemeTag={
ImageColor3=af.."Background",
ImageTransparency=af.."BackgroundTransparency",
},
ZIndex=9999,
},{
cardScale,
aj.UIElements.Main,
})

function aj.Open(ak)
aj._isClosing=false

if not ae and aj.UIElements.FullScreen then
aj.UIElements.FullScreen.Visible=true
aj.UIElements.FullScreen.Active=true
ac(aj.UIElements.FullScreen,0.35,{BackgroundTransparency=0.65},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()
end

aj.UIElements.MainContainer.Visible=true
aj.UIElements.MainContainer.Position=UDim2.new(0.5,0,0.5,18)
aj.UIElements.MainContainer.ImageTransparency=1
aj.UIElements.Main.GroupTransparency=1
cardScale.Scale=0.92

ac(aj.UIElements.MainContainer,0.42,{
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=0,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

ac(aj.UIElements.Main,0.35,{
GroupTransparency=0,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

ac(cardScale,0.42,{
Scale=1.0,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()
end

function aj.Close(ak)
if aj._isClosing then return function()end end
aj._isClosing=true

if not ae and aj.UIElements.FullScreen then
ac(aj.UIElements.FullScreen,0.28,{BackgroundTransparency=1},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()
aj.UIElements.FullScreen.Active=false
end

ac(aj.UIElements.MainContainer,0.28,{
Position=UDim2.new(0.5,0,0.5,14),
ImageTransparency=1,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

ac(aj.UIElements.Main,0.25,{
GroupTransparency=1,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

ac(cardScale,0.28,{
Scale=0.92,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

task.delay(0.3,function()
if aj.UIElements.MainContainer then
pcall(function()aj.UIElements.MainContainer:Destroy()end)
end
if aj.UIElements.FullScreen then
pcall(function()aj.UIElements.FullScreen:Destroy()end)
end
end)

return function()end
end

return aj
end

return ad end function a.p()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

local ae=a.load'm'.New
local af=a.load'n'.New

function aa.new(ag,ah,ai,aj)
local ak=a.load'o'
local al=ak.Create(true,"Popup",ag.Window,ag.WindUI,ag.WindUI.ScreenGui.KeySystem)

local am={}

local an

local ao=(ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Width)or 200

local ap=430
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
ap=430+(ao/2)
end

al.UIElements.Main.AutomaticSize="Y"
al.UIElements.Main.Size=UDim2.new(0,ap,0,0)

local aq

if ag.Icon then
aq=
ab.Image(ag.Icon,ag.Title..":"..ag.Icon,0,"Temp","KeySystem",ag.IconThemed)
aq.Size=UDim2.new(0,24,0,24)
aq.LayoutOrder=-1
end

local ar=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text=ag.KeySystem.Title or ag.Title,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="Text",
},
TextSize=20,
})

local as=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text="Key System",
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),
TextTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
TextSize=16,
})

local at=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aq,
ar,
})

local au=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{





at,
as,
})

local av=af("Enter Key","key",nil,"Input",function(av)
an=av
end)

local aw
if ag.KeySystem.Note and ag.KeySystem.Note~=""then
aw=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.KeySystem.Note,
TextSize=18,
TextTransparency=0.4,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local ax=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
}),
}),
})

local ay
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
local az
if ag.KeySystem.Thumbnail.Title then
az=ac("TextLabel",{
Text=ag.KeySystem.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ay=ac("ImageLabel",{
Image=ag.KeySystem.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,ao,1,-12),
Position=UDim2.new(0,6,0,6),
Parent=al.UIElements.Main,
ScaleType="Crop",
},{
az,
ac("UICorner",{
CornerRadius=UDim.new(0,20),
}),
})
end

ac("Frame",{

Size=UDim2.new(1,ay and-ao or 0,1,0),
Position=UDim2.new(0,ay and ao or 0,0,0),
BackgroundTransparency=1,
Parent=al.UIElements.Main,
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
au,
aw,
av,
ax,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
}),
}),
})





local az=ae("Exit","log-out",function()
al:Close()()
end,"Tertiary",ax.Frame)

if ay then
az.Parent=ay
az.Size=UDim2.new(0,0,0,42)
az.Position=UDim2.new(0,10,1,-10)
az.AnchorPoint=Vector2.new(0,1)
end

if ag.KeySystem.URL then
ae("Get key","key",function()
setclipboard(ag.KeySystem.URL)
end,"Secondary",ax.Frame)
end

if ag.KeySystem.API then








local aA=240
local aB=false
local b=ae("Get key","key",nil,"Secondary",ax.Frame)

local d=ab.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,1,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
})

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=b.Frame,
},{
d,
ac("UIPadding",{
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
}),
})

local f=ab.Image("chevron-down","chevron-down",0,"Temp","KeySystem",true)

f.Size=UDim2.new(1,0,1,0)

ac("Frame",{
Size=UDim2.new(0,21,0,21),
Parent=b.Frame,
BackgroundTransparency=1,
},{
f,
})

local g=ab.NewRoundFrame(15,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Background",
},
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,5),
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
}),
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
}),
})

local h=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,aA,0,0),
ClipsDescendants=true,
AnchorPoint=Vector2.new(1,0),
Parent=b,
Position=UDim2.new(1,0,1,15),
},{
g,
})

ac("TextLabel",{
Text="Select Service",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
Parent=g,
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
})

for i,l in next,ag.KeySystem.API do
local m=ag.WindUI.Services[l.Type]
if m then
local p={}
for r,u in next,m.Args do
table.insert(p,l[u])
end

local r=m.New(table.unpack(p))
r.Type=l.Type
table.insert(am,r)

local u=ab.Image(
l.Icon or m.Icon or Icons[l.Type]or"user",
l.Icon or m.Icon or Icons[l.Type]or"user",
0,
"Temp",
"KeySystem",
true
)
u.Size=UDim2.new(0,24,0,24)

local v=ab.NewRoundFrame(10,"Squircle",{
Size=UDim2.new(1,0,0,0),
ThemeTag={ImageColor3="Text"},
ImageTransparency=1,
Parent=g,
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,10),
VerticalAlignment="Center",
}),
u,
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,-34,0,0),
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
HorizontalAlignment="Center",
}),
ac("TextLabel",{
Text=l.Title or m.Name,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.05,
TextSize=18,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
}),
ac("TextLabel",{
Text=l.Desc or"",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
Visible=l.Desc and true or false,
TextXAlignment="Left",
}),
}),
},true)

ab.AddSignal(v.MouseEnter,function()
ad(v,0.08,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(v.InputEnded,function()
ad(v,0.08,{ImageTransparency=1}):Play()
end)
ab.AddSignal(v.MouseButton1Click,function()
r.Copy()
ag.WindUI:Notify{
Title="Key System",
Content="Key link copied to clipboard.",
Image="key",
}
end)
end
end

ab.AddSignal(b.MouseButton1Click,function()
if not aB then
ad(
h,
0.3,
{Size=UDim2.new(0,aA,0,g.AbsoluteSize.Y+1)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(f,0.3,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
else
ad(
h,
0.25,
{Size=UDim2.new(0,aA,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(f,0.25,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
aB=not aB
end)
end

local function handleSuccess(aA)
al:Close()()
writefile((ag.Folder or"Temp").."/"..ah..".key",tostring(aA))
task.wait(0.4)
ai(true)
end

local aA=ae("Submit","arrow-right",function()
local aA=tostring(an or"empty")local aB=
ag.Folder or ag.Title

if ag.KeySystem.KeyValidator then
local b=ag.KeySystem.KeyValidator(aA)

if b then
if ag.KeySystem.SaveKey then
handleSuccess(aA)
else
al:Close()()
task.wait(0.4)
ai(true)
end
else
ag.WindUI:Notify{
Title="Key System. Error",
Content="Invalid key.",
Icon="triangle-alert",
}
end
elseif not ag.KeySystem.API then
local b=type(ag.KeySystem.Key)=="table"and table.find(ag.KeySystem.Key,aA)
or ag.KeySystem.Key==aA

if b then
if ag.KeySystem.SaveKey then
handleSuccess(aA)
else
al:Close()()
task.wait(0.4)
ai(true)
end
end
else
local b,d
for f,g in next,am do
local h,i=g.Verify(aA)
if h then
b,d=true,i
break
end
d=i
end

if b then
handleSuccess(aA)
else
ag.WindUI:Notify{
Title="Key System. Error",
Content=d,
Icon="triangle-alert",
}
end
end
end,"Primary",ax)

aA.AnchorPoint=Vector2.new(1,0.5)
aA.Position=UDim2.new(1,0,0.5,0)










al:Open()
end

return aa end function a.q()




local aa=(cloneref or clonereference or function(aa)return aa end)


local function map(ab,ac,ad,ae,af)
return(ab-ac)*(af-ae)/(ad-ac)+ae
end

local function viewportPointToWorld(ab,ac)
local ad=aa(game:GetService"Workspace").CurrentCamera:ScreenPointToRay(ab.X,ab.Y)
return ad.Origin+ad.Direction*ac
end

local function getOffset()
local ab=aa(game:GetService"Workspace").CurrentCamera.ViewportSize.Y
return map(ab,0,2560,8,56)
end

return{viewportPointToWorld,getOffset}end function a.r()



local aa=(cloneref or clonereference or function(aa)return aa end)


local ab=a.load'd'
local ac=ab.New


local ad,ae=unpack(a.load'q')
local af=Instance.new("Folder",aa(game:GetService"Workspace").CurrentCamera)


local function createAcrylic()
local ag=ac("Part",{
Name="Body",
Color=Color3.new(0,0,0),
Material=Enum.Material.Glass,
Size=Vector3.new(1,1,0),
Anchored=true,
CanCollide=false,
Locked=true,
CastShadow=false,
Transparency=0.98,
},{
ac("SpecialMesh",{
MeshType=Enum.MeshType.Brick,
Offset=Vector3.new(0,0,-1E-6),
}),
})

return ag
end


local function createAcrylicBlur(ag)
local ah={}

ag=ag or 0.001
local ai={
topLeft=Vector2.new(),
topRight=Vector2.new(),
bottomRight=Vector2.new(),
}
local aj=createAcrylic()
aj.Parent=af

local function updatePositions(ak,al)
ai.topLeft=al
ai.topRight=al+Vector2.new(ak.X,0)
ai.bottomRight=al+ak
end

local function render()
local ak=aa(game:GetService"Workspace").CurrentCamera
if ak then
ak=ak.CFrame
end
local al=ak
if not al then
al=CFrame.new()
end

local am=al
local an=ai.topLeft
local ao=ai.topRight
local ap=ai.bottomRight

local aq=ad(an,ag)
local ar=ad(ao,ag)
local as=ad(ap,ag)

local at=(ar-aq).Magnitude
local au=(ar-as).Magnitude

aj.CFrame=
CFrame.fromMatrix((aq+as)/2,am.XVector,am.YVector,am.ZVector)
aj.Mesh.Scale=Vector3.new(at,au,0)
end

local function onChange(ak)
local al=ae()
local am=ak.AbsoluteSize-Vector2.new(al,al)
local an=ak.AbsolutePosition+Vector2.new(al/2,al/2)

updatePositions(am,an)
task.spawn(render)
end

local function renderOnChange()
local ak=aa(game:GetService"Workspace").CurrentCamera
if not ak then
return
end

table.insert(ah,ak:GetPropertyChangedSignal"CFrame":Connect(render))
table.insert(ah,ak:GetPropertyChangedSignal"ViewportSize":Connect(render))
table.insert(ah,ak:GetPropertyChangedSignal"FieldOfView":Connect(render))
task.spawn(render)
end

aj.Destroying:Connect(function()
for ak,al in ah do
pcall(function()
al:Disconnect()
end)
end
end)

renderOnChange()

return onChange,aj
end

return function(ag)
local ah={}
local ai,aj=createAcrylicBlur(ag)

local ak=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
})

ab.AddSignal(ak:GetPropertyChangedSignal"AbsolutePosition",function()
ai(ak)
end)

ab.AddSignal(ak:GetPropertyChangedSignal"AbsoluteSize",function()
ai(ak)
end)

ah.AddParent=function(al)
ab.AddSignal(al:GetPropertyChangedSignal"Visible",function()

end)
end

ah.SetVisibility=function(al)
aj.Transparency=al and 0.98 or 1
end

ah.Frame=ak
ah.Model=aj

return ah
end end function a.s()


local aa=a.load'd'
local ab=a.load'r'

local ac=aa.New

return function(ad)
local ae={}

ae.Frame=ac("Frame",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,
},{












ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Name="Background",
ThemeTag={
BackgroundColor3="AcrylicMain",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{










}),

ac("ImageLabel",{
Image="rbxassetid://9968344105",
ImageTransparency=0.98,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("ImageLabel",{
Image="rbxassetid://9968344227",
ImageTransparency=0.9,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
ThemeTag={
ImageTransparency="AcrylicNoise",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
ZIndex=2,
},{










}),
})


local af

task.wait()
if ad.UseAcrylic then
af=ab()

af.Frame.Parent=ae.Frame
ae.Model=af.Model
ae.AddParent=af.AddParent
ae.SetVisibility=af.SetVisibility
end

return ae,af
end end function a.t()



local aa=(cloneref or clonereference or function(aa)return aa end)


local ab={
AcrylicBlur=a.load'r',

AcrylicPaint=a.load's',
}

function ab.init()
local ac=Instance.new"DepthOfFieldEffect"
ac.FarIntensity=0
ac.InFocusRadius=0.1
ac.NearIntensity=1

local ad={}

function ab.Enable()
for ae,af in pairs(ad)do
af.Enabled=false
end
ac.Parent=aa(game:GetService"Lighting")
end

function ab.Disable()
for ae,af in pairs(ad)do
af.Enabled=af.enabled
end
ac.Parent=nil
end

local function registerDefaults()
local function register(ae)
if ae:IsA"DepthOfFieldEffect"then
ad[ae]={enabled=ae.Enabled}
end
end

for ae,af in pairs(aa(game:GetService"Lighting"):GetChildren())do
register(af)
end

if aa(game:GetService"Workspace").CurrentCamera then
for ae,af in pairs(aa(game:GetService"Workspace").CurrentCamera:GetChildren())do
register(af)
end
end
end

registerDefaults()
ab.Enable()
end

return ab end function a.u()

local aa={}

local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween


function aa.new(ae,af)
local ag={
Title=ae.Title or"Dialog",
Content=ae.Content,
Icon=ae.Icon,
IconThemed=ae.IconThemed,
Thumbnail=ae.Thumbnail,
Buttons=ae.Buttons,

IconSize=22,
}

local ah=a.load'o'
local ai=ah.Create(true,"Popup",ae.WindUI.Window,ae.WindUI,af)

local aj=200

local ak=430
if ag.Thumbnail and ag.Thumbnail.Image then
ak=430+(aj/2)
end

ai.UIElements.Main.AutomaticSize="Y"
ai.UIElements.Main.Size=UDim2.new(0,ak,0,0)



local al

if ag.Icon then
al=ab.Image(
ag.Icon,
ag.Title..":"..ag.Icon,
0,
ae.WindUI.Window,
"Popup",
true,
ae.IconThemed,
"PopupIcon"
)
al.Size=UDim2.new(0,ag.IconSize,0,ag.IconSize)
al.LayoutOrder=-1
end


local am=ac("TextLabel",{
AutomaticSize="Y",
BackgroundTransparency=1,
Text=ag.Title,
TextXAlignment="Left",
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="PopupTitle",
},
TextSize=20,
TextWrapped=true,
Size=UDim2.new(1,al and-ag.IconSize-14 or 0,0,0)
})

local an=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),
al,am
})

local ao=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{





an,
})

local ap
if ag.Content and ag.Content~=""then
ap=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.Content,
TextSize=18,
TextTransparency=.2,
ThemeTag={
TextColor3="PopupContent",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local aq=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
HorizontalAlignment="Right"
})
})

local ar
if ag.Thumbnail and ag.Thumbnail.Image then
local as
if ag.Thumbnail.Title then
as=ac("TextLabel",{
Text=ag.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ar=ac("ImageLabel",{
Image=ag.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,aj,1,0),
Parent=ai.UIElements.Main,
ScaleType="Crop"
},{
as,
ac("UICorner",{
CornerRadius=UDim.new(0,0),
})
})
end

ac("Frame",{

Size=UDim2.new(1,ar and-aj or 0,1,0),
Position=UDim2.new(0,ar and aj or 0,0,0),
BackgroundTransparency=1,
Parent=ai.UIElements.Main
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
ao,
ap,
aq,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
})
}),
})

local as=a.load'm'.New

for at,au in next,ag.Buttons do
as(au.Title,au.Icon,au.Callback,au.Variant,aq,ai)
end

ai:Open()


return ag
end

return aa end function a.v()
return function(aa,ab)
return {
Dark={
Name="Dark",

Accent=Color3.fromHex"#18181b",
Dialog=Color3.fromHex"#1a1a1a",
Outline=Color3.fromHex"#FFFFFF",
Text=Color3.fromHex"#FFFFFF",
Placeholder=Color3.fromHex"#a1a1a1",
Background=Color3.fromHex"#101010",
Button=Color3.fromHex"#52525b",
Icon=Color3.fromHex"#a1a1aa",
Toggle=Color3.fromHex"#33C759",
Slider=Color3.fromHex"#0091FF",
Checkbox=Color3.fromHex"#0091FF",

PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,

SliderIcon=Color3.fromHex"#908F95",
Primary=Color3.fromHex"#0091FF",


LabelBackground=Color3.fromHex"#000000",
LabelBackgroundTransparency=0.83,

ElementBackground=Color3.fromHex"#2A2A2C",
ElementBackgroundTransparency=0,
},

Light={
Name="Light",

Accent=Color3.fromHex"#efefef",
Dialog=Color3.fromHex"#f4f4f5",
Outline=Color3.fromHex"#ffffff",
Text=Color3.fromHex"#000000",
Placeholder=Color3.fromHex"#555555",
Background=Color3.fromHex"#FFFFFF",
Button=Color3.fromHex"#18181b",
Icon=Color3.fromHex"#52525b",
Toggle=Color3.fromHex"#33C759",
Slider=Color3.fromHex"#0091FF",
Checkbox=Color3.fromHex"#0091FF",

DropdownTabBackground=Color3.fromHex"#bebebe",
DropdownBackground=Color3.fromHex"#ffffff",

TabBackground=Color3.fromHex"#ffffff",
TabBackgroundHover=Color3.fromHex"#f3f3f3",
TabBackgroundHoverTransparency=0,
TabBackgroundActive=Color3.fromHex"#efefef",
TabBackgroundActiveTransparency=0,

PanelBackground=Color3.fromHex"#efefef",
PanelBackgroundTransparency=0,

LabelBackground=Color3.fromHex"#efefef",
LabelBackgroundTransparency=0,

ElementBackground=Color3.fromHex"#ffffff",
ElementBackgroundTransparency=0,
},

Rose={
Name="Rose",

Accent=Color3.fromHex"#be185d",
Dialog=Color3.fromHex"#4c0519",

Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#d67aa6",
Background=Color3.fromHex"#1f0308",
Button=Color3.fromHex"#e95f74",
Icon=Color3.fromHex"#fb7185",

ElementBackground=Color3.fromHex"#381E23",
ElementBackgroundTransparency=0,
},

Plant={
Name="Plant",

Accent=Color3.fromHex"#166534",
Dialog=Color3.fromHex"#052e16",

Text=Color3.fromHex"#f0fdf4",
Placeholder=Color3.fromHex"#4fbf7a",
Background=Color3.fromHex"#0a1b0f",
Button=Color3.fromHex"#16a34a",
Icon=Color3.fromHex"#4ade80",

ElementBackground=Color3.fromHex"#28342A",
ElementBackgroundTransparency=0,
},

Red={
Name="Red",

Accent=Color3.fromHex"#991b1b",
Dialog=Color3.fromHex"#450a0a",

Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#d95353",
Background=Color3.fromHex"#1c0606",
Button=Color3.fromHex"#dc2626",
Icon=Color3.fromHex"#ef4444",

ElementBackground=Color3.fromHex"#322221",
ElementBackgroundTransparency=0,
},

Indigo={
Name="Indigo",

Accent=Color3.fromHex"#3730a3",
Dialog=Color3.fromHex"#1e1b4b",

Text=Color3.fromHex"#f1f5f9",
Placeholder=Color3.fromHex"#7078d9",
Background=Color3.fromHex"#0f0a2e",
Button=Color3.fromHex"#4f46e5",
Icon=Color3.fromHex"#6366f1",

ElementBackground=Color3.fromHex"#282543",
ElementBackgroundTransparency=0,
},

Sky={
Name="Sky",

Accent=Color3.fromHex"#00d4ff",
Dialog=Color3.fromHex"#0a4d66",

Text=Color3.fromHex"#e6f7ff",
Placeholder=Color3.fromHex"#66b3cc",
Background=Color3.fromHex"#051a26",
Button=Color3.fromHex"#00a8cc",
Icon=Color3.fromHex"#2db8d9",

Toggle=Color3.fromHex"#00d9d9",
Slider=Color3.fromHex"#00d4ff",
Checkbox=Color3.fromHex"#00d4ff",

PanelBackground=Color3.fromHex"#0d3a47",
PanelBackgroundTransparency=0.8,

ElementBackground=Color3.fromHex"#172E3B",
ElementBackgroundTransparency=0,
},

Violet={
Name="Violet",

Accent=Color3.fromHex"#6d28d9",
Dialog=Color3.fromHex"#3c1361",

Text=Color3.fromHex"#faf5ff",
Placeholder=Color3.fromHex"#8f7ee0",
Background=Color3.fromHex"#1e0a3e",
Button=Color3.fromHex"#7c3aed",
Icon=Color3.fromHex"#8b5cf6",

ElementBackground=Color3.fromHex"#342650",
ElementBackgroundTransparency=0,
},

Amber={
Name="Amber",

Accent=aa:Gradient({
["0"]={Color=Color3.fromHex"#b45309",Transparency=0},
["100"]={Color=Color3.fromHex"#d97706",Transparency=0},
},{Rotation=45}),

Dialog=aa:Gradient({
["0"]={Color=Color3.fromHex"#451a03",Transparency=0},
["100"]={Color=Color3.fromHex"#6b2e05",Transparency=0},
},{Rotation=90}),

Text=aa:Gradient({
["0"]={Color=Color3.fromHex"#fffbeb",Transparency=0},
["100"]={Color=Color3.fromHex"#fff7ed",Transparency=0},
},{Rotation=45}),

Placeholder=aa:Gradient({
["0"]={Color=Color3.fromHex"#d1a326",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),

Background=aa:Gradient({
["0"]={Color=Color3.fromHex"#1c1003",Transparency=0},
["100"]={Color=Color3.fromHex"#3f210d",Transparency=0},
},{Rotation=90}),

Button=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),

Icon=Color3.fromHex"#f59e0b",

Toggle=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),

Slider=Color3.fromHex"#d97706",

Checkbox=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),

PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,

ElementBackground=Color3.fromHex"#3A2E22",
ElementBackgroundTransparency=0,
},

Emerald={
Name="Emerald",

Accent=Color3.fromHex"#047857",
Dialog=Color3.fromHex"#022c22",

Text=Color3.fromHex"#ecfdf5",
Placeholder=Color3.fromHex"#3fbf8f",
Background=Color3.fromHex"#011411",
Button=Color3.fromHex"#059669",
Icon=Color3.fromHex"#10b981",

ElementBackground=Color3.fromHex"#202E2A",
ElementBackgroundTransparency=0,
},

Midnight={
Name="Midnight",

Accent=Color3.fromHex"#1e3a8a",
Dialog=Color3.fromHex"#0c1e42",

Text=Color3.fromHex"#dbeafe",
Placeholder=Color3.fromHex"#2f74d1",
Background=Color3.fromHex"#0a0f1e",
Button=Color3.fromHex"#2563eb",
Primary=Color3.fromHex"#2563eb",
Icon=Color3.fromHex"#5591f4",

ElementBackground=Color3.fromHex"#242836",
ElementBackgroundTransparency=0,
},

Crimson={
Name="Crimson",

Accent=Color3.fromHex"#b91c1c",
Dialog=Color3.fromHex"#450a0a",

Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#6f757b",
Background=Color3.fromHex"#0c0404",
Button=Color3.fromHex"#991b1b",
Icon=Color3.fromHex"#dc2626",

ElementBackground=Color3.fromHex"#251F1F",
ElementBackgroundTransparency=0,
},

MonokaiPro={
Name="Monokai Pro",

Accent=Color3.fromHex"#fc9867",
Dialog=Color3.fromHex"#1e1e1e",

Text=Color3.fromHex"#fcfcfa",
Placeholder=Color3.fromHex"#afafaf",
Background=Color3.fromHex"#191622",
Button=Color3.fromHex"#ab9df2",
Icon=Color3.fromHex"#a9dc76",

ElementBackground=Color3.fromHex"#323039",
ElementBackgroundTransparency=0,

Metadata={
PullRequest=23,
},
},

CottonCandy={
Name="Cotton Candy",

Accent=Color3.fromHex"#ec4899",
Dialog=Color3.fromHex"#2d1b3d",

Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#8a5fd3",
Background=Color3.fromHex"#1a0b2e",
Button=Color3.fromHex"#d946ef",
Slider=Color3.fromHex"#d946ef",
Icon=Color3.fromHex"#06b6d4",

ElementBackground=Color3.fromHex"#312643",
ElementBackgroundTransparency=0,
},

Mellowsi={
Name="Mellowsi",

Accent=Color3.fromHex"#342A1E",
Dialog=Color3.fromHex"#291C13",

Text=Color3.fromHex"#F5EBDD",
Placeholder=Color3.fromHex"#9C8A73",
Background=Color3.fromHex"#1C1002",
Button=Color3.fromHex"#342A1E",
Icon=Color3.fromHex"#C9B79C",

Toggle=Color3.fromHex"#a9873f",
Slider=Color3.fromHex"#C9A24D",
Checkbox=Color3.fromHex"#C9A24D",

ElementBackground=Color3.fromHex"#33291E",
ElementBackgroundTransparency=0,

Metadata={
PullRequest=52,
},
},

Rainbow={
Name="Rainbow",

Accent=aa:Gradient({
["0"]={Color=Color3.fromHex"#00ff41",Transparency=0},
["33"]={Color=Color3.fromHex"#00ffff",Transparency=0},
["66"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["100"]={Color=Color3.fromHex"#8000ff",Transparency=0},
},{Rotation=45}),

Dialog=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#8000ff",Transparency=0},
["50"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["75"]={Color=Color3.fromHex"#00ff80",Transparency=0},
["100"]={Color=Color3.fromHex"#ff8000",Transparency=0},
},{Rotation=135}),

Text=Color3.fromHex"#ffffff",
Placeholder=Color3.fromHex"#00ff80",

Background=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0040",Transparency=0},
["20"]={Color=Color3.fromHex"#ff4000",Transparency=0},
["40"]={Color=Color3.fromHex"#ffff00",Transparency=0},
["60"]={Color=Color3.fromHex"#00ff40",Transparency=0},
["80"]={Color=Color3.fromHex"#0040ff",Transparency=0},
["100"]={Color=Color3.fromHex"#4000ff",Transparency=0},
},{Rotation=90}),

Button=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#ff8000",Transparency=0},
["50"]={Color=Color3.fromHex"#ffff00",Transparency=0},
["75"]={Color=Color3.fromHex"#80ff00",Transparency=0},
["100"]={Color=Color3.fromHex"#00ffff",Transparency=0},
},{Rotation=60}),

Icon=Color3.fromHex"#ffffff",
},

NewsTheme3 = {
    Name = "NewsTheme-[3]",

    Accent = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#483D8B", Transparency = 0.1 },
        ["100"] = { Color = Color3.fromHex"#6495ED", Transparency = 0.2 },
    }, { Rotation = 0 }),

    Dialog = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#E6E6FA", Transparency = 0.3 },
        ["100"] = { Color = Color3.fromHex"#B0C4DE", Transparency = 0.3 },
    }, { Rotation = 0 }),

    Text = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#483D8B", Transparency = 0.1 },
        ["100"] = { Color = Color3.fromHex"#6495ED", Transparency = 0.2 },
    }, { Rotation = 0 }),

    Placeholder = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#B0C4DE", Transparency = 0.3 },
        ["100"] = { Color = Color3.fromHex"#D2B48C", Transparency = 0.3 },
    }, { Rotation = 0 }),

    Background = Color3.fromHex"#101010",

    Button = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#483D8B", Transparency = 0.1 },
        ["100"] = { Color = Color3.fromHex"#6495ED", Transparency = 0.2 },
    }, { Rotation = 0 }),

    Icon = Color3.fromHex"#E6E6FA",

    Outline = Color3.fromHex"#6495ED",
    Toggle = Color3.fromHex"#6495ED",
    Slider = Color3.fromHex"#6495ED",
    SliderIcon = Color3.fromHex"#E6E6FA",
    Checkbox = Color3.fromHex"#6495ED",
    Primary = Color3.fromHex"#6495ED",

    PanelBackground = Color3.fromHex"#B0C4DE",
    PanelBackgroundTransparency = 0.95,

    LabelBackground = Color3.fromHex"#000000",
    LabelBackgroundTransparency = 0.83,

    ElementBackground = Color3.fromHex"#1C1E2E",
    ElementBackgroundTransparency = 0,
},

NewsTheme6 = {
    Name = "NewsTheme-[6]",

    Accent = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#FFFFFF", Transparency = 0.1 },
        ["100"] = { Color = Color3.fromHex"#B8B8B8", Transparency = 0.2 },
    }, { Rotation = 90 }),

    Dialog = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#101010", Transparency = 0 },
        ["100"] = { Color = Color3.fromHex"#101010", Transparency = 0 },
    }, { Rotation = 0 }),

    Text = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#FFFFFF", Transparency = 0.1 },
        ["100"] = { Color = Color3.fromHex"#B8B8B8", Transparency = 0.2 },
    }, { Rotation = 90 }),

    Placeholder = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#DCDCDC", Transparency = 0.3 },
        ["100"] = { Color = Color3.fromHex"#808080", Transparency = 0.3 },
    }, { Rotation = 90 }),

    Background = Color3.fromHex"#101010",

    Button = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#FFFFFF", Transparency = 0.1 },
        ["100"] = { Color = Color3.fromHex"#B8B8B8", Transparency = 0.2 },
    }, { Rotation = 90 }),

    Icon = Color3.fromHex"#E6E6FA",

    Outline = Color3.fromHex"#666666",
    Toggle = Color3.fromHex"#7A7A7A",
    Slider = Color3.fromHex"#7A7A7A",
    SliderIcon = Color3.fromHex"#A0A0A0",
    Checkbox = Color3.fromHex"#7A7A7A",
    Primary = Color3.fromHex"#7A7A7A",

    PanelBackground = Color3.fromHex"#B0C4DE",
    PanelBackgroundTransparency = 0.95,

    LabelBackground = Color3.fromHex"#000000",
    LabelBackgroundTransparency = 0.83,

    ElementBackground = Color3.fromHex"#1C1E2E",
    ElementBackgroundTransparency = 0,
},

NewsTheme4 = {
    Name = "NewsTheme-[4]",

    Accent = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#4169E1", Transparency = 0.1 },
        ["100"] = { Color = Color3.fromHex"#D2B48C", Transparency = 0 },
    }, { Rotation = 0 }),

    Dialog = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#E6E6FA", Transparency = 0.3 },
        ["100"] = { Color = Color3.fromHex"#B0C4DE", Transparency = 0.3 },
    }, { Rotation = 0 }),

    Text = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#FFF0F5", Transparency = 0.1 },
        ["100"] = { Color = Color3.fromHex"#483D8B", Transparency = 0.2 },
    }, { Rotation = 0 }),

    Placeholder = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#FFFFE0", Transparency = 0.3 },
        ["100"] = { Color = Color3.fromHex"#FF7F50", Transparency = 0.3 },
    }, { Rotation = 0 }),

    Background = Color3.fromHex"#101010",

    Button = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#FFF0F5", Transparency = 0.3 },
        ["100"] = { Color = Color3.fromHex"#D2B48C", Transparency = 0.2 },
    }, { Rotation = 0 }),

    Icon = Color3.fromHex"#E6E6FA",

    Outline = Color3.fromHex"#4169E1",
    Toggle = Color3.fromHex"#4169E1",
    Slider = Color3.fromHex"#4169E1",
    SliderIcon = Color3.fromHex"#D2B48C",
    Checkbox = Color3.fromHex"#4169E1",
    Primary = Color3.fromHex"#4169E1",

    PanelBackground = Color3.fromHex"#B0C4DE",
    PanelBackgroundTransparency = 0.95,

    LabelBackground = Color3.fromHex"#000000",
    LabelBackgroundTransparency = 0.83,

    ElementBackground = Color3.fromHex"#1D202D",
    ElementBackgroundTransparency = 0,
},

NewsTheme5 = {
    Name = "NewsTheme-[5]",

    Accent = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#e6bafb", Transparency = 0.1 },
        ["50"] = { Color = Color3.fromHex"#a1a9e1", Transparency = 0.2 },
        ["100"] = { Color = Color3.fromHex"#8ac9f2", Transparency = 0.3 },
    }, { Rotation = 0 }),

    Dialog = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#e6bafb", Transparency = 0.1 },
        ["50"] = { Color = Color3.fromHex"#a1a9e1", Transparency = 0.2 },
        ["100"] = { Color = Color3.fromHex"#8ac9f2", Transparency = 0.3 },
    }, { Rotation = 0 }),

    Text = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#e6bafb", Transparency = 0.1 },
        ["50"] = { Color = Color3.fromHex"#a1a9e1", Transparency = 0.2 },
        ["100"] = { Color = Color3.fromHex"#8ac9f2", Transparency = 0.3 },
    }, { Rotation = 0 }),

    Placeholder = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#e6bafb", Transparency = 0.1 },
        ["50"] = { Color = Color3.fromHex"#a1a9e1", Transparency = 0.2 },
        ["100"] = { Color = Color3.fromHex"#8ac9f2", Transparency = 0.3 },
    }, { Rotation = 0 }),

    Background = Color3.fromHex"#101010",

    Button = aa:Gradient({
        ["0"] = { Color = Color3.fromHex"#e6bafb", Transparency = 0.1 },
        ["50"] = { Color = Color3.fromHex"#a1a9e1", Transparency = 0.2 },
        ["100"] = { Color = Color3.fromHex"#8ac9f2", Transparency = 0.3 },
    }, { Rotation = 0 }),

    Icon = Color3.fromHex"#E6E6FA",

    Outline = Color3.fromHex"#a1a9e1",
    Toggle = Color3.fromHex"#e6bafb",
    Slider = Color3.fromHex"#a1a9e1",
    SliderIcon = Color3.fromHex"#8ac9f2",
    Checkbox = Color3.fromHex"#8ac9f2",
    Primary = Color3.fromHex"#a1a9e1",

    PanelBackground = Color3.fromHex"#e6bafb",
    PanelBackgroundTransparency = 0.95,

    LabelBackground = Color3.fromHex"#000000",
    LabelBackgroundTransparency = 0.83,

    ElementBackground = Color3.fromHex"#252033",
    ElementBackgroundTransparency = 0,
},
}
end end function a.w()

local aa={}

local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj)
local ak=ai or 10
local al
if af and af~=""then
al=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local am=ac("TextLabel",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,al and-29 or 0,1,0),
TextXAlignment="Left",
ThemeTag={
TextColor3=ah and"Placeholder"or"Text",
},
Text=ae,
})

local an=ac("TextButton",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
Text="",
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(ak,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not aj and ab.NewRoundFrame(ak,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})or nil,
ab.NewRoundFrame(ak,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
al,
am,
}),
}),
})

return an
end

return aa end function a.x()

local aa={}

local ab=cloneref or clonereference or function(ab)
return ab
end
local ac=ab(game:GetService"UserInputService")

local ad=a.load'd'
local ae=ad.New

function aa.New(af,ag,ah,ai,aj)
local ak=ae("Frame",{
Size=UDim2.new(0,ai,1,0),
BackgroundTransparency=1,
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
Parent=ag,
ZIndex=999,
Active=true,
})

local al=ad.NewRoundFrame(ai/2,"Squircle",{
Size=UDim2.new(1,0,0,0),
ImageTransparency=0.85,
ThemeTag={ImageColor3="Text"},
Parent=ak,
})

local am=ae("Frame",{
Size=UDim2.new(1,12,1,12),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Active=true,
ZIndex=999,
Parent=al,
})

local an=ad:GenerateUniqueID()
local ao=false
local ap,aq

local function UpdateVisuals()
local ar=af.AbsoluteCanvasSize.Y
local as=af.AbsoluteWindowSize.Y

if ar<=as then
al.Visible=false
return
end

al.Visible=true

local at=math.clamp(as/ar,0.05,1)
al.Size=UDim2.new(1,0,at,0)

local au=ar-as
local av=1-at

if au>0 then
local aw=af.CanvasPosition.Y/au
al.Position=UDim2.new(0,0,math.clamp(aw*av,0,av),0)
else
al.Position=UDim2.new(0,0,0,0)
end
end

local function StopDrag()
if aj.CurrentInput==an then
aj.CurrentInput=nil
end
ao=false
af.ScrollingEnabled=true
if ap then
ap:Disconnect()
end
if aq then
aq:Disconnect()
end
end

ad.AddSignal(am.InputBegan,function(ar)
if
ar.UserInputType~=Enum.UserInputType.MouseButton1
and ar.UserInputType~=Enum.UserInputType.Touch
then
return
end
if ao then
return
end
if aj.CurrentInput and aj.CurrentInput~=an then
return
end

aj.CurrentInput=an

ao=true
af.ScrollingEnabled=false

local as=ar.Position.Y
local at=af.CanvasPosition.Y

ap=ac.InputChanged:Connect(function(au)
if
au.UserInputType==Enum.UserInputType.MouseMovement
or au.UserInputType==Enum.UserInputType.Touch
then
local av=au.Position.Y-as

local aw=af.AbsoluteCanvasSize.Y
local ax=af.AbsoluteWindowSize.Y
local ay=math.max(aw-ax,0)

local az=ak.AbsoluteSize.Y
local aA=al.AbsoluteSize.Y
local aB=math.max(az-aA,1)

local b=av*(ay/aB)

af.CanvasPosition=
Vector2.new(af.CanvasPosition.X,math.clamp(at+b,0,ay))
end
end)

aq=ac.InputEnded:Connect(function(au)
if au.UserInputType==ar.UserInputType then
if aj.CurrentInput and aj.CurrentInput~=an then
return
end

aj.CurrentInput=nil

StopDrag()
end
end)
end)

ad.AddSignal(af:GetPropertyChangedSignal"AbsoluteWindowSize",UpdateVisuals)
ad.AddSignal(af:GetPropertyChangedSignal"AbsoluteCanvasSize",UpdateVisuals)
ad.AddSignal(af:GetPropertyChangedSignal"CanvasPosition",UpdateVisuals)

UpdateVisuals()

return ak
end

return aa end function a.y()
local aa={}
local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag)
local ah={
Title=af.Title or"Tag",
Icon=af.Icon,
Color=af.Color or Color3.fromHex"#315dff",
Radius=af.Radius or 999,
Border=af.Border or false,
TagFrame=nil,
Height=26,
Padding=10,
TextSize=14,
IconSize=16,
}

local folderName="Temp"
if af.Window and typeof(af.Window)=="table" and af.Window.Folder then
folderName=af.Window.Folder
end

local ai
if ah.Icon then
ai=ab.Image(ah.Icon,ah.Icon,0,folderName,"Tag",false)
ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.ImageLabel.ImageColor3=typeof(ah.Color)=="Color3"
and ab.GetTextColorForHSB(ah.Color)
or typeof(ah.Color)=="string"
and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme)))
end

local aj=ac("TextLabel",{
BackgroundTransparency=1,
AutomaticSize="XY",
TextSize=ah.TextSize,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ah.Title,
TextColor3=typeof(ah.Color)=="Color3"and ab.GetTextColorForHSB(ah.Color)or typeof(
ah.Color
)=="string"and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))),
})

local ak
if typeof(ah.Color)=="table"then
ak=ac"UIGradient"
for al,am in next,ah.Color do
ak[al]=am
end
aj.TextColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
if ai then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
end

local borderFrame,borderModule=ab.NewRoundFrame(ah.Radius+1,"SquircleGlass",{
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0.75,
Visible=ah.Border,
})

local al,alModule=ab.NewRoundFrame(ah.Radius,"Squircle",{
AutomaticSize="X",
Size=UDim2.new(0,0,0,ah.Height),
Parent=ag,
ImageColor3=typeof(ah.Color)=="Color3"and ah.Color
or typeof(ah.Color)=="table"and Color3.new(1,1,1)
or nil,
ThemeTag=typeof(ah.Color)=="string"and{
ImageColor3=ah.Color,
},
},{
ak,
borderFrame,
ac("Frame",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Name="Content",
BackgroundTransparency=1,
},{
ai,
aj,
ac("UIPadding",{
PaddingLeft=UDim.new(0,ah.Padding),
PaddingRight=UDim.new(0,ah.Padding),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,ah.Padding/1.5),
}),
}),
})

if alModule then alModule.AutoChange=false end
if borderModule then borderModule.AutoChange=false end

ah.TagFrame=al
ah.BorderFrame=borderFrame

function ah.SetRadius(am,an,ao)
ah.Radius=an
local dur=(ao==false or ao==0)and 0 or(ao or 0.08)
local targetScale=math.max(an/310,0.0001)
local borderScale=math.max((an+1)/310,0.0001)

if alModule then alModule.Radius=an end
if borderModule then borderModule.Radius=an+1 end

if dur==0 then
al.SliceScale=targetScale
if borderFrame then borderFrame.SliceScale=borderScale end
else
ad(al,dur,{SliceScale=targetScale},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
if borderFrame then
ad(borderFrame,dur,{SliceScale=borderScale},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
end
end
return ah
end

function ah.SetTitle(am,an)
ah.Title=an
aj.Text=an
return ah
end

function ah.SetColor(am,an)
ah.Color=an
if typeof(an)=="table"then
local ao=ab.GetAverageColor(an)
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(ao)}):Play()
local ap=al:FindFirstChildOfClass"UIGradient"or ac("UIGradient",{Parent=al})
for aq,ar in next,an do
ap[aq]=ar
end
ad(al,0.06,{ImageColor3=Color3.new(1,1,1)}):Play()
else
if ak then ak:Destroy() end
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(an)}):Play()
if ai then
ad(ai.ImageLabel,0.06,{ImageColor3=ab.GetTextColorForHSB(an)}):Play()
end
ad(al,0.06,{ImageColor3=an}):Play()
end
return ah
end

function ah.SetIcon(am,an)
ah.Icon=an
if an then
ai=ab.Image(an,an,0,folderName,"Tag",false)
ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.Parent=al
if typeof(ah.Color)=="Color3"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ah.Color)
elseif typeof(ah.Color)=="table"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
else
if ai then
ai:Destroy()
ai=nil
end
end
return ah
end

function ah.Destroy(am)
al:Destroy()
return ah
end

ab:OnThemeChange(function(am,an)
aj.TextColor3=ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
if ai then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
end
end)

return ah
end

return aa end function a.z()

local aa=(cloneref or clonereference or function(aa)return aa end)


local ab=aa(game:GetService"RunService")
local ac=aa(game:GetService"HttpService")

local ad

local ae
ae={
Folder=nil,
Path=nil,
Configs={},
Parser={
Colorpicker={
Save=function(af)
return{
__type=af.__type,
value=af.Default:ToHex(),
transparency=af.Transparency or nil,
}
end,
Load=function(af,ag)
if af and af.Update then
af:Update(Color3.fromHex(ag.value),ag.transparency or nil)
end
end
},
Dropdown={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Select then
af:Select(ag.value)
end
end
},
Input={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Keybind={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Slider={
Save=function(af)
return{
__type=af.__type,
value=af.Value.Default,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(tonumber(ag.value))
end
end
},
Toggle={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
color=typeof(af.Color)=="Color3"and af.Color:ToHex()or nil,
colorTransparency=af.ColorTransparency,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
if af and ag.color and af.SetColor then
local ok,c=pcall(Color3.fromHex,ag.color)
if ok then
af:SetColor(c,ag.colorTransparency)
end
end
end
},
}
}

function ae.Init(af,ag)
if not ag.Folder then
warn"[ WindUI.ConfigManager ] Window.Folder is not specified."
return false
end
if ab:IsStudio()or not writefile then
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return false
end

ad=ag
ae.Folder=ad.Folder
ae.Path="WindUI/"..tostring(ae.Folder).."/config/"

if not isfolder(ae.Path)then
makefolder(ae.Path)
end

local ah=ae:AllConfigs()

for ai,aj in next,ah do
if isfile and readfile and isfile(aj..".json")then
ae.Configs[aj]=readfile(aj..".json")
end
end

return ae
end

function ae.SetPath(af,ag)
if not ag then
warn"[ WindUI.ConfigManager ] Custom path is not specified."
return false
end

ae.Path=ag
if not ag:match"/$"then
ae.Path=ag.."/"
end

if not isfolder(ae.Path)then
makefolder(ae.Path)
end

return true
end

function ae.CreateConfig(af,ag,ah)
local ai={
Path=ae.Path..ag..".json",
Elements={},
CustomData={},
AutoLoad=ah or false,
Version=1.2,
}

if not ag then
return false,"No config file is selected"
end

function ai.SetAsCurrent(aj)
ad:SetCurrentConfig(ai)
end

function ai.Register(aj,ak,al)
ai.Elements[ak]=al
end

function ai.Set(aj,ak,al)
ai.CustomData[ak]=al
end

function ai.Get(aj,ak)
return ai.CustomData[ak]
end

function ai.SetAutoLoad(aj,ak)
ai.AutoLoad=ak
end

function ai.Save(aj)
if ad.PendingFlags then
for ak,al in next,ad.PendingFlags do
ai:Register(ak,al)
end
end

local ak={
__version=ai.Version,
__elements={},
__autoload=ai.AutoLoad,
__custom=ai.CustomData
}

for al,am in next,ai.Elements do
if ae.Parser[am.__type]then
ak.__elements[tostring(al)]=ae.Parser[am.__type].Save(am)
end
end

local al=ac:JSONEncode(ak)
if writefile then
writefile(ai.Path,al)
end

return ak
end

function ai.Load(aj)
if isfile and not isfile(ai.Path)then
return false,"Config file does not exist"
end

local ak,al=pcall(function()
local ak=readfile or function()
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return nil
end
return ac:JSONDecode(ak(ai.Path))
end)

if not ak then
return false,"Failed to parse config file"
end

if not al.__version then
local am={
__version=ai.Version,
__elements=al,
__custom={}
}
al=am
end

if ad.PendingFlags then
for am,an in next,ad.PendingFlags do
ai:Register(am,an)
end
end

for am,an in next,(al.__elements or{})do
if ai.Elements[am]and ae.Parser[an.__type]then
task.spawn(function()
ae.Parser[an.__type].Load(ai.Elements[am],an)
end)
end
end

ai.CustomData=al.__custom or{}

return ai.CustomData
end

function ai.Delete(aj)
if not delfile then
return false,"delfile function is not available"
end

if not isfile(ai.Path)then
return false,"Config file does not exist"
end

local ak,al=pcall(function()
delfile(ai.Path)
end)

if not ak then
return false,"Failed to delete config file: "..tostring(al)
end

ae.Configs[ag]=nil

if ad.CurrentConfig==ai then
ad.CurrentConfig=nil
end

return true,"Config deleted successfully"
end

function ai.GetData(aj)
return{
elements=ai.Elements,
custom=ai.CustomData,
autoload=ai.AutoLoad
}
end


if isfile(ai.Path)then
local aj,ak=pcall(function()
return ac:JSONDecode(readfile(ai.Path))
end)

if aj and ak and ak.__autoload then
ai.AutoLoad=true

task.spawn(function()
task.wait(0.5)
local al,am=pcall(function()
return ai:Load()
end)
if al then
if ad.Debug then print("[ WindUI.ConfigManager ] AutoLoaded config: "..ag)end
else
warn("[ WindUI.ConfigManager ] Failed to AutoLoad config: "..ag.." - "..tostring(am))
end
end)
end
end


ai:SetAsCurrent()
ae.Configs[ag]=ai
return ai
end

function ae.Config(af,ag,ah)
return ae:CreateConfig(ag,ah)
end

function ae.GetAutoLoadConfigs(af)
local ag={}

for ah,ai in pairs(ae.Configs)do
if ai.AutoLoad then
table.insert(ag,ah)
end
end

return ag
end

function ae.DeleteConfig(af,ag)
if not delfile then
return false,"delfile function is not available"
end

local ah=ae.Path..ag..".json"

if not isfile(ah)then
return false,"Config file does not exist"
end

local ai,aj=pcall(function()
delfile(ah)
end)

if not ai then
return false,"Failed to delete config file: "..tostring(aj)
end

ae.Configs[ag]=nil

if ad.CurrentConfig and ad.CurrentConfig.Path==ah then
ad.CurrentConfig=nil
end

return true,"Config deleted successfully"
end

function ae.AllConfigs(af)
if not listfiles then return{}end

local ag={}
if not isfolder(ae.Path)then
makefolder(ae.Path)
return ag
end

for ah,ai in next,listfiles(ae.Path)do
local aj=ai:match"([^\\/]+)%.json$"
if aj then
table.insert(ag,aj)
end
end

return ag
end

function ae.GetConfig(af,ag)
return ae.Configs[ag]
end

return ae end function a.A()
local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween


local ae=(cloneref or clonereference or function(ae)return ae end)


ae(game:GetService"UserInputService")


function aa.New(af)
local ag={
Button=nil
}

local ah













local ai=ac("TextLabel",{
Text=af.Title,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
})

local aj=ac("Frame",{
Size=UDim2.new(0,36,0,36),
BackgroundTransparency=1,
Name="Drag",
},{
ac("ImageLabel",{
Image=ab.Icon"move"[1],
ImageRectOffset=ab.Icon"move"[2].ImageRectPosition,
ImageRectSize=ab.Icon"move"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.3,
})
})
local ak=ac("Frame",{
Size=UDim2.new(0,1,1,0),
Position=UDim2.new(0,36,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=.9,
})

local al=ac("Frame",{
Size=UDim2.new(0,0,0,0),
Position=UDim2.new(0.5,0,0,28),
AnchorPoint=Vector2.new(0.5,0.5),
Parent=af.Parent,
BackgroundTransparency=1,
Active=true,
Visible=false,
})


local am=ac("UIScale",{
Scale=1,
})

local an=ac("Frame",{
Size=UDim2.new(0,0,0,44),
AutomaticSize="X",
Parent=al,
Active=false,
BackgroundTransparency=.25,
ZIndex=99,
BackgroundColor3=Color3.new(0,0,0),
},{
am,
ac("UICorner",{
CornerRadius=UDim.new(1,0)
}),
ac("UIStroke",{
Thickness=1,
ApplyStrokeMode="Border",
Color=Color3.new(1,1,1),
Transparency=0,
},{
ac("UIGradient",{
Color=ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff")
})
}),
aj,
ak,

ac("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),

ac("TextButton",{
AutomaticSize="XY",
Active=true,
BackgroundTransparency=1,
Size=UDim2.new(0,0,0,36),

BackgroundColor3=Color3.new(1,1,1),
},{
ac("UICorner",{
CornerRadius=UDim.new(1,-4)
}),
ah,
ac("UIListLayout",{
Padding=UDim.new(0,af.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ai,
ac("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
}),
}),
ac("UIPadding",{
PaddingLeft=UDim.new(0,4),
PaddingRight=UDim.new(0,4),
})
})

ag.Button=an



function ag.SetIcon(ao,ap)
if ah then
ah:Destroy()
end
if ap then
ah=ab.Image(
ap,
af.Title,
0,
af.Folder,
"OpenButton",
true,
af.IconThemed
)
ah.Size=UDim2.new(0,22,0,22)
ah.LayoutOrder=-1
ah.Parent=ag.Button.TextButton
end
end

if af.Icon then
ag:SetIcon(af.Icon)
end



ab.AddSignal(an:GetPropertyChangedSignal"AbsoluteSize",function()
al.Size=UDim2.new(
0,an.AbsoluteSize.X,
0,an.AbsoluteSize.Y
)
end)

ab.AddSignal(an.TextButton.MouseEnter,function()
ad(an.TextButton,.1,{BackgroundTransparency=.93}):Play()
end)
ab.AddSignal(an.TextButton.MouseLeave,function()
ad(an.TextButton,.1,{BackgroundTransparency=1}):Play()
end)

local ao=ab.Drag(al)


function ag.Visible(ap,aq)
al.Visible=aq
end

function ag.SetScale(ap,aq)
am.Scale=aq
end

function ag.Edit(ap,aq)
local ar={
Title=aq.Title,
Icon=aq.Icon,
Enabled=aq.Enabled,
Position=aq.Position,
OnlyIcon=aq.OnlyIcon or false,
Draggable=aq.Draggable or nil,
OnlyMobile=aq.OnlyMobile,
CornerRadius=aq.CornerRadius or UDim.new(1,0),
StrokeThickness=aq.StrokeThickness or 2,
Scale=aq.Scale or 1,
Color=aq.Color
or ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff"),
}



if ar.Enabled==false then
af.IsOpenButtonEnabled=false
end

if ar.OnlyMobile~=false then
ar.OnlyMobile=true
else
af.IsPC=false
end


if ar.Draggable==false and aj and ak then
aj.Visible=ar.Draggable
ak.Visible=ar.Draggable

if ao then
ao:Set(ar.Draggable)
end
end

if ar.Position and al then
al.Position=ar.Position
end

if ar.OnlyIcon==true and ai then
ai.Visible=false
an.TextButton.UIPadding.PaddingLeft=UDim.new(0,7)
an.TextButton.UIPadding.PaddingRight=UDim.new(0,7)
elseif ar.OnlyIcon==false then
ai.Visible=true
an.TextButton.UIPadding.PaddingLeft=UDim.new(0,11)
an.TextButton.UIPadding.PaddingRight=UDim.new(0,11)
end





if ai then
if ar.Title then
ai.Text=ar.Title
ab:ChangeTranslationKey(ai,ar.Title)
elseif ar.Title==nil then

end
end

if ar.Icon then
ag:SetIcon(ar.Icon)
end

an.UIStroke.UIGradient.Color=ar.Color
if Glow then
Glow.UIGradient.Color=ar.Color
end

an.UICorner.CornerRadius=ar.CornerRadius
an.TextButton.UICorner.CornerRadius=UDim.new(ar.CornerRadius.Scale,ar.CornerRadius.Offset-4)
an.UIStroke.Thickness=ar.StrokeThickness

ag:SetScale(ar.Scale)
end

return ag
end



return aa end function a.B()
local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween


function aa.New(ae,af,ag,ah,ai,aj)
local ak={
Container=nil,
TooltipSize=16,

TooltipArrowSizeX=ai=="Small"and 16 or 24,
TooltipArrowSizeY=ai=="Small"and 6 or 9,

PaddingX=ai=="Small"and 12 or 14,
PaddingY=ai=="Small"and 7 or 9,

Radius=999,

TitleFrame=nil,
}

ah=ah or""
aj=aj~=false

local al=ac("TextLabel",{
AutomaticSize="XY",
TextWrapped=aj,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
Text=ae,
TextSize=ai=="Small"and 15 or 17,
TextTransparency=1,
ThemeTag={
TextColor3="Tooltip"..ah.."Text",
}
})

ak.TitleFrame=al

local am=ac("UIScale",{
Scale=.9
})

local an=ac("Frame",{
AnchorPoint=Vector2.new(0.5,0),
AutomaticSize="XY",
BackgroundTransparency=1,
Parent=af,

Visible=false
},{
ac("UISizeConstraint",{
MaxSize=Vector2.new(400,math.huge)
}),
ac("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
LayoutOrder=99,
Visible=ag,
Name="Arrow",
},{
ac("ImageLabel",{
Size=UDim2.new(0,ak.TooltipArrowSizeX,0,ak.TooltipArrowSizeY),
BackgroundTransparency=1,

Image="rbxassetid://105854070513330",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
},{










}),
}),
ab.NewRoundFrame(ak.Radius,"Squircle",{
AutomaticSize="XY",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
ImageTransparency=1,
Name="Background",
},{



ac("Frame",{



AutomaticSize="XY",
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,16),
}),
ac("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),

al,
ac("UIPadding",{
PaddingTop=UDim.new(0,ak.PaddingY),
PaddingLeft=UDim.new(0,ak.PaddingX),
PaddingRight=UDim.new(0,ak.PaddingX),
PaddingBottom=UDim.new(0,ak.PaddingY),
}),
})
}),
am,
ac("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
})
ak.Container=an

function ak.Open(ao)
an.Visible=true


ad(an.Background,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.2,{TextTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.22,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

function ak.Close(ao,ap)

ad(an.Background,.3,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.3,{TextTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.35,{Scale=.9},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()

ap=ap~=false
if ap then
task.wait(.35)

an.Visible=false
an:Destroy()
end
end

return ak
end



return aa end function a.C()
game:GetService"ReplicatedStorage"
local aa=a.load'd'
local ab=aa.New
local ac=aa.NewRoundFrame
local ad=aa.Tween
local ad=aa.Tween

local ae=(cloneref or clonereference or function(ae)
return ae
end)

ae(game:GetService"UserInputService")

local af=a.load'y'

local function Color3ToHSB(ag)
local ah,ai,aj=ag.R,ag.G,ag.B
local ak=math.max(ah,ai,aj)
local al=math.min(ah,ai,aj)
local am=ak-al

local an=0
if am~=0 then
if ak==ah then
an=(ai-aj)/am%6
elseif ak==ai then
an=(aj-ah)/am+2
else
an=(ah-ai)/am+4
end
an=an*60
else
an=0
end

local ao=(ak==0)and 0 or(am/ak)
local ap=ak

return{
h=math.floor(an+0.5),
s=ao,
b=ap,
}
end

local function GetPerceivedBrightness(ag)
local ah=ag.R
local ai=ag.G
local aj=ag.B
return 0.299*ah+0.587*ai+0.114*aj
end

local function GetTextColorForHSB(ag)
local ah=Color3ToHSB(ag)local
ai, aj, ak=ah.h, ah.s, ah.b
if GetPerceivedBrightness(ag)>0.5 then
return Color3.fromHSV(ai/360,0,0.05)
else
return Color3.fromHSV(ai/360,0,0.98)
end
end

return function(ag)
local ah={
Title=ag.Title,
Desc=ag.Desc or nil,
Hover=ag.Hover,
Thumbnail=ag.Thumbnail,
ThumbnailSize=ag.ThumbnailSize or 80,
Image=ag.Image,
IconThemed=ag.IconThemed or false,
ImageSize=ag.ImageSize or 30,
Color=ag.Color,
Scalable=ag.Scalable,
Parent=ag.Parent,
Justify=ag.Justify or"Between",
UIPadding=ag.Window.ElementConfig.UIPadding,
UICorner=ag.Window.ElementConfig.UICorner,
Size=ag.Size or"Default",
Tags=ag.Tags or{},
UIElements={},

Index=ag.Index,
}

local ai=ah.Size=="Small"and-4 or ah.Size=="Large"and 4 or 0
local aj=ah.Size=="Small"and-4 or ah.Size=="Large"and 4 or 0

local ak=ah.ImageSize
local al=ah.ThumbnailSize
local am=true


local an=0

local ao
local ap
if ah.Thumbnail then
ao=aa.Image(
ah.Thumbnail,
ah.Title,
ag.Window.NewElements and ah.UICorner-11 or(ah.UICorner-4),
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
ao.Size=UDim2.new(1,0,0,al)
end
if ah.Image then
ap=aa.Image(
ah.Image,
ah.Title,
ag.Window.NewElements and ah.UICorner-11 or(ah.UICorner-4),
ag.Window.Folder,
"Image",
ah.IconThemed,
not ah.Color and true or false,
"ElementIcon"
)

if typeof(ah.Color)=="string"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
elseif typeof(ah.Color)=="Color3"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(ah.Color)
end

ap.Size=UDim2.new(0,ak,0,ak)

an=ak
end

local function CreateText(aq,ar)
local as=typeof(ah.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
or typeof(ah.Color)=="Color3"and GetTextColorForHSB(ah.Color)

return ab("TextLabel",{
BackgroundTransparency=1,
Text=aq or"",
TextSize=ar=="Desc"and 15 or 17,
TextXAlignment="Left",
ThemeTag={
TextColor3=not ah.Color and("Element"..ar)or nil,
},
TextColor3=ah.Color and as or nil,
TextTransparency=ar=="Desc"and 0.3 or 0,
TextWrapped=true,
Size=UDim2.new(ah.Justify=="Between"and 1 or 0,0,0,0),
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
FontFace=Font.new(aa.Font,ar=="Desc"and Enum.FontWeight.Medium or Enum.FontWeight.SemiBold),
})
end

local aq=CreateText(ah.Title,"Title")
local ar=CreateText(ah.Desc,"Desc")
if not ah.Title or ah.Title==""then
ar.Visible=false
end
if not ah.Desc or ah.Desc==""then
ar.Visible=false
end

ah.UIElements.Title=aq
ah.UIElements.Desc=ar

ah.UIElements.Container=ab("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
},{
ab("UIListLayout",{
Padding=UDim.new(0,ah.UIPadding),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment=ah.Justify=="Between"and"Left"or"Center",
}),
ao,
ab("Frame",{
Size=UDim2.new(
ah.Justify=="Between"and 1 or 0,
ah.Justify=="Between"and-ag.TextOffset or 0,
0,
0
),
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
BackgroundTransparency=1,
Name="TitleFrame",
},{
ab("UIListLayout",{
Padding=UDim.new(0,ah.UIPadding),
FillDirection="Horizontal",
VerticalAlignment=ag.Window.NewElements and(ah.Justify=="Between"and"Top"or"Center")
or"Center",
HorizontalAlignment=ah.Justify~="Between"and ah.Justify or"Center",
}),
ap,
ab("Frame",{
BackgroundTransparency=1,
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
Size=UDim2.new(
ah.Justify=="Between"and 1 or 0,
ah.Justify=="Between"and(ap and-an-ah.UIPadding or-an)
or 0,
1,
0
),
Name="TitleFrame",
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,(ag.Window.NewElements and ah.UIPadding/2 or 0)+aj),
PaddingLeft=UDim.new(0,(ag.Window.NewElements and ah.UIPadding/2 or 0)+ai),
PaddingRight=UDim.new(
0,
(ag.Window.NewElements and ah.UIPadding/2 or 0)+ai
),
PaddingBottom=UDim.new(
0,
(ag.Window.NewElements and ah.UIPadding/2 or 0)+aj
),
}),
ab("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ab("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=-99,
BackgroundTransparency=1,
ScrollingDirection="X",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
Visible=false,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,ag.Window.UIPadding/2),
}),
}),
ab("Frame",{
Name="Space",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Visible=false,
}),
aq,
ar,
}),
}),
})

for as,at in next,ag.Tags or{}do
if not ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible then
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible=true
ah.UIElements.Container.TitleFrame.TitleFrame.Space.Visible=true
end
af:New(at,ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame)
end

aa.AddSignal(
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout:GetPropertyChangedSignal
"AbsoluteContentSize"
,
function()
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Size=UDim2.new(
1,
0,
0,
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout.AbsoluteContentSize.Y
/ag.ParentConfig.UIScale
)
end
)





local as=aa.Image("lock","lock",0,ag.Window.Folder,"Lock",false)
as.Size=UDim2.new(0,20,0,20)
as.ImageLabel.ImageColor3=Color3.new(1,1,1)
as.ImageLabel.ImageTransparency=0.4

local at=ab("TextLabel",{
Text="Locked",
TextSize=18,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
AutomaticSize="XY",
BackgroundTransparency=1,
TextColor3=Color3.new(1,1,1),
TextTransparency=0.05,
})

local au=ab("Frame",{
Size=UDim2.new(1,ah.UIPadding*2,1,ah.UIPadding*2),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ZIndex=9999999,
})

local av,aw=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.25,
ImageColor3=Color3.new(0,0,0),
Visible=false,
Active=false,
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
as,
at,
},nil,true)local

ax=ac(ah.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local ay,az=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)local

aA=ac(ah.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Visible=false,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
},nil,true)

local aB,b=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local d,f=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ImageTransparency=ah.Color and 0.05 or(not ag.Window.NewElements and 0.93 or nil),



Parent=ag.Parent,
ThemeTag={
ImageColor3=not ah.Color and(ag.Window.NewElements and"ElementBackground"or"Text")or nil,
ImageTransparency=not ah.Color
and(ag.Window.NewElements and"ElementBackgroundTransparency"or nil)
or nil,
},
ImageColor3=ah.Color and(typeof(ah.Color)=="string"and Color3.fromHex(
aa.Colors[ah.Color]
)or typeof(ah.Color)=="Color3"and ah.Color)or nil,
},{
ah.UIElements.Container,
au,
ab("UIPadding",{
PaddingTop=UDim.new(0,ah.UIPadding),
PaddingLeft=UDim.new(0,ah.UIPadding),
PaddingRight=UDim.new(0,ah.UIPadding),
PaddingBottom=UDim.new(0,ah.UIPadding),
}),
},true,true)

ah.UIElements.Main=d
ah.UIElements.Locked=av

if ah.Hover then
aa.AddSignal(d.MouseMoved,function(g)
if not am then
return
end
local rel=(g-d.AbsolutePosition.X)/d.AbsoluteSize.X-0.5
aB.HoverGradient.Offset=Vector2.new(rel,0)
aA.HoverGradient.Offset=Vector2.new(rel,0)
end)
aa.AddSignal(d.MouseEnter,function()
if am then

ad(aB,0.12,{ImageTransparency=0.9}):Play()
ad(aA,0.12,{ImageTransparency=0.8}):Play()
end
end)
aa.AddSignal(d.InputEnded,function()
if am then

ad(aB,0.12,{ImageTransparency=1}):Play()
ad(aA,0.12,{ImageTransparency=1}):Play()
end
end)
end

function ah.SetTitle(g,h)
ah.Title=h
aq.Text=h
end

function ah.SetDesc(g,h)
ah.Desc=h
ar.Text=h or""
if not h then
ar.Visible=false
elseif not ar.Visible then
ar.Visible=true
end
end

function ah.Colorize(g,h,i)
if ah.Color then
h[i]=typeof(ah.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
or typeof(ah.Color)=="Color3"and GetTextColorForHSB(ah.Color)
or nil
end
end

if ag.ElementTable then
aa.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ah.Title~=aq.Text then
ah:SetTitle(aq.Text)
ag.ElementTable.Title=aq.Text
end
end)
aa.AddSignal(ar:GetPropertyChangedSignal"Text",function()
if ah.Desc~=ar.Text then
ah:SetDesc(ar.Text)
ag.ElementTable.Desc=ar.Text
end
end)
end





function ah.SetThumbnail(g,h,i)
ah.Thumbnail=h
if i then
ah.ThumbnailSize=i
al=i
end

if ao then
if h then
ao:Destroy()
ao=aa.Image(
h,
ah.Title,
ah.UICorner-3,
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
if ao then
ao.Size=UDim2.new(1,0,0,al)
ao.Parent=ah.UIElements.Container
local l=ah.UIElements.Container:FindFirstChild"UIListLayout"
if l then
ao.LayoutOrder=-1
end
end
else
ao.Visible=false
end
else
if h then
ao=aa.Image(
h,
ah.Title,
ah.UICorner-3,
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
if ao then
ao.Size=UDim2.new(1,0,0,al)
ao.Parent=ah.UIElements.Container
local l=ah.UIElements.Container:FindFirstChild"UIListLayout"
if l then
ao.LayoutOrder=-1
end
end
end
end
end

function ah.SetImage(g,h,i)
ah.Image=h
if i then
ah.ImageSize=i
ak=i
end

if h then
local l=ap and ap.Parent or ah.UIElements.Container.TitleFrame
if ap then
ap:Destroy()
end

ap=aa.Image(
h,
h,
ah.UICorner-3,
ag.Window.Folder,
"Image",
not ah.Color and true or false
)
if ap then
if typeof(ah.Color)=="string"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=
GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
elseif typeof(ah.Color)=="Color3"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(ah.Color)
end

ap.Visible=true
ap.Parent=l
ap.LayoutOrder=-99

ap.Size=UDim2.new(0,ak,0,ak)
an=ah.ImageSize+ah.UIPadding
end
else
if ap then
ap.Visible=true
end
an=0
end

ah.UIElements.Container.TitleFrame.TitleFrame.Size=UDim2.new(1,-an,1,0)
end

function ah.Destroy(g)
d:Destroy()
end

function ah.Lock(g,h)
am=false
av.Active=true
av.Visible=true
at.Text=h or"Locked"
end

function ah.Unlock(g)
am=true
av.Active=false
av.Visible=false
end

function ah.Highlight(g)
local h=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.1,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.9,0.9),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=ax,
})

local i=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.15,0.8),
NumberSequenceKeypoint.new(0.5,0.1),
NumberSequenceKeypoint.new(0.85,0.8),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=ay,
})

ax.ImageTransparency=0.65
ay.ImageTransparency=0.88

ad(h,0.75,{
Offset=Vector2.new(1,0),
}):Play()

ad(i,0.75,{
Offset=Vector2.new(1,0),
}):Play()

task.spawn(function()
task.wait(0.75)
ax.ImageTransparency=1
ay.ImageTransparency=1
h:Destroy()
i:Destroy()
end)
end

function ah.UpdateShape(g)
if ag.Window.NewElements then
local h=aa:GetElementPosition(
g.Elements,
ah.Index,
ag.ParentConfig.ParentTable.__type=="HStack"or ag.ParentConfig.ParentTable.__type=="Group"
)

if h and d then
f:SetType(h)
aw:SetType(h)
az:SetType(h)

b:SetType(h)

end
end
end





return ah
end end function a.D()

local aa=a.load'd'
local ab=aa.New

local ac={}

local ad=a.load'm'.New

function ac.New(ae,af)
af.Hover=false
af.TextOffset=0
af.ParentConfig=af
af.IsButtons=af.Buttons and#af.Buttons>0 and true or false

local ag={
__type="Paragraph",
Title=af.Title or"Paragraph",
Desc=af.Desc or nil,

Locked=af.Locked or false,
}
local ah=a.load'C'(af)

ag.ParagraphFrame=ah
if af.Buttons and#af.Buttons>0 then
local ai=ab("Frame",{
Size=UDim2.new(1,0,0,38),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ah.UIElements.Container,
},{
ab("UIListLayout",{
Padding=UDim.new(0,10),
FillDirection="Vertical",
}),
})

for aj,ak in next,af.Buttons do
local al=ad(
ak.Title,
ak.Icon,
ak.Callback,
ak.Variant or"White",
ai,
nil,
nil,
af.Window.NewElements and 999 or 10
)
al.Size=UDim2.new(1,0,0,38)

end
end

return ag.__type,ag
end

return ac end function a.E()

local aa=a.load'd'local ab=
aa.New

local ac={}

function ac.New(ad,ae)
local af={
__type="Button",
Title=ae.Title or"Button",
Desc=ae.Desc or nil,
Icon=ae.Icon or"mouse-pointer-click",
IconThemed=ae.IconThemed or false,
IconColor=ae.IconColor or nil,
Color=ae.Color,
Justify=ae.Justify or"Between",
IconAlign=ae.IconAlign or"Right",
Locked=ae.Locked or false,
LockedTitle=ae.LockedTitle,
Callback=ae.Callback or function()end,
UIElements={},
}

local ag=true

af.ButtonFrame=a.load'C'{
Title=af.Title,
Desc=af.Desc,
Parent=ae.Parent,




Window=ae.Window,
Color=af.Color,
Justify=af.Justify,
TextOffset=20,
Hover=true,
Scalable=true,
Tab=ae.Tab,
Index=ae.Index,
ElementTable=af,
ParentConfig=ae,
Size=ae.Size,
Tags=ae.Tags,
}














af.UIElements.ButtonIcon=aa.Image(
af.Icon,
af.Icon,
0,
ae.Window.Folder,
"Button",
not(af.Color or af.IconColor)and true or nil,
af.IconThemed
)

if af.IconColor then
af.UIElements.ButtonIcon.ImageLabel.ImageColor3=af.IconColor
end

af.UIElements.ButtonIcon.Size=UDim2.new(0,20,0,20)
af.UIElements.ButtonIcon.Parent=af.Justify=="Between"and af.ButtonFrame.UIElements.Main
or af.ButtonFrame.UIElements.Container.TitleFrame
af.UIElements.ButtonIcon.LayoutOrder=af.IconAlign=="Left"and-99999 or 99999
af.UIElements.ButtonIcon.AnchorPoint=Vector2.new(1,0.5)
af.UIElements.ButtonIcon.Position=UDim2.new(1,0,0.5,0)

af.ButtonFrame:Colorize(af.UIElements.ButtonIcon.ImageLabel,"ImageColor3")

function af.Lock(ah)
af.Locked=true
ag=false
return af.ButtonFrame:Lock(af.LockedTitle)
end
function af.Unlock(ah)
af.Locked=false
ag=true
return af.ButtonFrame:Unlock()
end

if af.Locked then
af:Lock()
end

aa.AddSignal(af.ButtonFrame.UIElements.Main.MouseButton1Click,function()
if ag then
task.spawn(function()
aa.SafeCallback(af.Callback)
end)
end
end)
return af.__type,af
end

return ac end function a.F()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

local ae=game:GetService"UserInputService"

function aa.New(af,ag,ah,ai,aj,ak,al)
local am={
GlassSpritesheet={
Id="rbxassetid://77297718671545",
MirroredId="rbxassetid://92258969882244",
Size=Vector2.new(102,128),
Total=80,
Cols=10,
},
}

function am.GetGlassFrame(an,ao:number):(string,Vector2,Vector2)
local ap=am.GlassSpritesheet
local aq:number

if ao<=0.4 then
aq=math.floor((ao/0.4)*(ap.Total-1))
elseif ao<0.6 then
aq=ap.Total-1
else
aq=math.floor(((ao-0.6)/0.4)*(ap.Total-1))
end

aq=math.clamp(aq,0,ap.Total-1)

local ar=ao>=0.6
if ar then
aq=(ap.Total-1)-aq
end

local as=ar and ap.MirroredId or ap.Id

return as,ap.Size,Vector2.new((aq%ap.Cols)*ap.Size.X,math.floor(aq/ap.Cols)*ap.Size.Y)
end

local an=12
local ao
if ag and ag~=""then
ao=ac("ImageLabel",{
Size=UDim2.new(0,13,0,13),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Image=ab.Icon(ag)[1],
ImageRectOffset=ab.Icon(ag)[2].ImageRectPosition,
ImageRectSize=ab.Icon(ag)[2].ImageRectSize,
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
})
end

local ap=ac("Frame",{
Size=UDim2.new(0,2,0,26),
BackgroundTransparency=1,
Parent=ai,
})

-- 开关内部是 13px 玻璃贴图 + 40x24 小轨道：
-- 渐变主题在这里挂 UIGradient 只会让颜色发白、并且被全局 Offset 动画每帧推着闪。
-- 标记成静态渐变，主题应用时只取纯色/静态渐变，不参与脉动。
ap:SetAttribute("WindUIStaticGradient",true)

local aq=ab.NewRoundFrame(an,"Squircle",{
ImageTransparency=0.85,
ThemeTag={
ImageColor3="Text",
},
Parent=ap,
Size=UDim2.new(0,ak and(52)or(40.8),0,24),
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(0,0,0.5,0),
Name="ToggleFrame",
},{
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Toggle",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(an,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ImageColor3=Color3.new(1,1,1),
ImageTransparency=1,
},{
ac("UIGradient",{
Rotation=90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
}),
}),


ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(0,ak and 30 or 20,0,20),
Position=UDim2.new(0,2,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
ImageTransparency=1,
Name="Frame",
},{
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Bar",
},{
ab.New("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundColor3=Color3.new(1,1,1),
Name="Highlight",
BackgroundTransparency=1,
},{
ab.NewRoundFrame(9999,"SquircleGlass",{
Size=UDim2.new(1,1,1,1),
ImageColor3=Color3.new(1,1,1),
Name="SquircleGlass",
ImageTransparency=0.5,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
}),
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="GlassBackground",
ImageTransparency=0,
ThemeTag={
ImageColor3="ElementBackground",
},
ZIndex=-1,
}),
ac("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Glass",
ImageTransparency=0,
},{
ac("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),






ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="BarOverlay",
ThemeTag={
ImageColor3="ToggleBar",
},
ZIndex=999,
}),
}),
ao,
ac("UIScale",{
Scale=1,
}),
}),
}),
ac("TextButton",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Name="Hitbox",
Text="",
}),
})

local ar
local as

local at=ak and 30 or 20
local au=aq.Size.X.Offset
local visualOn=af==true

-- 开关轨道内的 O / I：放在白色滑钮旁边，不放在滑钮里
-- 关闭：滑钮在左、字在右；开启：字在左、滑钮在右
-- 传表 {On="I",Off="O"}；拖动滑钮时字立刻隐藏，不做动画
-- 传字符串：字画在轨道左侧，开启显示、关闭隐藏
local trackLabel
local knobLetter
local labelOn,labelOff,labelHideOff
local labelOnX,labelOffX
do
local labelText=al and(al.Label or al.LabelText)
if type(labelText)=="table"then
labelOn=tostring(labelText.On or labelText[1]or"I")
labelOff=tostring(labelText.Off or labelText[2]or"O")
local labelW=math.max(au-at-4,10)
labelOnX=2
labelOffX=math.max(au-2-labelW,2)
knobLetter=ac("TextLabel",{
BackgroundTransparency=1,
Size=UDim2.new(0,labelW,1,0),
Position=UDim2.new(0,labelOffX,0,0),
Text=labelOff,
TextSize=tonumber(al.LabelSize)or 12,
FontFace=Font.new(ab.Font,Enum.FontWeight.Bold),
TextXAlignment="Center",
TextYAlignment="Center",
TextColor3=Color3.fromRGB(150,150,155),
ZIndex=2,
})
knobLetter.Parent=aq
elseif labelText and tostring(labelText)~=""then
trackLabel=ac("TextLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Text=tostring(labelText),
TextSize=tonumber(al.LabelSize)or 13,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextYAlignment="Center",
ThemeTag={TextColor3="ToggleBar"},
TextTransparency=1,
ZIndex=1,
})
ac("UIPadding",{
PaddingLeft=UDim.new(0,8),
Parent=trackLabel,
})
trackLabel.Parent=aq
if aq.Frame then
aq.Frame.ZIndex=2
end
end
end

local function SolidThemeColor(prop,fallback)
local value=ab.GetThemeProperty(prop,ab.Theme)
if typeof(value)=="table"and value.Color then
return ab.GetAverageColor(value)
end
if typeof(value)=="Color3"then
return value
end
return fallback or Color3.new(1,1,1)
end

-- 玻璃层（滑钮上的高光贴图）只用纯色：
-- 渐变主题下原来的 SetThemeTag 会把整张玻璃贴图染成白色，还会残留 LibraryGradient。
function am.SyncGlassColor(self,duration)
local glass=aq.Frame.Bar.Highlight.Glass
if not glass or not glass.Parent then
return
end
local stale=glass:FindFirstChild"LibraryGradient"
if stale then
ab.AnimatedGradients[stale]=nil
stale:Destroy()
end
ad(glass,duration or 0.15,{
ImageColor3=SolidThemeColor(visualOn and"Toggle"or"Text",glass.ImageColor3),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

ab:OnThemeChange(function()
if aq and aq.Parent then
am:SyncGlassColor(0.25)
end
end)

function am.Set(av,aw,ax,ay)
visualOn=aw and true or false
if knobLetter then
knobLetter.Text=visualOn and labelOn or labelOff
knobLetter.TextColor3=visualOn and Color3.new(1,1,1)or Color3.fromRGB(150,150,155)
knobLetter.TextTransparency=0
knobLetter.Position=UDim2.new(0,visualOn and labelOnX or labelOffX,0,0)
end
if trackLabel then
if visualOn then
trackLabel.Text=labelOn
ad(trackLabel,0.12,{TextTransparency=0}):Play()
elseif labelHideOff then
ad(trackLabel,0.12,{TextTransparency=1}):Play()
else
trackLabel.Text=labelOff
ad(trackLabel,0.12,{TextTransparency=0}):Play()
end
end
if not ay then
if aw then
ad(aq.Frame,0.35,{
Position=UDim2.new(0,au-at-2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
am:SyncGlassColor(0.15)

ad(
aq.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
else
ad(aq.Frame,0.35,{
Position=UDim2.new(0,2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
am:SyncGlassColor(0.15)
ad(
aq.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
else
if aw then
aq.Frame.Position=UDim2.new(0,au-at-2,0.5,0)
else
aq.Frame.Position=UDim2.new(0,2,0.5,0)
end
end

if aw then
ad(aq.Layer,0.1,{
ImageTransparency=0,
}):Play()
am:SyncGlassColor(0.1)
ad(
aq.Frame.Bar.Highlight.Glass,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ao then
ad(ao,0.1,{
ImageTransparency=0,
}):Play()
end

local az,aA,aB=am:GetGlassFrame(1)

aq.Frame.Bar.Highlight.Glass.Image=az
aq.Frame.Bar.Highlight.Glass.ImageRectSize=aA
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=aB
else
ad(aq.Layer,0.1,{
ImageTransparency=1,
}):Play()
am:SyncGlassColor(0.1)
ad(
aq.Frame.Bar.Highlight.Glass,
0.1,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ao then
ad(ao,0.1,{
ImageTransparency=1,
}):Play()
end

local az,aA,aB=am:GetGlassFrame(0)

aq.Frame.Bar.Highlight.Glass.Image=az
aq.Frame.Bar.Highlight.Glass.ImageRectSize=aA
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=aB
end

ax=ax~=false

task.spawn(function()
if aj and ax then
ab.SafeCallback(aj,aw)
end
end)
end

function am.Animate(av,aw,ax)
local aW=al.Window
local aX=os.clock()
-- 上一次拖拽如果没收到 InputEnded（切页/失焦/手机触摸被系统吞），
-- Window.IsToggleDragging 会一直挂着：所有开关都拖不动，滑钮还会卡在 1.5 倍大小。
if aW.IsToggleDragging and(aX-(aW.__toggleDragStarted or 0))>0.4 then
if aW.__toggleDragCleanup then
pcall(aW.__toggleDragCleanup)
end
aW.IsToggleDragging=false
end
if not al.Window.IsToggleDragging then
al.Window.IsToggleDragging=true
al.Window.__toggleDragStarted=aX
aW.__toggleDragCleanup=function()
if ar then
ar:Disconnect()
ar=nil
end
if as then
as:Disconnect()
as=nil
end
if aq and aq.Parent then
aq.Frame.Bar.UIScale.Scale=1
aq.Frame.Bar.Highlight.BarOverlay.ImageTransparency=0
end
end

local ay=aw.Position.X
local az=aw.Position.Y
local aA=aq.Frame.Position.X.Offset
local aB=false
local b=false
local stillDragging=true
local offColor=SolidThemeColor("Text",aq.ImageColor3)
local onColor=SolidThemeColor("Toggle",aq.Layer.ImageColor3)

if trackLabel then
trackLabel.TextTransparency=1
end
if knobLetter then
knobLetter.TextTransparency=1
end

ad(
aq.Frame.Bar.UIScale,
0.28,
{Scale=1.5},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
aq.Frame.Bar.Highlight.BarOverlay,
0.28,
{ImageTransparency=0.86},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ar then
ar:Disconnect()
end

ar=ae.InputChanged:Connect(function(d)
if not al.Window.IsToggleDragging then
return
end
if
d.UserInputType~=Enum.UserInputType.MouseMovement
and d.UserInputType~=Enum.UserInputType.Touch
then
return
end
if aB then
return
end

local f=math.abs(d.Position.X-ay)
math.abs(d.Position.Y-az)

if not b and f>8 then
b=true
end

local g=d.Position.X-ay
local h=math.max(2,math.min(aA+g,au-at-2))

local i=math.clamp((h-2)/(au-at-4),0,1)

ad(aq.Layer,0.12,{
ImageTransparency=1-i,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ad(aq.Frame.Bar.Highlight.Glass,0.12,{
ImageColor3=offColor:Lerp(onColor,i),
ImageTransparency=0.85*(1-i),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

local l,m,p=am:GetGlassFrame(i)
aq.Frame.Bar.Highlight.Glass.Image=l
aq.Frame.Bar.Highlight.Glass.ImageRectSize=m
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=p

ad(aq.Frame,0.12,{
Position=UDim2.new(0,h,0.5,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

if as then
as:Disconnect()
end

as=ae.InputEnded:Connect(function(d)
stillDragging=false
if not al.Window.IsToggleDragging then
-- 全局标记已被清掉（看门狗或别的开关收尾），这里仍然把本开关的视觉复位，
-- 否则 UIScale 会永远停在 1.5，滑钮看起来比轨道还大。
if ar then
ar:Disconnect()
ar=nil
end
if as then
as:Disconnect()
as=nil
end
if aq and aq.Parent then
aq.Frame.Bar.UIScale.Scale=1
aq.Frame.Bar.Highlight.BarOverlay.ImageTransparency=0
end
return
end
if
d.UserInputType~=Enum.UserInputType.MouseButton1
and d.UserInputType~=Enum.UserInputType.Touch
then
return
end

al.Window.IsToggleDragging=false
al.Window.__toggleDragCleanup=nil

if ar then
ar:Disconnect()
ar=nil
end
if as then
as:Disconnect()
as=nil
end

al.WindUI.CurrentInput=nil

if aB then
return
end

if not b then
ax:Set(not ax.Value,true,false)
else
local f=aq.Frame.Position.X.Offset
local g=f+at/2
local h=g>au/2
ax:Set(h,true,false)
end

ad(
aq.Frame.Bar.UIScale,
0.23,
{Scale=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
aq.Frame.Bar.Highlight.BarOverlay,
0.23,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end)
task.delay(8,function()
if aW.IsToggleDragging and aW.__toggleDragStarted==aX then
aW.IsToggleDragging=false
if aW.__toggleDragCleanup then
pcall(aW.__toggleDragCleanup)
end
aW.__toggleDragCleanup=nil
end
if stillDragging and aq and aq.Parent then
-- 这个开关自己一直没收到抬手（切页/失焦/系统吞触摸）：
-- 直接把放大的滑钮复位，不然它会永远比轨道大一圈。
aq.Frame.Bar.UIScale.Scale=1
aq.Frame.Bar.Highlight.BarOverlay.ImageTransparency=0
end
end)
end
end

return ap,am
end

return aa end
 function a.G()

local aa={}

local ab=a.load'd'local ac=
ab.New
local ad=ab.Tween


function aa.New(ae,af,ag,ah,ai,aj)
local ak={}

af=af or"sfsymbols:checkmark"

local al=9

local am=ab.Image(
af,
af,
0,
(aj and aj.Window.Folder or"Temp"),
"Checkbox",
true,
false,
"CheckboxIcon"
)
am.Size=UDim2.new(1,-26+ag,1,-26+ag)
am.AnchorPoint=Vector2.new(0.5,0.5)
am.Position=UDim2.new(0.5,0,0.5,0)


local an=ab.NewRoundFrame(al,"Squircle",{
ImageTransparency=.85,
ThemeTag={
ImageColor3="Text"
},
Parent=ah,
Size=UDim2.new(0,26,0,26),
},{
ab.NewRoundFrame(al,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Checkbox",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(al,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ThemeTag={
ImageColor3="CheckboxBorder",
ImageTransparency="CheckboxBorderTransparency",
},
},{







}),

am,
},true)

function ak.Set(ao,ap)
if ap then
ad(an.Layer,0.06,{
ImageTransparency=0,
}):Play()



ad(am.ImageLabel,0.06,{
ImageTransparency=0,
}):Play()
else
ad(an.Layer,0.05,{
ImageTransparency=1,
}):Play()



ad(am.ImageLabel,0.06,{
ImageTransparency=1,
}):Play()
end

task.spawn(function()
if ai then
ab.SafeCallback(ai,ap)
end
end)
end

return an,ak
end


return aa end function a.H()
local aa=a.load'd'local ab=
aa.New local ac=
aa.Tween

local ad=a.load'F'.New
local ae=a.load'G'.New

local af={}

function af.New(ag,ah)
local ai={
__type="Toggle",
Title=ah.Title or"Toggle",
Desc=ah.Desc or nil,
Locked=ah.Locked or false,
LockedTitle=ah.LockedTitle,
Value=ah.Value,
Icon=ah.Icon or nil,
IconSize=ah.IconSize or 23,
Type=ah.Type or"Toggle",
Callback=ah.Callback or function()end,
UIElements={},
}
-- ===== 可选的颜色调节（开关左边一个小色块，点开就是 Colorpicker 的 UI）=====
-- 用法：
--   :Toggle{ Title="...", Colorpicker=true, Color=Color3.fromRGB(...), OnColorChange=function(c,t)end }
-- 也支持传表：Colorpicker={ Value=Color3, Transparency=0, Title="描边颜色", Callback=function(c,t)end }
local colorSetting=ah.Colorpicker
-- Colorpicker=true / 传表 / 直接给 Color（Color3）/ 给了 OnColorChange，都会显示色块
local colorEnabled=(colorSetting~=nil and colorSetting~=false)
or typeof(ah.Color)=="Color3"
or type(ah.OnColorChange)=="function"

local colorValue=ah.Color
local colorTransparency=ah.Transparency
local colorTitle,colorCallback

if type(colorSetting)=="table"then
colorValue=colorSetting.Value or colorSetting.Default or colorValue
colorTransparency=colorSetting.Transparency or colorTransparency
colorTitle=colorSetting.Title
colorCallback=colorSetting.Callback
end

if typeof(colorValue)~="Color3"then
-- 没传颜色就跟主题主色走，避免每个开关都从纯白开始
local primary=aa.GetThemeProperty("Primary",aa.Theme)
if typeof(primary)=="table"and primary.Color then
primary=aa.GetAverageColor(primary)
end
colorValue=typeof(primary)=="Color3"and primary or Color3.fromRGB(0,145,255)
end

colorTransparency=math.clamp(tonumber(colorTransparency)or 0,0,1)

if colorEnabled then
ai.Color=colorValue
ai.ColorTransparency=colorTransparency
end

local hasKeybind=ah.Keybind~=nil and ah.Keybind~=false
local switchWidth=(ai.Type=="Checkbox")and 26 or(ah.Window.NewElements and 52 or 40.8)
local colorButtonSize=24
local colorOffset=colorEnabled and(colorButtonSize+12)or 0

ai.ToggleFrame=a.load'C'{
Title=ai.Title,
Desc=ai.Desc,




Window=ah.Window,
Parent=ah.Parent,
TextOffset=(52)+((hasKeybind)and 64 or 0)+colorOffset,
Hover=false,
Tab=ah.Tab,
Index=ah.Index,
ElementTable=ai,
ParentConfig=ah,
Tags=ah.Tags,
}

local aj=true

if ai.Value==nil then
ai.Value=false
end

function ai.Lock(ak)
ai.Locked=true
aj=false
return ai.ToggleFrame:Lock(ai.LockedTitle)
end
function ai.Unlock(ak)
ai.Locked=false
aj=true
return ai.ToggleFrame:Unlock()
end

if ai.Locked then
ai:Lock()
end

local ak=ai.Value

local al,am
if ai.Type=="Toggle"then
al,am=ad(
ak,
ai.Icon,
ai.IconSize,
ai.ToggleFrame.UIElements.Main,
ai.Callback,
ah.Window.NewElements,
ah
)
elseif ai.Type=="Checkbox"then
al,am=ae(
ak,
ai.Icon,
ai.IconSize,
ai.ToggleFrame.UIElements.Main,
ai.Callback,
ah
)
else
error("Unknown Toggle Type: "..tostring(ai.Type))
end

al.AnchorPoint=Vector2.new(1,ah.Window.NewElements and 0 or 0.5)
al.Position=UDim2.new(1,0,ah.Window.NewElements and 0 or 0.5,0)

-- 颜色按钮：贴在开关左边（和 keybind 胶囊同一套摆法），点开复用 Colorpicker 的 UI
local colorSwatch,applyColor,openPicker
if colorEnabled then
local colorBtn=ab("TextButton",{
Name="Colorpicker",
Size=UDim2.new(0,colorButtonSize,0,colorButtonSize),
AnchorPoint=Vector2.new(1,ah.Window.NewElements and 0 or 0.5),
Position=UDim2.new(1,-(switchWidth+8),ah.Window.NewElements and 0 or 0.5,0),
BackgroundTransparency=1,
AutoButtonColor=false,
Text="",
ZIndex=12,
})

colorSwatch=aa.NewRoundFrame(8,"Squircle",{
Name="Swatch",
Size=UDim2.new(1,0,1,0),
ImageColor3=colorValue,
ImageTransparency=colorTransparency,
})
colorSwatch.Parent=colorBtn

local colorOutline=aa.NewRoundFrame(8,"SquircleGlass",{
Name="Outline",
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0.85,
})
colorOutline.Parent=colorBtn

colorBtn.Parent=ai.ToggleFrame.UIElements.Main

applyColor=function(c,t)
if typeof(c)~="Color3"then
return
end

colorValue=c
if t~=nil then
colorTransparency=math.clamp(tonumber(t)or 0,0,1)
end

ai.Color=colorValue
ai.ColorTransparency=colorTransparency

if colorSwatch and colorSwatch.Parent then
colorSwatch.ImageColor3=colorValue
colorSwatch.ImageTransparency=colorTransparency
end

if colorCallback then
aa.SafeCallback(colorCallback,colorValue,colorTransparency)
end
if ah.OnColorChange then
aa.SafeCallback(ah.OnColorChange,colorValue,colorTransparency)
end
end

local pickerOpen=false

openPicker=function()
if not aj or pickerOpen then
return
end

local window=ah.Window
local windui=ah.WindUI
if not window or not windui then
return
end

pickerOpen=true

local liveScale=(windui.UIScaleObj and windui.UIScaleObj.Scale)or windui.UIScale or 1

local config={
Title=colorTitle or(ai.Title.." · 颜色"),
Value=colorValue,
Transparency=colorTransparency,
Width=type(colorSetting)=="table"and tonumber(colorSetting.Width)or nil,
UIScale=liveScale,
UIElements={},
IsShowed=false,
}

local ok,picker=pcall(function()
return a.load'S'.Colorpicker(ai,config,window,windui,applyColor)
end)

if ok and picker and picker.ColorpickerFrame then
local pickerFrame=picker.ColorpickerFrame
pickerFrame:Open()

local container=pickerFrame.UIElements and pickerFrame.UIElements.MainContainer

-- 窗口收起时把面板一起关掉，避免下次开窗还挂着一个旧面板
local winMain=window.UIElements and window.UIElements.Main and window.UIElements.Main.Main
local visibleConn
if winMain then
visibleConn=winMain:GetPropertyChangedSignal("Visible"):Connect(function()
if not winMain.Visible then
pcall(function()
pickerFrame:Close()()
end)
end
end)
end

if container then
aa.AddSignal(container.Destroying,function()
pickerOpen=false
if visibleConn then
visibleConn:Disconnect()
visibleConn=nil
end
end)
else
pickerOpen=false
if visibleConn then
visibleConn:Disconnect()
end
end
else
pickerOpen=false
warn("[ WindUI ] Toggle 颜色选择器打开失败: "..tostring(picker))
end
end

aa.AddSignal(colorBtn.MouseButton1Click,openPicker)

aa.AddSignal(colorBtn.MouseEnter,function()
ac(colorOutline,0.12,{ImageTransparency=0.55}):Play()
end)
aa.AddSignal(colorBtn.MouseLeave,function()
ac(colorOutline,0.12,{ImageTransparency=0.85}):Play()
end)

ai.UIElements.ColorButton=colorBtn
ai.UIElements.ColorSwatch=colorSwatch
end

-- 外部也能直接打开这个开关的颜色面板（没开颜色功能时是无操作）
function ai.OpenColorpicker(an)
if openPicker then
return openPicker()
end
end

-- ===== 开关左侧的 keybind 胶囊：点它设键，按键切换开关 =====
if hasKeybind then
ai.Keybind=type(ah.Keybind)=="string"and ah.Keybind or""

local uis=game:GetService"UserInputService"

local keyPill=ab("TextButton",{
Name="Keybind",
Size=UDim2.new(0,46,0,24),
AnchorPoint=Vector2.new(1,ah.Window.NewElements and 0 or 0.5),
Position=UDim2.new(1,-(switchWidth+8+colorOffset),ah.Window.NewElements and 0 or 0.5,0),
BackgroundTransparency=1,
AutoButtonColor=false,
Text="",
ZIndex=12,
},{
aa.NewRoundFrame(8,"Squircle",{
Name="Surface",
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},
}),
aa.NewRoundFrame(8,"SquircleGlass",{
Name="Outline",
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0.9,
}),
ab("TextLabel",{
Name="Label",
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Text="--",
TextSize=12,
TextXAlignment="Center",
TextYAlignment="Center",
TextTransparency=0.1,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="Text",
},
ZIndex=13,
}),
})
keyPill.Parent=ai.ToggleFrame.UIElements.Main

local keyLabel=keyPill.Label
local capturing=false

local keyOutline=keyPill:FindFirstChild("Outline")

local function refreshKey()
keyLabel.Text=(ai.Keybind~=""and ai.Keybind)or"--"
task.defer(function()
if not keyPill.Parent then
return
end
local w=keyLabel.TextBounds.X
if w and w>0 then
keyPill.Size=UDim2.new(0,math.max(40,math.ceil(w)+18),0,24)
end
end)
end
refreshKey()

local function stopCapture()
capturing=false
refreshKey()
if keyOutline then
ac(keyOutline,0.12,{ImageTransparency=0.9}):Play()
end
end

aa.AddSignal(keyPill.InputBegan,function(input)
if input.UserInputType~=Enum.UserInputType.MouseButton1
and input.UserInputType~=Enum.UserInputType.Touch then
return
end
if capturing then
stopCapture()
return
end
capturing=true
keyLabel.Text="..."
if keyOutline then
ac(keyOutline,0.12,{ImageTransparency=0.45}):Play()
end
end)

aa.AddSignal(uis.InputBegan,function(input)
if input.UserInputType~=Enum.UserInputType.Keyboard then
return
end

if capturing then
if input.KeyCode==Enum.KeyCode.Escape then
stopCapture()
else
ai.Keybind=input.KeyCode.Name
capturing=false
refreshKey()
if keyOutline then
ac(keyOutline,0.12,{ImageTransparency=0.9}):Play()
end
end
return
end

if ai.Keybind~=""and input.KeyCode.Name==ai.Keybind then
if uis:GetFocusedTextBox()then
return
end
ai:Set(not ai.Value,nil,false)
end
end)

function ai.SetKeybind(an,key)
ai.Keybind=tostring(key or"")
refreshKey()
end

function ai.GetKeybind(an)
return ai.Keybind
end
end

function ai.Set(an,ao,ap,aq)
if aj then
am:Set(ao,ap,aq or false)
ak=ao
ai.Value=ao
end
end

-- 外部改色：会同步色块并触发 Colorpicker 的 Callback / OnColorChange
function ai.SetColor(an,color,transparency)
if typeof(color)=="Color3"then
if applyColor then
applyColor(color,transparency)
else
ai.Color=color
ai.ColorTransparency=tonumber(transparency)or ai.ColorTransparency or 0
end
end
return ai
end

function ai.GetColor(an)
return ai.Color,ai.ColorTransparency
end

ai:Set(ak,false,ah.Window.NewElements)

local an=ah.WindUI.GenerateGUID()

if ah.Window.NewElements and am.Animate then
if ai.Type=="Toggle"then
aa.AddSignal(al.ToggleFrame.Hitbox.InputBegan,function(ao)
if
not ah.Window.IsToggleDragging
and(
ao.UserInputType==Enum.UserInputType.MouseButton1
or ao.UserInputType==Enum.UserInputType.Touch
)
then
if ah.WindUI.CurrentInput and ah.WindUI.CurrentInput~=an then
return
end

ah.WindUI.CurrentInput=an
am:Animate(ao,ai)
end
end)
end





else
if ai.Type=="Toggle"then
aa.AddSignal(al.ToggleFrame.Hitbox.MouseButton1Click,function()
ai:Set(not ai.Value,nil,ah.Window.NewElements)
end)
elseif ai.Type=="Checkbox"then
aa.AddSignal(al.MouseButton1Click,function()
ai:Set(not ai.Value,nil,ah.Window.NewElements)
end)
end
end

return ai.__type,ai
end

return af end function a.I()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ac=aa(game:GetService"UserInputService")
local ad=aa(game:GetService"RunService")

local ae=a.load'd'
local af=ae.New
local ag=ae.Tween

local ah={}

local ai=false

function ah.New(aj,ak)
local al={
__type="Slider",
Title=ak.Title or nil,
Desc=ak.Desc or nil,
Locked=ak.Locked or nil,
LockedTitle=ak.LockedTitle,
Value=ak.Value or{},
Icons=ak.Icons or nil,
IsTooltip=ak.IsTooltip or false,
IsTextbox=ak.IsTextbox,
Step=ak.Step or 1,
Callback=ak.Callback or function()end,
UIElements={},
IsFocusing=false,

Width=ak.Width or 130,
TextBoxWidth=ak.Window.NewElements and 40 or 30,
ThumbSize=13,
IconSize=26,
}
if al.Icons=={}then
al.Icons={
From="sfsymbols:sunMinFill",
To="sfsymbols:sunMaxFill",
}
end
if al.IsTextbox==nil and al.Title==nil then
al.IsTextbox=false
else
al.IsTextbox=al.IsTextbox~=false
end

local am
local an
local ao
local ap=al.Value.Default or al.Value.Min or 0

local aq=ap
local ar=(ap-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0))

local as=true
local at=al.Step%1~=0

local function FormatValue(au)
if at then
return tonumber(string.format("%.2f",au))
end
return math.floor(au+0.5)
end

local function CalculateValue(au)
if at then
return math.floor(au/al.Step+0.5)*al.Step
else
return math.floor(au/al.Step+0.5)*al.Step
end
end

local au,av
local aw=50
if al.Icons then
if al.Icons.From then
au=ae.Image(
al.Icons.From,
al.Icons.From,
0,
ak.Window.Folder,
"SliderIconFrom",
true,
true,
"SliderIconFrom"
)
au.Size=UDim2.new(0,al.IconSize,0,al.IconSize)
aw=aw+al.IconSize-2
end
if al.Icons.To then
av=ae.Image(
al.Icons.To,
al.Icons.To,
0,
ak.Window.Folder,
"SliderIconTo",
true,
true,
"SliderIconTo"
)
av.Size=UDim2.new(0,al.IconSize,0,al.IconSize)
aw=aw+al.IconSize-2
end
end
al.SliderFrame=a.load'C'{
Title=al.Title,
Desc=al.Desc,
Parent=ak.Parent,
TextOffset=al.Width,
Hover=false,
Tab=ak.Tab,
Index=ak.Index,
Window=ak.Window,
ElementTable=al,
ParentConfig=ak,
Tags=ak.Tags,
}

al.UIElements.SliderIcon=ae.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.95,
Size=UDim2.new(1,not al.IsTextbox and-aw or(-al.TextBoxWidth-8),0,4),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Frame",
ThemeTag={
ImageColor3="Text",
},
},{
ae.NewRoundFrame(99,"Squircle",{
Name="Frame",
Size=UDim2.new(ar,0,1,0),
ImageTransparency=0.1,
ThemeTag={
ImageColor3="Slider",
},
},{
ae.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(
0,
ak.Window.NewElements and(al.ThumbSize*2)or(al.ThumbSize+2),
0,
ak.Window.NewElements and(al.ThumbSize+4)or(al.ThumbSize+2)
),
Position=UDim2.new(1,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="SliderThumb",
},
Name="Thumb",
},{
ae.NewRoundFrame(999,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
Name="Highlight",
ImageTransparency=0.5,
}),
}),
}),
})

al.UIElements.SliderContainer=af("Frame",{
Size=UDim2.new(al.Title==nil and 1 or 0,al.Title==nil and 0 or al.Width,0,0),
AutomaticSize="Y",
Position=UDim2.new(1,al.IsTextbox and(ak.Window.NewElements and-16 or 0)or 0,0.5,0),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
Parent=al.SliderFrame.UIElements.Main,
},{
af("UIListLayout",{
Padding=UDim.new(0,al.Title~=nil and 12 or 20),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=al.Icons
and(al.Icons.From and(al.Icons.To and"Center"or"Left")or al.Icons.To and"Right")
or"Center",
}),
au,
al.UIElements.SliderIcon,
av,
af("TextBox",{
Size=UDim2.new(0,al.TextBoxWidth,0,0),
TextXAlignment="Left",
Text=FormatValue(ap),
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.4,
AutomaticSize="Y",
TextSize=15,
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
LayoutOrder=-1,
Visible=al.IsTextbox,
}),
})

local ax
if al.IsTooltip then
ax=a.load'B'.New(
ap,
al.UIElements.SliderIcon.Frame.Thumb,
true,
"Secondary",
"Small",
false
)
ax.Container.AnchorPoint=Vector2.new(0.5,1)
ax.Container.Position=UDim2.new(0.5,0,0,-8)
end

function al.Lock(ay)
al.Locked=true
as=false
return al.SliderFrame:Lock(al.LockedTitle)
end
function al.Unlock(ay)
al.Locked=false
as=true
return al.SliderFrame:Unlock()
end

if al.Locked then
al:Lock()
end


local ay=ak.Tab.UIElements.ContainerFrame

function al.Set(az,aA,aB)
if as then
if not al.IsFocusing and not ai and(not aB or(aB.UserInputType==Enum.UserInputType.MouseButton1 or aB.UserInputType==Enum.UserInputType.Touch)) then
if aB then
am=(aB.UserInputType==Enum.UserInputType.Touch)
ay.ScrollingEnabled=false
ai=true

local currentTouchPos=aB.Position
local moveConn
moveConn=ac.InputChanged:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then
currentTouchPos=input.Position
end
end)

local function updatePosition()
local f=am and currentTouchPos.X or ac:GetMouseLocation().X
local g=math.clamp((f-al.UIElements.SliderIcon.AbsolutePosition.X)/al.UIElements.SliderIcon.AbsoluteSize.X,0,1)
local rawVal=al.Value.Min+g*(al.Value.Max-al.Value.Min)
aA=CalculateValue(rawVal)
aA=math.clamp(aA,al.Value.Min or 0,al.Value.Max or 100)

local ratio=math.clamp((aA-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0)),0,1)
ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(ratio,0,1,0)}):Play()

if aA~=aq then
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end
end

updatePosition()

an=ad.RenderStepped:Connect(updatePosition)

ao=ac.InputEnded:Connect(function(f)
if(f.UserInputType==Enum.UserInputType.MouseButton1 or f.UserInputType==Enum.UserInputType.Touch)and aB==f then
if moveConn then
moveConn:Disconnect()
end
an:Disconnect()
ao:Disconnect()
ai=false
ay.ScrollingEnabled=true

ak.WindUI.CurrentInput=nil

if ak.Window.NewElements then
ag(al.UIElements.SliderIcon.Frame.Thumb,0.2,{
ImageTransparency=0,
Size=UDim2.new(
0,
ak.Window.NewElements and(al.ThumbSize*2)or(al.ThumbSize+2),
0,
ak.Window.NewElements and(al.ThumbSize+4)or(al.ThumbSize+2)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end
if ax then
ax:Close(false)
end
end
end)
else
aA=math.clamp(aA,al.Value.Min or 0,al.Value.Max or 100)
local b=math.clamp((aA-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0)),0,1)
aA=CalculateValue(al.Value.Min+b*(al.Value.Max-al.Value.Min))

ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(b,0,1,0)}):Play()
if aA~=aq then
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end
end
end
end
end

function al.SetMax(az,aA)
al.Value.Max=aA

local aB=tonumber(al.Value.Default)or aq
if aB>aA then
al:Set(aA)
else
local b=
math.clamp((aB-(al.Value.Min or 0))/(aA-(al.Value.Min or 0)),0,1)
ag(al.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(b,0,1,0)}):Play()
end
end

function al.SetMin(az,aA)
al.Value.Min=aA

local aB=tonumber(al.Value.Default)or aq
if aB<aA then
al:Set(aA)
else
local b=math.clamp((aB-aA)/((al.Value.Max or 100)-aA),0,1)
ag(al.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(b,0,1,0)}):Play()
end
end

ae.AddSignal(al.UIElements.SliderContainer.TextBox.FocusLost,function(az)
local aA=tonumber(al.UIElements.SliderContainer.TextBox.Text)
if aA then
al:Set(aA)
else
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aq)
if ax then
ax.TitleFrame.Text=FormatValue(aq)
end
end
end)

local az=ak.WindUI.GenerateGUID()

ae.AddSignal(al.UIElements.SliderContainer.InputBegan,function(aA)
if al.Locked or ai then
return
end
if
aA.UserInputType==Enum.UserInputType.MouseButton1
or aA.UserInputType==Enum.UserInputType.Touch
then
if ak.WindUI.CurrentInput and ak.WindUI.CurrentInput~=az then
return
end
ak.WindUI.CurrentInput=az

al:Set(ap,aA)


if ak.Window.NewElements then
ag(al.UIElements.SliderIcon.Frame.Thumb,0.24,{
ImageTransparency=0.85,
Size=UDim2.new(
0,
(ak.Window.NewElements and(al.ThumbSize*2)or al.ThumbSize)+8,
0,
al.ThumbSize+8
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
if ax then
ax:Open()
end

end
end)

return al.__type,al
end

return ah end function a.J()

local aa=a.load'd'
local ac=aa.New
local ad=aa.Tween

local ae={}

local function ToFiniteNumber(af)
local ag=tonumber(af)
if ag==nil or ag~=ag or math.abs(ag)==math.huge then
return nil
end

return ag
end

local function FormatNumber(af)
if af%1==0 then
return tostring(af)
end

return tostring(tonumber(string.format("%.2f",af)))
end

function ae.New(af,ag)
local ah=typeof(ag.Value)=="table"and ag.Value or{}
local ai=ToFiniteNumber(ah.Min)or ToFiniteNumber(ag.Min)or 0
local aj=ToFiniteNumber(ah.Max)or ToFiniteNumber(ag.Max)or 100

if ai>aj then
ai,aj=aj,ai
end

local ak=typeof(ag.Value)=="number"and ag.Value
or ToFiniteNumber(ah.Default)
or ToFiniteNumber(ag.Default)
or ai
ak=ToFiniteNumber(ak)or ai

local al=ag.Indeterminate==true

local am=ag.ShowValue
if am==nil then
am=not al
end

local an=math.max(ToFiniteNumber(ag.ValueWidth)or 44,0)

local ao={
__type="ProgressBar",
Title=ag.Title or"Progress",
Desc=ag.Desc or nil,
Value={
Min=ai,
Max=aj,
Default=math.clamp(ak,ai,aj),
},
ShowValue=am,
DisplayMode=ag.DisplayMode or"Percent",
Format=ag.Format,
Animate=ag.Animate~=false,
AnimationDuration=math.max(ToFiniteNumber(ag.AnimationDuration)or 0.15,0),
Indeterminate=al,
IndeterminateText=ag.IndeterminateText or"",
Speed=math.max(ToFiniteNumber(ag.Speed)or 1,0.01),
ControlGap=math.max(ToFiniteNumber(ag.ControlGap)or 16,0),
UIElements={},

Width=math.max(ToFiniteNumber(ag.Width)or 160,0),
ValueWidth=an,
}

local function GetRatio(ap)
if ao.Value.Max==ao.Value.Min then
return ap>=ao.Value.Max and 1 or 0
end

return math.clamp((ap-ao.Value.Min)/(ao.Value.Max-ao.Value.Min),0,1)
end

local function GetValueText(ap,aq)
if ao.Indeterminate then
return tostring(ao.IndeterminateText)
end

local ar=aq*100

if typeof(ao.Format)=="function"then
local as,at=
pcall(ao.Format,ap,ar,ao.Value.Min,ao.Value.Max)

if as and at~=nil then
return tostring(at)
end
end

if ao.DisplayMode=="Value"then
return FormatNumber(ap)
elseif ao.DisplayMode=="Fraction"then
return FormatNumber(ap).."/"..FormatNumber(ao.Value.Max)
end

return tostring(math.floor(ar+0.5)).."%"
end

ao.ProgressBarFrame=a.load'C'{
Title=ao.Title,
Desc=ao.Desc,
Parent=ag.Parent,
TextOffset=ao.Width+ao.ControlGap,
Hover=false,
Tab=ag.Tab,
Index=ag.Index,
Window=ag.Window,
ElementTable=ao,
ParentConfig=ag,
Tags=ag.Tags,
}

ao.UIElements.Fill=aa.NewRoundFrame(99,"Squircle",{
Name="Fill",
Size=ao.Indeterminate and UDim2.new(0.3,0,1,0)
or UDim2.new(GetRatio(ao.Value.Default),0,1,0),
Position=ao.Indeterminate and UDim2.new(-0.3,0,0,0)or UDim2.new(0,0,0,0),
ThemeTag={
ImageColor3="ProgressBar",
},
})

ao.UIElements.Bar=aa.NewRoundFrame(99,"Squircle",{
Name="Bar",
Size=UDim2.new(1,ao.ShowValue and-(ao.ValueWidth+8)or 0,0,6),
ClipsDescendants=true,
ImageTransparency=0.9,
ThemeTag={
ImageColor3="ProgressBarTrack",
ImageTransparency="ProgressBarTrackTransparency",
},
},{
ao.UIElements.Fill,
})

ao.UIElements.Value=ac("TextLabel",{
Name="Value",
Size=UDim2.new(0,ao.ValueWidth,0,20),
BackgroundTransparency=1,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
Text=GetValueText(ao.Value.Default,GetRatio(ao.Value.Default)),
TextSize=14,
TextTransparency=0.25,
TextTruncate="AtEnd",
TextXAlignment="Right",
Visible=ao.ShowValue,
ThemeTag={
TextColor3="ProgressBarText",
},
})

ao.UIElements.Container=ac("Frame",{
Name="ProgressBarContainer",
Size=UDim2.new(0,ao.Width,0,36),
Position=UDim2.new(1,0,ag.Window.NewElements and 0 or 0.5,0),
AnchorPoint=Vector2.new(1,ag.Window.NewElements and 0 or 0.5),
BackgroundTransparency=1,
Parent=ao.ProgressBarFrame.UIElements.Main,
},{
ac("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
HorizontalAlignment="Right",
VerticalAlignment="Center",
}),
ao.UIElements.Bar,
ao.UIElements.Value,
})

if ao.Indeterminate then
local ap=ad(
ao.UIElements.Fill,
1/ao.Speed,
{Position=UDim2.new(1,0,0,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut,-1

)
aa.AddSignal(ao.UIElements.Bar.Destroying,function()
ap:Cancel()
end)
ap:Play()
end

local function Update(ap,aq)
local ar=ToFiniteNumber(ap)
if ar==nil then
return ao.Value.Default
end

ar=math.clamp(ar,ao.Value.Min,ao.Value.Max)
ao.Value.Default=ar

local as=GetRatio(ar)
local at=UDim2.new(as,0,1,0)

if ao.UIElements.Fill and not ao.Indeterminate then
if aq or not ao.Animate or ao.AnimationDuration<=0 then
ao.UIElements.Fill.Size=at
else
ad(
ao.UIElements.Fill,
ao.AnimationDuration,
{Size=at},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end

ao.UIElements.Value.Text=GetValueText(ar,as)

return ar
end

function ao.Set(ap,aq)
return Update(aq,false)
end

function ao.Get(ap)
return ao.Value.Default
end

function ao.GetPercentage(ap)
return GetRatio(ao.Value.Default)*100
end

function ao.SetRange(ap,aq,ar)
aq=ToFiniteNumber(aq)
ar=ToFiniteNumber(ar)

if aq==nil or ar==nil then
return ao.Value.Min,ao.Value.Max
end

if aq>ar then
aq,ar=ar,aq
end

ao.Value.Min=aq
ao.Value.Max=ar
Update(ao.Value.Default,false)

return aq,ar
end

function ao.SetMin(ap,aq)
aq=ToFiniteNumber(aq)
if aq==nil then
return ao.Value.Min
end

ao:SetRange(aq,math.max(aq,ao.Value.Max))
return ao.Value.Min
end

function ao.SetMax(ap,aq)
aq=ToFiniteNumber(aq)
if aq==nil then
return ao.Value.Max
end

ao:SetRange(math.min(ao.Value.Min,aq),aq)
return ao.Value.Max
end

Update(ao.Value.Default,true)

return ao.__type,ao
end

return ae end function a.K()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ac=aa(game:GetService"UserInputService")

local ad=a.load'd'
local ae=ad.New local af=
ad.Tween

local ag={
UICorner=6,
UIPadding=8,
}

local ah=a.load'w'.New

function ag.New(ai,aj)
local function NormalizeKeyCode(ak)
if typeof(ak)=="EnumItem"then
return ak.Name
elseif type(ak)=="string"then
return ak
else
return"F"
end
end

local ak={
__type="Keybind",
Title=aj.Title or"Keybind",
Desc=aj.Desc or nil,
Locked=aj.Locked or false,
LockedTitle=aj.LockedTitle,
Value=NormalizeKeyCode(aj.Value)or"F",
Callback=aj.Callback or function()end,
CanChange=aj.CanChange~=false,
Blacklist=aj.Blacklist or{},
Picking=false,
UIElements={},
}

local al={}

for am,an in next,ak.Blacklist do
table.insert(al,Enum.KeyCode[NormalizeKeyCode(an)])
end
table.insert(al,Enum.KeyCode[NormalizeKeyCode"Escape"])

local am=true

ak.KeybindFrame=a.load'C'{
Title=ak.Title,
Desc=ak.Desc,
Parent=aj.Parent,
TextOffset=85,
Hover=ak.CanChange,
Tab=aj.Tab,
Index=aj.Index,
Window=aj.Window,
ElementTable=ak,
ParentConfig=aj,
Tags=aj.Tags,
}

ak.UIElements.Keybind=ah(
ak.Value,
nil,
ak.KeybindFrame.UIElements.Main,
nil,
aj.Window.NewElements and 12 or 10
)

local textLabel=ak.UIElements.Keybind.Frame.Frame.TextLabel
textLabel.TextXAlignment="Center"
if ak.UIElements.Keybind.Frame.Frame:FindFirstChild"UIListLayout"then
ak.UIElements.Keybind.Frame.Frame.UIListLayout.HorizontalAlignment="Center"
end

local keybindScale=ae("UIScale",{
Parent=ak.UIElements.Keybind,
Scale=0.85,
})

local function AnimateKeybind(targetWidth,scaleVal,duration,easingStyle)
af(ak.UIElements.Keybind,duration or 0.25,{
Size=UDim2.new(0,targetWidth,0,42)
},easingStyle or Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()

if keybindScale then
af(keybindScale,duration or 0.22,{
Scale=scaleVal or 0.85
},easingStyle or Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

local function UpdateKeybindSize(animate)
local tw=textLabel.TextBounds.X
if tw<=0 and textLabel.Text~=""then
tw=string.len(textLabel.Text)*9
end
local w=math.max(52,tw+32)
if animate then
AnimateKeybind(w,0.85,0.26,Enum.EasingStyle.Back)
else
ak.UIElements.Keybind.Size=UDim2.new(0,w,0,42)
end
end

UpdateKeybindSize(false)
task.defer(function() UpdateKeybindSize(false) end)

ak.UIElements.Keybind.AnchorPoint=Vector2.new(1,0.5)
ak.UIElements.Keybind.Position=UDim2.new(1,0,0.5,0)
ak.UIElements.Keybind.Interactable=false

ad.AddSignal(textLabel:GetPropertyChangedSignal"TextBounds",function()
if not ak.Picking then
UpdateKeybindSize(true)
end
end)
ad.AddSignal(textLabel:GetPropertyChangedSignal"Text",function()
if not ak.Picking then
UpdateKeybindSize(true)
end
end)

function ak.Lock(an)
ak.Locked=true
am=false
return ak.KeybindFrame:Lock(ak.LockedTitle)
end
function ak.Unlock(an)
ak.Locked=false
am=true
return ak.KeybindFrame:Unlock()
end

function ak.Set(an,ao)
local ap=NormalizeKeyCode(ao)
ak.Value=ap
textLabel.Text=ap
UpdateKeybindSize(true)
end

if ak.Locked then
ak:Lock()
end

local an

ad.AddSignal(ak.KeybindFrame.UIElements.Main.MouseButton1Click,function()
if am and ak.CanChange then
ak.Picking=true
textLabel.Text="..."

AnimateKeybind(68,0.95,0.22,Enum.EasingStyle.Back)

local ao
ao=ac.InputBegan:Connect(function(ap)
local aq

if ap.UserInputType==Enum.UserInputType.Keyboard then
if table.find(al,ap.KeyCode)then
aq=nil
return
else
aq=ap.KeyCode.Name
end
elseif
ap.UserInputType==Enum.UserInputType.MouseButton1
and not table.find(al,"MouseLeftButton")
then
aq="MouseLeftButton"
elseif
ap.UserInputType==Enum.UserInputType.MouseButton2
and not table.find(al,"MouseRightButton")
then
aq="MouseRightButton"
end

if an then
an:Disconnect()
end

an=ac.InputEnded:Connect(function(ar)
if
aq
and(
ar.KeyCode.Name==aq
or aq=="MouseLeft"and ar.UserInputType==Enum.UserInputType.MouseButton1
or aq=="MouseRight"and ar.UserInputType==Enum.UserInputType.MouseButton2
)
then
ak.Picking=false

textLabel.Text=aq
ak.Value=aq

local tw=textLabel.TextBounds.X
if tw<=0 and textLabel.Text~=""then
tw=string.len(textLabel.Text)*9
end
local w=math.max(52,tw+32)
AnimateKeybind(w,0.85,0.28,Enum.EasingStyle.Back)

ao:Disconnect()
an:Disconnect()
end
end)
end)
end
end)

ad.AddSignal(ac.InputBegan,function(ao,ap)
if ac:GetFocusedTextBox()then
return
end
if not am then
return
end
if ak.Picking then
return
end

if ao.UserInputType==Enum.UserInputType.Keyboard then
if ao.KeyCode.Name==ak.Value then
ad.SafeCallback(ak.Callback,ao.KeyCode.Name)
end
elseif ao.UserInputType==Enum.UserInputType.MouseButton1 and ak.Value=="MouseLeft"then
ad.SafeCallback(ak.Callback,"MouseLeft")
elseif ao.UserInputType==Enum.UserInputType.MouseButton2 and ak.Value=="MouseRight"then
ad.SafeCallback(ak.Callback,"MouseRight")
end
end)

return ak.__type,ak
end

return ag end function a.L()

local aa=a.load'd'local ac=
aa.New local ad=
aa.Tween

local ae={
UICorner=8,
UIPadding=8,
}local af=a.load'm'

.New
local ag=a.load'n'.New

function ae.New(ah,ai)
local aj={
__type="Input",
Title=ai.Title or"Input",
Desc=ai.Desc or nil,
Type=ai.Type or"Input",
Locked=ai.Locked or false,
LockedTitle=ai.LockedTitle,
InputIcon=ai.InputIcon or false,
Placeholder=ai.Placeholder or"Enter Text...",
Value=ai.Value or"",
Callback=ai.Callback or function()end,
ClearTextOnFocus=ai.ClearTextOnFocus or false,
UIElements={},

Width=150,
}

local ak=true

aj.InputFrame=a.load'C'{
Title=aj.Title,
Desc=aj.Desc,
Parent=ai.Parent,
TextOffset=aj.Width,
Hover=false,
Tab=ai.Tab,
Index=ai.Index,
Window=ai.Window,
ElementTable=aj,
ParentConfig=ai,
Tags=ai.Tags,
}

local al=ag(
aj.Placeholder,
aj.InputIcon,
aj.Type=="Textarea"and aj.InputFrame.UIElements.Container or aj.InputFrame.UIElements.Main,
aj.Type,
function(al)
aj:Set(al,true)
end,
nil,
ai.Window.NewElements and 12 or 10,
aj.ClearTextOnFocus
)

if aj.Type~="Textarea"then
al.Size=UDim2.new(0,aj.Width,0,36)
al.Position=UDim2.new(1,0,ai.Window.NewElements and 0 or 0.5,0)
al.AnchorPoint=Vector2.new(1,ai.Window.NewElements and 0 or 0.5)
else
al.Size=UDim2.new(1,0,0,148)
end






function aj.Lock(am)
aj.Locked=true
ak=false
return aj.InputFrame:Lock(aj.LockedTitle)
end
function aj.Unlock(am)
aj.Locked=false
ak=true
return aj.InputFrame:Unlock()
end

function aj.Set(am,an,ao)
if ak then
aj.Value=an
aa.SafeCallback(aj.Callback,an)

if not ao then
al.Frame.Frame.TextBox.Text=an
end
end
end

function aj.SetPlaceholder(am,an)
al.Frame.Frame.TextBox.PlaceholderText=an
aj.Placeholder=an
end

aj:Set(aj.Value)

if aj.Locked then
aj:Lock()
end

return aj.__type,aj
end

return ae end function a.M()

local aa=a.load'd'
local ae=aa.New

local af={}

function af.New(ag,ah)
local ai=ae("Frame",{
Size=ah.ParentType~="Group"and UDim2.new(1,0,0,1)or UDim2.new(0,1,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=.9,
ThemeTag={
BackgroundColor3="Text"
}
})
local aj=ae("Frame",{
Parent=ah.Parent,
Size=ah.ParentType~="Group"and UDim2.new(1,-7,0,7)or UDim2.new(0,7,1,-7),
BackgroundTransparency=1,
},{
ai
})

return"Divider",{__type="Divider",ElementFrame=aj}
end

return af end function a.N()
local aa={}

local ae=(cloneref or clonereference or function(ae)
return ae
end)

local af=ae(game:GetService"UserInputService")
local ag=ae(game:GetService"Players").LocalPlayer:GetMouse()
local ah=ae(game:GetService"Workspace").CurrentCamera local ai=

workspace.CurrentCamera

local aj=a.load'n'.New

local ak=a.load'd'
local al=ak.New
local am=ak.Tween

local an=0.67

function aa.New(ao,ap,aq,ar)
local as={}

if not ap.Callback then
ar="Menu"
end

ap.UIElements.UIListLayout=al("UIListLayout",{
Padding=UDim.new(0,aq.MenuPadding/1.5),
FillDirection="Vertical",
HorizontalAlignment="Center",
})

ap.UIElements.Menu=ak.NewRoundFrame(aq.MenuCorner,"Squircle",{
ThemeTag={
ImageColor3="DropdownBackground",
},
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
},{
al("UIPadding",{
PaddingTop=UDim.new(0,aq.MenuPadding),
PaddingLeft=UDim.new(0,aq.MenuPadding),
PaddingRight=UDim.new(0,aq.MenuPadding),
PaddingBottom=UDim.new(0,aq.MenuPadding),
}),
al("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.MenuPadding),
}),
al("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,ap.SearchBarEnabled and-aq.MenuPadding-aq.SearchBarHeight),

ClipsDescendants=true,
LayoutOrder=999,
Name="Frame",
},{
al("UICorner",{
CornerRadius=UDim.new(0,aq.MenuCorner-aq.MenuPadding),
}),
al("ScrollingFrame",{
Size=UDim2.new(1,0,1,0),
ScrollBarThickness=0,
ScrollingDirection="Y",
AutomaticCanvasSize="Y",
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
ScrollBarImageTransparency=1,
ZIndex=2,
},{
ap.UIElements.UIListLayout,
}),
}),
})

local ind=ak.NewRoundFrame(aq.MenuCorner-aq.MenuPadding,"Squircle",{
Size=UDim2.new(1,0,0,36),
Position=UDim2.new(0,0,0,0),
ImageTransparency=1,
ThemeTag={ImageColor3="DropdownTabBackground"},
ZIndex=1,
Active=false,
Visible=false,
Parent=ap.UIElements.Menu.Frame,
})
ap.UIElements.Indicator=ind

ak.AddSignal(ap.UIElements.Menu.Frame.ScrollingFrame:GetPropertyChangedSignal"CanvasPosition",function()
if ind.Visible and ap.CurrentSelectedTab and ap.CurrentSelectedTab.UIElements and ap.CurrentSelectedTab.UIElements.TabItem then
local tY=ap.CurrentSelectedTab.UIElements.TabItem.AbsolutePosition.Y-ap.UIElements.Menu.Frame.AbsolutePosition.Y
ind.Position=UDim2.new(0,0,0,tY)
end
end)

local shadow=al("ImageLabel",{
Name="Shadow",
Image="rbxassetid://8992230677",
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
Size=UDim2.new(1,90,1,90),
Position=UDim2.new(0.5,0,0.5,4),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ImageColor3=Color3.new(0,0,0),
ImageTransparency=1,
ZIndex=1,
Visible=false,
})
ap.UIElements.Shadow=shadow
ap.UIElements.Menu.ZIndex=2

ap.UIElements.MenuCanvas=al("Frame",{
Size=UDim2.new(0,ap.MenuWidth,0,300),
BackgroundTransparency=1,
Position=UDim2.new(-10,0,-10,0),
Visible=false,
Active=false,

Parent=ao.WindUI.DropdownGui,
AnchorPoint=Vector2.new(1,0),
},{
shadow,
ap.UIElements.Menu,
al("UISizeConstraint",{
MinSize=Vector2.new(170,0),
MaxSize=Vector2.new(300,400),
}),
})

local function RecalculateCanvasSize()
ap.UIElements.Menu.Frame.ScrollingFrame.CanvasSize=
UDim2.fromOffset(0,ap.UIElements.UIListLayout.AbsoluteContentSize.Y)
end

local function UpdatePosition(customH,animate)
local at=ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main
local au=ap.UIElements.MenuCanvas

local menuH=customH or au.AbsoluteSize.Y
local av=ah.ViewportSize.Y
-(at.AbsolutePosition.Y+at.AbsoluteSize.Y)
-aq.MenuPadding
-54
local aw=menuH+aq.MenuPadding

local ax=-54
if av<aw then
ax=aw-av-54
end

local targetPos=UDim2.new(
0,
at.AbsolutePosition.X+at.AbsoluteSize.X,
0,
at.AbsolutePosition.Y+at.AbsoluteSize.Y-ax+(aq.MenuPadding*2)
)

if animate then
am(au,0.22,{Position=targetPos},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
else
au.Position=targetPos
end
end

local function RecalculateListSize(animate)
local at=ao.WindUI.DropdownGui.AbsoluteSize.Y

local au=ap.UIElements.UIListLayout.AbsoluteContentSize.Y/ao.UIScale
local minH=ap.SearchBarEnabled and(aq.SearchBarHeight+(aq.MenuPadding*3))or(aq.MenuPadding*2)
local aw=math.clamp(au+minH,minH,at)
local targetSize=UDim2.fromOffset(ap.UIElements.MenuCanvas.AbsoluteSize.X,aw)

if animate then
am(ap.UIElements.MenuCanvas,0.22,{Size=targetSize},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
UpdatePosition(aw,true)
else
ap.UIElements.MenuCanvas.Size=targetSize
UpdatePosition(aw,false)
end
end

local at

function as.Display(au)
local av=ap.Values
local aw=""

if ap.Multi then
local ax={}
if typeof(ap.Value)=="table"then
for ay,az in ipairs(ap.Value)do
local aA=typeof(az)=="table"and az.Title or az
ax[aA]=true
end
end

for ay,az in ipairs(av)do
local aA=typeof(az)=="table"and az.Title or az
if ax[aA]then
aw=aw..aA..", "
end
end

if#aw>0 then
aw=aw:sub(1,#aw-2)
end
else
aw=typeof(ap.Value)=="table"and(ap.Value.Title or ap.Value[1])
or ap.Value
or""
end

local targetText=(aw==""and"--"or aw)

if ap.UIElements.Dropdown then
local textLabel=ap.UIElements.Dropdown.Frame.Frame.TextLabel
local parentFrame=ap.UIElements.Dropdown.Frame.Frame
parentFrame.ClipsDescendants=true

if textLabel.Text~=targetText then
if textLabel.Text=="" or textLabel.Text=="--" then
textLabel.Text=targetText
textLabel.Position=UDim2.new(0,0,0,0)
textLabel.TextTransparency=0
else
local tweenService=game:GetService("TweenService")
local outTween=tweenService:Create(textLabel,TweenInfo.new(0.14,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{
Position=UDim2.new(0,0,1,0),
TextTransparency=1
})
outTween:Play()
outTween.Completed:Connect(function()
textLabel.Text=targetText
textLabel.Position=UDim2.new(0,0,-1,0)
tweenService:Create(textLabel,TweenInfo.new(0.22,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
Position=UDim2.new(0,0,0,0),
TextTransparency=0
}):Play()
end)
end
end
end
end

local function Callback(au)
as:Display()
if ap.Locked then
return
end

if ap.Callback then
task.spawn(function()
if ap.Locked then
return
end
ak.SafeCallback(ap.Callback,ap.Value)
end)
else
task.spawn(function()
if ap.Locked then
return
end
ak.SafeCallback(au)
end)
end
end

function as.LockValues(au,av)
if not av then
return
end

for aw,ax in next,ap.Tabs do
if ax and ax.UIElements and ax.UIElements.TabItem then
local ay=ax.Name
local az=false

for aA,aB in next,av do
if ay==aB then
az=true
break
end
end

if az then
am(ax.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.6}):Play()
if ax.UIElements.TabIcon then
am(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.6}):Play()
end

ax.UIElements.TabItem.Active=false
ax.Locked=true
else
if ax.Selected then
am(ax.UIElements.TabItem,0.1,{ImageTransparency=an}):Play()

am(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ax.UIElements.TabIcon then
am(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
else
am(ax.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(
ax.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=ar=="Dropdown"and 0.4 or 0.05}
):Play()
if ax.UIElements.TabIcon then
am(
ax.UIElements.TabIcon.ImageLabel,
0.1,
{ImageTransparency=ar=="Dropdown"and 0.2 or 0}
):Play()
end
end

ax.UIElements.TabItem.Active=true
ax.Locked=false
end
end
end
end

function as.Refresh(au,av)
if ao.Window.Destroyed then
return
end

for aw,ax in next,ap.UIElements.Menu.Frame.ScrollingFrame:GetChildren()do
if not ax:IsA"UIListLayout"then
ax:Destroy()
end
end

ap.Tabs={}

if ap.SearchBarEnabled then
if not at then
at=aj("Search...","search",ap.UIElements.Menu,nil,function(aw)
local query=tostring(aw or"")
local isClear=(query=="")

for ax,ay in next,ap.Tabs do
local match=isClear or(string.find(string.lower(ay.Name),string.lower(query),1,true)~=nil)
ay.UIElements.TabItem.Visible=match
if not match and ay.Selected and ind then
ind.Visible=false
end
end

if ap.UIElements.Menu and ap.UIElements.Menu.Frame and ap.UIElements.Menu.Frame:FindFirstChild"ScrollingFrame" then
ap.UIElements.Menu.Frame.ScrollingFrame.CanvasPosition=Vector2.new(0,0)
end

task.defer(function()
RecalculateCanvasSize()
RecalculateListSize(true)

if ind and not ap.Multi and ap.CurrentSelectedTab and ap.CurrentSelectedTab.UIElements and ap.CurrentSelectedTab.UIElements.TabItem and ap.CurrentSelectedTab.UIElements.TabItem.Visible then
local mf=ap.UIElements.Menu.Frame
local targetY=ap.CurrentSelectedTab.UIElements.TabItem.AbsolutePosition.Y-mf.AbsolutePosition.Y
local targetH=ap.CurrentSelectedTab.UIElements.TabItem.AbsoluteSize.Y
if targetH>0 then
ind.Position=UDim2.new(0,0,0,targetY)
ind.Size=UDim2.new(1,0,0,targetH)
ind.Visible=true
am(ind,0.2,{ImageTransparency=an},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
end)
end,true)
at.Size=UDim2.new(1,0,0,aq.SearchBarHeight)
at.Position=UDim2.new(0,0,0,0)
at.Name="SearchBar"
end
end

for aw,ax in next,av do
if ax.Type~="Divider"then
local ay={
Name=typeof(ax)=="table"and ax.Title or ax,
Desc=typeof(ax)=="table"and ax.Desc or nil,
Icon=typeof(ax)=="table"and ax.Icon or nil,
IconSize=typeof(ax)=="table"and ax.IconSize or nil,
Original=ax,
Selected=false,
Locked=typeof(ax)=="table"and ax.Locked or false,
UIElements={},
}
local az
if ay.Icon then
az=ak.Image(ay.Icon,ay.Icon,0,ao.Window.Folder,"Dropdown",true)
az.Size=
UDim2.new(0,ay.IconSize or aq.TabIcon,0,ay.IconSize or aq.TabIcon)
az.ImageLabel.ImageTransparency=ar=="Dropdown"and 0.2 or 0
ay.UIElements.TabIcon=az
end
ay.UIElements.TabItem=ak.NewRoundFrame(
aq.MenuCorner-aq.MenuPadding,
"Squircle",
{
Size=UDim2.new(1,0,0,36),
AutomaticSize=ay.Desc and"Y",
ImageTransparency=1,
Parent=ap.UIElements.Menu.Frame.ScrollingFrame,
ZIndex=2,
ThemeTag={
ImageColor3="DropdownTabBackground",
},
Active=not ay.Locked,
},
{
ak.NewRoundFrame(aq.MenuCorner-aq.MenuPadding,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="DropdownTabBorder",
},
ImageTransparency=1,
Name="Highlight",
},{
}),
al("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
al("UIListLayout",{
Padding=UDim.new(0,aq.TabPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
al("UIPadding",{
PaddingTop=UDim.new(0,aq.TabPadding),
PaddingLeft=UDim.new(0,aq.TabPadding),
PaddingRight=UDim.new(0,aq.TabPadding),
PaddingBottom=UDim.new(0,aq.TabPadding),
}),
al("UICorner",{
CornerRadius=UDim.new(0,aq.MenuCorner-aq.MenuPadding),
}),
az,
al("Frame",{
Size=UDim2.new(1,az and-aq.TabPadding-aq.TabIcon or 0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Name="Title",
},{
al("TextLabel",{
Text=ay.Name,
TextXAlignment="Left",
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ar=="Dropdown"and 0.4 or 0.05,
LayoutOrder=999,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
}),
al("TextLabel",{
Text=ay.Desc or"",
TextXAlignment="Left",
FontFace=Font.new(ak.Font,Enum.FontWeight.Regular),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ar=="Dropdown"and 0.6 or 0.35,
LayoutOrder=999,
AutomaticSize="Y",
TextWrapped=true,
Size=UDim2.new(1,0,0,0),
Visible=ay.Desc and true or false,
Name="Desc",
}),
al("UIListLayout",{
Padding=UDim.new(0,aq.TabPadding/3),
FillDirection="Vertical",
}),
}),
}),
},
true
)

if type(ax)=="table"and ax.Preview then
pcall(function()
local previewLayout=type(ax.Preview)=="table"and(ax.Preview.Layout or ax.Title)or ax.Title

if az then
az.Visible=false
end

local itemTitle=ay.UIElements.TabItem:FindFirstChild("Title",true)
if itemTitle then
itemTitle.Visible=false
end

local preview=al("Frame",{
Name="Preview",
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ZIndex=4,
})
preview.Parent=ay.UIElements.TabItem

-- 预览和真实顶栏一致：标题靠左、Tag 跟在标题后；侧栏按钮/返回前进按布局分布
local isRightTab=(previewLayout=="RightTab")
local isRight=(previewLayout=="Right")

local function previewIcon(name,x,fromRight)
local data=ak.Icon(name)
if not data then
return
end
local img=al("ImageLabel",{
Image=data[1],
ImageRectSize=data[2] and data[2].ImageRectSize or Vector2.new(0,0),
ImageRectOffset=data[2] and data[2].ImageRectPosition or Vector2.new(0,0),
BackgroundTransparency=1,
Size=UDim2.new(0,10,0,10),
AnchorPoint=fromRight and Vector2.new(1,0.5)or Vector2.new(0,0.5),
Position=fromRight and UDim2.new(1,x,0.5,0)or UDim2.new(0,x,0.5,0),
ImageColor3=Color3.new(1,1,1),
ImageTransparency=0.35,
ZIndex=5,
})
img.Parent=preview
end

local barX
if isRightTab then
previewIcon("panel-left",-9,true)
previewIcon("undo-2",-42,true)
previewIcon("redo-2",-30,true)
barX=10
elseif isRight then
previewIcon("panel-left",9,false)
previewIcon("undo-2",-42,true)
previewIcon("redo-2",-30,true)
barX=30
else
previewIcon("panel-left",9,false)
previewIcon("undo-2",32,false)
previewIcon("redo-2",44,false)
barX=58
end

local bar=al("Frame",{
Size=UDim2.new(1,-(barX+56),1,0),
Position=UDim2.new(0,barX,0,0),
BackgroundTransparency=1,
ZIndex=5,
})
bar.Parent=preview

al("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,6),
SortOrder="LayoutOrder",
Parent=bar,
})

local title=al("TextLabel",{
Text=(ao.Window and ao.Window.Title)or"UI",
TextSize=10,
TextTruncate="AtEnd",
TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,
TextColor3=Color3.new(1,1,1),
TextTransparency=0.2,
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,-48,1,0),
LayoutOrder=1,
ZIndex=5,
})
title.Parent=bar

-- Tag 位置示意：真实顶栏里 Tag 紧跟在标题右边
local tagPill=al("Frame",{
Size=UDim2.new(0,38,0,14),
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=0.72,
BorderSizePixel=0,
LayoutOrder=2,
ZIndex=5,
})
tagPill.Parent=bar
al("UICorner",{CornerRadius=UDim.new(1,0),Parent=tagPill})
end)
end

if ay.Locked then
ay.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0.6
if ay.UIElements.TabIcon then
ay.UIElements.TabIcon.ImageLabel.ImageTransparency=0.6
end
end

if ap.Multi and typeof(ap.Value)=="string"then
for aA,aB in next,ap.Values do
if typeof(aB)=="table"then
if aB.Title==ap.Value then
ap.Value={aB}
end
else
if aB==ap.Value then
ap.Value={ap.Value}
end
end
end
end

if ap.Multi then
local aA=false
if typeof(ap.Value)=="table"then
for aB,b in ipairs(ap.Value)do
local d=typeof(b)=="table"and b.Title or b
if d==ay.Name then
aA=true
break
end
end
end
ay.Selected=aA
else
local aA=typeof(ap.Value)=="table"and ap.Value.Title or ap.Value
ay.Selected=(aA==ay.Name)
if ay.Selected then
ap.CurrentSelectedTab=ay
end
end

if ay.Selected and not ay.Locked then
if ar~="Dropdown" or ap.Multi then
ay.UIElements.TabItem.ImageTransparency=an
else
ay.UIElements.TabItem.ImageTransparency=1
end

ay.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0
if ay.UIElements.TabIcon then
ay.UIElements.TabIcon.ImageLabel.ImageTransparency=0
end
else
ay.UIElements.TabItem.ImageTransparency=1
ay.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0.4
if ay.UIElements.TabIcon then
ay.UIElements.TabIcon.ImageLabel.ImageTransparency=0.2
end
end

ap.Tabs[aw]=ay

as:Display()

if ar=="Dropdown"then
ak.AddSignal(ay.UIElements.TabItem.MouseButton1Click,function()
if ap.Locked or ay.Locked then
return
end

if ap.Multi then
if not ay.Selected then
ay.Selected=true
am(
ay.UIElements.TabItem,
0.1,
{ImageTransparency=an}
):Play()

am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
table.insert(ap.Value,ay.Original)
else
if not ap.AllowNone and#ap.Value==1 then
return
end
ay.Selected=false
am(ay.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.4}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end

for aA,aB in next,ap.Value do
if typeof(aB)=="table"and(aB.Title==ay.Name)or(aB==ay.Name)then
table.remove(ap.Value,aA)
break
end
end
end
else
for aA,aB in next,ap.Tabs do
aB.UIElements.TabItem.ImageTransparency=1
am(aB.UIElements.TabItem.Frame.Title.TextLabel,0.2,{TextTransparency=0.4},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if aB.UIElements.TabIcon then
am(aB.UIElements.TabIcon.ImageLabel,0.2,{ImageTransparency=0.2},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
aB.Selected=false
end

ay.Selected=true
ap.CurrentSelectedTab=ay
ay.UIElements.TabItem.ImageTransparency=1

local ind=ap.UIElements.Indicator
local mf=ap.UIElements.Menu.Frame
if ind and mf then
local targetY=ay.UIElements.TabItem.AbsolutePosition.Y-mf.AbsolutePosition.Y
local targetH=ay.UIElements.TabItem.AbsoluteSize.Y
ind.Visible=true
am(ind,0.26,{
Position=UDim2.new(0,0,0,targetY),
Size=UDim2.new(1,0,0,targetH),
ImageTransparency=an
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.35,{TextTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.35,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
ap.Value=ay.Original
end
Callback()
end)
elseif ar=="Menu"then
if not ay.Locked then
ak.AddSignal(ay.UIElements.TabItem.MouseEnter,function()
am(ay.UIElements.TabItem,0.08,{ImageTransparency=an}):Play()
end)
ak.AddSignal(ay.UIElements.TabItem.InputEnded,function()
am(ay.UIElements.TabItem,0.08,{ImageTransparency=1}):Play()
end)
end
ak.AddSignal(ay.UIElements.TabItem.MouseButton1Click,function()
if ap.Locked or ay.Locked then
return
end
Callback(ax.Callback or function()end)
end)
end

RecalculateCanvasSize()
RecalculateListSize()
else a.load'M'
:New{Parent=ap.UIElements.Menu.Frame.ScrollingFrame}
end
end

ap.UIElements.MenuCanvas.Size=UDim2.new(
0,
ap.MenuWidth+6+6+5+5+18+6+6,
ap.UIElements.MenuCanvas.Size.Y.Scale,
ap.UIElements.MenuCanvas.Size.Y.Offset
)
Callback()

ap.Values=av
end

as:Refresh(ap.Values)

function as.Select(au,av)
if av then
ap.Value=av
else
if ap.Multi then
ap.Value={}
else
ap.Value=nil
end
end
as:Refresh(ap.Values)
end

RecalculateListSize()
RecalculateCanvasSize()

function as.Open(au)
if not ap.Locked then
ap.UIElements.Menu.Visible=true
ap.UIElements.MenuCanvas.Visible=true
ap.UIElements.MenuCanvas.Active=true
ap.UIElements.Menu.Size=UDim2.new(1,0,0,0)
am(ap.UIElements.Menu,0.1,{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()

if ap.UIElements.Shadow then
ap.UIElements.Shadow.Visible=true
ap.UIElements.Shadow.ImageTransparency=1
am(ap.UIElements.Shadow,0.18,{
ImageTransparency=0.3,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()
end

task.spawn(function()
task.wait(0.12)
if ap.Locked then
return
end
ap.Opened=true

local ind=ap.UIElements.Indicator
local mf=ap.UIElements.Menu.Frame
if ind and mf and not ap.Multi then
local cur=ap.CurrentSelectedTab
if cur and cur.UIElements and cur.UIElements.TabItem then
local targetY=cur.UIElements.TabItem.AbsolutePosition.Y-mf.AbsolutePosition.Y
local targetH=cur.UIElements.TabItem.AbsoluteSize.Y
if targetH>0 then
ind.Position=UDim2.new(0,0,0,targetY)
ind.Size=UDim2.new(1,0,0,targetH)
ind.Visible=true
am(ind,0.15,{ImageTransparency=an}):Play()
end
end
end
end)

UpdatePosition()
end
end

function as.Close(au)
ap.Opened=false

if ap.UIElements.Indicator then
ap.UIElements.Indicator.Visible=false
ap.UIElements.Indicator.ImageTransparency=1
end

am(ap.UIElements.Menu,0.25,{
Size=UDim2.new(1,0,0,0),
ImageTransparency=1,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()

if ap.UIElements.Shadow then
am(ap.UIElements.Shadow,0.2,{
ImageTransparency=1,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()
task.delay(0.2,function()
if not ap.Opened and ap.UIElements.Shadow then
ap.UIElements.Shadow.Visible=false
end
end)
end

task.spawn(function()
task.wait(0.1)
ap.UIElements.Menu.Visible=false
end)

task.spawn(function()
task.wait(0.25)
ap.UIElements.MenuCanvas.Visible=false
ap.UIElements.MenuCanvas.Active=false
end)
end

ak.AddSignal(
(
ap.UIElements.Dropdown and ap.UIElements.Dropdown.MouseButton1Click
or ap.DropdownFrame.UIElements.Main.MouseButton1Click
),
function()
as:Open()
end
)

ak.AddSignal(af.InputBegan,function(au)
if
au.UserInputType==Enum.UserInputType.MouseButton1
or au.UserInputType==Enum.UserInputType.Touch
then
local av=ap.UIElements.MenuCanvas
local aw,ax=av.AbsolutePosition,av.AbsoluteSize

local ay=ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main
local az=ay.AbsolutePosition
local aA=ay.AbsoluteSize

local aB=ag.X>=az.X
and ag.X<=az.X+aA.X
and ag.Y>=az.Y
and ag.Y<=az.Y+aA.Y

local b=ag.X>=aw.X
and ag.X<=aw.X+ax.X
and ag.Y>=aw.Y
and ag.Y<=aw.Y+ax.Y

if ao.Window.CanDropdown and ap.Opened and not aB and not b then
as:Close()
end
end
end)

ak.AddSignal(
ap.UIElements.Dropdown and ap.UIElements.Dropdown:GetPropertyChangedSignal"AbsolutePosition"
or ap.DropdownFrame.UIElements.Main:GetPropertyChangedSignal"AbsolutePosition",
UpdatePosition
)

return as
end

return aa end function a.O()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")
aa(game:GetService"Players").LocalPlayer:GetMouse()local ae=
aa(game:GetService"Workspace").CurrentCamera

local af=a.load'd'
local ag=af.New local ah=
af.Tween

local ai=a.load'w'.New local aj=a.load'n'
.New
local ak=a.load'N'.New local al=

workspace.CurrentCamera

local am={
UICorner=10,
UIPadding=12,
MenuCorner=15,
MenuPadding=5,
TabPadding=10,
SearchBarHeight=39,
TabIcon=18,
}

function am.New(an,ao)
local ap={
__type="Dropdown",
Title=ao.Title or"Dropdown",
Desc=ao.Desc or nil,
Locked=ao.Locked or false,
LockedTitle=ao.LockedTitle,
Values=ao.Values or{},
MenuWidth=ao.MenuWidth or 180,
Value=ao.Value,
AllowNone=ao.AllowNone,
SearchBarEnabled=ao.SearchBarEnabled or false,
Multi=ao.Multi,
Callback=ao.Callback or nil,

UIElements={},

Opened=false,
Tabs={},

Width=ao.Width or 150,
}

if ap.Multi and not ap.Value then
ap.Value={}
end
if ap.Values and typeof(ap.Value)=="number"then
ap.Value=ap.Values[ap.Value]
end

ap.DropdownFrame=a.load'C'{
Title=ap.Title,
Desc=ap.Desc,
Parent=ao.Parent,
TextOffset=ap.Callback and ap.Width or 20,
Hover=not ap.Callback and true or false,
Tab=ao.Tab,
Index=ao.Index,
Window=ao.Window,
ElementTable=ap,
ParentConfig=ao,
Tags=ao.Tags,
}

if ap.Callback then
ap.UIElements.Dropdown=
ai("",nil,ap.DropdownFrame.UIElements.Main,nil,ao.Window.NewElements and 12 or 10)

ap.UIElements.Dropdown.Frame.Frame.TextLabel.TextTruncate="AtEnd"
ap.UIElements.Dropdown.Frame.Frame.TextLabel.Size=
UDim2.new(1,ap.UIElements.Dropdown.Frame.Frame.TextLabel.Size.X.Offset-18-12-12,0,0)

ap.UIElements.Dropdown.Size=UDim2.new(0,ap.Width,0,36)
ap.UIElements.Dropdown.Position=UDim2.new(1,0,ao.Window.NewElements and 0 or 0.5,0)
ap.UIElements.Dropdown.AnchorPoint=Vector2.new(1,ao.Window.NewElements and 0 or 0.5)

local dropdownHasIcon=false
for _,value in ipairs(ap.Values)do
if typeof(value)=="table"and value.Icon then
dropdownHasIcon=true
break
end
end

if dropdownHasIcon then
local inner=ap.UIElements.Dropdown.Frame.Frame
local textLabel=inner.TextLabel
local iconLabel=ag("ImageLabel",{
Name="SelectedIcon",
BackgroundTransparency=1,
Size=UDim2.new(0,16,0,16),
LayoutOrder=-1,
ImageTransparency=0,
ThemeTag={
ImageColor3="Icon",
},
})
iconLabel.Parent=inner

if textLabel then
textLabel.Size=UDim2.new(1,textLabel.Size.X.Offset-24,0,0)
end

local function applyDropdownIcon()
local current=textLabel and textLabel.Text or""
local iconName=nil

for _,value in ipairs(ap.Values)do
if typeof(value)=="table"and value.Title==current then
iconName=value.Icon
break
end
end

local data=iconName and af.Icon(iconName)or nil

if data then
iconLabel.Image=data[1]
iconLabel.ImageRectSize=data[2]and data[2].ImageRectSize or Vector2.new(0,0)
iconLabel.ImageRectOffset=data[2]and data[2].ImageRectPosition or Vector2.new(0,0)
iconLabel.Visible=true
else
iconLabel.Visible=false
end
end

if textLabel then
af.AddSignal(textLabel:GetPropertyChangedSignal"Text",applyDropdownIcon)
end

task.defer(applyDropdownIcon)
end





end

ap.DropdownMenu=ak(ao,ap,am,"Dropdown")

ap.Display=ap.DropdownMenu.Display
ap.Refresh=ap.DropdownMenu.Refresh
ap.Select=ap.DropdownMenu.Select
ap.Open=ap.DropdownMenu.Open
ap.Close=ap.DropdownMenu.Close

ag("ImageLabel",{
Image=af.Icon"chevrons-up-down"[1],
ImageRectOffset=af.Icon"chevrons-up-down"[2].ImageRectPosition,
ImageRectSize=af.Icon"chevrons-up-down"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,ap.UIElements.Dropdown and-12 or 0,0.5,0),
ThemeTag={
ImageColor3="Icon",
},
AnchorPoint=Vector2.new(1,0.5),
Parent=ap.UIElements.Dropdown and ap.UIElements.Dropdown.Frame
or ap.DropdownFrame.UIElements.Main,
})

function ap.Lock(aq)
ap.Locked=true
if ap.Opened or ap.UIElements.MenuCanvas.Visible then
ap:Close()
end
return ap.DropdownFrame:Lock(ap.LockedTitle)
end
function ap.Unlock(aq)
ap.Locked=false
return ap.DropdownFrame:Unlock()
end

if ap.Locked then
ap:Lock()
end

return ap.__type,ap
end

return am end function a.P()




local aa={}
local af={
lua={
"and",
"break",
"or",
"else",
"elseif",
"if",
"then",
"until",
"repeat",
"while",
"do",
"for",
"in",
"end",
"local",
"return",
"function",
"export",
},
rbx={
"game",
"workspace",
"script",
"math",
"string",
"table",
"task",
"wait",
"select",
"next",
"Enum",
"tick",
"assert",
"shared",
"loadstring",
"tonumber",
"tostring",
"type",
"typeof",
"unpack",
"Instance",
"CFrame",
"Vector3",
"Vector2",
"Color3",
"UDim",
"UDim2",
"Ray",
"BrickColor",
"OverlapParams",
"RaycastParams",
"Axes",
"Random",
"Region3",
"Rect",
"TweenInfo",
"collectgarbage",
"not",
"utf8",
"pcall",
"xpcall",
"_G",
"setmetatable",
"getmetatable",
"os",
"pairs",
"ipairs",
},
operators={
"#",
"+",
"-",
"*",
"%",
"/",
"^",
"=",
"~",
"=",
"<",
">",
},
}

local ag={
numbers=Color3.fromHex"#FAB387",
boolean=Color3.fromHex"#FAB387",
operator=Color3.fromHex"#94E2D5",
lua=Color3.fromHex"#CBA6F7",
rbx=Color3.fromHex"#F38BA8",
str=Color3.fromHex"#A6E3A1",
comment=Color3.fromHex"#9399B2",
null=Color3.fromHex"#F38BA8",
call=Color3.fromHex"#89B4FA",
self_call=Color3.fromHex"#89B4FA",
local_property=Color3.fromHex"#CBA6F7",
}

local function createKeywordSet(ai)
local ak={}
for al,am in ipairs(ai)do
ak[am]=true
end
return ak
end

local ai=createKeywordSet(af.lua)
local ak=createKeywordSet(af.rbx)
local al=createKeywordSet(af.operators)

local function getHighlight(am,an)
local ao=am[an]

if ag[ao.."_color"]then
return ag[ao.."_color"]
end

if tonumber(ao)then
return ag.numbers
elseif ao=="nil"then
return ag.null
elseif ao:sub(1,2)=="--"then
return ag.comment
elseif al[ao]then
return ag.operator
elseif ai[ao]then
return ag.lua
elseif ak[ao]then
return ag.rbx
elseif ao:sub(1,1)=='"'or ao:sub(1,1)=="'"then
return ag.str
elseif ao=="true"or ao=="false"then
return ag.boolean
end

if am[an+1]=="("then
if am[an-1]==":"then
return ag.self_call
end

return ag.call
end

if am[an-1]=="."then
if am[an-2]=="Enum"then
return ag.rbx
end

return ag.local_property
end
end

function aa.run(am,an)
if an~=nil then
for ao,ap in next,an do
ag[ao]=ap
end
end

local ao={}
local ap=""

local aq=false
local ar=false
local as=false

for at=1,#am do
local au=am:sub(at,at)

if ar then
if au=="\n"and not as then
table.insert(ao,ap)
table.insert(ao,au)
ap=""

ar=false
elseif am:sub(at-1,at)=="]]"and as then
ap=ap.."]"

table.insert(ao,ap)
ap=""

ar=false
as=false
else
ap=ap..au
end
elseif aq then
if au==aq and am:sub(at-1,at-1)~="\\"or au=="\n"then
ap=ap..au
aq=false
else
ap=ap..au
end
else
if am:sub(at,at+1)=="--"then
table.insert(ao,ap)
ap="-"
ar=true
as=am:sub(at+2,at+3)=="[["
elseif au=='"'or au=="'"then
table.insert(ao,ap)
ap=au
aq=au
elseif al[au]then
table.insert(ao,ap)
table.insert(ao,au)
ap=""
elseif au:match"[%w_]"then
ap=ap..au
else
table.insert(ao,ap)
table.insert(ao,au)
ap=""
end
end
end

table.insert(ao,ap)

local at={}

for au,av in ipairs(ao)do
local aw=getHighlight(ao,au)

if aw then
local ax=string.format(
'<font color = "#%s">%s</font>',
aw:ToHex(),
av:gsub("<","&lt;"):gsub(">","&gt;")
)

table.insert(at,ax)
else
table.insert(at,av)
end
end

return table.concat(at)
end

return aa end function a.Q()

local aa={}

local af=a.load'd'
local ag=af.New
local ai=af.Tween

local ak=a.load'P'

function aa.New(al,am,an,ao,ap)
local aq={
Radius=am.ElementConfig.UICorner,
Padding=am.NewElements and am.ElementConfig.UIPadding+4 or am.ElementConfig.UIPadding,

CodeFrame=nil,
}

local ar=ag("TextLabel",{
Text="",
TextColor3=Color3.fromHex"#CDD6F4",
TextTransparency=0,
TextSize=al.CodeSize,
TextWrapped=false,
LineHeight=1.15,
RichText=true,
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ag("UIPadding",{
PaddingTop=UDim.new(0,aq.Padding+3),
PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),
PaddingBottom=UDim.new(0,aq.Padding+3),
}),
})
ar.Font="Code"

local as=ag("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticCanvasSize=al.Height~=nil and"XY"or"X",
ScrollingDirection=al.Height~=nil and"XY"or"X",
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
},{
ar,
})

local at=al.CanCopied
and ag("TextButton",{
BackgroundTransparency=1,
Size=UDim2.new(0,35,0,35),
Position=UDim2.new(1,-aq.Padding/2,0,aq.Padding/2),
AnchorPoint=Vector2.new(1,0),
Visible=ao and true or false,
},{
af.NewRoundFrame(aq.Radius-4,"Squircle",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Button",
},{
ag("UIScale",{
Scale=1,
}),
ag("ImageLabel",{
Image=af.Icon"copy"[1],
ImageRectSize=af.Icon"copy"[2].ImageRectSize,
ImageRectOffset=af.Icon"copy"[2].ImageRectPosition,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Size=UDim2.new(0,12,0,12),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.1,
}),
}),
})
or nil

local au,av=af.NewRoundFrame(aq.Radius,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.955,
Visible=false,
})

local aw,ax=af.NewRoundFrame(aq.Radius,"Squircle-TL-TR",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.96,
Size=UDim2.new(1,0,0,20+(aq.Padding*2)),
Visible=al.Title and true or false,
},{










ag("TextLabel",{
Text=al.Title,



TextColor3=Color3.fromHex"#ffffff",
TextTransparency=0.2,
TextSize=18,
AutomaticSize="Y",
FontFace=Font.new(af.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
BackgroundTransparency=1,
TextTruncate="AtEnd",
Size=UDim2.new(1,at and-20-(aq.Padding*2),0,0),
}),
ag("UIPadding",{

PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),

}),
ag("UIListLayout",{
Padding=UDim.new(0,aq.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
})

local ay,az=af.NewRoundFrame(aq.Radius,"Squircle",{



ImageColor3=Color3.fromHex"#212121",
ImageTransparency=0.035,
Size=al.Height~=nil
and UDim2.new(1,0,al.Height.Scale,al.Height.Offset==0 and-40 or al.Height.Offset)
or UDim2.new(1,0,0,20+(aq.Padding*2)),
AutomaticSize=al.Height~=nil and"None"or"Y",
Parent=an,
},{
au,
ag("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,al.Height~=nil and 1 or 0,0),
AutomaticSize=al.Height~=nil and"None"or"Y",
},{
aw,
as,
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
at,
},nil,true)

aq.CodeFrame=ay
aq.CodeFrameModule=az
aq.OutlineFrame=au
aq.OutlineFrameModule=av
aq.TopbarFrame=aw
aq.TopbarFrameModule=ax

af.AddSignal(ar:GetPropertyChangedSignal"TextBounds",function()
if al.Height~=nil then
as.Size=UDim2.new(1,0,1,al.Title~=nil and-(20+(aq.Padding*2))or nil)
else
as.Size=
UDim2.new(1,0,0,(ar.TextBounds.Y/(ap or 1))+((aq.Padding+3)*2))
end
end)

function aq.Set(aA)
ar.Text=ak.run(aA,al.CodeTheme)
end

function aq.Destroy()
ay:Destroy()
aq=nil
end

aq.Set(al.Code)

if at then
af.AddSignal(at.InputBegan,function(aA:InputObject)
if
aA.UserInputType==Enum.UserInputType.MouseButton1
or aA.UserInputType==Enum.UserInputType.Touch
then
ai(at.Button,0.05,{ImageTransparency=0.95}):Play()
ai(at.Button.UIScale,0.05,{Scale=0.9}):Play()
end
end)
af.AddSignal(at.InputEnded,function()
ai(at.Button,0.08,{ImageTransparency=1}):Play()
ai(at.Button.UIScale,0.08,{Scale=1}):Play()
end)
af.AddSignal(at.MouseButton1Click,function()
if ao then
ao()
local aA=af.Icon"check"
at.Button.ImageLabel.Image=aA[1]
at.Button.ImageLabel.ImageRectSize=aA[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aA[2].ImageRectPosition

task.delay(1,function()
local aB=af.Icon"copy"
at.Button.ImageLabel.Image=aB[1]
at.Button.ImageLabel.ImageRectSize=aB[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aB[2].ImageRectPosition
end)
end
end)
end

return aq
end

return aa end function a.R()

local aa=a.load'd'local af=
aa.New


local ag=a.load'Q'

local ai={}

function ai.New(ak,al)
local am={
__type="Code",
Title=al.Title,
Code=al.Code,
CodeSize=al.CodeSize or 18,
Height=al.Height,
CodeTheme=al.CodeTheme,
Locked=false,
CanCopied=al.CanCopied~=false,
OnCopy=al.OnCopy,

Index=al.Index,
}

local an=not am.Locked











local ao=ag.New(am,al.Window,al.Parent,function()
if an then
local ao=am.Title or"code"
local ap,aq=pcall(function()
if toclipboard then
toclipboard(am.Code)
end
if setclipboard then
setclipboard(am.Code)
end

if am.OnCopy then
am.OnCopy()
end
end)
if not ap then
al.WindUI:Notify{
Title="Error",
Content="The "..ao.." is not copied. Error: "..aq,
Icon="x",
Duration=5,
}
end
end
end,al.WindUI.UIScale)

function am.SetCode(ap,aq)
ao.Set(aq)
am.Code=aq
end

function am.Set(ap,aq)
return am.SetCode(aq)
end

function am.Destroy(ap)
ao.Destroy()
am=nil
end

function am.UpdateShape(ap)
if al.Window.NewElements then
local aq=aa:GetElementPosition(
ap.Elements,
am.Index,
al.ParentType=="HStack"or al.ParentType=="Group"
)

if aq and ao.CodeFrameModule then
ao.CodeFrameModule:SetType(aq)

print(aq)
ao.TopbarFrameModule:SetType(
table.find({"Squircle-BL-BR","SquircleH-BL-BR"},aq)~=nil and"Square"or aq
)
end
end
end

am.UIElements={Main=ao.CodeFrame}
am.ElementFrame=ao.CodeFrame

return am.__type,am
end

return ai end function a.S()
    local aa = a.load'd'
    local af = aa.New
    local ag = aa.Tween

    local ai = (cloneref or clonereference or function(ai)
        return ai
    end)

    local ak = ai(game:GetService"UserInputService")
    ai(game:GetService"TouchInputService")
    local al = ai(game:GetService"RunService")
    local am = ai(game:GetService"Players")
    local an = al.RenderStepped
    local ao = am.LocalPlayer
    local ap = ao:GetMouse()

    local aq = a.load'm'.New
    local ar = a.load'n'.New

    local as = {
        UICorner = 9,
    }

    local at

    function as.Colorpicker(au, av, aw, ax, ay)
        local az = {
            __type = "Colorpicker",
            Title = av.Title,
            Desc = av.Desc,
            Default = av.Value or av.Default,
            Callback = av.Callback,
            Transparency = av.Transparency,
            UIElements = av.UIElements,
            TextPadding = 10,
        }

        local aA = {}
        local aB = az.Transparency ~= nil

        -- 下面按窗口缩放反算设计尺寸时要除以它；调用方没传就按 1 处理，避免 nil 报错
        av.UIScale = tonumber(av.UIScale) or 1

        function az.SetHSVFromRGB(b, d)
            local f, g, h = Color3.toHSV(d)
            az.Hue = f
            az.Sat = g
            az.Vib = h
        end

        az:SetHSVFromRGB(az.Default)

        local b = a.load'o'
        local d = b.Create(nil, "Dialog", aw, ax, aw.UIElements.Main.Main)

        az.ColorpickerFrame = d
        -- 面板内部全是绝对定位，所以按内容给一个明确尺寸（不走 AutomaticSize）。
        -- 高度按输入框列 + 按钮行收紧，避免按钮下面空一大块。
        local pickerWidth = tonumber(av.Width) or (aB and 430 or 400)
        local pickerHeight = aB and 320 or 284
        d.UIElements.Main.AutomaticSize = "None"
        d.UIElements.Main.Size = UDim2.new(0, pickerWidth, 0, pickerHeight)
        d.UIElements.MainContainer.AutomaticSize = "None"
        d.UIElements.MainContainer.Size = UDim2.new(0, pickerWidth, 0, pickerHeight)


        local origClose = d.Close
        function d.Close(ak)
            av.IsShowed = false
            for _, conn in next, aA do
                pcall(function() conn:Disconnect() end)
            end
            aA = {}
            return origClose(ak)
        end

        local f, g, h = az.Hue, az.Sat, az.Vib

        az.UIElements.Title = af("TextLabel", {
            Text = az.Title,
            TextSize = 20,
            FontFace = Font.new(aa.Font, Enum.FontWeight.SemiBold),
            TextXAlignment = "Left",
            Size = UDim2.new(0, 0, 0, 0),
            AutomaticSize = "Y",
            ThemeTag = {
                TextColor3 = "Text",
            },
            BackgroundTransparency = 1,
            Parent = d.UIElements.Main,
        }, {
            af("UIPadding", {
                PaddingTop = UDim.new(0, az.TextPadding / 2),
                PaddingLeft = UDim.new(0, az.TextPadding / 2),
                PaddingRight = UDim.new(0, az.TextPadding / 2),
                PaddingBottom = UDim.new(0, az.TextPadding / 2),
            }),
        })

        local i = af("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundTransparency = 1,
        })

        local l = af("Frame", {
            Size = UDim2.new(0, 14, 0, 14),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0, 0),
            Parent = i,
            BackgroundColor3 = az.Default,
        }, {
            af("UIStroke", {
                Thickness = 2,
                Transparency = 0.1,
                ThemeTag = {
                    Color = "Text",
                },
            }),
            af("UICorner", {
                CornerRadius = UDim.new(1, 0),
            }),
        })

        az.UIElements.SatVibMap = af("ImageLabel", {
            Size = UDim2.fromOffset(160, 158),
            Position = UDim2.fromOffset(0, 40 + az.TextPadding),
            Image = "rbxassetid://4155801252",
            BackgroundColor3 = Color3.fromHSV(f, 1, 1),
            BackgroundTransparency = 0,
            Parent = d.UIElements.Main,
        }, {
            af("UICorner", {
                CornerRadius = UDim.new(0, 8),
            }),
            aa.NewRoundFrame(8, "SquircleOutline", {
                ThemeTag = {
                    ImageColor3 = "Outline",
                },
                Size = UDim2.new(1, 0, 1, 0),
                ImageTransparency = 0.85,
                ZIndex = 99999,
            }, {
                af("UIGradient", {
                    Rotation = 45,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1.0, Color3.fromRGB(255, 255, 255)),
                    },
                    Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0.0, 0.1),
                        NumberSequenceKeypoint.new(0.5, 1),
                        NumberSequenceKeypoint.new(1.0, 0.1),
                    },
                }),
            }),
            l,
        })

        az.UIElements.Inputs = af("Frame", {
            AutomaticSize = "XY",
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.fromOffset(aB and 240 or 210, 40 + az.TextPadding),
            BackgroundTransparency = 1,
            Parent = d.UIElements.Main,
        }, {
            af("UIListLayout", {
                Padding = UDim.new(0, 4),
                FillDirection = "Vertical",
            }),
        })

        local m = af("Frame", {
            BackgroundColor3 = az.Default,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = az.Transparency,
        }, {
            af("UICorner", {
                CornerRadius = UDim.new(0, 8),
            }),
        })

        af("ImageLabel", {
            Image = "http://www.roblox.com/asset/?id=14204231522",
            ImageTransparency = 0.45,
            ScaleType = Enum.ScaleType.Tile,
            TileSize = UDim2.fromOffset(40, 40),
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(85, 208 + az.TextPadding),
            Size = UDim2.fromOffset(75, 24),
            Parent = d.UIElements.Main,
        }, {
            af("UICorner", {
                CornerRadius = UDim.new(0, 8),
            }),
            aa.NewRoundFrame(8, "SquircleOutline", {
                ThemeTag = {
                    ImageColor3 = "Outline",
                },
                Size = UDim2.new(1, 0, 1, 0),
                ImageTransparency = 0.85,
                ZIndex = 99999,
            }, {
                af("UIGradient", {
                    Rotation = 60,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1.0, Color3.fromRGB(255, 255, 255)),
                    },
                    Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0.0, 0.1),
                        NumberSequenceKeypoint.new(0.5, 1),
                        NumberSequenceKeypoint.new(1.0, 0.1),
                    },
                }),
            }),
            m,
        })

        local p = af("Frame", {
            BackgroundColor3 = az.Default,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 0,
            ZIndex = 9,
        }, {
            af("UICorner", {
                CornerRadius = UDim.new(0, 8),
            }),
        })

        af("ImageLabel", {
            Image = "http://www.roblox.com/asset/?id=14204231522",
            ImageTransparency = 0.45,
            ScaleType = Enum.ScaleType.Tile,
            TileSize = UDim2.fromOffset(40, 40),
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 208 + az.TextPadding),
            Size = UDim2.fromOffset(75, 24),
            Parent = d.UIElements.Main,
        }, {
            af("UICorner", {
                CornerRadius = UDim.new(0, 8),
            }),
            aa.NewRoundFrame(8, "SquircleOutline", {
                ThemeTag = {
                    ImageColor3 = "Outline",
                },
                Size = UDim2.new(1, 0, 1, 0),
                ImageTransparency = 0.85,
                ZIndex = 99999,
            }, {
                af("UIGradient", {
                    Rotation = 60,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1.0, Color3.fromRGB(255, 255, 255)),
                    },
                    Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0.0, 0.1),
                        NumberSequenceKeypoint.new(0.5, 1),
                        NumberSequenceKeypoint.new(1.0, 0.1),
                    },
                }),
            }),
            p,
        })

        local r = {}
        for u = 0, 1, 0.1 do
            table.insert(r, ColorSequenceKeypoint.new(u, Color3.fromHSV(u, 1, 1)))
        end

        local u = af("UIGradient", {
            Color = ColorSequence.new(r),
            Rotation = 90,
        })

        local v = af("Frame", {
            Size = UDim2.new(0, 14, 0, 14),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0, 0),
            Parent = i,
            BackgroundColor3 = az.Default,
        }, {
            af("UIStroke", {
                Thickness = 2,
                Transparency = 0.1,
                ThemeTag = {
                    Color = "Text",
                },
            }),
            af("UICorner", {
                CornerRadius = UDim.new(1, 0),
            }),
        })

        local x = af("Frame", {
            Size = UDim2.fromOffset(6, 192),
            Position = UDim2.fromOffset(180, 40 + az.TextPadding),
            Parent = d.UIElements.Main,
        }, {
            af("UICorner", {
                CornerRadius = UDim.new(1, 0),
            }),
            u,
            i,
        })

        local function CreateNewInput(z, A)
            local B = ar(z, nil, az.UIElements.Inputs, nil, nil, nil, nil, nil, true)

            af("TextLabel", {
                BackgroundTransparency = 1,
                TextTransparency = 0.4,
                TextSize = 17,
                FontFace = Font.new(aa.Font, Enum.FontWeight.Regular),
                AutomaticSize = "XY",
                ThemeTag = {
                    TextColor3 = "Placeholder",
                },
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -12, 0.5, 0),
                Parent = B.Frame,
                Text = z,
            })

            af("UIScale", {
                Parent = B,
                Scale = 1,
            })

            B.Frame.Frame.TextBox.Text = A
            B.Size = UDim2.new(0, 150, 0, 36)

            return B
        end

        local function ToRGB(z)
            return {
                R = math.floor(z.R * 255),
                G = math.floor(z.G * 255),
                B = math.floor(z.B * 255),
            }
        end

        local z = CreateNewInput("Hex", "#" .. az.Default:ToHex())
        local A = CreateNewInput("Red", ToRGB(az.Default).R)
        local B = CreateNewInput("Green", ToRGB(az.Default).G)
        local C = CreateNewInput("Blue", ToRGB(az.Default).B)
        local F
        if aB then
            F = CreateNewInput("Alpha", ((1 - az.Transparency) * 100) .. "%")
        end

        local G = af("Frame", {
            Size = UDim2.new(0, 0, 0, 40),
            AutomaticSize = "Y",
            Position = UDim2.new(0, 0, 0, (aB and 256 or 220)),
            BackgroundTransparency = 1,
            Parent = d.UIElements.Main,
            LayoutOrder = 4,
        }, {
            af("UIListLayout", {
                Padding = UDim.new(0, 6),
                FillDirection = "Horizontal",
                HorizontalAlignment = "Right",
            }),
        })

        aa.AddSignal(d.UIElements.Main:GetPropertyChangedSignal"AbsoluteSize", function()
            az.UIElements.Title.Size = UDim2.new(
                0,
                d.UIElements.Main.AbsoluteSize.X / av.UIScale - (d.UIPadding * 2),
                0,
                0
            )
            G.Size = UDim2.new(
                0,
                d.UIElements.Main.AbsoluteSize.X / av.UIScale - d.UIPadding * 2,
                0,
                40
            )
        end)

        local H = {
            {
                Title = "Cancel",
                Variant = "Secondary",
                Callback = function()
                    d:Close()()
                end,
            },
            {
                Title = "Apply",
                Variant = "Primary",
                Callback = function()
                    ay(Color3.fromHSV(az.Hue, az.Sat, az.Vib), az.Transparency)
                    d:Close()()
                end,
            },
        }

        for J, L in next, H do
            local M = aq(
                L.Title,
                L.Icon,
                L.Callback,
                L.Variant,
                G,
                d,
                true
            )
            M.Size = UDim2.new(0.5, -3, 0, 40)
            M.AutomaticSize = "None"
        end

        local J, L, M
        if aB then
            local N = af("Frame", {
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.fromOffset(0, 0),
                BackgroundTransparency = 1,
            })

            L = af("ImageLabel", {
                Size = UDim2.new(0, 14, 0, 14),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0, 0),
                ThemeTag = {
                    BackgroundColor3 = "Text",
                },
                Parent = N,
            }, {
                af("UIStroke", {
                    Thickness = 2,
                    Transparency = 0.1,
                    ThemeTag = {
                        Color = "Text",
                    },
                }),
                af("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                }),
            })

            M = af("Frame", {
                Size = UDim2.fromScale(1, 1),
            }, {
                af("UIGradient", {
                    Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(1, 1),
                    },
                    Rotation = 270,
                }),
                af("UICorner", {
                    CornerRadius = UDim.new(0, 6),
                }),
            })

            J = af("Frame", {
                Size = UDim2.fromOffset(6, 192),
                Position = UDim2.fromOffset(210, 40 + az.TextPadding),
                Parent = d.UIElements.Main,
                BackgroundTransparency = 1,
            }, {
                af("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                }),
                af("ImageLabel", {
                    Image = "rbxassetid://14204231522",
                    ImageTransparency = 0.45,
                    ScaleType = Enum.ScaleType.Tile,
                    TileSize = UDim2.fromOffset(40, 40),
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                }, {
                    af("UICorner", {
                        CornerRadius = UDim.new(1, 0),
                    }),
                }),
                M,
                N,
            })
        end

        function az.Round(N, O, P)
            if P == 0 then
                return math.floor(O)
            end
            O = tostring(O)
            return O:find"%." and tonumber(O:sub(1, O:find"%." + P)) or O
        end

        function az.Update(N, O, P)
            if O then
                f, g, h = Color3.toHSV(O)
            else
                f, g, h = az.Hue, az.Sat, az.Vib
            end

            az.UIElements.SatVibMap.BackgroundColor3 = Color3.fromHSV(f, 1, 1)
            l.Position = UDim2.new(g, 0, 1 - h, 0)
            l.BackgroundColor3 = Color3.fromHSV(f, g, h)
            p.BackgroundColor3 = Color3.fromHSV(f, g, h)
            v.BackgroundColor3 = Color3.fromHSV(f, 1, 1)
            v.Position = UDim2.new(0.5, 0, f, 0)

            z.Frame.Frame.TextBox.Text = "#" .. Color3.fromHSV(f, g, h):ToHex()
            A.Frame.Frame.TextBox.Text = ToRGB(Color3.fromHSV(f, g, h)).R
            B.Frame.Frame.TextBox.Text = ToRGB(Color3.fromHSV(f, g, h)).G
            C.Frame.Frame.TextBox.Text = ToRGB(Color3.fromHSV(f, g, h)).B

            if P or aB then
                p.BackgroundTransparency = az.Transparency or P
                M.BackgroundColor3 = Color3.fromHSV(f, g, h)
                L.BackgroundColor3 = Color3.fromHSV(f, g, h)
                L.BackgroundTransparency = az.Transparency or P
                L.Position = UDim2.new(0.5, 0, 1 - az.Transparency or P, 0)
                F.Frame.Frame.TextBox.Text = az:Round(
                    (1 - az.Transparency or P) * 100,
                    0
                ) .. "%"
            end
        end

        az:Update(az.Default, az.Transparency)

        local function GetRGB()
            local N = Color3.fromHSV(az.Hue, az.Sat, az.Vib)
            return {R = math.floor(N.r * 255), G = math.floor(N.g * 255), B = math.floor(N.b * 255)}
        end

        local function clamp(N, O, P)
            return math.clamp(tonumber(N) or 0, O, P)
        end

        table.insert(
            aA,
            aa.AddSignal(z.Frame.Frame.TextBox.FocusLost, function(N)
                if N then
                    local O = z.Frame.Frame.TextBox.Text:gsub("#", "")
                    local P, Q = pcall(Color3.fromHex, O)
                    if P and typeof(Q) == "Color3" then
                        az.Hue, az.Sat, az.Vib = Color3.toHSV(Q)
                        az:Update()
                        az.Default = Q
                    end
                end
            end)
        )

        local function updateColorFromInput(N, O)
            table.insert(
                aA,
                aa.AddSignal(N.Frame.Frame.TextBox.FocusLost, function(P)
                    if P then
                        local Q = N.Frame.Frame.TextBox
                        local R = GetRGB()
                        local S = clamp(Q.Text, 0, 255)
                        Q.Text = tostring(S)

                        R[O] = S
                        local T = Color3.fromRGB(R.R, R.G, R.B)
                        az.Hue, az.Sat, az.Vib = Color3.toHSV(T)
                        az:Update()
                    end
                end)
            )
        end

        updateColorFromInput(A, "R")
        updateColorFromInput(B, "G")
        updateColorFromInput(C, "B")

        if aB then
            table.insert(
                aA,
                aa.AddSignal(F.Frame.Frame.TextBox.FocusLost, function(N)
                    if N then
                        local O = F.Frame.Frame.TextBox
                        local P = clamp(O.Text, 0, 100)
                        O.Text = tostring(P)

                        az.Transparency = 1 - P * 0.01
                        az:Update(nil, az.Transparency)
                    end
                end)
            )
        end

        local function UpdateSatVib(N, O)
            local P = N.AbsolutePosition.X
            local Q = P + N.AbsoluteSize.X
            local R = N.AbsolutePosition.Y
            local S = R + N.AbsoluteSize.Y

            local T = math.clamp(ap.X, P, Q)
            local U = math.clamp(ap.Y, R, S)

            O.Sat = (T - P) / (Q - P)
            O.Vib = 1 - ((U - R) / (S - R))

            O:Update()
        end

        local function UpdateHue(N, O)
            local P = N.AbsolutePosition.Y
            local Q = P + N.AbsoluteSize.Y

            local R = math.clamp(ap.Y, P, Q)

            O.Hue = (R - P) / (Q - P)
            O:Update()
        end

        local function UpdateTransparency(N, O)
            local P = N.AbsolutePosition.Y
            local Q = P + N.AbsoluteSize.Y

            local R = math.clamp(ap.Y, P, Q)

            O.Transparency = 1 - ((R - P) / (Q - P))
            O:Update()
        end

        local N = ax.GenerateGUID()

        table.insert(
            aA,
            ak.InputChanged:Connect(function(O)
                if
                    O.UserInputType ~= Enum.UserInputType.MouseMovement
                    and O.UserInputType ~= Enum.UserInputType.Touch
                then
                    return
                end

                if at == "SatVib" then
                    UpdateSatVib(az.UIElements.SatVibMap, az)
                elseif at == "Hue" then
                    UpdateHue(x, az)
                elseif at == "Transparency" then
                    UpdateTransparency(J, az)
                end
            end)
        )

        table.insert(
            aA,
            az.UIElements.SatVibMap.InputBegan:Connect(function(O)
                if
                    O.UserInputType ~= Enum.UserInputType.MouseButton1
                    and O.UserInputType ~= Enum.UserInputType.Touch
                then
                    return
                end

                if ax.CurrentInput and ax.CurrentInput ~= N then
                    return
                end
                ax.CurrentInput = N

                if at and at ~= "SatVib" then
                    return
                end

                at = "SatVib"
                UpdateSatVib(az.UIElements.SatVibMap, az)
            end)
        )

        table.insert(
            aA,
            x.InputBegan:Connect(function(O)
                if
                    O.UserInputType ~= Enum.UserInputType.MouseButton1
                    and O.UserInputType ~= Enum.UserInputType.Touch
                then
                    return
                end

                if ax.CurrentInput and ax.CurrentInput ~= N then
                    return
                end
                ax.CurrentInput = N

                if at and at ~= "Hue" then
                    return
                end

                at = "Hue"
                UpdateHue(x, az)
            end)
        )

        if J then
            table.insert(
                aA,
                J.InputBegan:Connect(function(O)
                    if
                        O.UserInputType ~= Enum.UserInputType.MouseButton1
                        and O.UserInputType ~= Enum.UserInputType.Touch
                    then
                        return
                    end

                    if ax.CurrentInput and ax.CurrentInput ~= N then
                        return
                    end
                    ax.CurrentInput = N

                    if at and at ~= "Transparency" then
                        return
                    end

                    at = "Transparency"
                    UpdateTransparency(J, az)
                end)
            )
        end

        table.insert(
            aA,
            ak.InputEnded:Connect(function(O)
                at = nil
                if ax.CurrentInput and ax.CurrentInput ~= N then
                    return
                end
                ax.CurrentInput = nil
            end)
        )

        return az
    end

    function as.New(au, av)
        local aw = {
            __type = "Colorpicker",
            Title = av.Title or "Colorpicker",
            Desc = av.Desc or nil,
            Locked = av.Locked or false,
            LockedTitle = av.LockedTitle,
            Default = av.Default or Color3.new(1, 1, 1),
            Callback = av.Callback or function() end,
            UIScale = av.UIScale,
            Transparency = av.Transparency,
            UIElements = {},
            IsShowed = false,
        }

        local ax = true

        aw.ColorpickerFrame = a.load'C'{
            Title = aw.Title,
            Desc = aw.Desc,
            Parent = av.Parent,
            TextOffset = 40,
            Hover = false,
            Tab = av.Tab,
            Index = av.Index,
            Window = av.Window,
            ElementTable = aw,
            ParentConfig = av,
            Tags = av.Tags,
        }

        aw.UIElements.Colorpicker = aa.NewRoundFrame(as.UICorner, "Squircle", {
            ImageTransparency = 0,
            Active = true,
            ImageColor3 = aw.Default,
            Parent = aw.ColorpickerFrame.UIElements.Main,
            Size = UDim2.new(0, 26, 0, 26),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 0, 0, 0),
            ZIndex = 2,
        }, {
            aa.NewRoundFrame(as.UICorner, "SquircleGlass", {
                Size = UDim2.new(1, 0, 1, 0),
                ThemeTag = {
                    ImageColor3 = "Outline",
                },
                ImageTransparency = 0.55,
            }),
        }, true)

        function aw.Lock(ay)
            aw.Locked = true
            ax = false
            return aw.ColorpickerFrame:Lock(aw.LockedTitle)
        end

        function aw.Unlock(ay)
            aw.Locked = false
            ax = true
            return aw.ColorpickerFrame:Unlock()
        end

        if aw.Locked then
            aw:Lock()
        end

        function aw.Update(ay, az, aA)
            aw.UIElements.Colorpicker.ImageTransparency = aA or 0
            aw.UIElements.Colorpicker.ImageColor3 = az
            aw.Default = az
            if aA then
                aw.Transparency = aA
            end
        end

        function aw.Set(ay, az, aA)
            return aw:Update(az, aA)
        end

        aa.AddSignal(aw.UIElements.Colorpicker.MouseButton1Click, function()
            if ax and not aw.IsShowed then
                aw.IsShowed = true
                as.Colorpicker(aw, aw, av.Window, av.WindUI, function(ay, az)
                    aw:Update(ay, az)
                    aw.Default = ay
                    aw.Transparency = az
                    aa.SafeCallback(aw.Callback, ay, az)
                end).ColorpickerFrame:Open()
            end
        end)

        return aw.__type, aw
    end

    return as end function a.T()

local aa=a.load'd'
local af=aa.New
local ai=aa.Tween

local ak={}

function ak.New(al,am)
local an={
__type="Section",
Title=am.Title or"Section",
Desc=am.Desc,
Icon=am.Icon,
IconThemed=am.IconThemed,
TextXAlignment=am.TextXAlignment or"Left",
TextSize=am.TextSize or 19,
DescTextSize=am.DescTextSize or 16,
Box=am.Box or false,
BoxBorder=am.BoxBorder or false,
FontWeight=am.FontWeight or Enum.FontWeight.SemiBold,
DescFontWeight=am.DescFontWeight or Enum.FontWeight.Medium,
TextTransparency=am.TextTransparency or 0.05,
DescTextTransparency=am.DescTextTransparency or 0.4,
Opened=am.Opened or false,
UIElements={},

HeaderSize=48,
IconSize=20,
Padding=10,

Elements={},

Expandable=false,
}

local ao

function an.SetIcon(ap,aq)
an.Icon=aq or nil
if ao then
ao:Destroy()
end
if aq then
ao=aa.Image(
aq,
aq..":"..an.Title,
0,
am.Window.Folder,
an.__type,
true,
an.IconThemed,
"SectionIcon"
)
ao.Size=UDim2.new(0,an.IconSize,0,an.IconSize)
end
end

local ap=af("Frame",{
Size=UDim2.new(0,an.IconSize,0,an.IconSize),
BackgroundTransparency=1,
Visible=false,
},{
af("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=aa.Icon"chevron-down"[1],
ImageRectSize=aa.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=aa.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageTransparency="SectionExpandIconTransparency",
ImageColor3="SectionExpandIcon",
},
}),
})

if an.Icon then
an:SetIcon(an.Icon)
end

local aq=af("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
af("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment=an.TextXAlignment,
VerticalAlignment="Center",
Padding=UDim.new(0,4),
}),
})

local ar,as

local function createTitle(at,au)
return af("TextLabel",{
BackgroundTransparency=1,
TextXAlignment=an.TextXAlignment,
AutomaticSize="Y",
TextSize=au=="Title"and an.TextSize or an.DescTextSize,
TextTransparency=au=="Title"and an.TextTransparency or an.DescTextTransparency,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(aa.Font,au=="Title"and an.FontWeight or an.DescFontWeight),


Text=at,
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
Parent=aq,
})
end

ar=createTitle(an.Title,"Title")
if an.Desc then
as=createTitle(an.Desc,"Desc")
end

local function UpdateTitleSize()
local at=0
if ao then
at=at-(an.IconSize+8)
end
if ap.Visible then
at=at-(an.IconSize+8)
end
aq.Size=UDim2.new(1,at,0,0)
end

local at=aa.NewRoundFrame(am.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Parent=am.Parent,

AutomaticSize="Y",
ThemeTag={
ImageTransparency=an.Box and"SectionBoxBackgroundTransparency"or nil,
ImageColor3="SectionBoxBackground",
},
ImageTransparency=not an.Box and 1 or nil,
},{
aa.NewRoundFrame(am.Window.ElementConfig.UICorner-1,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ThemeTag={

ImageColor3="SectionBoxBorder",
},
ImageTransparency=an.Box and an.BoxBorder and 0.92 or 1,
Name="Outline",
ClipsDescendants=true,
},{
af("TextButton",{
Size=UDim2.new(1,0,0,an.Expandable and 0 or(not as and an.HeaderSize or 0)),
BackgroundTransparency=1,
AutomaticSize=(not an.Expandable or as)and"Y"or nil,
Text="",
Name="Top",
},{
an.Box and af("UIPadding",{
PaddingTop=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingLeft=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingRight=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingBottom=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
})or nil,
ao,
aq,
af("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ap,
}),
af("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=false,
Position=UDim2.new(0,0,0,an.HeaderSize+10),
},{
an.Box and af("UIPadding",{
PaddingLeft=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
PaddingRight=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
PaddingBottom=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
})or nil,
af("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,am.Tab.Gap),
VerticalAlignment="Top",
}),
}),
}),
})





an.ElementFrame=at

at.Outline.Top:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
at.Outline.Content.Position=UDim2.new(0,0,0,(at.Outline.Top.AbsoluteSize.Y/am.UIScale)+10)

if an.Opened then
an:Open(true)
else
an.Close(true)
end
end)

local au=am.ElementsModule

au.Load(an,at.Outline.Content,au.Elements,am.Window,am.WindUI,function()
if not an.Expandable then
an.Expandable=true
ap.Visible=true
UpdateTitleSize()
end
end,au,am.UIScale,am.Tab)

UpdateTitleSize()

function an.SetTitle(av,aw)
an.Title=aw
ar.Text=aw
end

function an.SetDesc(av,aw)
an.Desc=aw
if not as then
as=createTitle(aw,"Desc")
end
as.Text=aw
end

function an.Destroy(av)
for aw,ax in next,an.Elements do
ax:Destroy()
end








at:Destroy()
end

function an.Open(av,aw)
if an.Expandable then
an.Opened=true
if aw then
at.Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
at.Outline.Top.AbsoluteSize.Y/am.UIScale
+(at.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
)
ap.ImageLabel.Rotation=180
else
ai(at,0.33,{
Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
at.Outline.Top.AbsoluteSize.Y/am.UIScale
+(at.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ai(
ap.ImageLabel,
0.2,
{Rotation=180},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end
function an.Close(av,aw)
if an.Expandable then
an.Opened=false
if aw then
at.Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
(at.Outline.Top.AbsoluteSize.Y/am.UIScale)
)
ap.ImageLabel.Rotation=0
else
ai(at,0.26,{
Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
(at.Outline.Top.AbsoluteSize.Y/am.UIScale)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ai(
ap.ImageLabel,
0.2,
{Rotation=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end

aa.AddSignal(at.Outline.Top.MouseButton1Click,function()
if an.Expandable then
if an.Opened then
an:Close()
else
an:Open()
end
end
end)

aa.AddSignal(at.Outline.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if an.Opened then
an:Open(true)
else
an:Close(true)
end
end)

task.defer(function()
if an.Expandable then








at.Size=
UDim2.new(at.Size.X.Scale,at.Size.X.Offset,0,at.Outline.Top.AbsoluteSize.Y/am.UIScale)
at.AutomaticSize="None"
at.Outline.Top.Size=UDim2.new(1,0,0,(not as and an.HeaderSize or 0))
at.Outline.Top.AutomaticSize=(not an.Expandable or as)and"Y"or"None"
at.Outline.Content.Visible=true
end
if an.Opened then
an:Open()
else
an:Close(true)
end
end)

return an.__type,an
end

return ak end function a.U()

local aa=a.load'd'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am=af("Frame",{
Parent=al.Parent,
Size=not table.find({"Group","HStack"},al.ParentType)and UDim2.new(1,-7,0,7*(al.Columns or 1))or UDim2.new(0,7*(al.Columns or 1),0,0),
BackgroundTransparency=1,
})

return"Space",{__type="Space",ElementFrame=am}
end

return ai end function a.V()
local aa=a.load'd'
local af=aa.New

local ai={}

local function ParseAspectRatio(ak)
if type(ak)=="string"then
local al,am=ak:match"(%d+):(%d+)"
if al and am then
return tonumber(al)/tonumber(am)
end
elseif type(ak)=="number"then
return ak
end
return nil
end

function ai.New(ak,al)
local am={
__type="Image",
Image=al.Image or"",
AspectRatio=al.AspectRatio or"16:9",
Radius=al.Radius or al.Window.ElementConfig.UICorner,
}
local an=aa.Image(
am.Image,
am.Image,
am.Radius,
al.Window.Folder,
"Image",
false
)
if an and an.Parent then
an.Parent=al.Parent
an.Size=UDim2.new(1,0,0,0)
an.BackgroundTransparency=1












local ao=ParseAspectRatio(am.AspectRatio)
local ap

if ao then
ap=af("UIAspectRatioConstraint",{
Parent=an,
AspectRatio=ao,
AspectType="ScaleWithParentSize",
DominantAxis="Width"
})
end

function am.Destroy(aq)
an:Destroy()
end
end

return am.__type,am
end

return ai end function a.W()
local aa=a.load'd'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am={
__type="Group",
Elements={},
ElementFrame=nil,
}

local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6))
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
function(ap,aq)
local ar=al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)

local as={}
local at=0

for au,av in next,aq do
if av.__type=="Space"then
at=at+(av.ElementFrame.Size.X.Offset or 6)
elseif av.__type=="Divider"then
at=at+(av.ElementFrame.Size.X.Offset or 1)
else
table.insert(as,av)
end
end

local au=#as
if au==0 then return end

local av=1/au

local aw=ar*(au-1)

local ax=-(aw+at)

local ay=math.floor(ax/au)
local az=ax-(ay*au)

for aA,aB in next,as do
local b=ay
if aA<=math.abs(az)then
b=b-1
end

if aB.ElementFrame then
aB.ElementFrame.Size=UDim2.new(av,b,1,0)
end
end
end,
ao,
al.UIScale,
al.Tab
)



return am.__type,am
end

return ai end function a.X()
local aa=a.load'd'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am={
__type="HStack",
AutoSpace=al.AutoSpace or false,
Elements={},
ElementFrame=nil,
}

local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)),
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
function(ap,aq)
local ar=al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)

local as={}
local at=0

for au,av in next,aq do
if av.__type=="Space"then
at=at+(av.ElementFrame.Size.X.Offset or 6)
elseif av.__type=="Divider"then
at=at+(av.ElementFrame.Size.X.Offset or 1)
else
table.insert(as,av)
end
end

local au=#as
if au==0 then
return
end

local av=1/au

local aw=ar*(au-1)

local ax=-(aw+at)

local ay=math.floor(ax/au)
local az=ax-(ay*au)

for aA,aB in next,as do
local b=ay
if aA<=math.abs(az)then
b=b-1
end

if aB.ElementFrame then
aB.ElementFrame.Size=UDim2.new(av,b,1,0)
end
end
end,
ao,
al.UIScale,
al.Tab
)

if am.AutoSpace then
for ap in next,ao.Elements do
if ap~="Space"and ap~="Divider"then
local aq=am[ap]
am[ap]=function(ar,as)
if#am.Elements>0 then
am:Space()
end
return aq(ar,as)
end
end
end
end

return am.__type,am
end

return ai end function a.Y()

local aa=a.load'd'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am={
__type="VStack",
Elements={},
ElementFrame=nil,
}

local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6))
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,







































nil,
ao,
al.UIScale,
al.Tab
)



return am.__type,am
end

return ai end function a.Z()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=aa(game:GetService"UserInputService")

local ai=a.load'd'
local ak=ai.New

local al={}














function al.New(am,an:ConfigType__DARKLUA_TYPE_a)
local ao={
__type="Viewport",
Object=an.Object,
Camera=an.Camera or Instance.new"Camera",
Interactive=an.Interactive or false,
Height=an.Height or 200,
Focused=an.Focused~=false,
}

local ap=false
local aq=false
local ar,as=0

local at=ai.NewRoundFrame(an.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,ao.Height),
Parent=an.Parent,
ThemeTag={
ImageColor3="ViewportBackground",
ImageTransparency="ViewportBackgroundTransparency",
},
},{
ak("CanvasGroup",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ak("UICorner",{
CornerRadius=UDim.new(0,an.Window.ElementConfig.UICorner),
}),
ak("ViewportFrame",{
Name="Viewport",
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
CurrentCamera=ao.Camera,
Active=ao.Interactive,
},{
ao.Object,
}),
}),
})

local function IsTouchInsideViewport(au)
local av=at.CanvasGroup.Viewport.AbsolutePosition
local aw=at.CanvasGroup.Viewport.AbsoluteSize

return au.X>=av.X
and au.X<=av.X+aw.X
and au.Y>=av.Y
and au.Y<=av.Y+aw.Y
end

local au=an.WindUI.GenerateGUID()

ai.AddSignal(at.CanvasGroup.Viewport.MouseEnter,function()
if ao.Interactive then
an.Tab.UIElements.ContainerFrame.ScrollingEnabled=false
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputEnded,function(av)
if
av.UserInputType==Enum.UserInputType.MouseMovement
or av.UserInputType==Enum.UserInputType.Touch
then
an.Tab.UIElements.ContainerFrame.ScrollingEnabled=true
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputBegan,function(av)
if ao.Interactive then
if
(av.UserInputType==Enum.UserInputType.MouseButton1)
or(av.UserInputType==Enum.UserInputType.Touch and not aq)
then
if an.WindUI.CurrentInput and an.WindUI.CurrentInput~=au then
return
end

an.WindUI.CurrentInput=au

ap=true
as=av.Position
end
end
end)

ai.AddSignal(af.InputEnded,function(av)
if ao.Interactive then
if
av.UserInputType==Enum.UserInputType.MouseButton1
or av.UserInputType==Enum.UserInputType.Touch
then
if an.WindUI.CurrentInput and an.WindUI.CurrentInput~=au then
return
end

an.WindUI.CurrentInput=nil

ap=false
end
end
end)

ai.AddSignal(af.InputChanged,function(av)
if ao.Interactive and ap and not aq then
if
av.UserInputType==Enum.UserInputType.MouseMovement
or av.UserInputType==Enum.UserInputType.Touch
then
local aw=av.Position-as
as=av.Position

local ax=ao.Object:GetPivot().Position
local ay=ao.Camera

local az=CFrame.fromAxisAngle(Vector3.new(0,1,0),-aw.X*0.02)
ay.CFrame=CFrame.new(ax)*az*CFrame.new(-ax)*ay.CFrame

local aA=CFrame.fromAxisAngle(ay.CFrame.RightVector,-aw.Y*0.02)
local aB=CFrame.new(ax)*aA*CFrame.new(-ax)*ay.CFrame

if aB.UpVector.Y>0.1 then
ay.CFrame=aB
end
end
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputChanged,function(av)
if ao.Interactive then
if av.UserInputType==Enum.UserInputType.MouseWheel then
local aw=av.Position.Z*2
ao.Camera.CFrame+=ao.Camera.CFrame.LookVector*aw
end
end
end)

ai.AddSignal(af.TouchPinch,function(av,aw,ax,ay)
if not IsTouchInsideViewport(av[1])or not IsTouchInsideViewport(av[2])then
return
end
if ao.Interactive then
if ay==Enum.UserInputState.Begin then
aq=true
ap=false
ar=(av[1]-av[2]).Magnitude
elseif ay==Enum.UserInputState.Change then
if aq then
local az=(av[1]-av[2]).Magnitude
local aA=(az-ar)*0.03
ar=az
ao.Camera.CFrame+=ao.Camera.CFrame.LookVector*aA
end
elseif ay==Enum.UserInputState.End or ay==Enum.UserInputState.Cancel then
aq=false
end
end
end)

local function FocusCamera()
local av=ao.Object:IsA"BasePart"and ao.Object.Size
or select(2,ao.Object:GetBoundingBox(0))
local aw=math.max(av.X,av.Y,av.Z)
local ax=aw*2
local ay=ao.Object:GetPivot().Position

ao.Camera.CFrame=
CFrame.new(ay+Vector3.new(0,aw/2,ax),ay)
end

if ao.Focused then
FocusCamera()
end

function ao.SetObject(av,aw,ax)
if ax then
aw=aw:Clone()
end
if ao.Object then
ao.Object:Destroy()
end

ao.Object=aw
ao.Object.Parent=at.CanvasGroup.Viewport
end

function ao.SetHeight(av,aw)
at.Size=UDim2.new(1,0,0,aw)
end

function ao.Focus(av)
if ao.Object then
FocusCamera()
end
end

function ao.SetCamera(av,aw)
ao.Camera=aw
at.CanvasGroup.Viewport.CurrentCamera=aw
end

function ao.SetInteractive(av,aw)
ao.Interactive=aw
at.CanvasGroup.Viewport.Active=aw
end

ao.Main=at

return ao.__type,ao
end

return al end function a.ba()

local aa=a.load'd'
local ab=aa.New
local ac=aa.NewRoundFrame
local ad=aa.Tween
local ae=a.load'm'.New

local af={}

local colorPresets={
["red"]=Color3.fromHex"#e53935",
["yellow"]=Color3.fromHex"#eab308",
["green"]=Color3.fromHex"#43a047",
["blue"]=Color3.fromHex"#039be5",
["orange"]=Color3.fromHex"#f57c00",
["purple"]=Color3.fromHex"#8b5cf6",
["white"]=Color3.fromHex"#ffffff",
["black"]=Color3.fromHex"#101010",
["grey"]=Color3.fromHex"#484848",
["gray"]=Color3.fromHex"#484848",
}

local function parseColorInput(input)
if not input then return nil end
if typeof(input)=="Color3"then return input end
if typeof(input)=="string"then
local lower=string.lower(input)
if lower=="dark"or lower=="default"then
return nil
end
if colorPresets[lower]then
return colorPresets[lower]
end
if string.sub(input,1,1)=="#"then
local s,col=pcall(Color3.fromHex,input)
if s and col then return col end
end
if aa.Colors and aa.Colors[input]then
local s,col=pcall(Color3.fromHex,aa.Colors[input])
if s and col then return col end
end
end
return nil
end

function af.New(ag,ah)
ah=ah or{}
local radius=ah.Radius or(ah.Window and ah.Window.ElementConfig and ah.Window.ElementConfig.UICorner)or 16
local padding=ah.Padding or(ah.Window and ah.Window.ElementConfig and ah.Window.ElementConfig.UIPadding)or 12

local customColor=parseColorInput(ah.Color)

local card={
__type="Card",
Title=ah.Title or"Card",
Desc=ah.Desc or nil,
Icon=ah.Icon or nil,
IconSize=ah.IconSize or 28,
Radius=radius,
Color=customColor,
Buttons=ah.Buttons or{},
UIElements={},
}

local initialTrans=customColor and 0.08 or(not ah.Window.NewElements and 0.93 or nil)

local cardFrame=ac(radius,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Parent=ah.Parent,
Position=UDim2.new(0,0,0,0),
ImageColor3=customColor or nil,
ImageTransparency=initialTrans,
ThemeTag=not customColor and{
ImageColor3=(ah.Window.NewElements and"ElementBackground"or"Text"),
ImageTransparency=(ah.Window.NewElements and"ElementBackgroundTransparency"or nil),
}or nil,
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,padding),
PaddingLeft=UDim.new(0,padding),
PaddingRight=UDim.new(0,padding),
PaddingBottom=UDim.new(0,padding),
}),
ab("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,10),
SortOrder="LayoutOrder",
}),
})

local topSection=ab("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=cardFrame,
LayoutOrder=1,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,12),
}),
})

local iconObj
if card.Icon then
iconObj=aa.Image(
card.Icon,
card.Title..":Icon",
math.max(radius-4,4),
ah.Window.Folder,
"Card",
true,
ah.IconThemed,
"ElementIcon"
)
iconObj.Size=UDim2.new(0,card.IconSize,0,card.IconSize)
iconObj.Parent=topSection
end

local textContainer=ab("Frame",{
Size=UDim2.new(1,card.Icon and(-card.IconSize-12)or 0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=topSection,
},{
ab("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,3),
}),
})

local titleLabel=ab("TextLabel",{
Text=card.Title,
TextSize=16,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
TextWrapped=true,
ThemeTag={
TextColor3="ElementTitle",
},
Parent=textContainer,
})

local descLabel
if card.Desc and card.Desc~=""then
descLabel=ab("TextLabel",{
Text=card.Desc,
TextSize=13,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
TextTransparency=0.35,
TextWrapped=true,
ThemeTag={
TextColor3="ElementDesc",
},
Parent=textContainer,
})
end

local btnContainer
if ah.Buttons and#ah.Buttons>0 then
btnContainer=ab("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=cardFrame,
LayoutOrder=2,
},{
ab("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Vertical",
}),
})

for _,bData in next,ah.Buttons do
local b=ae(
bData.Title,
bData.Icon,
bData.Callback,
bData.Variant or"White",
btnContainer,
nil,
nil,
ah.Window.NewElements and 999 or math.max(radius-6,8)
)
b.Size=UDim2.new(1,0,0,36)
end
end

local function PlayEntranceAnimation()
cardFrame.Position=UDim2.new(0,0,0,8)
titleLabel.TextTransparency=1
if descLabel then descLabel.TextTransparency=1 end

local targetTrans=customColor and 0.08 or(not ah.Window.NewElements and 0.93 or 0)
cardFrame.ImageTransparency=1

ad(cardFrame,0.32,{
Position=UDim2.new(0,0,0,0),
ImageTransparency=targetTrans,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ad(titleLabel,0.28,{
TextTransparency=0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if descLabel then
ad(descLabel,0.28,{
TextTransparency=0.35,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

local sweepGrad=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.2,0.8),
NumberSequenceKeypoint.new(0.5,0.2),
NumberSequenceKeypoint.new(0.8,0.8),
NumberSequenceKeypoint.new(1,1),
},
Offset=Vector2.new(-1,0),
Rotation=20,
Parent=cardFrame,
})

local sweepTween=ad(sweepGrad,0.65,{
Offset=Vector2.new(1,0),
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
sweepTween:Play()
task.delay(0.68,function()
if sweepGrad and sweepGrad.Parent then
sweepGrad:Destroy()
end
end)
end

if ah.Tab and ah.Tab.UIElements and ah.Tab.UIElements.ContainerFrameCanvas then
local containerCanvas=ah.Tab.UIElements.ContainerFrameCanvas
aa.AddSignal(containerCanvas:GetPropertyChangedSignal"Visible",function()
if containerCanvas.Visible then
task.defer(PlayEntranceAnimation)
end
end)
if containerCanvas.Visible then
task.defer(PlayEntranceAnimation)
end
else
task.defer(PlayEntranceAnimation)
end

function card.SetTitle(self,text)
card.Title=text
titleLabel.Text=text
end

function card.SetDesc(self,text)
card.Desc=text
if descLabel then
descLabel.Text=text or""
descLabel.Visible=(text~=nil and text~="")
end
end

function card.SetColor(arg1,arg2)
local input=(typeof(arg1)=="table"and arg2)or arg1
local col=parseColorInput(input)

local targetColor
local targetTrans

if not col then
customColor=nil
card.Color=nil
targetColor=aa.GetThemeProperty("ElementBackground",aa.Theme)or Color3.fromHex"#2A2A2C"
targetTrans=not ah.Window.NewElements and 0.93 or 0

aa.AddThemeObject(cardFrame,{
ImageColor3=(ah.Window.NewElements and"ElementBackground"or"Text"),
ImageTransparency=(ah.Window.NewElements and"ElementBackgroundTransparency"or nil),
})
aa.UpdateTheme(cardFrame,false)
else
customColor=col
card.Color=col
targetColor=col
targetTrans=0.08

aa.Objects[cardFrame]=nil
end

local oldGrad=cardFrame:FindFirstChild"CardSweepGrad"
if oldGrad then oldGrad:Destroy() end

local sweepGrad=ab("UIGradient",{
Name="CardSweepGrad",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,targetColor),
ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.2,0.6),
NumberSequenceKeypoint.new(0.5,0.15),
NumberSequenceKeypoint.new(0.8,0.6),
NumberSequenceKeypoint.new(1,1),
},
Offset=Vector2.new(-1,0),
Rotation=25,
Parent=cardFrame,
})

ad(cardFrame,0.45,{
ImageColor3=targetColor,
ImageTransparency=targetTrans,
},Enum.EasingStyle.Cubic,Enum.EasingDirection.Out):Play()

local tSweep=ad(sweepGrad,0.65,{
Offset=Vector2.new(1,0),
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
tSweep:Play()

task.delay(0.68,function()
if sweepGrad and sweepGrad.Parent then
sweepGrad:Destroy()
end
end)
end

card.setColor=card.SetColor

card.CardFrame={
UIElements={Main=cardFrame},
Destroy=function()cardFrame:Destroy()end,
SetTitle=function(self,text)card:SetTitle(text)end,
SetDesc=function(self,text)card:SetDesc(text)end,
SetColor=function(self,color)card.SetColor(color)end,
setColor=function(self,color)card.SetColor(color)end,
}
card.ElementFrame=cardFrame

return card.__type,card
end

return af end function a.bb()
	local aa = a.load 'd'
	local ab = aa.New
	local ac = aa.NewRoundFrame
	local ad = aa.Tween

	local uis = game:GetService("UserInputService")

	local af = {}

	function af.New(ag, ah)
		ah = ah or {}
		local radius = ah.Radius or (ah.Window and ah.Window.ElementConfig and ah.Window.ElementConfig.UICorner) or 16
		local padding = ah.Padding or (ah.Window and ah.Window.ElementConfig and ah.Window.ElementConfig.UIPadding) or 12
		local useNewElements = ah.Window and ah.Window.NewElements

		local tabbox = {
			__type = "Tabbox",
			Tabs = {},
			ActiveTab = nil,
			UIElements = {},
		}

		local function isLight()
			local t = aa.GetThemeProperty("Text", aa.Theme)
			if typeof(t) == "Color3" then
				return aa.GetPerceivedBrightness(t) < 0.5
			end
			return false
		end

		local mainFrame = ac(radius, "Squircle", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = "Y",
			Parent = ah.Parent,
			ThemeTag = {
				ImageColor3 = (useNewElements and "ElementBackground" or "Text"),
				ImageTransparency = (useNewElements and "ElementBackgroundTransparency" or nil),
			},
			ImageTransparency = (not useNewElements) and 0.93 or nil,
		}, {
			ab("UIPadding", {
				PaddingTop = UDim.new(0, padding),
				PaddingLeft = UDim.new(0, padding),
				PaddingRight = UDim.new(0, padding),
				PaddingBottom = UDim.new(0, padding),
			}),
			ab("UIListLayout", {
				FillDirection = "Vertical",
				Padding = UDim.new(0, 6),
				SortOrder = "LayoutOrder",
			}),
		})

		local tabBarBg = ac(math.max(radius - 4, 8), "Squircle", {
			Size = UDim2.new(1, 0, 0, 36),
			Parent = mainFrame,
			LayoutOrder = 1,
			ClipsDescendants = true,
			Active = true,
		})

		local tabBarOutline = ac(math.max(radius - 4, 8), "SquircleOutline", {
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 4,
			Active = false,
			Parent = tabBarBg,
		})

		local indScale = ab("UIScale", { Scale = 1 })

		local indicator = ac(math.max(radius - 8, 6), "Squircle", {
			Size = UDim2.new(0, 40, 1, -6),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			ZIndex = 1,
			Visible = false,
			Parent = tabBarBg,
		}, {
			indScale,
		})

		local tabButtonsList = ab("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			ZIndex = 2,
			Parent = tabBarBg,
		}, {
			ab("UIListLayout", {
				FillDirection = "Horizontal",
				HorizontalAlignment = "Center",
				VerticalAlignment = "Center",
				Padding = UDim.new(0, 0),
				SortOrder = "LayoutOrder",
			}),
			ab("UIPadding", {
				PaddingLeft = UDim.new(0, 3),
				PaddingRight = UDim.new(0, 3),
			}),
		})

		-- 改用手动高度控制，用于实现背景拉长/拉短动画
		local contentHost = ab("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.None,
			BackgroundTransparency = 1,
			ClipsDescendants = false,
			Parent = mainFrame,
			LayoutOrder = 2,
		})

		tabbox.ElementFrame = mainFrame
		tabbox.UIElements.Main = mainFrame
		tabbox.UIElements.TabBar = tabButtonsList
		tabbox.UIElements.Indicator = indicator
		tabbox.UIElements.ContentHost = contentHost

		local function getUIScale()
			if tabBarBg and tabBarBg.AbsoluteSize.Y > 0 then
				return tabBarBg.AbsoluteSize.Y / 36
			end
			if typeof(ah.UIScale) == "Instance" and ah.UIScale:IsA("UIScale") then
				return math.max(ah.UIScale.Scale, 0.01)
			elseif type(ah.UIScale) == "number" and ah.UIScale > 0 then
				return ah.UIScale
			end
			return 1
		end

		local function updateTabTheme()
			local light = isLight()
			local bgColor, bgTransparency, outlineColor, outlineTransparency, indicatorColor, indicatorTransparency

			if light then
				bgColor, bgTransparency = Color3.fromHex("#EBECEF"), 0
				outlineColor, outlineTransparency = Color3.fromHex("#D4D4D8"), 0.6
				indicatorColor, indicatorTransparency = Color3.fromHex("#FFFFFF"), 0
			else
				bgColor, bgTransparency = Color3.fromHex("#141416"), 0.5
				outlineColor, outlineTransparency = Color3.fromHex("#FFFFFF"), 0.94
				indicatorColor, indicatorTransparency = Color3.fromHex("#2A2A2E"), 0
			end

			ad(tabBarBg, 0.28, {
				ImageColor3 = bgColor,
				ImageTransparency = bgTransparency,
			}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()

			ad(tabBarOutline, 0.28, {
				ImageColor3 = outlineColor,
				ImageTransparency = outlineTransparency,
			}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()

			ad(indicator, 0.28, {
				ImageColor3 = indicatorColor,
				ImageTransparency = indicatorTransparency,
			}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()

			local activeCol = light and Color3.fromHex("#09090B") or Color3.fromHex("#FFFFFF")
			local inactiveCol = light and Color3.fromHex("#71717A") or Color3.fromHex("#A1A1AA")

			for _, subTab in ipairs(tabbox.Tabs) do
				local isCurrent = (subTab == tabbox.ActiveTab)
				local col = isCurrent and activeCol or inactiveCol
				local trans = isCurrent and 0 or 0.45

				if subTab.UIElements.TitleLabel then
					ad(subTab.UIElements.TitleLabel, 0.22, {
						TextColor3 = col,
						TextTransparency = trans,
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
				end
				if subTab.UIElements.IconObj then
					local img = subTab.UIElements.IconObj:FindFirstChildOfClass("ImageLabel", true)
					if img then
						ad(img, 0.22, {
							ImageColor3 = col,
							ImageTransparency = trans,
						}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
					end
				end
			end
		end

		local function syncParentCanvas()
			if not ah.Tab or not ah.Tab.UIElements or not ah.Tab.UIElements.ContainerFrame then
				return
			end
			local cf = ah.Tab.UIElements.ContainerFrame
			if cf.AutomaticCanvasSize ~= Enum.AutomaticSize.None then
				return
			end
			local scale = getUIScale()
			local cfLayout = cf:FindFirstChildOfClass("UIListLayout")
			if cfLayout then
				local contentH = cfLayout.AbsoluteContentSize.Y / scale
				local minH = (cf.AbsoluteWindowSize.Y / scale) + 10
				cf.CanvasSize = UDim2.new(0, 0, 0, math.max(contentH + 40, minH))
			end
		end

		local function hasVisibleChildren(pf)
			for _, child in ipairs(pf:GetChildren()) do
				if child:IsA("GuiObject") and child.Visible then
					return true
				end
			end
			return false
		end

		local function getPageHeight(pf)
			if not pf then
				return 0
			end
			local scale = getUIScale()
			local layout = pf:FindFirstChildOfClass("UIListLayout")
			local h = layout and (layout.AbsoluteContentSize.Y / scale) or 0
			if h <= 0 and hasVisibleChildren(pf) then
				local gap = (ah.Tab and ah.Tab.Gap) or 6
				local count = 0
				for _, child in ipairs(pf:GetChildren()) do
					if child:IsA("GuiObject") and child.Visible then
						h = h + (child.AbsoluteSize.Y / scale)
						count = count + 1
					end
				end
				if count > 1 then
					h = h + gap * (count - 1)
				end
			end
			return math.max(h, 0)
		end

		local heightTween = nil
		local heightAnimToken = 0
		local pageTweens = {}

		local function updateContentHeight(targetTab, instant)
			if not targetTab or not targetTab.UIElements or not targetTab.UIElements.PageFrame then
				return
			end
			if tabbox.ActiveTab ~= targetTab then
				return
			end

			local pf = targetTab.UIElements.PageFrame
			local targetH = getPageHeight(pf)

			-- 如果页面刚设为可见，子节点还未完成布局，等一帧再动画，避免高度先缩到 0 再拉长
			if targetH <= 0 and hasVisibleChildren(pf) then
				task.defer(function()
					if tabbox.ActiveTab == targetTab then
						updateContentHeight(targetTab, instant)
					end
				end)
				return
			end

			local currentH = contentHost.Size.Y.Offset
			if math.abs(currentH - targetH) < 0.5 then
				contentHost.Size = UDim2.new(1, 0, 0, targetH)
				return
			end

			if heightTween and heightTween.Cancel then
				heightTween:Cancel()
				heightTween = nil
			end

			heightAnimToken = heightAnimToken + 1
			local myToken = heightAnimToken

			if instant or tabBarBg.AbsoluteSize.X <= 0 then
				contentHost.ClipsDescendants = false
				contentHost.Size = UDim2.new(1, 0, 0, targetH)
				task.defer(syncParentCanvas)
			else
				contentHost.ClipsDescendants = true
				local tw = ad(contentHost, 0.28, {
					Size = UDim2.new(1, 0, 0, targetH),
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				heightTween = tw

				if tw and tw.Completed then
					tw.Completed:Connect(function()
						if heightAnimToken == myToken then
							contentHost.ClipsDescendants = false
							heightTween = nil
							syncParentCanvas()
						end
					end)
				else
					task.delay(0.28, function()
						if heightAnimToken == myToken then
							contentHost.ClipsDescendants = false
							heightTween = nil
							syncParentCanvas()
						end
					end)
				end
				tw:Play()
			end
		end

		local indTween = nil
		local isAnimatingIndicator = false
		local lastSnappedRelX = nil
		local lastSnappedW = nil

		local function snapIndicator(targetBtn, instant)
			if not targetBtn or not tabBarBg then
				return
			end
			local bgW = tabBarBg.AbsoluteSize.X
			local btnW = targetBtn.AbsoluteSize.X
			if bgW <= 0 or btnW <= 0 then
				return
			end

			local scale = getUIScale()
			local padPx = 3 * scale
			local btnLeft = targetBtn.AbsolutePosition.X - tabBarBg.AbsolutePosition.X

			local indW = math.clamp(btnW - (6 * scale), 20 * scale, math.max(bgW - (8 * scale), 10))
			local widthScale = indW / bgW

			local halfW = (indW / 2) / bgW
			local minCenter = halfW + (padPx / bgW)
			local maxCenter = 1 - halfW - (padPx / bgW)
			if minCenter > maxCenter then
				minCenter, maxCenter = 0.5, 0.5
			end

			local rawCenter = (btnLeft + (btnW / 2)) / bgW
			local centerScale = math.clamp(rawCenter, minCenter, maxCenter)

			lastSnappedRelX = btnLeft
			lastSnappedW = btnW
			indicator.Visible = true

			local targetPos = UDim2.new(centerScale, 0, 0.5, 0)
			local targetSize = UDim2.new(widthScale, 0, 1, -6)

			if indTween and indTween.Cancel then
				indTween:Cancel()
				indTween = nil
			end

			if instant then
				isAnimatingIndicator = false
				indicator.Position = targetPos
				indicator.Size = targetSize
			else
				isAnimatingIndicator = true
				local tw = ad(indicator, 0.22, {
					Position = targetPos,
					Size = targetSize,
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				indTween = tw
				if tw and tw.Completed then
					tw.Completed:Connect(function()
						if indTween == tw then
							isAnimatingIndicator = false
							indTween = nil
						end
					end)
				else
					task.delay(0.22, function()
						if indTween == tw then
							isAnimatingIndicator = false
							indTween = nil
						end
					end)
				end
				tw:Play()
			end
		end

		local function getInterpolatedWidth(progress, bgW, bgX)
			local tabs = tabbox.Tabs
			local N = #tabs
			local scale = getUIScale()
			if N <= 1 then
				local w = tabs[1].UIElements.Button.AbsoluteSize.X
				return math.clamp(w - (6 * scale), 20 * scale, math.max(bgW - (8 * scale), 10)) / bgW
			end

			local centers = {}
			local widths = {}
			for i, t in ipairs(tabs) do
				local btn = t.UIElements.Button
				local btnLeft = btn.AbsolutePosition.X - bgX
				local btnW = btn.AbsoluteSize.X
				local indW = math.clamp(btnW - (6 * scale), 20 * scale, math.max(bgW - (8 * scale), 10))
				centers[i] = (btnLeft + (btnW / 2)) / bgW
				widths[i] = indW / bgW
			end

			if progress <= centers[1] then
				return widths[1]
			end
			if progress >= centers[N] then
				return widths[N]
			end

			for i = 1, N - 1 do
				if progress >= centers[i] and progress <= centers[i + 1] then
					local span = centers[i + 1] - centers[i]
					local alpha = (span > 0) and math.clamp((progress - centers[i]) / span, 0, 1) or 0
					return widths[i] + (widths[i + 1] - widths[i]) * alpha
				end
			end

			return widths[1]
		end

		local function updateButtonSizes()
			local N = #tabbox.Tabs
			if N == 0 then
				return
			end

			local scale = getUIScale()
			local weights = {}
			local totalWeight = 0
			for i, t in ipairs(tabbox.Tabs) do
				local lbl = t.UIElements.TitleLabel
				local icon = t.UIElements.IconObj
				local fallbackLen = (utf8 and utf8.len(t.Title)) or string.len(t.Title)
				local textW = (lbl and lbl.TextBounds.X > 0 and (lbl.TextBounds.X / scale)) or (fallbackLen * 10)
				local iconW = icon and 19 or 0
				local w = math.max(textW + iconW + 18, 28)
				weights[i] = w
				totalWeight = totalWeight + w
			end

			if totalWeight <= 0 then
				totalWeight = N
			end

			for i, t in ipairs(tabbox.Tabs) do
				local ratio = weights[i] / totalWeight
				t.UIElements.Button.Size = UDim2.new(ratio, 0, 1, 0)
			end

			if tabbox.ActiveTab then
				task.defer(function()
					if tabbox.ActiveTab then
						snapIndicator(tabbox.ActiveTab.UIElements.Button, true)
					end
				end)
			end
		end

		local isDragging = false
		local activeInput = nil
		local startTouchX = 0
		local dragMoved = false

		function tabbox.SelectTab(self, targetTab, instant, forceSnap)
			if not targetTab then
				return
			end
			local isSame = (tabbox.ActiveTab == targetTab)
			if isSame and not forceSnap then
				return
			end

			local prevTab = tabbox.ActiveTab
			tabbox.ActiveTab = targetTab

			snapIndicator(targetTab.UIElements.Button, instant)
			task.defer(function()
				if tabbox.ActiveTab == targetTab and not isDragging then
					local btn = targetTab.UIElements.Button
					local relX = btn.AbsolutePosition.X - tabBarBg.AbsolutePosition.X
					if (not indicator.Visible) or (lastSnappedRelX and math.abs(relX - lastSnappedRelX) > 1) then
						snapIndicator(btn, true)
					end
				end
			end)

			local light = isLight()
			local activeCol = light and Color3.fromHex("#09090B") or Color3.fromHex("#FFFFFF")
			local inactiveCol = light and Color3.fromHex("#71717A") or Color3.fromHex("#A1A1AA")

			for _, subTab in ipairs(tabbox.Tabs) do
				local isCurrent = (subTab == targetTab)
				local col = isCurrent and activeCol or inactiveCol
				local trans = isCurrent and 0 or 0.45

				ad(subTab.UIElements.TitleLabel, 0.22, {
					TextColor3 = col,
					TextTransparency = trans,
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()

				if subTab.UIElements.IconObj then
					local img = subTab.UIElements.IconObj:FindFirstChildOfClass("ImageLabel", true)
					if img then
						ad(img, 0.22, {
							ImageColor3 = col,
							ImageTransparency = trans,
						}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
					end
				end
			end

			if isSame then
				updateContentHeight(targetTab, instant)
				return
			end

			local dir = 1
			if prevTab and prevTab.Index then
				dir = (targetTab.Index > prevTab.Index) and 1 or -1
			end

			if prevTab and prevTab.UIElements and prevTab.UIElements.PageFrame then
				local prevPage = prevTab.UIElements.PageFrame
				if pageTweens[prevPage] and pageTweens[prevPage].Cancel then
					pageTweens[prevPage]:Cancel()
					pageTweens[prevPage] = nil
				end
				prevPage.Visible = false
				prevPage.Position = UDim2.new(0, 0, 0, 0)
			end

			local newPage = targetTab.UIElements.PageFrame
			if pageTweens[newPage] and pageTweens[newPage].Cancel then
				pageTweens[newPage]:Cancel()
				pageTweens[newPage] = nil
			end
			newPage.Visible = true

			if instant then
				newPage.Position = UDim2.new(0, 0, 0, 0)
			else
				newPage.Position = UDim2.new(dir * 0.04, 0, 0, 0)
				local pTw = ad(newPage, 0.24, {
					Position = UDim2.new(0, 0, 0, 0),
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				pageTweens[newPage] = pTw
				pTw:Play()
			end

			updateContentHeight(targetTab, instant)
			task.defer(syncParentCanvas)
		end

		local function previewHighlight(targetIndex)
			local light = isLight()
			local activeCol = light and Color3.fromHex("#09090B") or Color3.fromHex("#FFFFFF")
			local inactiveCol = light and Color3.fromHex("#71717A") or Color3.fromHex("#A1A1AA")

			for idx, subTab in ipairs(tabbox.Tabs) do
				local isHover = (idx == targetIndex)
				local col = isHover and activeCol or inactiveCol
				local trans = isHover and 0 or 0.45

				ad(subTab.UIElements.TitleLabel, 0.18, {
					TextColor3 = col,
					TextTransparency = trans,
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()

				if subTab.UIElements.IconObj then
					local img = subTab.UIElements.IconObj:FindFirstChildOfClass("ImageLabel", true)
					if img then
						ad(img, 0.18, {
							ImageColor3 = col,
							ImageTransparency = trans,
						}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
					end
				end
			end
		end

		local function getTabAtScreenX(screenX)
			if #tabbox.Tabs == 0 then
				return nil
			end
			local bgW = tabBarBg.AbsoluteSize.X
			local bgX = tabBarBg.AbsolutePosition.X
			if bgW <= 0 then
				return tabbox.Tabs[1]
			end

			for _, t in ipairs(tabbox.Tabs) do
				local btn = t.UIElements.Button
				local left = btn.AbsolutePosition.X
				local right = left + btn.AbsoluteSize.X
				if screenX >= left and screenX <= right then
					return t
				end
			end

			local rawProgress = (screenX - bgX) / bgW
			local closestTab = tabbox.Tabs[1]
			local minDiff = math.huge
			for _, t in ipairs(tabbox.Tabs) do
				local btn = t.UIElements.Button
				local btnCenterScale = ((btn.AbsolutePosition.X - bgX) + (btn.AbsoluteSize.X / 2)) / bgW
				local diff = math.abs(rawProgress - btnCenterScale)
				if diff < minDiff then
					minDiff = diff
					closestTab = t
				end
			end
			return closestTab
		end

		local function onDragStart(input)
			if isDragging then
				return
			end
			isDragging = true
			activeInput = input
			dragMoved = false
			startTouchX = input.Position.X
			if ah.Tab and ah.Tab.UIElements and ah.Tab.UIElements.ContainerFrame then
				ah.Tab.UIElements.ContainerFrame.ScrollingEnabled = false
			end
			ad(indScale, 0.2, { Scale = 1.08 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play()
		end

		local function onDragUpdate(input)
			if not isDragging or #tabbox.Tabs <= 1 then
				return
			end
			local bgW = tabBarBg.AbsoluteSize.X
			if bgW <= 0 then
				return
			end
			local bgX = tabBarBg.AbsolutePosition.X
			local scale = getUIScale()

			local rawProgress = (input.Position.X - bgX) / bgW

			if math.abs(input.Position.X - startTouchX) > 6 then
				dragMoved = true
			end

			if not dragMoved then
				return
			end

			local dynamicWidth = getInterpolatedWidth(rawProgress, bgW, bgX)
			local halfW = dynamicWidth / 2
			local padPx = 3 * scale
			local minCenter = halfW + (padPx / bgW)
			local maxCenter = 1 - halfW - (padPx / bgW)
			if minCenter > maxCenter then
				minCenter, maxCenter = 0.5, 0.5
			end

			local clampedCenter = math.clamp(rawProgress, minCenter, maxCenter)

			ad(indicator, 0.06, {
				Position = UDim2.new(clampedCenter, 0, 0.5, 0),
				Size = UDim2.new(dynamicWidth, 0, 1, -6),
			}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()

			local closestTab = tabbox.Tabs[1]
			local minDiff = math.huge
			for _, t in ipairs(tabbox.Tabs) do
				local btn = t.UIElements.Button
				local btnCenterScale = ((btn.AbsolutePosition.X - bgX) + (btn.AbsoluteSize.X / 2)) / bgW
				local diff = math.abs(clampedCenter - btnCenterScale)
				if diff < minDiff then
					minDiff = diff
					closestTab = t
				end
			end
			previewHighlight(closestTab.Index)
		end

		local function onDragEnd(input)
			if not isDragging then
				return
			end
			isDragging = false
			activeInput = nil

			if ah.Tab and ah.Tab.UIElements and ah.Tab.UIElements.ContainerFrame then
				ah.Tab.UIElements.ContainerFrame.ScrollingEnabled = true
			end

			ad(indScale, 0.22, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()

			-- 无论点击还是滑动松手，都直接按坐标选中对应选项卡，避免 Touch/MouseButton1Click 丢失导致 ESP 切不过去
			local targetTab = getTabAtScreenX(input.Position.X)
			if targetTab then
				tabbox:SelectTab(targetTab, false, true)
			elseif tabbox.ActiveTab then
				snapIndicator(tabbox.ActiveTab.UIElements.Button, false)
			end
		end

		aa.AddSignal(tabBarBg.InputBegan, function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				onDragStart(input)
			end
		end)

		aa.AddSignal(uis.InputChanged, function(input)
			if not isDragging or not mainFrame.Parent then
				return
			end
			if input == activeInput
				or (input.UserInputType == Enum.UserInputType.MouseMovement and activeInput and activeInput.UserInputType == Enum.UserInputType.MouseButton1)
			then
				onDragUpdate(input)
			end
		end)

		aa.AddSignal(uis.InputEnded, function(input)
			if not isDragging then
				return
			end
			if input == activeInput
				or input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			then
				onDragEnd(input)
			end
		end)

		function tabbox.Tab(self, subCfg)
			subCfg = subCfg or {}
			local subTitle = subCfg.Title or ("Tab " .. (#tabbox.Tabs + 1))
			local subIcon = subCfg.Icon
			local tabIndex = #tabbox.Tabs + 1

			local subTab = {
				Title = subTitle,
				Icon = subIcon,
				Index = tabIndex,
				Gap = ah.Tab and ah.Tab.Gap or 6,
				Elements = {},
				UIElements = {},
			}

			local btn = ab("TextButton", {
				Size = UDim2.new(0, 0, 1, 0),
				LayoutOrder = tabIndex,
				BackgroundTransparency = 1,
				Text = "",
				Active = true,
				ZIndex = 3,
				Parent = tabButtonsList,
			}, {
				ab("UIListLayout", {
					FillDirection = "Horizontal",
					HorizontalAlignment = "Center",
					VerticalAlignment = "Center",
					Padding = UDim.new(0, 5),
					SortOrder = "LayoutOrder",
				}),
				ab("UIPadding", {
					PaddingLeft = UDim.new(0, 6),
					PaddingRight = UDim.new(0, 6),
				}),
			})

			local light = isLight()
			local initialCol = light and Color3.fromHex("#71717A") or Color3.fromHex("#A1A1AA")

			local iconObj
			if subIcon then
				iconObj = aa.Image(
					subIcon,
					subIcon .. ":" .. subTitle,
					0,
					ah.Window and ah.Window.Folder,
					"Tabbox",
					false
				)
				iconObj.Size = UDim2.new(0, 14, 0, 14)
				iconObj.LayoutOrder = 1
				iconObj.Parent = btn
				local img = iconObj:FindFirstChildOfClass("ImageLabel", true)
				if img then
					img.ImageColor3 = initialCol
					img.ImageTransparency = 0.45
				end
				subTab.UIElements.IconObj = iconObj
			end

			local lbl = ab("TextLabel", {
				Text = subTitle,
				TextSize = 13,
				LayoutOrder = 2,
				FontFace = Font.new(aa.Font, Enum.FontWeight.SemiBold),
				TextColor3 = initialCol,
				TextTransparency = 0.45,
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.XY,
				TextWrapped = false,
				TextTruncate = Enum.TextTruncate.None,
				Parent = btn,
			})

			aa.AddSignal(lbl:GetPropertyChangedSignal("TextBounds"), updateButtonSizes)

			aa.AddSignal(btn.MouseEnter, function()
				if subTab ~= tabbox.ActiveTab then
					ad(lbl, 0.2, { TextTransparency = 0.15 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
					if iconObj then
						local img = iconObj:FindFirstChildOfClass("ImageLabel", true)
						if img then
							ad(img, 0.2, { ImageTransparency = 0.15 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
						end
					end
				end
			end)

			aa.AddSignal(btn.MouseLeave, function()
				if subTab ~= tabbox.ActiveTab then
					ad(lbl, 0.2, { TextTransparency = 0.45 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
					if iconObj then
						local img = iconObj:FindFirstChildOfClass("ImageLabel", true)
						if img then
							ad(img, 0.2, { ImageTransparency = 0.45 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
						end
					end
				end
			end)

			aa.AddSignal(btn.MouseButton1Click, function()
				if not dragMoved and tabbox.ActiveTab ~= subTab then
					tabbox:SelectTab(subTab, false, true)
				end
			end)

			aa.AddSignal(btn.InputBegan, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					onDragStart(input)
				end
			end)

			-- 按钮布局完成或尺寸改变时，自动修正高亮滑块位置
			local function onBtnLayoutChanged()
				if tabbox.ActiveTab == subTab and not isDragging and not isAnimatingIndicator then
					local relX = btn.AbsolutePosition.X - tabBarBg.AbsolutePosition.X
					local w = btn.AbsoluteSize.X
					if w > 0 and (not indicator.Visible or lastSnappedRelX == nil or math.abs(relX - lastSnappedRelX) > 0.5 or math.abs(w - (lastSnappedW or 0)) > 0.5) then
						snapIndicator(btn, true)
					end
				end
			end

			aa.AddSignal(btn:GetPropertyChangedSignal("AbsoluteSize"), onBtnLayoutChanged)
			aa.AddSignal(btn:GetPropertyChangedSignal("AbsolutePosition"), onBtnLayoutChanged)

			local pageFrame = ab("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				Position = UDim2.new(0, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Parent = contentHost,
				Visible = false,
			}, {
				ab("UIListLayout", {
					FillDirection = "Vertical",
					Padding = UDim.new(0, ah.Tab and ah.Tab.Gap or 6),
					SortOrder = "LayoutOrder",
				}),
			})

			subTab.UIElements.Button = btn
			subTab.UIElements.TitleLabel = lbl
			subTab.UIElements.PageFrame = pageFrame
			subTab.UIElements.ContainerFrame = pageFrame

			local elementsModule = ah.ElementsModule
			elementsModule.Load(
				subTab,
				pageFrame,
				elementsModule.Elements,
				ah.Window,
				ah.WindUI,
				nil,
				elementsModule,
				ah.UIScale,
				ah.Tab
			)

			local listLayout = pageFrame:FindFirstChildOfClass("UIListLayout")
			if listLayout then
				aa.AddSignal(listLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
					if tabbox.ActiveTab == subTab then
						-- 初次渲染前直接贴合，已渲染后平滑拉长/拉短
						local isInitialBuild = (contentHost.AbsoluteSize.Y <= 0 or tabBarBg.AbsoluteSize.X <= 0)
						updateContentHeight(subTab, isInitialBuild)
						task.defer(syncParentCanvas)
					end
				end)
			end

			table.insert(tabbox.Tabs, subTab)

			updateButtonSizes()
			updateTabTheme()

			local curActive = tabbox.ActiveTab or subTab
			tabbox:SelectTab(curActive, true, true)

			return subTab
		end

		aa.AddSignal(tabBarBg:GetPropertyChangedSignal("AbsoluteSize"), updateButtonSizes)
		aa.AddSignal(mainFrame:GetPropertyChangedSignal("AbsoluteSize"), syncParentCanvas)
		aa:OnThemeChange(updateTabTheme)

		tabbox.AddTab = tabbox.Tab

		return tabbox.__type, tabbox
	end

	return af
end function a.bc()
	local aa = a.load'd'
	local ab = aa.New
	local ac = aa.NewRoundFrame
	local ad = aa.Tween

	local uis = game:GetService("UserInputService")

	local af = {}

	function af.New(ag, ah)
		ah = ah or {}
		local radius = ah.Radius or (ah.Window and ah.Window.ElementConfig and ah.Window.ElementConfig.UICorner) or 16
		local padding = ah.Padding or (ah.Window and ah.Window.ElementConfig and ah.Window.ElementConfig.UIPadding) or 12
		local useNewElements = ah.Window and ah.Window.NewElements

		local faq = {
			__type = "FAQ",
			Title = ah.Title or "FAQ",
			Desc = ah.Desc or nil,
			Icon = ah.Icon or "help-circle",
			IconSize = ah.IconSize or 20,
			IconThemed = ah.IconThemed ~= false,
			Opened = ah.Opened or false,
			Popped = false,
			DragMode = false,
			Draggable = ah.Draggable ~= false,
			Destroyed = false,
			PopupIcon = ah.PopupIcon or "expand",
			PopupWidth = ah.PopupWidth,
			HeaderSize = 48,
			Elements = {},
			UIElements = {},
		}

		local iconContainer = ab("Frame", {
			Name = "IconContainer",
			Size = UDim2.new(0, faq.IconSize, 0, faq.IconSize),
			BackgroundTransparency = 1,
			LayoutOrder = 1,
		})

		local iconObj = nil
		local function refreshIcon(iconName)
			if iconObj then iconObj:Destroy() end
			if iconName and iconName ~= "" then
				iconObj = aa.Image(
					iconName,
					iconName .. ":FAQ",
					0,
					ah.Window and ah.Window.Folder,
					"FAQ",
					true,
					faq.IconThemed,
					"ElementIcon"
				)
				iconObj.Size = UDim2.new(1, 0, 1, 0)
				iconObj.Parent = iconContainer
			end
		end
		refreshIcon(faq.Icon)

		local titleLbl = ab("TextLabel", {
			Name = "Title",
			Text = faq.Title,
			TextSize = 15,
			FontFace = Font.new(aa.Font, Enum.FontWeight.SemiBold),
			TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0),
			BackgroundTransparency = 1,
			TextWrapped = true,
			ThemeTag = { TextColor3 = "ElementTitle" },
		})

		local descLbl = ab("TextLabel", {
			Name = "Desc",
			Text = faq.Desc or "",
			TextSize = 12,
			FontFace = Font.new(aa.Font, Enum.FontWeight.Medium),
			TextColor3 = Color3.fromHex"#8E8E93",
			TextTransparency = 0.25,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0),
			BackgroundTransparency = 1,
			TextWrapped = true,
			Visible = (faq.Desc ~= nil and faq.Desc ~= ""),
		})

		-- 表头：icon + 文字 + 「弹出」小按钮 + 箭头，所以文字列要再扣掉 20 + 12
		local textCol = ab("Frame", {
			Name = "TextCol",
			Size = UDim2.new(1, -faq.IconSize - 76, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = 2,
		}, {
			ab("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 2),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
			titleLbl,
			descLbl,
		})

		local arrowIcon = ab("ImageLabel", {
			Name = "Arrow",
			Size = UDim2.new(0, 16, 0, 16),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			BackgroundTransparency = 1,
			Image = aa.Icon("chevron-down")[1],
			ImageRectSize = aa.Icon("chevron-down")[2].ImageRectSize,
			ImageRectOffset = aa.Icon("chevron-down")[2].ImageRectPosition,
			ThemeTag = { ImageColor3 = "Icon" },
			ImageTransparency = 0.35,
			Rotation = faq.Opened and 180 or 0,
		})

		local arrowContainer = ab("Frame", {
			Name = "ArrowContainer",
			Size = UDim2.new(0, 20, 0, 20),
			BackgroundTransparency = 1,
			LayoutOrder = 4,
		}, {
			arrowIcon,
		})

		-- 拖动模式的提示底色
		local dragGlow = ac(999, "Squircle", {
			Size = UDim2.new(1, 0, 1, 0),
			ImageTransparency = 1,
			ThemeTag = { ImageColor3 = "Text" },
			ZIndex = 0,
			Parent = arrowContainer,
		})

		-- 箭头本身也是一个按钮：锁住拖动时，点它进入/退出拖动模式
		local arrowBtn = ab("TextButton", {
			Name = "ArrowBtn",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			Active = true,
			ZIndex = 3,
			Parent = arrowContainer,
		})

		local function updateDragVisual()
			if dragGlow then
				local active = faq.Popped and not faq.Draggable and faq.DragMode
				dragGlow.ImageTransparency = active and 0.8 or 1
			end
		end

		-- 箭头左侧的弹出按钮
		local popIcon = aa.Image(
			faq.PopupIcon,
			"FAQ:Popout",
			0,
			ah.Window and ah.Window.Folder,
			"FAQ",
			true,
			faq.IconThemed,
			"ElementIcon"
		)
		popIcon.Size = UDim2.new(0, 14, 0, 14)
		popIcon.AnchorPoint = Vector2.new(0.5, 0.5)
		popIcon.Position = UDim2.new(0.5, 0, 0.5, 0)

		local popoutBtn = ab("TextButton", {
			Name = "Popout",
			Size = UDim2.new(0, 20, 0, 20),
			BackgroundTransparency = 1,
			Text = "",
			Active = true,
			LayoutOrder = 3,
		}, {
			popIcon,
		})

		local popBg = ac(999, "Squircle", {
			Size = UDim2.new(1, 0, 1, 0),
			ImageTransparency = 1,
			ZIndex = 0,
			ThemeTag = { ImageColor3 = "Text" },
			Parent = popoutBtn,
		})

		local popCloseIcon = aa.Image("x", "FAQ:Close", 0, ah.Window and ah.Window.Folder, "FAQ", true, true, "Icon")
		popCloseIcon.Size = UDim2.new(0, 14, 0, 14)
		popCloseIcon.AnchorPoint = Vector2.new(0.5, 0.5)
		popCloseIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
		popCloseIcon.ZIndex = 2
		popCloseIcon.Visible = false
		popCloseIcon.Parent = popoutBtn

		local headerBtn = ab("TextButton", {
			Name = "Header",
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Text = "",
			Active = true,
			ZIndex = 6,
			LayoutOrder = 1,
		}, {
			ab("UIPadding", {
				PaddingTop = UDim.new(0, padding),
				PaddingBottom = UDim.new(0, padding),
				PaddingLeft = UDim.new(0, padding + 2),
				PaddingRight = UDim.new(0, padding + 2),
			}),
			ab("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 12),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
			iconContainer,
			textCol,
			popoutBtn,
			arrowContainer,
		})

		local contentHost = ab("Frame", {
			Name = "ContentHost",
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ClipsDescendants = false,
			Position = UDim2.new(0, 0, 0, faq.HeaderSize),
			-- 关键：内容始终可见，靠 mainFrame 的 ClipsDescendants 负责“收起”。
			-- 折叠时也保持布局，展开时才能量到真实高度。
			Visible = true,
			ZIndex = 5,
		}, {
			ab("UIPadding", {
				PaddingLeft = UDim.new(0, padding),
				PaddingRight = UDim.new(0, padding),
				PaddingBottom = UDim.new(0, padding),
				PaddingTop = UDim.new(0, 4),
			}),
			ab("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				Padding = UDim.new(0, (ah.Tab and ah.Tab.Gap) or 6),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})

		local mainFrame = ac(radius, "Squircle", {
			Size = UDim2.new(1, 0, 0, faq.HeaderSize),
			AutomaticSize = Enum.AutomaticSize.None,
			ClipsDescendants = true,
			Parent = ah.Parent,
			ThemeTag = {
				ImageColor3 = (useNewElements and "ElementBackground" or "Text"),
				ImageTransparency = (useNewElements and "ElementBackgroundTransparency" or nil),
			},
			ImageTransparency = (not useNewElements) and 0.93 or nil,
		}, {
			headerBtn,
			contentHost,
		})

		local outline = ac(radius, "SquircleOutline", {
			Size = UDim2.new(1, 0, 1, 0),
			ImageTransparency = 0.92,
			ThemeTag = { ImageColor3 = "Outline" },
			ZIndex = 8,
			Active = false,
			Parent = mainFrame,
		})

		local elementsModule = ah.ElementsModule
		elementsModule.Load(
			faq,
			contentHost,
			elementsModule.Elements,
			ah.Window,
			ah.WindUI,
			nil,
			elementsModule,
			ah.UIScale,
			ah.Tab
		)

		local function getUIScale()
			-- 优先读窗口上真实的 UIScale，避免 ah.UIScale 是旧数字导致弹窗坐标偏移
			local win = ah.Window and ah.Window.UIElements and ah.Window.UIElements.Main
			if win then
				local sc = win:FindFirstChildOfClass("UIScale")
				if sc and sc.Scale and sc.Scale > 0 then
					return sc.Scale
				end
			end
			if typeof(ah.UIScale) == "Instance" and ah.UIScale:IsA("UIScale") then
				return math.max(ah.UIScale.Scale, 0.01)
			elseif type(ah.UIScale) == "number" and ah.UIScale > 0 then
				return ah.UIScale
			end
			return 1
		end

		local function popupScale(root)
			if root then
				local sx = root.Size.X.Offset
				local ax = root.AbsoluteSize.X
				if sx > 0 and ax > 0 then
					return ax / sx
				end
			end
			return getUIScale()
		end

		local function syncParentCanvas()
			if ah.Tab and ah.Tab.UIElements and ah.Tab.UIElements.ContainerFrame then
				local cf = ah.Tab.UIElements.ContainerFrame
				if cf.AutomaticCanvasSize == Enum.AutomaticSize.None then
					local scale = getUIScale()
					local cfLayout = cf:FindFirstChildOfClass("UIListLayout")
					if cfLayout then
						local contentH = cfLayout.AbsoluteContentSize.Y / scale
						local minH = (cf.AbsoluteWindowSize.Y / scale) + 10
						cf.CanvasSize = UDim2.new(0, 0, 0, math.max(contentH + 40, minH))
					end
				end
			end
		end

		local function calcHeaderH()
			local scale = getUIScale()
			local h = headerBtn.AbsoluteSize.Y / scale
			if h <= 0 then
				local textH = (descLbl.Visible and 38 or 20) + (padding * 2)
				h = math.max(textH, 48)
			end
			return h
		end

		-- 内容高度：contentHost 自带上下内边距，直接用它的实际高度；
		-- 万一还没布局出来，再退回 UIListLayout 的内容尺寸手动补内边距。
		local function measureContentH()
			local scale = getUIScale()
			local h = contentHost.AbsoluteSize.Y / scale
			if h > 0 then
				return h
			end
			local lay = contentHost:FindFirstChildOfClass("UIListLayout")
			if lay and lay.AbsoluteContentSize.Y > 0 then
				return lay.AbsoluteContentSize.Y / scale + padding + 4
			end
			return 0
		end

		local heightTween = nil
		local animToken = 0

		local function updateState(instant)
			local headH = calcHeaderH()
			contentHost.Position = UDim2.new(0, 0, 0, headH)
			contentHost.Visible = true

			local targetH = headH
			if faq.Opened then
				targetH = headH + measureContentH()
			end

			-- 每次更新递增 token，旧补间的 Completed 回来时直接作废
			animToken = animToken + 1
			local myToken = animToken

			if heightTween and heightTween.Cancel then
				heightTween:Cancel()
				heightTween = nil
			end

			if instant then
				mainFrame.Size = UDim2.new(1, 0, 0, targetH)
				arrowIcon.Rotation = faq.Opened and 180 or 0
				task.defer(syncParentCanvas)
			else
				ad(arrowIcon, 0.28, {
					Rotation = faq.Opened and 180 or 0,
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()

				local tw = ad(mainFrame, 0.32, {
					Size = UDim2.new(1, 0, 0, targetH),
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

				heightTween = tw
				tw.Completed:Connect(function()
					if myToken ~= animToken then
						return
					end
					heightTween = nil

					-- 补一次校准：动画期间内容如果才完成布局，这里直接贴合，不会停在半开状态
					local wantH = calcHeaderH()
					if faq.Opened then
						wantH = wantH + measureContentH()
					end
					if math.abs(mainFrame.Size.Y.Offset - wantH) > 0.5 then
						mainFrame.Size = UDim2.new(1, 0, 0, wantH)
					end
					syncParentCanvas()
				end)
				tw:Play()
			end
		end

		-- ===== 整张卡片弹出成浮窗 =====
		local popup = nil
		local popupConns = {}
		local returningPopup = false
		local popupDragSuppressed = false

		local function windowPart()
			local win = ah.Window and ah.Window.UIElements and ah.Window.UIElements.Main
			return win
		end

		local function pointInWindow(x, y)
			local win = windowPart()
			if not win then
				return false
			end
			local wp = win.AbsolutePosition
			local ws = win.AbsoluteSize
			return x >= wp.X and x <= wp.X + ws.X and y >= wp.Y and y <= wp.Y + ws.Y
		end

		local function popupInWindow(root)
			local pos = root.AbsolutePosition
			local size = root.AbsoluteSize
			return pointInWindow(pos.X + size.X * 0.5, pos.Y + size.Y * 0.5)
		end

		local function disconnectPopup()
			for _, conn in ipairs(popupConns) do
				pcall(function()
					conn:Disconnect()
				end)
			end
			popupConns = {}
		end

		-- 把当前显示顺序写进 LayoutOrder，卡片飞回来时才能插回原位置
		local function bakeListOrder(parent, card)
			if not parent then
				return nil
			end
			local kids = parent:GetChildren()
			local list = {}
			for _, c in ipairs(kids) do
				if c:IsA("GuiObject") then
					table.insert(list, c)
				end
			end
			table.sort(list, function(a, b)
				if a.LayoutOrder ~= b.LayoutOrder then
					return a.LayoutOrder < b.LayoutOrder
				end
				return table.find(kids, a) < table.find(kids, b)
			end)
			local idx = nil
			for i, c in ipairs(list) do
				if c == card then
					idx = i
				end
				c.LayoutOrder = i
			end
			return idx
		end

		local function buildPopup()
			local win = windowPart()
			if not win then
				return nil
			end

			local scale = getUIScale()
			local cardW = math.max(mainFrame.AbsoluteSize.X / scale, 120)
			local winPos = win.AbsolutePosition
			local winSize = win.AbsoluteSize
			local cardPos = mainFrame.AbsolutePosition

			local homeX = (cardPos.X - winPos.X) / scale
			homeX = math.clamp(homeX, 6, math.max(6, (winSize.X / scale) - cardW - 6))
			local homeY = (cardPos.Y - winPos.Y) / scale
			homeY = math.max(6, math.min(homeY, (winSize.Y / scale) - 90))
			local home = UDim2.new(0, homeX, 0, homeY)

			local listParent = mainFrame.Parent
			local listIndex = bakeListOrder(listParent, mainFrame)

			local root = ab("CanvasGroup", {
				Name = "FAQPopup",
				Size = UDim2.new(0, cardW, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Position = home,
				GroupTransparency = 0,
				ZIndex = 50000,
				Parent = win,
			})

			-- 拖动 WindUI 本体时，弹窗留在屏幕原处（与窗口分离）
			local lastWinPos = win.AbsolutePosition
			table.insert(popupConns, win:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
				local p = popup
				if not p or not p.root then
					return
				end
				local now = win.AbsolutePosition
				local dx = now.X - lastWinPos.X
				local dy = now.Y - lastWinPos.Y
				lastWinPos = now
				if dx == 0 and dy == 0 then
					return
				end
				local sc = popupScale(p.root)
				local pos = p.root.Position
				p.root.Position = UDim2.new(
					pos.X.Scale,
					pos.X.Offset - dx / sc,
					pos.Y.Scale,
					pos.Y.Offset - dy / sc
				)
			end))

			return {
				root = root,
				home = home,
				listParent = listParent,
				listIndex = listIndex,
			}
		end

		local function ensureDropHint(p)
			if p.hint then
				local h = p.hintH or 110
				local border = p.hint:FindFirstChild("Border")
				local content = p.hint:FindFirstChild("Content")
				if border then
					border.Size = UDim2.new(1, 0, 0, h)
				end
				if content then
					content.Size = UDim2.new(1, 0, 0, h)
				end
				return p.hint
			end
			if not (p.listParent and p.listParent.Parent and p.listIndex) then
				return nil
			end

			local hintH = p.hintH or 110
			local hint = ab("Frame", {
				Name = "FAQDropHint",
				Size = UDim2.new(1, 0, 0, 0),
				BackgroundTransparency = 1,
				ClipsDescendants = true,
				LayoutOrder = p.listIndex or 0,
				Visible = true,
				Parent = p.listParent,
			})

			-- 边框单独放，避免被内容的 UIListLayout 当成列表项
			local border = ab("Frame", {
				Name = "Border",
				Size = UDim2.new(1, 0, 0, hintH),
				BackgroundTransparency = 1,
				ZIndex = 1,
				Parent = hint,
			})

			ac(radius, "Squircle", {
				Size = UDim2.new(1, 0, 1, 0),
				ImageTransparency = 0.94,
				ThemeTag = { ImageColor3 = "Text" },
				Parent = border,
			})

			ac(radius, "SquircleOutline", {
				Size = UDim2.new(1, 0, 1, 0),
				ImageTransparency = 0.5,
				ThemeTag = { ImageColor3 = "Outline" },
				Parent = border,
			})

			local content = ab("Frame", {
				Name = "Content",
				Size = UDim2.new(1, 0, 0, hintH),
				BackgroundTransparency = 1,
				ZIndex = 2,
				Parent = hint,
			})

			ab("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 4),
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = content,
			})

			local iconName = ah.DropIcon or "undo-2"
			if not aa.Icon(iconName) then
				iconName = "move"
			end
			local dropIcon = aa.Image(iconName, "FAQ:DropHint", 0, ah.Window and ah.Window.Folder, "FAQ", true, true, "Icon")
			dropIcon.Size = UDim2.new(0, 20, 0, 20)
			dropIcon.LayoutOrder = 1
			dropIcon.Parent = content

			ab("TextLabel", {
				Text = ah.DropTitle or "放回这里",
				TextSize = 14,
				FontFace = Font.new(aa.Font, Enum.FontWeight.SemiBold),
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				TextXAlignment = Enum.TextXAlignment.Center,
				ThemeTag = { TextColor3 = "ElementTitle" },
				LayoutOrder = 2,
				Parent = content,
			})

			ab("TextLabel", {
				Text = ah.DropDesc or "松手恢复 FAQ 位置",
				TextSize = 12,
				FontFace = Font.new(aa.Font, Enum.FontWeight.Medium),
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextTransparency = 0.35,
				ThemeTag = { TextColor3 = "Text" },
				LayoutOrder = 3,
				Parent = content,
			})

			p.hint = hint
			p.hintH = hintH
			return hint
		end

		local function setDropHint(show)
			local p = popup
			if not p then
				return
			end

			if show then
				if p.hintShown then
					return
				end
				p.hintShown = true
				p.hintToken = (p.hintToken or 0) + 1

				-- 占位高度按卡片当前高度来，展开时间长就高、收起就矮，并受窗口高度限制
				local scale = getUIScale()
				local win = windowPart()
				local cardH = mainFrame.AbsoluteSize.Y / scale
				local maxH = win and (win.AbsoluteSize.Y / scale) * 0.45 or 240
				p.hintH = math.clamp(cardH, 90, math.max(90, math.min(maxH, 260)))

				local hint = p.hint or ensureDropHint(p)
				if not hint then
					p.hintShown = false
					return
				end
				ad(hint, 0.26, {
					Size = UDim2.new(1, 0, 0, p.hintH or 110),
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
			else
				if not p.hintShown then
					return
				end
				p.hintShown = false
				local hint = p.hint
				if not hint then
					return
				end
				p.hintToken = (p.hintToken or 0) + 1
				local token = p.hintToken
				ad(hint, 0.2, {
					Size = UDim2.new(1, 0, 0, 0),
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
				task.delay(0.24, function()
					if p.hintToken == token and p.hint == hint and not p.hintShown then
						p.hint = nil
						if hint.Parent then
							hint:Destroy()
						end
					end
				end)
			end
		end

		function faq.PopOut(self, instant)
			if faq.Destroyed or faq.Popped or returningPopup then
				return
			end

			local built = buildPopup()
			if not built then
				return
			end

			popup = built
			faq.Popped = true

			faq.DragMode = false
			popIcon.Visible = false
			popCloseIcon.Visible = true
			updateDragVisual()

			mainFrame.Parent = built.root
			mainFrame.Position = UDim2.new(0, 0, 0, 0)

			if instant then
				built.root.Position = built.home
			else
				built.root.Position = UDim2.new(
					built.home.X.Scale,
					built.home.X.Offset,
					built.home.Y.Scale,
					built.home.Y.Offset - 24
				)
				ad(built.root, 0.34, {
					Position = built.home,
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
			end
		end

		function faq.ReturnContent(self, instant)
			if not faq.Popped or returningPopup then
				return
			end
			returningPopup = true

			local p = popup
			popup = nil
			disconnectPopup()

			local function finish(grow)
				if faq.Destroyed then
					if p then
						pcall(function()
							p.root:Destroy()
						end)
					end
					return
				end

				returningPopup = false
				faq.Popped = false

				faq.DragMode = false
				popIcon.Visible = true
				popCloseIcon.Visible = false
				updateDragVisual()

				if p and p.hint then
					pcall(function()
						p.hint:Destroy()
					end)
					p.hint = nil
				end

				if p and p.listParent and p.listParent.Parent then
					mainFrame.Parent = p.listParent
					mainFrame.LayoutOrder = p.listIndex or 0
					if grow then
						mainFrame.Size = UDim2.new(1, 0, 0, 0)
					end
				end

				if p then
					pcall(function()
						p.root:Destroy()
					end)
				end

				task.defer(function()
					updateState(instant == true)
				end)
			end

			if instant or not p then
				finish(false)
			else
				-- 收回：先移动到原位置，再渐变消失，最后插回列表
				ad(p.root, 0.24, {
					Position = p.home,
					GroupTransparency = 1,
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
				task.delay(0.26, function()
					finish(false)
				end)
			end
		end

		-- ===== 按住表头：开启 Toggle 时直接弹出并跟手拖动 =====
		local headerDrag = {
			active = false,
			moved = false,
			startInput = nil,
			startPos = nil,
			wasOutside = false,
			token = nil,
		}

		local function isDragAllowed()
			local t = faq.DragToggle
			if t then
				return t.Value == true
			end
			return faq.Draggable ~= false
		end

		local function canStartHeaderDrag()
			if faq.Popped then
				return true
			end
			return isDragAllowed()
		end

		local function headerDragBegin(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1
				and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			if not canStartHeaderDrag() then
				return
			end

			headerDrag.active = true
			headerDrag.moved = false
			headerDrag.startedPopped = faq.Popped
			headerDrag.startInput = input.Position
			headerDrag.token = (ah.WindUI and ah.WindUI.GenerateGUID and ah.WindUI.GenerateGUID())
				or tostring(os.clock())

			if faq.Popped and popup then
				headerDrag.startPos = popup.root.Position
				headerDrag.wasOutside = not popupInWindow(popup.root)
			else
				headerDrag.startPos = nil
				headerDrag.wasOutside = false
			end

			if ah.WindUI then
				ah.WindUI.CurrentInput = headerDrag.token
			end
			if ah.Tab and ah.Tab.UIElements and ah.Tab.UIElements.ContainerFrame then
				ah.Tab.UIElements.ContainerFrame.ScrollingEnabled = false
			end
		end

		local function headerDragMove(input)
			if not headerDrag.active or not headerDrag.startInput then
				return
			end
			if input.UserInputType ~= Enum.UserInputType.MouseMovement
				and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end

			local dragScale = (faq.Popped and popup and popupScale(popup.root)) or getUIScale()
			local delta = (input.Position - headerDrag.startInput) / dragScale

			if not headerDrag.moved then
				if delta.Magnitude <= 6 then
					return
				end
				headerDrag.moved = true
				popupDragSuppressed = true

				if not faq.Popped then
					-- 开启 Toggle 时，按住表头直接弹出，不需要点 icon
					faq:PopOut(true)
					if not popup then
						headerDrag.active = false
						return
					end
					-- 从按下的位置开始跟手，避免跳一下
					popup.root.Position = popup.home
					headerDrag.startPos = popup.home
					headerDrag.startInput = input.Position
					headerDrag.wasOutside = false
					delta = (input.Position - headerDrag.startInput) / ((popup and popupScale(popup.root)) or getUIScale())
				end
			end

			if faq.Popped and popup and headerDrag.startPos then
				popup.dragged = true
				popup.root.Position = UDim2.new(
					headerDrag.startPos.X.Scale,
					headerDrag.startPos.X.Offset + delta.X,
					headerDrag.startPos.Y.Scale,
					headerDrag.startPos.Y.Offset + delta.Y
				)
				local inside = popupInWindow(popup.root)
				if not inside then
					headerDrag.wasOutside = true
				end
				setDropHint(inside)
			end
		end

		local function headerDragEnd(input)
			if not headerDrag.active then
				return
			end
			if input.UserInputType ~= Enum.UserInputType.MouseButton1
				and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end

			headerDrag.active = false
			headerDrag.startInput = nil

			if ah.WindUI and ah.WindUI.CurrentInput == headerDrag.token then
				ah.WindUI.CurrentInput = nil
			end
			headerDrag.token = nil

			local dropInside = faq.Popped and popup and headerDrag.moved
				and headerDrag.startedPopped and popupInWindow(popup.root)

			if dropInside then
				faq:ReturnContent()
			else
				setDropHint(false)
			end

			headerDrag.startPos = nil
			if ah.Tab and ah.Tab.UIElements and ah.Tab.UIElements.ContainerFrame then
				ah.Tab.UIElements.ContainerFrame.ScrollingEnabled = true
			end
			task.delay(0.2, function()
				popupDragSuppressed = false
			end)
		end

		local headerHandles = { headerBtn, iconContainer, textCol, titleLbl, descLbl }
		if iconContainer then
			for _, d in ipairs(iconContainer:GetDescendants()) do
				if d:IsA("GuiObject") then
					table.insert(headerHandles, d)
				end
			end
		end
		for _, obj in ipairs(headerHandles) do
			if obj then
				aa.AddSignal(obj.InputBegan, headerDragBegin)
			end
		end
		aa.AddSignal(uis.InputChanged, headerDragMove)
		aa.AddSignal(uis.InputEnded, headerDragEnd)

		function faq.Open(self, instant)
			faq.Opened = true
			contentHost.Visible = true
			task.defer(function()
				updateState(instant)
				-- 首次展开若还没量到内容（布局未完成），下一帧再量一次
				if faq.Opened and measureContentH() <= 0 then
					task.defer(function()
						if faq.Opened then
							updateState(true)
						end
					end)
				end
			end)
		end

		function faq.Close(self, instant)
			faq.Opened = false
			updateState(instant)
		end

		-- 注意：这里不能叫 faq.Toggle。
		-- elementsModule.Load 会在 faq 上注入各元素的构造器，其中 faq.Toggle 是“开关”元素；
		-- 再定义 faq.Toggle 会把它覆盖掉，导致 :Toggle{} 变成展开/收起，开关元素永远建不出来。
		function faq.SetOpened(self, opened, instant)
			if opened == nil then
				opened = not faq.Opened
			end
			if opened then
				faq:Open(instant)
			else
				faq:Close(instant)
			end
		end

		function faq.SetDraggable(self, value)
			faq.Draggable = value and true or false
			if faq.Draggable then
				faq.DragMode = false
			end
			updateDragVisual()
			return faq
		end

		function faq.SetDragToggle(self, toggle)
			faq.DragToggle = toggle
			return faq
		end

		function faq.SetTitle(self, text)
			faq.Title = text
			titleLbl.Text = tostring(text or "")
			task.defer(function()
				updateState(true)
			end)
		end

		function faq.SetDesc(self, text)
			faq.Desc = text
			descLbl.Text = tostring(text or "")
			descLbl.Visible = (text ~= nil and text ~= "")
			task.defer(function()
				updateState(true)
			end)
		end

		function faq.SetIcon(self, iconName)
			faq.Icon = iconName
			refreshIcon(iconName)
		end

		function faq.Destroy(self)
			faq.Destroyed = true
			faq.Popped = false
			returningPopup = false
			disconnectPopup()
			if popup and popup.hint then
				pcall(function()
					popup.hint:Destroy()
				end)
			end
			if popup and popup.root then
				pcall(function()
					popup.root:Destroy()
				end)
			end
			popup = nil
			mainFrame:Destroy()
		end

		aa.AddSignal(arrowBtn.MouseButton1Click, function()
			faq:SetOpened()
		end)

		aa.AddSignal(popoutBtn.MouseButton1Click, function()
			if faq.Popped then
				faq:ReturnContent()
			else
				faq:PopOut()
			end
		end)

		aa.AddSignal(popoutBtn.MouseEnter, function()
			ad(popBg, 0.12, { ImageTransparency = 0.9 }):Play()
		end)
		aa.AddSignal(popoutBtn.MouseLeave, function()
			ad(popBg, 0.12, { ImageTransparency = 1 }):Play()
		end)

		aa.AddSignal(headerBtn.MouseButton1Click, function()
			if popupDragSuppressed then
				popupDragSuppressed = false
				return
			end
			faq:SetOpened()
		end)

		aa.AddSignal(headerBtn.MouseEnter, function()
			ad(mainFrame, 0.15, { ImageTransparency = (not useNewElements) and 0.88 or 0.05 }):Play()
		end)
		aa.AddSignal(headerBtn.MouseLeave, function()
			ad(mainFrame, 0.15, { ImageTransparency = (not useNewElements) and 0.93 or 0 }):Play()
		end)

		local hostLayout = contentHost:FindFirstChildOfClass("UIListLayout")
		if hostLayout then
			aa.AddSignal(hostLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
				if faq.Opened and not heightTween then
					updateState(false)
				end
			end)
		end

		aa.AddSignal(headerBtn:GetPropertyChangedSignal("AbsoluteSize"), function()
			if not heightTween then
				updateState(true)
			end
		end)

		task.defer(function()
			updateState(true)
		end)

		faq.ElementFrame = mainFrame
		faq.UIElements.Main = mainFrame

		return faq.__type, faq
	end

	return af
end

function a.bd()
local aa=a.load'd'
local ab=aa.New
local ac=aa.NewRoundFrame
local ad=aa.Tween

local bdModule={}

local function parseColorInput(input)
if typeof(input)=="Color3"then
return input
end
if typeof(input)=="string"and string.sub(input,1,1)=="#"then
local ok,c=pcall(Color3.fromHex,input)
if ok then
return c
end
end
return nil
end

local function getPing()
local ok,stats=pcall(function()
return game:GetService("Stats")
end)
if ok and stats then
local ok2,item=pcall(function()
return stats.Network.ServerStatsItem["Data Ping"]
end)
if ok2 and item then
local ok3,v=pcall(function()
return item:GetValueString()
end)
if ok3 and type(v)=="string"and v~=""then
local num=tostring(v):match("^([%d%.]+)")
if num then
return num.." ms"
end
return v
end
end
end
return "64 ms"
end

local function getCreator()
local ok,name=pcall(function()
if game.CreatorType==Enum.CreatorType.User then
return game:GetService("Players"):GetNameFromUserIdAsync(game.CreatorId)
end
return game:GetService("GroupService"):GetGroupInfoAsync(game.CreatorId).Name
end)
if ok and type(name)=="string"and name~=""then
local low=string.lower(name)
if string.find(low,"place id",1,true)or string.sub(low,1,3)=="by "then
return "Unknown"
end
return name
end
return "Unknown"
end

local function authorText(a)
if a==nil or a==""then
return "By ..."
end
local t=tostring(a)
if string.sub(string.lower(t),1,3)=="by "then
return t
end
return "By "..t
end

local function formatDate(str)
if type(str)~="string"then
return str
end
local m,d,y=str:match("^(%d+)/(%d+)/(%d+)$")
if m and d and y then
return m.."/"..d.."/"..string.sub(y,-2)
end
return str
end

local STORE_FILE="EICKP_SCRIPT.json"
local IMAGE_FILE="EICKP_SCRIPT.png"

local http=game:GetService("HttpService")
local ContentProvider=game:GetService("ContentProvider")

local function hasFileApi()
return type(isfile)=="function"and type(readfile)=="function"and type(writefile)=="function"
end

local function decodeJson(raw)
if type(raw)~="string"or raw==""then
return nil
end
local ok,res=pcall(http.JSONDecode,http,raw)
if ok and type(res)=="table"then
return res
end
return nil
end

local function currentUserId()
local lp=game:GetService("Players").LocalPlayer
return lp and lp.UserId or 0
end

local function parseRecord(data)
if type(data)~="table"then
return nil
end
local id=tonumber(data.PlaceId)
if not id then
return nil
end
return{
UserId=tonumber(data.UserId)or 0,
PlaceId=math.floor(id),
Title=tostring(data.Title or data.Name or""),
Author=tostring(data.Author or""),
Thumbnail=tostring(data.Thumbnail or""),
ImageFile=tostring(data.ImageFile or""),
SavedAt=tostring(data.SavedAt or""),
}
end

local function readStored()
if not hasFileApi()then
return nil
end
local ok,raw=pcall(readfile,STORE_FILE)
if not ok then
return nil
end
local data=decodeJson(raw)
local rec=parseRecord(data)
if not rec then
return nil
end
rec.Prev=parseRecord(data.Prev)
return rec
end

local function writeStored(data)
if not hasFileApi()then
return false
end
return pcall(function()
writefile(STORE_FILE,http:JSONEncode(data))
end)
end

local function downloadIcon(placeId)
if type(game.HttpGet)~="function"then
return nil,nil
end
local ok,meta=pcall(function()
return game:HttpGet("https://thumbnails.roblox.com/v1/places/gameicons?placeIds="..tostring(placeId).."&size=512x512&format=Png&isCircular=false")
end)
if not ok or type(meta)~="string"then
return nil,nil
end
local decoded=decodeJson(meta)
local entry=decoded and decoded.data and decoded.data[1]
local url=entry and tostring(entry.imageUrl or"")
if url==""then
return nil,nil
end
local imgOk,img=pcall(function()
return game:HttpGet(url)
end)
if not imgOk or type(img)~="string"or#img==0 then
return nil,url
end
if hasFileApi()and pcall(writefile,IMAGE_FILE,img)then
return IMAGE_FILE,url
end
return nil,url
end

local function fetchPlaceInfo(placeId)
if type(game.HttpGet)~="function"then
return nil,nil
end
local ok,body=pcall(function()
return game:HttpGet("https://apis.roblox.com/universes/v1/places/"..string.format("%.0f",placeId).."/universe")
end)
if not ok or type(body)~="string"then
return nil,nil
end
local data=decodeJson(body)
local universeId=data and tonumber(data.universeId)
if not universeId then
return nil,nil
end
local ok2,body2=pcall(function()
return game:HttpGet("https://games.roblox.com/v1/games?universeIds="..string.format("%.0f",universeId))
end)
if not ok2 or type(body2)~="string"then
return nil,nil
end
local decoded=decodeJson(body2)
local entry=decoded and decoded.data and decoded.data[1]
if not entry then
return nil,nil
end
local name=tostring(entry.name or"")
local creator=entry.creator and tostring(entry.creator.name or"")or""
if name==""then
return nil,nil
end
return name,creator
end

local function resolveThumb(record)
if not record then
return""
end
if record.ImageFile~=""and type(getcustomasset)=="function"then
if type(isfile)~="function"or isfile(record.ImageFile)then
local ok,asset=pcall(getcustomasset,record.ImageFile)
if ok and type(asset)=="string"and asset~=""then
return asset
end
end
end
local id=tonumber(record.PlaceId)
if id and id>0 then
return"rbxthumb://type=GameIcon&id="..string.format("%.0f",id).."&w=420&h=420"
end
return record.Thumbnail
end

local function manualLastServer()
local env=getgenv and getgenv()
local v=env and env.EICKP_LastServer
if type(v)=="table"and tonumber(v.PlaceId)then
return{
PlaceId=math.floor(tonumber(v.PlaceId)),
Title=tostring(v.Title or v.Name or""),
Author=tostring(v.Author or""),
Thumbnail=tostring(v.Thumbnail or""),
ImageFile=tostring(v.ImageFile or""),
}
end
return nil
end

local okStored,stored=pcall(readStored)
if not okStored then
warn("[GameCard] read store failed: "..tostring(stored))
stored=nil
end

local accountId=currentUserId()

if stored and accountId>0 and stored.UserId>0 and stored.UserId~=accountId then
stored=nil
end

local okManual,lastServer=pcall(manualLastServer)
if not okManual then
warn("[GameCard] read manual store failed: "..tostring(lastServer))
lastServer=nil
end

if not lastServer and stored then
if stored.PlaceId==game.PlaceId then
lastServer=stored.Prev
else
lastServer=stored
if lastServer.ImageFile~=""and hasFileApi()then
local ok,data=pcall(readfile,lastServer.ImageFile)
if ok and type(data)=="string"and#data>0 and pcall(writefile,"EICKP_SCRIPT_PREV.png",data)then
lastServer.ImageFile="EICKP_SCRIPT_PREV.png"
end
end
end
end

if lastServer then
task.spawn(function()
local name,creator=fetchPlaceInfo(lastServer.PlaceId)
if name then
lastServer.Title=name
if creator~=""then
lastServer.Author=creator
end
end
end)
end


task.spawn(function()
local author="Unknown"
local ok,res=pcall(getCreator)
if ok and type(res)=="string"and res~=""then
author=res
end
task.wait(0.2)
local file,url=downloadIcon(game.PlaceId)
local prevRecord=nil
if lastServer and lastServer.PlaceId~=game.PlaceId then
prevRecord={
UserId=currentUserId(),
PlaceId=lastServer.PlaceId,
Title=lastServer.Title,
Author=lastServer.Author,
Thumbnail=lastServer.Thumbnail,
ImageFile=lastServer.ImageFile,
}
end
writeStored({
UserId=currentUserId(),
PlaceId=game.PlaceId,
Title=game.Name,
Author=author,
Thumbnail=url or("rbxthumb://type=GameIcon&id="..tostring(game.PlaceId).."&w=420&h=420"),
ImageFile=file or"",
SavedAt=os.date("%Y-%m-%d %H:%M:%S"),
Prev=prevRecord,
})
end)

local function build(ag,ah)
ah=ah or{}
if not ah.Parent then
warn("[WindUI GameCard] no parent: card will not be visible")
end
local window=ah.Window
local useNewElements=window and window.NewElements
local config=window and window.ElementConfig
local radius=ah.Radius or(config and config.UICorner)or 14
local height=ah.Height or 86

local element={
__type="GameCard",
Title=ah.Title or game.Name,
Author=ah.Author,
Thumbnail=ah.Thumbnail or("rbxthumb://type=GameIcon&id="..tostring(game.PlaceId).."&w=300&h=300"),
Icon=ah.Icon,
Info=ah.Info,
UIElements={},
Destroyed=false,
}
element.Icon=element.Icon or element.Thumbnail

local holder=ab("Frame",{
Name="GameCardHolder",
Size=UDim2.new(1,0,0,height),
BackgroundTransparency=1,
Parent=ah.Parent,
})

local shadow=ab("Frame",{
Name="Shadow",
Size=UDim2.new(1,-16,0,16),
Position=UDim2.new(0,8,1,-6),
BackgroundColor3=Color3.new(0,0,0),
BackgroundTransparency=0.8,
BorderSizePixel=0,
ZIndex=0,
Visible=false,
Parent=holder,
},{
ab("UICorner",{CornerRadius=UDim.new(0,radius+2)}),
})

local cardFrame=ac(radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
AutomaticSize=Enum.AutomaticSize.None,
ClipsDescendants=true,
ZIndex=1,
Parent=holder,
ThemeTag={
ImageColor3=useNewElements and"ElementBackground"or"Text",
ImageTransparency=useNewElements and"ElementBackgroundTransparency"or nil,
},
ImageTransparency=(not useNewElements)and 0.93 or nil,
})

task.defer(function()
if holder and holder.Parent and cardFrame then
holder.Size=UDim2.new(1,0,0,height)
cardFrame.AutomaticSize=Enum.AutomaticSize.None
cardFrame.Size=UDim2.new(1,0,1,0)
end
end)

local mapImage=ab("ImageLabel",{
Name="MapImage",
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=element.Thumbnail,
ScaleType=Enum.ScaleType.Crop,
ZIndex=1,
Parent=cardFrame,
},{
ab("UICorner",{CornerRadius=UDim.new(0,radius)}),
ab("UIGradient",{
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,0.92),
NumberSequenceKeypoint.new(0.42,0.18),
NumberSequenceKeypoint.new(1,0),
}),
Rotation=0,
}),
})

mapImage.ImageTransparency=1

task.spawn(function()
pcall(function()
ContentProvider:PreloadAsync({mapImage})
end)
end)

local mapShown=false
local function showMapOnce()
if mapShown then
return
end
mapShown=true
task.spawn(function()
if mapImage and mapImage.Parent then
ad(mapImage,0.35,{
ImageTransparency=0,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
end
end)
end
local cardPage=ah.Parent
if cardPage and cardPage:IsA("GuiObject")then
if cardPage.Visible then
showMapOnce()
else
cardPage:GetPropertyChangedSignal("Visible"):Connect(function()
if cardPage.Visible then
showMapOnce()
end
end)
end
else
showMapOnce()
end

local shade=ab("Frame",{
Name="Shade",
Size=UDim2.new(0.68,0,1,0),
Position=UDim2.new(0,0,0,0),
BackgroundColor3=Color3.fromHex"#0B0B10",
BackgroundTransparency=0,
BorderSizePixel=0,
ZIndex=2,
Parent=cardFrame,
},{
ab("UICorner",{CornerRadius=UDim.new(0,radius)}),
ab("UIGradient",{
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,0.02),
NumberSequenceKeypoint.new(0.5,0.35),
NumberSequenceKeypoint.new(0.8,0.8),
NumberSequenceKeypoint.new(1,1),
}),
Rotation=0,
}),
})

local iconImage=ab("ImageLabel",{
Name="IconImage",
Size=UDim2.new(0,56,0,56),
Position=UDim2.new(0,14,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,
Image=element.Icon,
ScaleType=Enum.ScaleType.Crop,
ZIndex=3,
Parent=cardFrame,
},{
ab("UICorner",{CornerRadius=UDim.new(0,10)}),
})

task.spawn(function()
pcall(function()
ContentProvider:PreloadAsync({iconImage})
end)
end)

local content=ab("Frame",{
Name="Content",
Size=UDim2.new(1,-94,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
Position=UDim2.new(0,80,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,
ZIndex=3,
Parent=cardFrame,
},{
ab("UIListLayout",{
FillDirection="Vertical",
VerticalAlignment="Top",
Padding=UDim.new(0,3),
SortOrder="LayoutOrder",
}),
})

local titleLbl=ab("TextLabel",{
Name="Title",
Text=element.Title or"",
TextSize=15,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,
TextWrapped=false,
Size=UDim2.new(1,0,0,18),
BackgroundTransparency=1,
ThemeTag={TextColor3="ElementTitle"},
LayoutOrder=1,
Parent=content,
})

local authorLbl=ab("TextLabel",{
Name="Author",
Text=authorText(element.Author),
TextSize=11,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
TextColor3=Color3.fromHex"#8E8E93",
TextTransparency=0.15,
TextXAlignment=Enum.TextXAlignment.Left,
Size=UDim2.new(1,0,0,14),
BackgroundTransparency=1,
LayoutOrder=2,
Parent=content,
})

local displayAuthor=authorText(element.Author)

local metaWrap=ab("Frame",{
Name="MetaWrap",
Size=UDim2.new(1,0,0,18),
BackgroundTransparency=1,
LayoutOrder=3,
Parent=content,
})

local metaScroll=ab("ScrollingFrame",{
Name="MetaScroll",
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
BorderSizePixel=0,
ScrollBarThickness=0,
ScrollingDirection=Enum.ScrollingDirection.X,
CanvasSize=UDim2.new(0,0,0,0),
AutomaticCanvasSize=Enum.AutomaticSize.X,
ClipsDescendants=true,
ScrollingEnabled=true,
Parent=metaWrap,
})

local leftFade=ab("Frame",{
Name="FadeLeft",
Size=UDim2.new(0,14,1,0),
Position=UDim2.new(0,0,0,0),
BackgroundColor3=Color3.fromHex"#0B0B10",
BackgroundTransparency=0,
BorderSizePixel=0,
ZIndex=4,
Active=false,
Parent=metaWrap,
},{
ab("UIGradient",{
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,0.05),
NumberSequenceKeypoint.new(1,1),
}),
Rotation=0,
}),
})

if leftFade and cardFrame then
local function syncFadeColor()
local c=cardFrame.ImageColor3
leftFade.BackgroundColor3=c
end
cardFrame:GetPropertyChangedSignal("ImageColor3"):Connect(syncFadeColor)
task.defer(syncFadeColor)
end

local function updateEdgeFades()
if not(metaScroll and leftFade)then
return
end
local maxX=metaScroll.AbsoluteCanvasSize.X-metaScroll.AbsoluteWindowSize.X
local x=metaScroll.CanvasPosition.X
local showLeft=maxX>0.5 and x>0.5
ad(leftFade,0.18,{
Size=UDim2.new(0,showLeft and 14 or 0,1,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
if metaScroll then
metaScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(updateEdgeFades)
metaScroll:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateEdgeFades)
metaScroll:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateEdgeFades)
task.defer(updateEdgeFades)
end
local metaRow=ab("Frame",{
Name="Meta",
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
BackgroundTransparency=1,
Parent=metaScroll,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,6),
SortOrder="LayoutOrder",
}),
})

local outline=ac(radius,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.9,
ThemeTag={ImageColor3="Outline"},
ZIndex=4,
Active=false,
Parent=cardFrame,
})

local uis=game:GetService("UserInputService")
local metaDrag=nil
local function metaDragBegin(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 then
metaDrag={x=input.Position.X,canvas=metaScroll.CanvasPosition.X}
end
end
local function metaDragMove(input)
if not metaDrag then
return
end
if input.UserInputType==Enum.UserInputType.MouseMovement then
local delta=input.Position.X-metaDrag.x
local max=math.max(metaScroll.AbsoluteCanvasSize.X-metaScroll.AbsoluteWindowSize.X,0)
metaScroll.CanvasPosition=Vector2.new(math.clamp(metaDrag.canvas-delta,0,max),0)
end
end
local function metaDragEnd(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 then
metaDrag=nil
end
end
metaScroll.InputBegan:Connect(metaDragBegin)
metaRow.InputBegan:Connect(metaDragBegin)
uis.InputChanged:Connect(metaDragMove)
uis.InputEnded:Connect(metaDragEnd)

local function makePill(text,color,order)
local pill=ac(999,"Squircle",{
Size=UDim2.new(0,0,0,16),
AutomaticSize="X",
ImageColor3=Color3.fromHex"#FFFFFF",
ImageTransparency=0.92,
ClipsDescendants=true,
LayoutOrder=order,
Parent=metaRow,
},{
ab("UIPadding",{
PaddingLeft=UDim.new(0,6),
PaddingRight=UDim.new(0,6),
}),
ab("UIScale",{Scale=1}),
ab("TextLabel",{
Text=text,
TextSize=10,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
TextColor3=color or Color3.fromHex"#8E8E93",
TextTransparency=0.1,
TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Center,
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
BackgroundTransparency=1,
}),
})
pill.InputBegan:Connect(metaDragBegin)
return pill
end

local pillCache={}
local TextService=game:GetService("TextService")

local function measurePillText(text)
local ok,w=pcall(function()
return TextService:GetTextSize(text,10,Font.new(aa.Font,Enum.FontWeight.Medium),Vector2.new(2000,100)).X
end)
if not ok or type(w)~="number"then
local ok2,w2=pcall(function()
return TextService:GetTextSize(text,10,Enum.Font.GothamMedium,Vector2.new(2000,100)).X
end)
if ok2 and type(w2)=="number"then
return w2
end
return#tostring(text)*8
end
return w
end

local function setPillWidth(pill,lbl,text,animate)
if not pill or not lbl then
return
end
pill.AutomaticSize=Enum.AutomaticSize.X
pill.Size=UDim2.new(0,0,0,16)
lbl.AutomaticSize=Enum.AutomaticSize.X
lbl.Size=UDim2.new(0,0,1,0)
if lbl.Text==text then
return
end
if animate then
lbl.TextTransparency=1
lbl.Text=text
ad(lbl,0.18,{
TextTransparency=0.1,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
local scale=pill:FindFirstChildOfClass("UIScale")
if scale then
scale.Scale=0.94
ad(scale,0.22,{
Scale=1,
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end
else
lbl.Text=text
end
end

local function buildInfo(info)
local list=info or{}
local rebuilt=false
if #pillCache~=#list then
for _,p in ipairs(pillCache)do
if p and p.Parent then
p:Destroy()
end
end
pillCache={}
for i=1,#list do
pillCache[i]=makePill("",Color3.fromHex"#8E8E93",i)
end
rebuilt=true
end
for i,item in ipairs(list)do
local pill=pillCache[i]
local txt=pill and pill:FindFirstChildOfClass("TextLabel")
if txt then
setPillWidth(pill,txt,tostring(item[1]or"")..": "..tostring(item[2]or""),not rebuilt)
txt.TextColor3=parseColorInput(item[3])or Color3.fromHex"#8E8E93"
end
end
end

local defaultInfo=element.Info or{
{"ID",string.format("%.0f",game.PlaceId)},
{"MS",formatDate(game.Created)},
{"Ping",getPing(),"#5CE07A"},
}
local infoList=defaultInfo
buildInfo(infoList)

local SERVER_PILL_KEYS={MS=true,Ping=true,FPS=true}
local showingPrev=false
local switching=false
local lastToggle=0

local function pillLabelAt(index)
local pill=pillCache[index]
return pill and pill:FindFirstChildOfClass("TextLabel")
end

local function fadePill(index,visible)
local pill=pillCache[index]
if not pill then
return
end
local lbl=pillLabelAt(index)
if visible then
pill.Visible=true
end
ad(pill,0.18,{
ImageTransparency=visible and 0.92 or 1,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
if lbl then
ad(lbl,0.18,{
TextTransparency=visible and 0.1 or 1,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
end
if not visible then
task.delay(0.2,function()
if pill and pill.Parent then
pill.Visible=false
end
end)
end
end

local function setServerPills(visible)
for i,item in ipairs(infoList)do
if SERVER_PILL_KEYS[tostring(item[1])]then
fadePill(i,visible)
end
end
end

local function setIdPill(value)
local text="ID: "..string.format("%.0f",tonumber(value)or 0)
for i,item in ipairs(infoList)do
if tostring(item[1])=="ID"then
setPillWidth(pillCache[i],pillLabelAt(i),text,true)
end
end
end

local toggleBtn=ac(999,"Squircle",{
Name="ServerToggle",
Size=UDim2.new(0,48,0,22),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,-14,0,10),
ImageColor3=Color3.fromHex"#FFFFFF",
ImageTransparency=0.9,
ZIndex=5,
Active=false,
Parent=cardFrame,
},{
ab("TextLabel",{
Name="Label",
Text="PREV",
TextSize=10,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextColor3=Color3.fromHex"#EDEDF2",
TextTransparency=0.1,
TextXAlignment=Enum.TextXAlignment.Center,
TextYAlignment=Enum.TextYAlignment.Center,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
}),
})

local toggleHit=ab("TextButton",{
Name="ServerToggleHit",
Size=UDim2.new(0,48,0,22),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,-14,0,10),
BackgroundTransparency=1,
Text="",
AutoButtonColor=false,
ZIndex=6,
Parent=cardFrame,
})

local function flashToggle(text)
local lbl=toggleBtn:FindFirstChildOfClass("TextLabel")
if not lbl then
return
end
lbl.Text=text
task.delay(1.2,function()
if lbl and lbl.Parent then
lbl.Text=showingPrev and"NOW"or"PREV"
end
end)
end

local function applyServerView(showPrev)
switching=true
showingPrev=showPrev
local btnLabel=toggleBtn:FindFirstChildOfClass("TextLabel")
if showPrev then
setServerPills(false)
end
ad(mapImage,0.22,{
ImageTransparency=1,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
ad(titleLbl,0.18,{
TextTransparency=1,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
ad(authorLbl,0.18,{
TextTransparency=1,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
ad(iconImage,0.2,{
ImageTransparency=1,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
task.wait(0.23)
if showPrev then
local thumb=resolveThumb(lastServer)
mapImage.Image=thumb
iconImage.Image=thumb
titleLbl.Text=(lastServer.Title~=""and lastServer.Title)or string.format("%.0f",lastServer.PlaceId)
authorLbl.Text=authorText(lastServer.Author)
setIdPill(lastServer.PlaceId)
if btnLabel then
btnLabel.Text="NOW"
end
else
mapImage.Image=element.Thumbnail
iconImage.Image=element.Icon
titleLbl.Text=element.Title or""
authorLbl.Text=displayAuthor
buildInfo(infoList)
setServerPills(true)
if btnLabel then
btnLabel.Text="PREV"
end
end
ad(mapImage,0.35,{
ImageTransparency=0,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
ad(titleLbl,0.25,{
TextTransparency=0,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
ad(authorLbl,0.25,{
TextTransparency=0.15,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
ad(iconImage,0.3,{
ImageTransparency=0,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
task.wait(0.22)
switching=false
end

local function notifyServer(title,content)
local called=false
local windui=ah and ah.WindUI
if windui and type(windui.Notify)=="function"then
local ok=pcall(function()
windui:Notify({
Title=title,
Content=content,
Duration=3,
})
end)
called=ok
end
if not called then
warn("[GameCard] "..tostring(title)..": "..tostring(content))
end
end

local function toggleServerView()
if switching then
return
end
local now=os.clock()
if now-lastToggle<0.6 then
return
end
lastToggle=now
local manual=manualLastServer()
if manual then
lastServer=manual
end
if not lastServer or not lastServer.PlaceId then
notifyServer("Server Switch","No previous server recorded yet.")
flashToggle("NONE")
return
end
if lastServer.PlaceId==game.PlaceId then
notifyServer("Server Switch","Already on this server, nothing to update.")
flashToggle("SAME")
return
end
task.spawn(function()
local target=not showingPrev
local ok,err=pcall(applyServerView,target)
if not ok then
showingPrev=not target
switching=false
warn("[GameCard] server toggle failed: "..tostring(err))
flashToggle("ERR")
end
end)
end

toggleHit.Activated:Connect(toggleServerView)

element.ElementFrame=holder
element.UIElements.Main=cardFrame
element.UIElements.Card=cardFrame
element.UIElements.Title=titleLbl
element.UIElements.Author=authorLbl
element.UIElements.Thumbnail=mapImage
element.UIElements.Icon=iconImage
element.UIElements.Meta=metaRow

if not element.Author then
task.spawn(function()
local name=getCreator()
displayAuthor=authorText(name)
if not element.Destroyed and not showingPrev and authorLbl and authorLbl.Parent then
authorLbl.Text=displayAuthor
end
end)
end

function element:SetTitle(text)
element.Title=tostring(text or"")
if titleLbl and not showingPrev then
titleLbl.Text=element.Title
end
end

function element:SetAuthor(text)
element.Author=text and tostring(text)or nil
displayAuthor=authorText(element.Author)
if authorLbl and not showingPrev then
authorLbl.Text=displayAuthor
end
end

function element:SetThumbnail(url)
element.Thumbnail=url
if mapImage and url and not showingPrev then
mapImage.Image=url
end
end

function element:SetIcon(url)
element.Icon=url
if iconImage and url and not showingPrev then
iconImage.Image=url
end
end

function element:SetInfo(info)
element.Info=info
infoList=info or defaultInfo
if not showingPrev then
buildInfo(infoList)
end
end

function element:Destroy()
element.Destroyed=true
if holder then
holder:Destroy()
elseif cardFrame then
cardFrame:Destroy()
end
end

return element
end

function bdModule.New(ag,ah)
local ok,result=pcall(build,ag,ah)
if ok and result then
return result.__type,result
end
warn("[WindUI GameCard] "..tostring(result))
if ah and ah.Parent then
pcall(function()
local box=Instance.new("Frame")
box.Name="GameCardError"
box.Size=UDim2.new(1,0,0,86)
box.BackgroundColor3=Color3.fromRGB(60,0,0)
box.BackgroundTransparency=0.15
box.BorderSizePixel=0
box.Parent=ah.Parent
local lbl=Instance.new("TextLabel")
lbl.Size=UDim2.fromScale(1,1)
lbl.BackgroundTransparency=1
lbl.TextColor3=Color3.fromRGB(255,150,150)
lbl.TextSize=11
lbl.TextWrapped=true
lbl.Text="GameCard error: "..tostring(result)
lbl.Parent=box
end)
end
local dummy={
__type="GameCard",
UIElements={},
Elements={},
Destroyed=true,
Destroy=function()end,
}
return "GameCard",dummy
end

return bdModule
end

function a.be()
local aa={}
local ab=a.load'd'
local ac=ab.New
local ad=ab.NewRoundFrame

function aa.New(ae,af)
local ag={
__type="Note",
Text=af.Text or af.Desc or"",
Radius=af.Radius or(af.Window and af.Window.ElementConfig and af.Window.ElementConfig.UICorner)or 16,
TextSize=af.TextSize or 14,
}
-- 默认只显示文字，不画任何容器背景；需要背景时传 Box = true
ag.Box=af.Box==true
local ah=ad(ag.Radius,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Parent=af.Parent,
ThemeTag=ag.Box and{ImageColor3="Text"}or nil,
ImageTransparency=ag.Box and 0.93 or 1,
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,12),
PaddingBottom=UDim.new(0,12),
PaddingLeft=UDim.new(0,14),
PaddingRight=UDim.new(0,14),
}),
ac("TextLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
Text=ag.Text,
TextSize=ag.TextSize,
ThemeTag={TextColor3="Text"},
TextTransparency=0.35,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
}),
})
ag.ElementFrame=ah
return ag.__type,ag
end
return aa
end

function a.bf()

local aa=a.load'd'
local ab=aa.New
local ac=aa.NewRoundFrame
local ad=aa.Tween

local af={}

function af.New(ag,ah)
ah=ah or{}

local radius=ah.Radius or(ah.Window and ah.Window.ElementConfig and ah.Window.ElementConfig.UICorner)or 16
local pad=ah.Padding or 14
local gap=ah.Gap or 10
local folder=ah.Window and ah.Window.Folder or"Temp"
local newStyle=ah.Window and ah.Window.NewElements or false

local header=ah.Header or{}
local items=ah.Items or{}

local headRow
local action=header.Action
local actionPanel,actionOpen

local headerIcon=header.Icon
if (headerIcon==nil or headerIcon=="")and ah.DefaultAvatar~=false then
local players=game:GetService("Players")
local lp=players and players.LocalPlayer
if lp then
headerIcon="rbxthumb://type=AvatarHeadShot&id="..tostring(lp.UserId).."&w=150&h=150"
end
end
local columns=tonumber(ah.Columns)or 2
local columnGap=ah.ColumnGap or 16

local el={
__type="CardBoard",
Header=header,
Items=items,
Rows={},
UIElements={},
Columns=columns,
}

local root=ac(radius,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Parent=ah.Parent,
ThemeTag={
ImageColor3=newStyle and"ElementBackground"or"Text",
ImageTransparency=newStyle and"ElementBackgroundTransparency"or nil,
},
ImageTransparency=(not newStyle)and 0.93 or nil,
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,pad),
PaddingLeft=UDim.new(0,pad),
PaddingRight=UDim.new(0,pad),
PaddingBottom=UDim.new(0,pad),
}),
ab("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,gap),
SortOrder="LayoutOrder",
}),
})

if headerIcon or header.Title or action then
headRow=ab("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
LayoutOrder=1,
Parent=root,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,12),
SortOrder="LayoutOrder",
}),
})

local headSize=header.IconSize or 48

if headerIcon and headerIcon~=""then
local avatar=aa.Image(
headerIcon,
tostring(header.Title or"avatar")..":avatar",
math.max(radius-6,6),
folder,
"CardBoard",
true,
header.IconThemed,
"ElementIcon"
)
avatar.Size=UDim2.new(0,headSize,0,headSize)
avatar.LayoutOrder=1
avatar.Parent=headRow
el.HeaderIcon=avatar
end

local headText=ab("Frame",{
Size=UDim2.new(1,-((headerIcon and(headSize+12)or 0)+((action and((action.Size or 30)+12))or 0)),0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
LayoutOrder=2,
Parent=headRow,
},{
ab("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,3),
SortOrder="LayoutOrder",
}),
})

el.HeaderTitle=ab("TextLabel",{
Text=tostring(header.Title or""),
TextSize=17,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextTruncate="AtEnd",
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
LayoutOrder=1,
ThemeTag={TextColor3="ElementTitle"},
Parent=headText,
})

if header.Desc and header.Desc~=""then
el.HeaderDesc=ab("TextLabel",{
Text=tostring(header.Desc),
TextSize=13,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
TextTransparency=0.4,
TextTruncate="AtEnd",
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
LayoutOrder=2,
ThemeTag={TextColor3="ElementDesc"},
Parent=headText,
})
end
end

if headRow and action then
local btnSize=action.Size or 30

local btn=ab("Frame",{
Size=UDim2.new(0,btnSize,0,btnSize),
BackgroundTransparency=1,
LayoutOrder=3,
Parent=headRow,
})

local btnBg=ac(math.floor(btnSize/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ThemeTag={ImageColor3="Text"},
Parent=btn,
})

if action.Icon then
local iconImg=aa.Image(action.Icon,action.Icon,0,folder,"CardBoard",true,nil,"ElementIcon")
if iconImg then
iconImg.Size=UDim2.new(0,math.floor(btnSize*0.58),0,math.floor(btnSize*0.58))
iconImg.AnchorPoint=Vector2.new(0.5,0.5)
iconImg.Position=UDim2.new(0.5,0,0.5,0)
iconImg.Parent=btn
el.ActionIcon=iconImg
end
end

local hit=ab("TextButton",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Text="",
ZIndex=5,
Parent=btn,
})

hit.MouseEnter:Connect(function()
ad(btnBg,0.12,{ImageTransparency=0.88}):Play()
end)

hit.MouseLeave:Connect(function()
ad(btnBg,0.12,{ImageTransparency=1}):Play()
end)

function el.TogglePanel()
if not actionPanel then
return
end
actionOpen=not actionOpen
if actionOpen then
actionPanel.Visible=true
ad(actionPanel,0.22,{GroupTransparency=0},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
else
ad(actionPanel,0.18,{GroupTransparency=1},Enum.EasingStyle.Quad,Enum.EasingDirection.In):Play()
task.delay(0.2,function()
if not actionOpen and actionPanel then
actionPanel.Visible=false
end
end)
end
end

hit.MouseButton1Click:Connect(function()
el.TogglePanel()
end)
end

if action and action.Panel and #action.Panel>0 then
local panel=ab("CanvasGroup",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
GroupTransparency=1,
Visible=false,
LayoutOrder=1,
Parent=root.Parent,
})

ab("UIScale",{Scale=1,Parent=panel})

ac(math.max(radius-4,6),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={ImageColor3="Text"},
ImageTransparency=0.92,
Parent=panel,
})

local content=ab("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=panel,
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
PaddingLeft=UDim.new(0,14),
PaddingRight=UDim.new(0,14),
}),
ab("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,6),
SortOrder="LayoutOrder",
}),
})

local switchModule=a.load'F'

for i,item in ipairs(action.Panel)do
local row=ab("Frame",{
Size=UDim2.new(1,0,0,28),
BackgroundTransparency=1,
LayoutOrder=i,
Parent=content,
})

ab("TextLabel",{
Text=tostring(item.Text or""),
TextSize=13,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Size=UDim2.new(1,-52,1,0),
BackgroundTransparency=1,
ThemeTag={TextColor3="Text"},
Parent=row,
})

local state=item.Value and true or false

el.PanelControls=el.PanelControls or{}

local sw,swm=switchModule.New(state,nil,18,row,function(v)
state=v and true or false
if item.OnChange then
task.spawn(item.OnChange,state)
end
end,false,nil)

el.PanelControls[i]=swm

if sw then
sw.AnchorPoint=Vector2.new(1,0.5)
sw.Position=UDim2.new(1,0,0.5,0)
sw.Size=UDim2.new(0,2,0,26)

local swHit=sw.ToggleFrame and sw.ToggleFrame.Hitbox
if swHit then
swHit.MouseButton1Click:Connect(function()
swm:Set(not state,true)
end)
end
end
end

actionPanel=panel
actionOpen=false

function el.ClosePanel()
if actionPanel then
actionOpen=false
actionPanel.Visible=false
actionPanel.GroupTransparency=1
end
end
end

if header.Meta and #header.Meta>0 then
local metaBox=ab("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
LayoutOrder=2,
Parent=root,
},{
ab("UIListLayout",{
FillDirection="Vertical",
SortOrder="LayoutOrder",
}),
ab("UIPadding",{
PaddingTop=UDim.new(0,6),
}),
})

local metaRow=ab("Frame",{
Size=UDim2.new(1,0,0,18),
BackgroundTransparency=1,
LayoutOrder=1,
Parent=metaBox,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
SortOrder="LayoutOrder",
}),
})

el.MetaRows={}

for i,item in ipairs(header.Meta)do
local cell=ab("Frame",{
Size=UDim2.new(0.5,0,1,0),
BackgroundTransparency=1,
LayoutOrder=i,
Parent=metaRow,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,6),
SortOrder="LayoutOrder",
}),
})

if item.Icon then
local metaIcon=aa.Image(item.Icon,item.Icon,0,folder,"CardBoard",true,nil,"ElementIcon")
if metaIcon then
metaIcon.Size=UDim2.new(0,14,0,14)
metaIcon.LayoutOrder=1
metaIcon.Parent=cell
end
end

local metaLabel=ab("TextLabel",{
Text=tostring(item.Text or""),
TextSize=12,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
TextTruncate="AtEnd",
Size=UDim2.new(1,-20,1,0),
BackgroundTransparency=1,
TextTransparency=0.45,
LayoutOrder=2,
ThemeTag={TextColor3="ElementDesc"},
Parent=cell,
})

el.MetaRows[i]=metaLabel
end
end

ab("Frame",{
Size=UDim2.new(1,0,0,(header.Meta and #header.Meta>0)and 0 or(ah.Spacer or 6)),
BackgroundTransparency=1,
LayoutOrder=3,
Parent=root,
})

local rowHeight=tonumber(ah.RowHeight)or(columns>1 and 44 or 0)
local rowIcon=columns>1 and 22 or 26
local titleSize=columns>1 and 14 or 15
local descSize=columns>1 and 11 or 12

local function buildRow(parent,order,index,data)
local size=data.IconSize or rowIcon

local row=ab("Frame",{
Size=rowHeight>0 and UDim2.new(1,0,0,rowHeight)or UDim2.new(1,0,0,0),
AutomaticSize=rowHeight>0 and"None"or"Y",
BackgroundTransparency=1,
LayoutOrder=order,
Parent=parent,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,8),
SortOrder="LayoutOrder",
}),
})

local icon
if data.Icon and data.Icon~=""then
icon=aa.Image(
data.Icon,
tostring(index)..":"..tostring(data.Icon),
math.max(radius-9,4),
folder,
"CardBoard",
true,
data.IconThemed,
"ElementIcon"
)
icon.Size=UDim2.new(0,size,0,size)
icon.LayoutOrder=1
icon.Parent=row
end

local col=ab("Frame",{
Size=UDim2.new(1,icon and(-size-8)or 0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
LayoutOrder=2,
Parent=row,
},{
ab("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,1),
SortOrder="LayoutOrder",
}),
})

local title=ab("TextLabel",{
Text=tostring(data.Title or""),
TextSize=titleSize,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextTruncate="AtEnd",
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
LayoutOrder=1,
ThemeTag={TextColor3="ElementTitle"},
Parent=col,
})

local desc
if data.Desc and data.Desc~=""then
desc=ab("TextLabel",{
Text=tostring(data.Desc),
TextSize=descSize,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
TextTruncate="AtEnd",
TextTransparency=0.45,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
LayoutOrder=2,
ThemeTag={TextColor3="ElementDesc"},
Parent=col,
})
end

local record={Row=row,Icon=icon,Title=title,Desc=desc,Data=data,Column=parent}
el.Rows[index]=record

if data.Key~=nil then
el.Rows[data.Key]=record
end

return record
end

if columns>1 then
local grid=ab("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
LayoutOrder=4,
Parent=root,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Top",
Padding=UDim.new(0,columnGap),
SortOrder="LayoutOrder",
}),
})

local half=-(columnGap/2)

local left=ab("Frame",{
Size=UDim2.new(0.5,half,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
LayoutOrder=1,
Parent=grid,
},{
ab("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,gap),
SortOrder="LayoutOrder",
}),
})

local right=ab("Frame",{
Size=UDim2.new(0.5,half,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
LayoutOrder=2,
Parent=grid,
},{
ab("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,gap),
SortOrder="LayoutOrder",
}),
})

el.ColumnsFrames={Left=left,Right=right}

local mid=math.ceil(#items/2)

for i,item in ipairs(items)do
if i<=mid then
buildRow(left,i,i,item)
else
buildRow(right,i-mid,i,item)
end
end
else
for i,item in ipairs(items)do
buildRow(root,2+i,i,item)
end
end

local buttons=ah.Buttons
if buttons and #buttons>0 then
local btnGap=8

local btnSpacer=tonumber(ah.ButtonSpacer)or 0
if btnSpacer>0 then
ab("Frame",{
Size=UDim2.new(1,0,0,btnSpacer),
BackgroundTransparency=1,
LayoutOrder=(columns>1)and 5 or(3+#items+1),
Parent=root,
})
end

local btnRow=ab("Frame",{
Size=UDim2.new(1,0,0,36),
BackgroundTransparency=1,
LayoutOrder=(columns>1)and 6 or(3+#items+2),
Parent=root,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,btnGap),
SortOrder="LayoutOrder",
}),
})

local buttonModule=a.load'm'

for i,b in ipairs(buttons)do
local btn=buttonModule.New(
b.Title or"",
b.Icon,
b.Callback,
b.Variant or"Secondary",
btnRow,
nil,
nil,
math.max(radius-6,8)
)
btn.AutomaticSize=Enum.AutomaticSize.None
btn.Size=UDim2.new(0.5,-(btnGap/2),0,36)
btn.LayoutOrder=i
end
end

function el.SetMeta(index,text)
local label=el.MetaRows and el.MetaRows[index]
if label then
label.Text=tostring(text)
end
end

function el.SetValue(self,key,value)
local r=el.Rows[key]
if not r then
return false
end

local text=tostring(value)
if r.Title then
r.Title.Text=text
end
r.Data.Title=text

return true
end

function el.SetValueDesc(self,key,value)
local r=el.Rows[key]
if not r then
return false
end

local text=tostring(value)
r.Data.Desc=text

if r.Desc then
r.Desc.Text=text
elseif r.Title and r.Title.Parent then
r.Desc=ab("TextLabel",{
Text=text,
TextSize=descSize,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
TextTruncate="AtEnd",
TextTransparency=0.45,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
LayoutOrder=2,
ThemeTag={TextColor3="ElementDesc"},
Parent=r.Title.Parent,
})
end

return true
end

function el.GetValue(self,key)
local r=el.Rows[key]
return r and r.Title and r.Title.Text or nil
end

function el.SetIcon(self,key,url)
local r=el.Rows[key]
if not r or not r.Icon then
return false
end

local img=r.Icon:FindFirstChildOfClass("ImageLabel")
if img then
img.Image=url
end

return true
end

function el.SetHeader(self,title,desc)
if el.HeaderTitle then
el.HeaderTitle.Text=tostring(title or"")
end
if desc~=nil and el.HeaderDesc then
el.HeaderDesc.Text=tostring(desc)
end
return el
end

function el.AddRow(self,data)
local index=#el.Items+1
el.Items[index]=data

if el.ColumnsFrames then
local left=el.ColumnsFrames.Left
local right=el.ColumnsFrames.Right
local leftCount=0
local rightCount=0

for i in ipairs(el.Items)do
local r=el.Rows[i]
if r then
if r.Column==left then
leftCount=leftCount+1
elseif r.Column==right then
rightCount=rightCount+1
end
end
end

if leftCount<=rightCount then
return buildRow(left,leftCount+1,index,data)
end
return buildRow(right,rightCount+1,index,data)
end

return buildRow(root,2+index,index,data)
end

el.BoardFrame={
UIElements={Main=root},

SetTitle=function(a1,a2)
local text=type(a1)=="string"and a1 or a2
if text and el.HeaderTitle then
el.HeaderTitle.Text=tostring(text)
end
end,

SetDesc=function(a1,a2)
local text=type(a1)=="string"and a1 or a2
if text and el.HeaderDesc then
el.HeaderDesc.Text=tostring(text)
end
end,

Destroy=function()
root:Destroy()
end,

Highlight=function() end,
SetImage=function() end,
SetThumbnail=function() end,
}

el.ElementFrame=root

return el.__type,el
end

return af
end

-- ===== Text：把 Desc 直接当标题显示的灰字块（默认无背景）=====
-- 用法：Tab:Text{ Desc = "..." }，也支持 Text = / Title = 传入同一段文字；Box=true 才会带底色
function a.bg()

local aa=a.load'd'
local ac=a.load'C'

local ad={}

function ad.New(ae,af)
local ag=af.Desc or af.Text or af.Title or""

local ah={
__type="Text",
Title=ag,
Desc=nil,
Locked=af.Locked or false,
TextSize=af.TextSize or 15,
TextColor=af.Color or"ElementDesc",
TextTransparency=af.TextTransparency or 0.3,
UIElements={},
}

ah.TextFrame=ac{
Title=ag,
Window=af.Window,
Parent=af.Parent,
TextOffset=0,
Hover=false,
Tab=af.Tab,
Index=af.Index,
ElementTable=ah,
ParentConfig=af,
Tags=af.Tags,
}

local ai=ah.TextFrame.UIElements.Title
if ai then
ai.TextSize=ah.TextSize
ai.FontFace=Font.new(aa.Font,Enum.FontWeight.Medium)
ai.TextTransparency=ah.TextTransparency
aa.SetThemeTag(ai,{TextColor3=ah.TextColor},0)
end

-- 背景留空：元素自带的圆角底色直接做成全透明，只留文字
local am=ah.TextFrame.UIElements.Main
if am and af.Box~=true then
aa.SetThemeTag(am,{ImageTransparency=1},0)
end

if ah.Locked then
ah.TextFrame:Lock(af.LockedTitle)
end

function ah.SetText(ax,ay)
ah.Title=tostring(ay or"")
if ai then
ai.Text=ah.Title
end
return ah
end

function ah.GetText(ax)
return ah.Title
end

return ah.__type,ah
end

return ad
end

function a._()

return{
Elements={
Paragraph=a.load'D',
Button=a.load'E',
Toggle=a.load'H',
Slider=a.load'I',
ProgressBar=a.load'J',
Keybind=a.load'K',
Input=a.load'L',
Dropdown=a.load'O',
Code=a.load'R',
Colorpicker=a.load'S',
Section=a.load'T',
Divider=a.load'M',
Space=a.load'U',
Image=a.load'V',
Group=a.load'W',
HStack=a.load'X',
VStack=a.load'Y',
Viewport=a.load'Z',
Card=a.load'ba',
Tabbox=a.load'bb',
FAQ=a.load'bc',
GameCard=a.load'bd',
Note=a.load'be',
CardBoard=a.load'bf',
Text=a.load'bg',
},
Load=function(aa,af,ai,ak,al,am,an,ao,ap)
for aq,ar in next,ai do
aa[aq]=function(as,at)
at=at or{}
at.Tab=ap or aa
at.ParentType=aa.__type
at.ParentTable=aa
at.Index=#aa.Elements+1
at.GlobalIndex=#ak.AllElements+1
at.Parent=af
at.Window=ak
at.WindUI=al
at.UIScale=ao
at.ElementsModule=an local

au, av=ar:New(at)

if at.Flag and typeof(at.Flag)=="string"then
if ak.CurrentConfig then
ak.CurrentConfig:Register(at.Flag,av)

if ak.PendingConfigData and ak.PendingConfigData[at.Flag]then
local aw=ak.PendingConfigData[at.Flag]

local ax=ak.ConfigManager
if ax.Parser[aw.__type]then
task.defer(function()
local ay,az=pcall(function()
ax.Parser[aw.__type].Load(av,aw)
end)

if ay then
ak.PendingConfigData[at.Flag]=nil
else
warn(
"[ WindUI ] Failed to apply pending config for '"
..at.Flag
.."': "
..tostring(az)
)
end
end)
end
end
else
ak.PendingFlags=ak.PendingFlags or{}
ak.PendingFlags[at.Flag]=av
end
end

local aw
for ax,ay in next,av do
if typeof(ay)=="table"and ax~="ElementFrame"and ax:match"Frame$"then
aw=ay
break
end
end

if aw then
av.ElementFrame=aw.UIElements.Main
function av.SetTitle(ax,ay)
return aw.SetTitle and aw:SetTitle(ay)
end
function av.SetDesc(ax,ay)
return aw.SetDesc and aw:SetDesc(ay)
end
function av.SetImage(ax,ay,az)
return aw.SetImage and aw:SetImage(ay,az)
end
function av.SetThumbnail(ax,ay,az)
return aw.SetThumbnail and aw:SetThumbnail(ay,az)
end
function av.Highlight(ax)
aw:Highlight()
end
function av.Destroy(ax)
aw:Destroy()

table.remove(ak.AllElements,at.GlobalIndex)
table.remove(aa.Elements,at.Index)
table.remove(ap.Elements,at.Index)
aa:UpdateAllElementShapes(aa)
end
end

ak.AllElements[at.Index]=av
aa.Elements[at.Index]=av
if ap then
ap.Elements[at.Index]=av
end

if ak.NewElements then
aa:UpdateAllElementShapes(aa)
end

if am then
am(av,aa.Elements)
end
return av
end
end
function aa.UpdateAllElementShapes(aq,ar)
for as,at in next,ar.Elements do
local au
for av,aw in pairs(at)do
if typeof(aw)=="table"and av:match"Frame$"then
au=aw
break
end
end

if not au and at.UpdateShape then
au=at
end

if au then

au.Index=as
if au.UpdateShape then

au.UpdateShape(ar)
end
end
end
end
end,
}end function a.aa()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=game:GetService"Players"

aa(game:GetService"UserInputService")
local ai=af.LocalPlayer:GetMouse()

local ak=a.load'd'
local al=ak.New

local am=a.load'B'.New
local an=a.load'x'.New

local ao={
Tabs={},
Containers={},
SelectedTab=nil,
TabCount=0,
ToolTipParent=nil,
TabHighlight=nil,

OnChangeFunc=function(ao)end,
}

function ao.Init(ap,aq,ar,as)
Window=ap
WindUI=aq
ao.ToolTipParent=ar
ao.TabHighlight=as
return ao
end

function ao.New(ap,aq)
local isHidden=ap.Hidden or false

local ar={
__type="Tab",
Title=ap.Title or"Tab",
Desc=ap.Desc,
Icon=ap.Icon,
IconColor=ap.IconColor,
IconShape=ap.IconShape,
IconThemed=ap.IconThemed,
Locked=ap.Locked,
ShowTabTitle=ap.ShowTabTitle,
TabTitleAlign=ap.TabTitleAlign or"Left",
CustomEmptyPage=(ap.CustomEmptyPage and next(ap.CustomEmptyPage)~=nil)and ap.CustomEmptyPage
or{Icon="lucide:frown",IconSize=48,Title="This tab is Empty",Desc=nil},
Border=ap.Border,
Selected=false,
Index=nil,
Parent=ap.Parent,
UIElements={},
Elements={},
ContainerFrame=nil,
UICorner=Window.UICorner-(Window.UIPadding/2),

Gap=Window.NewElements and 1 or 6,

TabPaddingX=4+(Window.UIPadding/2),
TabPaddingY=3+(Window.UIPadding/2),
TitlePaddingY=0,
}

if ar.IconShape then
ar.TabPaddingX=2+(Window.UIPadding/4)
ar.TabPaddingY=2+(Window.UIPadding/4)
ar.TitlePaddingY=2+(Window.UIPadding/4)
end

ao.TabCount=ao.TabCount+1

local as=ao.TabCount
ar.Index=as

ar.UIElements.Main=ak.NewRoundFrame(ar.UICorner,"Squircle",{
BackgroundTransparency=1,
Size=UDim2.new(1,-7,0,0),
AutomaticSize="Y",
Parent=isHidden and nil or ap.Parent,
Visible=not isHidden,
ThemeTag={
ImageColor3="TabBackground",
},
ImageTransparency=1,
},{
ak.NewRoundFrame(ar.UICorner-1,"Glass-1.4",{
Size=UDim2.new(1,1,1,1),
ThemeTag={
ImageColor3="TabBorder",
},
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=1,
Name="Outline",
}),
ak.NewRoundFrame(ar.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Frame",
},{
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,2+(Window.UIPadding/2)),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
al("TextLabel",{
Text=ar.Title,
ThemeTag={
TextColor3="TabTitle",
},
TextTransparency=not ar.Locked and 0.4 or 0.7,
TextSize=15,
Size=UDim2.new(1,0,0,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
TextWrapped=true,
RichText=true,
AutomaticSize="Y",
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
},{
al("UIPadding",{
PaddingTop=UDim.new(0,ar.TitlePaddingY),
PaddingBottom=UDim.new(0,ar.TitlePaddingY),
}),
}),
al("UIPadding",{
PaddingTop=UDim.new(0,ar.TabPaddingY),
PaddingLeft=UDim.new(0,ar.TabPaddingX),
PaddingRight=UDim.new(0,ar.TabPaddingX),
PaddingBottom=UDim.new(0,ar.TabPaddingY),
}),
}),
},true)

local at=0
local au
local av

if ar.Icon then
au=ak.Image(
ar.Icon,
ar.Icon..":"..ar.Title,
0,
Window.Folder,
ar.__type,
ar.IconColor and false or true,
ar.IconThemed,
"TabIcon"
)
au.Size=UDim2.new(0,16,0,16)
if ar.IconColor then
au.ImageLabel.ImageColor3=ar.IconColor
end
if not ar.IconShape then
au.Parent=ar.UIElements.Main.Frame
ar.UIElements.Icon=au
au.ImageLabel.ImageTransparency=not ar.Locked and 0 or 0.7
at=-18-(Window.UIPadding/2)
ar.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,at,0,0)
elseif ar.IconColor then
ak.NewRoundFrame(
ar.IconShape~="Circle"and(ar.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Squircle",
{
Size=UDim2.new(0,26,0,26),
ImageColor3=ar.IconColor,
Parent=ar.UIElements.Main.Frame,
},
{
au,
ak.NewRoundFrame(
ar.IconShape~="Circle"and(ar.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Glass-1.4",
{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0,
Name="Outline",
}
),
}
)
au.AnchorPoint=Vector2.new(0.5,0.5)
au.Position=UDim2.new(0.5,0,0.5,0)
au.ImageLabel.ImageTransparency=0
au.ImageLabel.ImageColor3=ak.GetTextColorForHSB(ar.IconColor,0.68)
at=-28-(Window.UIPadding/2)
ar.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,at,0,0)
end

av=ak.Image(ar.Icon,ar.Icon..":"..ar.Title,0,Window.Folder,ar.__type,true,ar.IconThemed)
av.Size=UDim2.new(0,16,0,16)
av.ImageLabel.ImageTransparency=not ar.Locked and 0 or 0.7
at=-30
end

ar.UIElements.ContainerFrame=al("ScrollingFrame",{
Size=UDim2.new(1,0,1,ar.ShowTabTitle and-((Window.UIPadding*2.4)+12)or 0),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,0,1,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
},{
al("UIPadding",{
PaddingTop=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingLeft=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingRight=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingBottom=UDim.new(0,not Window.HidePanelBackground and 70 or 50),
}),
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,ar.Gap),
HorizontalAlignment="Center",
}),
})

ar.UIElements.ContainerFrameCanvas=al("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Visible=false,
Parent=Window.UIElements.MainBar,
ZIndex=5,
},{
ar.UIElements.ContainerFrame,
al("Frame",{
Size=UDim2.new(1,-14,1,-14),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Name="ScrollSliderHolder",
}),
al("Frame",{
Size=UDim2.new(1,0,0,((Window.UIPadding*2.4)+12)),
BackgroundTransparency=1,
Visible=ar.ShowTabTitle or false,
Name="TabTitle",
},{
av,
al("TextLabel",{
Text=ar.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=20,
TextTransparency=0.1,
Size=UDim2.new(0,0,1,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.SemiBold),
RichText=true,
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
AutomaticSize="X",
}),
al("UIPadding",{
PaddingTop=UDim.new(0,20),
PaddingLeft=UDim.new(0,20),
PaddingRight=UDim.new(0,20),
PaddingBottom=UDim.new(0,20),
}),
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,10),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=ar.TabTitleAlign,
}),
}),
al("Frame",{
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
Position=UDim2.new(0,0,0,((Window.UIPadding*2.4)+12)),
Visible=ar.ShowTabTitle or false,
}),
})

ao.Containers[as]=ar.UIElements.ContainerFrameCanvas
ao.Tabs[as]=ar

ar.ContainerFrame=ar.UIElements.ContainerFrameCanvas

ak.AddSignal(ar.UIElements.Main.MouseButton1Click,function()
if not ar.Locked then
ao:SelectTab(as)
end
end)

if Window.ScrollBarEnabled then
an(
ar.UIElements.ContainerFrame,
ar.UIElements.ContainerFrameCanvas.ScrollSliderHolder,
Window,
4,
WindUI
)
end

local aw
local ax
local ay
local az=false

if ar.Desc then
ak.AddSignal(ar.UIElements.Main.InputBegan,function()
az=true
ax=task.spawn(function()
task.wait(0.35)
if az and not aw then
aw=am(ar.Desc,ao.ToolTipParent,true)
aw.Container.AnchorPoint=Vector2.new(0.5,0.5)

local function updatePosition()
if aw then
aw.Container.Position=UDim2.new(0,ai.X,0,ai.Y-4)
end
end

updatePosition()
ay=ai.Move:Connect(updatePosition)
aw:Open()
end
end)
end)
end

ak.AddSignal(ar.UIElements.Main.MouseEnter,function()
if not ar.Locked then
ak.SetThemeTag(ar.UIElements.Main.Frame,{
ImageTransparency="TabBackgroundHoverTransparency",
ImageColor3="TabBackgroundHover",
},0.1)
end
end)
ak.AddSignal(ar.UIElements.Main.InputEnded,function()
if ar.Desc then
az=false
if ax then
task.cancel(ax)
ax=nil
end
if ay then
ay:Disconnect()
ay=nil
end
if aw then
aw:Close()
aw=nil
end
end

if not ar.Locked then
ak.SetThemeTag(ar.UIElements.Main.Frame,{
ImageTransparency="TabBorderTransparency",
},0.1)
end
end)

function ar.ScrollToTheElement(aA,aB)
ar.UIElements.ContainerFrame.ScrollingEnabled=false

ak.Tween(ar.UIElements.ContainerFrame,0.45,{
CanvasPosition=Vector2.new(
0,
ar.Elements[aB].ElementFrame.AbsolutePosition.Y
-ar.UIElements.ContainerFrame.AbsolutePosition.Y
-ar.UIElements.ContainerFrame.UIPadding.PaddingTop.Offset
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.48)

if ar.Elements[aB].Highlight then
ar.Elements[aB]:Highlight()
end
ar.UIElements.ContainerFrame.ScrollingEnabled=true
end)

return ar
end

local aA=a.load'_'

aA.Load(
ar,
ar.UIElements.ContainerFrame,
aA.Elements,
Window,
WindUI,
nil,
aA,
aq,
ar
)

function ar.LockAll(aB)
for b,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ar.Index and d.Lock then
d:Lock()
end
end
end
function ar.UnlockAll(aB)
for b,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ar.Index and d.Unlock then
d:Unlock()
end
end
end
function ar.GetLocked(aB)
local b={}
for d,f in next,Window.AllElements do
if f.Tab and f.Tab.Index and f.Tab.Index==ar.Index and f.Locked==true then
table.insert(b,f)
end
end
return b
end
function ar.GetUnlocked(aB)
local b={}
for d,f in next,Window.AllElements do
if f.Tab and f.Tab.Index and f.Tab.Index==ar.Index and f.Locked==false then
table.insert(b,f)
end
end
return b
end

function ar.Select(aB)
return ao:SelectTab(ar.Index)
end

task.spawn(function()
local aB
if ar.CustomEmptyPage.Icon then
aB=ak.Image(ar.CustomEmptyPage.Icon,ar.CustomEmptyPage.Icon,0,"Temp","EmptyPage",true)
aB.Size=UDim2.fromOffset(ar.CustomEmptyPage.IconSize or 48,ar.CustomEmptyPage.IconSize or 48)
end

local b=al("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,-Window.UIElements.Main.Main.Topbar.AbsoluteSize.Y),
Parent=ar.UIElements.ContainerFrame,
},{
al("UIListLayout",{
Padding=UDim.new(0,8),
SortOrder="LayoutOrder",
VerticalAlignment="Center",
HorizontalAlignment="Center",
FillDirection="Vertical",
}),
aB,
ar.CustomEmptyPage.Title and al("TextLabel",{
AutomaticSize="XY",
Text=ar.CustomEmptyPage.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
TextTransparency=0.5,
BackgroundTransparency=1,
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
})or nil,
ar.CustomEmptyPage.Desc and al("TextLabel",{
AutomaticSize="XY",
Text=ar.CustomEmptyPage.Desc,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.65,
BackgroundTransparency=1,
FontFace=Font.new(ak.Font,Enum.FontWeight.Regular),
})or nil,
})

local d
d=ak.AddSignal(ar.UIElements.ContainerFrame.ChildAdded,function()
b.Visible=false
d:Disconnect()
end)
end)

return ar
end

function ao.OnChange(ap,aq)
ao.OnChangeFunc=aq
end

function ao.SelectTab(ap,aq)
	if not ao.Tabs[aq] then
		return
	end

	if not ao.Tabs[aq].Locked then
		local previousTab = ao.SelectedTab
		ao.SelectedTab = aq

		local sideBar = Window.UIElements.SideBar
		local listFrame = sideBar and sideBar:FindFirstChild("Frame")
		local highlight = ao.TabHighlight

		if sideBar and listFrame then
			if not (highlight and highlight.Parent) then
				listFrame.ZIndex = 2

				highlight = ak.NewRoundFrame(Window.UICorner - (Window.UIPadding / 2), "Squircle", {
					Name = "WindUITabHighlight",
					Size = UDim2.new(0, 0, 0, 0),
					Position = UDim2.new(0, 0, 0, 0),
					Visible = false,
					ZIndex = 1,
					Parent = sideBar,
					ThemeTag = {
						ImageColor3 = "TabBackgroundActive",
						ImageTransparency = "TabBackgroundActiveTransparency",
					},
				})

				ao.TabHighlight = highlight

				ak.AddSignal(listFrame:GetPropertyChangedSignal("AbsoluteSize"), function()
					if ao.UpdateTabHighlight then
						ao.UpdateTabHighlight(false)
					end
				end)
			end

			local function updateHighlight(animate)
				local tab = ao.Tabs[ao.SelectedTab]
				if not tab or not tab.UIElements or not tab.UIElements.Main then
					return
				end
				if not tab.UIElements.Main.Parent then
					highlight.Visible = false
					return
				end
				if listFrame.AbsoluteSize.X <= 0 then
					return
				end

				local main = tab.UIElements.Main
				local uiScale = Window.UIElements.Main:FindFirstChildOfClass("UIScale")
				local scale = (uiScale and uiScale.Scale) or (WindUI.UIScaleObj and WindUI.UIScaleObj.Scale) or WindUI.UIScale or 1
				local base = listFrame.Position
				local x = (main.AbsolutePosition.X - listFrame.AbsolutePosition.X) / scale
				local y = (main.AbsolutePosition.Y - listFrame.AbsolutePosition.Y) / scale
				local w = main.AbsoluteSize.X / scale
				local h = main.AbsoluteSize.Y / scale

				local targetPosition = UDim2.new(base.X.Scale, base.X.Offset + x, base.Y.Scale, base.Y.Offset + y)
				local targetSize = UDim2.fromOffset(w, h)

				if ao.TabHighlightTween then
					ao.TabHighlightTween:Cancel()
					ao.TabHighlightTween = nil
				end

				if animate and highlight.Visible then
					ao.TabHighlightTween = ak.Tween(highlight, ao.TabHighlightDuration or 0.3, {
						Position = targetPosition,
						Size = targetSize,
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
					ao.TabHighlightTween:Play()
				else
					highlight.Position = targetPosition
					highlight.Size = targetSize
				end

				highlight.Visible = true
			end

			ao.UpdateTabHighlight = updateHighlight
			updateHighlight(highlight.Visible)
		end

		for ar, as in next, ao.Tabs do
			if not as.Locked and as.UIElements.Main and as.UIElements.Main.Parent then
				pcall(function()
					if as.Border then
						ak.SetThemeTag(as.UIElements.Main.Outline, {
							ImageTransparency = "TabBorderTransparency",
						}, 0.15)
					end

					ak.SetThemeTag(as.UIElements.Main.Frame.TextLabel, {
						TextTransparency = "TabTextTransparency",
					}, 0.15)

					if as.UIElements.Icon and not as.IconColor then
						ak.SetThemeTag(as.UIElements.Icon.ImageLabel, {
							ImageTransparency = "TabIconTransparency",
						}, 0.15)
					end

					local textPad = as.UIElements.Main.Frame.TextLabel:FindFirstChildOfClass("UIPadding")
					if textPad then
						ak.Tween(textPad, 0.2, {
							PaddingLeft = UDim.new(0, 0),
						}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
					end
				end)

				as.Selected = false
			end
		end

		if ao.Tabs[aq].UIElements.Main and ao.Tabs[aq].UIElements.Main.Parent then
			pcall(function()
				if ao.Tabs[aq].Border then
					ak.SetThemeTag(ao.Tabs[aq].UIElements.Main.Outline, {
						ImageTransparency = "TabBorderTransparencyActive",
					}, 0.15)
				end

				ak.SetThemeTag(ao.Tabs[aq].UIElements.Main.Frame.TextLabel, {
					TextTransparency = "TabTextTransparencyActive",
				}, 0.15)

				if ao.Tabs[aq].UIElements.Icon and not ao.Tabs[aq].IconColor then
					ak.SetThemeTag(ao.Tabs[aq].UIElements.Icon.ImageLabel, {
						ImageTransparency = "TabIconTransparencyActive",
					}, 0.15)
				end

				local activePad = ao.Tabs[aq].UIElements.Main.Frame.TextLabel:FindFirstChildOfClass("UIPadding")
				if activePad then
					ak.Tween(activePad, 0.25, {
						PaddingLeft = UDim.new(0, 6),
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
				end
			end)
		end

		ao.Tabs[aq].Selected = true

		task.spawn(function()
			local target = ao.Containers[aq]
			if not target then
				return
			end

			local old = previousTab and ao.Containers[previousTab] or nil
			if old == target then
				old = nil
			end

			ao.__slideToken = (ao.__slideToken or 0) + 1
			local slideToken = ao.__slideToken

			if ao.__slideTweens then
				for _, tw in ipairs(ao.__slideTweens) do
					pcall(function()
						tw:Cancel()
					end)
				end
			end
			ao.__slideTweens = {}
			ao.__pageBases = ao.__pageBases or {}

			local function getBases(container)
				local bases = ao.__pageBases[container]
				if not bases then
					bases = {}
					ao.__pageBases[container] = bases
				end

				for _, child in ipairs(container:GetChildren()) do
					if child:IsA("GuiObject") and bases[child] == nil then
						bases[child] = UDim2.new(
							0,
							child.Position.X.Offset,
							child.Position.Y.Scale,
							child.Position.Y.Offset
						)
					end
				end

				return bases
			end

			local function applyOffset(container, dx, duration)
				local bases = getBases(container)

				for child, base in pairs(bases) do
					if child.Parent then
						local targetPos = UDim2.new(
							base.X.Scale + dx,
							base.X.Offset,
							base.Y.Scale,
							base.Y.Offset
						)

						if duration and duration > 0 then
							local tw = game:GetService("TweenService"):Create(child, TweenInfo.new(
								duration,
								Enum.EasingStyle.Quint,
								Enum.EasingDirection.Out
							), {
								Position = targetPos,
							})
							tw:Play()
							table.insert(ao.__slideTweens, tw)
						else
							child.Position = targetPos
						end
					end
				end
			end

			for _, container in next, ao.Containers do
				container.Position = UDim2.new(0, 0, 0, 0)
				container.AnchorPoint = Vector2.new(0, 0)
				container.ClipsDescendants = true

				if container ~= target and container ~= old then
					container.Visible = false
					applyOffset(container, 0, nil)
				end
			end

			target.Visible = true
			applyOffset(target, 0, nil)

			if old then
				old.Visible = true
				applyOffset(old, 0, nil)
			end

			if not old then
				-- 第一次显示某个 tab（没有上一页）：沿用同一套左右滑动逻辑，只是没有旧页滑出。
				if previousTab ~= aq then
					local directions = ao.SlideDirections or {}
					local tabTitle = ao.Tabs[aq] and ao.Tabs[aq].Title
					local direction = directions[tabTitle]
					if direction ~= "left" and direction ~= "right" then
						direction = "left"
					end

					local movingRight = direction == "right"
					local duration = ao.SlideTime or 0.55

					applyOffset(target, movingRight and -1 or 1, nil)
					applyOffset(target, 0, duration)

					task.delay(duration + 0.02, function()
						if ao.__slideToken ~= slideToken then
							return
						end
						applyOffset(target, 0, nil)
					end)
				else
					applyOffset(target, 0, nil)
				end
			else
				local directions = ao.SlideDirections or {}
				local tabTitle = ao.Tabs[aq] and ao.Tabs[aq].Title
				local direction = directions[tabTitle]

				if direction ~= "left" and direction ~= "right" then
					local forward = previousTab ~= nil and aq > previousTab
					direction = forward and "left" or "right"
				end

				local movingRight = direction == "right"
				local duration = ao.SlideTime or 0.55

				applyOffset(target, movingRight and -1 or 1, nil)
				applyOffset(target, 0, duration)
				applyOffset(old, movingRight and 1 or -1, duration)

				task.delay(duration + 0.02, function()
					if ao.__slideToken ~= slideToken then
						return
					end

					old.Visible = false
					applyOffset(old, 0, nil)
					applyOffset(target, 0, nil)
				end)
			end
		end)

		ao.OnChangeFunc(aq)
	end
end

return ao end function a.ab()

local aa={}


local af=a.load'd'
local ai=af.New
local ak=af.Tween

local al=a.load'aa'

function aa.New(am,an,ao,ap,aq)
local ar={
Title=am.Title or"Section",
Icon=am.Icon,
IconThemed=am.IconThemed,
Opened=am.Opened or false,

HeaderSize=42,
IconSize=18,

Expandable=false,
}

local as
if ar.Icon then
as=af.Image(
ar.Icon,
ar.Icon,
0,
ao,
"Section",
true,
ar.IconThemed,
"TabSectionIcon"
)

as.Size=UDim2.new(0,ar.IconSize,0,ar.IconSize)
as.ImageLabel.ImageTransparency=.25
end

local at=ai("Frame",{
Size=UDim2.new(0,ar.IconSize,0,ar.IconSize),
BackgroundTransparency=1,
Visible=false
},{
ai("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=af.Icon"chevron-down"[1],
ImageRectSize=af.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=af.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.7,
})
})

local au=ai("Frame",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Parent=an,
ClipsDescendants=true,
},{
ai("TextButton",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Text="",
},{
as,
ai("TextLabel",{
Text=ar.Title,
TextXAlignment="Left",
Size=UDim2.new(
1,
as and(-ar.IconSize-10)*2
or(-ar.IconSize-10),

1,
0
),
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(af.Font,Enum.FontWeight.SemiBold),
TextSize=14,
BackgroundTransparency=1,
TextTransparency=.7,

TextWrapped=true
}),
ai("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,10)
}),
at,
ai("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
})
}),
ai("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=true,
Position=UDim2.new(0,0,0,ar.HeaderSize)
},{
ai("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.Gap),
VerticalAlignment="Bottom",
}),
})
})


function ar.Tab(av,aw)
if not ar.Expandable then
ar.Expandable=true
at.Visible=true
end
aw.Parent=au.Content
return al.New(aw,ap)
end

function ar.Open(av)
if ar.Expandable then
ar.Opened=true
ak(au,0.33,{
Size=UDim2.new(1,0,0,ar.HeaderSize+(au.Content.AbsoluteSize.Y/ap))
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ak(at.ImageLabel,0.1,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
function ar.Close(av)
if ar.Expandable then
ar.Opened=false
ak(au,0.26,{
Size=UDim2.new(1,0,0,ar.HeaderSize)
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ak(at.ImageLabel,0.1,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

af.AddSignal(au.TextButton.MouseButton1Click,function()
if ar.Expandable then
if ar.Opened then
ar:Close()
else
ar:Open()
end
end
end)

af.AddSignal(au.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if ar.Opened then
ar:Open()
end
end)

if ar.Opened then
task.spawn(function()
task.wait()
ar:Open()
end)
end



return ar
end


return aa end function a.ac()
return{
Tab="table-of-contents",
Paragraph="type",
Button="square-mouse-pointer",
Toggle="toggle-right",
Slider="sliders-horizontal",
Keybind="command",
Input="text-cursor-input",
Dropdown="chevrons-up-down",
Code="terminal",
Colorpicker="palette",
Text="align-left",
}end function a.ad()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")

local af={
Margin=8,
Padding=9,
}

local ai=a.load'd'
local ak=ai.New
local al=ai.Tween

function af.new(am,an,ao)
local ap={
IconSize=18,
Padding=14,
Radius=22,
Width=400,
MaxHeight=380,

Icons=a.load'ac',
}

local aq=ak("TextBox",{
Text="",
PlaceholderText="Search...",
ThemeTag={
PlaceholderColor3="Placeholder",
TextColor3="Text",
},
Size=UDim2.new(1,-((ap.IconSize*2)+(ap.Padding*2)),0,0),
AutomaticSize="Y",
ClipsDescendants=true,
ClearTextOnFocus=false,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Regular),
TextSize=18,
})

local ar=ak("ImageLabel",{
Image=ai.Icon"x"[1],
ImageRectSize=ai.Icon"x"[2].ImageRectSize,
ImageRectOffset=ai.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
},{
ak("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
Active=true,
ZIndex=999999999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})

local as=ak("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ElasticBehavior="Never",
ScrollBarThickness=0,
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
Visible=false,
},{
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
ak("UIPadding",{
PaddingTop=UDim.new(0,ap.Padding),
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
PaddingBottom=UDim.new(0,ap.Padding),
}),
})

local at=ai.NewRoundFrame(ap.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="WindowSearchBarBackground",
},
ImageTransparency=0,
},{
ai.NewRoundFrame(ap.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Visible=false,
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Frame",
},{
ak("Frame",{
Size=UDim2.new(1,0,0,46),
BackgroundTransparency=1,
},{
ak("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ak("ImageLabel",{
Image=ai.Icon"search"[1],
ImageRectSize=ai.Icon"search"[2].ImageRectSize,
ImageRectOffset=ai.Icon"search"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
aq,
ar,
ak("UIListLayout",{
Padding=UDim.new(0,ap.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ak("UIPadding",{
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
}),
}),
}),
ak("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Results",
ClipsDescendants=true,
},{
ak("Frame",{
Size=UDim2.new(1,0,0,1),
ThemeTag={
BackgroundColor3="Outline",
},
BackgroundTransparency=0.9,
Visible=false,
}),
as,
ak("UISizeConstraint",{
MaxSize=Vector2.new(ap.Width,ap.MaxHeight),
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
})

local topShadow=ak("Frame",{
Name="TopShadow",
Size=UDim2.new(1,0,0,24),
Position=UDim2.new(0,0,0,1),
BackgroundTransparency=0,
BorderSizePixel=0,
ZIndex=15,
Visible=false,
Active=false,
Parent=at.Frame.Results,
},{
ak("UIGradient",{
Rotation=90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.15),
NumberSequenceKeypoint.new(1,1),
},
}),
})

local bottomShadow=ak("Frame",{
Name="BottomShadow",
Size=UDim2.new(1,0,0,24),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=0,
BorderSizePixel=0,
ZIndex=15,
Visible=false,
Active=false,
Parent=at.Frame.Results,
},{
ak("UIGradient",{
Rotation=-90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.15),
NumberSequenceKeypoint.new(1,1),
},
}),
ak("UICorner",{
CornerRadius=UDim.new(0,ap.Radius),
}),
})

local function updateShadowColor()
local themeName=(ai.Theme and ai.Theme.Name)or""
local isLight=(themeName=="Light"or themeName=="White")
local col=isLight and Color3.new(1,1,1)or Color3.new(0,0,0)
topShadow.BackgroundColor3=col
if topShadow:FindFirstChildOfClass("UIGradient")then
topShadow:FindFirstChildOfClass("UIGradient").Color=ColorSequence.new(col,col)
end
bottomShadow.BackgroundColor3=col
if bottomShadow:FindFirstChildOfClass("UIGradient")then
bottomShadow:FindFirstChildOfClass("UIGradient").Color=ColorSequence.new(col,col)
end
end
updateShadowColor()
ai:OnThemeChange(updateShadowColor)

local au=ak("CanvasGroup",{
Size=UDim2.new(0,ap.Width,0,0),
AutomaticSize="Y",
Parent=an,
BackgroundTransparency=1,
GroupTransparency=1,
Position=UDim2.new(0.5,0,0.5,20),
AnchorPoint=Vector2.new(0.5,0.5),
Visible=false,
ZIndex=99999999,
},{
ak("UIScale",{
Scale=0.88,
}),
at,
})

local function CreateSearchTab(av,aw,ax,ay,az,aA)
local aB=ak("TextButton",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=ay or nil,
},{
ai.NewRoundFrame(ap.Radius-11,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),

ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Main",
},{
ai.NewRoundFrame(ap.Radius-11,"Glass-1",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Outline",
},{








ak("UIPadding",{
PaddingTop=UDim.new(0,ap.Padding-2),
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
PaddingBottom=UDim.new(0,ap.Padding-2),
}),
ak("ImageLabel",{
Image=ai.Icon(ax)[1],
ImageRectSize=ai.Icon(ax)[2].ImageRectSize,
ImageRectOffset=ai.Icon(ax)[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
ak("Frame",{
Size=UDim2.new(1,-ap.IconSize-ap.Padding,0,0),
BackgroundTransparency=1,
},{
ak("TextLabel",{
Text=av,
ThemeTag={
TextColor3="Text",
},
TextSize=17,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Title",
}),
ak("TextLabel",{
Text=aw or"",
Visible=aw and true or false,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.3,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Desc",
})or nil,
ak("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,ap.Padding),
FillDirection="Horizontal",
}),
}),
},true),
ak("Frame",{
Name="ParentContainer",
Size=UDim2.new(1,-ap.Padding,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=az,

},{
ai.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,2,1,0),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
}),
ak("Frame",{
Size=UDim2.new(1,-ap.Padding-2,0,0),
Position=UDim2.new(0,ap.Padding+2,0,0),
BackgroundTransparency=1,
},{
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
HorizontalAlignment="Right",
}),
})



local targetH=aB.Main.Outline.Frame.Desc.Visible
and(((ap.Padding-2)*2)+aB.Main.Outline.Frame.Title.TextBounds.Y+6+aB.Main.Outline.Frame.Desc.TextBounds.Y)
or(((ap.Padding-2)*2)+aB.Main.Outline.Frame.Title.TextBounds.Y)

aB.Main.ClipsDescendants=true
aB.Main.Size=UDim2.new(1,0,0,0)
al(aB.Main,0.3,{
Size=UDim2.new(1,0,0,targetH),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()

local itemScale=ak("UIScale",{Scale=0.9,Parent=aB})
al(itemScale,0.28,{Scale=1},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()

ai.AddSignal(aB.Main.MouseEnter,function()
al(aB.Main,0.04,{ImageTransparency=0.95}):Play()
end)
ai.AddSignal(aB.Main.InputEnded,function()
al(aB.Main,0.08,{ImageTransparency=1}):Play()
end)
ai.AddSignal(aB.Main.MouseButton1Click,function()
if aA then
aA()
end
end)

return aB
end

local function ContainsText(av,aw)
if not aw or aw==""then
return false
end

if not av or av==""then
return false
end

local ax=string.lower(av)
local ay=string.lower(aw)

return string.find(ax,ay,1,true)~=nil
end

local function Search(av)
if not av or av==""then
return{}
end

local aw={}
for ax,ay in next,am.Tabs do
local az=ContainsText(ay.Title or"",av)
local aA={}

for aB,b in next,ay.Elements do
if b.__type~="Section"then
local d=ContainsText(b.Title or"",av)
local f=ContainsText(b.Desc or"",av)

if d or f then
aA[aB]={
Title=b.Title,
Desc=b.Desc,
Original=b,
__type=b.__type,
Index=aB,
}
end
end
end

if az or next(aA)~=nil then
aw[ax]={
Tab=ay,
Title=ay.Title,
Icon=ay.Icon,
Elements=aA,
}
end
end
return aw
end

ai.AddSignal(as.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
local targetH=math.clamp(as.UIListLayout.AbsoluteContentSize.Y+(ap.Padding*2),0,ap.MaxHeight)
if as.UIListLayout.AbsoluteContentSize.Y>0 then
al(as,0.35,{
Size=UDim2.new(1,0,0,targetH),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end
end)

local isClosing=false

function ap.Open(av)
task.spawn(function()
isClosing=false
at.Frame.Visible=true
au.Visible=true
au.GroupTransparency=1
au.UIScale.Scale=0.88
au.Position=UDim2.new(0.5,0,0.5,20)

al(au.UIScale,0.3,{Scale=1},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
al(au,0.25,{
Position=UDim2.new(0.5,0,0.5,0),
GroupTransparency=0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end

function ap.Close(av,aw)
if isClosing then return end
isClosing=true
task.spawn(function()
al(au.UIScale,0.2,{Scale=0.88},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()
al(au,0.2,{
Position=UDim2.new(0.5,0,0.5,15),
GroupTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.wait(0.2)
if ao then
ao()
end
au.Visible=false
at.Frame.Visible=false
if aw then
au:Destroy()
end
end)
end

ai.AddSignal(ar.TextButton.MouseButton1Click,function()
ap:Close(true)
end)

ap:Open()

function ap.Search(av,aw)
aw=aw or""

local ax=Search(aw)

as.Visible=true
at.Frame.Results.Frame.Visible=true
topShadow.Visible=true
bottomShadow.Visible=true
for ay,az in next,as:GetChildren()do
if az.ClassName~="UIListLayout"and az.ClassName~="UIPadding"then
az:Destroy()
end
end

if ax and next(ax)~=nil then
for ay,az in next,ax do
local aA=ap.Icons.Tab
local aB=CreateSearchTab(az.Title,nil,aA,as,true,function()
ap:Close()
am:SelectTab(ay)
end)
if az.Elements and next(az.Elements)~=nil then
for b,d in next,az.Elements do
local f=ap.Icons[d.__type]
CreateSearchTab(
d.Title,
d.Desc,
f,
aB:FindFirstChild"ParentContainer"and aB.ParentContainer.Frame
or nil,
false,
function()
ap:Close()
am:SelectTab(ay)
if az.Tab.ScrollToTheElement then

az.Tab:ScrollToTheElement(d.Index)
end

end
)

end
end
end
elseif aw~=""then
ak("TextLabel",{
Size=UDim2.new(1,0,0,70),
Text="No results found",
TextSize=16,
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.2,
BackgroundTransparency=1,
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Parent=as,
Name="NotFound",
})
else
topShadow.Visible=false
bottomShadow.Visible=false
al(as,0.22,{Size=UDim2.new(1,0,0,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
task.delay(0.22,function()
if aq.Text==""then
as.Visible=false
at.Frame.Results.Frame.Visible=false
end
end)
end
end

ai.AddSignal(aq:GetPropertyChangedSignal"Text",function()
ap:Search(aq.Text)
end)

return ap
end

return af end function a.ae()



local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=aa(game:GetService"UserInputService")
local ai=aa(game:GetService"RunService")
local ak=aa(game:GetService"Players")

local al=workspace.CurrentCamera

local am=a.load't'

local an=a.load'd'
local ao=an.New
local ap=an.Tween


local aq=a.load'w'.New
local ar=a.load'm'.New
local as=a.load'x'.New
local at=a.load'y'

local au=a.load'z'



return function(av)
local aw={
Title=av.Title or"UI Library",
Author=av.Author,
Icon=av.Icon,
IconSize=av.IconSize or 22,
IconThemed=av.IconThemed,
IconRadius=av.IconRadius or 0,
Folder=av.Folder,
Resizable=av.Resizable~=false,
Background=av.Background,
BackgroundImageTransparency=av.BackgroundImageTransparency or 0,
ShadowTransparency=av.ShadowTransparency or 0.6,
User=av.User or{},
Footer=av.Footer or{},
Topbar=av.Topbar or{Height=52,ButtonsType="Default"},

Size=av.Size,

MinSize=av.MinSize or Vector2.new(560,350),
MaxSize=av.MaxSize or Vector2.new(850,560),

TopBarButtonIconSize=av.TopBarButtonIconSize,

ToggleKey=av.ToggleKey,
ElementsRadius=av.ElementsRadius,
Radius=av.Radius or 16,
Transparent=av.Transparent or false,
HideSearchBar=av.HideSearchBar~=false,
ScrollBarEnabled=av.ScrollBarEnabled or false,
SideBarWidth=av.SideBarWidth or 200,
Acrylic=av.Acrylic or false,
NewElements=av.NewElements or false,
IgnoreAlerts=av.IgnoreAlerts or false,
HidePanelBackground=av.HidePanelBackground or false,
AutoScale=av.AutoScale~=false,
OpenButton=av.OpenButton,
DragFrameSize=160,

Position=UDim2.new(0.5,0,0.5,0),
UICorner=16,
UIPadding=14,
UIElements={},
CanDropdown=true,
Closed=false,
Parent=av.Parent,
Destroyed=false,
IsFullscreen=false,
CanResize=av.Resizable~=false,
IsOpenButtonEnabled=true,

CurrentConfig=nil,
ConfigManager=nil,
AcrylicPaint=nil,
CurrentTab=nil,
TabModule=nil,

OnOpenCallback=nil,
OnCloseCallback=nil,
OnDestroyCallback=nil,

IsPC=false,

Gap=5,

TopBarButtons={},
AllElements={},

ElementConfig={},

PendingFlags={},

IsToggleDragging=false,
}

aw.UICorner=aw.Radius

aw.TopBarButtonIconSize=aw.TopBarButtonIconSize or(aw.Topbar.ButtonsType=="Mac"and 11 or 16)

aw.ElementConfig={
UIPadding=(aw.NewElements and 10 or 13),
UICorner=aw.ElementsRadius or(aw.NewElements and 23 or 16),
}

local ax=aw.Size or UDim2.new(0,580,0,460)
aw.Size=UDim2.new(
ax.X.Scale,
math.clamp(ax.X.Offset,aw.MinSize.X,aw.MaxSize.X),
ax.Y.Scale,
math.clamp(ax.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)

if aw.Topbar=={}then
aw.Topbar={Height=52,ButtonsType="Default"}
end

-- 顶栏返回/回去按钮开关：NavButtons 或 BackForward 任一为 false 就不显示
-- 默认不显示"返回/前进"按钮：只有在 Topbar 里显式写 NavButtons/BackForward = true 时才创建，
-- 避免没有定制顶栏的脚本凭空多出两个按钮，也顺带影响 RightTab 下的整体位置。
aw.Topbar.NavButtons=(aw.Topbar.NavButtons==true)or(aw.Topbar.BackForward==true)
aw.TopbarAlign=(aw.Topbar.Align=="Right"or aw.Topbar.Align=="RightTab")and aw.Topbar.Align or"Left"

if not ai:IsStudio()and aw.Folder and writefile then
if not isfolder("WindUI/"..aw.Folder)then
makefolder("WindUI/"..aw.Folder)
end
if not isfolder("WindUI/"..aw.Folder.."/assets")then
makefolder("WindUI/"..aw.Folder.."/assets")
end
if not isfolder(aw.Folder)then
makefolder(aw.Folder)
end
if not isfolder(aw.Folder.."/assets")then
makefolder(aw.Folder.."/assets")
end
end

local ay=ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
})

if aw.Folder then
aw.ConfigManager=au:Init(aw)
end

if aw.Acrylic then local
az=am.AcrylicPaint{UseAcrylic=aw.Acrylic}

aw.AcrylicPaint=az
end

local az=ao("Frame",{
Size=UDim2.new(0,32,0,32),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ZIndex=99,
Active=true,
},{
ao("ImageLabel",{
Size=UDim2.new(0,96,0,96),
BackgroundTransparency=1,
Image="rbxassetid://120997033468887",
Position=UDim2.new(0.5,-16,0.5,-16),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})
local aA=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=98,
Active=false,
},{
ao("ImageLabel",{
Size=UDim2.new(0,70,0,70),
Image=an.Icon"expand"[1],
ImageRectOffset=an.Icon"expand"[2].ImageRectPosition,
ImageRectSize=an.Icon"expand"[2].ImageRectSize,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})

local aB=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=999,
Active=false,
})









aw.UIElements.SideBar=ao("ScrollingFrame",{
Size=UDim2.new(
1,
aw.ScrollBarEnabled and-3-(aw.UIPadding/2)or 0,
1,
not aw.HideSearchBar and-45 or 0
),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ClipsDescendants=true,
VerticalScrollBarPosition="Left",
},{
ao("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Frame",
},{
ao("UIPadding",{



PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),
ao("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,aw.Gap),
}),
}),
ao("UIPadding",{

PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),

})

aw.UIElements.SideBarContainer=ao("Frame",{
Size=UDim2.new(
0,
aw.SideBarWidth,
1,
aw.User.Enabled and-aw.Topbar.Height-42-(aw.UIPadding*2)or-aw.Topbar.Height
),
Position=UDim2.new(0,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
ClipsDescendants=true,
Visible=true,
},{
ao("Frame",{
Name="Content",
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,not aw.HideSearchBar and-45-aw.UIPadding or-aw.UIPadding/2),
Position=UDim2.new(0,0,1,-aw.UIPadding/2),
AnchorPoint=Vector2.new(0,1),
}),
aw.UIElements.SideBar,
})

if aw.ScrollBarEnabled then
as(
aw.UIElements.SideBar,
aw.UIElements.SideBarContainer.Content,
aw,
3,
av.WindUI
)
end

local bottomFadeCorner=ao("UICorner",{
    CornerRadius=UDim.new(0,aw.UICorner-(aw.UIPadding/2)),
})

local bottomFade=ao("Frame",{
    Name="BottomFade",
    Size=UDim2.new(1,0,0,50),
    Position=UDim2.new(1,0,1,0),
    AnchorPoint=Vector2.new(1,1),
    BackgroundColor3=Color3.fromRGB(0,0,0),
    BackgroundTransparency=0,
    BorderSizePixel=0,
    ZIndex=20,
    Active=false,
    Interactable=false,
},{
    ao("UIGradient",{
        Rotation=90,
        Color=ColorSequence.new(Color3.fromRGB(0,0,0)),
        Transparency=NumberSequence.new{
            NumberSequenceKeypoint.new(0,1),
            NumberSequenceKeypoint.new(0.35,0.7),
            NumberSequenceKeypoint.new(1,0.20),
        },
    }),
    bottomFadeCorner,
})

aw.UIElements.MainBar=ao("Frame",{
    Size=UDim2.new(1,-aw.UIElements.SideBarContainer.AbsoluteSize.X,1,-aw.Topbar.Height),
    Position=UDim2.new(1,0,1,0),
    AnchorPoint=Vector2.new(1,1),
    BackgroundTransparency=1,
},{
    an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"Squircle",{
        Size=UDim2.new(1,0,1,0),
        ImageColor3=av.PanelColor or Color3.fromHex"#121214",
        ImageTransparency=(av.PanelTransparency or 0)+0.20,
        ZIndex=3,
        Name="Background",
        Visible=not aw.HidePanelBackground,
    }),
    ao("UIPadding",{
        PaddingLeft=UDim.new(0,aw.UIPadding/2),
        PaddingRight=UDim.new(0,aw.UIPadding/2),
        PaddingBottom=UDim.new(0,aw.UIPadding/2),
    }),
    bottomFade,
})

local b=ao("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",

},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

if af.TouchEnabled and not af.KeyboardEnabled then
aw.IsPC=false
elseif af.KeyboardEnabled then
aw.IsPC=true
else
aw.IsPC=nil
end







local d
if aw.User then
local function GetUserThumb()local
f=ak:GetUserThumbnailAsync(
aw.User.Anonymous and 1 or ak.LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size420x420
)
return f
end

d=ao("TextButton",{
Size=UDim2.new(
0,
aw.UIElements.SideBarContainer.AbsoluteSize.X-(aw.UIPadding/2),
0,
42+aw.UIPadding
),
Position=UDim2.new(0,aw.UIPadding/2,1,-(aw.UIPadding/2)),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
Visible=aw.User.Enabled or false,
},{
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Outline",
},{
ao("UIGradient",{
Rotation=78,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="UserIcon",
},{
ao("ImageLabel",{
Image=GetUserThumb(),
BackgroundTransparency=1,
Size=UDim2.new(0,42,0,42),
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=0.93,
},{
ao("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
},{
ao("TextLabel",{
Text=aw.User.Anonymous and"Anonymous"or ak.LocalPlayer.DisplayName,
TextSize=17,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="DisplayName",
}),
ao("TextLabel",{
Text=aw.User.Anonymous and"anonymous"or ak.LocalPlayer.Name,
TextSize=15,
TextTransparency=0.6,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="UserName",
}),
ao("UIListLayout",{
Padding=UDim.new(0,4),
HorizontalAlignment="Left",
}),
}),
ao("UIListLayout",{
Padding=UDim.new(0,aw.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
}),
}),
})

aw.UIElements.UserCard=d
function aw.User.Enable(f)
aw.User.Enabled=true
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height-42-(aw.UIPadding*2))},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d.Visible=true
end
function aw.User.Disable(f)
aw.User.Enabled=false
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d.Visible=false
end
function aw.User.SetAnonymous(f,g)
if g~=false then
g=true
end
aw.User.Anonymous=g
d.UserIcon.ImageLabel.Image=GetUserThumb()
d.UserIcon.Frame.DisplayName.Text=g and"Anonymous"or ak.LocalPlayer.DisplayName
d.UserIcon.Frame.UserName.Text=g and"anonymous"or ak.LocalPlayer.Name
end

if aw.User.Enabled then
aw.User:Enable()
else
aw.User:Disable()
end

if aw.User.Callback then
an.AddSignal(d.MouseButton1Click,function()
aw.User.Callback()
end)
an.AddSignal(d.MouseEnter,function()
ap(d.UserIcon,0.04,{ImageTransparency=0.95}):Play()
ap(d.Outline,0.04,{ImageTransparency=0.85}):Play()
end)
an.AddSignal(d.InputEnded,function()
ap(d.UserIcon,0.04,{ImageTransparency=1}):Play()
ap(d.Outline,0.04,{ImageTransparency=1}):Play()
end)
end
end

-- ===== 用户卡片：角标 + 名字打码 =====
do
	local badgeWords = {}
	for _, word in ipairs({"Pro", "Plus", "Dev", "Test", "Beta"}) do
		badgeWords[string.lower(word)] = word
	end

	aw.Badge = nil
	aw.__badgeWord = nil
	aw.__nameMasked = false

	local function maskText(text, keep)
		if type(text) ~= "string" or text == "" then
			return text or ""
		end

		local length = utf8.len(text) or string.len(text)
		if length <= keep then
			return text
		end

		local cut = utf8.offset(text, keep + 1)
		local head = cut and string.sub(text, 1, cut - 1) or string.sub(text, 1, keep)
		return head .. string.rep("*", math.min(length - keep, 8))
	end

	local function ensureBadge()
		if aw.Badge and aw.Badge.Parent then
			return aw.Badge
		end

		local main = aw.UIElements and aw.UIElements.Main
		if not main then
			return nil
		end

		local cardWidth = aw.SideBarWidth - (aw.UIPadding / 2)
		local cardHeight = 42 + aw.UIPadding

		local badge = an.NewRoundFrame(999, "Squircle", {
			Name = "WindUIBadge",
			Size = UDim2.new(0, 0, 0, 20),
			AutomaticSize = "X",
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(0, (aw.UIPadding / 2) + cardWidth - 8, 1, -(aw.UIPadding / 2) - cardHeight + 26),
			ZIndex = 200,
			ThemeTag = {
				ImageColor3 = "Primary",
			},
			ImageTransparency = 0.15,
			Visible = false,
		}, {
			ao("UIPadding", {
				PaddingLeft = UDim.new(0, 7),
				PaddingRight = UDim.new(0, 7),
			}),
			ao("TextLabel", {
				Name = "Text",
				BackgroundTransparency = 1,
				Text = "",
				TextSize = 11,
				TextTransparency = 1,
				TextXAlignment = "Center",
				TextYAlignment = "Center",
				TextColor3 = Color3.new(1, 1, 1),
				AutomaticSize = "X",
				Size = UDim2.new(0, 0, 1, 0),
				FontFace = Font.new(an.Font, Enum.FontWeight.SemiBold),
			}),
		})

		badge.Parent = main
		aw.Badge = badge
		return badge
	end

	local repositionBadge

	-- 只接受 Pro / Plus / Dev / Test / Beta，其它值直接隐藏
	local function fitBadgeWidth()
		local badge = aw.Badge
		if not badge or not badge.Parent then
			return
		end
		local label = badge:FindFirstChild("Text")
		if not label then
			return
		end
		local bounds = label.TextBounds.X
		local width = (bounds and bounds > 0) and bounds or (#label.Text * 7)
		badge.AutomaticSize = Enum.AutomaticSize.None
		label.AutomaticSize = Enum.AutomaticSize.None
		label.Size = UDim2.new(1, 0, 1, 0)
		badge.Size = UDim2.new(0, math.ceil(width) + 18, 0, 20)
	end

	-- 只接受 Pro / Plus / Dev / Test / Beta，其它值直接隐藏
	function aw.SetBadge(self, value)
		local word = nil
		if type(value) == "string" and value ~= "" then
			word = badgeWords[string.lower(value)]
		end

		local previous = aw.__badgeWord
		aw.__badgeWord = word

		local badge = aw.Badge
		if not word then
			if badge and badge.Parent then
				local label = badge:FindFirstChild("Text")
				ap(badge, 0.18, { ImageTransparency = 1 }):Play()
				if label then
					ap(label, 0.16, { TextTransparency = 1 }):Play()
				end
				task.delay(0.2, function()
					if badge.Parent and aw.__badgeWord == nil then
						badge.Visible = false
					end
				end)
			end
			return aw
		end

		badge = ensureBadge()
		if not badge then
			return aw
		end

		local label = badge:FindFirstChild("Text")
		if not label then
			return aw
		end

		local card = aw.UIElements and aw.UIElements.UserCard
		badge.Visible = aw.Closed ~= true and (card == nil or card.Visible == true)

		-- 第一次出现
		if previous == nil or label.Text == "" then
			label.Text = word
			label.TextTransparency = 0
			badge.ImageTransparency = 0.15
			fitBadgeWidth()
			task.defer(function()
				fitBadgeWidth()
				repositionBadge(false)
			end)
			return aw
		end

		-- 同一个词：确保显示即可
		if previous == word or label.Text == word then
			ap(badge, 0.2, { ImageTransparency = 0.15 }):Play()
			ap(label, 0.2, { TextTransparency = 0 }):Play()
			return aw
		end

		-- 换词：淡出 → 换字 → 淡入
		ap(label, 0.1, { TextTransparency = 1 }):Play()
		ap(badge, 0.1, { ImageTransparency = 0.45 }):Play()

		task.delay(0.11, function()
			if aw.__badgeWord ~= word or not label.Parent then
				return
			end

			label.Text = word
			fitBadgeWidth()

			task.defer(function()
				fitBadgeWidth()
				repositionBadge(true)
			end)

			ap(label, 0.22, { TextTransparency = 0 }):Play()
			ap(badge, 0.22, { ImageTransparency = 0.15 }):Play()
		end)

		return aw
	end

	function aw.GetBadge(self)
		return aw.__badgeWord
	end

	-- 统一刷新角标显隐：窗口收起、侧栏收起、没设置文字时都隐藏
	function aw.UpdateBadge(self)
		local badge = aw.Badge
		if not badge or not badge.Parent then
			return
		end

		local card = aw.UIElements and aw.UIElements.UserCard
		badge.Visible = aw.Closed ~= true
			and (card == nil or card.Visible == true)
			and aw.__badgeWord ~= nil
	end

	local function nameLabels()
		local card = aw.UIElements and aw.UIElements.UserCard
		local frame = card and card:FindFirstChild("UserIcon") and card.UserIcon:FindFirstChild("Frame")
		return frame and frame:FindFirstChild("DisplayName"), frame and frame:FindFirstChild("UserName")
	end

	-- 角标跟着名字走：名字短就贴名字右边，太长就顶到卡片右边缘
	repositionBadge = function(animate)
		local badge = aw.Badge
		local card = aw.UIElements and aw.UIElements.UserCard
		if not (badge and badge.Parent and card) then
			return
		end
		if card.Visible == false then
			return
		end

		local display = nameLabels()
		if not display then
			return
		end

		local cardW = card.Size.X.Offset
		local cardH = card.Size.Y.Offset
		if cardW <= 0 or cardH <= 0 then
			return
		end

		local absoluteW = card.AbsoluteSize.X
		if absoluteW <= 0 then
			return
		end

		local scale = absoluteW / cardW
		if scale <= 0 then
			return
		end

		local badgeWidth = badge.Size.X.Offset
		if badgeWidth <= 0 then
			badgeWidth = badge.AbsoluteSize.X / scale
		end
		if badgeWidth <= 0 then
			return
		end

		local textWidth = math.min(display.TextBounds.X, display.AbsoluteSize.X)
		if textWidth <= 0 then
			textWidth = display.AbsoluteSize.X
		end
		if textWidth <= 0 then
			return
		end

		-- 相对「卡片」而不是整个窗口算，窗口开合动画期间也不会算错
		local dx = (display.AbsolutePosition.X + textWidth - card.AbsolutePosition.X) / scale
		local dy = (display.AbsolutePosition.Y + (display.AbsoluteSize.Y / 2) - card.AbsolutePosition.Y) / scale

		local left = math.min(dx + 6, (cardW - 8) - badgeWidth)
		left = math.max(left, 6)

		local targetPos = UDim2.new(
			0,
			(aw.UIPadding / 2) + left,
			1,
			-((aw.UIPadding / 2) + cardH) + dy
		)

		badge.AnchorPoint = Vector2.new(0, 0.5)

		if animate then
			ap(badge, 0.26, { Position = targetPos }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
		else
			badge.Position = targetPos
		end
	end

	-- 真名 ←→ 打码名，渐变切换
	function aw.SetNameMasked(self, masked, instant)
		local display, user = nameLabels()
		if not display or not user then
			return aw
		end

		aw.__realDisplayName = aw.__realDisplayName or display.Text
		aw.__realUserName = aw.__realUserName or user.Text

		local targetDisplay = masked and maskText(aw.__realDisplayName, 2) or aw.__realDisplayName
		local targetUser = masked and maskText(aw.__realUserName, 4) or aw.__realUserName

		aw.__nameMasked = masked == true

		if instant then
			display.Text = targetDisplay
			user.Text = targetUser
			display.TextTransparency = 0
			user.TextTransparency = 0.6
			repositionBadge(true)
			return aw
		end

		ap(display, 0.16, { TextTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()
		ap(user, 0.16, { TextTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()

		task.delay(0.18, function()
			if not display.Parent or not user.Parent then
				return
			end
			display.Text = targetDisplay
			user.Text = targetUser
			ap(display, 0.24, { TextTransparency = 0 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()
			ap(user, 0.24, { TextTransparency = 0.6 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()
			task.defer(function()
				repositionBadge(true)
			end)
		end)

		return aw
	end

	function aw.GetNameMasked(self)
		return aw.__nameMasked == true
	end

	local card = aw.UIElements and aw.UIElements.UserCard
	if card then
		an.AddSignal(card:GetPropertyChangedSignal("AbsoluteSize"), function()
			task.defer(function()
				repositionBadge(false)
			end)
		end)
		local main = aw.UIElements and aw.UIElements.Main
		if main then
			an.AddSignal(main:GetPropertyChangedSignal("AbsoluteSize"), function()
				task.defer(function()
					repositionBadge(false)
				end)
			end)
			an.AddSignal(main:GetPropertyChangedSignal("AbsolutePosition"), function()
				task.defer(function()
					repositionBadge(false)
				end)
			end)
		end
		an.AddSignal(card:GetPropertyChangedSignal("Visible"), function()
			aw:UpdateBadge()
		end)
	end
end

local f
local g

local h=false
local i

local l=typeof(aw.Background)=="string"and string.match(aw.Background,"^video:(.+)")or nil

local m=typeof(aw.Background)=="string"
and not l
and string.match(aw.Background,"^https?://.+")
or nil

local p=typeof(aw.Background)=="string"
and not l
and string.match(aw.Background,"^rbxassetid://%d+")
or nil

local function GetImageExtension(r)
if not r or typeof(r)~="string"then
return".png"
end
local u=r:match"^([^?#]+)"or r
local v=u:match"%.(%w+)$"
if v then
v=v:lower()
if v=="jpg"or v=="jpeg"or v=="png"or v=="webp"then
return"."..v
end
end
return".png"
end



if typeof(aw.Background)=="string"and l then
h=true

if string.find(l,"http")then
local r=(aw.Folder or"Temp").."/assets/."..an.SanitizeFilename(l)..".webm"
if not isfile(r)then
local u,v=pcall(function()





local u=game.HttpGet and game:HttpGet(l)
or an.Request{
Url=l,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body

writefile(r,u)
end)
if not u then
warn("[ WindUI.Window.Background ] Failed to download video: "..tostring(v))
end
end

local u,v=pcall(function()
return getcustomasset(r)
end)
if not u then
warn("[ WindUI.Window.Background ] Failed to load custom asset: "..tostring(v))
end
warn"[ WindUI.Window.Background ] VideoFrame may not work with custom video"
l=v
end

i=ao("VideoFrame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Video=l,
Looped=true,
Volume=0,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
i:Play()
elseif m then
local r=(aw.Folder or"Temp")
.."/assets/."
..an.SanitizeFilename(m)
..GetImageExtension(m)

if isfile and not isfile(r)then
local u,v=pcall(function()
local u=game.HttpGet and game:HttpGet(m)
or an.Request{
Url=m,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body

writefile(r,u)
end)

if not u then
warn("[ Window.Background ] Failed to download image: "..tostring(v))
end
end

local u,v=pcall(function()
return getcustomasset(r)
end)

if not u then
warn("[ Window.Background ] Failed to load custom asset: "..tostring(v))
end

i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=v,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif p then
i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=p,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif aw.Background then
i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=typeof(aw.Background)=="string"and aw.Background or"",
ImageTransparency=1,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
end

local r=an.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.8,
ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(0,0,0,4),
Position=UDim2.new(0.5,0,1,4),
AnchorPoint=Vector2.new(0.5,0),
},{
ao("TextButton",{
Size=UDim2.new(1,12,1,12),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
ZIndex=99,
Name="Frame",
}),
})

function createAuthor(u)
return ao("TextLabel",{
Text=u,
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
TextTransparency=0.35,
AutomaticSize="XY",
Parent=aw.UIElements.Main and aw.UIElements.Main.Main.Topbar.TitleDock,
TextXAlignment="Left",
TextSize=13,
LayoutOrder=2,
ThemeTag={
TextColor3="WindowTopbarAuthor",
},
Name="Author",
})
end

local u
local v

if aw.Author then
u=createAuthor(aw.Author)
end

local x=ao("TextLabel",{
Text=aw.Title,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
BackgroundTransparency=1,
AutomaticSize="XY",
Name="Title",
TextXAlignment="Left",
TextSize=16,
ThemeTag={
TextColor3="WindowTopbarTitle",
},
})

aw.UIElements.Main=ao("Frame",{
Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,0),
Position=aw.Position,
BackgroundTransparency=1,
Parent=av.Parent,
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,

},{
av.WindUI.UIScaleObj,
aw.AcrylicPaint and aw.AcrylicPaint.Frame or nil,
b,
an.NewRoundFrame(aw.UICorner,"Squircle",{
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Background",
ThemeTag={
ImageColor3="WindowBackground",
},

},{
i,
r,
az,
}),




ay,
aA,
aB,
ao("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Main",

Visible=false,
ZIndex=97,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
aw.UIElements.SideBarContainer,
aw.UIElements.MainBar,

d,

g,
ao("Frame",{
Size=UDim2.new(1,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(50,50,50),
Name="Topbar",
},{
f,






ao("Frame",{
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Left",
},{
ao("UIListLayout",{
Padding=UDim.new(0,aw.UIPadding+4),
SortOrder="LayoutOrder",
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,4),
}),
}),
ao("CanvasGroup",{
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Center",
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
AutomaticSize="Y",
Visible=false,
},{



ao("ScrollingFrame",{
Name="Holder",
BackgroundTransparency=1,
AutomaticSize="Y",
ScrollBarThickness=0,
ScrollingDirection="X",
AutomaticCanvasSize="X",
CanvasSize=UDim2.new(0,0,0,0),
Size=UDim2.new(1,0,1,0),


},{

ao("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,aw.UIPadding/2),
}),
}),
}),
ao("Frame",{
Name="TitleDock",
AutomaticSize="XY",
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0,0,0.5,0),
ZIndex=3,
},{
ao("UIListLayout",{
Padding=UDim.new(0,0),
SortOrder="LayoutOrder",
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Right",
}),
x,
u,
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Position=UDim2.new(aw.Topbar.ButtonsType=="Default"and 1 or 0,0,0.5,0),
AnchorPoint=Vector2.new(aw.Topbar.ButtonsType=="Default"and 1 or 0,0.5),
Name="Right",
},{
ao("UIListLayout",{
Padding=UDim.new(0,aw.Topbar.ButtonsType=="Default"and 9 or 0),
FillDirection="Horizontal",
SortOrder="LayoutOrder",
}),
}),
ao("UIPadding",{
PaddingTop=UDim.new(0,aw.UIPadding),
PaddingLeft=UDim.new(
0,
aw.Topbar.ButtonsType=="Default"and aw.UIPadding or aw.UIPadding-2
),
PaddingRight=UDim.new(0,8),
PaddingBottom=UDim.new(0,aw.UIPadding),
}),
}),
}),
})

aw.SideBarCollapsed=false
aw.SidebarCollapseMode="All"
aw.SideBarIconWidth=48

local initialIcon=an.Icon("panel-left-close") and "panel-left-close" or "panel-left"
local sidebarToggleIsMac=(aw.Topbar.ButtonsType=="Mac")
local sidebarToggleBtnSize=sidebarToggleIsMac and 34 or(aw.Topbar.Height-16)
local sidebarToggleIconSize=sidebarToggleIsMac and 18 or(aw.TopBarButtonIconSize or 16)
local sidebarIcon=an.Image(initialIcon,"sidebar",0,aw.Folder,"WindowTopbarIcon",true,nil,"WindowTopbarButtonIcon")
sidebarIcon.Size=UDim2.new(0,sidebarToggleIconSize,0,sidebarToggleIconSize)
sidebarIcon.AnchorPoint=Vector2.new(0.5,0.5)
sidebarIcon.Position=UDim2.new(0.5,0,0.5,0)

local iconScale=ao("UIScale",{
Scale=1,
Parent=sidebarIcon,
})

local function switchSidebarIcon(iconName)
local iconData=an.Icon(iconName)
if not iconData then
if iconName=="panel-left-open" then
iconData=an.Icon("panel-right") or an.Icon("chevron-right") or an.Icon("panel-left")
else
iconData=an.Icon("chevron-left") or an.Icon("panel-left")
end
end
if not iconData then return end
local img=sidebarIcon:FindFirstChildOfClass("ImageLabel",true)
if img then
img.Image=iconData[1]
if iconData[2] then
img.ImageRectSize=iconData[2].ImageRectSize
img.ImageRectOffset=iconData[2].ImageRectPosition
end
end
end

local navGroup=ao("Frame",{
Name="NavButtons",
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
ZIndex=3,
Parent=aw.UIElements.Main.Main.Topbar,
},{
ao("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,6),
SortOrder="LayoutOrder",
}),
})

local sidebarBtn=an.NewRoundFrame(
aw.UICorner-(aw.UIPadding/2),
"Squircle",
{
Size=UDim2.new(0,sidebarToggleBtnSize,0,sidebarToggleBtnSize),
ThemeTag={ImageColor3="Text"},
ImageTransparency=1,
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
Name="SidebarToggle",
Parent=aw.UIElements.Main.Main.Topbar,
},
{
sidebarIcon,
ao("UIScale",{Scale=1}),
},
true
)

local navBack,navBackIcon,navForward,navForwardIcon

local function createNavIconButton(name,iconName,order)
	local data=an.Icon(iconName)
	if not data then
		return nil,nil
	end

	local iconLabel=ao("ImageLabel",{
		Image=data[1],
		ImageRectSize=data[2] and data[2].ImageRectSize or Vector2.new(0,0),
		ImageRectOffset=data[2] and data[2].ImageRectPosition or Vector2.new(0,0),
		BackgroundTransparency=1,
		Size=UDim2.new(0,sidebarToggleIconSize-3,0,sidebarToggleIconSize-3),
		AnchorPoint=Vector2.new(0.5,0.5),
		Position=UDim2.new(0.5,0,0.5,0),
		ThemeTag={ImageColor3="Icon"},
		ImageTransparency=0.75,
	})

	local btn=an.NewRoundFrame(
		aw.UICorner-(aw.UIPadding/2),
		"Squircle",
		{
			Size=UDim2.new(0,sidebarToggleBtnSize,0,sidebarToggleBtnSize),
			ThemeTag={ImageColor3="Text"},
			ImageTransparency=1,
			LayoutOrder=order,
			Name=name,
			Parent=navGroup,
		},
		{iconLabel},
		true
	)

	an.AddSignal(btn.MouseEnter,function()
		ap(btn,0.15,{ImageTransparency=0.93}):Play()
	end)
	an.AddSignal(btn.MouseLeave,function()
		ap(btn,0.15,{ImageTransparency=1}):Play()
	end)

	return btn,iconLabel
end

if aw.Topbar.NavButtons then
	navBack,navBackIcon=createNavIconButton(
		"NavBack",
		an.Icon("undo-2")and"undo-2"or"arrow-left",
		2
	)

	navForward,navForwardIcon=createNavIconButton(
		"NavForward",
		an.Icon("redo-2")and"redo-2"or"arrow-right",
		3
	)
end

local navDivider=ao("Frame",{
	Name="NavDivider",
	AnchorPoint=Vector2.new(0.5,0.5),
	Position=UDim2.new(0,0,0.5,0),
	Size=UDim2.new(0,1,0,16),
	BackgroundColor3=Color3.new(1,1,1),
	BackgroundTransparency=1,
	BorderSizePixel=0,
	ZIndex=3,
	ThemeTag={BackgroundColor3="Text"},
})
navDivider.Visible=aw.Topbar.NavButtons and true or false
navDivider.Parent=aw.UIElements.Main.Main.Topbar

function aw.__collapseTextOnly(state)
aw.SideBarCollapsed=state
aw.__sideBarAnimUntil=os.clock()+0.34

local container=aw.UIElements.SideBarContainer
local mainBar=aw.UIElements.MainBar
local list=aw.UIElements.SideBar and aw.UIElements.SideBar.Frame

if list then
local recorded=aw.__sidebarTextLabels

local function needsScan()
if not recorded then
return true
end

for _,entry in ipairs(recorded)do
if not(entry[1]and entry[1].Parent)then
return true
end
end

return #recorded==0
end

if needsScan()then
recorded={}

for _,child in ipairs(list:GetChildren())do
if child:IsA("GuiObject")then
for _,desc in ipairs(child:GetDescendants())do
if desc:IsA("TextLabel")or desc:IsA("TextButton")or desc:IsA("TextBox")then
table.insert(recorded,{
desc,
desc.Text,
desc.Visible,
desc.TextTransparency,
})
end
end
end
end

aw.__sidebarTextLabels=recorded
end

for _,entry in ipairs(recorded)do
local label=entry[1]

if label and label.Parent then
if state then
label.Text=""
label.Visible=false
label.TextTransparency=1
else
label.Text=entry[2]
label.Visible=entry[3]
label.TextTransparency=entry[4]
end
end
end
end

local userCard=aw.UIElements.UserCard

if userCard then
if state then
userCard.Visible=false
else
userCard.Visible=(aw.User and aw.User.Enabled)or false
end
end

local narrow=aw.SideBarIconWidth or 56

container.Size=UDim2.new(0,aw.SideBarWidth,1,container.Size.Y.Offset)

ap(mainBar,0.22,{
Size=UDim2.new(1,state and-narrow or-aw.SideBarWidth,1,-aw.Topbar.Height),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if aw.UpdateBottomSearch then
if state then
task.delay(0.24,function()
if aw.SideBarCollapsed and not aw.Destroyed then
aw:UpdateBottomSearch()
end
end)
else
aw:UpdateBottomSearch()
end
end
end

function aw.ToggleSidebar(self,state)
if state==nil then
state=not aw.SideBarCollapsed
end
if aw.SidebarCollapseMode=="Text"then
aw.__collapseTextOnly(state)
return
end
aw.SideBarCollapsed=state
aw.__sideBarAnimUntil=os.clock()+0.34
if aw.UpdateBottomSearch then
if state then
task.delay(0.24,function()
if aw.SideBarCollapsed and not aw.Destroyed then
aw:UpdateBottomSearch()
end
end)
else
aw:UpdateBottomSearch()
end
end

local hOffset=(aw.User and aw.User.Enabled)and(-aw.Topbar.Height-42-(aw.UIPadding*2))or-aw.Topbar.Height

-- 侧栏淡入淡出容器：收起时只做渐变，整块不再往左滑
local fade=aw.UIElements.SideBarContainer:FindFirstChild("SideBarFade")
if not fade then
fade=Instance.new"CanvasGroup"
fade.Name="SideBarFade"
fade.Size=UDim2.new(1,0,1,0)
fade.Position=UDim2.new(0,0,0,0)
fade.BackgroundTransparency=1
fade.GroupTransparency=0
fade.Parent=aw.UIElements.SideBarContainer
aw.UIElements.SideBar.Parent=fade
end

if state then
-- 收回：先淡出，再收宽度
ap(fade,0.16,{GroupTransparency=1},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
task.delay(0.12,function()
if aw.SideBarCollapsed and not aw.Destroyed then
aw.UIElements.SideBarContainer.Size=UDim2.new(0,0,1,hOffset)
ap(aw.UIElements.MainBar,0.18,{
Size=UDim2.new(1,0,1,-aw.Topbar.Height),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)
else
-- 展开：先占位，再淡入
aw.UIElements.SideBarContainer.Size=UDim2.new(0,aw.SideBarWidth,1,hOffset)
fade.GroupTransparency=1
ap(fade,0.24,{GroupTransparency=0},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
ap(aw.UIElements.MainBar,0.24,{
Size=UDim2.new(1,-aw.SideBarWidth,1,-aw.Topbar.Height),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

if d then
if state then
task.delay(0.14,function()
if aw.SideBarCollapsed then d.Visible=false end
end)
else
d.Visible=aw.User.Enabled or false
d.Position=UDim2.new(0,aw.UIPadding/2,1,-(aw.UIPadding/2))
end
end

-- 图标动画：点击后当前图标往后缩进淡出，换成新图标后从深处往前弹出展现
local img=sidebarIcon:FindFirstChildOfClass("ImageLabel",true)
ap(iconScale,0.12,{Scale=0.35},Enum.EasingStyle.Quad,Enum.EasingDirection.In):Play()
if img then
ap(img,0.12,{ImageTransparency=1},Enum.EasingStyle.Quad,Enum.EasingDirection.In):Play()
end

task.delay(0.12,function()
local nextIcon=state and "panel-left-open" or "panel-left-close"
switchSidebarIcon(nextIcon)
iconScale.Scale=0.35
if img then img.ImageTransparency=1 end

ap(iconScale,0.22,{Scale=1},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
if img then
ap(img,0.18,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)
end

an.AddSignal(sidebarBtn.MouseEnter,function()
ap(sidebarBtn,0.15,{ImageTransparency=0.93}):Play()
end)
an.AddSignal(sidebarBtn.MouseLeave,function()
ap(sidebarBtn,0.15,{ImageTransparency=1}):Play()
end)
an.AddSignal(sidebarBtn.MouseButton1Down,function()
ap(sidebarBtn.UIScale,0.2,{Scale=0.9},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
an.AddSignal(sidebarBtn.InputEnded,function()
if sidebarBtn:FindFirstChildOfClass("UIScale") then
ap(sidebarBtn.UIScale,0.15,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end
end)
an.AddSignal(sidebarBtn.MouseButton1Click,function()
aw:ToggleSidebar()
end)

an.AddSignal(aw.UIElements.Main.Main.Topbar.Right:GetPropertyChangedSignal"AbsoluteSize",function()
if aw.UpdateTopbarPosition then
aw:UpdateTopbarPosition(true)
end
end)

function aw.CreateTopbarButton(z,A,B,C,F,G,H,J)
local L=an.Image(
B,
B,
0,
aw.Folder,
"WindowTopbarIcon",
aw.Topbar.ButtonsType=="Default"and true or false,
G,
"WindowTopbarButtonIcon"
)
L.Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,J or aw.TopBarButtonIconSize,0,J or aw.TopBarButtonIconSize)
or UDim2.new(0,0,0,0)
L.AnchorPoint=Vector2.new(0.5,0.5)
L.Position=UDim2.new(0.5,0,0.5,0)
L.ImageLabel.ImageTransparency=aw.Topbar.ButtonsType=="Default"and 0 or 1

if aw.Topbar.ButtonsType~="Default"then
L.ImageLabel.ImageColor3=an.GetTextColorForHSB(H)
end

local M=an.NewRoundFrame(
aw.Topbar.ButtonsType=="Default"and aw.UICorner-(aw.UIPadding/2)or 999,
"Squircle",
{
Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16)
or UDim2.new(0,14,0,14),
LayoutOrder=F or 999,


ZIndex=9999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageColor3=aw.Topbar.ButtonsType~="Default"and(H or Color3.fromHex"#ff3030")or nil,
ThemeTag=aw.Topbar.ButtonsType=="Default"and{
ImageColor3="Text",
}or nil,
ImageTransparency=aw.Topbar.ButtonsType=="Default"and 1 or 0,
},
{












L,
ao("UIScale",{
Scale=1,
}),
},
true
)

local N=ao("Frame",{
Size=aw.Topbar.ButtonsType~="Default"and UDim2.new(0,24,0,24)
or UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Right,
LayoutOrder=F or 999,
},{
M,
})



aw.TopBarButtons[100-F]={
Name=A,
Object=N,
}

an.AddSignal(M.MouseButton1Click,function()
if C then
C()
end
end)
an.AddSignal(M.MouseEnter,function()
if aw.Topbar.ButtonsType=="Default"then
ap(M,0.15,{ImageTransparency=0.93}):Play()


else

ap(
L.ImageLabel,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(L,0.1,{
Size=UDim2.new(
0,
J or aw.TopBarButtonIconSize,
0,
J or aw.TopBarButtonIconSize
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)

an.AddSignal(M.MouseButton1Down,function()
ap(M.UIScale,0.2,{Scale=0.9},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

an.AddSignal(M.MouseLeave,function()
if aw.Topbar.ButtonsType=="Default"then
ap(M,0.1,{ImageTransparency=1}):Play()


else

ap(
L.ImageLabel,
0.1,
{ImageTransparency=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(
L,
0.1,
{Size=UDim2.new(0,0,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end)

an.AddSignal(M.InputEnded,function()
ap(M.UIScale,0.2,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end)

return M
end

function aw.Topbar.Button(z,A:{
Name:string,
Icon:string,
Callback:any,
LayoutOrder:number,
IconThemed:boolean,
Color:Color3,
IconSize:number,
})
return aw:CreateTopbarButton(
A.Name,
A.Icon,
A.Callback,
A.LayoutOrder or 0,
A.IconThemed,
A.Color,
A.IconSize
)
end



-- ===== 拖拽条 / 缩放手柄自动淡出 =====
-- 未使用时渐变消失；点击窗口任意处（或鼠标靠近 / 悬停控件）时渐变出现
local autoHide = {
	IdleDelay = 2.4,
	FadeTime = 0.35,
	ShownTransparency = 0.8,
	HoverPad = 24,
}

local autoHideHidden = false
local autoHideHovering = false
local autoHideBusy = false
local autoHideLastActive = os.clock()
local autoHideLoopRunning = false

local function autoHidePointerInRect(mousePos, rectPos, rectSize, pad)
	pad = pad or 0
	return mousePos.X >= rectPos.X - pad
		and mousePos.X <= rectPos.X + rectSize.X + pad
		and mousePos.Y >= rectPos.Y - pad
		and mousePos.Y <= rectPos.Y + rectSize.Y + pad
end

local function autoHideIsPointerNear()
	if not af.MouseEnabled then
		return false
	end
	if not aw.UIElements or not aw.UIElements.Main or not aw.UIElements.Main.Parent then
		return false
	end
	if aw.Closed or aw.Destroyed or not aw.UIElements.Main.Visible then
		return false
	end
	if not r or not r.Parent or not az or not az.Parent then
		return false
	end

	local ok, mousePos = pcall(function()
		return af:GetMouseLocation()
	end)
	if not ok or typeof(mousePos) ~= "Vector2" then
		return false
	end

	if autoHidePointerInRect(mousePos, r.AbsolutePosition, r.AbsoluteSize, autoHide.HoverPad) then
		return true
	end
	return autoHidePointerInRect(mousePos, az.AbsolutePosition, az.AbsoluteSize, 10)
end

local function autoHideShow()
	autoHideLastActive = os.clock()
	if not autoHideHidden then
		return
	end
	autoHideHidden = false
	ap(r, autoHide.FadeTime, {ImageTransparency = autoHide.ShownTransparency}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
	ap(az.ImageLabel, autoHide.FadeTime, {ImageTransparency = autoHide.ShownTransparency}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end

local function autoHideHide()
	if autoHideHidden then
		return
	end
	autoHideHidden = true
	ap(r, autoHide.FadeTime, {ImageTransparency = 1}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
	ap(az.ImageLabel, autoHide.FadeTime, {ImageTransparency = 1}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end

local function autoHideEnsureLoop()
	if autoHideLoopRunning then
		return
	end
	autoHideLoopRunning = true
	task.spawn(function()
		while autoHideLoopRunning do
			task.wait(0.12)
			if aw.Destroyed or not aw.UIElements or not aw.UIElements.Main or not aw.UIElements.Main.Parent then
				autoHideLoopRunning = false
				break
			end

			if aw.Closed then
				autoHideHovering = false
				autoHideBusy = false
			else
				autoHideHovering = autoHideIsPointerNear()
				if autoHideHovering or autoHideBusy then
					autoHideLastActive = os.clock()
					if autoHideHidden then
						autoHideShow()
					end
				elseif not autoHideHidden and (os.clock() - autoHideLastActive) >= autoHide.IdleDelay then
					autoHideHide()
				end
			end
		end
	end)
end

local function autoHideOnOpen()
	autoHideHidden = false
	autoHideHovering = false
	autoHideBusy = false
	autoHideLastActive = os.clock()
	autoHideEnsureLoop()
end

local function autoHideOnClose()
	autoHideHidden = true
	autoHideHovering = false
	autoHideBusy = false
end

-- 悬停在拖拽条 / 缩放手柄附近时立即显示
an.AddSignal(r.MouseEnter, function()
	autoHideShow()
end)
an.AddSignal(r.Frame.MouseEnter, function()
	autoHideShow()
end)
an.AddSignal(az.MouseEnter, function()
	autoHideShow()
end)

-- 拖动 / 缩放期间保持显示
an.AddSignal(r.Frame.InputBegan, function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		autoHideBusy = true
		autoHideShow()
	end
end)
an.AddSignal(az.InputBegan, function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		autoHideBusy = true
		autoHideShow()
	end
end)
an.AddSignal(af.InputEnded, function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		if autoHideBusy then
			autoHideBusy = false
			autoHideLastActive = os.clock()
		end
	end
end)

-- 点击窗口任意位置时显示
an.AddSignal(af.InputBegan, function(input)
	if input.UserInputType ~= Enum.UserInputType.MouseButton1
		and input.UserInputType ~= Enum.UserInputType.Touch then
		return
	end
	local clickPos = input.Position
	task.defer(function()
		if aw.Destroyed or aw.Closed or not aw.UIElements or not aw.UIElements.Main or not aw.UIElements.Main.Parent then
			return
		end
		local winPos = aw.UIElements.Main.AbsolutePosition
		local winSize = aw.UIElements.Main.AbsoluteSize
		local inside = autoHidePointerInRect(clickPos, winPos, winSize, 0)
		if not inside then
			-- 兼容不同 GUI inset 下的坐标偏差
			inside = autoHidePointerInRect(Vector2.new(clickPos.X, clickPos.Y - 36), winPos, winSize, 0)
				or autoHidePointerInRect(Vector2.new(clickPos.X, clickPos.Y + 36), winPos, winSize, 0)
		end
		if inside then
			autoHideShow()
		end
	end)
end)

local z=an.Drag(
aw.UIElements.Main,
{aw.UIElements.Main.Main.Topbar,r.Frame},
function(z,A)
if not aw.Closed then
if z and A==r.Frame then
ap(r,0.1,{ImageTransparency=0.35}):Play()
else
ap(r,0.2,{ImageTransparency=0.8}):Play()
end
aw.Position=aw.UIElements.Main.Position
aw.Dragging=z
end
end
)

if not h and aw.Background and typeof(aw.Background)=="table"then
local A=ao"UIGradient"
for B,C in next,aw.Background do
A[B]=C
end

aw.UIElements.BackgroundGradient=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
Parent=aw.UIElements.Main.Background,
ImageTransparency=aw.Transparent and av.WindUI.TransparencyValue or 0,
},{
A,
})
end














aw.OpenButtonMain=a.load'A'.New(aw)

task.spawn(function()
if aw.Icon then
local A=ao("Frame",{
Size=UDim2.new(0,22,0,22),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Left,
})

v=an.Image(
aw.Icon,
aw.Title,
aw.IconRadius,
aw.Folder,
"Window",
true,
aw.IconThemed,
"WindowTopbarIcon"
)
v.Parent=A
v.Size=UDim2.new(0,aw.IconSize,0,aw.IconSize)
v.Position=UDim2.new(0.5,0,0.5,0)
v.AnchorPoint=Vector2.new(0.5,0.5)

aw.OpenButtonMain:SetIcon(aw.Icon)











else
aw.OpenButtonMain:SetIcon(aw.Icon)

end
end)

function aw.SetToggleKey(A,B)
aw.ToggleKey=B
end

function aw.SetTitle(A,B)
aw.Title=B
x.Text=B
end

function aw.SetAuthor(A,B)
aw.Author=B
if not u then
u=createAuthor(aw.Author)
end

u.Text=B
end

function aw.SetSize(A,B)
if typeof(B)=="UDim2"then
aw.Size=B

ap(aw.UIElements.Main,0.08,{Size=B},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

local function cancelBackgroundTweens()
local list=aw.__bgTweens
if not list then
return
end
for _,tween in ipairs(list)do
pcall(function()
tween:Cancel()
end)
end
aw.__bgTweens={}
end

local function playBackgroundTween(object,props)
aw.__bgTweens=aw.__bgTweens or{}
local tween=an.Tween(object,0.45,props,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
table.insert(aw.__bgTweens,tween)
tween:Play()
return tween
end

function aw.SetBackgroundImage(self,url,brightness)
if type(self)=="string"then
url=self
end
if type(url)~="string"then
return aw
end
if tonumber(brightness)then
aw.__manualBrightness=math.clamp(tonumber(brightness),0,1)
end

local background=aw.UIElements and aw.UIElements.Main and aw.UIElements.Main.Background
if not background then
return aw
end

if url~=""and aw.BackgroundImage==url then
return aw
end

-- 每次换图递增 token：连点时只有最后一次的收尾会生效，
-- 旧回调不会再把新图清掉（原来"一直换图把背景卡没"就是这里没有防抖）。
aw.__bgToken=(aw.__bgToken or 0)+1
local token=aw.__bgToken
cancelBackgroundTweens()

local targetTransparency=math.clamp(tonumber(aw.BackgroundImageTransparency)or 0,0,1)
local main=background:FindFirstChild("ImageLabel")
if main and not main:IsA"ImageLabel"then
main=nil
end

if url==""then
aw.BackgroundImage=""
aw.__backgroundCleared=true
local staleOverlay=background:FindFirstChild("ImageLabelNext")
if staleOverlay then
staleOverlay.ImageTransparency=1
end
if main then
playBackgroundTween(main,{ImageTransparency=1})
task.delay(0.34,function()
if token~=aw.__bgToken or aw.Destroyed then
return
end
if main.Parent then
main.Image=""
main.ImageTransparency=1
end
if aw.ApplyForegroundContrast then
aw:ApplyForegroundContrast(nil,false)
end
end)
elseif i and i:IsA"ImageLabel"then
i.Image=""
i.ImageTransparency=1
if aw.ApplyForegroundContrast then
aw:ApplyForegroundContrast(nil,false)
end
end
return aw
end

aw.BackgroundImage=url
aw.__backgroundCleared=false

if not main then
if i and i:IsA"ImageLabel"then
i.Image=url
end
aw:RefreshBackgroundContrast()
return aw
end

-- 复用同一张 overlay 做交叉淡入，不再每次 Clone 一张新的
local overlay=background:FindFirstChild("ImageLabelNext")
if not overlay then
overlay=main:Clone()
overlay.Name="ImageLabelNext"
overlay.Parent=background
end
overlay.Image=url
overlay.ImageTransparency=1
overlay.ZIndex=main.ZIndex
overlay.Visible=true

playBackgroundTween(overlay,{ImageTransparency=targetTransparency})
playBackgroundTween(main,{ImageTransparency=1})

task.delay(0.5,function()
if token~=aw.__bgToken or aw.Destroyed then
return
end
if main.Parent then
main.Image=url
main.ImageTransparency=math.clamp(tonumber(aw.BackgroundImageTransparency)or targetTransparency,0,1)
end
if overlay.Parent then
overlay.ImageTransparency=1
end
aw:RefreshBackgroundContrast()
end)

return aw
end

function aw.SetBackgroundImageTransparency(A,B)
local val = typeof(A) == "number" and A or (tonumber(B) or 0)
local targetVal = math.clamp(val, 0, 1)
aw.BackgroundImageTransparency = targetVal
if aw.__backgroundCleared then
-- 背景已经被关掉：这里只记数值，不要再把图调出来
if i and i:IsA"ImageLabel" then
i.ImageTransparency = 1
end
local hiddenOverlay=aw.UIElements and aw.UIElements.Main and aw.UIElements.Main.Background and aw.UIElements.Main.Background:FindFirstChild("ImageLabelNext")
if hiddenOverlay then
hiddenOverlay.ImageTransparency = 1
end
if aw.RefreshBackgroundContrast then
aw:RefreshBackgroundContrast()
end
return
end
if i and i:IsA"ImageLabel" then
ap(i, 0.25, {ImageTransparency = targetVal}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
local overlayImage=aw.UIElements and aw.UIElements.Main and aw.UIElements.Main.Background and aw.UIElements.Main.Background:FindFirstChild("ImageLabelNext")
if overlayImage then
ap(overlayImage, 0.25, {ImageTransparency = targetVal}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
if aw.RefreshBackgroundContrast then
aw:RefreshBackgroundContrast()
end
end

function aw.SetBackgroundTransparency(A,B)
local val = typeof(A) == "number" and A or (tonumber(B) or 0)
local targetVal = math.clamp(val, 0, 0.85)
av.WindUI.TransparencyValue = targetVal
aw.Transparent = (targetVal > 0)
av.WindUI.Transparent = (targetVal > 0)
if aw.UIElements and aw.UIElements.Main and aw.UIElements.Main.Background then
ap(aw.UIElements.Main.Background, 0.25, {ImageTransparency = targetVal}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
if aw.UIElements and aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient, 0.25, {ImageTransparency = targetVal}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
end
end

local A
local B
an.Icon"minimize"
an.Icon"maximize"

aw:CreateTopbarButton(
"Fullscreen",
aw.Topbar.ButtonsType=="Mac"and"rbxassetid://127426072704909"or"maximize",
function()
aw:ToggleFullscreen()
end,
(aw.Topbar.ButtonsType=="Default"and 998 or 999),
true,
Color3.fromHex"#60C762",
aw.Topbar.ButtonsType=="Mac"and 9 or nil
)

local function SetSize(C)
ap(aw.UIElements.Main,0.45,{
Size=not aw.IsFullscreen and B or UDim2.new(
0,
(av.WindUI.ScreenGui.AbsoluteSize.X-20)/av.WindUI.UIScale,
0,
(av.WindUI.ScreenGui.AbsoluteSize.Y-20-52)/av.WindUI.UIScale
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ap(
aw.UIElements.Main,
0.45,
{Position=not aw.IsFullscreen and A or UDim2.new(0.5,0,0.5,26)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end

function aw.ToggleFullscreen(C)
local F=aw.IsFullscreen

z:Set(F)

if not F then
A=aw.UIElements.Main.Position
B=aw.UIElements.Main.Size

aw.CanResize=false
else
if aw.Resizable then
aw.CanResize=true
end
end

aw.IsFullscreen=not F

SetSize(true)
end

an.AddSignal(av.WindUI.ScreenGui:GetPropertyChangedSignal"AbsoluteSize",function()
if aw.IsFullscreen then
SetSize()
end
end)

aw:CreateTopbarButton("Minimize","minus",function()
if aw.Close then
aw:Close()
end






















end,(aw.Topbar.ButtonsType=="Default"and 997 or 998),nil,Color3.fromHex"#F4C948")

function aw.OnOpen(C,F)
aw.OnOpenCallback=F
end
function aw.OnClose(C,F)
aw.OnCloseCallback=F
end
function aw.OnDestroy(C,F)
aw.OnDestroyCallback=F
end

if av.WindUI.UseAcrylic then
aw.AcrylicPaint.AddParent(aw.UIElements.Main)
end

function aw.SetIconSize(C,F)
local G
if typeof(F)=="number"then
G=UDim2.new(0,F,0,F)
aw.IconSize=F
elseif typeof(F)=="UDim2"then
G=F
aw.IconSize=F.X.Offset
end

if v then
v.Size=G
end
end

function aw.Open(C)
if aw.Destroyed then
return
end
task.spawn(function()
if aw.OnOpenCallback then
task.spawn(function()
an.SafeCallback(aw.OnOpenCallback)
end)
end

task.wait(0.06)
aw.Closed=false
if aw.UpdateBadge then
aw:UpdateBadge()
end
if aw.UpdateBottomSearch then
aw:UpdateBottomSearch()
end
autoHideOnOpen()

aw.UIElements.Main.Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,100)

ap(aw.UIElements.Main,0.8,{

Size=aw.Size,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient,0.2,{
ImageTransparency=0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

aw.UIElements.Main.Background.ImageTransparency=1
local safeTrans = aw.Transparent and math.clamp(av.WindUI.TransparencyValue or 0.15, 0, 0.85) or 0
ap(aw.UIElements.Main.Background,0.4,{
ImageTransparency=safeTrans,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

if i then
if i:IsA"VideoFrame"then
i.Visible=true
else
ap(i,0.2,{
ImageTransparency=aw.BackgroundImageTransparency,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

if aw.OpenButtonMain and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(false)
end









ap(
b,
0.25,
{ImageTransparency=aw.ShadowTransparency},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()




ap(
r,
0.45,
{Size=UDim2.new(0,aw.DragFrameSize,0,4),ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
z:Set(true)

if aw.Resizable then
ap(
az.ImageLabel,
0.45,
{ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
aw.CanResize=true
end

aw.CanDropdown=true
aw.UIElements.Main.Visible=true



aw.UIElements.Main:WaitForChild"Main".Visible=true

av.WindUI:ToggleAcrylic(true)

end)
end
function aw.Close(C)
if aw.Destroyed then
return
end

local F={}

if aw.OnCloseCallback then
task.spawn(function()
an.SafeCallback(aw.OnCloseCallback)
end)
end

av.WindUI:ToggleAcrylic(false)

if aw.UIElements.Main and aw.UIElements.Main:WaitForChild"Main"then
aw.UIElements.Main.Main.Visible=false
end

aw.CanDropdown=false
aw.Closed=true
if aw.UpdateBadge then
aw:UpdateBadge()
end
if aw.__bottomSearchOpen and aw.__bottomSearcher then
local searcher=aw.__bottomSearcher
aw.__bottomSearcher=nil
aw.__bottomSearchOpen=false
pcall(function()
searcher:Close(true)
end)
end
if aw.UpdateBottomSearch then
aw:UpdateBottomSearch()
end
autoHideOnClose()

ap(aw.UIElements.Main,0.9,{

Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient,0.2,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end

ap(aw.UIElements.Main.Background,0.3,{

ImageTransparency=1,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut):Play()








if i then
if i:IsA"VideoFrame"then
i.Visible=false
else
ap(i,0.3,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
ap(b,0.25,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()




ap(
r,
0.3,
{Size=UDim2.new(0,0,0,4),ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.InOut
):Play()
ap(
az.ImageLabel,
0.3,
{ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
z:Set(false)
aw.CanResize=false

task.spawn(function()
task.wait(0.4)

if not aw.Closed then
return
end

aw.UIElements.Main.Visible=false

if aw.OpenButtonMain and not aw.Destroyed and not aw.IsPC and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(true)
end
end)

function F.Destroy(G)
task.spawn(function()
if aw.OnDestroyCallback then
task.spawn(function()
an.SafeCallback(aw.OnDestroyCallback)
end)
end

if aw.AcrylicPaint and aw.AcrylicPaint.Model then
aw.AcrylicPaint.Model:Destroy()
end

aw.Destroyed=true

task.wait(0.4)

av.WindUI.ScreenGui:Destroy()
av.WindUI.NotificationGui:Destroy()
av.WindUI.DropdownGui:Destroy()
av.WindUI.TooltipGui:Destroy()

an.DisconnectAll()

return
end)
end

return F
end
function aw.Destroy(C)
if aw.BottomSearchBar then
aw.BottomSearchEnabled=false
aw.BottomSearchBar.Visible=false
end
return aw:Close():Destroy()
end
function aw.Toggle(C)
if aw.Closed then
aw:Open()
else
aw:Close()
end
end

function aw.ToggleTransparency(C,F)
aw.Transparent=F
av.WindUI.Transparent=F
local safeTrans = math.clamp(av.WindUI.TransparencyValue or 0.15, 0, 0.85)
aw.UIElements.Main.Background.ImageTransparency=F and safeTrans or 0
end

function aw.LockAll(C)
for F,G in next,aw.AllElements do
if G.Lock then
G:Lock()
end
end
end
function aw.UnlockAll(C)
for F,G in next,aw.AllElements do
if G.Unlock then
G:Unlock()
end
end
end
function aw.GetLocked(C)
local F={}

for G,H in next,aw.AllElements do
if H.Locked then
table.insert(F,H)
end
end

return F
end
function aw.GetUnlocked(C)
local F={}

for G,H in next,aw.AllElements do
if H.Locked==false then
table.insert(F,H)
end
end

return F
end

function aw.GetUIScale(C,F)
return av.WindUI.UIScale
end

function aw.SetUIScale(C,F,G)
if typeof(F)~="number"then
return aw
end
F=math.clamp(F,0.05,3)
local H=tonumber(G)or 0.35
av.WindUI.UIScale=F
aw.__uiScaleToken=(aw.__uiScaleToken or 0)+1
local J=aw.__uiScaleToken
if av.WindUI.UIScaleObj then
ap(av.WindUI.UIScaleObj,H,{Scale=F},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
task.delay(H+0.05,function()
if J~=(aw.__uiScaleToken or 0)or aw.Destroyed then
return
end
if aw.RefreshTopbarLayout then
aw:RefreshTopbarLayout(true)
end
end)
return aw
end

function aw.SetToTheCenter(C)
ap(
aw.UIElements.Main,
0.45,
{Position=UDim2.new(0.5,0,0.5,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
return aw
end

function aw.SetCurrentConfig(C,F)
aw.CurrentConfig=F
end

do
local C=40
local F=al.ViewportSize
local G=Vector2.new(aw.Size.X.Offset,aw.Size.Y.Offset)

if not aw.IsFullscreen and aw.AutoScale then
local H=F.X-(C*2)
local J=F.Y-(C*2)

local L=H/G.X
local M=J/G.Y

local N=math.min(L,M)

local O=0.3
local P=1.0

local Q=math.clamp(N,O,P)

local R=aw:GetUIScale()or 1
local S=0.05

if math.abs(Q-R)>S then
aw:SetUIScale(Q)
end
end
end

if aw.OpenButtonMain and aw.OpenButtonMain.Button then
an.AddSignal(aw.OpenButtonMain.Button.TextButton.MouseButton1Click,function()


aw:Open()
end)
end

an.AddSignal(af.InputBegan,function(C,F)
if F then
return
end

if aw.ToggleKey then
if C.KeyCode==aw.ToggleKey then
aw:Toggle()
end
end
end)

task.spawn(function()

aw:Open()
end)

function aw.EditOpenButton(C,F)
return aw.OpenButtonMain:Edit(F)
end

if aw.OpenButton and typeof(aw.OpenButton)=="table"then
aw:EditOpenButton(aw.OpenButton)
end

local C=a.load'aa'
local F=a.load'ab'
local G=C.Init(aw,av.WindUI,av.WindUI.TooltipGui)
G:OnChange(function(H)
aw.CurrentTab=H
end)

aw.TabModule=G

-- ===== 顶栏「返回 / 回去」：tab 历史 =====
do
	local tabs=aw.TabModule
	if tabs and navBack and navForward then
		local history={}
		local pos=0
		local suppress=false

		local function render()
			local canBack=pos>1
			local canForward=pos>0 and pos<#history

			if navBackIcon then
				ap(navBackIcon,0.2,{ImageTransparency=canBack and 0.12 or 0.75}):Play()
			end
			if navForwardIcon then
				ap(navForwardIcon,0.2,{ImageTransparency=canForward and 0.12 or 0.75}):Play()
			end

			navBack.Active=canBack
			navForward.Active=canForward
		end

		local function push(index)
			if suppress or not index then
				return
			end
			if history[pos]==index then
				return
			end

			for i=#history,pos+1,-1 do
				history[i]=nil
			end

			table.insert(history,index)
			pos=#history
			render()
		end

		local originalSelectTab=tabs.SelectTab
		tabs.SelectTab=function(self,index,...)
			local result=originalSelectTab(self,index,...)
			push(tabs.SelectedTab)
			return result
		end

		an.AddSignal(navBack.MouseButton1Click,function()
			if pos<=1 then
				return
			end
			pos=pos-1
			suppress=true
			tabs:SelectTab(history[pos])
			suppress=false
			render()
		end)

		an.AddSignal(navForward.MouseButton1Click,function()
			if pos>=#history then
				return
			end
			pos=pos+1
			suppress=true
			tabs:SelectTab(history[pos])
			suppress=false
			render()
		end)

		render()
	end
end

-- ===== 背景亮度检测 / 前景对比度自适应 =====
-- 背景图过亮时，顶栏标题、作者、导航图标和左侧 tab 文字会自动切成深色，
-- 背景图换掉后重新检测并平滑过渡回主题色。
do
local AssetService=game:GetService"AssetService"
local brightnessCache={}

-- 这些壁纸的亮度是离线按图片算好的（0~1，越大越亮），
-- 执行器里 EditableImage 读不了像素时直接查表，不再每次都去尝试并刷警告。
-- 新增壁纸可以用 Window:RegisterBackgroundBrightness(id, 亮度) 补一条。
local bakedBrightness={
["126187681281709"]=0.448,
["121716287852819"]=0.327,
["138732571258117"]=0.744,
["75450741691617"]=0.883,
["122552851407376"]=0.904,
["121875529748534"]=0.652,
}
local DarkTextColor=Color3.fromHex"#0B0B0F"
local LightTextColor=Color3.new(1,1,1)

local function normalizeAssetUrl(url)
if type(url)~="string"then
return nil
end
if url:match"^%d+$"then
return"rbxassetid://"..url
end
if url:match"^rbxassetid://%d+"then
return url
end
return nil
end

-- 用 EditableImage 读像素算平均亮度；拿不到（无权限/非 asset id/执行器不支持）就返回 nil，
-- 这种情况可以手动 Window:SetBackgroundBrightness(0~1) 兜底。
local function readImageLuminance(url)
local assetUrl=normalizeAssetUrl(url)
if not assetUrl then
return nil
end
local cached=brightnessCache[assetUrl]
if cached~=nil then
return cached or nil
end
local numericId=assetUrl:match"rbxassetid://(%d+)"
if numericId and bakedBrightness[numericId]then
brightnessCache[assetUrl]=bakedBrightness[numericId]
return bakedBrightness[numericId]
end
local ok,value=pcall(function()
if not AssetService or not AssetService.CreateEditableImageAsync then
return nil
end
if not Content or not Content.fromUri then
return nil
end
local image=AssetService:CreateEditableImageAsync(Content.fromUri(assetUrl))
if not image then
return nil
end
local size=image.Size
if not size or size.X<=0 or size.Y<=0 then
image:Destroy()
return nil
end
local readW=math.min(size.X,192)
local readH=math.min(size.Y,192)
local origin=Vector2.new(math.floor((size.X-readW)/2),math.floor((size.Y-readH)/2))
local pixels=image:ReadPixels(origin,Vector2.new(readW,readH))
image:Destroy()
if not pixels then
return nil
end
local total,count=0,0
local step=math.max(1,math.floor((readW*readH)/1600))
for index=0,(readW*readH)-1,step do
local base=index*4
local r=buffer.readu8(pixels,base)
local g=buffer.readu8(pixels,base+1)
local b=buffer.readu8(pixels,base+2)
local a=buffer.readu8(pixels,base+3)
if a>16 then
total=total+(0.299*r+0.587*g+0.114*b)/255
count=count+1
end
end
if count<=0 then
return nil
end
return total/count
end)
if not ok or value==nil then
brightnessCache[assetUrl]=false
if aw.DebugContrast and not aw.__contrastWarned then
aw.__contrastWarned=true
warn("[WindUI] 这张背景图没登记亮度（EditableImage 不可用）；可用 Window:RegisterBackgroundBrightness(id, 0~1) 指定")
end
return nil
end
brightnessCache[assetUrl]=value
return value
end

local function themeColorFor(property)
local value=an.GetThemeProperty(property=="TextColor3"and"Text"or"Icon",an.Theme)
if typeof(value)=="Color3"then
return value
end
if typeof(value)=="table"and value.Color then
return an.GetAverageColor(value)
end
return nil
end

local function collectContrastTargets()
local targets={}
local function add(object,property)
if object and object.Parent then
table.insert(targets,{object,property})
end
end
add(x,"TextColor3")
add(u,"TextColor3")
if sidebarIcon then
add(sidebarIcon:FindFirstChildOfClass("ImageLabel",true),"ImageColor3")
end
add(navBackIcon,"ImageColor3")
add(navForwardIcon,"ImageColor3")
local tabs=aw.TabModule and aw.TabModule.Tabs
if tabs then
for _,tab in pairs(tabs)do
local ui=tab.UIElements
if ui then
local frame=ui.Main and ui.Main.Frame
add(frame and frame:FindFirstChild("TextLabel"),"TextColor3")
local icon=ui.Icon
if icon then
add(icon:FindFirstChildOfClass("ImageLabel",true)or icon.ImageLabel,"ImageColor3")
end
end
end
end
return targets
end

local function resolveThemeValue(value,fallbackProperty)
if typeof(value)=="Color3"then
return value
end
if typeof(value)=="string"then
local resolved=an.GetThemeProperty(value,an.Theme)
if typeof(resolved)=="Color3"then
return resolved
end
if typeof(resolved)=="table"and resolved.Color then
return an.GetAverageColor(resolved)
end
end
return themeColorFor(fallbackProperty)
end

function aw.ApplyForegroundContrast(self,kind,instant)
aw.__contrastKind=kind
aw.__contrastThemeBackup=aw.__contrastThemeBackup or{}
for _,entry in ipairs(collectContrastTargets())do
local object,property=entry[1],entry[2]
local target
if kind=="dark"then
target=DarkTextColor
elseif kind=="light"then
target=LightTextColor
end

-- 这些对象身上挂着 ThemeTag：tab 点击/主题切换时主题引擎会把颜色写回主题色，
-- 所以把"生效颜色"也写进主题条目里，保证之后的重绘仍然是当前对比度颜色。
local themeEntry=an.Objects[object]
if themeEntry then
local backup=aw.__contrastThemeBackup[object]
if not backup or backup.property~=property then
backup={property=property,value=themeEntry.Properties[property]}
aw.__contrastThemeBackup[object]=backup
end
if kind==nil then
if backup.value~=nil then
themeEntry.Properties[property]=backup.value
end
target=target or resolveThemeValue(backup.value,property)
else
themeEntry.Properties[property]=target
end
elseif kind==nil then
local backup=aw.__contrastThemeBackup[object]
target=target or resolveThemeValue(backup and backup.value,property)
end

if target and object[property]~=target then
if instant then
object[property]=target
else
local transition=aw.ContrastTransition or{}
an.Tween(object,tonumber(transition.Duration)or 0.45,{[property]=target},transition.Easing or Enum.EasingStyle.Quint,transition.Direction or Enum.EasingDirection.Out):Play()
end
end
end
return aw
end

function aw.RefreshBackgroundContrast(self,instant)
if aw.Destroyed or aw.AutoContrast==false then
return aw
end
local url=aw.BackgroundImage
if not url and i and i:IsA"ImageLabel"then
url=i.Image
end
task.spawn(function()
local luminance=aw.__manualBrightness
if aw.__backgroundCleared then
luminance=nil
end
if luminance==nil and not aw.__backgroundCleared then
luminance=readImageLuminance(url)
end
if luminance==nil then
if aw.Destroyed then
return
end
-- 没背景或读不到亮度：回到主题色，不然换主题后会一直停在强制深色
aw:ApplyForegroundContrast(nil,instant==true)
return
end
aw.BackgroundLuminance=luminance
local transparency=math.clamp(tonumber(aw.BackgroundImageTransparency)or 0,0,1)
local themeBackground=an.GetThemeProperty("Background",an.Theme)
if typeof(themeBackground)=="Color3"and transparency>0 then
luminance=luminance*(1-transparency)+an.GetPerceivedBrightness(themeBackground)*transparency
end
if aw.Destroyed then
return
end
local thresholds=aw.ContrastThresholds or{}
local kind
if luminance>=(tonumber(thresholds.Dark)or 0.55)then
kind="dark"
elseif luminance<=(tonumber(thresholds.Light)or 0.42)then
kind="light"
end
aw:ApplyForegroundContrast(kind,instant==true)
end)
return aw
end

function aw.SetAutoContrast(self,enabled)
aw.AutoContrast=enabled~=false
if aw.AutoContrast then
aw:RefreshBackgroundContrast()
else
aw:ApplyForegroundContrast(nil,false)
end
return aw
end

function aw.RegisterBackgroundBrightness(self,url,value)
local assetUrl=normalizeAssetUrl(url)
local number=tonumber(value)
if not assetUrl or not number then
return aw
end
brightnessCache[assetUrl]=math.clamp(number,0,1)
return aw
end

function aw.SetBackgroundBrightness(self,value)
local number=tonumber(value)
aw.__manualBrightness=number and math.clamp(number,0,1)or nil
aw:RefreshBackgroundContrast()
return aw
end

aw.AutoContrast=true
aw.DebugContrast=false
aw.__contrastKind=nil
-- 前景换色的过渡参数（可运行时改：Window.ContrastTransition.Duration = 0.6）
aw.ContrastTransition={
Duration=0.45,
Easing=Enum.EasingStyle.Quint,
Direction=Enum.EasingDirection.Out,
}
aw.ContrastThresholds={
Dark=0.55,
Light=0.42,
}

-- 就算外部代码直接改 ImageLabel.Image（不走 SetBackgroundImage），也重新检测一次
if i and i:IsA"ImageLabel"then
an.AddSignal(i:GetPropertyChangedSignal"Image",function()
aw.BackgroundImage=i.Image
aw:RefreshBackgroundContrast()
end)
end

an:OnThemeChange(function()
if aw.Destroyed then
return
end
task.delay(0.65,function()
if not aw.Destroyed then
aw:RefreshBackgroundContrast()
end
end)
end)

task.defer(function()
aw.BackgroundImage=aw.BackgroundImage or(typeof(aw.Background)=="string"and aw.Background or nil)
task.wait(0.3)
if not aw.Destroyed then
aw:RefreshBackgroundContrast(true)
end
end)
end

function aw.Tab(H,J)
J.Parent=aw.UIElements.SideBar.Frame
local L=G.New(J,av.WindUI.UIScale)
if aw.__contrastKind then
task.defer(function()
aw:ApplyForegroundContrast(aw.__contrastKind,false)
end)
end
return L
end

function aw.SetSidebarMode(self,mode)
aw.SidebarCollapseMode=(mode=="Text" or mode=="Icon Only")and"Text"or"All"
end

function aw.SelectTab(H,J)
G:SelectTab(J)
end

function aw.Section(H,J)
return F.New(
J,
aw.UIElements.SideBar.Frame,
aw.Folder,
av.WindUI.UIScale,
aw
)
end

function aw.IsResizable(H,J)
aw.Resizable=J
aw.CanResize=J
end

function aw.SetPanelBackground(H,J)
if typeof(J)=="boolean"then
aw.HidePanelBackground=J

aw.UIElements.MainBar.Background.Visible=J

if G then
for L,M in next,G.Containers do
M.ScrollingFrame.UIPadding.PaddingTop=UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingLeft=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingRight=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingBottom=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
end
end
end
end

function aw.Divider(H)
local J=ao("Frame",{
Size=UDim2.new(1,0,0,1),
Position=UDim2.new(0.5,0,0,0),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
})
local L=ao("Frame",{
Parent=aw.UIElements.SideBar.Frame,

Size=UDim2.new(1,-7,0,5),
BackgroundTransparency=1,
},{
J,
})

return L
end

local H=a.load'o'
function aw.Dialog(J,L)
local M={
Title=L.Title or"Dialog",
Width=L.Width or 320,
Content=L.Content,
Buttons=L.Buttons or{},

TextPadding=14,
}
local N=H.Create(false,"Dialog",aw,av.WindUI,aw.UIElements.Main.Main)

N.UIElements.Main.Size=UDim2.new(0,M.Width,0,0)

local O=ao("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=N.UIElements.Main,
},{
ao("UIListLayout",{
FillDirection="Vertical",

Padding=UDim.new(0,N.UIPadding),
}),
})

local P=ao("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=O,
},{
ao("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,N.UIPadding),
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingTop=UDim.new(0,M.TextPadding/2),
PaddingLeft=UDim.new(0,M.TextPadding/2),
PaddingRight=UDim.new(0,M.TextPadding/2),
}),
})

local Q
if L.Icon then
Q=an.Image(
L.Icon,
M.Title..":"..L.Icon,
0,
aw,
"Dialog",
true,
L.IconThemed
)
Q.Size=UDim2.new(0,22,0,22)
Q.Parent=P
end

N.UIElements.UIListLayout=ao("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Vertical",
HorizontalAlignment="Left",
VerticalFlex="SpaceBetween",
Parent=N.UIElements.Main,
})

ao("UISizeConstraint",{
MinSize=Vector2.new(180,20),
MaxSize=Vector2.new(400,math.huge),
Parent=N.UIElements.Main,
})

N.UIElements.Title=ao("TextLabel",{
Text=M.Title,
TextSize=20,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextWrapped=true,
RichText=true,
Size=UDim2.new(1,Q and-26-N.UIPadding or 0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=P,
})
if M.Content then
ao("TextLabel",{
Text=M.Content,
TextSize=18,
TextTransparency=0.4,
TextWrapped=true,
RichText=true,
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=2,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=O,
},{
ao("UIPadding",{
PaddingLeft=UDim.new(0,M.TextPadding/2),
PaddingRight=UDim.new(0,M.TextPadding/2),
PaddingBottom=UDim.new(0,M.TextPadding/2),
}),
})
end

local R=ao("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Center",
HorizontalFlex="Fill",
})

local S=ao("Frame",{
Size=UDim2.new(1,0,0,36),
AutomaticSize="None",
BackgroundTransparency=1,
Parent=N.UIElements.Main,
LayoutOrder=4,
},{
R,






})

local T={}

for U,V in next,M.Buttons do
local W=
ar(V.Title,V.Icon,V.Callback,V.Variant,S,N,true)
table.insert(T,W)
W.Size=UDim2.new(1,0,1,0)
end





















































N:Open()

return N
end

local J=false

aw:CreateTopbarButton("Close","x",function()
if not J then
if not aw.IgnoreAlerts then
J=true

aw:Dialog{

Title="Close Window",
Content="Do you want to close this window? You will not be able to open it again.",
Buttons={
{
Title="Cancel",

Callback=function()
J=false
end,
Variant="Secondary",
},
{
Title="Close Window",

Callback=function()
J=false
aw:Destroy()
end,
Variant="Primary",
},
},
}
else
aw:Destroy()
end
end
end,(aw.Topbar.ButtonsType=="Default"and 999 or 997),nil,Color3.fromHex"#F4695F")

-- 顶栏排布用「当前真实缩放」，而不是目标缩放：
-- 缩放补间期间 UIScaleObj.Scale 逐帧变化，若按目标值换算设计尺寸，
-- 每帧算出的位置都会偏一点，顶栏就会一格一格地吸到错位（看起来像乱跳）。
local function GetTopbarLayoutScale()
local obj=av.WindUI and av.WindUI.UIScaleObj
local live=obj and typeof(obj)=="Instance"and obj:IsA("UIScale")and obj.Scale or nil
if not live or live<=0 then
live=av.WindUI and av.WindUI.UIScale or 1
end
if not live or live<=0 then
live=1
end
return live
end

-- 顶栏布局补间统一管理：同一元素只保留一个补间，
-- 即时排布（窗口拉伸/缩放跟随）前先取消旧补间，避免两套目标互相拉扯造成抖动。
local function PlayLayoutTween(key,obj,props,duration)
local store=aw.__topbarLayoutTweens
if not store then
store={}
aw.__topbarLayoutTweens=store
end
local prev=store[key]
if prev and prev.Cancel then
pcall(function()
prev:Cancel()
end)
end
local tw=ap(obj,duration or 0.3,props,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
store[key]=tw
tw:Play()
end

local function CancelLayoutTween(key)
local store=aw.__topbarLayoutTweens
if not store then
return
end
local tween=store[key]
if tween and tween.Cancel then
pcall(function()
tween:Cancel()
end)
end
store[key]=nil
end

local function CancelLayoutTweens()
local store=aw.__topbarLayoutTweens
if not store then
return
end
for _,tw in next,store do
if tw and tw.Cancel then
pcall(function()
tw:Cancel()
end)
end
end
end

local function updateTopbarCenter(animate)
pcall(function()
local topbar=aw.UIElements.Main.Main.Topbar
local right=topbar.Right
local center=topbar.Center
local dock=topbar:FindFirstChild("TitleDock")
if not center.Visible then
-- 没有显示标签时不用算中间区域，省掉每帧的重排
return
end
if topbar.AbsoluteSize.X<=0 or topbar.AbsoluteSize.Y<=0 then
-- 窗口收起/尚未展开时顶栏尺寸为 0，此时不做任何计算，避免无效重排
return
end
local scale=GetTopbarLayoutScale()
if scale<=0 then
return
end

local isMac=aw.Topbar.ButtonsType~="Default"
local topbarW=topbar.AbsoluteSize.X/scale
local pad=topbar:FindFirstChildOfClass("UIPadding")
local padL=pad and pad.PaddingLeft.Offset or 0
local padR=pad and pad.PaddingRight.Offset or 0
local contentW=math.max(topbarW-padL-padR,0)
local dotsW=isMac and(right.AbsoluteSize.X/scale)or 0
local rightW=(not isMac)and(right.AbsoluteSize.X/scale)or 0
local dockW=dock and(dock.AbsoluteSize.X/scale)or 0
local btnW=(sidebarBtn and sidebarBtn.AbsoluteSize.X/scale)or 0
local leftX=isMac and(dotsW+aw.UIPadding-4)or 0
local leftFrame=topbar:FindFirstChild("Left")
local leftW=(leftFrame and leftFrame.AbsoluteSize.X/scale)or 0

local holderContentW=0
if center.Holder then
local holderLayout=center.Holder:FindFirstChildOfClass("UIListLayout")
if holderLayout then
holderContentW=holderLayout.AbsoluteContentSize.X
end
end

local targetPos
local targetSize

local navW=(navGroup and navGroup.AbsoluteSize.X/scale)or 0
local navLeft=aw.__navX or(contentW-rightW)
local navOnLeft=(aw.TopbarAlign~="Right"and aw.TopbarAlign~="RightTab")
local navEnabled=(aw.Topbar.NavButtons and navW>0)and true or false
local areaLeft
local areaRight
if navEnabled then
if navOnLeft then
areaLeft=navLeft+navW+8
areaRight=contentW-rightW-dockW-12
else
areaLeft=leftX+leftW+btnW+12
areaRight=navLeft-10
end
else
-- 没有导航按钮时 navX 指向侧栏按钮旁边，不能拿它当右边界，否则标签会被挤到标题上
areaLeft=leftX+leftW+btnW+12
areaRight=contentW-rightW-12
end
if areaRight<areaLeft then
areaLeft=leftX+btnW+10
areaRight=contentW-rightW-12
end

local holderW=math.max(center.Holder and center.Holder.AbsoluteSize.X or 0,holderContentW)/scale
if holderW<=0 then
holderW=120
end
local tagW=math.clamp(holderW,24,260)
tagW=math.min(tagW,math.max(areaRight-areaLeft,24))

-- 默认贴着标题放（优先右侧）；可用 Window:TagV2{Align="left"/"right"} 指定
local gap=12
local alignMode=aw.__tagAlign or"title"
local placed=false

if alignMode=="right"then
targetPos=UDim2.new(0,math.max(areaRight-tagW,areaLeft),0.5,0)
placed=true
elseif alignMode=="left"then
targetPos=UDim2.new(0,areaLeft,0.5,0)
placed=true
elseif dock then
local topbarAbsX=topbar.AbsolutePosition.X
local dockLeftAbs=(dock.AbsolutePosition.X-topbarAbsX)/scale
local dockRightAbs=dockLeftAbs+(dock.AbsoluteSize.X/scale)

-- dock 宽度偶尔比文字实际宽度慢一帧，直接取子项（标题/作者）的绝对边界更稳
local labelLeft=math.huge
local labelRight=0
for _,child in ipairs(dock:GetChildren())do
if child:IsA("GuiObject")and child.Visible then
local cl=(child.AbsolutePosition.X-topbarAbsX)/scale
local cr=cl+(child.AbsoluteSize.X/scale)
labelLeft=math.min(labelLeft,cl)
labelRight=math.max(labelRight,cr)
end
end
if x and x.Parent then
local xLeft=(x.AbsolutePosition.X-topbarAbsX)/scale
local boundsW=x.TextBounds and x.TextBounds.X or 0
labelRight=math.max(labelRight,xLeft+math.max(x.AbsoluteSize.X/scale,boundsW))
labelLeft=math.min(labelLeft,xLeft)
end
if u and u.Parent then
local uLeft=(u.AbsolutePosition.X-topbarAbsX)/scale
labelRight=math.max(labelRight,uLeft+(u.AbsoluteSize.X/scale))
labelLeft=math.min(labelLeft,uLeft)
end
if labelRight>0 then
dockRightAbs=math.max(dockRightAbs,labelRight)
dockLeftAbs=math.min(dockLeftAbs,labelLeft)
end

if dockW<=1 then
-- 标题还没量到宽度：先放左侧兜底，最多补一次重排；
-- 不能在这里 defer 自己，否则 dock 一直为 0 宽时会无限递归（卡死/黑屏）。
if not aw.__centerRetryPending then
aw.__centerRetryPending=true
task.defer(function()
aw.__centerRetryPending=false
if not aw.Destroyed then
updateTopbarCenter(false)
end
end)
end
targetPos=UDim2.new(0,areaLeft,0.5,0)
else
local dockRight=dockRightAbs+gap
local dockLeft=dockLeftAbs-gap-tagW
if dockRight+tagW<=areaRight then
targetPos=UDim2.new(0,dockRight,0.5,0)
elseif dockLeft>=areaLeft then
targetPos=UDim2.new(0,dockLeft,0.5,0)
else
targetPos=UDim2.new(0,math.clamp(dockLeft,areaLeft,math.max(areaRight-tagW,areaLeft)),0.5,0)
end

-- 兜底：和标题水平重叠就推到右侧，绝不压字
local tagLeft=targetPos.X.Offset
if tagLeft<dockRightAbs and(tagLeft+tagW)>dockLeftAbs then
local rightSide=contentW-rightW-12-tagW
if rightSide>=areaLeft then
targetPos=UDim2.new(0,rightSide,0.5,0)
end
end
end
placed=true
end

if not placed then
targetPos=UDim2.new(0,areaLeft,0.5,0)
end

targetSize=UDim2.new(0,tagW,0,30)

local centerDelta=math.abs(center.Position.X.Offset-targetPos.X.Offset)
if animate or centerDelta>=48 then
-- 位置跨度大（换对齐、标签增减）时滑过去，而不是瞬移
PlayLayoutTween("center",center,{Position=targetPos,Size=targetSize},0.28)
else
-- 只取消"中间标签"自己的补间；这里若取消全部，会把正在跑的
-- 标题/导航/侧栏位移补间一起掐掉，切换 Topbar Layout 时动画就卡在半路。
CancelLayoutTween("center")
center.Size=targetSize
center.Position=targetPos
end
end)
end

function aw.UpdateTopbarPosition(self,instant)
local topbar=aw.UIElements.Main.Main.Topbar
local right=topbar.Right
local dock=topbar:FindFirstChild("TitleDock")
local divider=topbar:FindFirstChild("NavDivider")
local scale=GetTopbarLayoutScale()
if scale<=0 or not dock or not sidebarBtn then
return
end

local isMac=aw.Topbar.ButtonsType~="Default"
local topbarW=topbar.AbsoluteSize.X/scale
local pad=topbar:FindFirstChildOfClass("UIPadding")
local padL=pad and pad.PaddingLeft.Offset or 0
local padR=pad and pad.PaddingRight.Offset or 0
local contentW=math.max(topbarW-padL-padR,0)
local dotsW=isMac and(right.AbsoluteSize.X/scale)or 0
local rightW=(not isMac)and(right.AbsoluteSize.X/scale)or 0
local navW=(navGroup and navGroup.AbsoluteSize.X/scale)or 0
local dockW=dock.AbsoluteSize.X/scale
local btnW=sidebarBtn.AbsoluteSize.X/scale

local leftX=isMac and(dotsW+aw.UIPadding-4)or 0
local sideX
local navX
local dockX
local divX
local divTransparency

local leftFrame=topbar:FindFirstChild("Left")
local leftW=(leftFrame and leftFrame.AbsoluteSize.X/scale)or 0
-- 侧栏按钮排在 Topbar.Left 内容的右边，避免和左侧自建按钮（如收起 tab 后的快捷按钮）叠在一起
local sideBase=leftX+leftW+6

if aw.TopbarAlign=="RightTab"then
sideX=contentW-rightW-btnW
divX=sideX-9
navX=divX-9-navW
dockX=contentW/2
divTransparency=0.7
elseif aw.TopbarAlign=="Right"then
sideX=sideBase
navX=contentW-rightW-navW-(rightW>0 and 8 or 0)
dockX=contentW/2
divX=sideX+btnW+3
divTransparency=1
else
sideX=sideBase
navX=sideX+btnW+6
dockX=sideX+btnW+14+dockW/2
divX=sideX+btnW+3
divTransparency=1
end

-- 标题位置：默认靠左（跟着侧栏按钮右边），可用 Topbar.TitleAlign = "center"/"right" 改
local titleAlign=string.lower(tostring(aw.Topbar.TitleAlign or"left"))
local titleLeftBase=sideX+btnW+14
if aw.TopbarAlign=="RightTab"then
titleLeftBase=leftX+leftW+10
elseif aw.Topbar.NavButtons and(navX+navW*0.5)<(contentW*0.5)and(navX+navW+14)>titleLeftBase then
-- 只有导航按钮在左边时，标题才排到它们后面：红黄绿 → 侧栏 → 返回/前进 → 标题 → Tag
titleLeftBase=navX+navW+14
end
if titleAlign=="center"then
dockX=contentW/2
elseif titleAlign=="right"then
dockX=contentW-rightW-12-dockW/2
else
dockX=titleLeftBase+dockW/2
end

local sideTarget=UDim2.new(0,sideX,0.5,0)
local navTarget=UDim2.new(0,navX,0.5,0)
local dockTarget=UDim2.new(0,dockX,0.5,0)
local divTarget=UDim2.new(0,divX,0.5,0)

if not aw.Topbar.NavButtons then
divTransparency=1
end

aw.__navX=navX

if instant then
CancelLayoutTweens()
sidebarBtn.Position=sideTarget
dock.Position=dockTarget
if navGroup then
navGroup.Position=navTarget
end
if divider then
divider.Position=divTarget
divider.BackgroundTransparency=divTransparency
end
else
PlayLayoutTween("sidebar",sidebarBtn,{Position=sideTarget})
PlayLayoutTween("dock",dock,{Position=dockTarget})
if navGroup then
PlayLayoutTween("nav",navGroup,{Position=navTarget})
end
if divider then
PlayLayoutTween("divider",divider,{Position=divTarget,BackgroundTransparency=divTransparency})
end
end
end

function aw.SetTopbarAlign(self,side,instant)
if side~="Right"and side~="RightTab"then
side="Left"
end
aw.TopbarAlign=side
aw:UpdateTopbarPosition(instant)
updateTopbarCenter(instant~=true)
end

-- 顶栏任何一侧尺寸变化都重排一次；窗口拉伸/全屏/开合时宽度是补间变化的，
-- 这里用即时排布逐帧跟随，元素就会贴着新的宽度平滑移动，而不是等动画结束再瞬移。
local function relayoutTopbar(instant)
if aw.Destroyed then
return
end
pcall(function()
aw:UpdateTopbarPosition(instant~=false)
updateTopbarCenter(instant==false)
end)
end

an.AddSignal(aw.UIElements.Main.Main.Topbar.Left:GetPropertyChangedSignal"AbsoluteSize",function()
relayoutTopbar(true)
end)
an.AddSignal(aw.UIElements.Main.Main.Topbar.Right:GetPropertyChangedSignal"AbsoluteSize",function()
relayoutTopbar(true)
end)
an.AddSignal(aw.UIElements.Main.Main.Topbar:GetPropertyChangedSignal"AbsoluteSize",function()
relayoutTopbar(true)
end)

function aw.RefreshTopbarLayout(self,animate)
relayoutTopbar(animate~=true)
end

-- 缩放补间结束后结算一次：真正需要位移时用 0.3s 补间补到最终位置，不再硬切
if av.WindUI.UIScaleObj then
an.AddSignal(av.WindUI.UIScaleObj:GetPropertyChangedSignal"Scale",function()
aw.__topbarSettleToken=(aw.__topbarSettleToken or 0)+1
local K=aw.__topbarSettleToken
task.delay(0.12,function()
if K~=(aw.__topbarSettleToken or 0)or aw.Destroyed then
return
end
relayoutTopbar(false)
end)
end)
end

task.defer(function()
relayoutTopbar(true)
end)

-- Tag / Tag v2 的内容宽度变化时重排顶栏中间区域（Holder 宽度是派生值，不能当依据）
do
local centerCanvas=aw.UIElements.Main.Main.Topbar.Center
local holder=centerCanvas and centerCanvas:FindFirstChild("Holder")
local holderLayout=holder and holder:FindFirstChildOfClass("UIListLayout")
if holderLayout then
an.AddSignal(holderLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
updateTopbarCenter(true)
end)
end
end

-- 标题位置/宽度变化时（改标题、窗口缩放、顶栏对齐切换的补间过程中）标签要贴住标题，
-- 否则会停在旧位置压到标题文字上。
do
local topbar=aw.UIElements.Main.Main.Topbar
local dock=topbar:FindFirstChild("TitleDock")
if dock then
an.AddSignal(dock:GetPropertyChangedSignal"AbsolutePosition",function()
updateTopbarCenter()
end)
an.AddSignal(dock:GetPropertyChangedSignal"AbsoluteSize",function()
updateTopbarCenter()
-- 标题宽度变了要重算左对齐的位置，否则文本变长会往两边长
if aw.UpdateTopbarPosition then
aw:UpdateTopbarPosition(true)
end
end)
end
end

function aw.Tag(L,M)
local center=aw.UIElements.Main.Main.Topbar.Center
if center.Visible==false then
center.Visible=true
end
center.ZIndex=4
M.Window=aw
if aw.UpdateTopbarPosition then
aw:UpdateTopbarPosition(true)
end
local createdTag=at:New(M,center.Holder)
updateTopbarCenter(true)
-- 标题文字尺寸可能晚一帧才稳定，这里补一次定位，避免标签停在旧位置
task.delay(0.25,function()
if not aw.Destroyed then
updateTopbarCenter(false)
end
end)
return createdTag
end

function aw.TagV2(L,M)
M=M or{}

if M.Align then
local mode=string.lower(tostring(M.Align))
aw.__tagAlign=(mode=="left"or mode=="right")and mode or"title"
end

local accent=M.Color or Color3.fromRGB(255,77,77)
local textColor=M.TextColor or accent
local background=M.Background or Color3.fromRGB(10,10,12)

local pill=ao("Frame",{
Name="TagV2",
AutomaticSize="XY",
BackgroundColor3=background,
BackgroundTransparency=M.BackgroundTransparency or 0.05,
BorderSizePixel=0,
ZIndex=3,
},{
ao("UICorner",{
CornerRadius=UDim.new(1,0),
}),
ao("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,6),
SortOrder="LayoutOrder",
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,14),
PaddingTop=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
}),
})

if M.Icon then
local data=an.Icon(M.Icon)
if data then
local icon=ao("ImageLabel",{
Image=data[1],
ImageRectSize=data[2] and data[2].ImageRectSize or Vector2.new(0,0),
ImageRectOffset=data[2] and data[2].ImageRectPosition or Vector2.new(0,0),
BackgroundTransparency=1,
ImageColor3=accent,
Size=UDim2.new(0,M.IconSize or 14,0,M.IconSize or 14),
LayoutOrder=1,
})
icon.Parent=pill
end
end

local label=ao("TextLabel",{
BackgroundTransparency=1,
Text=tostring(M.Title or"Tag"),
TextSize=M.TextSize or 14,
TextColor3=textColor,
TextTransparency=M.TextTransparency or 0,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
AutomaticSize="XY",
LayoutOrder=2,
})
label.Parent=pill

if M.Parent then
pill.Parent=M.Parent
else
local center=aw.UIElements.Main.Main.Topbar.Center
center.Visible=true
center.ZIndex=4
if aw.UpdateTopbarPosition then
aw:UpdateTopbarPosition(true)
end
pill.Parent=center.Holder
updateTopbarCenter(true)
task.defer(function()
updateTopbarCenter(true)
end)
task.delay(0.25,function()
if not aw.Destroyed then
updateTopbarCenter(false)
end
end)
end

return pill
end

local L=av.WindUI.GenerateGUID()

local function startResizing(M)
if aw.CanResize then
isResizing=true
aA.Active=true
initialSize=aw.UIElements.Main.Size
initialInputPosition=M.Position


ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()

an.AddSignal(M.Changed,function()
if M.UserInputState==Enum.UserInputState.End then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end

av.WindUI.CurrentInput=nil

isResizing=false
aA.Active=false


ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)
end
end

an.AddSignal(az.InputBegan,function(M)
if
M.UserInputType==Enum.UserInputType.MouseButton1
or M.UserInputType==Enum.UserInputType.Touch
then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
av.WindUI.CurrentInput=L

if aw.CanResize then
startResizing(M)
end
end
end)

an.AddSignal(af.InputChanged,function(M)
if
M.UserInputType==Enum.UserInputType.MouseMovement
or M.UserInputType==Enum.UserInputType.Touch
then
if isResizing and aw.CanResize then
local N=M.Position-initialInputPosition
local O=UDim2.new(0,initialSize.X.Offset+N.X*2,0,initialSize.Y.Offset+N.Y*2)

O=UDim2.new(
O.X.Scale,
math.clamp(O.X.Offset,aw.MinSize.X,aw.MaxSize.X),
O.Y.Scale,
math.clamp(O.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)

ap(aw.UIElements.Main,0.08,{
Size=O,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()

aw.Size=O
end
end
end)

an.AddSignal(az.MouseEnter,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
if not isResizing then
ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()
end
end)
an.AddSignal(az.MouseLeave,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
if not isResizing then
ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)



local M=0
local N=0.4
local O
local P=0

function onDoubleClick()
aw:SetToTheCenter()
end

an.AddSignal(r.Frame.MouseButton1Up,function()
local Q=tick()
local R=aw.Position

P=P+1

if P==1 then
M=Q
O=R

task.spawn(function()
task.wait(N)
if P==1 then
P=0
O=nil
end
end)
elseif P==2 then
if Q-M<=N and R==O then
onDoubleClick()
end

P=0
O=nil
M=0
else
P=1
M=Q
O=R
end
end)



if not aw.HideSearchBar then
local Q=a.load'ad'
local R=false

aw.SearchBarRadius=av.SearchBarRadius or(aw.NewElements and 12 or 10)

local S=aq("Search","search",aw.UIElements.SideBarContainer,true,aw.SearchBarRadius)
S.Size=UDim2.new(1,-aw.UIPadding/2,0,39)
S.Position=UDim2.new(0,aw.UIPadding/2,0,0)

function aw.SetSearchBarRadius(self,radius)
local r=tonumber(radius)or 10
aw.SearchBarRadius=r
if S and S:FindFirstChild("Frame")then
local scale=math.max(r/310,0.0001)
for _,obj in ipairs(S.Frame:GetChildren())do
if obj:IsA("ImageLabel")or obj:IsA("ImageButton")then
obj.SliceScale=scale
end
end
end
end

an.AddSignal(S.MouseButton1Click,function()
if R then
return
end

Q.new(aw.TabModule,aw.UIElements.Main,function()
R=false
if aw.Resizable then
aw.CanResize=true
end
ap(aB,0.22,{ImageTransparency=1}):Play()
task.delay(0.22,function()
if not R then
aB.Active=false
end
end)
end)
ap(aB,0.25,{ImageTransparency=0.65}):Play()
aB.Active=true

R=true
aw.CanResize=false
end)
end

--[[
	WindUI · Bottom Search Bar（面板内底部搜索条）
	左侧 tab 列表收回（ToggleSidebar / 点左上角 panel-left-close）后，
	在 UI 面板的底部中间浮现一条搜索框：

	  · 从面板底边往上展开，与窗口开/关同一套 Quint/Out 补间
	  · 点击打开 WindUI 自带搜索（出现在 UI 中间），
	    搜索期间底部条往下收起，搜索关闭后再浮回来
	  · 与左侧 tab 内的搜索框互不影响（独立实例）

	对外 API：
	  Window:SetBottomSearch(true/false)   -- 开关
	  Window:GetBottomSearch()             -- 读取状态
	  Window:OpenSearch()                  -- 手动打开内置搜索
]]
do
	local bs = {
		Height = 46,
		Bottom = 14,
		WidthScale = 0.66,
		ShowTime = 0.45,
		HideTime = 0.3,
		Easing = Enum.EasingStyle.Quint,
		Direction = Enum.EasingDirection.Out,
		SurfaceTransparency = 0,
	}

	aw.BottomSearchEnabled = false
	aw.BottomSearchBar = nil
	aw.__bottomSearchAnimToken = 0
	aw.__bottomSearchOpen = false
	aw.__bottomSearchShown = false
	aw.__bottomSearchBuild = "2026-12-08l"

	-- 侧栏是否收起：兼容 ToggleSidebar / Visible 隐藏 / 宽度归零
	local function isSideBarCollapsed()
		if aw.SideBarCollapsed == true then
			return true
		end

		if os.clock() < (aw.__sideBarAnimUntil or 0) then
			return false
		end

		local container = aw.UIElements and aw.UIElements.SideBarContainer
		if not container then
			return false
		end

		if container.Visible == false then
			return true
		end

		if container.Size.X.Offset <= 1 then
			return true
		end

		return false
	end

	local function bottomBarFullSize()
		return UDim2.new(bs.WidthScale, 0, 0, bs.Height)
	end

	local function bottomBarEmptySize()
		return UDim2.new(bs.WidthScale, 0, 0, 0)
	end

	-- 底部搜索条出现时给各 tab 的滚动区多留一点空间，避免挡住最后一排
	local function applyBottomInset(extra)
		local mainBar = aw.UIElements and aw.UIElements.MainBar
		if not mainBar then
			return
		end

		for _, child in ipairs(mainBar:GetChildren()) do
			if child:IsA("Frame")
				and child.Name ~= "TopFade"
				and child.Name ~= "BottomFade"
				and child.Name ~= "Background" then
				local scroll = child:IsA("ScrollingFrame") and child or child:FindFirstChildWhichIsA("ScrollingFrame", true)
				local pad = scroll and scroll:FindFirstChildOfClass("UIPadding")
				if pad then
					local base = scroll:GetAttribute("WindUIBaseBottomPad")
					if base == nil then
						base = pad.PaddingBottom.Offset
						scroll:SetAttribute("WindUIBaseBottomPad", base)
					end
					pad.PaddingBottom = UDim.new(0, base + (extra or 0))
				end
			end
		end
	end

	-- 显示 / 隐藏（动画或瞬切）
	function aw.SetBottomSearchVisible(self, visible, instant)
		local bar = aw.BottomSearchBar
		if not bar or not bar.Parent then
			return
		end

		aw.__bottomSearchAnimToken = aw.__bottomSearchAnimToken + 1
		local token = aw.__bottomSearchAnimToken

		local function stillMine()
			return token == aw.__bottomSearchAnimToken and aw.BottomSearchBar == bar and bar.Parent ~= nil
		end

		if visible then
			bar.Visible = true
			applyBottomInset(56)

			if instant then
				bar.Size = bottomBarFullSize()
				bar.GroupTransparency = 0
			else
				bar.Size = bottomBarEmptySize()
				bar.GroupTransparency = 1
				ap(bar, bs.ShowTime, {
					Size = bottomBarFullSize(),
					GroupTransparency = 0,
				}, bs.Easing, bs.Direction):Play()
			end
		else
			applyBottomInset(0)
			if instant then
				bar.Size = bottomBarEmptySize()
				bar.GroupTransparency = 1
				bar.Visible = false
			else
				ap(bar, bs.HideTime, {
					Size = bottomBarEmptySize(),
					GroupTransparency = 1,
				}, bs.Easing, bs.Direction):Play()

				task.delay(bs.HideTime + 0.05, function()
					if stillMine() then
						bar.Visible = false
					end
				end)
			end
		end
	end

	-- 跟着「tab 收回」和窗口状态刷新
	function aw.UpdateBottomSearch(self, instant)
		if aw.Destroyed then
			return
		end

		-- 搜索打开期间保持收起，等搜索关闭后再浮回来
		if aw.__bottomSearchOpen then
			if aw.__bottomSearchShown then
				aw.__bottomSearchShown = false
				aw:SetBottomSearchVisible(false, instant)
			end
			return
		end

		if not aw.BottomSearchEnabled then
			if aw.BottomSearchBar and aw.__bottomSearchShown then
				aw.__bottomSearchShown = false
				aw:SetBottomSearchVisible(false, instant)
			end
			return
		end

		if not aw.BottomSearchBar then
			aw:BuildBottomSearch()
		end

		local shouldShow = isSideBarCollapsed() and aw.Closed ~= true
		if aw.__bottomSearchShown == shouldShow then
			return
		end

		aw.__bottomSearchShown = shouldShow
		aw:SetBottomSearchVisible(shouldShow, instant)
	end

	-- 创建搜索条（挂在 UI 面板 MainBar 的底部中间）
	function aw.BuildBottomSearch(self)
		if aw.BottomSearchBar and aw.BottomSearchBar.Parent then
			return aw.BottomSearchBar
		end

		local panel = aw.UIElements and aw.UIElements.MainBar
		if not panel then
			return nil
		end

		local iconData = an.Icon("search") or an.Icon("magnifying-glass")
		local iconImage = iconData and iconData[1] or ""
		local iconRectSize = iconData and iconData[2] and iconData[2].ImageRectSize or Vector2.new(0, 0)
		local iconRectOffset = iconData and iconData[2] and iconData[2].ImageRectPosition or Vector2.new(0, 0)

		local bar = ao("CanvasGroup", {
			Name = "WindUIBottomSearch",
			Parent = panel,
			Size = bottomBarEmptySize(),
			Position = UDim2.new(0.5, 0, 1, -bs.Bottom),
			AnchorPoint = Vector2.new(0.5, 1),
			BackgroundTransparency = 1,
			GroupTransparency = 1,
			ClipsDescendants = true,
			Visible = false,
			ZIndex = 30,
			Active = false,
		}, {
			an.NewRoundFrame(bs.Height / 2, "Squircle", {
				Name = "Surface",
				Size = UDim2.new(1, 0, 1, 0),
				ThemeTag = {
					ImageColor3 = "WindowSearchBarBackground",
				},
				ImageTransparency = bs.SurfaceTransparency,
				ZIndex = 1,
			}, {
				an.NewRoundFrame(bs.Height / 2, "SquircleGlass", {
					Name = "Outline",
					Size = UDim2.new(1, 1, 1, 1),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					ThemeTag = {
						ImageColor3 = "White",
					},
					ImageTransparency = 0.92,
					ZIndex = 2,
				}),
				ao("ImageLabel", {
					Name = "Icon",
					Image = iconImage,
					ImageRectSize = iconRectSize,
					ImageRectOffset = iconRectOffset,
					BackgroundTransparency = 1,
					ThemeTag = {
						ImageColor3 = "Icon",
					},
					ImageTransparency = 0.25,
					Size = UDim2.new(0, 18, 0, 18),
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 18, 0.5, 0),
					ZIndex = 3,
				}),
				ao("TextLabel", {
					Name = "Placeholder",
					BackgroundTransparency = 1,
					Text = "Search...",
					TextSize = 17,
					TextXAlignment = "Left",
					TextYAlignment = "Center",
					TextTruncate = "AtEnd",
					ThemeTag = {
						TextColor3 = "Placeholder",
					},
					FontFace = Font.new(an.Font, Enum.FontWeight.Medium),
					Size = UDim2.new(1, -78, 1, 0),
					Position = UDim2.new(0, 46, 0, 0),
					ZIndex = 3,
				}),
				ao("TextButton", {
					Name = "Hitbox",
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					Text = "",
					AutoButtonColor = false,
					Active = true,
					ZIndex = 5,
				}),
			}),
		})

		aw.BottomSearchBar = bar

		local surface = bar:FindFirstChild("Surface")
		local hitbox = bar:FindFirstChild("Hitbox", true)

		-- 兜底：侧栏被任何方式收起/展开都跟着刷新
		local sideBar = aw.UIElements and aw.UIElements.SideBarContainer
		if sideBar then
			an.AddSignal(sideBar:GetPropertyChangedSignal("Size"), function()
				aw:UpdateBottomSearch()
			end)
			an.AddSignal(sideBar:GetPropertyChangedSignal("Visible"), function()
				aw:UpdateBottomSearch()
			end)
		end

		if surface and hitbox then
			an.AddSignal(hitbox.MouseEnter, function()
				ap(surface, 0.12, { ImageTransparency = 0 }, bs.Easing, bs.Direction):Play()
			end)
			an.AddSignal(hitbox.MouseLeave, function()
				ap(surface, 0.12, { ImageTransparency = bs.SurfaceTransparency }, bs.Easing, bs.Direction):Play()
			end)
			an.AddSignal(hitbox.InputBegan, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1
					or input.UserInputType == Enum.UserInputType.Touch then
					ap(surface, 0.08, { ImageTransparency = bs.SurfaceTransparency }, bs.Easing, bs.Direction):Play()
				end
			end)
			an.AddSignal(hitbox.MouseButton1Click, function()
				aw:OpenSearch()
			end)
		end

		return bar
	end

	-- 打开内置搜索：底部条收起 → 搜索出现在 UI 中间 → 关闭后再浮现
	function aw.OpenSearch(self)
		if aw.Destroyed or aw.Closed or aw.__bottomSearchOpen then
			return
		end

		local tabs = aw.TabModule
		if not tabs then
			return
		end

		aw.__bottomSearchOpen = true
		aw.__bottomSearchShown = false
		aw:SetBottomSearchVisible(false)

		ap(aB, 0.25, { ImageTransparency = 0.65 }):Play()
		aB.Active = true
		aw.CanResize = false

		local searchModule = a.load"ad"
		local ok, err = pcall(function()
			aw.__bottomSearcher = searchModule.new(tabs, aw.UIElements.Main, function()
				aw.__bottomSearchOpen = false
				aw.__bottomSearcher = nil

				ap(aB, 0.22, { ImageTransparency = 1 }):Play()
				task.delay(0.22, function()
					if not aw.__bottomSearchOpen and aB and aB.Parent then
						aB.Active = false
					end
				end)

				if aw.Resizable and not aw.Closed then
					aw.CanResize = true
				end

				task.delay(0.05, function()
					if not aw.Destroyed then
						aw:UpdateBottomSearch()
					end
				end)
			end)
		end)

		if not ok then
			aw.__bottomSearchOpen = false
			ap(aB, 0.22, { ImageTransparency = 1 }):Play()
			aB.Active = false
			aw.CanResize = aw.Resizable and true or false
			aw:UpdateBottomSearch()
			warn("[ WindUI ] BottomSearch failed: " .. tostring(err))
		end
	end

	-- 对外开关
	function aw.SetBottomSearch(self, enabled)
		if enabled == nil then
			enabled = not aw.BottomSearchEnabled
		end

		aw.BottomSearchEnabled = enabled and true or false

		if aw.BottomSearchEnabled then
			if not aw.BottomSearchBar then
				aw:BuildBottomSearch()
			end
			aw:UpdateBottomSearch()

			if not aw.__bottomSearchLoop then
				aw.__bottomSearchLoop = true
				task.spawn(function()
					while not aw.Destroyed do
						task.wait(0.35)
						if aw.BottomSearchEnabled and not aw.Destroyed then
							local shouldShow = isSideBarCollapsed() and aw.Closed ~= true
							if shouldShow ~= aw.__bottomSearchShown then
								aw:UpdateBottomSearch()
							end
						end
					end
				end)
			end
		elseif aw.BottomSearchBar then
			aw.__bottomSearchShown = false
			aw:SetBottomSearchVisible(false, false)
		end

		return aw
	end

	function aw.GetBottomSearch(self)
		return aw.BottomSearchEnabled == true
	end
end

function aw.DisableTopbarButtons(Q,R)
for S,T in next,R do
for U,V in next,aw.TopBarButtons do
if V.Name==T then
V.Object.Visible=false
end
end
end
end

do
local RunService=game:GetService"RunService"
local TweenService=game:GetService"TweenService"

local GradientSteps=8

local function ToColor(value)
if typeof(value)=="string"then
local success,color=pcall(Color3.fromHex,value)
if success then
return color
end
end
return value
end

local function BuildSequence(colors)
if typeof(colors)=="ColorSequence"then
return colors
end
if typeof(colors)~="table"then
return ColorSequence.new(ToColor(colors))
end

local count=#colors
if count==1 then
return ColorSequence.new(ToColor(colors[1]))
end

local keypoints={}
for index,color in ipairs(colors)do
keypoints[index]=ColorSequenceKeypoint.new((index-1)/(count-1),ToColor(color))
end
return ColorSequence.new(keypoints)
end

local function EvaluateSequence(sequence,t)
local keypoints=sequence.Keypoints
if t<=keypoints[1].Time then
return keypoints[1].Value
end
for index=2,#keypoints do
local previous=keypoints[index-1]
local current=keypoints[index]
if t<=current.Time then
local span=current.Time-previous.Time
local alpha=span>0 and(t-previous.Time)/span or 1
return previous.Value:Lerp(current.Value,alpha)
end
end
return keypoints[#keypoints].Value
end

local function GetGradient(create)
local frame=aw.UIElements.BackgroundGradient

if not frame and create then
frame=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
Parent=aw.UIElements.Main.Background,
ImageTransparency=1,
})
aw.UIElements.BackgroundGradient=frame

ap(frame,0.25,{
ImageTransparency=aw.Transparent and(av.WindUI.TransparencyValue or 0)or 0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

if not frame then
return nil
end

local gradient=frame:FindFirstChildOfClass"UIGradient"
if not gradient then
gradient=Instance.new"UIGradient"
gradient.Parent=frame
end
return gradient
end

function aw.SetBackgroundColor(A,B,C)
local color,duration
if A==aw then
color,duration=B,C
else
color,duration=A,B
end
duration=tonumber(duration)or 0.25

local background=aw.UIElements.Main.Background

if color==nil then
color="WindowBackground"
end

if typeof(color)=="string"and not string.find(color,"^#")then
an.SetThemeTag(background,{ImageColor3=color},duration)
else
color=ToColor(color)
if typeof(color)~="Color3"then
return
end
an.Objects[background]=nil
ap(background,duration,{ImageColor3=color},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

function aw.SetPanelColor(A,B,C,D)
local color,transparency,duration
if A==aw then
color,transparency,duration=B,C,D
else
color,transparency,duration=A,B,C
end
duration=tonumber(duration)or 0.25

local panel=aw.UIElements.MainBar.Background
local properties={}

color=ToColor(color)
if typeof(color)=="Color3"then
properties.ImageColor3=color
av.PanelColor=color
end

if tonumber(transparency)then
local val = tonumber(transparency) or 0
if val >= 1 then val = val / 100 end
av.PanelTransparency=math.clamp(val,0,1)
properties.ImageTransparency=math.clamp(av.PanelTransparency,0,1)

if bottomFade then
local fadeGrad = bottomFade:FindFirstChildOfClass("UIGradient")
if fadeGrad then
local baseTrans = math.clamp(av.PanelTransparency, 0, 1)
fadeGrad.Transparency = NumberSequence.new{
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.35, math.clamp(0.7 + baseTrans * 0.3, 0, 1)),
NumberSequenceKeypoint.new(1, math.clamp(0.20 + baseTrans * 0.8, 0, 1)),
}
end
end
end

if next(properties)then
ap(panel,duration,properties,Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

function aw.SetPanelTransparency(A, B, C)
local trans, duration
if A == aw then
trans, duration = B, C
else
trans, duration = A, B
end
aw:SetPanelColor(nil, trans, duration)
end

function aw.SetBackgroundGradient(A,B,C,D)
local colors,rotation,duration
if A==aw then
colors,rotation,duration=B,C,D
else
colors,rotation,duration=A,B,C
end
duration=tonumber(duration)or 0.5

if colors==nil then
return
end

local gradient=GetGradient(true)
local fromSequence=gradient.Color
local toSequence=BuildSequence(colors)

aw.GradientToken=(aw.GradientToken or 0)+1
local token=aw.GradientToken

if tonumber(rotation)then
ap(gradient,duration,{Rotation=rotation},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

local startTime=os.clock()
local connection
connection=RunService.RenderStepped:Connect(function()
if token~=aw.GradientToken or not gradient.Parent then
connection:Disconnect()
return
end

local progress=math.clamp((os.clock()-startTime)/duration,0,1)
local alpha=TweenService:GetValue(progress,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)

local keypoints={}
for index=0,GradientSteps do
local t=index/GradientSteps
keypoints[index+1]=ColorSequenceKeypoint.new(
t,
EvaluateSequence(fromSequence,t):Lerp(EvaluateSequence(toSequence,t),alpha)
)
end
gradient.Color=ColorSequence.new(keypoints)

if progress>=1 then
gradient.Color=toSequence
connection:Disconnect()
end
end)
end

function aw.SetBackgroundGradientAnimation(A,B)
local speed
if A==aw then
speed=B
else
speed=A
end
speed=tonumber(speed)or 0

aw.GradientAnimationToken=(aw.GradientAnimationToken or 0)+1
local token=aw.GradientAnimationToken

if speed==0 then
return
end

local gradient=GetGradient(false)
if not gradient then
return
end

local connection
connection=RunService.RenderStepped:Connect(function(delta)
if token~=aw.GradientAnimationToken or not gradient.Parent then
connection:Disconnect()
return
end
gradient.Rotation=(gradient.Rotation+speed*delta)%360
end)
end
end

return aw
end end end

local aa={
Window=nil,
Theme=nil,
Creator=a.load'd',
LocalizationModule=a.load'e',
NotificationModule=a.load'f',
Themes=nil,
Transparent=false,

TransparencyValue=0.15,

UIScale=1,

ConfigManager=nil,
Version="0.0.0",

Services=a.load'k',

OnThemeChangeFunction=nil,

cloneref=nil,
UIScaleObj=nil,

CreateWindow=nil,

CurrentInput=nil,
}

local af=(cloneref or clonereference or function(af)
return af
end)

aa.cloneref=af

local ai=af(game:GetService"HttpService")
local ak=af(game:GetService"Players")
local al=af(game:GetService"CoreGui")
local am=af(game:GetService"RunService")
local an=af(game:GetService"UserInputService")

function aa.GenerateGUID()
return ai:GenerateGUID(false)
end

local ao=aa.GenerateGUID()

an.InputBegan:Connect(function(ap,aq)




task.defer(function()
if
ap.UserInputType==Enum.UserInputType.MouseButton1
or ap.UserInputType==Enum.UserInputType.Touch
then
if aa.CurrentInput and aa.CurrentInput~=ao then
return
end

aa.CurrentInput=ao


end
end)
end)
an.InputEnded:Connect(function(ap,aq)
if ap.UserInputType==Enum.UserInputType.MouseButton1 or ap.UserInputType==Enum.UserInputType.Touch then
if aa.CurrentInput and aa.CurrentInput~=ao then
return
end

aa.CurrentInput=nil
end
end)

local ap=ak.LocalPlayer or nil

local aq=ai:JSONDecode(a.load'l')
if aq then
aa.Version=aq.version
end

local ar=a.load'p'

local as=aa.Creator

local at=as.New




local au=a.load't'

local av=protectgui or(syn and syn.protect_gui)or function()end

local aw=gethui and gethui()or(al or ap:WaitForChild"PlayerGui")

local ax=at("UIScale",{
Scale=aa.UIScale,
})

aa.UIScaleObj=ax

-- 同一个执行器里重复运行脚本时，先把上一份 WindUI 的 ScreenGui 清掉，
-- 否则新的一份会叠在旧窗口上（表现为"开了好几个窗口"、通知重复弹）。
pcall(function()
for _,child in ipairs(aw:GetChildren())do
if child:IsA("ScreenGui")then
local name=child.Name
if name=="WindUI"or name=="WindUI/Notifications"or name=="WindUI/Dropdowns"or name=="WindUI/Tooltips"then
child:Destroy()
end
end
end
end)

aa.ScreenGui=at("ScreenGui",{
Name="WindUI",
Parent=aw,
IgnoreGuiInset=true,
ScreenInsets="None",
DisplayOrder=-99999,
},{

at("Folder",{
Name="Window",
}),






at("Folder",{
Name="KeySystem",
}),
at("Folder",{
Name="Popups",
}),
at("Folder",{
Name="ToolTips",
}),
})

aa.NotificationGui=at("ScreenGui",{
Name="WindUI/Notifications",
Parent=aw,
IgnoreGuiInset=true,
})
aa.DropdownGui=at("ScreenGui",{
Name="WindUI/Dropdowns",
Parent=aw,
IgnoreGuiInset=true,
})
aa.TooltipGui=at("ScreenGui",{
Name="WindUI/Tooltips",
Parent=aw,
IgnoreGuiInset=true,
})
av(aa.ScreenGui)
av(aa.NotificationGui)
av(aa.DropdownGui)
av(aa.TooltipGui)

as.Init(aa)

function aa.SetParent(ay,az)
if aa.ScreenGui then
aa.ScreenGui.Parent=az
end
if aa.NotificationGui then
aa.NotificationGui.Parent=az
end
if aa.DropdownGui then
aa.DropdownGui.Parent=az
end
if aa.TooltipGui then
aa.TooltipGui.Parent=az
end
end
math.clamp(aa.TransparencyValue,0,1)

local ay=aa.NotificationModule.Init(aa.NotificationGui)

function aa.Notify(az,aA)
aA.Holders=ay.Holders
aA.Holder=ay.Frame
aA.Window=aa.Window

return aa.NotificationModule.New(aA)
end

function aa.SetNotificationLower(az,aA)
ay.SetLower(aA)
end

function aa.SetFont(az,aA)
as.UpdateFont(aA)
end

function aa.OnThemeChange(az,aA)
aa.OnThemeChangeFunction=aA
end

function aa.AddTheme(az,aA)
aa.Themes[aA.Name]=aA
return aA
end

function aa.SetTheme(az,aA,aB)
if aa.Themes[aA]then
aa.Theme=aa.Themes[aA]
as.SetTheme(aa.Themes[aA],aB)

if aa.OnThemeChangeFunction then
aa.OnThemeChangeFunction(aA)
end

return aa.Themes[aA]
end
return nil
end

function aa.SetThemeTransition(az,aA)
if typeof(aA)~="table"then
return as.ThemeTransition
end

for b,c in next,aA do
as.ThemeTransition[b]=c
end

return as.ThemeTransition
end

function aa.GetThemes(az)
return aa.Themes
end
function aa.GetCurrentTheme(az)
return aa.Theme.Name
end
function aa.GetTransparency(az)
return aa.Transparent or false
end
function aa.GetWindowSize(az)
return aa.Window.UIElements.Main.Size
end
function aa.Localization(az,aA)
return aa.LocalizationModule:New(aA,as)
end

function aa.SetLanguage(az,aA)
if as.Localization then
return as.SetLanguage(aA)
end
return false
end

function aa.ToggleAcrylic(az,aA)
if aa.Window and aa.Window.AcrylicPaint and aa.Window.AcrylicPaint.Model then
aa.Window.Acrylic=aA
aa.Window.AcrylicPaint.Model.Transparency=aA and 0.98 or 1
if aA then
au.Enable()
else
au.Disable()
end
end
end

function aa.Gradient(az,aA,aB)
local b={}
local d={}

for f,g in next,aA do
local h=tonumber(f)
if h then
h=math.clamp(h/100,0,1)

local i=g.Color
if typeof(i)=="string"and string.sub(i,1,1)=="#"then
i=Color3.fromHex(i)
end

local l=g.Transparency or 0

table.insert(b,ColorSequenceKeypoint.new(h,i))
table.insert(d,NumberSequenceKeypoint.new(h,l))
end
end

table.sort(b,function(f,g)
return f.Time<g.Time
end)
table.sort(d,function(f,g)
return f.Time<g.Time
end)

if#b<2 then
table.insert(b,ColorSequenceKeypoint.new(1,b[1].Value))
table.insert(d,NumberSequenceKeypoint.new(1,d[1].Value))
end

local f={
Color=ColorSequence.new(b),
Transparency=NumberSequence.new(d),
}

if aB then
for g,h in pairs(aB)do
f[g]=h
end
end

return f
end

function aa.Popup(az,aA)
aA.WindUI=aa
return a.load'u'.new(aA,aa.ScreenGui.Popups)
end

aa.Themes=a.load'v'(aa,as)

as.Themes=aa.Themes

aa:SetTheme"Dark"
aa:SetLanguage(as.Language)

function aa.CreateWindow(az,aA)
local aB=a.load'ae'

if not am:IsStudio()and writefile then
if not isfolder"WindUI"then
makefolder"WindUI"
end
if aA.Folder then
makefolder(aA.Folder)
else
makefolder(aA.Title)
end
end

aA.WindUI=aa
aA.Window=aa.Window
aA.Parent=aa.ScreenGui.Window

if aa.Window then
warn"You cannot create more than one window"
return
end

local b=true

local d=aa.Themes[aA.Theme or"Dark"]


as.SetTheme(d)

local f=gethwid or function()
return ak.LocalPlayer.UserId
end

local g=f()

if aA.KeySystem then
b=false

local function loadKeysystem()
ar.new(aA,g,function(h)
b=h
end)
end

local h=(aA.Folder or"Temp").."/"..g..".key"

if aA.KeySystem.KeyValidator then
if aA.KeySystem.SaveKey and isfile(h)then
local i=readfile(h)
local l=aA.KeySystem.KeyValidator(i)

if l then
b=true
else
loadKeysystem()
end
else
loadKeysystem()
end
elseif not aA.KeySystem.API then
if aA.KeySystem.SaveKey and isfile(h)then
local i=readfile(h)
local l=(type(aA.KeySystem.Key)=="table")and table.find(aA.KeySystem.Key,i)
or tostring(aA.KeySystem.Key)==tostring(i)

if l then
b=true
else
loadKeysystem()
end
else
loadKeysystem()
end
else
if isfile(h)then
local i=readfile(h)
local l=false

for m,p in next,aA.KeySystem.API do
local r=aa.Services[p.Type]
if r then
local u={}
for v,x in next,r.Args do
table.insert(u,p[x])
end

local v=r.New(table.unpack(u))
local x=v.Verify(i)
if x then
l=true
break
end
end
end

b=l
if not l then
loadKeysystem()
end
else
loadKeysystem()
end
end

repeat
task.wait()
until b
end

local h=aB(aA)

aa.Transparent=aA.Transparent
aa.Window=h

if aA.Acrylic then
au.init()
end













return h
end

return aa
