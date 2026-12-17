hl.config({
    input = {
        kb_layout = "latam",
        repeat_delay = 250,
        repeat_rate = 40,

        follow_mouse = 1,

        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
        },
    },
    general = {
        layout = "master",
    },
    master = {
        new_status = "master",
    },
})

hl.device({
    name       = "semitek-usb-hid-gaming-keyboard",
    kb_layout  = "us",
    kb_variant = "intl",
    kb_options = "caps:escape",
})

hl.device({
    name       = "semitek-usb-hid-gaming-keyboard-1",
    kb_layout  = "us",
    kb_variant = "intl",
    kb_options = "caps:escape",
})