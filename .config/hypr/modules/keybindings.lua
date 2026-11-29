local mainMod = "SUPER"
local env = require("modules.environment_variables")

-- Basics (Sway-style)
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(env.terminal))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("pkill rofi || rofi -show drun -show-icons"))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd("pkill rofi || rofi -show drun -show-icons"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))
hl.bind(mainMod .. " + SHIFT + space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + S", hl.dsp.layout("togglesplit"))

-- Apps favoritmu
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("thunar"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("zen-browser"))
hl.bind(mainMod .. " + CTRL + Escape", hl.dsp.exec_cmd("kitty --class btop -e btop"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("kitty -e nvim"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("kitty --class bluetui -e bluetui"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("kitty --class nmtui -e nmtui"))

-- Lock & Power (Sway-style)
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + BackSpace", hl.dsp.exec_cmd("systemctl poweroff"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("systemctl reboot"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exit())

-- Clipboard & Screenshot (Sway-style)
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -theme ~/.config/rofi/config.rasi | cliphist decode | wl-copy"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("grim - | wl-copy"))
hl.bind("CTRL + SHIFT + Print", hl.dsp.exec_cmd("slurp | grim -g - - | wl-copy"))
hl.bind("Print", hl.dsp.exec_cmd([[mkdir -p ~/Pictures/Screenshots && FILE=~/Pictures/Screenshots/ss_$(date +%Y-%m-%d_%H-%M-%S).png && grim "$FILE" && wl-copy < "$FILE"]]))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd([[mkdir -p ~/Pictures/Screenshots && FILE=~/Pictures/Screenshots/ss_$(date +%Y-%m-%d_%H-%M-%S).png && grim -g "$(slurp)" "$FILE" && wl-copy < "$FILE"]]))

-- Navigasi Fokus (Vim keys + Panah + Alt+Tab)
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind("ALT + Tab", hl.dsp.exec_cmd("hyprctl dispatch cyclenext"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd("hyprctl dispatch cyclenext prev"))

-- Pindah Jendela (Vim keys + Panah)
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))

-- Workspaces 1-10
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Mouse drag & resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Volume, Brightness & Media
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +10%"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"), { locked = true, repeating = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Power Menu (SUPER + Escape)
hl.bind("SUPER + Escape", hl.dsp.exec_cmd("test -x ~/.local/bin/tactical-powermenu && ~/.local/bin/tactical-powermenu || printf \"Lock\nLogout\nReboot\nShutdown\" | rofi -dmenu -p Power | xargs -I{} sh -c \"case {} in Lock) hyprlock;; Logout) hyprctl dispatch exit;; Reboot) systemctl reboot;; Shutdown) systemctl poweroff;; esac\""))

-- Screenshot ke ~/Pictures/Screenshots + Clipboard
hl.bind("Print", hl.dsp.exec_cmd([[sh -c 'mkdir -p ~/Pictures/Screenshots && FILE=~/Pictures/Screenshots/ss_$(date +%Y-%m-%d_%H-%M-%S).png && grim "$FILE" && wl-copy < "$FILE"']]))

-- Screenshot persis seperti Sway (PrtSc full + SUPER+Shift+S area -> ~/Pictures/Screenshots + Clipboard)
hl.bind("Print", hl.dsp.exec_cmd([[sh -c 'mkdir -p ~/Pictures/Screenshots && FILE=~/Pictures/Screenshots/ss_$(date +%Y-%m-%d_%H-%M-%S).png && grim "$FILE" && wl-copy < "$FILE"']]))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd([[sh -c 'mkdir -p ~/Pictures/Screenshots && FILE=~/Pictures/Screenshots/ss_$(date +%Y-%m-%d_%H-%M-%S).png && grim -g "$(slurp)" "$FILE" && wl-copy < "$FILE"']]))

-- Music Player (ncmpcpp + cava) & Media Controls
hl.bind("SUPER + M", hl.dsp.exec_cmd("~/.local/bin/play-music"))
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("kitty --class music-viz -e cava"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause || mpc toggle"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next || mpc next"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous || mpc prev"))

-- Minimize / Scratchpad (SUPER + H & SUPER + SHIFT + H)
hl.bind("SUPER + H", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspacesilent special:minimized"))
hl.bind("SUPER + SHIFT + H", hl.dsp.exec_cmd("hyprctl dispatch togglespecialworkspace minimized"))
