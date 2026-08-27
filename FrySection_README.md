# Frying Section

The frying section is a standalone scene at `res://fry_section.tscn`.
Its controller is `res://scripts/fry_section.gd` and it uses the existing QTE scene at `res://scenes/qte.tscn`.

## Required node tree

```text
FrySection (Node2D)                    <- attach scripts/fry_section.gd
|- Background (Polygon2D)
|- Pan (Polygon2D)
|- Oil (Polygon2D)
|- Chicken (Sprite2D)                   <- chickenbreast.png
|- QTE (instance of scenes/qte.tscn)   <- leave its child structure unchanged
`- HUD (CanvasLayer)
   `- Panel (ColorRect)
      |- StatusLabel (Label)
      |- CookProgress (ProgressBar)
      `- HintLabel (Label)
```

The script expects these exact names because it uses `$Chicken`, `$QTE`, and `$HUD/Panel/...` paths. Keep `QTE` under `FrySection`; keep `HUD` under a `CanvasLayer` so it does not move with the pan or camera.

## Scene setup

1. Open `fry_section.tscn` and attach `res://scripts/fry_section.gd` to the root `FrySection` node.
2. Add the existing QTE scene as a child instance named `QTE`.
3. Add a `Sprite2D` named `Chicken` and assign `res://Sprites/chickenbreast.png`.
4. Add the three `Polygon2D` nodes for the background, pan, and oil. The starter scene includes simple polygons so the section works without new art.
5. Add the HUD nodes with the exact names shown above. Set `Panel.mouse_filter` to `2` so it does not block gameplay input.
6. Make sure the Input Map contains `LeftQTE` on `Q` and `RightQTE` on `E`. These actions already exist in this project.

## Gameplay flow

- The section waits briefly, then asks for `Q` to flip the chicken.
- A successful flip rotates the chicken and darkens it to show the cooked side.
- After the second cooking interval, the section asks for `E` to take the chicken out.
- A successful take-out animates the chicken away and emits `section_completed`.
- Missing either prompt retries that same prompt after a short pause.

The frying controller calls the existing QTE's `QTE` method for its visuals and feedback. It also listens to the mapped actions itself because the current QTE scene does not expose a public success signal.

## Connecting the next section

Select `FrySection` in the parent scene, connect its `section_completed` signal to the parent controller, and change scenes there. Keeping the transition in the parent scene means the frying section remains reusable in different recipes and acts.
