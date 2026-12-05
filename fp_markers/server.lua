-- FiveM Project: server-wide ground ring toggle (/rings on|off), saved in KVP

local KVP = 'fp_rings'

local function ringsOn()
    return GlobalState.fpRings ~= false
end

local function setRings(on)
    GlobalState.fpRings = on and true or false
    SetResourceKvp(KVP, on and '1' or '0')
end

-- Default on; a saved "0" keeps them off after a restart.
setRings(GetResourceKvpString(KVP) ~= '0')

local function isAdmin(src)
    return src == 0 or IsPlayerAceAllowed(src, 'admin')
end

local function tell(src, msg)
    if src == 0 then
        print(('[fp_markers] %s'):format(msg))
        return
    end
    exports.qbx_core:Notify(src, msg, 'inform')
end

RegisterCommand('rings', function(src, args)
    if not isAdmin(src) then
        tell(src, 'You do not have permission to do that.')
        return
    end
    local arg = args[1] and string.lower(args[1]) or nil
    if arg == 'on' or arg == 'off' then
        local on = arg == 'on'
        setRings(on)
        local msg = on and 'Ground rings are on for everyone.' or 'Ground rings are off for everyone. Interactions still work. Type /rings on to turn them back on.'
        print(('[fp_markers] %s (by %s)'):format(msg, src == 0 and 'console' or GetPlayerName(src) or src))
        tell(src, msg)
    elseif arg == nil then
        tell(src, ringsOn() and 'Ground rings are on. Type /rings off to hide them for everyone.' or 'Ground rings are off. Type /rings on to show them for everyone.')
    else
        tell(src, 'Usage: /rings on  or  /rings off')
    end
end, true) -- ace: command.rings (group.admin has "command allow") plus we also check ace "admin"

