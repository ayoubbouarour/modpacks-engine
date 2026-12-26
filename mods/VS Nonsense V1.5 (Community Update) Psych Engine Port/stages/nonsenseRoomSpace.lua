luaDebugMode=true
function onCreate()
makeLuaSprite('spaceBG','space',-750,-480)
scaleObject('spaceBG',0.8,0.8)
setScrollFactor('spaceBG',0.5,0.5)
addLuaSprite('spaceBG')

makeLuaSprite('backgroundOtherHalf','topBGspca',-1150,-900)
scaleObject('backgroundOtherHalf',1,1)
setScrollFactor('backgroundOtherHalf',1,1)
addLuaSprite('backgroundOtherHalf')

makeLuaSprite('background','bottombg space',-1150,280)
scaleObject('background',1,1)
setScrollFactor('background',1,1)
addLuaSprite('background')

makeLuaSprite('chair','chair',1900,700)
scaleObject('chair',1,1)
setScrollFactor('chair',1.3,1.3)
addLuaSprite('chair')


makeLuaSprite('blend','blend',-700,-400)
scaleObject('blend',1.2,1.2)
setScrollFactor('blend',0,0)
setProperty('blend.blend',9)
setProperty('blend.alpha',0.3)
addLuaSprite('blend',true)

doTweenY('bh','backgroundOtherHalf',-870,7,'sineInOut')
doTweenX('ba','spaceBG',-850,30,'sineInOut')
end

function onCreatePost()
if shadersEnabled then
local h,s,c,b=-15,-20,10,-10
for _,char in pairs({'dad','gf','boyfriend','backgroundOtherHalf','background','spaceBG','chair'}) do
setSpriteShader(char, 'adjustColor')
setShaderFloat(char,'hue',h)
setShaderFloat(char,'saturation',s)
setShaderFloat(char,'contrast',c)
setShaderFloat(char,'brightness',b)
end
end
end