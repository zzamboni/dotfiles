local wezterm = require("wezterm")
  local config = wezterm.config_builder()
  local act = wezterm.action

  config.keys = config.keys or {}

  table.insert(config.keys, {
    key = "r",
    mods = "CMD|SHIFT",
    action = wezterm.action_callback(function(window, pane)
      local current_title = window:active_tab():get_title() or ""

      window:perform_action(
        act.PromptInputLine({
          description = "Enter new tab title:",
          initial_value = current_title,
          action = wezterm.action_callback(function(inner_window, _, line)
            if line then
              inner_window:active_tab():set_title(line)
            end
          end),
        }),
        pane
      )
    end),
  })

  wezterm.on("format-tab-title", function(tab)
    -- Prefer a manually assigned title; otherwise use the active pane title.
    local title = tab.tab_title
    if not title or title == "" then
      title = tab.active_pane.title
    end

    return string.format(" %d: %s ", tab.tab_index + 1, title)
  end)

  return config