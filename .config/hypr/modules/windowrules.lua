--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

hl.window_rule({
  -- Ignore maximize requests from all apps. You'll probably like this.
  name           = "suppress-maximize-events",
  match          = { class = ".*" },

  suppress_event = "maximize",
})

hl.window_rule({
  -- Fix some dragging issues with XWayland
  name     = "fix-xwayland-drags",
  match    = {
    class      = "^$",
    title      = "^$",
    xwayland   = true,
    float      = true,
    fullscreen = false,
    pin        = false,
  },

  no_focus = true,
})


hl.layer_rule({
  name = "notification-animations",
  match = { namespace = "swaync-control-center" },
  animation = "slide right"
})


hl.window_rule({
  match = {
    class = "flameshot",
  },

  float = true,
  pin = true,
  stay_focused = true,
  no_anim = true,

  -- size = "100% 100%",
  center = true,
})

hl.window_rule({
  match = {
    class = "hyprland-share-picker",
  },

  float = true,
  center = true,
  pin = true,
})
