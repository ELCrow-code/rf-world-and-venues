-- FiveM Project: /rings server-wide toggle
local function fpRingsOn()
    return GlobalState.fpRings ~= false
end

-- FiveM Project: venue teleport doors + blips + nightclub lights
local busy = false

local function teleport(dest)
    if busy then return end
    busy = true
    local ped = cache.ped
    DoScreenFadeOut(400)
    while not IsScreenFadedOut() do Wait(10) end
    local interior = GetInteriorAtCoords(dest.coords.x, dest.coords.y, dest.coords.z)
    if interior ~= 0 then
        PinInteriorInMemory(interior)
        local t = GetGameTimer() + 3000
        while not IsInteriorReady(interior) and GetGameTimer() < t do Wait(50) end
    end
    RequestCollisionAtCoord(dest.coords.x, dest.coords.y, dest.coords.z)
    SetEntityCoords(ped, dest.coords.x, dest.coords.y, dest.coords.z, false, false, false, false)
    SetEntityHeading(ped, dest.heading)
    local timeout = GetGameTimer() + 3000
    while not HasCollisionLoadedAroundEntity(ped) and GetGameTimer() < timeout do Wait(50) end
    Wait(250)
    DoScreenFadeIn(400)
    busy = false
end

local function addSpot(name, at, options)
    exports.ox_target:addSphereZone({
        name = name,
        coords = at.coords,
        radius = Config.TargetRadius,
        drawSprite = true,
        options = options,
    })
end

local function opt(name, label, icon, dest)
    return { name = name, label = label, icon = icon, distance = 2.5, onSelect = function() teleport(dest) end }
end

CreateThread(function()
    for _, v in ipairs(Config.Venues) do
        addSpot(('fp_venues_%s_out'):format(v.id), v.outside, {
            opt(('fp_venues_%s_enter'):format(v.id), ('Enter %s'):format(v.label), 'fa-solid fa-door-open', v.inside),
        })

        local insideOpts = { opt(('fp_venues_%s_leave'):format(v.id), 'Leave to the street', 'fa-solid fa-door-closed', v.outside) }
        if v.roof then
            insideOpts[#insideOpts + 1] = opt(('fp_venues_%s_toroof'):format(v.id), 'Go up to the rooftop', 'fa-solid fa-stairs', v.roof)
            addSpot(('fp_venues_%s_roof'):format(v.id), v.roof, {
                opt(('fp_venues_%s_fromroof'):format(v.id), ('Go back inside %s'):format(v.label), 'fa-solid fa-door-open', v.inside),
                opt(('fp_venues_%s_roofstreet'):format(v.id), 'Take the stairs to the street', 'fa-solid fa-stairs', v.outside),
            })
        end
        addSpot(('fp_venues_%s_in'):format(v.id), v.inside, insideOpts)

        local b = AddBlipForCoord(v.outside.coords.x, v.outside.coords.y, v.outside.coords.z)
        SetBlipSprite(b, v.blip.sprite)
        SetBlipColour(b, v.blip.color)
        SetBlipScale(b, v.blip.scale)
        SetBlipAsShortRange(b, true)
        BeginTextCommandSetBlipName('STRING')
        AddTextComponentSubstringPlayerName(v.label)
        EndTextCommandSetBlipName(b)
    end
end)

if Config.Marker then
    CreateThread(function()
        while true do
            local sleep = 1000
            local pos = GetEntityCoords(cache.ped)
            for _, v in ipairs(Config.Venues) do
                for _, at in ipairs({ v.outside, v.inside, v.roof }) do
                    if at and #(pos - at.coords) < 15.0 then
                        sleep = 0
                        local c = v.markerColor
                        if fpRingsOn() then DrawMarker(1, at.coords.x, at.coords.y, at.coords.z - 0.98, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 0.3, c[1], c[2], c[3], 120, false, false, 2, false, nil, nil, false) end
                    end
                end
            end
            Wait(sleep)
        end
    end)
end

-- Nightclub light show on top of bob74_ipl's default club setup
CreateThread(function()
    Wait(3000) -- let bob74_ipl finish its own LoadDefault first
    local ok, club = pcall(function() return exports.bob74_ipl:GetAfterHoursNightclubsObject() end)
    if not ok or type(club) ~= 'table' then
        print('^3[fp_venues]^7 bob74_ipl nightclub object not found, club lights left as default')
        return
    end
    local lights = club.Interior.Lights
    local groups = { lasers = lights.Lasers, neons = lights.Neons, bands = lights.Bands, droplets = lights.Droplets }
    for key, group in pairs(groups) do
        local want = Config.ClubLights[key]
        if want and group[want] then
            group.Set(group[want], false)
        elseif want == false then
            group.Clear(false)
        end
    end
    RefreshInterior(club.interiorId)
end)
