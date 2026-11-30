extends Node2D

@export var hunterScene: PackedScene
@export var timeBetweenSpawns: int = 5
@onready var timer = $Timer

func _ready() -> void:
	timer.wait_time = timeBetweenSpawns
	timer.start()

func _on_timer_timeout() -> void:
	var hunter = hunterScene.instantiate()
	hunter.global_position = global_position
	get_tree().current_scene.add_child(hunter)
