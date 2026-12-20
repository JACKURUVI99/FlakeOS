local function regular_file_exists(path)
  local file = io.open(path, "r")
  if not file then
    return false
  end
  local ok = file:read(0) ~= nil
  file:close()
  return ok
end

hl.on("hyprland.start", function()
  -- Start the shell first so it brings up the desktop without competing with
  -- session helpers.
  hl.exec_cmd("flakeos-launch-shell")
  -- Export Wayland/Hyprland runtime vars to systemd and D-Bus so
  -- flakeos-system-session wait-ready can release graphical-session.target.
  hl.exec_cmd("flakeos-system-session finalize")

  local home = os.getenv("HOME")
  if not home or not regular_file_exists(home .. "/.local/state/flakeos/done/first-run-user") then
    hl.exec_cmd("flakeos-provision-first-run")
  end

  hl.exec_cmd("flakeos-hyprland-software-rendering")
  hl.exec_cmd(o.launch("flakeos-hyprland-monitor-watch"))

  if
    regular_file_exists("/sys/class/leds/asus::camera/brightness")
    or regular_file_exists("/sys/class/leds/platform::camera/brightness")
    or (
      regular_file_exists("/sys/class/leds/orange:indicator/brightness")
      and regular_file_exists("/proc/device-tree/compatible")
    )
  then
    hl.exec_cmd("flakeos-camera-privacy sync")
  end

  -- Queued next-boot repairs (such as browser settings migrations) must land
  -- before the user opens affected apps; with nothing queued this returns
  -- immediately. Defer background daemons and browser prewarm so flakeos-shell
  -- brings up the desktop without competing for CPU and I/O, and prewarm still
  -- starts after next-boot.
  hl.exec_cmd("sleep 1.5 && flakeos-powerprofiles-init")
  hl.exec_cmd("flakeos-provision-next-boot; sleep 2 && systemctl --user start flakeos-browser-prewarm.service")
  -- Encrypted drives unlock with their keyfile or ask for their password in the shell (flakeos-drive-unlock).
  hl.exec_cmd("sleep 2 && " .. o.launch("flakeos-drive-automount"))

  -- Run post-boot hooks after startup config has loaded.
  hl.exec_cmd("sleep 2 && " .. o.launch("flakeos-hook post-boot"))
end)
