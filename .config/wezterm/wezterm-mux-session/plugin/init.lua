local capture = require('wezterm-mux-session.plugin.capture')
local load = require('wezterm-mux-session.plugin.load')
local state = require('wezterm-mux-session.plugin.state')

local M = {}

M.capture = capture.capture_mux_state

M.load = load.load

M.write_to_file = state.write_state

M.read_from_file = state.read_state

return M
