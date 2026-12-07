local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- local bar = wezterm.plugin.require("https://github.com/adriankarlen/bar.wezterm")
-- bar.apply_to_config(config,
--                     {
--                      modules = {
--                        workspace = { enabled = false },
--                        pane = { enabled = false },
--                        username = { enabled = false },
--                        hostname = { enabled = false },
--                        cwd = { enabled = false },
--                        clock = { enabled = false },
--                      } 
--                     })

-- Load the theme rotator plugin
-- local theme_rotator = wezterm.plugin.require 'https://github.com/koh-sh/wezterm-theme-rotator'

-- Apply the plugin
-- theme_rotator.apply_to_config(config)

-- local tabline = wezterm.plugin.require("https://github.com/michaelbrusegard/tabline.wez")
-- tabline.setup({
--     options = { theme = 'GruvboxDark' }
-- })
-- tabline.apply_to_config(config)

-- Keep the order explicit: later modules can override earlier settings.
require('appearance').apply(config)
require('shell').apply(config)
require('keys').apply(config)
-- require('mouse').apply(config)

require('startup').register()

return config
