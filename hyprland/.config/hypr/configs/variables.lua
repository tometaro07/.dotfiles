---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use

shell = "noctalia msg"
terminal = "kitty"
fileManager = "nautilus -w"
menu = shell .. " panel-toggle launcher"
lock = shell .. " session lock"
logout = shell .. " session logout"
notificationcenter = shell .. " panel-toggle control-center notifications"
browser = "flatpak run app.zen_browser.zen"

scriptsDir = "~/.config/hypr/scripts"
volume = scriptsDir .. "/volume_manager.sh"
