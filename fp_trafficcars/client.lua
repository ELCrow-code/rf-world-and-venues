-- FiveM Project: fp_trafficcars client. Occasionally swaps a far-away ambient NPC car for a light custom one.
-- Never touches player, mission, emergency or player-occupied vehicles.

local seen, live = {}, {}
local liveCount = 0
local total = 0
for _, m in ipairs(Config.Models) do m.hash = joaat(m.model); total = total + m.weight end

local function pickModel()
    local roll = math.random() * total
    for _, m in ipairs(Config.Models) do
        roll = roll - m.weight
        if roll <= 0 then return m end
    end
    return Config.Models[1]
end

local function hasPlayerInside(veh)
    for seat = -1, GetVehicleModelNumberOfSeats(GetEntityModel(veh)) - 2 do
        local p = GetPedInVehicleSeat(veh, seat)
        if p ~= 0 and IsPedAPlayer(p) then return true end
    end
    return false
end

local function eligible(veh, pcoords)
    if not DoesEntityExist(veh) or seen[veh] then return false end
    seen[veh] = true
    if not Config.PopTypes[GetEntityPopulationType(veh)] then return false end
    if not Config.ReplaceClasses[GetVehicleClass(veh)] then return false end
    if IsEntityAMissionEntity(veh) then return false end
    if hasPlayerInside(veh) then return false end
    if NetworkGetEntityIsNetworked(veh) and not NetworkHasControlOfEntity(veh) then return false end
    local d = #(GetEntityCoords(veh) - pcoords)
    if d < Config.MinDistance then return false end
    if d < Config.OutOfSightMax and IsEntityOnScreen(veh) then return false end
    return true
end

local function loadModel(hash)
    if not IsModelInCdimage(hash) or not IsModelAVehicle(hash) then return false end
    RequestModel(hash)
    local t = GetGameTimer() + 3000
    while not HasModelLoaded(hash) and GetGameTimer() < t do Wait(50) end
    return HasModelLoaded(hash)
end

local function randomPlate()
    local function L() return string.char(math.random(65, 90)) end
    return ('%s%s%03d%s%s%s'):format(L(), L(), math.random(0, 999), L(), L(), L())
end

local function swap(old)
    local m = pickModel()
    if not loadModel(m.hash) then return end
    if not DoesEntityExist(old) then return end
    local c, h = GetEntityCoords(old), GetEntityHeading(old)
    local vel = GetEntityVelocity(old)
    local driver = GetPedInVehicleSeat(old, -1)
    local wasDriven = driver ~= 0 and not IsPedAPlayer(driver)
    local speed = GetEntitySpeed(old)

    local new = CreateVehicle(m.hash, c.x, c.y, c.z, h, true, true)
    if new == 0 then SetModelAsNoLongerNeeded(m.hash) return end
    SetVehicleOnGroundProperly(new)
    SetEntityVelocity(new, vel.x, vel.y, vel.z)
    SetVehicleNumberPlateText(new, randomPlate())
    if Config.LockDoors then SetVehicleDoorsLocked(new, 2) end
    SetVehicleEngineOn(new, wasDriven, true, false)

    if wasDriven then
        SetEntityAsMissionEntity(driver, true, true)
        SetPedIntoVehicle(driver, new, -1)
        SetDriverAbility(driver, 0.6)
        TaskVehicleDriveWander(driver, new, math.max(speed, 8.0), 786603)
    end
    SetEntityAsMissionEntity(old, true, true)
    DeleteVehicle(old)

    live[new] = { driver = wasDriven and driver or nil }
    liveCount = liveCount + 1
    SetModelAsNoLongerNeeded(m.hash)
end

local function release()
    local pcoords = GetEntityCoords(PlayerPedId())
    for veh, info in pairs(live) do
        if not DoesEntityExist(veh) then
            live[veh] = nil; liveCount = liveCount - 1
        elseif #(GetEntityCoords(veh) - pcoords) > Config.DespawnDist and not hasPlayerInside(veh) then
            if info.driver and DoesEntityExist(info.driver) and not IsPedAPlayer(info.driver) then
                SetEntityAsNoLongerNeeded(info.driver)
            end
            SetEntityAsNoLongerNeeded(veh)
            live[veh] = nil; liveCount = liveCount - 1
        end
    end
end

CreateThread(function()
    math.randomseed(GetGameTimer())
    while true do
        Wait(Config.CheckInterval)
        release()
        if liveCount < Config.MaxLive then
            local pcoords = GetEntityCoords(PlayerPedId())
            for _, veh in ipairs(GetGamePool('CVehicle')) do
                if eligible(veh, pcoords) and math.random() < Config.SwapChance then
                    swap(veh)
                    break
                end
            end
        end
        for veh in pairs(seen) do if not DoesEntityExist(veh) then seen[veh] = nil end end
    end
end)
