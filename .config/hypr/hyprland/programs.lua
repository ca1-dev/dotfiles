local M = {}

M.terminal = 'wezterm start --always-new-process'
M.browser = 'firefox'
M.launcher = 'tofi-run -c ~/.config/tofi/themes/$THEME | sh'
M.color_picker = 'hyprpicker -f hex -n -a'

M.screenshot =
'XDG_SCREENSHOTS_DIR=~/Pictures/screenshots grimblast copysave area'

M.reload_wallpaper =
'pkill hyprpaper; hyprpaper --config ~/.config/hypr/themes/tokyonight/hyprpaper.conf'

return M
