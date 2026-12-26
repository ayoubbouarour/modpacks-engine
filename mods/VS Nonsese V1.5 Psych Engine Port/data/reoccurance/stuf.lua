local mama=false
function onStartCountdown()
if not mama then
mama=true
startVideo('reoccurance')
return Function_Stop
end
return Function_Continue
end

local mam=false
function onEndSong()
if not mam then
mam=true
if rating<0.7 or getHealth()<0.7 then
startVideo('baffled-bad')
else
startVideo('baffled-good')
end
return Function_Stop
end
return Function_Continue
end