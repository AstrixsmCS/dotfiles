-- -- Binds -- #

-- Mod key
local mainMod = "SUPER"
local mod = "ALT"

-- Kill
hl.bind(mainMod .. " + K", hl.dsp.exec_cmd("hyprctl kill"))

-- Terminal
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd("foot"))

-- Screenshots
hl.bind(mainMod .. " + F12", hl.dsp.exec_cmd("hyprshot -m output -m DP-1"))

-- Regional scresnshot
hl.bind(mainMod .. " + SHIFT + F12", hl.dsp.exec_cmd("hyprshot -m region --raw | satty --filename -"))

-- File manager
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("nautilus"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("dolphin"))

-- App launcher
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("pkill rofi || rofi -show drun -theme ~/.config/rofi/themes/grid.rasi"))

-- Bar
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("~/.config/waybar/scripts/launch.sh"))

-- Titlebars
local hyprbars = "/var/cache/hyprpm/robert/hyprland-plugins/hyprbars.so"

hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("hyprctl plugin load " .. hyprbars))
hl.bind(mainMod .. " + SHIFT + Y", hl.dsp.exec_cmd("hyprctl plugin unload " .. hyprbars))

-- Overview
-- bind = $mainMod, Q, hyprexpo:expo, toggle

-- Layout
-- switch to scrolling
hl.bind(mainMod .. " + J", hl.dsp.exec_cmd("hyprctl keyword general:layout dwindle"))

-- switch back to master
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.exec_cmd("hyprctl keyword general:layout master"))

-- Browser
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("brave"))

-- Appearance Menu
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("~/.config/colorschemes/appearance-menu.sh"))

-- Overwatch (control center)
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mainMod .. " + CONTROL + SHIFT + A", hl.dsp.exec_cmd("swaync-client -R && swaync-client -rs"))

-- Color picker
hl.bind(mainMod .. " + H", hl.dsp.exec_cmd("hyprpicker -a -f hex"))

-- Logout menu
hl.bind("CTRL + ALT + DELETE", hl.dsp.exec_cmd("~/.config/hypr/scripts/wlogout.sh"))

-- Volume (using F1-F4)
hl.bind("F1", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh --toggle"), { locked = true, repeating = true })
hl.bind("F2", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh --dec"), { locked = true, repeating = true })
hl.bind("F3", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh --inc"), { locked = true, repeating = true })
hl.bind("F4", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh --toggle-mic"), { locked = true, repeating = true })

-- Brightness (using F5-F6)
hl.bind("F5", hl.dsp.exec_cmd("~/.config/hypr/scripts/brightness.sh --dec"), { locked = true, repeating = true })
hl.bind("F6", hl.dsp.exec_cmd("~/.config/hypr/scripts/brightness.sh --inc"), { locked = true, repeating = true })

-- Media (using F9-F11)
hl.bind("F9", hl.dsp.exec_cmd("playerctl previous"))
hl.bind("F10", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("F11", hl.dsp.exec_cmd("playerctl next"))

-- Lock screen
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

-- Hyprland
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

-- bind = $mainMod, J, togglesplit,
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))

-- Move active window to a workspace with mainMod + SHIFT + [0-9]
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special(""))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

-- Resize and move windows using keyboard
hl.bind("CTRL + ALT + LEFT", hl.dsp.window.resize({ x = -50, y = 0, relative = true }))
hl.bind("CTRL + ALT + RIGHT", hl.dsp.window.resize({ x = 50, y = 0, relative = true }))
hl.bind("CTRL + ALT + UP", hl.dsp.window.resize({ x = 0, y = -50, relative = true }))
hl.bind("CTRL + ALT + DOWN", hl.dsp.window.resize({ x = 0, y = 50, relative = true }))

hl.bind(mainMod  ..  "+ SHIFT + left", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod  ..  "+ SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod  ..  "+ SHIFT + up", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod  ..  "+ SHIFT + down", hl.dsp.window.move({ direction = "d" }))

-- Zoom
hl.bind(mod .. " + mouse_down", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor | awk '/^float.*/ {print $2 * 1.1}')"))
hl.bind(mod .. " + mouse_up", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor | awk '/^float.*/ {print $2 * 0.9}')"))

hl.bind(mod .. " + equal", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor | awk '/^float.*/ {print $2 * 1.1}')"), { repeating = true })
hl.bind(mod .. " + minus", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor $(hyprctl getoption cursor:zoom_factor | awk '/^float.*/ {print $2 * 0.9}')"), { repeating = true })

hl.bind(mod .. " + SHIFT + 0", hl.dsp.exec_cmd("hyprctl -q keyword cursor:zoom_factor 1"))

-- Dwindle layout
-- Toggle pseudotile for the focused window
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

-- Master layout
hl.bind(mod .. " + M", hl.dsp.layout("addmaster"))
hl.bind(mod .. " + SHIFT + M", hl.dsp.layout("removemaster"))
hl.bind(mod .. " + H", hl.dsp.layout("mfact -0.05"))
hl.bind(mod .. " + L", hl.dsp.layout("mfact +0.05"))
