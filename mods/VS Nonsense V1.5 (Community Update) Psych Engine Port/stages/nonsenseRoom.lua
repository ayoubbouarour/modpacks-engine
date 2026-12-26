luaDebugMode=true
local devCarDrived = false
function onCreate()
makeLuaSprite('sky','sky and city',-800,-350)
scaleObject('sky',0.8,0.8)
setScrollFactor('sky',0.5,0.85)
addLuaSprite('sky')

makeLuaSprite('grass','grass',0,450)
scaleObject('grass',0.9,0.9)
setScrollFactor('grass',0.9,0.9)
addLuaSprite('grass')

makeAnimatedLuaSprite('devcar','dev_car',-300,180)
addAnimationByPrefix('devcar','drive','dev car drive0',24,true)
scaleObject('devcar',0.9,0.9)
setScrollFactor('devcar',0.9,0.9)
addLuaSprite('devcar')

makeLuaSprite('background','bg',-1150,-700)
scaleObject('background',1,1)
setScrollFactor('background',1,1)
addLuaSprite('background')

makeLuaSprite('chair','chair',1900,700)
scaleObject('chair',1,1)
setScrollFactor('chair',1.3,1.3)
addLuaSprite('chair')
end



function onBeatHit()
    devCar()
end

function devCar()
if devCarDrived or not getRandomBool(0.1) then return end
doTweenX('devCarTween','devcar',1800,3)
devCarDrived=true
end