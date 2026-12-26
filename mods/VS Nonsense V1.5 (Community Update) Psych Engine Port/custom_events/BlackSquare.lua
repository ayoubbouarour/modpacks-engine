function onCreatePost()
makeLuaSprite('blacksquare',nil,-900,-650)
makeGraphic('blacksquare',1,1,'000000')
scaleObject('blacksquare',3300,2000)
setProperty('blacksquare.alpha',0.001)
addLuaSprite('blacksquare')
end
function onEvent(n,v,b)
if n=='BlackSquare' then
doTweenAlpha('ñ','blacksquare',v,(stepCrochet/1000)*b)
end
end