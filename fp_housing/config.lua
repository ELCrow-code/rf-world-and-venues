-- FiveM Project: home crafting benches and storage boxes
-- Edit this file, then Restart fp_housing (or the whole server) to apply.
-- Recipes only use items that already exist in ox_inventory.
-- Durations are in milliseconds. Keep them short.

Config = {}

-- How close you need to be (metres) to use a bench or a box.
Config.InteractDistance = 2.0

-- Crafting benches. The model must also be in qbx_properties
-- config/client.lua under the Workshop decorating category.
-- Anyone with a key to the home (owner or keyholder) can craft.
Config.Benches = {
    ['gr_prop_gr_bench_02a'] = { label = 'Crafting Bench', price = 1500 }, -- FiveM Project: price
    ['gr_prop_gr_bench_04b'] = { label = 'Large Crafting Bench', price = 2500 }, -- FiveM Project: price
    ['imp_prop_impexp_mechbench'] = { label = 'Mechanic Bench', price = 2000 }, -- FiveM Project: price
    ['prop_toolchest_05'] = { label = 'Tool Chest Bench', price = 1000 }, -- FiveM Project: price
}

-- Storage boxes. Each placed box gets its own persistent ox_inventory stash.
-- The model must also be in qbx_properties config/client.lua under Storage Boxes.
-- slots = inventory slots, maxWeight is in grams (100000 = 100 kg).
-- FiveM Project: price = cost to place (bank first, then cash). Max boxes per property below.
Config.MaxBoxesPerProperty = 10
Config.Boxes = {
    ['v_res_tre_storagebox'] = { label = 'Storage Chest', price = 1000, slots = 30, maxWeight = 60000 },
    ['prop_box_wood02a'] = { label = 'Wooden Crate', price = 500, slots = 20, maxWeight = 40000 },
    ['prop_box_wood05a'] = { label = 'Large Wooden Crate', price = 800, slots = 25, maxWeight = 50000 },
    ['prop_cabinet_01'] = { label = 'Storage Cabinet', price = 2000, slots = 40, maxWeight = 80000 },
    ['prop_cabinet_02b'] = { label = 'Wide Cabinet', price = 2000, slots = 40, maxWeight = 80000 },
    ['v_res_tre_wardrobe'] = { label = 'Wardrobe', price = 2000, slots = 40, maxWeight = 80000 },
    ['v_res_tre_storageunit'] = { label = 'Storage Unit', price = 1500, slots = 35, maxWeight = 70000 },
    ['p_v_43_safe_s'] = { label = 'Safe', price = 5000, slots = 15, maxWeight = 25000 },
    ['prop_ld_int_safe_01'] = { label = 'Floor Safe', price = 5000, slots = 15, maxWeight = 25000 },
    ['prop_crate_11d'] = { label = 'Plastic Crate', price = 500, slots = 20, maxWeight = 35000 },
}

-- FiveM Project: placed safes that can be cracked with a lockpick.
Config.SafeModels = {
    ['p_v_43_safe_s'] = true,
    ['prop_ld_int_safe_01'] = true,
}

-- FiveM Project: safe-cracking minigame (same ox_lib skill check as fp_breakin).
-- expert_lockpick is the easiest. A regular lockpick can snap on a failed try.
Config.SafeCrack = {
    GrantSeconds = 60,
    PlayerCooldown = 45,
    BreakChanceFail = 30,
    AlertChanceSuccess = 0, -- FiveM Project: no police alerts
    AlertChanceFail = 0, -- FiveM Project: no police alerts
    Difficulty = {
        expert_lockpick = { 'easy', 'easy', 'medium' },
        lockpick = { 'medium', 'medium', 'hard', 'hard' },
    },
}

-- Home-bench recipes. The public Workbench at LS Customs and the gang
-- weapons bench are not changed. These are legal / useful home crafts.
-- ingredients is itemName = count. count is how many you get.
Config.Recipes = {
    { name = 'lockpick', label = 'Lockpick', ingredients = { metalscrap = 4, plastic = 2 }, duration = 4000, count = 2 },
    { name = 'advancedlockpick', label = 'Advanced Lockpick', ingredients = { metalscrap = 8, steel = 4, copper = 3, plastic = 2 }, duration = 8000, count = 1 },
    { name = 'screwdriverset', label = 'Screwdriver Set', ingredients = { metalscrap = 6, plastic = 3 }, duration = 5000, count = 1 },
    { name = 'cleaningkit', label = 'Cleaning Kit', ingredients = { plastic = 3, rubber = 2 }, duration = 4000, count = 1 },
    { name = 'repairkit', label = 'Repair Kit', ingredients = { metalscrap = 10, steel = 5, rubber = 3 }, duration = 8000, count = 1 },
    { name = 'advancedrepairkit', label = 'Advanced Repair Kit', ingredients = { steel = 8, aluminum = 5, copper = 3, rubber = 3 }, duration = 10000, count = 1 },
    { name = 'bandage', label = 'Bandage', ingredients = { plastic = 3 }, duration = 3000, count = 2 },
    { name = 'firstaid', label = 'First Aid', ingredients = { bandage = 3, plastic = 2 }, duration = 6000, count = 1 },
    { name = 'ifaks', label = 'IFAK', ingredients = { firstaid = 1, painkillers = 1, bandage = 2 }, duration = 8000, count = 1 },
    { name = 'radiocell', label = 'AAA Cells', ingredients = { copper = 1, plastic = 1 }, duration = 3000, count = 2 },
    { name = 'empty_weed_bag', label = 'Empty Weed Bag', ingredients = { plastic = 2 }, duration = 3000, count = 5 },
    { name = 'jerry_can', label = 'Jerrycan', ingredients = { steel = 4, metalscrap = 6, rubber = 2 }, duration = 7000, count = 1 },
}

-- FiveM Project: PRICING RULE. Plain decoration is free. Only interactive items cost money:
-- crafting benches (Config.Benches), storage boxes / wardrobes / safes (Config.Boxes) and
-- stoves (Config.Stoves). price = 0 or no price means free. Paid from bank first, then cash.

-- FiveM Project: stoves. Every model listed here gets a "Cook" option (ox_target) inside a home
-- where the player has a key. price = cost to place one from the Kitchen decorating menu.
-- The model must also be in qbx_properties config/client.lua under Kitchen.
Config.Stoves = {
    ['prop_cooker_03'] = { label = 'Stove', price = 800 },
    ['v_res_tre_stove'] = { label = 'Kitchen Stove', price = 1200 },
}

-- FiveM Project: stove models that already come built into house interiors (no price, cannot be placed).
-- They get the same Cook option inside a home where the player has a key.
Config.BuiltInStoves = {
    'prop_cooker_02',
    'prop_cooker_01',
    'v_res_tre_stove',
    'prop_cooker_03',
}

-- FiveM Project: what a stove can cook (same recipes as the Rockford Plaza kitchen,
-- rf_rockford01_mlo). raw item -> cooked item, seconds = cooking time.
Config.CookRecipes = {
    { raw = 'cow_meat',     cooked = 'burger',   label = 'Grill a burger',           seconds = 6 },
    { raw = 'pig_meat',     cooked = 'hotdog',   label = 'Cook a hotdog',            seconds = 5 },
    { raw = 'chicken_meat', cooked = 'sandwich', label = 'Make a chicken sandwich',  seconds = 5 },
}
