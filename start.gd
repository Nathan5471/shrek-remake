extends Node2D

const LEVEL_PATH = "res://level_1.tscn"

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file(LEVEL_PATH)
