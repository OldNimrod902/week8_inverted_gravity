extends Node2D

@export var level_name: String
@export var level_description: String
@export var level_index: int
@export var max_gravity_changes: int
@export var starter_gravity_changes: int
@export var starter_gravity_direction: int = 1

@onready var UI_quest_title: RichTextLabel = $level_ui/LevelInfo/title
@onready var UI_quest_text: RichTextLabel = $level_ui/LevelInfo/description
@onready var UI_death_message = $level_ui/DeadText
@onready var UI_completion_message = $level_ui/LevelComplete
@onready var player = $player
@onready var death_sound = $DeathSound

signal reset_pickups
signal change_gravity

func _ready() -> void:
	Global.current_item = 0
	Global.max_gravity_change = max_gravity_changes
	if starter_gravity_direction == -1:
		emit_signal("change_gravity")
	Global.current_gravity_changes = starter_gravity_changes
	Global.canReverseGravity = true
	

func _process(delta: float) -> void:
	UI_quest_title.text = level_name
	UI_quest_text.text = level_description
	if Input.is_action_just_pressed("gravity_change") and Global.canReverseGravity:
		Global.current_gravity_changes -= 1
	if Global.current_gravity_changes == 0:
		Global.canReverseGravity = false
	else:
		Global.canReverseGravity = true

func _on_fallen_out() -> void:
	UI_death_message.show()
	death_sound.play()
	reset_level()
	await wait(3)
	UI_death_message.hide()
	
func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout

func reset_level():
	emit_signal("reset_pickups")
	player.position = player.starting_position
	Global.current_gravity_changes = starter_gravity_changes
	Global.current_item = 0
	if player.gravity_modifier != starter_gravity_direction:
		emit_signal("change_gravity")

func _on_entered_level_complete_area() -> void:
	UI_completion_message.show()
	Global.completed_levels[level_index]=1
	await wait(3)
	get_tree().change_scene_to_file("res://main_menu.tscn")
