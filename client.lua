local weaponCondition = {}
local isJammed = false
local lastJamTime = 0

local function notify(msg)
    if Config.NotifyMethod == "esx" and ESX then
        ESX.ShowNotification(msg)
    elseif Config.NotifyMethod == "qb" and QBCore then
        QBCore.Functions.Notify(msg)
    else
        TriggerEvent('chat:addMessage', { args = { '^1[Jam]^0 ' .. msg } })
    end
end

local function getCurrentWeapon()
    local ped = PlayerPedId()
    local _, weapon = GetCurrentPedWeapon(ped, true)
    return weapon
end

local function getWeaponCondition(weapon)
    if not weaponCondition[weapon] then
        weaponCondition[weapon] = Config.StartingCondition
    end
    return weaponCondition[weapon]
end

local function reduceCondition(weapon)
    weaponCondition[weapon] = math.max(0.0, getWeaponCondition(weapon) - Config.ConditionLossPerShot)
    TriggerServerEvent("caleb_jammer:updateCondition", weapon, weaponCondition[weapon])
end

local function getJamChance(weapon)
    local cond = getWeaponCondition(weapon)
    return Config.BaseJamChance + ((1.0 - cond) * (Config.MaxJamChance - Config.BaseJamChance))
end

local function unjamWeapon()
    notify("Clearing weapon jam...")
    local ped = PlayerPedId()
    TaskPlayAnim(ped, "weapons@first_person@aim_rng@generic@projectile@thermal_charge@", "plant_floor", 3.0, -1, -1, 49, 0, 0, 0, 0)
    Citizen.Wait(Config.UnjamTime)
    ClearPedTasks(ped)
    isJammed = false
    lastJamTime = GetGameTimer()
    notify("Weapon ready!")
end

-- Animations
Citizen.CreateThread(function()
    RequestAnimDict("weapons@first_person@aim_rng@generic@projectile@thermal_charge@")
    while not HasAnimDictLoaded("weapons@first_person@aim_rng@generic@projectile@thermal_charge@") do
        Citizen.Wait(10)
    end
end)

-- Receive saved condition from server
RegisterNetEvent("caleb_jammer:loadConditions", function(data)
    weaponCondition = data or {}
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local ped = PlayerPedId()
        local weapon = getCurrentWeapon()

        if isJammed then
            DisablePlayerFiring(ped, true)
            if IsControlJustPressed(0, 38) then
                unjamWeapon()
            end
        else
            if IsPedShooting(ped) and weapon ~= `WEAPON_UNARMED` then
                reduceCondition(weapon)
                if GetGameTimer() - lastJamTime > Config.JamCooldown then
                    if math.random() < getJamChance(weapon) then
                        isJammed = true
                        notify("Your weapon jammed! Press [E] to clear.")
                    end
                end
            end
        end
    end
end)

-- Request data on player load
AddEventHandler('playerSpawned', function()
    TriggerServerEvent("caleb_jammer:requestConditions")
end)
