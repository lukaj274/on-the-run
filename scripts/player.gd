extends CharacterBody2D

@export var sound_effects:AudioStreamPlayer2D
@export var music:AudioStreamPlayer2D

const SPEED = 1000.0
const JUMP_VELOCITY = -600

var jump_count = 0
var max_jumps = 2
var has_started = false

signal ready_for_end
signal ready_for_start

func _physics_process(delta: float) -> void:
	if !IsGameOver.is_game_over and has_started:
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
		$AnimatedSprite2D.pause()
		velocity = Vector2.ZERO
		music.stop()
		ready_for_end.emit()
	
	if Input.is_action_just_pressed("start"):
		has_started = true
		ready_for_start.emit()

func _ready() -> void:
	music.play()
