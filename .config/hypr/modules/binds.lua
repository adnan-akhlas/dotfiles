---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "kitty"
local fileManager = terminal .. " -e yazi"
local waybar      = os.getenv("HOME") .. "/.config/hypr/scripts/toggle_waybar.sh"
local browser     = "brave"
local code        = "zeditor"
local launcher    = "pkill rofi || rofi -show drun -show-icons"
local runner      = "pkill rofi || rofi -show run"
local emoji       = "pkill rofi || rofi -modi emoji -show emoji"
local calc        = "pkill rofi || rofi -show calc -modi calc"
local clipboard   = "pkill rofi || " .. os.getenv("HOME") .. "/.config/hypr/scripts/cliphist-rofi-img.sh"
local swaync      = "swaync-client -t -sw"
local screenshot  =
"sh -c 'hyprshot -m region --raw | satty --filename - --output-filename $HOME/Pictures/Screenshots/$(date +\\'%Y-%m-%d_%H-%M-%S\\').png'"
local wlogout     = "pkill wlogout || wlogout"


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"           -- Sets "Windows" key as main modifier
local secondMod = "SUPER + SHIFT" -- Sets "Windows + SHIFT" key as second modifier
local thirdMod = "SUPER + CTRL"   -- Sets "Windows + CTRL" key as second modifier
local altMod = "ALT"              -- Sets "ALT" key as ALT modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more

-- apps
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(code))
hl.bind(altMod .. " + SPACE", hl.dsp.exec_cmd(launcher))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(runner))
hl.bind(mainMod .. " + PERIOD", hl.dsp.exec_cmd(emoji))
hl.bind(secondMod .. " + C", hl.dsp.exec_cmd(calc))
hl.bind(secondMod .. " + N", hl.dsp.exec_cmd(swaync))
hl.bind(mainMod .. " + ESCAPE", hl.dsp.exec_cmd(wlogout))

-- hyprshot
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(screenshot))


hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(secondMod .. " + T", hl.dsp.exec_cmd(waybar))
-- hl.bind(secondMod .. " + Q",
--   hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + DELETE", hl.dsp.exec_cmd("hyprlock"))
-- hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(clipboard))
-- hl.bind(altMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

hl.bind(secondMod .. " + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(secondMod .. " + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(secondMod .. " + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(secondMod .. " + J", hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- -- Cycle focus through your window "deck"
hl.bind(mainMod .. " + TAB", hl.dsp.window.cycle_next({ tiled = true }))


-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(secondMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(secondMod .. " + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(thirdMod .. " + L", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(thirdMod .. " + H", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.layout("move -col"))
hl.bind(mainMod .. " + mouse_up", hl.dsp.layout("move +col"))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- ==========================================
-- Audio Controls (SwayNC Notifications)
-- ==========================================

-- Volume Up
hl.bind(mainMod .. " + F11",
  hl.dsp.exec_cmd([[
    wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+

    VOL=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2*100)}')

    notify-send -e \
      -i audio-volume-high \
      -h string:x-canonical-private-synchronous:volume \
      -h int:value:$VOL \
      "󰕾 Volume" "$VOL%"
  ]]),
  { locked = true, repeating = true }
)

-- Volume Down
hl.bind(mainMod .. " + F10",
  hl.dsp.exec_cmd([[
    wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-

    VOL=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2*100)}')

    notify-send -e \
      -i audio-volume-low \
      -h string:x-canonical-private-synchronous:volume \
      -h int:value:$VOL \
      "󰖀 Volume" "$VOL%"
  ]]),
  { locked = true, repeating = true }
)

-- Toggle Speaker Mute
hl.bind(mainMod .. " + F12",
  hl.dsp.exec_cmd([[
    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle

    if wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q MUTED; then
      notify-send -e \
        -i audio-volume-muted \
        -h string:x-canonical-private-synchronous:volume \
        "󰝟 Audio" "Muted"
    else
      VOL=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2*100)}')

      notify-send -e \
        -i audio-volume-high \
        -h string:x-canonical-private-synchronous:volume \
        -h int:value:$VOL \
        "󰕾 Audio" "Unmuted ($VOL%)"
    fi
  ]]),
  { locked = true, repeating = true }
)

-- Toggle Microphone Mute
hl.bind(mainMod .. " + F9",
  hl.dsp.exec_cmd([[
    wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle

    if wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED; then
      notify-send -e \
        -i audio-input-microphone \
        -h string:x-canonical-private-synchronous:microphone \
        "󰍭 Microphone" \
        "Muted"
    else
      notify-send -e \
        -i audio-input-microphone \
        -h string:x-canonical-private-synchronous:microphone \
        "󰍬 Microphone" \
        "Unmuted"
    fi
  ]]),
  { locked = true, repeating = true }
)

-- ==========================================
-- Brightness Controls (SwayNC Notifications)
-- ==========================================

-- Brightness Up
hl.bind(mainMod .. " + F8",
  hl.dsp.exec_cmd([[
    brightnessctl -e4 -n2 set 5%+

    BRIGHT=$(brightnessctl get)
    MAX=$(brightnessctl max)
    PERCENT=$((BRIGHT * 100 / MAX))

    notify-send -e \
      -i display-brightness-high \
      -h string:x-canonical-private-synchronous:brightness \
      -h int:value:$PERCENT \
      "󰃠 Brightness" "$PERCENT%"
  ]]),
  { locked = true, repeating = true }
)

-- Brightness Down
hl.bind(mainMod .. " + F7",
  hl.dsp.exec_cmd([[
    brightnessctl -e4 -n2 set 5%-

    BRIGHT=$(brightnessctl get)
    MAX=$(brightnessctl max)
    PERCENT=$((BRIGHT * 100 / MAX))

    notify-send -e \
      -i display-brightness-low \
      -h string:x-canonical-private-synchronous:brightness \
      -h int:value:$PERCENT \
      "󰃞 Brightness" "$PERCENT%"
  ]]),
  { locked = true, repeating = true }
)


-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
