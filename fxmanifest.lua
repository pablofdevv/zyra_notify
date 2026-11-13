fx_version 'cerulean'

game 'gta5'
lua54 'yes'

name 'zyra_notify'
description 'Zyra Notification & Text UI System (Multi-Framework)'
version '1.0.0'
author 'Zyra Store'

ui_page 'html/ui.html'

files {
    'html/images/*.*',
    'html/fonts/*.*',
    'html/css/*.css',
    'html/js/*.js',
    'html/sounds/*.ogg',
    'html/ui.html'
}

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/3d.lua',
    'client/main.lua',
    'custom/main.lua',
    'custom/business.lua'
}

server_scripts {
    'server.lua',
    'server/business.lua'
}

exports {
    'CreateHelp',
    'UpdateHelp',
    'RemoveHelp',
    'ClearAllHelps',
    'ShowNotification',
    'SendBusinessNotify'
}

escrow_ignore {
    'config.lua',
    'custom/main.lua',
    'custom/business.lua',
    'README.md'
}