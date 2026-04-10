local Config = require('config')

-- require('events.tab-title').setup({ hide_active_tab_unseen = false, unseen_icon = 'numbered_box' })

return Config:init()
   :append(require('config.appearance'))
   :append(require('config.bindings'))
   :append(require('config.launch')).options