-- Converted from hyprland.conf to the new Hyprland Lua config format (0.55+)
-- Original hyprlang file preserved as hyprland.conf.bak — see wiki for the full API:
-- https://wiki.hypr.land/Configuring/Start/

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
hl.env("HYPRCURSOR_THEME", "rose-pine-hyprcursor")
hl.env("HYPRCURSOR_SIZE", "32")

------------------
---- MONITORS ----
------------------
-- monitor=,preferred,auto,auto
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
})

-- monitor=HDMI-A-1,preferred,auto,1
hl.monitor({
    output = "HDMI-A-1",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

-- Workspace <-> monitor binding
-- NOTE: verify this field name against the current Workspace-Rules wiki page —
-- it's the direct equivalent of "workspace=1, monitor:HDMI-A-1" but I couldn't
-- confirm the exact key name from the official example config.
hl.workspace_rule({ workspace = "1", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "3", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "4", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "5", monitor = "eDP-1" })

---------------
---- MISC -----
---------------
hl.config({
    cursor = {
        inactive_timeout = 5,
    },
})

-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    hl.exec_cmd("wayscriber --daemon")
    hl.exec_cmd("waybar & hyprpaper & mako & hypridle & hyprlock & hyprsunset & batsignal -w 20 -c 10 -d 5 & playerctld")
end)

---------------------
---- WINDOW RULES ----
---------------------
hl.window_rule({
    match = { class = ".*Vnc.*" },
    center = true,
})

---------------
---- INPUT ----
---------------
hl.config({
    input = {
        kb_layout = "gb,us",
        kb_options = "grp:alt_shift_toggle",
        follow_mouse = 1,
        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
        touchpad = {
            natural_scroll = false,
            tap_button_map = "lmr",
        },
    },
})

-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 0,
        border_size = 3,
        col = {
            active_border = "rgba(d8a657ee)",
            inactive_border = "rgba(a89984aa)",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 0,
        blur = {
            enabled = false,
        },
    },
    animations = {
        enabled = false,
    },
})

hl.config({
    dwindle = {
        preserve_split = true,
        smart_split = false,
    },
})

hl.config({
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        disable_autoreload = false,
    },
    ecosystem = {
        no_update_news = false,
    },
    debug = {
        disable_logs = false,
    },
})

---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER"

-- Volume / mute (SUPER + F5/F6/F7)
hl.bind(mainMod .. " + F5", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind(mainMod .. " + F6", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind(mainMod .. " + F7", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))

-- Media playback (SUPER + F8/F9/F10)
hl.bind(mainMod .. " + F8", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind(mainMod .. " + F9", hl.dsp.exec_cmd("playerctl previous"))
hl.bind(mainMod .. " + F10", hl.dsp.exec_cmd("playerctl next"))

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("alacritty"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("code"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd("rofi -show drun -disable-history -show-icons"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("thunar"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd('grim -g "$(slurp)"'))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("makoctl dismiss --all"))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("killall -SIGUSR1 waybar"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("wayscriber --daemon-toggle"))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("wayscriber --daemon-toggle --freeze"))

-- NOTE: fullscreen + splitratio dispatchers weren't in the official example config
-- I pulled — double check these two against the current wiki keybind reference.
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("~/.config/hypr/rotate-monitor.sh"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("~/.config/hypr/rotate-monitor-reverse.sh"))
hl.bind(mainMod .. " + equal", hl.dsp.layout("splitratio 0.02"))
hl.bind(mainMod .. " + minus", hl.dsp.layout("splitratio -0.02")) 
hl.bind(mainMod .. " + SHIFT + equal", hl.dsp.layout("splitratio 0.1"))
hl.bind(mainMod .. " + SHIFT + minus", hl.dsp.layout("splitratio -0.1"))
hl.bind(mainMod .. " + backspace", hl.dsp.layout("splitratio 1 exact"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())


-- Move focus
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Move window
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))

-- Switch workspaces (SUPER + 0-9) and move window to workspace (SUPER+SHIFT+0-9)
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Function/media keys
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), { locked = true, repeating = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
