extends CharacterBody3D

const SPEED = 15.0
const MOUSE_SENS = 0.003

var can_move = true 
@onready var neck = $Neck
@onready var camera = $Neck/Camera3D
	
func _ready():
	print("PLAYER LOADED")
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event):
		
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * MOUSE_SENS)
		neck.rotate_x(-event.relative.y * MOUSE_SENS)
		
		neck.rotation.x = clamp(neck.rotation.x, deg_to_rad(-80), deg_to_rad(80))

func _physics_process(delta):
	if !can_move:
		return
	var input_dir = Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_back"
	)
	var direction = (
		transform.basis * Vector3(input_dir.x, 0, input_dir.y).normalized()
	)
	
	if direction: 
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	move_and_slide()


func _on_area_3d_body_entered(body: Node3D) -> void:
	pass # Replace with function body.
