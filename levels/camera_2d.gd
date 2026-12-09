extends Camera2D

var height
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	height = global_position.y


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.y = height
