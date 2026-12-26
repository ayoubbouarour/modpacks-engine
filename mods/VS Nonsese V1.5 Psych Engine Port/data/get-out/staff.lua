function onBeatHit()
if curBeat==158 then
if rating<0.7 or getHealth()<0.7 then
playSound('g-b')

else
if curBeat==157 then
playSound('g-g')
end
end
end
end

local mam=false
function onEndSong()
if not mam then
mam=true
if rating<0.7 or getHealth()<0.7 then
startVideo('get-out-ending-bad')
else
startVideo('get-out-ending-good')
end
return Function_Stop
end
exitSong()
end

