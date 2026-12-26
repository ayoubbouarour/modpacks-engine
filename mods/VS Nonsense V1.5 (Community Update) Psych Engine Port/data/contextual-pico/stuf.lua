function onBeatHit()
if rating<0.7 or getHealth()<0.7 then
if curBeat==132 then
triggerEvent('FocusCamera','1,-100,0','18,expoOut')
triggerEvent('ZoomCamera','1,12,expoOut','')
playAnim('dad', 'contextualBad')
setProperty('dad.specialAnim', true)

elseif curBeat==138 then
triggerEvent('FocusCamera','0,200,0','18,expoOut')
triggerEvent('ZoomCamera','1.2,12,expoOut','')
end

else

if curBeat==134 then

triggerEvent('FocusCamera','1,-100,0','18,expoOut')
triggerEvent('ZoomCamera','1,12,expoOut','')
playAnim('dad', 'contextualGood')
setProperty('dad.specialAnim', true)

elseif curBeat==140 then
triggerEvent('FocusCamera','0,200,0','18,expoOut')
triggerEvent('ZoomCamera','1.2,12,expoOut','')
triggerEvent('BlackSquare','0.3','2')
end
end
end

function onStepHit()
if curStep == 521 and (rating < 0.7 or getHealth() < 0.7) then
    playSound('c-b-p', 0.7)
elseif curStep == 531 and (rating >= 0.7 and getHealth() >= 0.7) then
    playSound('c-g-p', 0.7)
end

if rating<0.7 or getHealth()<0.7 then
if curStep==546 then
triggerEvent('FocusCamera','0,100,0','18,expoOut')
playAnim('boyfriend', 'picoshutup')
setProperty('boyfriend.specialAnim', true)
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

if curStep==554 then
triggerEvent('FocusCamera','0,100,0','18,expoOut')
playAnim('boyfriend', 'piconuhuh')
setProperty('boyfriend.specialAnim', true)
elseif curStep==566 then
triggerEvent('FocusCamera','1,-150,0','18,expoOut')
triggerEvent('ZoomCamera','1.3,18,expoOut','')
end
end
end