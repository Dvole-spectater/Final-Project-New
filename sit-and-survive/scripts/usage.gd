extends Node


var power = 100.0
var usage = 1

func _process(delta: float) -> void:
	print(usage)
	$"../../UI/usageb".frame = usage-1
