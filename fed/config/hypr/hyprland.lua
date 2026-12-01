-- ~/.config/hypr/hyprland.lua

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1.5,
})

local terminal = "/home/leofltt/.local/bin/ghostty"
local menu = "wofi --show drun"
local wallpaper_loop = [[sh -c 'while true; do img=$(find "$HOME/Downloads/screensaver" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) ! -path "*/__MACOSX/*" | shuf -n 1); if [ -n "$img" ]; then pkill -x swaybg 2>/dev/null; swaybg -i "$img" -m fill & fi; sleep 3600; done']]

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.exec_cmd("sh -c 'pidof waybar >/dev/null || waybar'")
hl.exec_cmd("sh -c 'pidof mako >/dev/null || mako'")
hl.exec_cmd("sh -c 'pidof swaybg >/dev/null || " .. wallpaper_loop .. "'")

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
        ["col.active_border"] = "rgba(c0c0c0ee)",
        ["col.inactive_border"] = "rgba(383838aa)",
        layout = "dwindle",
    },
    decoration = {
        rounding = 6,
        blur = {
            enabled = true,
            size = 6,
            passes = 2,
            new_optimizations = true,
        },
    },
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        touchpad = {
            natural_scroll = true,
        },
    },
})

-- Core apps & window management
hl.bind("SUPER + T", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + slash", hl.dsp.exec_cmd(menu))
hl.bind("SUPER + A", hl.dsp.exec_cmd(menu))
hl.bind("SUPER + G", hl.dsp.window.float())
hl.bind("SUPER + F11", hl.dsp.window.fullscreen("0"))
hl.bind("SUPER + M", hl.dsp.window.fullscreen("1"))
hl.bind("SUPER + SHIFT + Escape", hl.dsp.exit())

-- Focus / move windows
hl.bind("SUPER + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

-- Workspaces
for i = 1, 9 do
    local ws = tostring(i)
    hl.bind("SUPER + " .. ws, hl.dsp.workspace.show({ ws }))
end

-- Mouse bindings
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Media / brightness keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true, locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { repeating = true, locked = true })
