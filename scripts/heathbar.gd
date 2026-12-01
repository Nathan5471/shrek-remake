extends Control

@onready var hearts = [$Heart1, $Heart2, $Heart3, $Heart4, $Heart5]

func _ready() -> void:
	setHealth(GlobalVars.health)

func setHealth(health: int):
	for i in range(5):
		if i + 1 <= health:
			hearts[i].visible = true
		else:
			hearts[i].visible = false
