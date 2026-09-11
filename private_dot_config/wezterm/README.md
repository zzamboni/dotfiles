# WezTerm configuration

`wezterm.lua` creates the config, applies settings modules in order, registers
event handlers, and returns the finished config.

| File | What belongs here |
| --- | --- |
| `config/appearance.lua` | Fonts, colors, window appearance, and tab bar settings |
| `config/shell.lua` | Default shell and future shell/environment settings |
| `config/keys.lua` | Keyboard shortcuts, key tables, and modifier behavior |
| `config/mouse.lua` | Mouse bindings and selection behavior |
| `events/startup.lua` | Window creation and maximization on GUI startup |
| `events/tabs.lua` | Optional padding workaround for stretching fancy tabs |

## Trying stretched fancy tabs

Set `stretch_fancy_tabs` near the top of `wezterm.lua` to `true` (enabled) or
`false` (original behavior), then save the file to reload the configuration.

The experiment keeps the fancy tab style and font, adds trailing spaces to
titles, and lets the renderer clip each tab to an equal share of the width.
Titles stay left-aligned. The new-tab `+` button is hidden while enabled because
it otherwise takes a share of the width; use the existing `Ctrl+T` binding.
The tab bar still stays hidden when there is only one tab.

This relies on the current fancy renderer's layout rather than a supported
stretch option: small gaps can remain, and the fixed padding may be insufficient
for exceptionally wide windows. Custom titles and tab indices are retained;
the custom title formatter replaces built-in title decorations such as progress
indicators. Disabling the toggle restores the built-in formatter and `+` button.

## Adding settings

Edit the module responsible for the setting. Each settings module exposes an
`apply(config)` function that modifies the shared config builder.

For a new area, create a module such as `config/scrollback.lua`:

```lua
local M = {}

function M.apply(config)
  config.scrollback_lines = 10000
end

return M
```

Then add `require('config.scrollback').apply(config)` to `wezterm.lua` before
`return config`. Module order is explicit; later assignments take precedence.
Modules that need WezTerm functions can use `local wezterm = require 'wezterm'`.

Keep event handlers in `events/`, expose a `register()` function, and call it
once from `wezterm.lua`, following `events/startup.lua`.
For an optional feature that also changes settings, `events/tabs.lua` shows an
`apply(config)` function called inside a condition instead.
