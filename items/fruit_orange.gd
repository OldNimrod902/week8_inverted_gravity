extends Sprite2D
@onready var self_area = $Area2D
@onready var player_area = $"../player/Area2D"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_area.overlaps_area(self_area):
		if self.visible and Global.current_item == 0:
			self.hide()
			Global.current_item = 2


func _on_reset_pickups() -> void:
	self.show()
