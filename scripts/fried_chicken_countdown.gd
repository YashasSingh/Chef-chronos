extends CanvasLayer

signal finished

@onready var number_label: Label = $CenterContainer/NumberLabel
@onready var flash: ColorRect = $Flash

var countdown_text: Array[String] = ["3", "2", "1", "GO!", "FRIED CHICKEN"]


func _ready() -> void:
	start_countdown()


func start_countdown() -> void:
	for index in range(countdown_text.size()):
		var text: String = countdown_text[index]
		var color := Color(1.0, 0.85, 0.35, 1.0)
		if index >= 3:
			color = Color(0.9, 0.95, 0.3, 1.0)
		number_label.text = text
		number_label.modulate = color
		number_label.scale = Vector2.ZERO
		number_label.rotation_degrees = 0.0
		flash.color = Color(1, 1, 1, 0.0)

		var tween := create_tween()
		tween.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		tween.tween_property(number_label, "scale", Vector2(1.35, 1.35), 0.18)
		tween.parallel().tween_property(number_label, "rotation_degrees", 8.0, 0.12)
		tween.tween_property(number_label, "scale", Vector2(1.0, 1.0), 0.22)
		tween.parallel().tween_property(number_label, "rotation_degrees", 0.0, 0.14)
		tween.parallel().tween_property(flash, "color", Color(1, 1, 1, 0.35), 0.08)
		tween.tween_property(flash, "color", Color(1, 1, 1, 0.0), 0.14)
		await tween.finished

		if index < countdown_text.size() - 1:
			await get_tree().create_timer(0.25).timeout

	await get_tree().create_timer(0.2).timeout
	finished.emit()
	queue_free()
