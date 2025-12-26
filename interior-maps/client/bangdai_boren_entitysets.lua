local interiors = {
    {
        ipl = 'bangdai_jajan_int',
        coords = { x = -2038.05500000, y = -477.91320000, z = 8.32633900 },
        entitySets = {
            { name = 'prop_int1', enable = true },
            { name = 'locker', enable = true },
            { name = 'casino', enable = true },
            { name = 'bossroom', enable = true },
            { name = 'kitchen', enable = true },
        }
    },
}

CreateThread(function()
    for _, interior in ipairs(interiors) do
        if not interior.ipl or not interior.coords or not interior.entitySets then
            print('^5[bangdai_boren]^7 ^1Error while loading interior.^7')
            return
        end
        RequestIpl(interior.ipl)
        local interiorID = GetInteriorAtCoords(interior.coords.x, interior.coords.y, interior.coords.z)
        if IsValidInterior(interiorID) then
            for __, entitySet in ipairs(interior.entitySets) do
                if entitySet.enable then
                    EnableInteriorProp(interiorID, entitySet.name)
                    if entitySet.color then
                        SetInteriorPropColor(interiorID, entitySet.name, entitySet.color)
                    end
                else
                    DisableInteriorProp(interiorID, entitySet.name)
                end
            end
            RefreshInterior(interiorID)
        end
    end
end)