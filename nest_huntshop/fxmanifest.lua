-- FiveM Project: tiny hunting supply shop so players can buy the skinning knife xrb-hunting needs.
-- Stands next to the xrb-hunting sell ped at the Paleto hunting cabin. Uses ox_inventory's
-- RegisterShop, so nothing in ox_inventory/data/shops.lua is touched.
fx_version 'cerulean'
game 'gta5'
lua54 'yes'
name 'nest_huntshop'
author 'The Nest (FiveM Project)'
description 'Hunting Supplies shop for xrb-hunting'
version '1.0.0'

shared_scripts { '@ox_lib/init.lua', 'config.lua' }
client_script 'client.lua'
server_script 'server.lua'

dependencies { 'ox_lib', 'ox_inventory', 'ox_target' }
