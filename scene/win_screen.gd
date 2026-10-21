extends Control

func start_countdown() -> void:
	# Tunggu 5 detik
	await get_tree().create_timer(2.5).timeout
	
	# Keluar dari game
	get_tree().quit()
