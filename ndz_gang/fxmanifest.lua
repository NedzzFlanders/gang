fx_version 'cerulean'
game 'gta5'

author 'Nedzz Flanders'
description 'Ndz Jobs'

lua54 'yes'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/cl_menuf6.lua',
    'client/cl_job.lua',
    'client/cl_vehicule.lua',
    'client/cl_boss.lua',
    'client/cl_cloakroom.lua',
    'client/cl_coffre.lua',
    -- 'client/cl_missionpnj.lua',
    'client/cl_utils.lua',
    'UI/menu.lua'
}

server_scripts {
    'server/server.lua',
	'@mysql-async/lib/MySQL.lua'
}
