extends Node2D

@onready var UI_quest_title: RichTextLabel = $level_ui/Quest_title
@onready var UI_quest_text: RichTextLabel = $level_ui/Quest_text
@onready var UI_death_message = $level_ui/DeadText
@onready var UI_completion_message = $level_ui/LevelComplete
@onready var player = $player
@onready var death_sound = $DeathSound

signal reset_pickups
signal change_gravity
var starter_gravity_changes
var starter_gravity

func _ready() -> void:
	Global.max_gravity_change = 99
	starter_gravity = -1
	emit_signal("change_gravity")
	starter_gravity_changes = 99
	Global.current_gravity_changes = starter_gravity_changes
	Global.canReverseGravity = true
	

func _process(delta: float) -> void:
	UI_quest_title.text = "[color=lightblue]FESTIVE LEVEL 3"
	UI_quest_text.text = "These mushrooms will look good under the tree"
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
	if player.gravity_modifier != starter_gravity:
		emit_signal("change_gravity")

func _on_entered_level_complete_area() -> void:
	UI_completion_message.show()
	Global.completed_winter_levels[2]=1
	await wait(3)
	get_tree().change_scene_to_file("res://main_menu.tscn")
