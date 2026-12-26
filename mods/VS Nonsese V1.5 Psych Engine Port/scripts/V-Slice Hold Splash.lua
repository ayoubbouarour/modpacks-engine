--Script Made By Juann bleh
local path ='holdCover/holdCoverRGB'
local alphaBF,alphaDAD = 1,1 -- choose your transparency lol (alpha dad doesn't work on middlescroll and note hiding)
local colors = {'Purple','Blue','Green','Red'}

function createSprite(color, suffix)
wawa = 'hold'..color..suffix
if getPropertyFromClass('states.PlayState', 'isPixelStage') then
path = 'holdCover/holdCoverPixelRGB'
end
makeAnimatedLuaSprite(wawa,path)
addAnimationByPrefix(wawa,'hold','holdCoverRGB',24,true)
addAnimationByPrefix(wawa,'end','holdCoverEndRGB',24,false)
addLuaSprite(wawa,true)
setProperty(wawa..'.visible', false)
setObjectCamera(wawa,'camHUD')
if getPropertyFromClass('states.PlayState', 'isPixelStage') then
scaleObject(wawa,6,6)
addAnimationByPrefix(wawa,'hold','holdCoverRGB',33,true)
addAnimationByPrefix(wawa,'end','holdCoverEndRGB',33,false)
setProperty(wawa..'.antialiasing', false)
end
setProperty(wawa..'.alpha', suffix == 'BF' and alphaBF or alphaDAD)
end


function onCountdownStarted()
for i, color in ipairs(colors) do
createSprite(color,'BF')   
createSprite(color,'DAD')    
end
for i, suffix in ipairs({'BF','DAD'}) do
for j, color in ipairs(colors) do
local wawa = 'hold'..color..suffix
local r,g,b
if suffix == 'DAD' then
r=getProperty('strumLineNotes.members['..(j-1)..'].rgbShader.r') g=getProperty('strumLineNotes.members['..(j-1)..'].rgbShader.g') b=getProperty('strumLineNotes.members['..(j-1)..'].rgbShader.b')
else
r=getProperty('strumLineNotes.members['..(j+3)..'].rgbShader.r') g=getProperty('strumLineNotes.members['..(j+3)..'].rgbShader.g') b=getProperty('strumLineNotes.members['..(j+3)..'].rgbShader.b')
end
runHaxeCode([[ import psychlua.LuaUtils; function setRGBShader(sprite:String, r:Int, g:Int, b:Int) { var spr = LuaUtils.getObjectDirectly(sprite); var rgb = new shaders.RGBPalette(); rgb.r = r; rgb.g = g; rgb.b = b; spr.shader = rgb.shader;}]]) runHaxeFunction('setRGBShader',{wawa,r,g,b})
end
end
end
function goodNoteHit(i,d,t,s) noteHit(false,i,d,s) end
function opponentNoteHit(i,d,t,s) noteHit(true,i,d,s) end
function noteMiss(_,n) setProperty('hold'..colors[n+1]..'BF.visible',false) end

function noteHit(op,i,d,s)
if s then
local color = colors[d+1]
local wawa = 'hold'..color..(op and 'DAD' or 'BF')
setProperty(wawa..'.visible', true)
if not op then
playAnim(wawa,stringEndsWith(getPropertyFromGroup('notes', i, 'animation.curAnim.name'), 'end') and 'end' or 'hold')
elseif stringEndsWith(getPropertyFromGroup('notes', i, 'animation.name'),'end') then
setProperty(wawa..'.visible', false)
end
end
end

function onUpdatePost()
for i, color in ipairs(colors) do
for j, suffix in ipairs({'BF','DAD'}) do
local wawa='hold'..color..suffix
if getProperty(wawa..'.animation.curAnim.name') == 'end' and getProperty(wawa..'.animation.curAnim.finished') then
setProperty(wawa..'.visible', false)
end
if getPropertyFromClass('states.PlayState', 'isPixelStage') then
callMethod(wawa..'.setPosition',{getPropertyFromGroup('strumLineNotes',i+3,'x')+(suffix=='BF' and -385 or -1025),getPropertyFromGroup('strumLineNotes',i+3,'y')-125})
else
callMethod(wawa..'.setPosition',{getPropertyFromGroup('strumLineNotes',i+3,'x')+(suffix=='BF' and -105 or -750),getPropertyFromGroup('strumLineNotes',i+3,'y')-100})
end
if middlescroll and suffix == 'DAD' then
if getPropertyFromClass('states.PlayState', 'isPixelStage') then
setProperty(wawa..'.x', getPropertyFromGroup("strumLineNotes",i+3,'x') + ({-715,-715,-50,-50})[i])
else
setProperty(wawa..'.x', getPropertyFromGroup("strumLineNotes",i+3,'x') + ({-440,-440,230,230})[i])
end
setProperty(wawa..'.alpha', getPropertyFromGroup('strumLineNotes',0,'alpha'))
elseif suffix == 'DAD' then
setProperty(wawa..'.alpha',getPropertyFromGroup('strumLineNotes',0,'alpha')) -- fix????? LOL
end
end
end
end