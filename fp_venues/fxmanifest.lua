-- FiveM Project: Record A Studios + Galaxy nightclub entrances (ox_target, Left Alt), blips and club lights
fx_version 'cerulean'
game 'gta5'
lua54 'yes'
name 'fp_venues'
description 'FiveM Project - teleport doors for Record A Studios and the After Hours nightclub, map blips, club light setup'
version '1.0.0'

shared_scripts { '@ox_lib/init.lua', 'config.lua' }
client_scripts { 'client.lua' }
dependencies { 'ox_lib', 'ox_target', 'bob74_ipl' }
