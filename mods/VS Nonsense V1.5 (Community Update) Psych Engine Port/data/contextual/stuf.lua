local mam=false
function onStartCountdown()
if not mam then
mam=true
startVideo('contextual-after')
return Function_Stop
end
return Function_Continue
end

function onBeatHit()
if rating<0.7 or getHealth()<0.7 then
if curBeat==131 then
triggerEvent('FocusCamera','1,-100,0','18,expoOut')
triggerEvent('ZoomCamera','1,12,expoOut','')
playAnim('dad', 'contextualBad')
playSound('c-b')
setProperty('dad.specialAnim', true)

elseif curBeat==138 then
triggerEvent('FocusCamera','0,200,0','18,expoOut')
triggerEvent('ZoomCamera','1.2,12,expoOut','')
playAnim('boyfriend', 'dabEvent')
setProperty('boyfriend.specialAnim', true)
end

else

if curBeat==131 then
playSound('c-g')
triggerEvent('FocusCamera','1,-100,0','18,expoOut')
triggerEvent('ZoomCamera','1,12,expoOut','')
playAnim('dad', 'contextualGood')
setProperty('dad.specialAnim', true)

elseif curBeat==138 then
playAnim('boyfriend', 'fingerEvent')
setProperty('boyfriend.specialAnim', true)
triggerEvent('FocusCamera','0,200,0','18,expoOut')
triggerEvent('ZoomCamera','1.2,12,expoOut','')
triggerEvent('BlackSquare','0.3','2')
end
end
end

function onStepHit()
if rating<0.7 or getHealth()<0.7 then
if curStep==544 then
triggerEvent('FocusCamera','0,100,0','18,expoOut')
playAnim('boyfriend', 'singUP')

elseif curStep==558 then
triggerEvent('FocusCamera','1,-150,0','18,expoOut')
triggerEvent('ZoomCamera','1.25,12,expoOut','')
triggerEvent('BlackSquare','0.3','2')

elseif curStep==571 then
triggerEvent('BlackSquare','0','8')
triggerEvent('FocusCamera','1,-100,0','18,expoOut')
triggerEvent('ZoomCamera','1,12,expoOut','')
end

else

if curStep==544 then
triggerEvent('FocusCamera','0,100,0','18,expoOut')
playAnim('boyfriend', 'singUP')

elseif curStep==556 then
triggerEvent('FocusCamera','1,-150,0','18,expoOut')
triggerEvent('ZoomCamera','1.3,18,expoOut','')
end
end
end

local mama=false
function onEndSong()
if isStoryMode and rating<0.7 or getHealth()<0.7 then
if not mama then
mama=true
startVideo('get-out',false)
runTimer('wawa',18)
return Function_Stop
end
else
loadSong('gibberish')
return Function_Stop
end
end

function onTimerCompleted(t)
if t=='wawa' then
loadSong('get-out')
end
end