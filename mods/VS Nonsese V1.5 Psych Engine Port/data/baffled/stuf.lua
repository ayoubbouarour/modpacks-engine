local mam=false
function onEndSong()
if not mam then
mam=true
if rating<0.7 or getHealth()<0.7 then
startVideo('contextual-bad')
else
startVideo('contextual-good')
end
return Function_Stop
end
return Function_Continue
end