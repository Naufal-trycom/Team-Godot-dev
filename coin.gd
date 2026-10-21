extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") or body.name == "player":
		
		var game = get_tree().current_scene
		var win_screen = game.get_node("win_screen")
		
		# Tampilkan Congratulations
		win_screen.visible = true
		
		# Hilangkan coin
		queue_free()
		
		# Freeze game
		get_tree().paused = true
		
		# Jalankan timer kemenangan
		win_screen.start_countdown()
