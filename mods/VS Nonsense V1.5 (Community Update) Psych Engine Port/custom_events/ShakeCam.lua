function onEvent(n,b,bb)
if n=='ShakeCam' then
cameraShake('game',b,(stepCrochet/1000)*bb)
end
end