-- Golden Era appearance ported from theme.conf.
hl.config({
  general = {
    gaps_in = 8,
    gaps_out = 16,
    border_size = 1,
    col = {
      active_border = "rgba(a89984de)",
      inactive_border = "rgba(a8998480)",
    },
  },
  decoration = {
    rounding = 16,
    dim_special = 0.0,
    shadow = {
      enabled = true,
      range = 8,
      render_power = 2,
      color = "rgba(1a1a1aa6)",
    },
    blur = {
      enabled = true,
      size = 2,
      passes = 3,
      new_optimizations = true,
      xray = false,
      contrast = 0.7,
      brightness = 0.5,
      noise = 0.4,
      vibrancy = 0.8,
      vibrancy_darkness = 0.0,
      special = true,
    },
  },
  animations = {
    enabled = true,
  },
})

hl.curve("goldenEraWind", { type = "bezier", points = { { 0.02, 0.9 }, { 0.1, 1.03 } } })
hl.curve("goldenEraIn", { type = "bezier", points = { { 0.1, 1.1 }, { 0.1, 1.1 } } })
hl.curve("goldenEraOut", { type = "bezier", points = { { 0.2, -0.2 }, { 0, 1 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 6, bezier = "goldenEraWind", style = "slide" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 12, bezier = "goldenEraIn", style = "popin" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 12, bezier = "goldenEraOut", style = "popin" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, bezier = "goldenEraWind" })
hl.animation({ leaf = "fade", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 20, bezier = "goldenEraWind" })
