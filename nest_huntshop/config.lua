-- FiveM Project: Hunting Supplies shop
Config = {}

Config.ShopId = 'nest_huntshop'
Config.Label = 'Hunting Supplies'

-- FiveM Project 2026-12-02: inside the lodge cabin 03 MLO, behind the counter area along the back wall (floor z 16.42).
-- FiveM Project 2026-12-02: the xrb-hunting sell ped stands 2.2 m further along the same counter (-675.45, 5839.62). Move it here if it floats or clips.
Config.Ped = {
    model = 'cs_hunter',
    coords = vector4(-673.90, 5838.07, 17.42, 135.0), -- FiveM Project 2026-12-02: behind the new shop counter, faces the door (was -672.98, 5837.08; originally outside -675.54, 5831.54, 17.33, 225.0)
}

Config.Blip = { enabled = true, sprite = 141, colour = 25, scale = 0.75, label = 'Hunting Supplies' }

-- Items must exist in ox_inventory. skining_knife is the name xrb-hunting checks for (sic).
Config.Items = {
    { name = 'skining_knife', price = 250 },
    { name = 'water',         price = 5 },
    { name = 'sandwich',      price = 8 },
    { name = 'bandage',       price = 50 },
}
