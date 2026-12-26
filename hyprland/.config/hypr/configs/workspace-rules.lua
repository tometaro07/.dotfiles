--------------------------
---- WORKSPACES RULES ----
--------------------------

-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

local monitor_setup = function()
    local function set_monitor(monitor, n, m)
        for i = n, m, 1 do
            hl.workspace_rule({ workspace = tostring(i), monitor = monitor })
        end
    end

    local monitors = hl.get_monitors()

    if #monitors == 3 then
        set_monitor('HDMI-A-2', 1, 6)
        set_monitor('eDP-1', 8, 10)
    elseif #monitors == 2 then
        local monitor = hl.get_monitor("HDMI-A-2")

        if monitor then
            set_monitor('HDMI-A-2', 1, 6)
        else
            set_monitor('DP-1', 1, 6)
        end

        monitor = hl.get_monitor("eDP-1")

        if monitor then
            set_monitor('eDP-1', 8, 10)
        end
    else
        set_monitor('', 1, 10)
    end
end

hl.workspace_rule({ workspace = "2", default_name = "" })
hl.workspace_rule({ workspace = "3", default_name = "" })
hl.workspace_rule({ workspace = "4", default_name = "" })
hl.workspace_rule({ workspace = "5", default_name = "" })
hl.workspace_rule({ workspace = "6", default_name = "󱎓" })
hl.workspace_rule({ workspace = "7", default_name = "󰿎" })
hl.workspace_rule({ workspace = "8", default_name = "" })
hl.workspace_rule({ workspace = "9", default_name = "" })
hl.workspace_rule({ workspace = "10", default_name = "", default = true, monitor = "eDP-1" })
hl.workspace_rule({ workspace = "1", default_name = "", default = true })

monitor_setup()

hl.on("monitor.added", monitor_setup)
hl.on("monitor.removed", monitor_setup)
