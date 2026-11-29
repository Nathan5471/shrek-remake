extends CharacterBody2D


const SPEED = 350.0
const RUN_MULTIPLIER = 1.3
const JUMP_VELOCITY = -750.0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("moveLeft", "moveRight")
	var runMultiplier = RUN_MULTIPLIER if Input.is_action_pressed("run") else 1
	if direction:
		velocity.x = direction * SPEED * runMultiplier
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * runMultiplier)

	move_and_slide()
