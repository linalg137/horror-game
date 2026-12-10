extends Node3D

@onready var label = $"../CanvasLayer/Label"
@onready var player = $"../Player"

var triggered = false 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		player.can_move = false
		triggered = true
		label.text = "During this time, it is hypothesized that your brain \n shows you 'flashbacks' from your life."
		label.visible = true

func _process(delta):
	if triggered and Input.is_action_just_pressed("interact"):
		label.visible = false
		player.can_move = true
		queue_free()
		
