luaDebugMode=true
function onCreatePost()
setProperty('timeBar.visible',false)
setProperty('timeTxt.visible',false)
setProperty('camZoomingMult',0)
setProperty('camZooming', true)
callMethod('scoreTxt.setPosition',{155,downscroll and 105 or 670})
setTextSize('scoreTxt',17)
setTextBorder('scoreTxt',0.7,'000000')
callMethod('comboGroup.setPosition',{getProperty('comboGroup.x')+150,getProperty('comboGroup.y')-100})
runTimer('j',30)
end
function onSongStart() setProperty('cameraSpeed',1) end

function onUpdateScore()
if scoreZoom then
callMethod('scoreTxtTween.cancel')
end
setTextString('scoreTxt',botPlay and 'Bot Play Enabled' or 'Score: '..callMethodFromClass('flixel.util.FlxStringUtil', 'formatMoney', {score, false}))
end
local p,flain,es,gay=50,0,0,false
function onUpdatePost(e)
p=math.lerp(p,math.max(getHealth()*50,0),e*5)
setProperty('healthBar.percent',math.min(p,100))
local q=(flip and p or w(p,0,100,100,0))*0.01
local j=getProperty('healthBar.x')+getProperty('healthBar.width')*q
setProperty('iconP1.x',j+(150*getProperty('iconP1.scale.x')-150)/2-26)
setProperty('iconP2.x',j-(150*getProperty('iconP2.scale.x'))/2-26*2)
if gay then
es=math.lerp(es,flain,e*10)
setTextString('scoreTxt',botPlay and 'Bot Play Enabled' or 'Score: '..callMethodFromClass('flixel.util.FlxStringUtil', 'formatMoney', {math.floor(es),false}))
end
for a=0,3 do
if getPropertyFromGroup('playerStrums',a,'animation.curAnim.name')=='confirm' and getPropertyFromGroup('playerStrums',a,'animation.curAnim.finished') then
callMethod('playerStrums.members['..a..'].playAnim',{'pressed'})
end
end
end


function math.lerp(a,b,t) return(b-a)*t+a end
function w(v,j,u,a,n) return a+(v-j)*((n-a)/(u-j)) end
function goodNoteHit(_,d,_,s)
if j then
if rating<0.7 or getHealth()<0.7 then
setProperty('gf.idleSuffix','-bad')
else
setProperty('gf.idleSuffix','-good')
end
end
if s then
flain=score
gay=true
else
score=score
gay=false
end

end
function goodNoteHitPre(i,d,t,s)
if s then
setProperty('notes.members['..i..'].noAnimation',true)
setProperty((getProperty('notes.members['..i..'].gfNote') and 'gf' or 'boyfriend')..'.holdTimer',0)
end
setProperty('showComboNum',combo>8)
end
function opponentNoteHitPre(i,d,t,s)
local char2=getProperty('notes.members['..i..'].gfNote') and 'gf' or 'dad'
if s then
setProperty('notes.members['..i..'].noAnimation', true)
setProperty((getProperty('notes.members['..i..'].gfNote') and 'gf' or 'dad')..'.holdTimer',0)
end
if callMethod(char2..'.hasAnimation',{getProperty('singAnimations')[d+1]..getProperty(char2..'.idleSuffix')}) then
setProperty('notes.members['..i..'].animSuffix', getProperty(char2..'.idleSuffix'))
end
end
function opponentNoteHit(_,d,_,s)
if s then return end
setProperty('opponentStrums.members['..d..'].resetAnim',getRandomFloat(0.05,0.4))
end

function onTimerCompleted(t)
if t=='j' then
j=true
end
end

local lw = true
function onBeatHit()
if gfName=='nene-nonsense' then
h=getHealth()
if h < 0.5 and lw then 
playAnim('gf', 'raiseKnife', true)
lw=false
elseif h < 0.5 and getProperty('gf.animation.name') ~= 'idleKnife' then
playAnim('gf', 'idleKnife', true)
setProperty('gf.stunned', true)
elseif h >= 0.5 and not lw then
playAnim('gf', 'lowerKnife', true)
setProperty('gf.stunned', false)
lw=true
end
if curBeat % 5 == 0 then
if h< 0.5 and getProperty('gf.animation.name') == 'idleKnife' then
playAnim('gf', 'idleKnife', true)
end
end
end
end