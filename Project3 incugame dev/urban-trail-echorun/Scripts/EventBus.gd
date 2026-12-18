extends Node
signal bodyHit
signal PlayerHit
var live=3
var currentLevel=0
var Levels=["res://Scenes/level_1.tscn","res://Scenes/level_2.tscn","res://Scenes/level_3.tscn"]
func _ready() -> void:
	PlayerHit.connect(LevelManager)
	
func LevelManager():
	currentLevel+=1
	if currentLevel<Levels.size():
		get_tree().change_scene_to_file.bind(Levels[currentLevel]).call_deferred()
	else:
		get_tree().change_scene_to_file("res://UI/Main_menu.tscn")
