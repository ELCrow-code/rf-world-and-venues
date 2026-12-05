-- FiveM Project: /gps sets a map waypoint from coordinates or a named place.
-- It never teleports the player.

local function notify(msg, ntype)
    exports.qbx_core:Notify(msg, ntype or 'inform')
end

local function normalize(s)
    s = s:lower()
    s = s:gsub('%s+', '')
    s = s:gsub('[_%-]', '')
    return s
end

local placeByKey = {}

local function buildIndex()
    placeByKey = {}
    for i = 1, #Config.Places do
        local place = Config.Places[i]
        placeByKey[normalize(place.name)] = place
        local aliases = place.aliases
        if aliases then
            for j = 1, #aliases do
                placeByKey[normalize(aliases[j])] = place
            end
        end
    end
end

buildIndex()

local function setWaypoint(x, y, label)
    SetNewWaypoint(x + 0.0, y + 0.0)
    if label then
        notify(('Waypoint set: %s'):format(label), 'success')
    else
        notify(('Waypoint set: %.2f, %.2f'):format(x, y), 'success')
    end
end

local function clearWaypoint()
    SetWaypointOff()
    notify('Waypoint cleared.', 'inform')
end

local function showUsage()
    local lines = { 'Type /gps [x] [y] with coordinates, or /gps [place] with a name.', 'Type /gps clear to remove the waypoint. This does not teleport you.', 'Place names:' }
    local names = {}
    for i = 1, #Config.Places do
        names[#names + 1] = Config.Places[i].name
    end
    table.sort(names)
    -- Chunk names so chat stays readable.
    local chunk = {}
    for i = 1, #names do
        chunk[#chunk + 1] = names[i]
        if #chunk == 8 or i == #names then
            lines[#lines + 1] = table.concat(chunk, ', ')
            chunk = {}
        end
    end
    for i = 1, #lines do
        TriggerEvent('chat:addMessage', {
            color = { 241, 229, 66 },
            multiline = true,
            args = { 'GPS', lines[i] },
        })
    end
    notify('Place names were sent to chat. Type /gps [name] or /gps [x] [y].', 'inform')
end

local function isClearWord(s)
    return Config.ClearWords[s:lower()] == true
end

-- Pull numbers out of a string that may use commas, extra spaces, or a Z value.
local function parseCoords(raw)
    local cleaned = raw:gsub(',', ' ')
    local nums = {}
    for token in cleaned:gmatch('%S+') do
        local n = tonumber(token)
        if not n then
            return nil
        end
        nums[#nums + 1] = n
    end
    if #nums < 2 then
        return nil
    end
    return nums[1], nums[2]
end

local function looksLikeCoords(raw)
    local cleaned = raw:gsub(',', ' ')
    local first = cleaned:match('%S+')
    return first and tonumber(first) ~= nil
end

RegisterCommand(Config.Command, function(_, args)
    if not args or #args == 0 then
        showUsage()
        return
    end

    local raw = table.concat(args, ' ')

    if #args == 1 and isClearWord(args[1]) then
        clearWaypoint()
        return
    end

    if looksLikeCoords(raw) then
        local x, y = parseCoords(raw)
        if not x then
            notify('Need two numbers, for example /gps 308.19 -595.35', 'error')
            return
        end
        if math.abs(x) > 10000 or math.abs(y) > 10000 then
            notify('Those coordinates are outside the map. Check the numbers and try again.', 'error')
            return
        end
        setWaypoint(x, y)
        return
    end

    local place = placeByKey[normalize(raw)]
    if place then
        setWaypoint(place.x, place.y, place.label)
        return
    end

    notify('Unknown place. Type /gps to see names, or use /gps [x] [y].', 'error')
end, false)

TriggerEvent('chat:addSuggestion', '/' .. Config.Command,
    'Set a map waypoint from coordinates or a place name. Does not teleport you.', {
        { name = 'x or place', help = 'X coordinate, a place name (pillbox, cityhall, pdm...), or clear' },
        { name = 'y', help = 'Y coordinate, if you typed X. A Z value is optional and is ignored.' },
    })
