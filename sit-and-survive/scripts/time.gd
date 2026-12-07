extends Node

var hour := 0

func _ready() -> void:
	$"../../UI/night".text = "Nightwatch " +str(Global.night)


func _time():
	hour += 1
	print(hour)
	$"../../UI/time".text = str(hour) + " AM"
	if hour == 6:
		$Timer.stop()
		await get_tree().create_timer(0.1).timeout
		_6am()

func _on_timer_timeout() -> void:
	_time()


func _6am():
	print("you win!")
	$"../../UI/fade/AnimationPlayer".play_backwards("fade")
	await $"../../UI/fade/AnimationPlayer".animation_finished
	get_tree().change_scene_to_file("res://scenes/victory.tscn")
