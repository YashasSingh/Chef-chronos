# Chicken Cutting Section

The chicken scene now uses GDScript at `res://scripts/ck_breast.gd`.
The original butterfly interaction remains the first step, followed by two knife passes that reveal three pieces.

## Node tree

```text
CKBreast (Area2D)                      <- attach scripts/ck_breast.gd
|- Breast (Sprite2D)                   <- whole chicken texture
|- CollisionShape2D                    <- broad first-contact area
|- CutZones (Node2D)
|  |- LeftCut (Area2D)
|  |  `- CollisionShape2D               <- first cut line
|  `- RightCut (Area2D)
|     `- CollisionShape2D               <- second cut line
`- Pieces (Node2D)
   |- Piece1 (Sprite2D)
   |- Piece2 (Sprite2D)
   `- Piece3 (Sprite2D)
```

Keep the two cut `Area2D` nodes as direct children of `CutZones`, and keep their collision shapes as direct children. The script enables these shapes only after the butterfly cut.

## How it works

1. The knife enters the main chicken area and triggers `butterfly_chicken()` once.
2. The chicken flips vertically and both cut zones become active.
3. The knife enters `LeftCut` and `RightCut`; each zone can only count once.
4. After both cuts, `Breast` hides and the three `Pieces` sprites appear.
5. Each piece uses one third of the original chicken texture through a runtime region rectangle.
6. The `segmented_completed` signal is emitted for the next prep step.

The scene still expects the knife to be named `Knife`. For a different knife node name, add it to the `knife` group or adjust `knife_group` in the inspector.

## Tuning

- Move the two cut collision shapes in the editor to align with the desired knife lines.
- Change `Piece1`, `Piece2`, and `Piece3` positions to adjust the final presentation.
- Set `cut_fade_time` on `CKBreast` to change how quickly the pieces appear.
