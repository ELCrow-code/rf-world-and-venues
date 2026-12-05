-- FiveM Project: shop ped + ox_target option + blip
local ped, blip

local function spawnPed()
    local p = Config.Ped
    local model = lib.requestModel(joaat(p.model), 10000)
    if not model then return end
    ped = CreatePed(4, model, p.coords.x, p.coords.y, p.coords.z - 1.0, p.coords.w, false, true)
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true)
    TaskStartScenarioInPlace(ped, 'WORLD_HUMAN_STAND_IMPATIENT', 0, true)
    SetModelAsNoLongerNeeded(model)
    exports.ox_target:addLocalEntity(ped, {
        {
            name = 'nest_huntshop_open',
            icon = 'fa-solid fa-store',
            label = 'Browse ' .. Config.Label,
            distance = 2.5,
            onSelect = function()
                exports.ox_inventory:openInventory('shop', { type = Config.ShopId })
            end,
        },
    })
end

CreateThread(function()
    local b = Config.Blip
    if b.enabled then
        blip = AddBlipForCoord(Config.Ped.coords.x, Config.Ped.coords.y, Config.Ped.coords.z)
        SetBlipSprite(blip, b.sprite)
        SetBlipColour(blip, b.colour)
        SetBlipScale(blip, b.scale)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName('STRING')
        AddTextComponentSubstringPlayerName(b.label)
        EndTextCommandSetBlipName(blip)
    end
    spawnPed()
end)

AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    if ped and DoesEntityExist(ped) then DeleteEntity(ped) end
    if blip then RemoveBlip(blip) end
end)
