extends Node

@onready var pubby: Node = $"../Pubby"

@onready var cams: AnimatedSprite2D = $"../../UI/camui/cams"

@onready var label: Label = $"../../UI/camui/Label"

var glitching = false
var cur_cam := 1
# Called when the node enters the scene tree for the first time.


func _ready() -> void:
	_set_cams(1,true)


# Called every frame. 'delta' is the elapsed time since the previous frame.



func _set_cams(camera,silent:=false):
	print(camera)
	cur_cam = camera
	if !silent:
		$"../../cam_button_press".play()
	print("yous a lol")
	_upd_lbl()
	_set_cam_frames()

func _set_cam_frames():
	match cur_cam:
		1:
			if pubby.pub_pos == 1:
				cams.frame = 0
			if pubby.pub_pos != 1:
				cams.frame = 2
		2:
			if pubby.pub_pos == 2:
				cams.frame = 1
			if pubby.pub_pos != 2:
				cams.frame = 3
		3:
			if pubby.pub_pos == 3:
				cams.frame = 0
			if pubby.pub_pos != 3:
				cams.frame = 1
		4:
			cams.frame = 0
		5: 
			if pubby.pub_pos == 5:
				cams.frame = 0
			if pubby.pub_pos != 5:
				cams.frame = 1

func _check_l_cam(animatronic, pos):
	match animatronic:
		1:
			match pos:
				1:
					if cur_cam == 1 or cur_cam == 2:
						_disturbance()
				2:
					if cur_cam == 2 or cur_cam == 3:
						_disturbance()
				3:
					if cur_cam == 3 or cur_cam == 5:
						_disturbance()

func _disturbance():
	$"../../office/audio/Glitch".play()
	glitching = true

func _upd_lbl():
	match cur_cam:
		1:
			label.text = "Storage Room"
			cams.animation = "1"
		2:
			label.text = "Middle Hallway"
			cams.animation = "2"
		3:
			label.text = "Parts and Service"
			cams.animation = "3"
		4:
			label.text = "Right Hallway"
			cams.animation = "3A"
		5:
			label.text = "Left Hallway"
			cams.animation = "3B"


func _on_button1_pressed() -> void:
	_set_cams(1)


func _on_button2_pressed() -> void:
	_set_cams(2)


func _on_button3_pressed() -> void:
	_set_cams(3)


func _on_button4_pressed() -> void:
	_set_cams(4)


func _on_button5_pressed() -> void:
	_set_cams(5)
