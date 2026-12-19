# Chef Chronos

Chef Chronos is a godot game based around making fried chicken as fast as possible. Players prep chicken, make the marinade by adding multiple ingredients together, dredge the chicken and fry to perfection. This takes heavy inspiration from games like Detroit Become Human and Until dawn.
This is not a fun game nor is it enjoyable, I hadnt spent enough time, this was just a proof a concept that perhaps a game like this could be made, i do not want to work on this any further.


## how was it made
This game was made with godot 4.7, specifically the Godot Orchestrator, I wanted a similar experirence to unreal engines blueprint and this extension was the best way to experince that. There are some occasional scripts using gdscript but orchestor outweighs them in complexity.

## issues i ran into during development
This was my first ever game in godot moreover first time i've ever used godot as a program. I wish I would have a bit more experince before starting this but as I was developing things turned sour and I dont want to work on this again 😭😭😭. So many things that could have went wrong, went wrong during hour 40 or so I had given up on working on this project. One issue was understanding the format of godot, its supposed to intunitve but it was really hard to have one central code section set up and all child nodes report to that, honestly a headache to make the timer report to the final score and flash the screen if something fails. Perhaps instead of blueprints actual code would be easier but the sunk cost fallacy hit me hard. I gave up and tried to frankenstein the gdscript to the orchestor code. Another issue was godot orchestor as an extension, some tools wouldn't show up in the search bar and I wish there was some toggle to make sure all show up. An example could be if I want to set up some child node to disappear, if i search for set invisible using just right click it says "not avaible" which is so extremly odd, turns out you have to drag what node you want to set visible, then right click and then search for visibilty ??? why does it only work that way 😭😭😭. I wasted so much time looking for what way to get that specific action to show up that it just festered my irritation.



## Getting it running

- [Godot 4.7](https://godotengine.org/download/) or a compatible Godot 4 editor

- Windows OS or recompile on other operating systems

### Run From Source

1. Clone the repo:

   ```bash
   git clone <this repo name>
   cd chef-chronos
   ```

2. Open the repository folder in Godot and import `project.godot`.
3. Click Run button

### Run the Exported Build

this repository has a release page with the latest executable

- `ChefChronos.exe` — standard executable
- `ChefChronos.pck` — standard executable

Run `ChefChronos.exe` on Windows to play the exported build.

## Demo 
unfortuanaly I dont know how to run an exe game under a browser I wish you could but since I choose the option for laptop builds since it would "run faster" iirc, I cant export to web or any of the sort.


## Screenshots of gameplay

![alt text](imgs/image.png)
![alt text](imgs/image-1.png)
![alt text](imgs/image-2.png)
![alt text](imgs/image-3.png)
![alt text](imgs/image-4.png)
![alt text](imgs/image-5.png)