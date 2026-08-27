extends CharacterBody2D

## Node tree setup:
## Knife (CharacterBody2D) [this script]
## |- Knifesprite (Sprite2D) - assign the knife texture here
## `- CollisionPolygon2D - shape the knife hit area here
##
## Keep Knifesprite and CollisionPolygon2D as direct children of Knife so the
## visual and collision area follow the same position and rotation.

@export var follow_speed: float = 18.0
@export var equip_action: StringName = &"Knife Equip"

var is_equipped: bool = false


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(equip_action):
		is_equipped = not is_equipped
		get_viewport().set_input_as_handled()


func _physics_process(delta: float) -> void:
	if not is_equipped:
		return

	var target_position := get_global_mouse_position()
	var follow_weight := 1.0 - exp(-follow_speed * delta)
	global_position = global_position.lerp(target_position, follow_weight)
