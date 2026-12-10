extends Node2D

@onready var UI_quest_title: RichTextLabel = $level_ui/Quest_title
@onready var UI_quest_text: RichTextLabel = $level_ui/Quest_text
@onready var UI_reverse_number: RichTextLabel = $level_ui/Reverse_bar/bar_number
@onready var UI_reverse_bar = $level_ui/Reverse_bar/bar_main_rect

const MAX_REVERSE = 10
var reverses_left
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reverses_left = 10
	Global.canReverseGravity = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	UI_quest_title.text = "TUTORIAL"
	UI_quest_text.text = "Follow the tutorial and complete the level!"
	if Input.is_action_just_pressed("gravity_change") and Global.canReverseGravity:
		reverses_left -= 1
	if reverses_left == 0:
		Global.canReverseGravity = false
	UI_reverse_number.text = str(reverses_left) + "[i] max " + str(MAX_REVERSE) 
	UI_reverse_bar.size.x = 342.0 * (float(reverses_left) / MAX_REVERSE)
	

	
