-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
  hl.exec_cmd("uwsm app -- waybar")
  hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")
  hl.exec_cmd("uwsm app -- awww-daemon")
  hl.exec_cmd("uwsm app -- hyprpolkitagent")
  hl.exec_cmd("uwsm app -- hypridle")
  hl.exec_cmd("uwsm app -- swayosd-server")
  hl.exec_cmd("uwsm app -- fcitx5 --daemon")
  hl.exec_cmd("uwsm app -- swaync")
  hl.exec_cmd("uwsm app -- wl-clip-persist --clipboard regular")
  hl.exec_cmd("uwsm app -- sh -c 'wl-paste --type text --watch cliphist store'")
  hl.exec_cmd("uwsm app -- sh -c 'wl-paste --type image --watch cliphist store'")
  hl.exec_cmd("uwsm app -- easyeffects --gapplication-service")
end)
