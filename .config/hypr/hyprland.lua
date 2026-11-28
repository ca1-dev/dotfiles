require('hyprland.binds')

hl.config {
    general = {
        border_size = 0,
        gaps_in = 4,
        gaps_out = 8,
        layout = 'master',

        resize_on_border = true,
    },

    decoration = {
        rounding = 16,
        rounding_power = 4.0,
        blur = {
            enabled = true,
            size = 4,
            passes = 1,
            noise = 0.0,
            contrast = 1.0,
            vibrancy = 0.0,
            vibrancy_darkness = 0.0,
            popups = true,
        },
        shadow = {
            enabled = true,
            range = 4,
            render_power = 2,
            color = '#00000040',
            offset = { 0, 0 },
        },
    },

    animations = { enabled = true },

    input = { follow_mouse = 2, float_switch_override_focus = 0 },

    gestures = {
        workspace_swipe_distance = 25,
        workspace_swipe_min_speed_to_force = 5,
        workspace_swipe_invert = false,
    },

    misc = {
        disable_hyprland_logo = true,
        font_family = 'Inter',
        disable_splash_rendering = true,
    },

    cursor = { no_warps = true },

    ecosystem = { no_update_news = true, no_donation_nag = true },

    master = { allow_small_split = true, mfact = 0.5 },
}

hl.gesture { fingers = 3, direction = 'horizontal', action = 'workspace' }

-- animtions
hl.curve('windowBezier', {
    type = 'bezier',
    points = { { 0.3, 0.9 }, { 0.2, 1.00 } },
})
hl.curve('workspaceBezier', {
    type = 'bezier',
    points = { { 0.3, 0.9 }, { 0.4, 1.00 } },
})
hl.animation { leaf = 'windows', enabled = true, speed = 3.5, bezier = 'windowBezier' }
hl.animation { leaf = 'layers', enabled = true, speed = 3.5, bezier = 'windowBezier' }
hl.animation { leaf = 'fade', enabled = true, speed = 3.5, bezier = 'windowBezier' }
hl.animation { leaf = 'border', enabled = false, speed = 3.5, bezier = 'windowBezier' }
hl.animation { leaf = 'borderangle', enabled = false, speed = 3.5, bezier = 'windowBezier' }
hl.animation { leaf = 'workspaces', enabled = true, speed = 3.5, bezier = 'workspaceBezier' }

-- start with 9 persistent workspaces
hl.workspace_rule { workspace = 1, persistent = true }
hl.workspace_rule { workspace = 2, persistent = true }
hl.workspace_rule { workspace = 3, persistent = true }
hl.workspace_rule { workspace = 4, persistent = true }
hl.workspace_rule { workspace = 5, persistent = true }
hl.workspace_rule { workspace = 6, persistent = true }
hl.workspace_rule { workspace = 7, persistent = true }
hl.workspace_rule { workspace = 8, persistent = true }
hl.workspace_rule { workspace = 9, persistent = true }

require('hyprland.local')

-- Autostart
hl.on('hyprland.start', function()
    hl.exec_cmd('nm-applet')
    hl.exec_cmd('hyprpaper --config ~/.config/hypr/themes/' ..
        os.getenv('THEME') .. '/hyprpaper.conf')
    hl.exec_cmd('rm ~/.config/gtk-4.0/gtk.css')
    hl.exec_cmd('ignis init')
    hl.exec_cmd('fcitx5')
    hl.exec_cmd('blueman-applet')
end)

-- Exec (run every reload)
hl.dispatch(hl.dsp.focus { workspace = 1 })
