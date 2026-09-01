local terminal = "kitty"
local home = os.getenv("HOME")
local autowp_sh = home .. "/.config/hypr/scripts/automatic-wallpapers.sh"

hl.on("hyprland.start", function()
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=Hyprland")

	hl.exec_cmd(
		"sh -c 'killall -9 xdg-desktop-portal-hyprland xdg-desktop-portal; sleep 1; /usr/lib/xdg-desktop-portal-hyprland & sleep 1; /usr/lib/xdg-desktop-portal &'"
	)

	hl.exec_cmd("nm-applet --indicator")
	hl.exec_cmd("calcurse --daemon")
	hl.exec_cmd("snixembed")
	hl.exec_cmd("waybar")
	hl.exec_cmd("sh -c 'hyprpaper >/tmp/hyprpaper.log 2>&1 & sleep 2; " .. autowp_sh .. "'")
	hl.exec_cmd("dunst")
	hl.exec_cmd(terminal)
	hl.exec_cmd("firefox")
	hl.exec_cmd("discord")
	hl.exec_cmd("spotify")
end)
