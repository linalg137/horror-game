extends Node

@onready var kiddo = $"../kiddo"
@onready var school = $"../school"
@onready var office = $"../office"
@onready var living_room = $"../living room"
@onready var ending = $"../end"
@onready var static_sound = $"../AudioStreamPlayer3D"
@onready var label = $"../CanvasLayer/Label"
@onready var flash = $"../CanvasLayer/FlashRect"
@onready var siren = $"../SirenPlayer"
@onready var crash = $"../CrashPlayer"
@onready var black_rect = $"../CanvasLayer/BlackRect"

var game_started = false
var stage := 0
var timer := 0.0

func do_flash():
	flash.visible = true
	await get_tree().create_timer(0.15).timeout
	flash.visible = false

func play_ending():
	black_rect.visible = true
	label.visible = true
	label.text = "you had time."
	await get_tree().create_timer(3).timeout

	label.text = "but you were too 'busy'."
	await get_tree().create_timer(3).timeout
	
	label.text = "it could wait"
	await get_tree().create_timer(3).timeout
	
	label.text = "it was always 'tomorrow'"
	await get_tree().create_timer(3).timeout
	
	label.text = "tomorrow"
	await get_tree().create_timer(3).timeout
	
	label.text = "tomorrow?"
	await get_tree().create_timer(3).timeout

	
	var tween = create_tween()
	tween.tween_property(siren, "volume_db", 0.0, 4.0)
	label.text = "there is no tomorrow."
	

	crash.play()
	await do_flash()
	await get_tree().create_timer(4.0).timeout
	label.visible = true
	label.text = "so...what would you remember?"
	
	await get_tree().create_timer(4.0).timeout
	label.visible = false
	black_rect.visible = true
	get_tree().quit()
	
func _process(delta):
	if !game_started: return
	timer += delta
	if stage == 0 and timer > 10: change_stage(1)
	elif stage == 1 and timer > 20: change_stage(2)
	elif stage == 2 and timer > 30: change_stage(3)
	elif stage == 3 and timer > 40: change_stage(4)

func change_stage(new_stage): 
	static_sound.play()
	await get_tree().create_timer(1.0).timeout
	label.visible = true
	await do_flash()
	stage = new_stage
	kiddo.visible = false
	school.visible = false
	office.visible = false
	living_room.visible = false
	ending.visible = false

	match stage: 
		1: 
			label.text = "there were so many things you wanted to try, \n and so many places you wanted to explore"
			school.visible = true
		2: 
			label.text = "you thought there would be more time to explore them."
			office.visible = true
		3: 
			label.text = "so you let time flow right past you... \n one day became another."
			living_room.visible = true
			siren.play()
			siren.volume_db = -40 
		4: 
			label.text = "you never noticed how little time you had \n until it was too late..."
			ending.visible = true
			await get_tree().create_timer(8.0).timeout
			play_ending()
