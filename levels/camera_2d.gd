extends Camera2D

@onready var player = $"../player"

var height
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	drag_horizontal_enabled = true
	drag_left_margin = 0.7
	drag_right_margin = 0.5

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x = player.global_position.x
