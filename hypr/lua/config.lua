local theme = require("lua.theme")

hl.config({
	general = {
		gaps_in = theme.gaps.clean_in,
		gaps_out = theme.gaps.clean_out,

		border_size = 1,

		col = {
			active_border = { colors = { theme.colors.border_1, theme.colors.border_2 }, angle = 45 },
			inactive_border = theme.colors.inactive,
		},

		resize_on_border = true,

		allow_tearing = false,

		layout = "dwindle",
	},

	cursor = {
		no_hardware_cursors = 2,
		inactive_timeout = 0,
	},

	decoration = {
		rounding = theme.rounding.normal,
		rounding_power = theme.rounding.power,

		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = theme.colors.shadow,
		},

		blur = {
			enabled = true,
			size = 8,
			passes = 2,
			new_optimizations = true,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},
	dwindle = {
		preserve_split = true,
	},
	master = {
		new_status = "master",
	},
	scrolling = {
		fullscreen_on_one_column = true,
	},
	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
	},
})
