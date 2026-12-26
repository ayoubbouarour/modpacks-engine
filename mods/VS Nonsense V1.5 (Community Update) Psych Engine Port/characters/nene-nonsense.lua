function onCreatePost()
setScrollFactor('gf',1,1)
createInstance('avot','states.stages.objects.ABotSpeaker',{getProperty('gf.x')-70,getProperty('gf.y')+310})
addInstance('avot')
end
function onSongStart()
runHaxeCode([[function getsounds(){getVar('avot').snd = FlxG.sound.music;}]]);
runHaxeFunction('getsounds')
end