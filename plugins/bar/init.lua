local wezterm = require('wezterm')
local bar = wezterm.plugin.require("https://github.com/adriankarlen/bar.wezterm")

local tab_bar_config = {
    position = "bottom",
    max_width = 50,
    padding = {
        left = 1,
        right = 1,
        tabs = {
            left = 0,
            right = 2,
        },
    },
    separator = {
        space = 1,
        left_icon = "", -- wezterm.nerdfonts.fa_long_arrow_right,
        right_icon = wezterm.nerdfonts.fa_long_arrow_left,
        field_icon = wezterm.nerdfonts.indent_line,
    },
    modules = {
        tabs = {
            active_tab_fg = 3,
            active_tab_bg = "transparent",
            inactive_tab_fg = 8,
            inactive_tab_bg = "transparent",
            new_tab_fg = 1,
            new_tab_bg = "transparent",
        },
        workspace = {
            enabled = false,
            icon = wezterm.nerdfonts.cod_window,
            color = 8,
        },
        leader = {
            enabled = false,
            icon = wezterm.nerdfonts.oct_rocket,
            color = 2,
        },
        zoom = {
            enabled = false,
            icon = wezterm.nerdfonts.md_fullscreen,
            color = 4,
        },
        pane = {
            enabled = false,
            icon = wezterm.nerdfonts.cod_multiple_windows,
            color = 7,
        },
        username = {
            enabled = true,
            icon = wezterm.nerdfonts.fa_user,
            color = 6,
        },
        hostname = {
            enabled = false,
            icon = wezterm.nerdfonts.cod_server,
            color = 8,
        },
        clock = {
            enabled = true,
            icon = wezterm.nerdfonts.md_calendar_clock,
            format = "%l:%M %p",
            color = 5,
        },
        cwd = {
            enabled = false,
            icon = wezterm.nerdfonts.oct_file_directory,
            color = 7,
        },
        ssh = {
            enabled = false,
            icon = wezterm.nerdfonts.md_ssh,
            color = 5,
        },
        spotify = {
            enabled = false,
            icon = wezterm.nerdfonts.fa_spotify,
            color = 3,
            max_width = 64,
            throttle = 15,
        },
    },
}

local Tab_Bar_Plugin = {}

function Tab_Bar_Plugin:init(config)
    bar.apply_to_config(config, tab_bar_config)
end

return Tab_Bar_Plugin