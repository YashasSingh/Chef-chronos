extends Node2D

## Node tree setup:
## FrySection (Node2D) [this script]
## |- Background (Polygon2D) - full-screen background color
## |- Pan (Polygon2D) - the pan body and cooking surface
## |- Oil (Polygon2D) - translucent oil inside the pan
## |- Chicken (Sprite2D) - assign chickenbreast.png
## |- QTE (instance of scenes/qte.tscn) - existing QTE prompt and feedback
## `- HUD (CanvasLayer)
##    |- Panel (ColorRect)
##    |- StatusLabel (Label)
##    |- CookProgress (ProgressBar)
##    `- HintLabel (Label)
##
## Keep QTE as a child of FrySection so it follows this section's camera and
## keep HUD as a CanvasLayer so the labels stay fixed to the viewport.

signal section_completed

const QTE_SCENE: PackedScene = preload("res://scenes/qte.tscn")
const FLIP_ACTION: StringName = &"LeftQTE"
const TAKE_OUT_ACTION: StringName = &"RightQTE"

@export var cook_duration: float = 12.0
@export var flip_at: float = 5.0
@export var qte_duration: float = 3.0

@onready var chicken: Sprite2D = $Chicken
@onready var qte: Node2D = $QTE
@onready var status_label: Label = $HUD/Panel/StatusLabel
@onready var hint_label: Label = $HUD/Panel/HintLabel
@onready var cook_progress: ProgressBar = $HUD/Panel/CookProgress

var elapsed: float = 0.0
var side: int = 0
var qte_active: bool = false
var qte_succeeded: bool = false
var section_finished: bool = false
var fry_score: float = 0.0


func _ready() -> void:
	qte.visible = false
	cook_progress.max_value = cook_duration
	_update_hud("Heat the pan and wait for the flip prompt.")
	_run_frying_sequence()


func _process(delta: float) -> void:
	if section_finished or qte_active:
		return

	elapsed = minf(elapsed + delta, cook_duration)
	cook_progress.value = elapsed
	_update_hud("Cook side %d: %.1f seconds" % [side + 1, elapsed])


func _input(event: InputEvent) -> void:
	if not qte_active or not event.is_pressed():
		return

	if event.is_action_pressed(FLIP_ACTION) or event.is_action_pressed(TAKE_OUT_ACTION):
		qte_succeeded = true


func _run_frying_sequence() -> void:
	await get_tree().create_timer(1.0).timeout
	await _run_qte(FLIP_ACTION, "Flip the chicken!")
	if section_finished:
		return

	_flip_chicken()
	await get_tree().create_timer(maxf(flip_at, 1.0)).timeout
	await _run_qte(TAKE_OUT_ACTION, "Take the chicken out!")
	if section_finished:
		return

	_remove_chicken()


func _run_qte(action: StringName, prompt: String) -> void:
	qte_active = true
	qte_succeeded = false
	_update_hud(prompt)
	qte.position = Vector2(0, -180)
	qte.visible = true

	# The existing QTE scene owns its prompt animation and feedback. The local
	# action check above records the result for this section controller.
	qte.call("QTE", _action_to_key(action), qte_duration)
	await get_tree().create_timer(qte_duration + 0.2).timeout

	qte.visible = false
	qte_active = false
	if not qte_succeeded:
		_update_hud("Missed it. Try the prompt again.")
		await get_tree().create_timer(1.0).timeout
		await _run_qte(action, prompt)


func _action_to_key(action: StringName) -> String:
	return "q" if action == FLIP_ACTION else "e"


func _flip_chicken() -> void:
	side = 1
	fry_score += 0.5
	chicken.rotation += PI
	chicken.modulate = Color(0.88, 0.68, 0.45, 1.0)
	_update_hud("Nice flip. Keep cooking the second side.")


func _remove_chicken() -> void:
	section_finished = true
	fry_score += 0.5
	GameState.save_checkpoint({
		"scene": "res://fry_section.tscn",
		"fry_score": fry_score,
	})
	var remove_tween := create_tween()
	remove_tween.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	remove_tween.tween_property(chicken, "position", chicken.position + Vector2(0, -260), 0.8)
	remove_tween.parallel().tween_property(chicken, "modulate:a", 0.0, 0.8)
	await remove_tween.finished
	_update_hud("Chicken is ready. Frying section complete!")
	hint_label.text = "Press the next-section control when it is connected."
	section_completed.emit()


func _update_hud(message: String) -> void:
	status_label.text = message
	hint_label.text = "Q: flip    E: take out"
