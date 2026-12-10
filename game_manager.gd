extends Node

@onready var kiddo = $"../kiddo"
@onready var school = $"../school"
@onready var office = $"../office"
@onready var living_room = $"../living room"
@onready var ending = $"../end"
@onready var static_sound = $"../AudioStreamPlayer3D"
@onready var label = $"../CanvasLayer/Label"
@onready var flash = $"../CanvasLayer/FlashRect"

var stage := 0
var timer := 0.0

func _process(delta):
	timer += delta
	if stage == 0 and timer > 10: change_stage(1)
	elif stage == 1 and timer > 20: change_stage(2)
	elif stage == 2 and timer > 30: change_stage(3)
	elif stage == 3 and timer > 40: change_stage(4)

func change_stage(new_stage): 
	static_sound.play()
	label.visible = true
	
	stage = new_stage
	kiddo.visible = false
	school.visible = false
	office.visible = false
	living_room.visible = false
	ending.visible = false
	
	
	match stage: 
		1: 
			label.text = "Before you wasted it all, you had so much potential."
			school.visible = true
		2: 
			label.text = "You thought there would be more time."
			office.visible = true
		3: 
			label.text = "So you let time fly right past you."
			living_room.visible = true 
		4: 
			label.text = "Somethings are easier to ignore than confront, huh?"
			ending.visible = true

func do_flash():
	flash.visible = true
	await get_tree().create_timer(0.15).timeout
	flash.visible = false
	
