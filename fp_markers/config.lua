-- FiveM Project: ground circle markers at interactive points.
-- Style matches the casino and venue door markers (type 1 cylinder, 1.0 x 1.0 x 0.3).
-- Coords were copied from the live resource configs / spots.json / dealers table.
-- Points that already have a door marker (casino entrance, music venues) are left out.
-- Job destinations that are not a fixed desk (taxi pickups, grape bushes, tow jobs,
-- trucker drop-offs, coral spots) are left out. Trucker HQ already draws its own marker.

Config = {}

Config.DrawDistance = 25.0
Config.LabelDistance = 5.0
Config.DefaultEnabled = true

-- Category colors (RGB). Alpha is 120, same as the door markers.
Config.Colors = {
    jobs = { 59, 130, 246 },       -- blue: civilian jobs and desks
    shops = { 40, 200, 80 },       -- green: stores, garages, crafting, casino wheel
    criminal = { 220, 40, 40 },    -- red: labs, dealers, gang spots, black market
    emergency = { 0, 180, 220 },   -- cyan: police and EMS
    housing = { 232, 176, 40 },    -- gold: houses and apartments for sale / owned
}

-- { category, label, coords = vec3(x, y, z) }
Config.Markers = {
    ---------------------------------------------------------------------
    -- Jobs
    ---------------------------------------------------------------------
    { category = 'jobs', label = 'City Hall', coords = vec3(-262.79, -964.18, 30.22) },
    -- FiveM Project: lawyer moved to the courthouse entrance; judge to the courtroom interior.
    { category = 'jobs', label = 'Lawyer', coords = vec3(230.20, -405.14, 48.11) },
    { category = 'jobs', label = "Judge's Desk", coords = vec3(241.95, -426.41, -22.82) },
    { category = 'jobs', label = 'Hotdog Vendor', coords = vec3(39.31, -1005.54, 29.48) },
    { category = 'jobs', label = 'Wine Buyer', coords = vec3(-1926.5, 2062.0, 140.8) },
    { category = 'jobs', label = 'Vineyard', coords = vec3(-1877.35, 2132.57, 127.93) },
    { category = 'jobs', label = 'Vineyard Processing', coords = vec3(-1928.8, 2059.75, 141.0) },
    { category = 'jobs', label = 'Luxury Dealer Desk', coords = vec3(-1258.0, -357.5, 36.91) },
    { category = 'jobs', label = 'Vehicle Dealer Boss Menu', coords = vec3(-27.47, -1107.13, 27.27) },
    { category = 'jobs', label = 'Mechanic Clock In', coords = vec3(-323.30, -128.79, 39.02) },
    { category = 'jobs', label = 'Mechanic Stash', coords = vec3(-319.19, -131.90, 37.98) },
    { category = 'jobs', label = 'Mechanic Vehicles', coords = vec3(-370.51, -107.88, 38.35) },
    { category = 'jobs', label = 'Mechanic Boss Menu', coords = vec3(-321.25, -130.35, 39.0) },
    { category = 'jobs', label = 'Taxi Depot', coords = vec3(909.5, -177.35, 74.22) },
    { category = 'jobs', label = 'Taxi Garage', coords = vec3(895.3, -179.35, 75.0) },
    { category = 'jobs', label = 'Taxi Boss Menu', coords = vec3(907.24, -150.19, 74.17) },
    { category = 'jobs', label = 'Real Estate Boss Menu', coords = vec3(-716.11, 261.21, 84.14) },
    { category = 'jobs', label = 'Garbage Depot', coords = vec3(-321.06, -1545.28, 31.02) }, -- FiveM Project: start ped moved onto the platform
    { category = 'jobs', label = 'Bus Depot', coords = vec3(462.22, -641.15, 28.45) },
    { category = 'jobs', label = 'Towing HQ', coords = vec3(471.39, -1311.03, 29.21) },
    { category = 'jobs', label = 'Tow Flatbed', coords = vec3(489.65, -1331.82, 29.33) },
    { category = 'jobs', label = 'Recycle Center', coords = vec3(56.0, 6471.9, 31.0) },
    { category = 'jobs', label = 'Recycle Clock In', coords = vec3(1048.45, -3100.8, -39.0) },
    { category = 'jobs', label = 'Recycle Drop-off', coords = vec3(1048.224, -3097.071, -38.999) },
    { category = 'jobs', label = 'Weazel News', coords = vec3(-598.4, -929.85, 24.0) },
    { category = 'jobs', label = 'Weazel News Vehicles', coords = vec3(-557.0, -925.25, 24.0) },
    { category = 'jobs', label = 'Weazel News Helipad', coords = vec3(-583.08, -930.55, 36.83) },
    { category = 'jobs', label = 'Scrap Yard', coords = vec3(2403.51, 3127.95, 48.15) },
    { category = 'jobs', label = 'Scrap Yard Delivery', coords = vec3(2351.5, 3132.96, 48.2) },
    { category = 'jobs', label = 'Diving Buyer', coords = vec3(-1684.13, -1068.91, 13.15) },

    ---------------------------------------------------------------------
    -- Shops, public garages, crafting, casino wheel
    ---------------------------------------------------------------------
    { category = 'shops', label = '24/7', coords = vec3(25.06, -1347.32, 29.5) },
    { category = 'shops', label = '24/7', coords = vec3(-3039.18, 585.13, 7.91) },
    { category = 'shops', label = '24/7', coords = vec3(-3242.2, 1000.58, 12.83) },
    { category = 'shops', label = '24/7', coords = vec3(1728.39, 6414.95, 35.04) },
    { category = 'shops', label = '24/7', coords = vec3(1698.37, 4923.43, 42.06) },
    { category = 'shops', label = '24/7', coords = vec3(1960.54, 3740.28, 32.34) },
    { category = 'shops', label = '24/7', coords = vec3(548.5, 2671.25, 42.16) },
    { category = 'shops', label = '24/7', coords = vec3(2678.29, 3279.94, 55.24) },
    { category = 'shops', label = '24/7', coords = vec3(2557.19, 381.4, 108.62) },
    { category = 'shops', label = '24/7', coords = vec3(373.13, 326.29, 103.57) },
    { category = 'shops', label = 'Liquor Store', coords = vec3(1134.9, -982.34, 46.41) },
    { category = 'shops', label = 'Liquor Store', coords = vec3(-1222.33, -907.82, 12.43) },
    { category = 'shops', label = 'Liquor Store', coords = vec3(-1486.67, -378.46, 40.26) },
    { category = 'shops', label = 'Liquor Store', coords = vec3(-2967.0, 390.9, 15.14) },
    { category = 'shops', label = 'Liquor Store', coords = vec3(1165.95, 2710.20, 38.26) },
    { category = 'shops', label = 'Liquor Store', coords = vec3(1393.0, 3605.95, 35.11) },
    { category = 'shops', label = 'Liquor Store', coords = vec3(-1393.409, -606.624, 30.319) },
    { category = 'shops', label = 'YouTool', coords = vec3(2746.8, 3473.13, 55.67) },
    { category = 'shops', label = 'YouTool', coords = vec3(342.99, -1298.26, 32.51) },
    { category = 'shops', label = 'Ammunation', coords = vec3(-660.92, -934.10, 21.94) },
    { category = 'shops', label = 'Ammunation', coords = vec3(808.86, -2158.50, 29.73) },
    { category = 'shops', label = 'Ammunation', coords = vec3(1693.57, 3761.60, 34.82) },
    { category = 'shops', label = 'Ammunation', coords = vec3(-330.29, 6085.54, 31.57) },
    { category = 'shops', label = 'Ammunation', coords = vec3(252.85, -51.62, 70.0) },
    { category = 'shops', label = 'Ammunation', coords = vec3(23.68, -1106.46, 29.91) },
    { category = 'shops', label = 'Ammunation', coords = vec3(2566.59, 293.13, 108.85) },
    { category = 'shops', label = 'Ammunation', coords = vec3(-1117.61, 2700.26, 18.67) },
    { category = 'shops', label = 'Ammunation', coords = vec3(841.05, -1034.76, 28.31) },
    { category = 'shops', label = 'Pawnshop', coords = vec3(412.34, 314.81, 103.13) },
    { category = 'shops', label = 'Workbench', coords = vec3(-345.375, -130.687, 39.01) },
    -- FiveM Project 2026-12-04: removed unused green circle and text. Was: { category = 'shops', label = 'Premium Deluxe Motorsport', coords = vec3(-45.67, -1098.34, 26.42) },
    { category = 'shops', label = 'PDM Finance', coords = vec3(-29.53, -1103.67, 26.42) },
    { category = 'shops', label = 'Luxury Vehicle Shop', coords = vec3(-1255.6, -361.16, 36.91) },
    { category = 'shops', label = 'Boat Shop', coords = vec3(-738.25, -1334.38, 1.6) },
    { category = 'shops', label = 'Air Shop', coords = vec3(-1652.76, -3143.4, 13.99) },
    -- FiveM Project: Lucky Wheel 3D label removed (2026-11-13). Wheel stays usable via ox_target.
    { category = 'shops', label = 'Car Wash', coords = vec3(25.29, -1391.96, 29.33) },
    { category = 'shops', label = 'Car Wash', coords = vec3(174.18, -1736.66, 29.35) },
    { category = 'shops', label = 'Car Wash', coords = vec3(-74.56, 6427.87, 31.44) },
    { category = 'shops', label = 'Car Wash', coords = vec3(1363.22, 3592.7, 34.92) },
    { category = 'shops', label = 'Car Wash', coords = vec3(-699.62, -932.7, 19.01) },
    { category = 'shops', label = 'Motel Parking', coords = vec3(275.58, -344.74, 45.17) },
    { category = 'shops', label = 'San Andreas Parking', coords = vec3(-330.67, -781.12, 33.96) },
    { category = 'shops', label = 'Spanish Ave Parking', coords = vec3(-1160.46, -741.04, 19.95) },
    { category = 'shops', label = 'Caesars 24 Parking', coords = vec3(68.08, 13.15, 69.21) },
    { category = 'shops', label = 'Little Seoul Parking', coords = vec3(-463.51, -808.2, 30.54) },
    { category = 'shops', label = 'Laguna Parking', coords = vec3(363.85, 297.97, 103.5) },
    { category = 'shops', label = 'Airport Parking', coords = vec3(-796.07, -2023.26, 9.17) },
    { category = 'shops', label = 'Beach Parking', coords = vec3(-1184.21, -1509.65, 4.65) },
    { category = 'shops', label = 'Motor Hotel Parking', coords = vec3(1137.77, 2663.54, 37.9) },
    { category = 'shops', label = 'Liquor Parking', coords = vec3(960.68, 3609.32, 32.98) },
    { category = 'shops', label = 'Shore Parking', coords = vec3(1726.9, 3710.38, 34.26) },
    { category = 'shops', label = 'Bell Farms Parking', coords = vec3(78.34, 6418.74, 31.28) },
    { category = 'shops', label = 'Dumbo Parking', coords = vec3(157.26, -3240.00, 7.00) },
    { category = 'shops', label = 'Pillbox Garage', coords = vec3(218.66, -804.08, 30.75) },
    { category = 'shops', label = 'Airport Hangar', coords = vec3(-1025.34, -3017.0, 13.95) },
    { category = 'shops', label = 'Higgins Helitours', coords = vec3(-722.12, -1472.74, 5.0) },
    { category = 'shops', label = 'Sandy Shores Hangar', coords = vec3(1757.74, 3296.13, 41.15) },
    { category = 'shops', label = 'LSYMC Boathouse', coords = vec3(-794.64, -1510.89, 1.6) },
    { category = 'shops', label = 'Paleto Boathouse', coords = vec3(-277.4, 6637.01, 7.5) },
    { category = 'shops', label = 'Millars Boathouse', coords = vec3(1299.02, 4216.42, 33.91) },
    { category = 'shops', label = 'Impound Lot', coords = vec3(400.45, -1630.87, 29.29) },
    { category = 'shops', label = 'Air Depot', coords = vec3(-1244.35, -3391.39, 13.94) },
    { category = 'shops', label = 'LSYMC Depot', coords = vec3(-772.71, -1431.11, 1.6) },

    ---------------------------------------------------------------------
    -- Criminal
    ---------------------------------------------------------------------
    { category = 'criminal', label = 'Black Market', coords = vec3(309.09, -913.75, 56.46) },
    { category = 'criminal', label = 'Money Launder', coords = vec3(106.24, -1280.32, 29.24) },
    { category = 'criminal', label = 'Dealer (Ricky)', coords = vec3(1977.5, 3819.5, 33.4) },
    { category = 'criminal', label = 'Dealer (Jay)', coords = vec3(-1196.0, -1580.0, 4.4) },
    { category = 'criminal', label = 'Back Room Bench', coords = vec3(484.0, -1314.0, 29.2) },
    { category = 'criminal', label = 'Meth Lab', coords = vec3(-2222.04, 303.99, 174.60) },
    { category = 'criminal', label = 'Meth Lab Exit', coords = vec3(996.91, -3200.83, -36.39) },
    { category = 'criminal', label = 'Cook Meth', coords = vec3(1006.09, -3200.59, -38.52) },
    { category = 'criminal', label = 'Bag Meth', coords = vec3(1014.25, -3194.93, -38.99) },
    { category = 'criminal', label = 'Coke Lockup', coords = vec3(198.16, -1276.92, 29.33) },
    { category = 'criminal', label = 'Coke Lockup Exit', coords = vec3(1088.81, -3187.57, -38.99) },
    { category = 'criminal', label = 'Process Coca', coords = vec3(1086.20, -3195.30, -39.20) },
    { category = 'criminal', label = 'Bag Cocaine', coords = vec3(1095.61, -3195.62, -39.13) },
    { category = 'criminal', label = 'Cook Crack', coords = vec3(1093.16, -3195.78, -39.19) },
    { category = 'criminal', label = 'Humane Labs Chemicals', coords = vec3(3559.86, 3673.90, 28.13) },
    -- FiveM Project: hidden crafting tables inside the meth lab and coke lockup (fp_crimecraft)
    { category = 'criminal', label = 'Lab Crafting Table', coords = vec3(1002.45, -3194.85, -38.99) },
    { category = 'criminal', label = 'Lab Crafting Table', coords = vec3(1100.55, -3198.40, -38.99) },
    { category = 'criminal', label = 'Lost MC Boss Menu', coords = vec3(983.69, -90.92, 74.85) },
    { category = 'criminal', label = 'Lost MC Boss Menu', coords = vec3(976.2, -100.57, 74.87) },
    { category = 'criminal', label = 'Vagos Boss Menu', coords = vec3(351.18, -2054.92, 22.09) },
    { category = 'criminal', label = 'Ballas Boss Menu', coords = vec3(104.5, -1938.5, 20.8) },
    { category = 'criminal', label = 'Families Boss Menu', coords = vec3(-14.4, -1441.4, 31.1) },
    { category = 'criminal', label = 'Cartel Boss Menu', coords = vec3(1395.4, 1141.8, 114.6) },
    { category = 'criminal', label = 'Triads Boss Menu', coords = vec3(-720.0, -925.0, 19.0) },
    { category = 'criminal', label = 'Ballas Garage', coords = vec3(98.50, -1954.49, 20.84) },
    { category = 'criminal', label = 'Families Garage', coords = vec3(-811.65, 187.49, 72.48) },
    { category = 'criminal', label = 'Lost MC Garage', coords = vec3(957.25, -129.63, 74.39) },
    { category = 'criminal', label = 'Cartel Garage', coords = vec3(1407.18, 1118.04, 114.84) },

    ---------------------------------------------------------------------
    -- Police and EMS
    ---------------------------------------------------------------------
    { category = 'emergency', label = 'LSPD Clock In', coords = vec3(440.085, -974.924, 30.689) },
    { category = 'emergency', label = 'LSPD Locker', coords = vec3(451.25, -994.28, 30.69) },
    { category = 'emergency', label = 'LSPD Changing Room', coords = vec3(454.91, -990.89, 30.69) },
    { category = 'emergency', label = 'LSPD Armory', coords = vec3(453.21, -980.03, 30.90) },
    { category = 'emergency', label = 'LSPD Garage', coords = vec3(452.0, -996.0, 26.0) },
    { category = 'emergency', label = 'LSPD Garage', coords = vec3(463.0, -1019.0, 28.0) },
    { category = 'emergency', label = 'LSPD Helipad', coords = vec3(449.168, -981.325, 43.691) },
    { category = 'emergency', label = 'LSPD Boss Menu', coords = vec3(461.45, -986.2, 30.73) },
    { category = 'emergency', label = 'LSPD Impound', coords = vec3(436.68, -1007.42, 27.32) },
    { category = 'emergency', label = 'LSPD Trash', coords = vec3(439.0907, -976.746, 30.776) },
    { category = 'emergency', label = 'LSPD Fingerprint', coords = vec3(460.9667, -989.180, 24.92) },
    { category = 'emergency', label = 'BCSO Clock In', coords = vec3(-449.811, 6012.909, 31.815) },
    { category = 'emergency', label = 'BCSO Locker', coords = vec3(-451.0, 6014.2, 31.72) },
    { category = 'emergency', label = 'BCSO Changing Room', coords = vec3(-447.0, 6015.0, 31.72) },
    { category = 'emergency', label = 'BCSO Armory', coords = vec3(-448.6, 6011.6, 31.72) },
    { category = 'emergency', label = 'BCSO Garage', coords = vec3(-455.39, 6002.02, 31.34) },
    { category = 'emergency', label = 'BCSO Helipad', coords = vec3(-475.43, 5988.353, 31.716) },
    { category = 'emergency', label = 'BCSO Boss Menu', coords = vec3(-449.1, 6013.4, 31.72) },
    { category = 'emergency', label = 'BCSO Impound', coords = vec3(-436.14, 5982.63, 31.34) },
    { category = 'emergency', label = 'SASP Clock In', coords = vec3(1853.1, 3687.7, 34.27) },
    { category = 'emergency', label = 'SASP Locker', coords = vec3(1856.4, 3690.0, 34.27) },
    { category = 'emergency', label = 'SASP Changing Room', coords = vec3(1851.0, 3691.5, 34.27) },
    { category = 'emergency', label = 'SASP Armory', coords = vec3(1858.6, 3687.4, 34.27) },
    { category = 'emergency', label = 'SASP Garage', coords = vec3(1866.7, 3694.8, 33.60) },
    { category = 'emergency', label = 'SASP Boss Menu', coords = vec3(1854.8, 3689.2, 34.27) },
    { category = 'emergency', label = 'EMS Clock In', coords = vec3(311.18, -599.25, 43.29) },
    { category = 'emergency', label = 'EMS Locker', coords = vec3(301.82, -600.99, 43.29) },
    { category = 'emergency', label = 'EMS Stash', coords = vec3(309.78, -596.6, 43.29) },
    { category = 'emergency', label = 'Medicine Cabinet', coords = vec3(306.37, -601.51, 43.28) },
    { category = 'emergency', label = 'EMS Armory', coords = vec3(309.93, -602.94, 43.29) },
    { category = 'emergency', label = 'EMS Vehicles', coords = vec3(294.578, -574.761, 43.179) },
    { category = 'emergency', label = 'Hospital Elevator', coords = vec3(298.62, -599.66, 43.29) },
    { category = 'emergency', label = 'Hospital Roof Elevator', coords = vec3(338.54, -583.88, 74.17) },
    { category = 'emergency', label = 'EMS Helipad', coords = vec3(351.58, -587.45, 74.16) },
    { category = 'emergency', label = 'EMS Boss Menu', coords = vec3(335.46, -594.52, 43.28) },
    { category = 'emergency', label = 'Paleto EMS Clock In', coords = vec3(-254.88, 6324.5, 32.58) },
    { category = 'emergency', label = 'Paleto EMS Vehicles', coords = vec3(-234.28, 6329.16, 32.15) },
    ---------------------------------------------------------------------
    -- Housing (FiveM Project: for-sale houses + existing starter apartments)
    ---------------------------------------------------------------------
-- FiveM Project (shellrm): { category = 'housing', label = 'Forum Drive House', coords = vec3(-14.47, -1441.14, 31.10) },
-- FiveM Project (shellrm): { category = 'housing', label = 'Grapeseed House', coords = vec3(1662.01, 4776.08, 42.07) },
-- FiveM Project (shellrm): { category = 'housing', label = 'Paleto Bay House', coords = vec3(-447.18, 6271.62, 30.05) },
-- FiveM Project (shellrm): { category = 'housing', label = 'Mirror Park House', coords = vec3(1060.57, -378.15, 68.23) },
-- FiveM Project (shellrm): { category = 'housing', label = 'Vinewood Hills House', coords = vec3(8.68, 540.13, 176.03) },
    -- FiveM Project: house driveways / curbside garages (qbx_properties garage column)
-- FiveM Project (shellrm): { category = 'housing', label = 'Forum Drive Garage', coords = vec3(-8.20, -1444.50, 30.70) },
-- FiveM Project (shellrm): { category = 'housing', label = 'Grapeseed Garage', coords = vec3(1664.52, 4768.50, 42.01) },
-- FiveM Project (shellrm): { category = 'housing', label = 'Paleto Bay Garage', coords = vec3(-441.20, 6266.80, 29.85) },
-- FiveM Project (shellrm): { category = 'housing', label = 'Mirror Park Garage', coords = vec3(1058.40, -387.20, 67.85) },
-- FiveM Project (shellrm): { category = 'housing', label = 'Vinewood Hills Garage', coords = vec3(20.15, 545.55, 175.88) },
    { category = 'housing', label = 'Del Perro Heights Apt', coords = vec3(-1447.35, -537.84, 34.74) },
    { category = 'housing', label = 'Richard Majestic Apt', coords = vec3(-936.15, -378.91, 38.96) },
    -- FiveM Project: 4 Integrity Way has two entrance doors (Apt 28 and Apt 30). Tinsel Towers has one.
    -- Coords are the apartmentOptions.enter points in qbx_properties. Same standing-height Z and 1.0
    -- circle as Del Perro and Richard Majestic (client draws the ring at z - 0.98).
    { category = 'housing', label = '4 Integrity Way Apt', coords = vec3(-59.4, -616.29, 37.36) },
    { category = 'housing', label = '4 Integrity Way Apt', coords = vec3(-47.52, -585.86, 37.95) },
    { category = 'housing', label = 'Tinsel Towers Apt', coords = vec3(-614.58, 46.52, 43.59) },
    -- FiveM Project: West Vinewood House MLO door and driveway garage
    { category = 'housing', label = 'West Vinewood House', coords = vec3(-1531.48, 433.98, 108.89) },
    { category = 'housing', label = 'West Vinewood Garage', coords = vec3(-1524.22, 435.48, 109.89) },
}
