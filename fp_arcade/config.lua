-- FiveM Project: Videogeddon (La Mesa) door into the Casino Heist arcade interior.
-- Use /aicoords in game if a spot feels off. Do not snap interior Z to the ground:
-- the street is ~70 m above, and a ground probe can pull the player out of the arcade.

Config = {}

-- Outside: Videogeddon door on the east side of the building (Popular St courtyard).
-- Heading 89.8 faces away from the door on the way out. Marker sits at Z - 0.98.
Config.Outside = { coords = vec3(759.41, -816.14, 26.30), heading = 89.8 }

-- Inside: official Casino Heist arcade entrance used by Online Interiors
-- (interior origin is 2732.0, -380.0, -50.0). Heading 188 faces into the room.
Config.Inside = { coords = vec3(2737.90, -374.60, -47.99), heading = 188.0 }

Config.TargetRadius = 1.6
Config.Marker = true
