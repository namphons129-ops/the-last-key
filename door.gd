extends StaticBody2D

var is_player_near = false
var is_open = false

func _on_interact_area_body_entered(body):
	if body is CharacterBody2D:
		is_player_near = true

func _on_interact_area_body_exited(body):
	if body is CharacterBody2D:
		is_player_near = false
		if is_open:
			close_door()

func _process(delta):
	if is_player_near and Input.is_action_just_pressed("ui_accept"):
		open_door()

func open_door():
		# Disables collision or removes the door so player can walk through
		is_open  = true
		$Sprite2D.hide() # Hides the closed door image
		$CollisionShape2D.set_deferred("disabled", true) # Safely turns off the solid wall
		
func close_door():
		is_open = false
		$Sprite2D.show() # Shows the closed door image again
		$CollisionShape2D.set_deferred("disabled", false) # Turns the solid wall back on
		
