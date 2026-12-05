-- FiveM Project: Diamond Casino front doors <-> vanilla casino interior teleport + map blip
fx_version 'cerulean'
game 'gta5'
lua54 'yes'
name 'fp_casino'
description 'FiveM Project - Diamond Casino entrance/exit (ox_target, Left Alt) and blip'
version '1.0.0'

shared_scripts { '@ox_lib/init.lua', 'config.lua' }
client_scripts { 'client.lua' }
dependencies { 'ox_lib', 'ox_target' }
