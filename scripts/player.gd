extends CharacterBody2D

@export var sound_effects:AudioStreamPlayer2D

const SPEED = 1000.0
const JUMP_VELOCITY = -600

var jump_count = 0
var max_jumps = 2


func _physics_process(delta: float) -> void:
	if !IsGameOver.is_game_over:
		velocity.x = SPEED

		# Add the gravity.
		if not is_on_floor():
			velocity += 1.5 * get_gravity() * delta

		if is_on_floor():
			jump_count = 0

		# Handle jump.
		if Input.is_action_just_pressed("jump") and jump_count < max_jumps:
			sound_effects.play()
			velocity.y = JUMP_VELOCITY
			jump_count += 1

		move_and_slide()

func _process(delta: float) -> void:
	if IsGameOver.is_game_over:
		velocity = Vector2.ZERO
