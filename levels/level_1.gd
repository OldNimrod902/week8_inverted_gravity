extends Node2D

@onready var UI_quest_title: RichTextLabel = $level_ui/Quest_title
@onready var UI_quest_text: RichTextLabel = $level_ui/Quest_text
@onready var UI_reverse_number: RichTextLabel = $level_ui/Reverse_bar/bar_number
@onready var UI_reverse_bar = $level_ui/Reverse_bar/bar_main_rect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.max_gravity_change = 10
	Global.current_gravity_changes = 10
	Global.canReverseGravity = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	UI_quest_title.text = "TUTORIAL"
	UI_quest_text.text = "Follow the tutorial and complete the level!"
	if Input.is_action_just_pressed("gravity_change") and Global.canReverseGravity:
		Global.current_gravity_changes -= 1
	if Global.current_gravity_changes == 0:
		Global.canReverseGravity = false
	else:
		Global.canReverseGravity = true
