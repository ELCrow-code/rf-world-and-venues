-- FiveM Project: trick and points layer for jim-boarding
local KVP_KEY = 'fp_skatetricks_best'
local CHAIN_MS = 2500
local AIR_POINT_EVERY = 100
local AIR_POINT_VALUE = 5
local GRIND_POINTS_PER_SEC = 40
local GRIND_BAIL_EXTRA = 15

local sessionScore = 0
local bestScore = GetResourceKvpInt(KVP_KEY) or 0
local inAir = false
local airStart = 0
local airMs = 0
local comboPoints = 0
local comboMult = 1.0
local trickCount = 0
local lastTrickName = nil
local lastTrickAt = 0
local lastLandAt = 0
local doingTrick = false
local hudOn = false
local grinding = false
local grindBalance = 0.0
local grindDrift = 10.0
local grindAcc = 0.0
local grindDir = nil
local grindSpeed = 7.0

local TRICKS = {
    kickflip = { label = 'Kickflip', points = 100, style = 'flip', dir = 1 },
    heelflip = { label = 'Heelflip', points = 100, style = 'flip', dir = -1 },
    spin360 = { label = '360 Spin', points = 150, style = 'spin', dir = 1 },
    grab = { label = 'Indy Grab', points = 80, style = 'grab', dir = 1 },
}

local function boardState()
    if GetResourceState('jim-boarding') ~= 'started' then return nil end
    local ok, state = pcall(function()
        return exports['jim-boarding']:GetBoardState()
    end)
    if ok and type(state) == 'table' then return state end
    return nil
end

local function setBusy(v)
    doingTrick = v
    pcall(function()
        exports['jim-boarding']:SetTrickBusy(v)
    end)
end

local function wipeOut()
    pcall(function()
        exports['jim-boarding']:WipeOut()
    end)
end

local function airPointsNow()
    if not inAir or grinding then return 0 end
    return math.floor(airMs / AIR_POINT_EVERY) * AIR_POINT_VALUE
end

local function pendingTotal()
    return comboPoints + airPointsNow()
end

local function saveBest()
    if sessionScore > bestScore then
        bestScore = sessionScore
        SetResourceKvpInt(KVP_KEY, bestScore)
    end
end

local function resetCombo()
    comboPoints = 0
    comboMult = 1.0
    trickCount = 0
    lastTrickName = nil
end

local function wipeCombo()
    resetCombo()
    airMs = 0
    inAir = false
    grindAcc = 0.0
end

local function bankCombo()
    local gained = pendingTotal()
    if gained > 0 then
        sessionScore = sessionScore + gained
        saveBest()
    end
    comboPoints = 0
    lastTrickName = nil
    lastLandAt = GetGameTimer()
    airMs = 0
    grindAcc = 0.0
end

local function awardTrick(def)
    trickCount = trickCount + 1
    if trickCount > 1 then
        comboMult = 1.0 + ((trickCount - 1) * 0.5)
    else
        comboMult = 1.0
    end
    local gained = math.floor(def.points * comboMult)
    comboPoints = comboPoints + gained
    lastTrickName = def.label
    lastTrickAt = GetGameTimer()
end

local function resetSkate(st)
    if st.skate ~= 0 and st.bike ~= 0 then
        AttachEntityToEntity(st.skate, st.bike, nil, 0.0, 0.0, -0.60, 0.0, 0.0, 90.0, false, true, true, true, 1, true)
    end
end

local function playFlip(st, dir)
    local steps = 45
    local speed = 8.0
    for i = 1, steps do
        if not IsEntityInAir(st.bike) then
            resetSkate(st)
            return false
        end
        AttachEntityToEntity(st.skate, st.bike, nil, 0.0, 0.0, -0.60, 0.0, dir * i * speed, 90.0, false, true, true, true, 1, true)
        Wait(8)
    end
    resetSkate(st)
    return true
end

local function playSpin(st, dir)
    local steps = 45
    local speed = 8.0
    local heading = GetEntityHeading(st.bike)
    for i = 1, steps do
        if not IsEntityInAir(st.bike) then
            return true
        end
        SetEntityHeading(st.bike, heading + (dir * i * speed))
        Wait(8)
    end
    return true
end

local function playGrab(st)
    local untilTime = GetGameTimer() + 600
    AttachEntityToEntity(st.skate, st.bike, nil, 0.0, 0.05, -0.50, 40.0, 0.0, 90.0, false, true, true, true, 1, true)
    while GetGameTimer() < untilTime do
        if not DoesEntityExist(st.bike) then
            resetSkate(st)
            return true
        end
        Wait(50)
    end
    resetSkate(st)
    return true
end

-- FiveM Project: grind detection and balance
local function shape(fx, fy, fz, tx, ty, tz, ignore)
    local handle = StartExpensiveSynchronousShapeTestLosProbe(fx, fy, fz, tx, ty, tz, 17, ignore or 0, 4)
    local _, hit, endCoords, surfaceNormal, entityHit = GetShapeTestResult(handle)
    return hit == 1, endCoords, surfaceNormal, entityHit
end

local function isNamedEdge(ent)
    if not ent or ent == 0 then return false end
    local ok, name = pcall(GetEntityArchetypeName, ent)
    if not ok or type(name) ~= 'string' then return false end
    name = string.lower(name)
    return (string.find(name, 'rail', 1, true) or string.find(name, 'fence', 1, true)
        or string.find(name, 'barrie', 1, true) or string.find(name, 'curb', 1, true)
        or string.find(name, 'ledge', 1, true) or string.find(name, 'balustr', 1, true)) and true or false
end

local function horiz(v)
    local d = vector3(v.x, v.y, 0.0)
    local len = #d
    if len < 0.001 then return nil end
    return d / len
end

local function findGrind(bike)
    local pos = GetEntityCoords(bike)
    local fwd = GetEntityForwardVector(bike)
    local right = horiz(vector3(-fwd.y, fwd.x, 0.0)) or vector3(1.0, 0.0, 0.0)
    local spots = {
        pos,
        pos + fwd * 0.55,
        pos + fwd * 0.55 + right * 0.22,
        pos + fwd * 0.55 - right * 0.22,
    }
    for i = 1, #spots do
        local p = spots[i]
        local hit, coords, _, ent = shape(p.x, p.y, p.z + 0.35, p.x, p.y, p.z - 1.7, bike)
        if hit then
            local leftHit, leftC = shape(
                coords.x - right.x * 0.42, coords.y - right.y * 0.42, coords.z + 0.9,
                coords.x - right.x * 0.42, coords.y - right.y * 0.42, coords.z - 1.4, bike)
            local rightHit, rightC = shape(
                coords.x + right.x * 0.42, coords.y + right.y * 0.42, coords.z + 0.9,
                coords.x + right.x * 0.42, coords.y + right.y * 0.42, coords.z - 1.4, bike)
            local leftDrop = (not leftHit) and 2.0 or (coords.z - leftC.z)
            local rightDrop = (not rightHit) and 2.0 or (coords.z - rightC.z)
            local isEdge = isNamedEdge(ent) or leftDrop >= 0.22 or rightDrop >= 0.22
            if isEdge and #(pos - coords) <= 1.25 then
                local dir
                if leftDrop >= 0.22 or rightDrop >= 0.22 then
                    local toward = (leftDrop > rightDrop) and vector3(-right.x, -right.y, 0.0) or vector3(right.x, right.y, 0.0)
                    dir = horiz(vector3(-toward.y, toward.x, 0.0))
                else
                    dir = horiz(fwd)
                end
                dir = dir or horiz(fwd) or vector3(0.0, 1.0, 0.0)
                if (dir.x * fwd.x + dir.y * fwd.y) < 0.0 then
                    dir = vector3(-dir.x, -dir.y, 0.0)
                end
                return { coords = coords, dir = dir, heading = GetHeadingFromVector_2d(dir.x, dir.y) }
            end
        end
    end
    return nil
end

local function stopGrind(keepCombo)
    grinding = false
    grindDir = nil
    grindAcc = 0.0
    if not keepCombo then return end
    inAir = true
    airStart = GetGameTimer()
    airMs = 0
    lastLandAt = GetGameTimer()
end

local function bailGrind()
    stopGrind(false)
    wipeCombo()
    wipeOut()
    -- FiveM Project: extra hit from falling off a grind, on top of jim-boarding fall damage
    local ped = PlayerPedId()
    if ped and ped ~= 0 and not IsEntityDead(ped) then
        ApplyDamageToPed(ped, GRIND_BAIL_EXTRA, false)
    end
end

local function endGrindClean(st, hop)
    if not grinding then return end
    local bike = st and st.bike
    local dir = grindDir or vector3(0.0, 0.0, 0.0)
    local spd = grindSpeed
    stopGrind(true)
    if bike and bike ~= 0 and DoesEntityExist(bike) then
        local zBoost = hop and 4.0 or 1.2
        SetEntityVelocity(bike, dir.x * spd, dir.y * spd, zBoost)
    end
end

local function tryTrick(id)
    if doingTrick or grinding then return end
    local def = TRICKS[id]
    if not def then return end
    local st = boardState()
    if not st or not st.attached or st.bike == 0 or st.skate == 0 then return end
    if st.busy then return end
    if not IsEntityInAir(st.bike) then return end

    setBusy(true)
    local ok
    if def.style == 'flip' then
        ok = playFlip(st, def.dir)
    elseif def.style == 'spin' then
        ok = playSpin(st, def.dir)
    else
        ok = playGrab(st)
    end
    setBusy(false)

    if ok then
        awardTrick(def)
    else
        wipeCombo()
        wipeOut()
    end
end

local function tryGrind()
    if doingTrick then return end
    local st = boardState()
    if not st or not st.attached or st.bike == 0 then return end
    if grinding then
        endGrindClean(st, true)
        return
    end
    local found = findGrind(st.bike)
    if not found then return end
    grinding = true
    grindBalance = 0.0
    grindDrift = (math.random(0, 1) == 1) and 10.0 or -10.0
    grindAcc = 0.0
    grindDir = found.dir
    local spd = GetEntitySpeed(st.bike)
    if spd < 5.0 then spd = 5.0 elseif spd > 11.0 then spd = 11.0 end
    grindSpeed = spd
    inAir = false
    airMs = 0
    awardTrick({ label = 'Grind', points = 50 })
end

RegisterKeyMapping('fp_skatetrick_kickflip', 'Skate trick: Kickflip', 'keyboard', 'Q')
RegisterKeyMapping('fp_skatetrick_heelflip', 'Skate trick: Heelflip', 'keyboard', 'E')
RegisterKeyMapping('fp_skatetrick_spin360', 'Skate trick: 360 Spin', 'keyboard', 'R')
RegisterKeyMapping('fp_skatetrick_grab', 'Skate trick: Indy Grab', 'keyboard', 'C')
RegisterKeyMapping('fp_skatetrick_grind', 'Skate trick: Grind', 'keyboard', 'F')

RegisterCommand('fp_skatetrick_kickflip', function() tryTrick('kickflip') end, false)
RegisterCommand('fp_skatetrick_heelflip', function() tryTrick('heelflip') end, false)
RegisterCommand('fp_skatetrick_spin360', function() tryTrick('spin360') end, false)
RegisterCommand('fp_skatetrick_grab', function() tryTrick('grab') end, false)
RegisterCommand('fp_skatetrick_grind', function() tryGrind() end, false)

local function drawLine(text, x, y, scale, r, g, b, a)
    SetTextFont(4)
    SetTextScale(scale, scale)
    SetTextColour(r, g, b, a)
    SetTextOutline()
    SetTextRightJustify(true)
    SetTextWrap(0.0, x)
    SetTextCentre(false)
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(x, y)
end

local function drawCentered(text, x, y, scale, r, g, b, a)
    SetTextFont(4)
    SetTextScale(scale, scale)
    SetTextColour(r, g, b, a)
    SetTextOutline()
    SetTextCentre(true)
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(x, y)
end

-- FiveM Project: steady balance bar, no flashing
local function drawBalance(val)
    local cx, cy, w, h = 0.5, 0.86, 0.18, 0.012
    DrawRect(cx, cy, w + 0.004, h + 0.008, 18, 18, 18, 170)
    DrawRect(cx, cy, w, h, 40, 40, 40, 180)
    DrawRect(cx, cy, 0.002, h + 0.008, 200, 200, 200, 200)
    local t = val / 100.0
    if t > 1.0 then t = 1.0 elseif t < -1.0 then t = -1.0 end
    local mx = cx + (t * ((w * 0.5) - 0.006))
    DrawRect(mx, cy, 0.012, 0.02, 230, 230, 230, 230)
    drawCentered('A / D  Balance', cx, cy + 0.018, 0.28, 210, 210, 210, 210)
end

CreateThread(function()
    while true do
        if hudOn then
            local y = 0.72
            local showName = lastTrickName and (grinding or (GetGameTimer() - lastTrickAt) < 2000)
            if showName then
                local multTxt = ''
                if trickCount > 1 then
                    multTxt = ('  x%.1f'):format(comboMult)
                end
                drawLine(lastTrickName .. multTxt, 0.975, y, 0.42, 235, 235, 235, 230)
                y = y + 0.035
            end
            local pending = pendingTotal()
            if pending > 0 then
                drawLine(('Combo  %d'):format(pending), 0.975, y, 0.35, 220, 220, 220, 220)
                y = y + 0.03
            end
            drawLine(('Score  %d    Best  %d'):format(sessionScore, bestScore), 0.975, y, 0.32, 210, 210, 210, 210)
            if grinding then
                drawBalance(grindBalance)
            end
            Wait(0)
        else
            Wait(200)
        end
    end
end)

CreateThread(function()
    local lastTick = GetGameTimer()
    while true do
        if not grinding then
            lastTick = GetGameTimer()
            Wait(100)
        else
            local now = GetGameTimer()
            local dt = (now - lastTick) / 1000.0
            lastTick = now
            if dt <= 0.0 then dt = 0.001 elseif dt > 0.1 then dt = 0.1 end

            local st = boardState()
            if not st or not st.attached or st.bike == 0 or not DoesEntityExist(st.bike) then
                if grinding then bailGrind() end
            else
                if IsControlJustPressed(0, 22) then
                    endGrindClean(st, true)
                else
                    if IsControlPressed(0, 34) then
                        grindBalance = grindBalance - (48.0 * dt)
                    end
                    if IsControlPressed(0, 35) then
                        grindBalance = grindBalance + (48.0 * dt)
                    end
                    grindBalance = grindBalance + ((grindDrift + math.sin(now / 900.0) * 7.0) * dt)
                    if math.random(1, 120) == 1 then
                        grindDrift = -grindDrift
                    end

                    if grindBalance >= 100.0 or grindBalance <= -100.0 then
                        bailGrind()
                    else
                        grindAcc = grindAcc + (GRIND_POINTS_PER_SEC * comboMult * dt)
                        if grindAcc >= 1.0 then
                            local add = math.floor(grindAcc)
                            comboPoints = comboPoints + add
                            grindAcc = grindAcc - add
                            lastTrickName = 'Grind'
                            lastTrickAt = now
                        end

                        local found = findGrind(st.bike)
                        if not found then
                            endGrindClean(st, false)
                        else
                            grindDir = found.dir
                            SetEntityCoordsNoOffset(st.bike, found.coords.x, found.coords.y, found.coords.z + 0.65, false, false, false)
                            SetEntityHeading(st.bike, found.heading)
                            SetEntityVelocity(st.bike, grindDir.x * grindSpeed, grindDir.y * grindSpeed, 0.0)
                        end
                    end
                end
            end
            Wait(0)
        end
    end
end)

CreateThread(function()
    while true do
        local st = boardState()
        local riding = st and st.attached and st.bike ~= 0
        hudOn = riding and true or false
        if grinding then
            if not riding then
                bailGrind()
            end
            Wait(50)
        elseif riding then
            local airborne = IsEntityInAir(st.bike)
            local ragdoll = IsPedRagdoll(PlayerPedId())
            if ragdoll and (inAir or comboPoints > 0) then
                wipeCombo()
            elseif airborne then
                if not inAir then
                    inAir = true
                    airStart = GetGameTimer()
                    if lastLandAt > 0 and (airStart - lastLandAt) > CHAIN_MS then
                        comboMult = 1.0
                        trickCount = 0
                    end
                end
                airMs = GetGameTimer() - airStart
            elseif inAir then
                inAir = false
                if ragdoll then
                    wipeCombo()
                else
                    bankCombo()
                end
            elseif comboMult > 1.0 and lastLandAt > 0 and (GetGameTimer() - lastLandAt) > CHAIN_MS then
                comboMult = 1.0
                trickCount = 0
            end
            Wait(50)
        else
            if inAir or comboPoints > 0 then
                wipeCombo()
            end
            Wait(200)
        end
    end
end)

AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    grinding = false
    saveBest()
end)
