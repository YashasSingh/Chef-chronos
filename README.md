# Chef Chronos


Chef Chronos is a godot game based around making fried chicken as fast as possible. Players prep chicken, make the marinade by adding multiple ingredients together, dredge the chicken and fry to perfection. This takes heavy inspiration from games like Detroit Become Human and Until dawn.

> This game is not finished. Core gameplay has been made, but there's no polish. To be quite frank, I don't intend to finish this game. It was very frustrating to make, especially since I started out using godot orchestrator, but as time passed this visual coding proved to be unreliable long term development.


## Gameplay

- **Knife and cutting:** Equip the with the button "K" or "x" on controller Drag the knife around using the mouse and make precise precise cuts. 

- **Precision cuts:** Make a slow but steady butterfly cut into the chicken to bisect it and cut into six equal parts
- **Marination:** Complete Quicktime event prompts similar to Detroit Become Human for high scores and quicker time frames
- **Mixing:** Switch between `Q` and `E` to fill the mixing bowl and coat the chicken.
- **Dredging:** Add flour, cornstarch, baking powder, paprika, garlic powder, onion powder, salt, and pepper Into a separate bowl.
- **Frying:** Flip and remove the chicken using timed button prompts.
- **Scoring:** Cutting, marination, dredging, frying, and remaining time contribute to a 1–3 star result. Perfect Quicktimes decrease total time spent on each section.

## Controls

K - Equip knife
mouse - Move items
Q- Left qte
E - Right QTE
Mash Q and E - Mix ingredients
Escape - Pause 

Some actions also have configured controller bindings. Not flashed out though

## Built With

- Godot 4.7
- GDScript
- Godot Orchestrator


## Getting Started

### Requirements

- [Godot 4.7](https://godotengine.org/download/) or a compatible Godot 4 editor

- Windows OS or recompile on other operating systems

### Run From Source

1. Clone the repo:

   ```bash
   git clone <your-repository-url>
   cd chef-chronos
   ```

2. Open the repository folder in Godot and import `project.godot`.
3. Click Run button

### Run the Exported Build

this repository has a release page with the latest executable

- `ChefChronos.exe` — standard executable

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
- Small sound effects


Still being improved:
- Save unloading and loading
- Scene transitions and overall progression polish
- Timing balance and difficulty tuning
- actual art rather than PNG's 
- Better Controller support
- Additional sound effects and feedback
- Different foods 
- different gameplay styles 
- ideas were located in the currentplan.MD file 




## AI Assistance

AI tools assisted with script debugging, gameplay implementation, this is visible on all lapses recorded, which is visible within the journal. No agentic help was used




