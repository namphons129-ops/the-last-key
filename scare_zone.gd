extends Area2D

@export var one_time := true

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("player"):
		get_tree().call_group("jumpscare", "play")
		if one_time:
			queue_free()
