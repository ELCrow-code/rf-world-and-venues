-- FiveM Project: ground circle markers at interactive points
fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'fp_markers'
author 'FiveM Project'
description 'Visible ground circle markers at interactive points, /markers for yourself, /rings for the server'
version '1.1.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
}

client_scripts {
    'client.lua',
}

server_scripts {
    'server.lua',
}

dependencies {
    'ox_lib',
    'qbx_core',
}
