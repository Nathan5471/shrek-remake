extends Node2D

@onready var label = $Label

func _ready() -> void:
	label.text = label.text.replace("000", str(GlobalVars.killCount))

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://level_1.tscn")
