-- See https://wiki.hypr.land/configuring/core/config-options/#input

hl.config({
  input = {
    kb_layout  = "us",
    kb_variant = "",
    kb_model   = "",
    kb_options = "caps:escape_shifted_capslock",
    kb_rules   = "",

    follow_mouse = 1,
    sensitivity  = 1, -- -1.0 - 1.0, 0 means no modification.

    touchpad = { natural_scroll = true },
  },

  cursor = { inactive_timeout = 3 },
})
