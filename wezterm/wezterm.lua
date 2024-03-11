-- Import the wezterm module
local wezterm = require 'wezterm'
-- Creates a config object which we will be adding our config to
local config = wezterm.config_builder()

config.window_decorations = 'RESIZE'

config.window_frame = {
  font = wezterm.font({ family = 'SF Pro', weight = 'Medium' }),
  font_size = 16,
  active_titlebar_bg = '#001A31',
  inactive_titlebar_bg = '#001A31',
  active_titlebar_fg = '#FFFFFF',
}

config.font = wezterm.font({ family = 'Fira Code', weight = 'Medium' })
config.font_size = 18

config.colors = {
  selection_bg = '#4C2E4C',
  selection_fg = '#FFFFFF',

  tab_bar = {
    active_tab = {
          bg_color = '#000000',
          fg_color = '#ffffff',

        },
        inactive_tab = {
          bg_color = '#002B52',
          fg_color = '#A2C6E6',

        },
        inactive_tab_edge = '#002B52',

        new_tab = {
              bg_color = '#002B52',
              fg_color = '#ffffff',

            },


  }
}

config.scrollback_lines = 6400
config.enable_scroll_bar = true

config.hyperlink_rules = wezterm.default_hyperlink_rules()

-- make task numbers clickable
-- the first matched regex group is captured in $1.
table.insert(config.hyperlink_rules, {
  regex = [[\b[tt](\d+)\b]],
  format = 'https://example.com/tasks/?t=$1',
})


-- Returns our config to be evaluated. We must always do this at the bottom of this file
return config
