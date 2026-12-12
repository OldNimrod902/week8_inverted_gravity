extends Node2D

@onready var UI_quest_title: RichTextLabel = $level_ui/Quest_title
@onready var UI_quest_text: RichTextLabel = $level_ui/Quest_text
@onready var UI_death_message = $level_ui/DeadText
@onready var player = $player
@onready var death_sound = $DeathSound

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


func _on_fallen_out() -> void:
	UI_death_message.show()
	player.position = player.starting_position
	death_sound.play()
	await wait(3)
	UI_death_message.hide()
	
func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
