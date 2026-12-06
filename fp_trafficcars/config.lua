-- FiveM Project: fp_trafficcars config
-- Only light cars here. Left out for size: adm3cst, avantcps, cls55trg, elusnon, elusnon2 (and all onx_* police cars).
Config = {}

Config.CheckInterval = 1500      -- ms between scans
Config.SwapChance    = 0.04      -- chance per eligible ambient car per scan (4%). Lower = rarer
Config.MaxLive       = 3         -- max custom ambient cars per player at once
Config.MinDistance   = 70.0      -- only swap cars at least this far from you (and out of sight under OutOfSightMax)
Config.OutOfSightMax = 150.0     -- beyond this distance it is swapped even if on screen
Config.DespawnDist   = 220.0     -- release our cars when this far away
Config.LockDoors     = true      -- swapped cars are locked so they are scenery, not free cars

-- weight = relative chance among these models
Config.Models = {
    { model = 'd73cs',       weight = 3 },
    { model = 'comstage2',   weight = 2 },
    { model = 'jesterst2',   weight = 2 },
    { model = 'rhinestage3', weight = 2 },
    { model = 'nbrr',        weight = 2 },
    { model = 'rt3000c',     weight = 2 },
    { model = 'rt3000d',     weight = 2 },
}

-- Only these vehicle classes are replaced (0 compacts, 1 sedans, 2 SUVs, 3 coupes, 4 muscle, 5 sports classics, 6 sports)
Config.ReplaceClasses = { [0]=true, [1]=true, [2]=true, [3]=true, [4]=true, [5]=true, [6]=true }
-- Population types swapped: 2 parked, 5 ambient driving
Config.PopTypes = { [2]=true, [5]=true }
