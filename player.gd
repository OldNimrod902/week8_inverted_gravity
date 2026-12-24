extends CharacterBody2D

@onready var animation = $AnimatedSprite2D
@onready var jump_sound = $jump_sound

const SPEED = 350.0
const JUMP_VELOCITY = -500.0
var starting_position : Vector2
var gravity_modifier = 1

func _ready() -> void:
	starting_position = self.position

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta * gravity_modifier

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY * gravity_modifier
		jump_sound.play()

	if Input.is_action_just_pressed("gravity_change") and Global.canReverseGravity:
		gravity_modifier = gravity_modifier * (-1)
		up_direction = Vector2(0, -gravity_modifier)
		animation.flip_v = !animation.flip_v

	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
		animation.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if not is_on_floor():
		animation.play("jump")
	elif direction:
		animation.play("walking")
	else:
		animation.play("idle")
	move_and_slide()

func _on_change_gravity() -> void:
	gravity_modifier = gravity_modifier * (-1)
	up_direction = Vector2(0, -gravity_modifier)
	animation.flip_v = !animation.flip_v
