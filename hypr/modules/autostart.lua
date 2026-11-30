-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
	hl.exec_cmd("nm-applet")
	hl.exec_cmd("noctalia -d")
hl.exec_cmd("sh -c 'awww-daemon & until awww query >/dev/null 2>&1; do sleep 0.2; done; awww img /home/fafaalhasny/Pictures/WALLPAPERS/AR15.png --transition-type none'")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")
	--hl.exec_cmd("kitty -e sudo wg-quick up proton")  --For autostart proton vpn on boot
end)
