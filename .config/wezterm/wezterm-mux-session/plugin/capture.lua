local wezterm = require('wezterm')

local M = {}

local function capture_pane_layout(tab)
    local panes = {}

    -- TODO: capture actual layout of panes
    for _, pane_info in ipairs(tab:panes_with_info()) do
        local pane = pane_info.pane
        table.insert(panes, {
            cwd = pane:get_current_working_dir().path,
            cursor_position = pane:get_cursor_position(),
            dimensions = pane:get_dimensions(),
            id = pane:pane_id(),
        })
    end

    return panes
end

local function capture_window_state(window)
    local tabs = {}

    for _, tab in ipairs(window:tabs()) do
        table.insert(tabs, {
            active_pane_id = tab:active_pane():pane_id(),
            title = tab:get_title(),
            panes = capture_pane_layout(tab),
        })
    end

    return tabs
end

M.capture_mux_state = function()
    local windows = {}

    for _, window in ipairs(wezterm.mux.all_windows()) do
        table.insert(windows, {
            -- there seems to be no way to know whether this was set explicitly
            -- title = window:get_title(),
            workspace = window:get_workspace(),
            tabs = capture_window_state(window),
        })
    end

    return windows
end

return M
