extends Node


var power = 100.0
var usage = 1

func _process(delta: float) -> void:
	print(usage)
	$"../../UI/usageb".frame = usage-1
	if power > 0:
		power -= (usage*delta)/3.5
		$"../../UI/power_amount".text = str(snapped(power,1))
