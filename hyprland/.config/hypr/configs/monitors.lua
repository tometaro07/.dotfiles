------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

-- Single Monitor
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "auto-right",
    scale    = "1",
})

-- Multiple Monitors
hl.monitor({
    output   = "HDMI-A-2",
    mode     = "1920x1080",
    position = "0x0",
    scale    = "1",
})

hl.monitor({
    output   = "DP-1",
    mode     = "preferred",
    position = "0x0",
    scale    = "1",
    mirror   = "HDMI-A-2"
})
