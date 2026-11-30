extends CharacterBody2D

const SPEED = 400.0
const ATTACK_TIME = 0.3
@onready var spriteAnimation = $AnimatedSprite2D
@onready var rayCast = $RayCast2D
var currentDirection: int = 1
var attackTimer: float = 0.0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if is_on_wall():
		currentDirection *= -1
		rayCast.target_position.x *= -1

	if rayCast.is_colliding():
		var collider = rayCast.get_collider()
		if collider && collider.name == "Player":
			attackTimer += delta
			velocity.x = move_toward(velocity.x, 0, SPEED)
			if attackTimer > ATTACK_TIME:
				spriteAnimation.play("Attack")
				attackTimer = 0.0
				collider.takeDamage()
			return

	if currentDirection:
		if currentDirection > 0:
			spriteAnimation.flip_h = false
		else:
			spriteAnimation.flip_h = true
		spriteAnimation.play("Move")
		velocity.x = currentDirection * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
