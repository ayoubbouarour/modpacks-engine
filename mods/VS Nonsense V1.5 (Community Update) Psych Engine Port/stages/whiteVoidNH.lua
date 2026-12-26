setProperty('camGame.bgColor',-1)
setProperty('gf.visible',false)
function b()
setPropertyFromClass('flixel.FlxG', 'camera.bgColor', getColorFromHex('000000'))
end
function onGameOver()
b()
end
function onDestroy()
b()
end