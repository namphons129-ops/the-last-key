extends Control

func _on_timer_timeout() -> void:
	# Returns the player to the Start Menu after the artwork is shown
	get_tree().change_scene_to_file("res://start_menu.tscn")
