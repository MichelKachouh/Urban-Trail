extends Button


# Called when the node enters the scene tree for the first time.



func _on_pressed() -> void:
	EventBus.currentLevel = 0
	get_tree().change_scene_to_file.bind("res://Scenes/level_1.tscn").call_deferred()
