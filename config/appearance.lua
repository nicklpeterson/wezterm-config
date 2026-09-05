local wezterm = require('wezterm')
local background = require('utils.background')

-- Currently Installed Fonts:
--   - JetBrainsMono Nerd Font
--   - FantasqueSansM Nerd Font
--
-- For more fonts download them at https://www.nerdfonts.com/
-- and add the font to ~/.config/wezterm/fonts

local font_family = 'JetBrainsMono Nerd Font'

local tab_active_color = '#282828'
local tab_active_text_color = '#c0c0c0'

local tab_inactive_hover_color = '#4e4e4e'
local tab_inactive_hover_text_color = '#909090'

local background_image = wezterm.home_dir .. '/.config/wezterm/backdrops/ski-grab.jpg'

local background_enabled_initially = false

-- local background_disabled_color_scheme = 'Gruvbox Dark (Gogh)'
local background_disabled_color_scheme = 'Catppuccin Mocha'
local background_enabled_color_scheme = 'Catppuccin Mocha'

-- local background_disabled_color_scheme = 'Gruvbox Dark (Gogh)'
-- local background_enabled_color_scheme = 'Gruvbox Dark (Gogh)'

local function color_scheme()
    if background_enabled_initially then
        return background_enabled_color_scheme
    else
        return background_disabled_color_scheme
    end
end

return {
    -- Initial Size
    initial_cols = 120,
    initial_rows = 120,
    adjust_window_size_when_changing_font_size = false,

    -- Font
    font_dirs = { wezterm.home_dir .. '/.config/wezterm/fonts' },
    font_size = 16,

    font = wezterm.font({
        family = font_family,
        weight = 'Regular',
    }),

    -- Cursor
    default_cursor_style = 'SteadyBar',

    -- Background: the layers field is the config when background is enabled
    background = background:get_initial_config({
        enabled = background_enabled_initially,
        background_enabled_color_scheme = background_enabled_color_scheme,
        background_disabled_color_scheme = background_disabled_color_scheme,
        layers = {
            {
                source = { File = background_image },
                horizontal_align = 'Center',
            },
            {
                source = { Color = '#1f1f28' },
                height = '120%',
                width = '120%',
                vertical_offset = '-10%',
                horizontal_offset = '-10%',
                opacity = 0.70,
            },
        }
    }),

    -- Color
    color_scheme = color_scheme(),

    -- Tab Bar
    enable_tab_bar = true,
    hide_tab_bar_if_only_one_tab = false,

    colors = {
        tab_bar = {
            active_tab = {
                bg_color = tab_active_color,
                fg_color = tab_active_text_color,
                intensity = 'Normal',
            },

            inactive_tab_hover = {
                bg_color = tab_inactive_hover_color,
                fg_color = tab_inactive_hover_text_color,
                intensity = 'Half',
            },

            new_tab_hover = {
                bg_color = tab_inactive_hover_color,
                fg_color = tab_inactive_hover_text_color,
                italic = false,
                intensity = 'Half',
            },
        },
    }
}
