extends Control

@onready var check_1 = $level_button_1/checkmark
@onready var check_2 = $level_button_2/checkmark
@onready var check_3 = $level_button_3/checkmark
@onready var check_4 = $level_button_4/checkmark
@onready var check_5 = $level_button_5/checkmark
@onready var counter_text = $Counter
var completed_levels_sum = 0

func _ready() -> void:
	if Global.completed_levels[0] == 1:
		check_1.show()
		completed_levels_sum += 1
	if Global.completed_levels[1] == 1:
		check_2.show()
		completed_levels_sum += 1
	if Global.completed_levels[2] == 1:
		check_3.show()
		completed_levels_sum += 1
	if Global.completed_levels[3] == 1:
		check_4.show()
		completed_levels_sum += 1
	if Global.completed_levels[4] == 1:
		check_5.show()
		completed_levels_sum += 1
	counter_text.text = "[b]" + str(completed_levels_sum) + "[/b] of [b]5[/b] completed"

func _process(delta: float) -> void:
	pass


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_level_button_1_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_1.tscn")


func _on_level_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_2.tscn")


func _on_level_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_3.tscn")


func _on_level_button_4_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_4.tscn")


func _on_level_button_5_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_5.tscn")

func _on_tutorial_button_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/tutorial_level.tscn")
