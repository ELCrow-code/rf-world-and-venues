-- FiveM Project: /rings server-wide toggle
local function fpRingsOn()
    return GlobalState.fpRings ~= false
end

-- FiveM Project: fully upgraded Casino Heist arcade + Videogeddon door teleports
-- (same fade/target style as fp_courthouse). The Arcade blip stays on thommie-arcade.
local busy = false

-- FiveM Project: bob74_ipl 2.7.1 did not request these milos, which left the interior as a void.
local ARCADE_IPLS = {
    'ch_int_placement_ch_interior_1_dlc_arcade_milo_',
    'ch_int_placement_ch_interior_2_dlc_plan_milo_',
}

local function requestArcadeIpls()
    for i = 1, #ARCADE_IPLS do
        local ipl = ARCADE_IPLS[i]
        if not IsIplActive(ipl) then
            RequestIpl(ipl)
        end
    end
    local timeout = GetGameTimer() + 5000
    for i = 1, #ARCADE_IPLS do
        local ipl = ARCADE_IPLS[i]
        while not IsIplActive(ipl) and GetGameTimer() < timeout do
            Wait(50)
        end
    end
end

local function pinInteriorAt(coords)
    local interior = GetInteriorAtCoords(coords.x, coords.y, coords.z)
    if not interior or interior == 0 then return end
    PinInteriorInMemory(interior)
    local timeout = GetGameTimer() + 5000
    while not IsInteriorReady(interior) and GetGameTimer() < timeout do
        Wait(50)
    end
end

local function applyUpgradedArcade()
    requestArcadeIpls()
    if GetResourceState('bob74_ipl') ~= 'started' then
        return
    end

    local ok, arcade = pcall(function()
        return exports.bob74_ipl:GetDiamondArcadeObject()
    end)
    if ok and arcade then
        arcade.Style.Set(arcade.Style.normal, false)
        arcade.Ceiling.Set(arcade.Ceiling.mirror, false)
        arcade.Mural.Set(arcade.Mural.colors, false)
        arcade.Floor.Set(arcade.Floor.intergalactic, false)

        for _, key in ipairs({
            'claw', 'love', 'teller', 'gunner', 'king', 'racer',
            'patriot', 'monkey', 'brawler', 'retro', 'cabs', 'strife',
        }) do
            arcade.Trophy.Enable(arcade.Trophy[key], true, false)
        end
        for _, key in ipairs({
            'purple', 'green', 'blue', 'orange', 'yellow',
            'red', 'princess', 'wasabi', 'master',
        }) do
            arcade.Plushie.Enable(arcade.Plushie[key], true, false)
        end

        arcade.Details.Enable(arcade.Details.tv, true, false)
        arcade.Details.Enable(arcade.Details.screens, true, false)
        RefreshInterior(arcade.interiorId)
    end

    local ok2, basement = pcall(function()
        return exports.bob74_ipl:GetDiamondArcadeBasementObject()
    end)
    if ok2 and basement then
        basement.Style.Set(basement.Style.normal, false)
        basement.Garage.Set(basement.Garage.garage, false)
        basement.Bed.Set(basement.Bed.bed, false)
        basement.Details.Enable(basement.Details.cockroaches, false, false)
        basement.Details.Enable(basement.Details.computer, true, false)
        basement.Details.Enable(basement.Details.cabinets, true, false)
        basement.Details.Enable(basement.Details.plans, true, false)
        basement.Details.Enable(basement.Details.mechanic, true, false)
        RefreshInterior(basement.interiorId)
    end
end

local function teleport(dest)
    if busy then return end
    busy = true
    local ped = cache.ped
    DoScreenFadeOut(400)
    while not IsScreenFadedOut() do Wait(10) end
    -- FiveM Project: load and pin the arcade interior so the teleport is not a void.
    requestArcadeIpls()
    applyUpgradedArcade()
    pinInteriorAt(dest.coords)
    -- Exact Z: the interior is underground. GetGroundZFor_3dCoord can hit the
    -- street ~70 m above and pull the player out of the arcade.
    RequestCollisionAtCoord(dest.coords.x, dest.coords.y, dest.coords.z)
    SetEntityCoords(ped, dest.coords.x, dest.coords.y, dest.coords.z, false, false, false, false)
    pinInteriorAt(dest.coords)
    SetEntityHeading(ped, dest.heading)
    local timeout = GetGameTimer() + 3000
    while not HasCollisionLoadedAroundEntity(ped) and GetGameTimer() < timeout do Wait(50) end
    Wait(250)
    DoScreenFadeIn(400)
    busy = false
end

local function addDoor(name, at, label, icon, dest)
    exports.ox_target:addSphereZone({
        name = name,
        coords = at.coords,
        radius = Config.TargetRadius,
        drawSprite = true,
        options = {
            {
                name = name,
                icon = icon,
                label = label,
                distance = 2.5,
                onSelect = function() teleport(dest) end,
            },
        },
    })
end

CreateThread(function()
    while GetResourceState('bob74_ipl') ~= 'started' do
        Wait(100)
    end
    Wait(750)
    applyUpgradedArcade()
end)

CreateThread(function()
    addDoor('fp_arcade_enter', Config.Outside, 'Enter Arcade', 'fa-solid fa-door-open', Config.Inside)
    addDoor('fp_arcade_exit', Config.Inside, 'Leave Arcade', 'fa-solid fa-door-closed', Config.Outside)
end)

if Config.Marker then
    CreateThread(function()
        while true do
            local sleep = 1000
            local pos = GetEntityCoords(cache.ped)
            for _, at in ipairs({ Config.Outside, Config.Inside }) do
                if #(pos - at.coords) < 15.0 then
                    sleep = 0
                    if fpRingsOn() then DrawMarker(1, at.coords.x, at.coords.y, at.coords.z - 0.98, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 0.3, 240, 200, 40, 120, false, false, 2, false, nil, nil, false) end
                end
            end
            Wait(sleep)
        end
    end)
end
