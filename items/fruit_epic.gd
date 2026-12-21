extends Sprite2D
@onready var self_area = $Area2D
@onready var player_area = $"../player/Area2D"

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if player_area.overlaps_area(self_area):
		if self.visible and Global.current_item == 0:
			self.hide()
			Global.current_item = 4


func _on_reset_pickups() -> void:
	self.show()
