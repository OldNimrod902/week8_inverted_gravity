extends Node2D
@onready var player: CharacterBody2D = $"../player" 
@onready var self_area = self
@onready var player_area = $"../player/Area2D"

signal entered_level_complete_area


func _process(delta: float) -> void:
	
	if player_area.overlaps_area(self_area):
		emit_signal("entered_level_complete_area")
