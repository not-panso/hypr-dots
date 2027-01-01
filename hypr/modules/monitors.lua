-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- Fix screen turning black for a few secs when fullscreening an hdr window
hl.config({
    render = {
        cm_auto_hdr = 0,          -- Stops automatic HDR modesetting on fullscreen (0 = off, 1 = hdr, 2 = hdredid)
        send_content_type = false, -- Stops reporting content-type hints that trigger monitor profile switches
        direct_scanout = 0,       -- Disables direct scanout on fullscreen (0 = off, 1 = on, 2 = auto)
    },
})