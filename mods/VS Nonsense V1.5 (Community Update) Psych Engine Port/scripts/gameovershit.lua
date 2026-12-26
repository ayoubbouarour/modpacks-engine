local interupt=false

function onGameOverStart()
runTimer('tre',3)
end

function onTimerCompleted(t)
if t=='tre' then
interupt=true
playSound('deathQuotesNonsense/Gameover-'..getRandomInt(1,11),1,'wawa')
end
end

function onGameOverConfirm(r)
if r then
stopSound('wawa')
if interupt then
playSound('deathQuotesNonsense/Interupt-'..getRandomInt(1,7))
end
end
end

function onSoundFinished(s)
if s=='wawa' then
interupt=false
end
end