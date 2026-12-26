function onCreate()
makeLuaSprite('glowGodThing','characters/god_glow',-250)
scaleObject('glowGodThing',1,1)
addLuaSprite('glowGodThing')
setProperty('glowGodThing.blend',0)
setProperty('glowGodThing.color',0xfff68f)
doTweenY('d','dad',getProperty('dad.y')+50,4,'sineInOut')
end

function opponentNoteHit()
addHealth(getHealth()>0.2 and -0.9)
cameraShake('game', 0.005, 0.1)
end

function onStartCountdown()
for i=0,getProperty('unspawnNotes.length')-1 do
if not getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
setPropertyFromGroup('unspawnNotes', i, 'multSpeed',25)
end
end
end

function onStepHit()
if curStep == 272 then
for i = 0, getProperty('notes.length') - 1 do
if not getPropertyFromGroup('notes', i, 'mustPress') then
setPropertyFromGroup('notes', i, 'multSpeed', 45)
end
end
end
end

function onTweenCompleted(g)
if g=='d' then
doTweenY('da','dad',getProperty('dad.y')-50,4,'sineInOut')
elseif g=='da' then
doTweenY('d','dad',getProperty('dad.y')+50,4,'sineInOut')
end
end
function onUpdate()
setProperty('glowGodThing.y',getProperty('dad.y')-150)
end