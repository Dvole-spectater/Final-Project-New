extends Node2D

@onready var cam: Camera2D = $cam
@onready var sc_l: Area2D = $UI/sc_L
@onready var sc_r: Area2D = $UI/sc_R

var scroll_direction: int

func _ready() -> void:
	sc_l.mouse_entered.connect(hover_left)
	sc_r.mouse_entered.connect(hover_right)
	sc_l.mouse_exited.connect(exit_mouse)
	sc_r.mouse_exited.connect(exit_mouse)


func _process(delta: float) -> void:
	if scroll_direction == 1:
		if cam.position.x < 904:
			cam.position.x += delta * 500
		else:
			cam.position.x = 904
	elif scroll_direction == -1:
		if cam.position.x > 640:
			cam.position.x -= delta * 500
		else:
			cam.position.x = 640


func hover_right() -> void:
	scroll_direction = 1

func hover_left() -> void:
	scroll_direction = -1

func exit_mouse() -> void:
	scroll_direction = 0
