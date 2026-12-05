# Rank & File: world, venues and interiors logic

Teleport doors into vanilla interiors (casino, arcade, studio, nightclub), map markers and GPS, decorative NPC staff, home crafting benches, hunting shop, skate tricks and server-wide lighting. Scripts only: no map or model files.

Part of the Rank & File ("The Nest") FiveM server, built on Qbox. Lua 5.4 resources using ox_lib, ox_inventory, ox_target, oxmysql and qbx_core.

| Resource | What it does | Commands | Depends on |
|---|---|---|---|
| `fp_casino` | FiveM Project - Diamond Casino entrance/exit (ox_target, Left Alt) and blip | - | `ox_lib`, `ox_target` |
| `fp_arcade` | Videogeddon door, fully upgraded Casino Heist arcade interior | - | `bob74_ipl`, `ox_lib`, `ox_target` |
| `fp_venues` | FiveM Project - teleport doors for Record A Studios and the After Hours nightclub, map blips, club light setup | - | `bob74_ipl`, `ox_lib`, `ox_target` |
| `fp_markers` | Visible ground circle markers at interactive points, /markers for yourself, /rings for the server | `/markers`, `/rings` | `ox_lib`, `qbx_core` |
| `fp_gps` | Player /gps command: set a map waypoint from coordinates or a place name. Does not teleport. | - | - |
| `fp_npcstaff` | Decorative staff NPCs and outdoor stands at stores and job starts | - | `ox_lib` |
| `fp_housing` | Placeable crafting benches and storage boxes inside homes. Owner and keyholders only. | - | `ox_inventory`, `ox_lib`, `qbx_core`, `qbx_properties` |
| `nest_huntshop` | Hunting Supplies shop for xrb-hunting | - | `ox_inventory`, `ox_lib`, `ox_target` |
| `fp_skatetricks` | Skateboard trick and points layer for jim-boarding | `/fp_skatetrick_grab`, `/fp_skatetrick_grind`, `/fp_skatetrick_heelflip`, `/fp_skatetrick_kickflip`, `/fp_skatetrick_spin360` | `jim-boarding` |
| `fp_visuals` | Server-wide lighting: brighter night city lights, longer light draw distance, brighter emergency lights. Bring your own `visualsettings.dat` (not included). | `/visuals` | - |

## Install

1. Copy the resource folder(s) you want into your server's `resources/` directory.
2. Import any `*.sql` file inside a resource into your database (see that resource's README or `HOW_TO_EDIT.txt`).
3. Add `ensure <resource>` to `server.cfg` after its dependencies (ox_lib, oxmysql, qbx_core and the others listed above).
4. Each resource keeps its tunable numbers in `config.lua`. Edit that, then `restart <resource>`.

## What is not included

No Rockstar / GTA files, no third-party scripts, no downloaded packs, no `server.cfg`, no secrets. Webhooks, passwords and IDs are read from server convars or config at runtime and are not stored here. Sample names in UI previews are made up.

Built by ElCrow (Dominic Gil) with AI assistance.
