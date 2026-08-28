fix salt shaker


set up knife
    @have knife sprite follow cursor
    add collusion boxes on knife
    cut meat into chucks - three-piece chicken split implemented in GDScript
mallet?
pour flour into bowl
pour ingredients
fry with qte - starter section implemented; connect after prep flow


cut sections/myster meat atm
    chicken interaction w/ knife
5 second warning on clock - next implementation target
    vibration
    updown sizing 
    done all with tween properties

next section priorities
    connect prep completion to frying scene - implemented
    add frying result to save/load checkpoint - implemented
    finish salt shaker timing and feedback - implemented in GDScript
    add three-piece cut scoring based on cut order and accuracy - basic score implemented



Buttons for menu settings
    exitgame function
        @call method used 
            "quit" is failing

        

    hover for aditional info
    slight glow?
    @working with gamepad

Weird lag upon running project


Fix knife for meal prep section
    move knife slowly for higher control
    equal cutting sections---->higher score for better use
    Different knives, dull meter? like lies of p

cutting spring onions, chives and whatever
    press cut but must move hand as well 

slaugtering animals?
    fish fillets
    chicken prep

dictionary for each process
    how many qte there should be 
    how to proceed from one spot to the next 

3 sections, ingredients+ prep, cooking, plating

    ingredients+prep
        cutting onions, faster chopping via tapping
        measuring ingredients
        not enought time for all, must leave pick and choose stuff in a triage system


    cooking
        visual sounds sfx for flip over 
        blowtorch section
        use mouse to adjust pan
            ie pouring oil 
            flipping stuff
        baking? must work on this part



    meal presentaiton
        progression type mastery
            ie act 1 doesnt matter 
            act 3 has the utmost importance
        place items using mouse
        guided via ghost sprites 


3 Acts
ACT 1- Diner arc
High volume orders, meant for speed and serving customers
Higher tips, allows you to purchase better items, powerups whatever

ACT 2- Culinary school
Learn new dishes
only can graduate each class after certain accuracies

ACT 3 - Compitition
food wars compition that is based on tornament style knockout
high speed, must be extremly accurate in order to pass

during act 2 jot down notes in prep for act 3
        auto or actual notes
        easy mode for will auto set up notes, normal mode sets up a note pad for yourself
Romance options? like hades lol

    


















fixed 
8/13
Set up double check for when qte is instanced but hasnt started and the key still works


@wrong qte pressed
    !upon release of button it causes a failure event 
@wrong qte pressed
    @upon release of button it causes a failure event 
    @pressing pause(esc) forces event failure



    8/16

    cute cursor
add performance profiling and fix frame drops
investigate garbage collection spikes and memory usage
implement input buffering for gamepad and mouse to reduce missed inputs
fix "quit" failure across platforms and implement safe shutdown
add autosave checkpoints every level and on critical actions
implement settings menu volume sensitivity invert Y controller bindings
create analytics events qte success fail level completion time per task
implement tutorial mode with step by step guidance and skip option
add unit tests for QTE logic and knife collision detection
add integration test for save load and scene transitions
optimize sprites atlas compress textures reduce draw calls
profile and optimize physics and collision layers
add low memory and low fps fallback graphics settings
improve audio mixing ducking transitions remove pops
add tooltips for UI elements keyboard and controller prompts
implement localization pipeline and externalizable strings
add accessibility colorblind modes subtitles remappable controls
add debug console and in game FPS profiler toggle
implement build scripts for Windows mac export and testing
set up simple CI run lint run tests export builds
collect user telemetry opt in and privacy policy
schedule polish pass VFX SFX UI polish before release
create asset checklist sprites sounds animations needed per scene
plan playtests and bug triage sessions weekly
prioritize tasks into MVP polish stretch goals