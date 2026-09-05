local Config = require('config')
local Tab_Bar_Plugin = require('plugins.bar')

local config = Config:init()
    :append(require('config.appearance'))
    :append(require('config.bindings'))
    :append(require('config.launch')).options

-- plugins
Tab_Bar_Plugin:init(config)

return config
