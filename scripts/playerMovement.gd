extends CharacterBody2D


const SPEED = 350.0
const RUN_MULTIPLIER = 1.3
const JUMP_VELOCITY = -750.0
@onready var spriteAnimation = $AnimatedSprite2D
@onready var healthBar = $"../CanvasLayer/Heathbar"
@onready var rayCast = $RayCast2D
var inAir = false
var isAttacking = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
		inAir = true

	if is_on_floor():
		inAir = false

	if Input.is_action_just_pressed("jump") and is_on_floor():
		spriteAnimation.play("Jump")
		velocity.y = JUMP_VELOCITY
		inAir = true

	if Input.is_action_just_pressed("attack") and not isAttacking:
		if rayCast.is_colliding():
			var collider = rayCast.get_collider()
			if collider && collider.has_meta("hunter"):
				isAttacking = true
				spriteAnimation.play("Attack")
				collider.queue_free()
				GlobalVars.killCount += 1

	if not isAttacking:
		var direction := Input.get_axis("moveLeft", "moveRight")
		var runMultiplier = RUN_MULTIPLIER if Input.is_action_pressed("run") else 1
		if direction:
			if direction > 0:
				spriteAnimation.flip_h = false
				rayCast.target_position.x = 75.0
			else:
				spriteAnimation.flip_h = true
				rayCast.target_position.x = -75.0
			if not inAir:
				if runMultiplier == 1:
					spriteAnimation.play("Move")
				else:
					spriteAnimation.play("Run")
			velocity.x = direction * SPEED * runMultiplier
		else:
			if not inAir:
				spriteAnimation.play("Idle")
			velocity.x = move_toward(velocity.x, 0, SPEED * runMultiplier)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func takeDamage():
	GlobalVars.health -= 1
	healthBar.setHealth(GlobalVars.health)
	if GlobalVars.health <= 0:
		get_tree().change_scene_to_file("res://end.tscn")

func _on_animated_sprite_2d_animation_finished() -> void:
	if spriteAnimation.animation == "Attack":
		isAttacking = false
