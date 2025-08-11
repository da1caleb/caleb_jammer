Config = {}

-- Base jam chance for any gun (0.0 to 1.0)
Config.BaseJamChance = 0.05 -- 5%

-- Max jam chance when weapon is fully worn
Config.MaxJamChance = 0.25 -- 25%

-- How much condition drops per shot
Config.ConditionLossPerShot = 0.002 -- 0.2%

-- Time in milliseconds to clear a jam
Config.UnjamTime = 3000

-- Cooldown after unjamming before the weapon can jam again
Config.JamCooldown = 5000

-- Default starting condition for all weapons (0.0 = broken, 1.0 = new)
Config.StartingCondition = 1.0

-- Notification method: "chat", "esx", "qb"
Config.NotifyMethod = "chat"