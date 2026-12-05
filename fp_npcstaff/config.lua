-- FiveM Project: store and job staff NPCs for The Nest (2026-11-28)
--
-- How to tweak:
--   * Turn the whole resource off: set Config.Enabled = false
--   * Disable one spot: set enabled = false on that entry (or delete it)
--   * Move a spot: stand where the ped should be, type /aicoords, paste the vec4
--   * Models and props are vanilla GTA only (no custom/paid assets)
--
-- Peds are decorative. Existing shop targets, duty markers and menus still work.
-- Outdoor job starts that have no counter get a small stand or table in front of the ped.

Config = {}

Config.Enabled = true
Config.SpawnDistance = 100.0 -- only spawn a ped when a player is this close (metres)

-- Optional default for outdoor stands. Individual entries can override with propOffset.
Config.PropOffset = 0.85

--[[
  Each entry:
    id        unique name (used when you want to find or disable one spot)
    label     what this person is, and where
    enabled   false = skip this spot
    model     vanilla ped model name
    coords    vec4(x, y, z, heading)
    scenario  optional standing animation
    prop      optional vanilla prop name (placed in front of the ped)
    propOffset  metres in front of the ped (defaults to Config.PropOffset)
]]

Config.Staff = {
    ----------------------------------------------------------------------
    -- 24/7 clerks (behind the existing counter; no extra prop)
    ----------------------------------------------------------------------
    {
        id = '247_strawberry',
        label = '24/7 clerk, Innocence Blvd (Strawberry)',
        enabled = true,
        model = 'mp_m_shopkeep_01',
        coords = vec4(25.70, -1347.30, 29.49, 268.2),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = '247_chumash_ineseno',
        label = '24/7 clerk, Ineseno Road (Chumash)',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(-3038.71, 585.90, 7.90, 211.4),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = '247_chumash_barbareno',
        label = '24/7 clerk, Barbareno Rd (Chumash)',
        enabled = true,
        model = 'mp_m_shopkeep_01',
        coords = vec4(-3241.47, 1001.14, 12.83, 232.5),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        -- Paleto 24/7 uses the briantu_paleto247 interior. If this clerk is off
        -- the counter, stand in the right spot, type /aicoords, and replace this vec4.
        id = '247_paleto',
        label = '24/7 clerk, Paleto Bay',
        enabled = true,
        model = 's_f_m_sweatshop_01',
        coords = vec4(1728.66, 6414.16, 35.03, 341.1),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = '247_grapeseed',
        label = '24/7 clerk, Grapeseed',
        enabled = true,
        model = 'mp_m_shopkeep_01',
        coords = vec4(1697.99, 4924.40, 42.06, 158.6),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = '247_sandy',
        label = '24/7 clerk, Sandy Shores',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(1961.48, 3739.96, 32.34, 288.8),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = '247_harmony',
        label = '24/7 clerk, Harmony (Route 68)',
        enabled = true,
        model = 'mp_m_shopkeep_01',
        coords = vec4(547.79, 2671.79, 42.15, 127.3),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = '247_senora',
        label = '24/7 clerk, Grand Senora Desert',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(2679.25, 3280.12, 55.24, 259.4),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = '247_tataviam',
        label = '24/7 clerk, Tataviam Mountains',
        enabled = true,
        model = 'mp_m_shopkeep_01',
        coords = vec4(2557.94, 382.05, 108.62, 229.1),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = '247_clinton',
        label = '24/7 clerk, Clinton Ave (Downtown Vinewood)',
        enabled = true,
        model = 's_f_m_sweatshop_01',
        coords = vec4(373.55, 325.56, 103.56, 330.1),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },

    ----------------------------------------------------------------------
    -- Liquor store clerks (behind the existing counter; no extra prop)
    ----------------------------------------------------------------------
    {
        id = 'liquor_mirrorpark',
        label = 'Liquor clerk, Mirror Park',
        enabled = true,
        model = 's_f_y_bartender_01',
        coords = vec4(1135.808, -982.281, 46.415, 266.3),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'liquor_vespucci',
        label = 'Liquor clerk, San Andreas Ave (Vespucci)',
        enabled = true,
        model = 's_m_m_cntrybar_01',
        coords = vec4(-1222.915, -906.983, 12.326, 145.0),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'liquor_morningwood',
        label = 'Liquor clerk, Morningwood',
        enabled = true,
        model = 's_f_y_bartender_01',
        coords = vec4(-1487.553, -379.107, 40.163, 53.8),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'liquor_banham',
        label = 'Liquor clerk, Banham Canyon',
        enabled = true,
        model = 's_m_m_cntrybar_01',
        coords = vec4(-2968.243, 390.910, 15.043, 90.5),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'liquor_harmony',
        label = 'Liquor clerk, Harmony',
        enabled = true,
        model = 's_f_y_bartender_01',
        coords = vec4(1166.024, 2708.930, 38.157, 356.7),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'liquor_sandy',
        label = 'Liquor clerk, Sandy Shores',
        enabled = true,
        model = 's_m_m_cntrybar_01',
        coords = vec4(1392.562, 3604.684, 34.980, 19.1),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },

    ----------------------------------------------------------------------
    -- YouTool and Ammunation (existing counters; no extra prop)
    ----------------------------------------------------------------------
    {
        id = 'youtool_harmony',
        label = 'YouTool clerk, Harmony warehouse',
        enabled = true,
        model = 's_m_m_lathandy_01',
        coords = vec4(2748.00, 3473.00, 55.67, 276.2),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        -- Location and target share the same coords, so this heading is a best guess.
        id = 'youtool_lamesa',
        label = 'YouTool clerk, La Mesa',
        enabled = true,
        model = 's_m_m_autoshop_01',
        coords = vec4(342.99, -1297.46, 32.51, 180.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        id = 'ammu_littleseoul',
        label = 'Ammunation clerk, Little Seoul',
        enabled = true,
        model = 's_m_y_ammucity_01',
        coords = vec4(-662.180, -934.961, 21.829, 55.7),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'ammu_cypress',
        label = 'Ammunation clerk, Cypress Flats',
        enabled = true,
        model = 's_m_y_ammucity_01',
        coords = vec4(810.25, -2157.60, 29.62, 237.1),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'ammu_sandy',
        label = 'Ammunation clerk, Sandy Shores',
        enabled = true,
        model = 's_m_y_ammucity_01',
        coords = vec4(1693.44, 3760.16, 34.71, 5.2),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'ammu_paleto',
        label = 'Ammunation clerk, Paleto Bay',
        enabled = true,
        model = 's_m_y_ammucity_01',
        coords = vec4(-330.24, 6083.88, 31.45, 358.3),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'ammu_hawick',
        label = 'Ammunation clerk, Hawick',
        enabled = true,
        model = 's_m_y_ammucity_01',
        coords = vec4(252.63, -50.00, 69.94, 172.3),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'ammu_legion',
        label = 'Ammunation clerk, Legion Square',
        enabled = true,
        model = 's_m_y_ammucity_01',
        coords = vec4(22.56, -1109.89, 29.80, 18.1),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'ammu_tataviam',
        label = 'Ammunation clerk, Tataviam Mountains',
        enabled = true,
        model = 's_m_y_ammucity_01',
        coords = vec4(2567.69, 294.38, 108.73, 221.3),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'ammu_chumash',
        label = 'Ammunation clerk, Chumash',
        enabled = true,
        model = 's_m_y_ammucity_01',
        coords = vec4(-1117.58, 2698.61, 18.55, 359.0),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },
    {
        id = 'ammu_lamesa',
        label = 'Ammunation clerk, La Mesa',
        enabled = true,
        model = 's_m_y_ammucity_01',
        coords = vec4(842.44, -1033.42, 28.19, 226.0),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
    },

    ----------------------------------------------------------------------
    -- Other shops
    ----------------------------------------------------------------------
    {
        id = 'blackmarket_alta',
        label = 'Black market dealer, Alta rooftop',
        enabled = true,
        model = 's_m_y_dealer_01',
        coords = vec4(309.09, -913.75, 56.46, 90.0),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
        prop = 'prop_table_08',
        propOffset = 0.90,
    },
    {
        id = 'pawn_clinton',
        label = 'Pawn shop clerk, Clinton Ave (Downtown Vinewood)',
        enabled = true,
        model = 'a_m_y_business_02',
        coords = vec4(412.34, 314.81, 103.13, 207.0),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },

    ----------------------------------------------------------------------
    -- Clothing, barber, tattoo, plastic surgeon (illenium-appearance stores)
    ----------------------------------------------------------------------
    {
        id = 'clothes_grapeseed',
        label = 'Clothing clerk, Grapeseed',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(1693.20, 4828.11, 42.07, 188.66),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_ponsonbys_rockford',
        label = 'Clothing clerk, Ponsonbys Rockford Hills',
        enabled = true,
        model = 's_f_m_shop_high',
        coords = vec4(-705.50, -149.22, 37.42, 122.0),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_delperro',
        label = 'Clothing clerk, Del Perro',
        enabled = true,
        model = 's_f_y_shop_mid',
        coords = vec4(-1192.61, -768.40, 17.32, 216.6),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_sinner',
        label = 'Clothing clerk, Sinner Street',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(425.91, -801.03, 29.49, 177.79),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_ponsonbys_burton',
        label = 'Clothing clerk, Ponsonbys Burton',
        enabled = true,
        model = 's_f_m_shop_high',
        coords = vec4(-168.73, -301.41, 39.73, 238.67),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_innocence',
        label = 'Clothing clerk, Innocence Blvd',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(75.39, -1398.28, 29.38, 6.73),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_southrockford',
        label = 'Clothing clerk, South Rockford Drive',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(-827.39, -1075.93, 11.33, 294.31),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_ponsonbys_morningwood',
        label = 'Clothing clerk, Ponsonbys Morningwood',
        enabled = true,
        model = 's_f_m_shop_high',
        coords = vec4(-1445.86, -240.78, 49.82, 36.17),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_paleto',
        label = 'Clothing clerk, Paleto Bay',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(9.22, 6515.74, 31.88, 131.27),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_harmony',
        label = 'Clothing clerk, Harmony',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(615.35, 2762.72, 42.09, 170.51),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_route68',
        label = 'Clothing clerk, Route 68',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(1191.61, 2710.91, 38.22, 269.96),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_chumash',
        label = 'Clothing clerk, Chumash',
        enabled = true,
        model = 's_f_y_shop_mid',
        coords = vec4(-3171.32, 1043.56, 20.86, 334.3),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_greatocean',
        label = 'Clothing clerk, Great Ocean Highway',
        enabled = true,
        model = 's_f_y_shop_low',
        coords = vec4(-1105.52, 2707.79, 19.11, 317.19),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_vespucci',
        label = 'Clothing clerk, Vespucci Canals',
        enabled = true,
        model = 's_f_y_shop_mid',
        coords = vec4(-1119.24, -1440.60, 5.23, 300.5),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'clothes_rockfordblvd',
        label = 'Clothing clerk, Rockford Blvd',
        enabled = true,
        model = 's_f_y_shop_mid',
        coords = vec4(124.82, -224.36, 54.56, 335.41),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'barber_rockford',
        label = 'Barber, Rockford Hills',
        enabled = true,
        model = 's_m_m_hairdress_01',
        coords = vec4(-814.22, -183.70, 37.57, 116.91),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'barber_davis',
        label = 'Barber, Davis',
        enabled = true,
        model = 's_m_m_hairdress_01',
        coords = vec4(136.78, -1708.40, 29.29, 144.19),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'barber_vespucci',
        label = 'Barber, Vespucci',
        enabled = true,
        model = 's_m_m_hairdress_01',
        coords = vec4(-1282.57, -1116.84, 6.99, 89.25),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'barber_sandy',
        label = 'Barber, Sandy Shores',
        enabled = true,
        model = 's_m_m_hairdress_01',
        coords = vec4(1931.41, 3729.73, 32.84, 212.08),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'barber_mirrorpark',
        label = 'Barber, Mirror Park',
        enabled = true,
        model = 's_m_m_hairdress_01',
        coords = vec4(1212.80, -472.90, 65.20, 60.94),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'barber_hawick',
        label = 'Barber, Hawick',
        enabled = true,
        model = 's_m_m_hairdress_01',
        coords = vec4(-32.90, -152.30, 56.10, 335.22),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'barber_paleto',
        label = 'Barber, Paleto Bay',
        enabled = true,
        model = 's_m_m_hairdress_01',
        coords = vec4(-278.10, 6228.50, 30.70, 49.32),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'tattoo_elrancho',
        label = 'Tattoo artist, El Rancho Blvd',
        enabled = true,
        model = 'u_m_y_tattoo_01',
        coords = vec4(1324.40, -1649.85, 51.27, 129.7), -- FiveM Project: moved behind counter
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'tattoo_vespucci',
        label = 'Tattoo artist, Vespucci',
        enabled = true,
        model = 'u_m_y_tattoo_01',
        coords = vec4(-1154.01, -1425.31, 4.95, 23.21),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'tattoo_vinewood',
        label = 'Tattoo artist, Vinewood',
        enabled = true,
        model = 'u_m_y_tattoo_01',
        coords = vec4(322.62, 180.34, 103.59, 156.2),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'tattoo_chumash',
        label = 'Tattoo artist, Chumash',
        enabled = true,
        model = 'u_m_y_tattoo_01',
        coords = vec4(-3169.52, 1074.86, 20.83, 253.29),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'tattoo_sandy',
        label = 'Tattoo artist, Sandy Shores',
        enabled = true,
        model = 'u_m_y_tattoo_01',
        coords = vec4(1864.10, 3747.91, 33.03, 17.23),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'tattoo_paleto',
        label = 'Tattoo artist, Paleto Bay',
        enabled = true,
        model = 'u_m_y_tattoo_01',
        coords = vec4(-294.24, 6200.12, 31.49, 195.72),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'surgeon_pillbox',
        label = 'Plastic surgeon, Pillbox Hill',
        enabled = true,
        model = 's_m_m_doctor_01',
        coords = vec4(298.78, -572.81, 43.26, 114.27),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },

    ----------------------------------------------------------------------
    -- Vehicle shops
    ----------------------------------------------------------------------
    {
        -- Along the office wall, out of the showroom vehicle spots.
        id = 'pdm_sales',
        label = 'Salesperson, Premium Deluxe Motorsport',
        enabled = true,
        model = 'a_m_y_business_03',
        coords = vec4(-32.18, -1096.95, 26.42, 70.0),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        id = 'pdm_finance',
        label = 'Finance clerk, Premium Deluxe Motorsport',
        enabled = true,
        model = 'a_m_m_business_01',
        coords = vec4(-29.53, -1103.67, 26.42, 250.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        -- Luxury Morningwood already has the fp_jobs car dealer desk ped.
        id = 'marina_shop',
        label = 'Boat clerk, Puerto Del Sol Marina',
        enabled = true,
        model = 'a_m_y_jetski_01',
        coords = vec4(-738.25, -1334.38, 1.60, 140.0),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
        prop = 'prop_table_03',
    },
    {
        id = 'air_shop',
        label = 'Aircraft clerk, Los Santos International',
        enabled = true,
        model = 's_m_m_pilot_01',
        coords = vec4(-1652.76, -3143.40, 13.99, 330.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
        prop = 'prop_table_03',
    },
    {
        id = 'larrys_sales',
        label = "Salesperson, Larry's Vehicle Sales (Sandy Shores)",
        enabled = true,
        model = 's_m_m_autoshop_02',
        coords = vec4(1213.31, 2735.40, 38.27, 182.5),
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT',
        prop = 'prop_table_03',
    },

    ----------------------------------------------------------------------
    -- Job starts and duty desks
    ----------------------------------------------------------------------
    {
        id = 'bus_depot',
        label = 'Bus dispatcher, Dashound depot',
        enabled = true,
        model = 's_m_m_gentransport',
        coords = vec4(462.22, -641.15, 28.45, 175.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
        prop = 'prop_table_03',
    },
    {
        id = 'tow_hayes',
        label = 'Tow dispatcher, Hayes Autos',
        enabled = true,
        model = 's_m_m_autoshop_01',
        coords = vec4(471.39, -1311.03, 29.21, 114.5),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
        prop = 'prop_toolchest_01',
    },
    {
        id = 'mechanic_lsc_vinewood',
        label = 'Mechanic, Los Santos Customs (Vinewood duty desk)',
        enabled = true,
        model = 's_m_y_xmech_01',
        coords = vec4(-323.30, -128.79, 39.02, 160.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        id = 'recycle_paleto_gate',
        label = 'Recycling yard worker, Paleto Bay entrance',
        enabled = true,
        model = 's_m_y_construct_02',
        coords = vec4(56.00, 6471.90, 31.00, 44.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
        prop = 'prop_table_03',
    },
    {
        id = 'recycle_warehouse_duty',
        label = 'Recycling supervisor, warehouse duty desk',
        enabled = true,
        model = 's_m_m_dockwork_01',
        coords = vec4(1048.45, -3100.80, -39.00, 88.02),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
        prop = 'prop_table_03',
    },
    {
        -- Offset from the Weazel News door teleport so the entrance stays clear.
        id = 'news_weazel',
        label = 'Receptionist, Weazel News',
        enabled = true,
        model = 'a_f_y_business_01',
        coords = vec4(-597.00, -927.40, 23.86, 180.0),
        scenario = 'WORLD_HUMAN_STAND_MOBILE',
    },
    {
        -- Processing already has the fp_jobs wine buyer. This is the harvest start.
        id = 'vineyard_foreman',
        label = 'Vineyard foreman, harvest start',
        enabled = true,
        model = 'a_m_o_salton_01',
        coords = vec4(-1877.35, 2132.57, 127.93, 90.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
        prop = 'prop_fruitstand_b',
    },

    ----------------------------------------------------------------------
    -- Police duty and armoury
    ----------------------------------------------------------------------
    {
        id = 'duty_mrpd',
        label = 'Desk sergeant, Mission Row PD duty',
        enabled = true,
        model = 's_m_y_cop_01',
        coords = vec4(440.085, -974.924, 30.689, 180.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        id = 'duty_paleto',
        label = 'Desk sergeant, Paleto Bay Sheriff duty',
        enabled = true,
        model = 's_m_y_sheriff_01',
        coords = vec4(-449.811, 6012.909, 31.815, 45.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        id = 'duty_sandy',
        label = 'Desk sergeant, Sandy Shores station duty',
        enabled = true,
        model = 's_m_y_sheriff_01',
        coords = vec4(1853.10, 3687.70, 34.27, 30.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        -- Stood a little off the armory target so the locker still opens.
        id = 'armory_mrpd',
        label = 'Armorer, Mission Row PD',
        enabled = true,
        model = 's_m_y_cop_01',
        coords = vec4(454.30, -980.03, 30.69, 90.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        id = 'armory_paleto',
        label = 'Armorer, Paleto Bay Sheriff',
        enabled = true,
        model = 's_m_y_sheriff_01',
        coords = vec4(-447.80, 6012.40, 31.72, 225.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        id = 'armory_sandy',
        label = 'Armorer, Sandy Shores station',
        enabled = true,
        model = 's_m_y_sheriff_01',
        coords = vec4(1859.40, 3688.10, 34.27, 210.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },

    ----------------------------------------------------------------------
    -- EMS duty and hospital check-in
    ----------------------------------------------------------------------
    {
        id = 'ems_duty_pillbox',
        label = 'EMS supervisor, Pillbox duty desk',
        enabled = true,
        model = 's_m_m_paramedic_01',
        coords = vec4(311.18, -599.25, 43.29, 70.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        id = 'ems_duty_paleto',
        label = 'EMS supervisor, Paleto hospital duty desk',
        enabled = true,
        model = 's_m_m_paramedic_01',
        coords = vec4(-254.88, 6324.50, 32.58, 226.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        id = 'hospital_checkin_pillbox',
        label = 'Receptionist, Pillbox check-in',
        enabled = true,
        model = 's_f_y_scrubs_01',
        coords = vec4(308.19, -595.35, 43.29, 70.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
    {
        id = 'hospital_checkin_paleto',
        label = 'Receptionist, Paleto hospital check-in',
        enabled = true,
        model = 's_f_y_scrubs_01',
        coords = vec4(-254.54, 6331.78, 32.43, 140.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
    },
}
