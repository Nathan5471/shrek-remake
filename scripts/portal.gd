extends Area2D

@export var nextLevelScene: String
@export_enum("Above", "Below") var direction: int

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if direction == 0 && body.global_position.y < global_position.y:
			call_deferred("_change_scene")
		if direction == 1 && body.global_position.y > global_position.y:
			call_deferred("_change_scene")

func _change_scene() -> void:
	get_tree().change_scene_to_file(nextLevelScene)
