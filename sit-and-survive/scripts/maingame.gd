extends Node


@onready var cam: Camera2D = $cam
@onready var l_cl: Area2D = $UI/L_cl
@onready var r_cl: Area2D = $UI/R_cl

var scroll_direction: int

func _ready() -> void:
	l_cl.mouse_entered.connect(hover_left)
	r_cl.mouse_entered.connect(hover_right)
	l_cl.mouse_exited.connect(exit_mouse)
	r_cl.mouse_entered.connect(exit_mouse)

func _process(delta: float) -> void:
	if scroll_direction == 1:
		if cam.position.x < 967.0:
			cam.position.x += delta * 100
	



func hover_right() -> void:
	scroll_direction = 1
	
func hover_left() -> void:
	scroll_direction = -1

func exit_mouse() -> void:
	scroll_direction = 0
