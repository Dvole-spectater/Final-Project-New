extends Node2D



func _ready() -> void:
	$UI/Sprite2D/AnimationPlayer.play("move")
	await get_tree().create_timer(4).timeout
	$"Recording(2)".play()
	await get_tree().create_timer(6).timeout
	$UI/Sprite2D/AnimationPlayer.play_backwards("move")
	await $UI/Sprite2D/AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://scenes/mainmenu.tscn")
