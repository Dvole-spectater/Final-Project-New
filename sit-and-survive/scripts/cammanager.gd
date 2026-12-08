extends Node

var cams = false
var animating = false

@onready var buttons: Node = $"../Buttons"

func _on_cam_button_mouse_entered() -> void:
	if animating:
		return
	_flip_cam()





func _flip_cam():
	if cams:
		buttons.tempuse -= 1
		buttons._upd_frames()
		$"../../UI/camui".visible = false
		$"../../UI/monitor_anim".visible = true
		$"../../UI/cam_button".visible = false
		animating = true
		print("cam off")
		$"../../UI/monitor_anim".play_backwards("camera")
		await $"../../UI/monitor_anim".animation_finished
		cams = false
		$"../../UI/monitor_anim".visible = false
		animating = false
		await get_tree().create_timer(0.5)
		$"../../UI/cam_button".visible = true
	else:
		buttons.tempuse += 1
		_check_l()
		$"../../UI/monitor_anim".visible = true
		$"../../UI/cam_button".visible = false
		animating = true
		print("cam on")
		$"../../UI/monitor_anim".play("camera")
		await $"../../UI/monitor_anim".animation_finished
		cams = true
		$"../../UI/camui".visible = true
		$"../../UI/monitor_anim".visible = false
		animating = false
		await get_tree().create_timer(0.5)
		$"../../UI/cam_button".visible = true

func _check_l():
	if buttons.l_light:
		buttons.l_light = false
		buttons.l_sprite -= 1
		buttons.tempuse -= 1
	if buttons.r_light:
		buttons.r_light = false
		buttons.r_sprite -= 2
		buttons.tempuse -= 1
	buttons._upd_frames()
