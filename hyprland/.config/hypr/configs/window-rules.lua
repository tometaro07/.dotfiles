-----------------------
---- WINDOWS RULES ----
-----------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/

hl.layer_rule({
    name = "noctalia",
    match = {
        namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
    },
    no_anim = true,
    ignore_alpha = 0.5,
    blur = true,
    blur_popups = true,
})

hl.window_rule({ match = { class = "app.zen_browser.zen" }, workspace = "2" })
hl.window_rule({ match = { class = "org.gnome.Shotwell-Viewer" }, workspace = "5" })
hl.window_rule({ match = { class = "rawtherapee" }, workspace = "5" })
hl.window_rule({ match = { class = "gimp" }, workspace = "5" })
hl.window_rule({ match = { class = "net.lutris.Lutris" }, workspace = "6" })
hl.window_rule({ match = { class = "steam" }, workspace = "6" })
hl.window_rule({ match = { class = "steam_app_default" }, workspace = "6" })
hl.window_rule({ match = { class = "net.thunderbird.Thunderbird" }, workspace = "8" })
hl.window_rule({ match = { class = "discord" }, workspace = "9" })
hl.window_rule({ match = { class = "spotify" }, workspace = "10" })
hl.window_rule({ match = { class = "Proton Pass" }, workspace = "special:magic" })
