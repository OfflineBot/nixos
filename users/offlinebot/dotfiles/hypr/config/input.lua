hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "altgr-intl",
        kb_options = "compose:rctrl,lv3:ralt_switch",
        kb_model   = "",
        kb_rules   = "",

        numlock_by_default = true,

        repeat_delay = 600,
        repeat_rate  = 25,

        follow_mouse = 1,

        sensitivity   = -0.7,
        accel_profile = "flat",

        touchpad = {
            tap_to_click   = true,
            natural_scroll = true,
            scroll_factor  = 0.55,
        },
    },
})

hl.device({
    name          = "elan06fa:00-04f3:3280-touchpad",
    sensitivity   = 0.0,
    accel_profile = "adaptive",
})

hl.config({
    cursor = {
        warp_on_change_workspace = 2,
        no_hardware_cursors = true,
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

---- tablet --------------------------------------------------------------

hl.device({
    name   = "wacom-one-by-wacom-m-pen",
    output = "current",
})
