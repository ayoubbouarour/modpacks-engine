function onEvent(n,v)
if n=='SkillCheck' then
if v=='baffled' then
if rating<0.7 or getHealth()<0.7 then
playAnim('dad','boredEventAnim')
else
setProperty('dad.idleSuffix','-sweat')
playAnim('dad','sweatEventAnim')
end
setProperty('dad.specialAnim', true)
end

if v=='contextual1' then
if rating<0.7 or getHealth()<0.7 then
playAnim('boyfriend','sweatEvent')
else
playAnim('boyfriend','pointEvent')
end
setProperty('boyfriend.specialAnim', true)
end

if v=='contextual2' then
if rating<0.7 or getHealth()<0.7 then
playAnim('dad','breatherEventAnim')
else
playAnim('dad','angryEventAnim')
setProperty('dad.idleSuffix','-mad')
end
setProperty('dad.specialAnim', true)
end

if v=='getout' then
if rating<0.7 or getHealth()<0.7 then
playAnim('dad','couldBeBetterEventAnim')
else
playAnim('dad','prettyGoodEventAnim')
end
setProperty('dad.specialAnim', true)
end
end
end