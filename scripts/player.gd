extends CharacterBody2D


const SPEED = 1000.0
const JUMP_VELOCITY = -600


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += 1.5 * get_gravity() * delta
		#velocity.x += (20)
	else:
		# Move
		velocity.x = SPEED
		#position += Vector2(SPEED * delta, 0)

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	move_and_slide()
