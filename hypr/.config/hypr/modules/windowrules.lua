-- 1. Opacidad para kitty
hl.window_rule({
  name = "kitty-opacity",
  match = {
    class = "kitty",
  },
  opacity = "0.85 0.75",
})

-- 2. Opacidad si el título contiene "zsh"
hl.window_rule({
  name = "zsh-opacity",
  match = {
    title = ".*zsh.*",
  },
  opacity = "0.85 0.75",
})

-- 3. Prevenir evento de maximizado
hl.window_rule({
  name = "suppress-maximize",
  match = {
    class = ".*",
  },
  suppress_event = "maximize",
})

-- 4. Oscurecer fondo alrededor de wofi
hl.layer_rule({
  name = "wofi-dimaround",
  match = {
    namespace = ".*wofi.*",
  },
  dim_around = true,
})