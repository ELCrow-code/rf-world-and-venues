-- FiveM Project: store and job staff NPCs for The Nest (2026-11-28)
-- Client-only. Peds spawn within Config.SpawnDistance, are grounded, frozen,
-- invincible, and decorative. Existing shop targets and duty markers stay as they are.

local spawned = {} -- [id] = { ped = number, prop = number? }

-- FiveM Project: put a ped on the real ground before it is frozen. Waits (max 2.5 s)
-- for the ground to stream in, then moves the ped if the configured z left it hovering
-- (CreatePed z = feet). Same approach as the 2026-11-28 shop and gym float fix.
local function fpGroundPed(ped, x, y, z)
    FreezeEntityPosition(ped, true)
    local timeout = GetGameTimer() + 2500
    repeat
        RequestCollisionAtCoord(x, y, z)
        local found, gz = GetGroundZFor_3dCoord(x, y, z + 1.0, false)
        if found then
            local diff = math.abs(gz - z)
            if diff > 0.1 and diff < 3.0 and DoesEntityExist(ped) then
                SetEntityCoordsNoOffset(ped, x, y, gz + 0.98, false, false, false)
            end
            return
        end
        Wait(50)
    until GetGameTimer() > timeout
end

local function fpGroundProp(obj, x, y, z)
    FreezeEntityPosition(obj, true)
    local timeout = GetGameTimer() + 2500
    repeat
        RequestCollisionAtCoord(x, y, z)
        local found, gz = GetGroundZFor_3dCoord(x, y, z + 1.0, false)
        if found and DoesEntityExist(obj) then
            SetEntityCoordsNoOffset(obj, x, y, gz, false, false, false)
            PlaceObjectOnGroundProperly(obj)
            return
        end
        Wait(50)
    until GetGameTimer() > timeout
end

-- Heading 0 faces north (+Y). Forward offset uses the ped's facing direction.
local function forwardOffset(x, y, heading, dist)
    local rad = math.rad(heading)
    return x - math.sin(rad) * dist, y + math.cos(rad) * dist
end

local function despawnStaff(id)
    local entry = spawned[id]
    if not entry then return end
    if entry.ped and DoesEntityExist(entry.ped) then
        DeleteEntity(entry.ped)
    end
    if entry.prop and DoesEntityExist(entry.prop) then
        DeleteEntity(entry.prop)
    end
    spawned[id] = nil
end

local function spawnStaff(data)
    if spawned[data.id] then return end
    if not data.coords or not data.model then return end

    local c = data.coords
    local x, y, z, heading = c.x, c.y, c.z, c.w or 0.0

    local pedHash = lib.requestModel(data.model, 5000)
    if not pedHash then
        print(('[fp_npcstaff] could not load ped model %s for %s'):format(tostring(data.model), data.id))
        return
    end

    local ped = CreatePed(0, pedHash, x, y, z, heading, false, true)
    SetModelAsNoLongerNeeded(pedHash)
    if not ped or ped == 0 or not DoesEntityExist(ped) then
        return
    end

    fpGroundPed(ped, x, y, z)
    SetEntityHeading(ped, heading)
    FreezeEntityPosition(ped, true)
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    SetPedCanRagdoll(ped, false)
    SetPedCanBeTargetted(ped, false)
    SetPedFleeAttributes(ped, 0, false)
    SetPedCombatAttributes(ped, 46, true)
    SetEntityAsMissionEntity(ped, true, true)

    if data.scenario and data.scenario ~= '' then
        TaskStartScenarioInPlace(ped, data.scenario, 0, true)
    end

    local propEnt
    if data.prop and data.prop ~= '' then
        local propHash = lib.requestModel(data.prop, 5000)
        if propHash then
            local dist = data.propOffset or Config.PropOffset or 0.85
            local px, py = forwardOffset(x, y, heading, dist)
            propEnt = CreateObject(propHash, px, py, z, false, false, false)
            SetModelAsNoLongerNeeded(propHash)
            if propEnt and propEnt ~= 0 and DoesEntityExist(propEnt) then
                SetEntityHeading(propEnt, heading)
                fpGroundProp(propEnt, px, py, z)
                SetEntityHeading(propEnt, heading)
                FreezeEntityPosition(propEnt, true)
                SetEntityCollision(propEnt, true, true)
                SetEntityAsMissionEntity(propEnt, true, true)
            else
                propEnt = nil
            end
        else
            print(('[fp_npcstaff] could not load prop %s for %s'):format(tostring(data.prop), data.id))
        end
    end

    spawned[data.id] = { ped = ped, prop = propEnt }
end

local function startStaff()
    if not Config or Config.Enabled == false or type(Config.Staff) ~= 'table' then
        return
    end

    local distance = Config.SpawnDistance or 100.0

    -- Numeric for-loop so each closure gets its own local (LuaJIT reuses generics).
    for i = 1, #Config.Staff do
        local data = Config.Staff[i]
        if data and data.enabled ~= false and data.id and data.coords then
            lib.points.new({
                coords = vec3(data.coords.x, data.coords.y, data.coords.z),
                distance = distance,
                onEnter = function()
                    spawnStaff(data)
                end,
                onExit = function()
                    despawnStaff(data.id)
                end,
            })
        end
    end
end

CreateThread(startStaff)

AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    for id in pairs(spawned) do
        despawnStaff(id)
    end
end)
