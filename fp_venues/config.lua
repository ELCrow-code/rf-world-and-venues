-- FiveM Project: venue doors. Every spot is "where you stand". To move one, stand at the new spot,
-- type /aicoords, and paste the numbers here (then restart fp_venues or the server).
Config = {}

Config.TargetRadius = 1.6   -- size of each Left Alt spot
Config.Marker = true        -- small marker on the ground at each door

Config.Venues = {
    {
        id = 'studio',
        label = 'Record A Studios',
        blip = { sprite = 819, color = 0, scale = 0.85 },
        -- Street door: Mad Wayne Thunder Dr, Rockford Hills (north side of the Mors Mutual building)
        outside = { coords = vec3(-841.60, -229.09, 37.26), heading = 120.0 },
        -- Inside: front desk / lobby of the vanilla Record A Studios interior (The Contract DLC)
        inside  = { coords = vec3(-1021.83, -92.39, -99.40), heading = 2.11 },
        -- Optional extra stop: the studio's rooftop
        roof    = { coords = vec3(-843.28, -236.25, 61.02), heading = 44.71 },
        markerColor = { 255, 255, 255 },
    },
    {
        id = 'club',
        label = 'Galaxy Nightclub',
        blip = { sprite = 614, color = 27, scale = 0.85 },
        -- Street door: the After Hours nightclub on Mission Row (across from the Mission Row PD block)
        outside = { coords = vec3(346.02, -977.81, 29.37), heading = 277.02 },
        -- Inside: the club's entrance hallway (vanilla After Hours interior)
        inside  = { coords = vec3(-1569.37, -3017.17, -74.41), heading = 0.32 },
        markerColor = { 170, 80, 255 },
    },
}

-- After Hours club look (bob74_ipl names). Style/podium/speakers/turntables are set by bob74_ipl already
-- (edgy style, upgraded speakers, DJ turntables). These add the light show on top.
Config.ClubLights = {
    lasers = 'purple',   -- yellow | green | white | purple   (false = off)
    neons = 'cyan',      -- yellow | white | purple | cyan    (false = off)
    bands = 'cyan',      -- yellow | green | white | cyan     (false = off)
    droplets = false,    -- yellow | green | white | purple   (false = off)
}
