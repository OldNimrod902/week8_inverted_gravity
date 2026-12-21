extends Camera2D

@onready var player = $"../player"

var height

func _ready() -> void:
	drag_horizontal_enabled = true
	drag_left_margin = 0.7
	drag_right_margin = 0.5

func _process(delta: float) -> void:
	global_position.x = player.global_position.x
