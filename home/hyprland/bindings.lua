-- Directional focus.
o.rebind("SUPER + H", "Focus left window", hl.dsp.focus({ direction = "l" }))
o.rebind("SUPER + J", "Focus down window", hl.dsp.focus({ direction = "d" }))
o.rebind("SUPER + K", "Focus up window", hl.dsp.focus({ direction = "u" }))
o.rebind("SUPER + L", "Focus right window", hl.dsp.focus({ direction = "r" }))

-- Move windows.
o.rebind("SUPER + SHIFT + H", "Move window left", hl.dsp.window.move({ direction = "l" }))
o.rebind("SUPER + SHIFT + J", "Move window down", hl.dsp.window.move({ direction = "d" }))
o.rebind("SUPER + SHIFT + K", "Move window up", hl.dsp.window.move({ direction = "u" }))
o.rebind("SUPER + SHIFT + L", "Move window right", hl.dsp.window.move({ direction = "r" }))

-- Resize windows.
o.rebind(
	"SUPER + CTRL + H",
	"Shrink window width",
	hl.dsp.window.resize({ x = -20, y = 0, relative = true }),
	{ repeating = true }
)
o.rebind(
	"SUPER + CTRL + L",
	"Expand window width",
	hl.dsp.window.resize({ x = 20, y = 0, relative = true }),
	{ repeating = true }
)
o.rebind(
	"SUPER + CTRL + J",
	"Expand window height",
	hl.dsp.window.resize({ x = 0, y = 20, relative = true }),
	{ repeating = true }
)
o.rebind(
	"SUPER + CTRL + K",
	"Shrink window height",
	hl.dsp.window.resize({ x = 0, y = -20, relative = true }),
	{ repeating = true }
)

-- Toggle Dwindle split direction.
o.rebind("SUPER + ALT + V", "Toggle split direction", hl.dsp.layout("togglesplit"))

-- Floating.
o.rebind("SUPER + SHIFT + SPACE", "Toggle floating", hl.dsp.window.float({ action = "toggle" }))

-- Remove Omarchy's pop-out shortcut.
hl.unbind("SUPER + O")

-- Monitor navigation.
o.rebind("SUPER + LEFT", "Focus previous monitor", hl.dsp.focus({ monitor = "-1" }))
o.rebind("SUPER + RIGHT", "Focus next monitor", hl.dsp.focus({ monitor = "+1" }))

-- Toggle Real Programmer Dvorak / US QWERTY.
o.bind("CTRL + SUPER + ALT + SHIFT + RIGHT", "Toggle keyboard layout", "toggle-keyboard-layout")

o.bind("CTRL + SUPER + K", "Show keybindings", "omarchy-menu-keybindings")

-- Browsers.
o.rebind("SUPER + SHIFT + RETURN", "Open qutebrowser", "qutebrowser-clean")
o.rebind("SUPER + SHIFT + B", "Open default browser", "xdg-open about:blank")
