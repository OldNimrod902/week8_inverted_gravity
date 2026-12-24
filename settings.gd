extends Control

var master_bus = AudioServer.get_bus_index("Master")
var sfx_bus = AudioServer.get_bus_index("Sound_effects")
var music_bus = AudioServer.get_bus_index("Music")

@onready var master_slider = $HSlider_master
@onready var sfx_slider = $HSlider_sfx
@onready var music_slider = $HSlider_music

@onready var controller_layout = $controls_xbox
@onready var keyboard_layout = $controls_kb

func _ready() -> void:
	master_slider.set_value_no_signal(db_to_linear(AudioServer.get_bus_volume_db(master_bus)))
	sfx_slider.set_value_no_signal(db_to_linear(AudioServer.get_bus_volume_db(sfx_bus)))
	music_slider.set_value_no_signal(db_to_linear(AudioServer.get_bus_volume_db(music_bus)))

func _process(delta: float) -> void:
	if Global.isInputController:
		controller_layout.show()
		keyboard_layout.hide()
	else:
		controller_layout.hide()
		keyboard_layout.show()

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_master_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(master_bus, linear_to_db(value))


func _on_sfx_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(sfx_bus, linear_to_db(value))


func _on_music_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(music_bus, linear_to_db(value))

func _on_input_switch_button_pressed() -> void:
	Global.isInputController = !Global.isInputController
