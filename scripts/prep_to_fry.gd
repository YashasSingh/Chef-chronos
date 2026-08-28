extends Node

## Node tree setup:
## Add this Node as a child of CookFight and name it PrepToFry.
## It listens to CKBreast.segmented_completed and changes to the frying scene.

@export_file("*.tscn") var frying_scene: String = "res://fry_section.tscn"

@onready var chicken = get_parent().get_node_or_null("CKBreast")


func _ready() -> void:
	if chicken != null and chicken.has_signal("segmented_completed"):
		chicken.segmented_completed.connect(_on_prep_completed)


func _on_prep_completed() -> void:
	GameState.save_checkpoint({
		"scene": frying_scene,
		"prep_complete": true,
	})
	get_tree().change_scene_to_file(frying_scene)
