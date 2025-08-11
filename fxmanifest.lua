fx_version 'cerulean'
game 'gta5'

author 'da1caleb'
description ' Any Gun Jamming Script with Weapon Condition + Database Saving'
version '1.2.0'

shared_script 'config.lua'

client_scripts {
    'client.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}