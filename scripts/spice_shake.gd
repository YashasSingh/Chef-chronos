extends Node2D

## Node tree setup:
## SpiceShake (Node2D) [this script]
## |- AudioStreamPlayer2D - salt shake sound
## |- AudioStreamPlayer2D/SuccessSound - success sound
## |- Sprite2D - optional listening prompt
## |- perfectSprite - optional perfect feedback
## `- HUD (CanvasLayer)
##    `- Panel (ColorRect)
##       |- StatusLabel (Label)
##       |- TimingBar (ProgressBar)
##       `- CountLabel (Label)

signal seasoning_completed(score: float)

@export var required_shakes: int = 5
@export var cycle_duration: float = 1.4
@export_range(0.05, 0.45, 0.01) var timing_window: float = 0.22

@onready var shake_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var success_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D/SuccessSound
@onready var listen_sprite: Sprite2D = $Sprite2D
@onready var perfect_sprite: Sprite2D = $perfectSprite
@onready var status_label: Label = $HUD/Panel/StatusLabel
@onready var timing_bar: ProgressBar = $HUD/Panel/TimingBar
@onready var count_label: Label = $HUD/Panel/CountLabel

var elapsed: float = 0.0
var shake_count: int = 0
var score_total: float = 0.0
var completed: bool = false


func _ready() -> void:
	listen_sprite.visible = true
	perfect_sprite.visible = false
	timing_bar.max_value = 1.0
	_update_hud("Shake when the marker reaches the center.")


func _process(delta: float) -> void:
	if completed:
		return

	elapsed = fmod(elapsed + delta, cycle_duration)
	var phase := elapsed / cycle_duration
	var marker_position := 0.5 + sin(phase * TAU) * 0.5
	timing_bar.value = marker_position


func _unhandled_input(event: InputEvent) -> void:
	if completed or not event.is_action_pressed("SaltShake"):
		return

	var phase := elapsed / cycle_duration
	var distance_from_center := absf(0.5 + sin(phase * TAU) * 0.5 - 0.5)
	if distance_from_center <= timing_window:
		_register_success(1.0 - distance_from_center / timing_window)
	else:
		_register_miss()
	get_viewport().set_input_as_handled()


func _register_success(accuracy: float) -> void:
	shake_count += 1
	score_total += accuracy
	shake_sound.play()
	perfect_sprite.visible = true
	_update_hud("Good shake! Keep the rhythm.")
	if shake_count >= required_shakes:
		_complete()


func _register_miss() -> void:
	score_total = maxf(score_total - 0.25, 0.0)
	_update_hud("Missed the timing window. Watch the marker.")


func _complete() -> void:
	completed = true
	var score := score_total / required_shakes
	GameState.save_checkpoint({
		"scene": "res://scenes/spice_shake.tscn",
		"salt_score": score,
	})
	success_sound.play()
	_update_hud("Seasoning complete!")
	seasoning_completed.emit(score)


func _update_hud(message: String) -> void:
	status_label.text = message
	count_label.text = "%d / %d shakes" % [shake_count, required_shakes]
