extends Node

## Node tree setup:
## Add this script as an autoload named GameState in Project Settings > Globals.
## It does not need a scene node; Godot creates this Node before gameplay starts.

const SAVE_PATH: String = "user://chef_chronos_checkpoint.json"

var checkpoint: Dictionary = {
	"scene": "res://scenes/cook_fight.tscn",
	"prep_complete": false,
	"cut_score": 0.0,
	"fry_score": 0.0,
	"salt_score": 0.0,
}


func save_checkpoint(values: Dictionary = {}) -> bool:
	for key in values:
		checkpoint[key] = values[key]

	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		push_error("Could not open checkpoint for writing: %s" % SAVE_PATH)
		return false

	file.store_string(JSON.stringify(checkpoint))
	return true


func load_checkpoint() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		return checkpoint.duplicate(true)

	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return checkpoint.duplicate(true)

	var parsed = JSON.parse_string(file.get_as_text())
	if parsed is Dictionary:
		for key in parsed:
			checkpoint[key] = parsed[key]
	return checkpoint.duplicate(true)


func clear_checkpoint() -> void:
	checkpoint = {
		"scene": "res://scenes/cook_fight.tscn",
		"prep_complete": false,
		"cut_score": 0.0,
		"fry_score": 0.0,
		"salt_score": 0.0,
	}
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(SAVE_PATH))
