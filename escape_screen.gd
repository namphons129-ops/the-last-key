extends Control

# How many seconds the screen stays visible before changing
@export var display_time: float = 3.0 

func _ready() -> void:
 # Start the countdown
 await get_tree().create_timer(display_time).timeout
 
 # Swap to the start menu (Adjust the filename if yours is named differently!)
 get_tree().change_scene_to_file("res://start_menu.tscn")

func _on_timer_timeout() -> void:
 pass # Replace with function body.
