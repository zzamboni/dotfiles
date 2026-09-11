local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Set false to restore the original fancy tabs and the new-tab button.
local stretch_fancy_tabs = true

-- Keep the order explicit: later modules can override earlier settings.
require('config.appearance').apply(config)
require('config.shell').apply(config)
require('config.keys').apply(config)
require('config.mouse').apply(config)

require('events.startup').register()

if stretch_fancy_tabs then
  require('events.tabs').apply(config)
end

return config
