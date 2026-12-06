extends Node
@onready var door_l: AnimatedSprite2D = $"../../office/door_l"
@onready var door_r: AnimatedSprite2D = $"../../office/door_r"

var l_light := false
var r_light := false

var l_door := false
var r_door := false

var l_sprite := 0
var r_sprite := 0

var l_sprited := 0
var r_sprited := 0

var tempuse = 1

func _on_light_L_pressed() -> void:
	l_light = !l_light
	if l_light:
		l_sprite += 1
		tempuse += 1
		if r_light:
			r_light = false
			r_sprite -= 2
			tempuse -= 1
	else:
		l_sprite -= 1
		tempuse -= 1
	_upd_frames()
	

func _upd_frames():
	$"../../office".frame = l_sprite
	$"../usage".usage = tempuse
func _on_light_R_pressed() -> void:
	r_light = !r_light
	if r_light:
		r_sprite += 2
		tempuse += 1
		if l_light:
			l_light = false
			l_sprite -= 1
			tempuse -= 1
	else:
		tempuse -= 1
		r_sprite -= 2
	_upd_frames2()

func _upd_frames2():
	$"../../office".frame = r_sprite
	$"../usage".usage = tempuse
func _upd_frames3():
	$"../../office/door_l".frame = l_sprited
	$"../../office/door_r".frame = r_sprited
	$"../usage".usage = tempuse
func _on_door_L_pressed() -> void:
	if door_l.is_playing():
		return
	l_door = !l_door
	if l_door:
		door_l.play("default")
		l_sprited += 2
		tempuse += 1
	else:
		door_l.play_backwards("default")
		l_sprited -= 2
		tempuse -= 1
	_upd_frames3()


func _on_door_R_pressed() -> void:
	if door_r.is_playing():
		return
	r_door = !r_door
	if r_door:
		door_r.play("default")
		r_sprited += 2
		tempuse += 1
	else:
		door_r.play_backwards("default")
		r_sprited -= 2
		tempuse -= 1
	_upd_frames3()
