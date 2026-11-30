extends CharacterBody2D


const SPEED = 350.0
const RUN_MULTIPLIER = 1.3
const JUMP_VELOCITY = -750.0
@onready var spriteAnimation = $AnimatedSprite2D
@onready var healthBar = $"../CanvasLayer/Heathbar"
var health = 5
var inAir = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_on_floor():
		inAir = false

	if Input.is_action_just_pressed("jump") and is_on_floor():
		spriteAnimation.play("Jump")
		velocity.y = JUMP_VELOCITY
		inAir = true

	var direction := Input.get_axis("moveLeft", "moveRight")
	var runMultiplier = RUN_MULTIPLIER if Input.is_action_pressed("run") else 1
	if direction:
		if direction > 0:
			spriteAnimation.flip_h = false
		else:
			spriteAnimation.flip_h = true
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

	move_and_slide()

func takeDamage():
	health -= 1
	healthBar.setHealth(health)
	if health == 0:
		var endScene = preload("res://end.tscn").instantiate()
		endScene.setKillCount(10)
		get_tree().change_scene_to_node(endScene)
