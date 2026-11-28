extends Node

var l_light := false
var r_light := false

var l_sprite := 0
var r_sprite := 0

func _on_light_L_pressed() -> void:
	l_light = !l_light
	if l_light:
		l_sprite += 1
		if r_light:
			r_light = false
			r_sprite -= 2
	else:
		l_sprite -= 1
	_upd_frames()
	

func _upd_frames():
	$"../../office".frame = l_sprite
	
func _on_light_R_pressed() -> void:
	r_light = !r_light
	if r_light:
		r_sprite += 2
		if l_light:
			l_light = false
			l_sprite -= 1
	else:
		r_sprite -= 2
	_upd_frames2()

func _upd_frames2():
	$"../../office".frame = r_sprite
