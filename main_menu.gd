extends Control

@onready var check_1 = $winter_level_selector/PlayButtonXmas1/checkmark
@onready var check_2 = $winter_level_selector/PlayButtonXmas2/checkmark
@onready var check_3 = $winter_level_selector/PlayButtonXmas3/checkmark
@onready var check_4 = $winter_level_selector/PlayButtonXmas4/checkmark
@onready var check_5 = $winter_level_selector/PlayButtonXmas5/checkmark

@onready var winter_panel = $winter_level_selector
@onready var winter_shadow = $winter_shadow
@onready var winter_button = $winter_button

func _ready() -> void:
	pass

var isWinterShown = false

func _process(delta: float) -> void:
	if Global.completed_winter_levels[0] == 1:
		check_1.show()
	if Global.completed_winter_levels[1] == 1:
		check_2.show()
	if Global.completed_winter_levels[2] == 1:
		check_3.show()
	if Global.completed_winter_levels[3] == 1:
		check_4.show()
	if Global.completed_winter_levels[4] == 1:
		check_5.show()


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://level_selector.tscn")


func _on_tutorial_button_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/tutorial_level.tscn")


func _on_close_button_pressed() -> void:
	get_tree().quit()


func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://credits.tscn")


func _on_settings_button_pressed() -> void:
	get_tree().change_scene_to_file("res://settings.tscn")


func _on_play_button_xmas_pressed() -> void:
	get_tree().change_scene_to_file("res://winter_levels/winter_level_1.tscn")


func _on_play_button_xmas_2_pressed() -> void:
	get_tree().change_scene_to_file("res://winter_levels/winter_level_2.tscn")


func _on_play_button_xmas_3_pressed() -> void:
	get_tree().change_scene_to_file("res://winter_levels/winter_level_3.tscn")


func _on_play_button_xmas_4_pressed() -> void:
	get_tree().change_scene_to_file("res://winter_levels/winter_level_4.tscn")


func _on_play_button_xmas_5_pressed() -> void:
	get_tree().change_scene_to_file("res://winter_levels/winter_level_5.tscn")


func _on_winter_button_pressed() -> void:
	isWinterShown = !isWinterShown
	if isWinterShown:
		winter_panel.show()
		winter_shadow.show()
		winter_button.text = "HIDE"
	else:
		winter_panel.hide()
		winter_shadow.hide() 
		winter_button.text = "FROZEN JUICE EXPANSION"
		
