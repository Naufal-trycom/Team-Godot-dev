extends Node2D

@onready var congratulations_label = $UI/CongratulationsLabel

func _ready():
	add_to_group("game")
	congratulations_label.visible = false

func game_finished():
	congratulations_label.visible = true
	
	# Menghentikan permainan
	get_tree().paused = true
