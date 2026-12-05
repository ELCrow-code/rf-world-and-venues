-- FiveM Project: casino doors. Use /aicoords in game to get new numbers if a spot feels off.
Config = {}

-- Outside: the Diamond Casino front doors on Vinewood Park Dr
Config.Outside = { coords = vec3(924.0, 47.0, 81.1), heading = 145.0 }

-- Inside: the casino lobby just past the doors (vanilla interior)
Config.Inside = { coords = vec3(1089.7, 206.0, -49.0), heading = 330.0 }

Config.TargetRadius = 1.6   -- size of the Left Alt spot
Config.Marker = true        -- small yellow marker on the ground at each door

Config.Blip = { sprite = 679, color = 5, scale = 0.9, label = 'Diamond Casino' }
