extends CharacterBody3D

var initialPosition
var Speed=2.5
var sprint_speed=5
var jump_velocity = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialPosition=position
	EventBus.bodyHit.connect(die)
	UpdateUI()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("Up"):
		position.z+=Speed*delta
	if Input.is_action_pressed("Down"):
		position.z-=Speed*delta
	if Input.is_action_pressed("Left"):
		position.x+=Speed*delta
	if Input.is_action_pressed("Right"):
		position.x-=Speed*delta
	if Input.is_action_pressed("Jump") && is_on_floor():
		velocity.y = jump_velocity
	if Input.is_action_pressed("sprint"):
		position.z+=sprint_speed*delta
	if not is_on_floor():
		velocity += get_gravity()*delta
	if position.y<=10:
		position=initialPosition
		die()
	move_and_slide()
func die():
	if EventBus.live!=1:
		EventBus.live-=1
		UpdateUI()
	else:
		EventBus.live=3
		get_tree().change_scene_to_file.bind("res://UI/GameOver.tscn").call_deferred()
func UpdateUI():
	$CanvasLayer/Control/Label.text="Lives: "+str(EventBus.live)
	
