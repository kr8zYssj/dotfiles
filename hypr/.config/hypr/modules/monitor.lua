hl.monitor({
    output   = "eDP-1",
    mode     = "1366x768@60",
    position = "1600x0",
    scale    = "1",
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1600x900@60",
    position = "0x0",
    scale    = "1",
})

--workspace rules
--hl.workspace_rule({ workspace = "r[1-5]", monitor = "eDP-1" })
--hl.workspace_rule({ workspace = "r[6-10]", monitor = "HDMI-A-1" })

-- workspace rules
for i = 1, 5 do
    hl.workspace_rule({
        workspace = tostring(i),
        monitor   = "eDP-1",
        default   = (i == 1) and true or nil,
    })
end

for i = 6, 10 do
    hl.workspace_rule({
        workspace = tostring(i),
        monitor   = "HDMI-A-1",
        default   = (i == 6) and true or nil,
    })
end