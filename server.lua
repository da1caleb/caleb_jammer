local function getIdentifier(src)
    if GetResourceState('es_extended') == 'started' and ESX then
        local xPlayer = ESX.GetPlayerFromId(src)
        return xPlayer and xPlayer.identifier
    elseif GetResourceState('qb-core') == 'started' and QBCore then
        local Player = QBCore.Functions.GetPlayer(src)
        return Player and Player.PlayerData.citizenid
    else
        -- Fallback to license
        for _, id in ipairs(GetPlayerIdentifiers(src)) do
            if id:find("license:") then
                return id
            end
        end
    end
    return nil
end

-- Create DB table if missing
MySQL.ready(function()
    MySQL.query([[
        CREATE TABLE IF NOT EXISTS weapon_conditions (
            id INT AUTO_INCREMENT PRIMARY KEY,
            identifier VARCHAR(64),
            weapon_hash VARCHAR(64),
            condition FLOAT,
            UNIQUE KEY unique_weapon (identifier, weapon_hash)
        )
    ]])
end)

RegisterNetEvent("caleb_jammer:updateCondition", function(weapon, condition)
    local src = source
    local identifier = getIdentifier(src)
    if not identifier then return end

    MySQL.query(
        "INSERT INTO weapon_conditions (identifier, weapon_hash, condition) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE condition = VALUES(condition)",
        { identifier, tostring(weapon), condition }
    )
end)

RegisterNetEvent("caleb_jammer:requestConditions", function()
    local src = source
    local identifier = getIdentifier(src)
    if not identifier then return end

    MySQL.query("SELECT weapon_hash, condition FROM weapon_conditions WHERE identifier = ?", { identifier }, function(result)
        local data = {}
        for _, row in ipairs(result) do
            data[tonumber(row.weapon_hash)] = row.condition
        end
        TriggerClientEvent("caleb_jammer:loadConditions", src, data)
    end)
end)
