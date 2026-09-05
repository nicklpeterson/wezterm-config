local wezterm = require('wezterm')
local background = require('utils.background')
local act = wezterm.action

local mod = {
   SUPER = 'SUPER',
   SUPER_REV = 'SUPER|CTRL'
}

-- stylua: ignore
local keys = {
   -- misc/useful --
   { key = 'F1', mods = 'NONE', action = 'ActivateCopyMode' },
   { key = 'F2', mods = 'NONE', action = act.ActivateCommandPalette },
   { key = 'F3', mods = 'NONE', action = act.ShowLauncher },
   { key = 'F4', mods = 'NONE', action = act.ShowLauncherArgs({ flags = 'FUZZY|TABS' }) },
   {
      key = 'F5',
      mods = 'NONE',
      action = act.ShowLauncherArgs({ flags = 'FUZZY|WORKSPACES' }),
   },
   { key = 'F11', mods = 'NONE',    action = act.ToggleFullScreen },
   { key = 'F12', mods = 'NONE',    action = act.ShowDebugOverlay },
   { key = 'f',   mods = mod.SUPER, action = act.Search({ CaseInSensitiveString = '' }) },
   {
      key = 'u',
      mods = mod.SUPER_REV,
      action = wezterm.action.QuickSelectArgs({
         label = 'open url',
         patterns = {
            '\\((https?://\\S+)\\)',
            '\\[(https?://\\S+)\\]',
            '\\{(https?://\\S+)\\}',
            '<(https?://\\S+)>',
            '\\bhttps?://\\S+[)/a-zA-Z0-9-]+'
         },
         action = wezterm.action_callback(function(window, pane)
            local url = window:get_selection_text_for_pane(pane)
            wezterm.log_info('opening: ' .. url)
            wezterm.open_with(url)
         end),
      }),
   },

   -- accessibility --
   { key = '+',          mods = mod.SUPER, action = act.IncreaseFontSize },
   { key = '=',          mods = mod.SUPER, action = act.IncreaseFontSize },
   { key = '-',          mods = mod.SUPER, action = act.DecreaseFontSize },
   { key = '0',          mods = mod.SUPER, action = act.ResetFontSize },

   -- cursor movement --
   { key = 'LeftArrow',  mods = mod.SUPER, action = act.SendString '\u{1b}OH' },
   { key = 'RightArrow', mods = mod.SUPER, action = act.SendString '\u{1b}OF' },
   { key = 'Backspace',  mods = mod.SUPER, action = act.SendString '\u{15}' },

   -- copy/paste --
   { key = 'c',          mods = mod.SUPER, action = act.CopyTo('Clipboard') },
   { key = 'v',          mods = mod.SUPER, action = act.PasteFrom('Clipboard') },

   -- toggle background --
   {
      key = 'b',
      mods = 'SUPER',
      action = wezterm.action_callback(function(window, pane)
         background:toggle(window)
      end)
   },

   -- quit --
   { key = 'q',          mods = mod.SUPER, action = wezterm.action.QuitApplication },

   -- window management --
   { key = "LeftArrow",  mods = "ALT",     action = act.ActivatePaneDirection("Left") },
   { key = "DownArrow",  mods = "ALT",     action = act.ActivatePaneDirection("Down") },
   { key = "UpArrow",    mods = "ALT",     action = act.ActivatePaneDirection("Up") },
   { key = "RightArrow", mods = "ALT",     action = act.ActivatePaneDirection("Right") },

   -- new tab --
   { key  = 't', mods = mod.SUPER, action = act.SpawnTab('CurrentPaneDomain') },

   {
      key = 'm',
      mods = 'CTRL|SHIFT',
      action = wezterm.action.Hide,
   },
   { key = 'UpArrow',    mods = 'SHIFT',   action = wezterm.action.ToggleFullScreen },
   {
      key = 'RightArrow',
      mods = 'SHIFT',
      action = act.SplitHorizontal { domain = 'CurrentPaneDomain' },
   },
   {
      key = 'DownArrow',
      mods = 'SHIFT',
      action = act.SplitVertical { domain = 'CurrentPaneDomain' },
   },
   {
      key = 'w',
      mods = mod.SUPER,
      action = wezterm.action.CloseCurrentPane { confirm = true },
   },
   { key = 'Enter',      mods = mod.SUPER, action = wezterm.action.ToggleFullScreen },
   { key = 'LeftArrow',  mods = mod.SUPER, action = wezterm.action.ActivateTabRelative(-1) },
   { key = 'RightArrow', mods = mod.SUPER, action = wezterm.action.ActivateTabRelative(1) },
   { key = 'UpArrow', mods = mod.SUPER, action = wezterm.action.SpawnTab 'CurrentPaneDomain'},
   { key = 'DownArrow', mods = mod.SUPER, action = wezterm.action.CloseCurrentTab { confirm = false } },
}

-- stylua: ignore
local key_tables = {
   resize_font = {
      { key = 'k',      action = act.IncreaseFontSize },
      { key = 'j',      action = act.DecreaseFontSize },
      { key = 'r',      action = act.ResetFontSize },
      { key = 'Escape', action = 'PopKeyTable' },
      { key = 'q',      action = 'PopKeyTable' },
   },
   resize_pane = {
      { key = 'k',      action = act.AdjustPaneSize({ 'Up', 1 }) },
      { key = 'j',      action = act.AdjustPaneSize({ 'Down', 1 }) },
      { key = 'h',      action = act.AdjustPaneSize({ 'Left', 1 }) },
      { key = 'l',      action = act.AdjustPaneSize({ 'Right', 1 }) },
      { key = 'Escape', action = 'PopKeyTable' },
      { key = 'q',      action = 'PopKeyTable' },
   },
}

return {
   disable_default_key_bindings = true,
   -- disable_default_mouse_bindings = true,
   leader = { key = 'Space', mods = mod.SUPER_REV },
   keys = keys,
   key_tables = key_tables,
   mouse_bindings = mouse_bindings,
   window_decorations = "TITLE | RESIZE",
}
