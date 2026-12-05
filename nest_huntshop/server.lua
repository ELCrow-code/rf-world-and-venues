-- FiveM Project: register the shop with ox_inventory (runtime only, no data file edits)
-- FiveM Project: ox_inventory loads its shops module a moment after it reports 'started',
-- so keep retrying RegisterShop (up to ~2 minutes) instead of failing on the first try.
CreateThread(function()
    while GetResourceState('ox_inventory') ~= 'started' do Wait(500) end
    for attempt = 1, 120 do
        local ok = pcall(function()
            local inventory = {}
            for _, it in ipairs(Config.Items) do
                if exports.ox_inventory:Items(it.name) then
                    inventory[#inventory + 1] = { name = it.name, price = it.price }
                else
                    print(('^3[nest_huntshop]^0 item "%s" is not in ox_inventory, skipped'):format(it.name))
                end
            end
            exports.ox_inventory:RegisterShop(Config.ShopId, {
                name = Config.Label,
                inventory = inventory,
            })
        end)
        if ok then
            print(('^2[nest_huntshop]^0 shop registered (attempt %d)'):format(attempt))
            return
        end
        Wait(1000)
    end
    print('^1[nest_huntshop]^0 could not register the shop with ox_inventory after 2 minutes')
end)
