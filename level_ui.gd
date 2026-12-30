extends CanvasLayer

@onready var inventory_item = $inventory/item
@onready var UI_reverse_number = $Reverse_bar/bar_number
@onready var UI_reverse_bar = $Reverse_bar/bar_main_rect
@onready var warning = $Reverse_bar/warning
@onready var itemsound = $ItemUsed
@onready var pause_menu = $PauseMenu
@onready var keybind_pause = $Keybinds/keybind_pause
@onready var keybind_inventory = $Keybinds/keybind_inventory
@onready var keybind_reverse = $Keybinds/keybind_reverse
@onready var music = $musicplayer
@onready var level_title = $LevelInfo/title
@onready var level_description = $LevelInfo/description

func _ready() -> void:
	if Global.isInputController:
		keybind_pause.text = "[bgcolor=#383838][b]MENU BUTTON[/b][/bgcolor]"
		keybind_inventory.text = "[color=#2B79FF][bgcolor=#383838][b]X[/b][/bgcolor][/color]"
		keybind_reverse.text = "[color=#E8FF00][bgcolor=#383838][b]Y[/b][/bgcolor][/color]"
	music.play()
	await wait(5)
	level_title.hide()
	level_description.hide()

func _process(delta: float) -> void:
	var atlas := inventory_item.texture as AtlasTexture
	if Global.current_item == 0:
		atlas.region = Rect2(0, 96, 16, 16)
	elif Global.current_item == 1:
		atlas.region = Rect2(0, 112, 16, 16)
		if Input.is_action_just_pressed("interact"):
			Global.current_gravity_changes += 1
	elif Global.current_item == 2:
		atlas.region = Rect2(16, 112, 16, 16)
		if Input.is_action_just_pressed("interact"):
			Global.current_gravity_changes += 2
	elif Global.current_item == 3:
		atlas.region = Rect2(0, 128, 16, 16)
		if Input.is_action_just_pressed("interact"):
			Global.current_gravity_changes += 2
	elif Global.current_item == 4:
		atlas.region = Rect2(16, 128, 16, 16)
		if Input.is_action_just_pressed("interact"):
			Global.current_gravity_changes += 3

	if Input.is_action_just_pressed("interact"):
		if Global.current_item != 0:
			itemsound.play()
		Global.current_item = 0
	
	if Global.current_gravity_changes > Global.max_gravity_change:
		Global.current_gravity_changes = Global.max_gravity_change
	
	if Global.current_gravity_changes == 0:
		warning.show()
	else:
		warning.hide()

	if Input.is_action_just_pressed("pause"):
		if get_tree().paused:
			get_tree().paused = false
			pause_menu.hide()
		else:
			get_tree().paused = true
			pause_menu.show()
	
	UI_reverse_number.text = str(Global.current_gravity_changes) + "[i] max " + str(Global.max_gravity_change) 
	UI_reverse_bar.size.x = 342.0 * (float(Global.current_gravity_changes) / Global.max_gravity_change)


func _on_resume_button_pressed() -> void:
	get_tree().paused = false
	pause_menu.hide()


func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	Global.current_item = 0
	get_tree().reload_current_scene()

func _on_exit_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_pause_button_pressed() -> void:
	get_tree().paused = true
	pause_menu.show()

func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
