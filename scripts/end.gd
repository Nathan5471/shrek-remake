extends Node2D

var killCount: int = 0
@onready var label = $Label

func setKillCount(newKillCount: int) -> void:
	killCount = newKillCount

func _ready() -> void:
	label.text = label.text.replace("000", str(killCount))

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://level_1.tscn")
