extends Area2D

## Node tree setup:
## CKBreast (Area2D) [this script]
## |- Breast (Sprite2D) - whole chicken before it is cut
## |- CollisionShape2D - broad chicken hit area
## |- CutZones (Node2D)
## |  |- LeftCut (Area2D)
## |  |  `- CollisionShape2D
## |  `- RightCut (Area2D)
## |     `- CollisionShape2D
## `- Pieces (Node2D)
##    |- Piece1 (Sprite2D)
##    |- Piece2 (Sprite2D)
##    `- Piece3 (Sprite2D)
##
## The two cut Area2D nodes should cover the two knife lines. Their collision
## shapes start disabled and are enabled after the butterfly cut succeeds.

signal butterfly_completed
signal piece_cut(piece_index: int)
signal segmented_completed

@export var knife_group: StringName = &"knife"
@export var cut_fade_time: float = 0.25

@onready var breast: Sprite2D = $Breast
@onready var left_cut: Area2D = $CutZones/LeftCut
@onready var right_cut: Area2D = $CutZones/RightCut
@onready var piece_sprites: Array[Sprite2D] = [
	$Pieces/Piece1,
	$Pieces/Piece2,
	$Pieces/Piece3,
]

var is_butterflied: bool = false
var cut_state: Array[bool] = [false, false]
var is_segmented: bool = false
var cut_score: float = 0.0


func _ready() -> void:
	for piece in piece_sprites:
		piece.visible = false
	_set_cut_zones_enabled(false)
	_configure_piece_regions()


func _on_body_entered(body: Node2D) -> void:
	if is_butterflied or not _is_knife(body):
		return
	butterfly_chicken()


func _on_left_cut_body_entered(body: Node2D) -> void:
	_register_cut(0, body)


func _on_right_cut_body_entered(body: Node2D) -> void:
	_register_cut(1, body)


func butterfly_chicken() -> void:
	if is_butterflied:
		return

	is_butterflied = true
	breast.flip_v = true
	_set_cut_zones_enabled(true)
	butterfly_completed.emit()


func _register_cut(cut_index: int, body: Node2D) -> void:
	if not is_butterflied or is_segmented or cut_state[cut_index] or not _is_knife(body):
		return

	cut_state[cut_index] = true
	cut_score += 0.5
	piece_cut.emit(cut_index)
	if cut_state[0] and cut_state[1]:
		segment_chicken()


func segment_chicken() -> void:
	if is_segmented:
		return

	is_segmented = true
	GameState.save_checkpoint({
		"scene": "res://scenes/cook_fight.tscn",
		"prep_complete": true,
		"cut_score": cut_score,
	})
	_set_cut_zones_enabled(false)
	breast.visible = false
	for index in piece_sprites.size():
		var piece := piece_sprites[index]
		piece.visible = true
		piece.modulate.a = 0.0
		var target_position := piece.position + Vector2((index - 1) * 18.0, 0.0)
		var tween := create_tween()
		tween.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tween.tween_property(piece, "position", target_position, cut_fade_time)
		tween.parallel().tween_property(piece, "modulate:a", 1.0, cut_fade_time)
	segmented_completed.emit()


func _configure_piece_regions() -> void:
	var texture := breast.texture
	if texture == null:
		return

	var texture_size := texture.get_size()
	var piece_height := texture_size.y / 3.0
	for index in piece_sprites.size():
		var piece := piece_sprites[index]
		piece.texture = texture
		piece.region_enabled = true
		piece.region_rect = Rect2(0.0, piece_height * index, texture_size.x, piece_height)
		piece.scale = breast.scale


func _set_cut_zones_enabled(enabled: bool) -> void:
	left_cut.monitoring = enabled
	right_cut.monitoring = enabled
	$CutZones/LeftCut/CollisionShape2D.disabled = not enabled
	$CutZones/RightCut/CollisionShape2D.disabled = not enabled


func _is_knife(body: Node2D) -> bool:
	return body.is_in_group(knife_group) or body.name == "Knife" or body is CharacterBody2D
