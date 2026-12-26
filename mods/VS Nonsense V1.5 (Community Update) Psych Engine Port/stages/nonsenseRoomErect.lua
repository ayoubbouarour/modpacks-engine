makeLuaSprite('sky','sky and city dark',-800,-350)
scaleObject('sky',0.8,0.8)
setScrollFactor('sky',0.5,0.85)
addLuaSprite('sky')

makeLuaSprite('grass','outside_dark',0,450)
scaleObject('grass',0.9,0.9)
setScrollFactor('grass',0.9,0.9)
addLuaSprite('grass')

makeLuaSprite('background','bg',-1150,-700)
scaleObject('background',1,1)
setScrollFactor('background',1,1)
addLuaSprite('background')

makeLuaSprite('chair','chair',1900,700)
scaleObject('chair',1,1)
setScrollFactor('chair',1.3,1.3)
addLuaSprite('chair')

function onCreatePost()
if shadersEnabled then
local b,h,c,s=-46,-38,-25,-20
for _,char in pairs({'dad','gf','boyfriend'}) do
setSpriteShader(char, 'adjustColor')
setShaderFloat(char,'hue',h)
setShaderFloat(char,'saturation',s)
setShaderFloat(char,'contrast',c)
setShaderFloat(char,'brightness',b)
end
for _,c in pairs({'background','grass'}) do
setSpriteShader(c, 'adjustColor')
setShaderFloat(c,'saturation',-30)
setShaderFloat(c,'brightness',-20)
end
end
end