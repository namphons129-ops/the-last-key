extends Area2D

@export var exit_door: Node2D

func _ready() -> void:
	# This line guarantees the key is listening!
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	# Checking the group ensures the ghost cannot steal the keys!
	if body.is_in_group("player"):
		
		# 1. Update the player's UI array
		if body.has_method("add_key"):
			body.add_key()
			
		# 2. Tell the door (if you have one linked in the Inspector)
		if exit_door and exit_door.has_method("collect_key"):
			exit_door.collect_key()
			
		# 3. Delete the key from the map
		queue_free()
