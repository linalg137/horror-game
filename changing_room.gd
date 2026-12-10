extends Node3D
@onready var game_manager = $"../GameManager"
@onready var label = $"../CanvasLayer/Label"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		game_manager.game_started = true
		label.text = "In the beginning, every future you wanted felt possible."
		label.visible = true
