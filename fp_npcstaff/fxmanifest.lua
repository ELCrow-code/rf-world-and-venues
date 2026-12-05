-- FiveM Project: store and job staff NPCs for The Nest
fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'fp_npcstaff'
author 'FiveM Project'
description 'Decorative staff NPCs and outdoor stands at stores and job starts'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
}

client_scripts {
    'client/main.lua',
}

dependencies {
    'ox_lib',
}
