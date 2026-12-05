-- FiveM Project: interactions on placed crafting benches and storage boxes
local attached = {} -- [decorationId] = { entity, targetId, point }

local function joaat(model)
    if type(model) == 'number' then return model end
    return GetHashKey(tostring(model))
end

local function lookup(model)
    local hash = joaat(model)
    for name, data in pairs(Config.Benches) do
        if joaat(name) == hash then
            return 'bench', data, name
        end
    end
    for name, data in pairs(Config.Boxes) do
        if joaat(name) == hash then
            return 'box', data, name
        end
    end
    return nil
end

local function detach(id)
    local entry = attached[id]
    if not entry then return end
    if entry.targetId and GetResourceState('ox_target') == 'started' then
        pcall(function()
            exports.ox_target:removeLocalEntity(entry.entity, entry.targetName)
        end)
    end
    if entry.point then
        entry.point:remove()
    end
    attached[id] = nil
end

local function ingredientText(ingredients)
    local parts = {}
    for name, count in pairs(ingredients) do
        parts[#parts + 1] = ('%sx %s'):format(count, name)
    end
    table.sort(parts)
    return table.concat(parts, ', ')
end

local crafting = false

local function openCraftMenu(decorationId, benchLabel)
    if crafting then return end
    local options = {}
    for i = 1, #Config.Recipes do
        local recipe = Config.Recipes[i]
        options[#options + 1] = {
            title = ('%s x%s'):format(recipe.label, recipe.count or 1),
            description = ingredientText(recipe.ingredients),
            metadata = { { label = 'Time', value = ('%.1f sec'):format((recipe.duration or 4000) / 1000) } },
            onSelect = function()
                if crafting then return end
                crafting = true
                local duration = recipe.duration or 4000
                local ok = lib.progressCircle({
                    duration = duration,
                    label = ('Crafting %s...'):format(recipe.label),
                    position = 'bottom',
                    useWhileDead = false,
                    canCancel = true,
                    disable = { move = true, car = true, combat = true },
                    anim = { dict = 'mini@repair', clip = 'fixing_a_player' },
                })
                crafting = false
                if not ok then
                    exports.qbx_core:Notify('You stopped crafting.', 'error')
                    return
                end
                local result = lib.callback.await('fp_housing:server:craft', false, decorationId, i)
                if result and result.ok then
                    exports.qbx_core:Notify(result.message or 'Crafted.', 'success')
                else
                    exports.qbx_core:Notify((result and result.message) or 'You cannot craft that.', 'error')
                end
            end,
        }
    end
    lib.registerContext({
        id = 'fp_housing_craft',
        title = benchLabel or 'Crafting Bench',
        options = options,
    })
    lib.showContext('fp_housing_craft')
end

local function attach(id, model, coords, entity)
    detach(id)
    local kind, data = lookup(model)
    if not kind then return end
    if not coords then return end
    local entry = { entity = entity, kind = kind, data = data }

    if GetResourceState('ox_target') == 'started' and entity and DoesEntityExist(entity) then
        local targetName = kind == 'bench' and 'fp_housing_craft' or 'fp_housing_stash'
        local ok = pcall(function()
            exports.ox_target:addLocalEntity(entity, {
                {
                    name = targetName,
                    label = kind == 'bench' and 'Craft' or ('Open ' .. (data.label or 'Storage')),
                    icon = kind == 'bench' and 'fa-solid fa-hammer' or 'fa-solid fa-box',
                    distance = Config.InteractDistance,
                    onSelect = function()
                        if kind == 'bench' then
                            openCraftMenu(id, data.label)
                        else
                            TriggerServerEvent('fp_housing:server:openStash', id)
                        end
                    end,
                },
            })
        end)
        if ok then
            entry.targetId = true
            entry.targetName = targetName
        end
    end

    -- E prompt as a backup (and for players who do not use the target eye)
    entry.point = lib.points.new({
        coords = vec3(coords.x, coords.y, coords.z),
        distance = Config.InteractDistance + 0.5,
        nearby = function(self)
            if IsDecorating then return end
            qbx.drawText3d({
                coords = self.coords,
                text = kind == 'bench' and '[E] - Craft' or ('[E] - ' .. (data.label or 'Storage')),
            })
            if IsControlJustPressed(0, 38) then
                if kind == 'bench' then
                    openCraftMenu(id, data.label)
                else
                    TriggerServerEvent('fp_housing:server:openStash', id)
                end
            end
        end,
    })

    attached[id] = entry
end

RegisterNetEvent('fp_housing:client:decorationSpawned', function(id, model, coords, entity)
    attach(id, model, coords, entity)
end)

RegisterNetEvent('fp_housing:client:decorationRemoved', function(id)
    detach(id)
end)

RegisterNetEvent('fp_housing:client:clearDecorations', function()
    for id in pairs(attached) do
        detach(id)
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    for id in pairs(attached) do
        detach(id)
    end
end)

-- FiveM Project: let qbx_properties show the price in the decorating menu.
exports('GetBoxPrice', function(model)
    local b = Config.Boxes[model]
    return b and b.price or nil
end)
