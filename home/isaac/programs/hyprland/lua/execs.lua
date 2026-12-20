local kwallet_path = require("kwallet_path")

hl.on("hyprland.start", function()
  -- environment / activation
  hl.exec_cmd("dbus-update-activation-environment --systemd --all WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("systemctl --user start hyprpolkitagent")

  -- Keyring
  hl.exec_cmd(kwallet_path)
  hl.exec_cmd("ksecretd")
  hl.exec_cmd("kwalletd6")

  -- Apps
  hl.exec_cmd("uwsm app -- discord --start-minimized")
  hl.exec_cmd("uwsm app -- kdeconnect-indicator")

  -- Cursor
  hl.exec_cmd("hyprctl setcursor Bibata-Modern-Classic 24")

  -- Bluetooth media
  hl.exec_cmd("mpris-proxy")
  hl.exec_cmd("uwsm app -- easyeffects --gapplication-service")

  -- Shell de Caelestia
  -- hl.exec_cmd("pkill caelestia; uwsm app -- caelestia shell start")
  
  -- Clipboard
  hl.exec_cmd('sh -c "rm -rf $HOME/.cache/cliphist"')
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  
  -- Start shell
  hl.exec_cmd("caelestia shell start -d")
  hl.exec_cmd("caelestia wallpaper random")
end)

hl.on("hyprland.shutdown", function()
  hl.exec_cmd("pkill -9 caelestia")
  hl.exec_cmd("pkill -9 quickshell")
end)
