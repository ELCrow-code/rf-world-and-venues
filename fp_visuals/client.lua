-- fp_visuals: applies visualsettings.dat to every player through SET_VISUAL_SETTING_FLOAT.
-- FiveM removes these overrides automatically when the resource stops, so
-- "stop fp_visuals" (or removing the ensure line) returns everyone to vanilla.
-- /visuals toggles it for the local player only (handy for before/after checks).

local settings = {}   -- { {key, value}, ... } from visualsettings.dat
local originals = {}  -- vanilla values read before we change anything
local enabled = true

local function parse()
    local raw = LoadResourceFile(GetCurrentResourceName(), 'visualsettings.dat')
    if not raw then
        print('^1[fp_visuals] visualsettings.dat missing^7')
        return
    end
    for line in raw:gmatch('[^\r\n]+') do
        line = line:gsub('^%s+', '')
        if line ~= '' and not line:find('^#') and not line:find('^//') then
            local key, value = line:match('^(%S+)%s+([%-%d%.]+)')
            value = tonumber(value)
            -- weather.CycleDuration crashes the client when set at runtime
            if key and value and key ~= 'weather.CycleDuration' then
                settings[#settings + 1] = { key, value + 0.0 }
            end
        end
    end
end

local function set(key, value)
    Citizen.InvokeNative(GetHashKey('SET_VISUAL_SETTING_FLOAT') & 0xFFFFFFFF, key, value)
end

local function get(key)
    return Citizen.InvokeNative(GetHashKey('GET_VISUAL_SETTING_FLOAT') & 0xFFFFFFFF, key, Citizen.ResultAsFloat())
end

local function apply(on)
    for _, s in ipairs(settings) do
        if on then
            set(s[1], s[2])
        elseif originals[s[1]] then
            set(s[1], originals[s[1]])
        end
    end
end

CreateThread(function()
    parse()
    for _, s in ipairs(settings) do
        originals[s[1]] = get(s[1])
    end
    apply(true)
end)

RegisterCommand('visuals', function()
    enabled = not enabled
    apply(enabled)
    TriggerEvent('chat:addMessage', {
        args = { 'Visuals', enabled and 'Server lighting ON' or 'Server lighting OFF (vanilla) - type /visuals again to turn it back on' }
    })
end, false)
