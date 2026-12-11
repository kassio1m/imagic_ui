fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Imagic Studios'
description 'Standalone OOP UI library for FiveM'
version '1.0.0'

ui_page 'web/index.html'

shared_scripts {
    'shared/config.lua',
    'shared/locales.lua'
}

client_scripts {
    'client/core.lua',
    'client/nui.lua',
    'client/modules/*.lua',
    'client/init.lua'
}

server_scripts {
    'server/callbacks.lua',
    'server/init.lua'
}

files {
    'web/index.html',
    'web/css/*.css',
    'web/js/*.js',
    'web/js/components/*.js',
    'web/assets/**/*'
}
