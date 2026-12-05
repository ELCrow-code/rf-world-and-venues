-- FiveM Project: Videogeddon storefront door into the GTA Online Casino Heist arcade interior.
fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'fp_arcade'
author 'FiveM Project'
description 'Videogeddon door, fully upgraded Casino Heist arcade interior'
version '1.0.0'

shared_script '@ox_lib/init.lua'
client_scripts {
    'config.lua',
    'client.lua',
}

dependencies {
    'ox_lib',
    'ox_target',
    'bob74_ipl',
}
