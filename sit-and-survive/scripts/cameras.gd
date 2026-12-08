extends Node


@onready var cams: AnimatedSprite2D = $"../../UI/camui/cams"

@onready var label: Label = $"../../UI/camui/Label"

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
	print("yous a bitch")
	_upd_lbl()

func _upd_lbl():
	match cur_cam:
		1:
			label.text = "Storage Room"
			cams.animation = "1"
		2:
			label.text = "Parts and Service"
			cams.animation = "2"
		3:
			label.text = "Left Hallway"
			cams.animation = "3B"
		4:
			label.text = "Right Hallway"
			cams.animation = "3A"
		5:
			label.text = "Middle Hallway"
			cams.animation = "4"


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
