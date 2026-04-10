local Background = {}
Background.__index = Background

function Background:_init()
   local inital = {
      enabled = true,
      config = {},
      background_enabled_color_scheme = "",
      background_disabled_color_scheme = ""
   }
   local backgrounds = setmetatable(inital, self)
   return backgrounds
end

function Background:get_initial_config(options)
    self.enabled = options.enabled
    self.config = options.layers
    self.background_enabled_color_scheme = options.background_enabled_color_scheme
    self.background_disabled_color_scheme = options.background_disabled_color_scheme
    return self:_get_config()
end

function Background:toggle(window)
    self.enabled = not self.enabled

    window:set_config_overrides({
        color_scheme = self:_get_color_scheme(),
        background = self:_get_config()
    })
end

function Background:_get_config()
    if self.enabled then
        return self.config
    else 
        return {}
    end
end

function Background:_get_color_scheme()
    if self.enabled then
        return self.background_enabled_color_scheme
    else 
        return self.background_disabled_color_scheme
    end
end

return Background:_init()