-- FiveM Project: player /gps settings and named places.
-- After you edit this file, Restart fp_gps (or the whole server) to apply.
--
-- This command ONLY sets a map waypoint. It never teleports anyone.
-- Admin /tp and /tpm are separate, admin-only commands.

Config = {}

-- The chat command, without the slash.
Config.Command = 'gps'

-- Extra words that clear the waypoint. All compared in lower case.
Config.ClearWords = {
    clear = true,
    off = true,
    remove = true,
    none = true,
    delete = true,
}

-- Named places. Coords were copied from the live resource configs
-- (fp_markers, hospitals, banks, shops). Add a row to include a new name.
--   name     = what the player types, e.g. /gps pillbox
--   aliases  = other accepted spellings (optional)
--   label    = what is shown on screen when the waypoint is set
--   x, y     = map coordinates (Z is not used)
Config.Places = {
    { name = 'pillbox',        aliases = { 'hospital', 'pillboxhospital' },              label = 'Pillbox Hospital',              x = 308.19,  y = -595.35 },
    { name = 'paletohospital', aliases = { 'paletoems' },                                 label = 'Paleto Hospital',               x = -254.54, y = 6331.78 },
    { name = 'missionrow',     aliases = { 'mrpd', 'lspd', 'pd', 'police' },              label = 'Mission Row Police Department', x = 440.09,  y = -974.92 },
    { name = 'sandy',          aliases = { 'sasp', 'sandypd', 'sandyshores' },            label = 'Sandy Shores SASP',             x = 1853.1,  y = 3687.7 },
    { name = 'paleto',         aliases = { 'bcso', 'paletopd', 'paletobay' },             label = 'Paleto Bay BCSO',               x = -449.81, y = 6012.91 },
    { name = 'cityhall',       aliases = { 'hall', 'cityservices' },                      label = 'City Hall',                     x = -262.79, y = -964.18 },
    { name = 'courthouse',     aliases = { 'court', 'courtroom', 'lawyer', 'judge' },     label = 'Courthouse',                    x = 234.29,  y = -408.38 },
    { name = 'pdm',            aliases = { 'dealership', 'cars', 'vehicleshop' },         label = 'Premium Deluxe Motorsport',     x = -45.67,  y = -1098.34 },
    { name = 'luxury',         aliases = { 'luxuryshop' },                                label = 'Luxury Vehicle Shop',           x = -1255.6, y = -361.16 },
    { name = 'lsc',            aliases = { 'customs', 'mechanic', 'lsccustoms' },         label = 'Los Santos Customs',            x = -323.30, y = -128.79 },
    { name = 'lscsandy',       aliases = { 'customssandy' },                              label = 'LS Customs Sandy Shores',       x = 1180.76, y = 2640.14 },
    { name = 'lscpaleto',      aliases = { 'customspaleto' },                             label = 'LS Customs Paleto',             x = 106.21,  y = 6622.63 },
    { name = 'bennys',         aliases = { 'bennysmotorworks' },                          label = "Benny's Motorworks",           x = -203.55, y = -1311.26 },
    { name = 'scrapyard',      aliases = { 'scrap' },                                     label = 'Scrap Yard',                    x = 2403.51, y = 3127.95 },
    { name = 'pawnshop',       aliases = { 'pawn' },                                      label = 'Pawnshop',                      x = 412.34,  y = 314.81 },
    { name = 'impound',        aliases = { 'impoundlot' },                                label = 'Impound Lot',                   x = 400.45,  y = -1630.87 },
    { name = 'legion',         aliases = { 'fleeca', 'legionbank', 'legionsquare' },      label = 'Fleeca Bank (Legion Square)',   x = 149.46,  y = -1042.09 },
    { name = 'pacific',        aliases = { 'pacificbank', 'downtownbank' },               label = 'Pacific Standard Bank',         x = 241.44,  y = 227.19 },
    { name = 'paletobank',     aliases = {},                                              label = 'Paleto Bank',                   x = -112.22, y = 6471.01 },
    { name = 'taxi',           aliases = { 'taxidepot' },                                 label = 'Taxi Depot',                    x = 909.5,   y = -177.35 },
    { name = 'garbage',        aliases = { 'garbagedepot' },                              label = 'Garbage Depot',                 x = -321.06, y = -1545.28 }, -- FiveM Project: start ped moved onto the platform
    { name = 'bus',            aliases = { 'busdepot' },                                  label = 'Bus Depot',                     x = 462.22,  y = -641.15 },
    { name = 'tow',            aliases = { 'towing', 'towhq' },                           label = 'Towing HQ',                     x = 471.39,  y = -1311.03 },
    { name = 'trucker',        aliases = { 'truckshed', 'trucking' },                     label = 'Trucker Shed',                  x = 153.0,   y = -3211.68 },
    { name = 'news',           aliases = { 'weazel', 'weazelnews' },                      label = 'Weazel News',                   x = -598.4,  y = -929.85 },
    { name = 'youtool',        aliases = { 'hardware' },                                  label = 'YouTool',                       x = 2746.8,  y = 3473.13 },
    { name = 'casino',         aliases = { 'diamondcasino' },                             label = 'Diamond Casino',                x = 924.0,   y = 47.0 },
    { name = 'boatshop',       aliases = { 'marina', 'boats' },                           label = 'Boat Shop',                     x = -738.25, y = -1334.38 },
    { name = 'airshop',        aliases = { 'airportshop', 'planes' },                     label = 'Air Shop',                      x = -1652.76, y = -3143.4 },
    { name = 'recycle',        aliases = { 'recyclecenter' },                             label = 'Recycle Center',                x = 56.0,    y = 6471.9 },
    { name = 'diving',         aliases = { 'divingbuyer' },                               label = 'Diving Buyer',                  x = -1684.13, y = -1068.91 },
    { name = 'vineyard',       aliases = { 'wine' },                                      label = 'Vineyard',                      x = -1877.35, y = 2132.57 },
-- FiveM Project (shellrm): { name = 'forumdrive',     aliases = {},                                              label = 'Forum Drive House',             x = -14.47,  y = -1441.14 },
-- FiveM Project (shellrm): { name = 'grapeseed',      aliases = {},                                              label = 'Grapeseed House',               x = 1662.01, y = 4776.08 },
-- FiveM Project (shellrm): { name = 'paletohouse',    aliases = {},                                              label = 'Paleto Bay House',              x = -447.18, y = 6271.62 },
-- FiveM Project (shellrm): { name = 'mirrorpark',     aliases = {},                                              label = 'Mirror Park House',             x = 1060.57, y = -378.15 },
-- FiveM Project (shellrm): { name = 'vinewood',       aliases = { 'vinewoodhills' },                             label = 'Vinewood Hills House',          x = 8.68,    y = 540.13 },
    { name = 'westvinewood',   aliases = { 'westvinewoodhills' },                         label = 'West Vinewood House',           x = -1531.48, y = 433.98 },
    { name = 'delperro',       aliases = { 'delperroheights' },                           label = 'Del Perro Heights Apts',        x = -1447.35, y = -537.84 },
    { name = 'majestic',       aliases = { 'richardmajestic' },                           label = 'Richard Majestic Apts',         x = -936.15, y = -378.91 },
    { name = 'integrity',      aliases = { 'integrityway', '4integrity' },                label = '4 Integrity Way Apts',          x = -59.4,   y = -616.29 },
    { name = 'tinsel',         aliases = { 'tinseltowers' },                              label = 'Tinsel Towers Apts',            x = -614.58, y = 46.52 },
    { name = 'dnalab',         aliases = { 'dna' },                                       label = 'DNA Lab (Mission Row PD)',      x = 456.55,  y = -982.85 },
    { name = 'wantedboard',    aliases = { 'wanted', 'mostwanted' },                      label = 'Most Wanted board (Mission Row PD)', x = 442.53,  y = -995.29 }, -- FiveM Project 2026-12-04
    { name = 'evidenceroom',   aliases = { 'evidence', 'evidencedoors' },                 label = 'Evidence room doors (Mission Row PD basement)', x = 465.31,  y = -990.07 }, -- FiveM Project 2026-12-04
    { name = 'gym',            aliases = { 'musclebeach', 'musclesands' },                label = 'Gym (Muscle Beach)',            x = -1193.80, y = -1572.80 },
}
