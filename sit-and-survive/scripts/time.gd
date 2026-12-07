extends Node

var hour := 0

func _ready() -> void:
	$"../../UI/night".text = "Nightwatch " +str(Global.night)


func _time():
	hour += 1
	print(hour)
	if hour == 6:
		$Timer.stop()
		print("you win")
	$"../../UI/time".text = str(hour) + " AM"


func _on_timer_timeout() -> void:
	_time()
