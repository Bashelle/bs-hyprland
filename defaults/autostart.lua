hl.on("hyprland.start", function()
  hl.exec_cmd("qs -p " .. os.getenv("HOME") .. "/.config/bashelle/quickshell")
  hl.exec_cmd("awww-daemon")
end)
