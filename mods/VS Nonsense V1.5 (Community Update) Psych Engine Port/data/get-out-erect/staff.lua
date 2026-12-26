function onStepHit()
if curStep == 627 then
if rating < 0.7 or getHealth() < 0.7 then
playSound('g-b-e')
end
elseif curStep == 631 then
if rating > 0.7 or getHealth() > 0.7 then
playSound('g-g-e')
end
end
end