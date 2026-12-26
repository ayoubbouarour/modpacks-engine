removeLuaScript('scripts/gameovershit')
setPropertyFromClass('substates.GameOverSubstate','loopSoundName','bye')
setPropertyFromClass('substates.GameOverSubstate','endSoundName','bye')
function onGameOverStart()
runTimer('xd',3)
end

function onTimerCompleted(dx)
if dx=='xd' then
runTimer('xd2',21)
startVideo('credits-bad',false)
end
end

function onStepHit()
if curStep==405 then
triggerEvent('Change Scroll Speed',10,0.1)
end
end

local mama=false
function onStartCountdown()
if not mama then
mama=true
startVideo('gibberish-good')
return Function_Stop
end
return Function_Continue
end

local mam=false
function onEndSong()
if not mam then
mam=true
startVideo('credits-good')
return Function_Stop
end
return Function_Continue
end
