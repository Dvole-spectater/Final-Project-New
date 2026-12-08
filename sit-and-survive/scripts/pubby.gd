extends Node

@onready var buttons: Node = $"../Buttons"

var pub_pos = 1
var agrotime := 5.0

func _ready() -> void:
	randomize()

func _on_move_timeout() -> void:
	var roll = randi_range(1,20)
	if roll <= Global.pub_ai:
		print("pubby has moved")
		if pub_pos == 1:
			pub_pos = randi_range(2,3)
		else:
			pub_pos += 1
		$"../cameras"._check_l_cam(1, pub_pos)
		$"../cameras"._set_cam_frames()
		if pub_pos == 6:
			$move.stop()
			$agro.start(agrotime)
			
		print(pub_pos)
func _on_agro_timeout() -> void:
	if buttons.l_door:
		$move.start()
		pub_pos = randi_range(1,2)
		buttons.l_scared = false
		print("blocked Pubby")
		$"../../office/audio/AudioStreamPlayer2D".play()
	else:
		print("jumpscare")
		_lose_condition()

func _lose_condition():
	$"../../UI/jumpscare".visible = true
	$"../../UI/jumpscare".play()
	$"../../office/audio/AudioStreamPlayer2D2".play()
	await $"../../UI/jumpscare".animation_finished
	get_tree().change_scene_to_file("res://scenes/gameover.tscn")
