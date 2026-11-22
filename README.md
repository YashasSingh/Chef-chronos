# Chef Chronos

Chef Chronos is a time-management cooking game prototype built in Godot. Players cut and prepare chicken, add marinade and dredge ingredients, cook through timed frying prompts, and try to earn the highest overall result.

> This repository is a WIP. Core gameplay scenes exist, but visual polish, transition consistency, and final balancing are still being developed.

## Gameplay

- **Knife and cutting:** Equip the knife with `K`, move it with the mouse, and complete a timed butterfly cut.
- **Precision cuts:** Place two cuts across both chicken layers and drag all six pieces into the bowl.
- **Marination:** Complete timed QTE prompts to add buttermilk, hot sauce, salt, and pepper.
- **Mixing:** Alternate `Q` and `E` to fill the mixing bar and coat the chicken.
- **Dredging:** Add flour, cornstarch, baking powder, paprika, garlic powder, onion powder, salt, and pepper.
- **Frying:** Flip and remove the chicken using timed button prompts.
- **Scoring:** Cutting, marination, dredging, frying, and remaining time contribute to a 1–3 star result.

## Controls

| Action | Control |
|---|---|
| Equip or unequip knife | `K` |
| Move equipped knife | Mouse |
| Left QTE | `Q` |
| Right QTE | `E` |
| Alternate mixing | `Q` and `E` |
| Drag chicken pieces | Hold left mouse button |
| Pause | `Esc` |

Some actions also have configured controller bindings.

## Built With

- Godot 4.7
- GDScript
- Godot Orchestrator
- Windows exports

## Getting Started

### Requirements

- [Godot 4.7](https://godotengine.org/download/) or a compatible Godot 4 editor
- Windows for the included exported build and extension binaries

### Run From Source

1. Clone the repository:

   ```bash
   git clone <your-repository-url>
   cd chef-chronos
   ```

2. Open the repository folder in Godot and import `project.godot`.
3. Press **F5** to run the project.
4. Press **F6** to run the currently open scene for focused testing.

### Run the Exported Build

The repository includes a Windows build:

- `ChefChronos.exe` — standard executable
- `ChefChronos.console.exe` — executable with console output
- `ChefChronos.pck` — exported game data

Run `ChefChronos.exe` on Windows to play the exported build.


## Development Status

Implemented or substantially implemented:

- Knife equipping and mouse movement
- Butterfly and segmented chicken cutting
- Individual chicken-piece dragging
- Timed QTE events and success/miss feedback
- Marination, dredging, mixing, and ingredient stages
- Frying, plate placement, and results popup
- Checkpoint and stage score storage

Still being improved:

- Scene transitions and overall progression polish
- Timing balance and difficulty tuning
- Art consistency and animation polish
- Controller support
- Additional sound effects and feedback
- Final screenshots and demo media



## AI Assistance

AI tools assisted with script debugging, gameplay implementation, this is visible on all lapses recorded, which is visible within the journal. No agentic help was used

## License

See [LICENSE](LICENSE) for license terms.



