fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'pigeon-point'
author 'Pigeon Studios'
description 'Point your finger where you look on B, with GTA Online\'s own pointing animation, synced for everyone.'
version '1.0.0'
repository 'https://github.com/pigeon-studios-uk/pigeon-point'

-- Pigeon Studios version registry entry, read by server/version_check.lua.
pigeon_slug 'pigeon-point'

client_scripts {
    'configuration/config.lua',
    'locales/*.lua',
    'client/main.lua',
}

server_scripts {
    'server/version_check.lua',
}
