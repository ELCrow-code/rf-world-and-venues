-- FiveM Project: server side for home benches and storage boxes
-- Access always goes through qbx_properties HasAccess (owner + keyholders).

-- FiveM's joaat() works on the server. Look up benches and boxes by hash and by name
-- because decorations may be stored as a model name or as a hash.
local benchByHash = {}
local boxByHash = {}

local function modelHash(name)
    if type(name) == 'number' then return name end
    return joaat(tostring(name))
end

for name, data in pairs(Config.Benches) do
    local hash = modelHash(name)
    benchByHash[hash] = data
    benchByHash[name] = data
    benchByHash[tostring(hash)] = data
end

for name, data in pairs(Config.Boxes) do
    local hash = modelHash(name)
    boxByHash[hash] = data
    boxByHash[name] = data
    boxByHash[tostring(hash)] = data
end

local function getBench(model)
    if benchByHash[model] then return benchByHash[model] end
    if type(model) == 'string' and tonumber(model) and benchByHash[tonumber(model)] then
        return benchByHash[tonumber(model)]
    end
    return benchByHash[modelHash(model)]
end

local function getBox(model)
    if boxByHash[model] then return boxByHash[model] end
    if type(model) == 'string' and tonumber(model) and boxByHash[tonumber(model)] then
        return boxByHash[tonumber(model)]
    end
    return boxByHash[modelHash(model)]
end

local function stashId(decorationId)
    return ('fp_homebox_%s'):format(decorationId)
end

local function playerInProperty(src)
    if GetResourceState('qbx_properties') ~= 'started' then return nil end
    return exports.qbx_properties:GetEnteredProperty(src)
end

local function playerHasAccess(src, propertyId)
    local player = exports.qbx_core:GetPlayer(src)
    if not player or not propertyId then return false end
    return exports.qbx_properties:HasAccess(player.PlayerData.citizenid, propertyId) == true
end

local function getDecoration(decorationId)
    return MySQL.single.await('SELECT id, model, property_id FROM properties_decorations WHERE id = ?', { decorationId })
end

local function assertUse(src, decorationId, expect)
    local propertyId = playerInProperty(src)
    if not propertyId then
        return nil, 'You need to be inside the home.'
    end
    if not playerHasAccess(src, propertyId) then
        return nil, 'You do not have a key to this home.'
    end
    local dec = getDecoration(decorationId)
    if not dec or tonumber(dec.property_id) ~= tonumber(propertyId) then
        return nil, 'That is not in this home.'
    end
    if expect == 'bench' and not getBench(dec.model) then
        return nil, 'That is not a crafting bench.'
    end
    if expect == 'box' and not getBox(dec.model) then
        return nil, 'That is not a storage box.'
    end
    return dec
end

RegisterNetEvent('fp_housing:server:openStash', function(decorationId)
    local src = source
    decorationId = tonumber(decorationId)
    if not decorationId then return end
    local dec, err = assertUse(src, decorationId, 'box')
    if not dec then
        exports.qbx_core:Notify(src, err, 'error')
        return
    end
    local cfg = getBox(dec.model)
    local id = stashId(decorationId)
    exports.ox_inventory:RegisterStash(id, cfg.label or 'Storage Box', cfg.slots or 20, cfg.maxWeight or 40000, false)
    exports.ox_inventory:forceOpenInventory(src, 'stash', id)
end)

-- Block anyone who is not the owner or a keyholder, and anyone not currently inside.
exports.ox_inventory:registerHook('openInventory', function(payload)
    local id = payload.inventoryId
    if type(id) ~= 'string' then return false end
    local decorationId = id:match('^fp_homebox_(%d+)$')
    if not decorationId then return false end
    local dec = assertUse(payload.source, tonumber(decorationId), 'box')
    return dec ~= nil
end, {
    inventoryFilter = {
        '^fp_homebox_%d+',
    }
})

lib.callback.register('fp_housing:server:craft', function(source, decorationId, recipeIndex)
    decorationId = tonumber(decorationId)
    recipeIndex = tonumber(recipeIndex)
    if not decorationId or not recipeIndex then
        return { ok = false, message = 'Invalid craft.' }
    end
    local dec, err = assertUse(source, decorationId, 'bench')
    if not dec then
        return { ok = false, message = err }
    end
    local recipe = Config.Recipes[recipeIndex]
    if not recipe then
        return { ok = false, message = 'Unknown recipe.' }
    end

    for item, count in pairs(recipe.ingredients) do
        local have = exports.ox_inventory:GetItemCount(source, item) or 0
        if have < count then
            return { ok = false, message = ('You need %sx %s.'):format(count, item) }
        end
    end

    local giveCount = recipe.count or 1
    if not exports.ox_inventory:CanCarryItem(source, recipe.name, giveCount) then
        return { ok = false, message = 'You cannot carry that.' }
    end

    for item, count in pairs(recipe.ingredients) do
        local removed = exports.ox_inventory:RemoveItem(source, item, count)
        if not removed then
            return { ok = false, message = 'The ingredients could not be removed.' }
        end
    end

    local added = exports.ox_inventory:AddItem(source, recipe.name, giveCount)
    if not added then
        -- Give ingredients back if the result could not be added.
        for item, count in pairs(recipe.ingredients) do
            exports.ox_inventory:AddItem(source, item, count)
        end
        return { ok = false, message = 'The item could not be added.' }
    end

    return { ok = true, message = ('You crafted %sx %s.'):format(giveCount, recipe.label or recipe.name) }
end)

---Used by qbx_properties before deleting a decoration. Boxes with items cannot be removed.
---@param decorationId number
---@return boolean allowed
---@return string|nil reason
local function canRemoveDecoration(decorationId)
    decorationId = tonumber(decorationId)
    if not decorationId then return true end
    local dec = getDecoration(decorationId)
    if not dec or not getBox(dec.model) then
        return true
    end
    local id = stashId(decorationId)
    local ok, inv = pcall(function()
        return exports.ox_inventory:GetInventory(id, false)
    end)
    if not ok or type(inv) ~= 'table' then
        return true
    end
    local items = inv.items or inv
    if type(items) ~= 'table' then return true end
    for _, item in pairs(items) do
        if type(item) == 'table' and ((item.count and item.count > 0) or (item.amount and item.amount > 0)) then
            return false, 'Empty this storage box before removing it.'
        end
    end
    return true
end

exports('CanRemoveDecoration', canRemoveDecoration)

-- FiveM Project: charge for and cap placeable storage boxes. Called by qbx_properties
-- right before it inserts a NEW decoration. Returns ok, reason.
local function chargeForBox(src, propertyId, model)
    local cfg = getBox(model)
    if not cfg then return true end
    local function deny(msg)
        TriggerClientEvent('ox_lib:notify', src, { title = 'Storage', description = msg, type = 'error' })
        return false, msg
    end
    local rows = MySQL.query.await('SELECT model FROM properties_decorations WHERE property_id = ?', { propertyId }) or {}
    local count = 0
    for i = 1, #rows do
        if getBox(rows[i].model) then count = count + 1 end
    end
    local max = Config.MaxBoxesPerProperty or 10
    if count >= max then
        return deny(('This home already has the maximum of %d storage boxes.'):format(max))
    end
    local price = tonumber(cfg.price) or 0
    if price <= 0 then return true end
    local player = exports.qbx_core:GetPlayer(src)
    if not player then return false, 'no player' end
    local bank = player.PlayerData.money.bank or 0
    local cash = player.PlayerData.money.cash or 0
    if bank + cash < price then
        return deny(('You need $%d to place a %s.'):format(price, cfg.label or 'storage box'))
    end
    local fromBank = math.min(bank, price)
    local fromCash = price - fromBank
    if fromBank > 0 then player.Functions.RemoveMoney('bank', fromBank, 'home-storage-box') end
    if fromCash > 0 then player.Functions.RemoveMoney('cash', fromCash, 'home-storage-box') end
    TriggerClientEvent('ox_lib:notify', src, { title = 'Storage', description = ('Paid $%d for a %s.'):format(price, cfg.label or 'storage box'), type = 'success' })
    return true
end
exports('ChargeForBox', chargeForBox)
