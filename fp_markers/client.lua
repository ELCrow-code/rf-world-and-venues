-- FiveM Project: draw ground circle markers near the player, toggle with /markers

local enabled = Config.DefaultEnabled
local nearby = {}

local function loadSavedToggle()
    local saved = GetResourceKvpString('fp_markers_enabled')
    if saved == '0' then
        enabled = false
    elseif saved == '1' then
        enabled = true
    end
end

local function setEnabled(value)
    enabled = value
    SetResourceKvp('fp_markers_enabled', value and '1' or '0')
    nearby = {}
    exports.qbx_core:Notify(value and 'Markers are on.' or 'Markers are off. Type /markers to turn them back on.', 'inform')
end

local function drawText3D(x, y, z, text)
    local onScreen, sx, sy = World3dToScreen2d(x, y, z + 0.35)
    if not onScreen then return end
    SetTextScale(0.30, 0.30)
    SetTextFont(4)
    SetTextProportional(true)
    SetTextColour(255, 255, 255, 215)
    SetTextCentre(true)
    SetTextOutline()
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(sx, sy)
end

CreateThread(function()
    loadSavedToggle()
    local list = Config.Markers
    local colors = Config.Colors
    local drawDist = Config.DrawDistance
    local labelDist = Config.LabelDistance

    -- Build a compact runtime list once (color + vector3).
    local points = {}
    for i = 1, #list do
        local m = list[i]
        local c = colors[m.category] or colors.shops
        points[i] = {
            coords = m.coords,
            label = m.label,
            r = c[1],
            g = c[2],
            b = c[3],
        }
    end

    -- Refresh the nearby list a few times a second; draw only those every frame.
    CreateThread(function()
        while true do
            if enabled and GlobalState.fpRings ~= false then -- FiveM Project: /rings
                local pos = GetEntityCoords(PlayerPedId())
                local found = {}
                local count = 0
                for i = 1, #points do
                    local p = points[i]
                    local dist = #(pos - p.coords)
                    if dist <= drawDist then
                        count = count + 1
                        found[count] = p
                    end
                end
                nearby = found
                Wait(500)
            else
                nearby = {}
                Wait(1000)
            end
        end
    end)

    while true do
        if enabled and GlobalState.fpRings ~= false and nearby[1] then -- FiveM Project: /rings
            local pos = GetEntityCoords(PlayerPedId())
            for i = 1, #nearby do
                local p = nearby[i]
                local c = p.coords
                DrawMarker(1, c.x, c.y, c.z - 0.98, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 0.3, p.r, p.g, p.b, 120, false, false, 2, false, nil, nil, false)
                if #(pos - c) <= labelDist then
                    drawText3D(c.x, c.y, c.z, p.label)
                end
            end
            Wait(0)
        else
            Wait(500)
        end
    end
end)

RegisterCommand('markers', function()
    setEnabled(not enabled)
end, false)

TriggerEvent('chat:addSuggestion', '/markers', 'Toggle the ground circles at interactive points for yourself')
TriggerEvent('chat:addSuggestion', '/rings', 'Show or hide ground circles for everyone (admin)', {
    { name = 'on/off', help = 'on to show, off to hide. Leave blank to see the current setting.' },
})


-- FiveM Project 2026-12-04: keep ambient parked cars off house garage spots (Grapeseed House driveway)
local noParkedCarSpots = {
    vec3(1664.52, 4768.50, 42.01),
}
CreateThread(function()
    for _, p in ipairs(noParkedCarSpots) do
        local min, max = p - vec3(6.0, 6.0, 3.0), p + vec3(6.0, 6.0, 3.0)
        SetAllVehicleGeneratorsActiveInArea(min.x, min.y, min.z, max.x, max.y, max.z, false, false)
        RemoveVehiclesFromGeneratorsInArea(min.x, min.y, min.z, max.x, max.y, max.z)
    end
end)


-- FiveM Project 2026-12-04: Maze Bank Arena (Arena War) crowd emitters get stuck and keep playing far away. Turn them off.
CreateThread(function()
    local arenaEmitters = {
        'SE_DLC_AW_ARENA_CROWD_BACKGROUND_MAIN',
        'SE_DLC_AW_ARENA_CROWD_EXTERIOR_LOBBY',
        'SE_DLC_AW_ARENA_CROWD_INTERIOR_LOBBY',
    }
    while true do
        for _, name in ipairs(arenaEmitters) do
            SetStaticEmitterEnabled(name, false)
        end
        Wait(30000)
    end
end)
