extends StaticBody2D

var is_player_near: bool = false
var is_unlocked: bool = false

@export var keys_required: int = 3
var keys_collected: int = 0

# Drag your KeyPopup panel into this Inspector slot
@export var key_popup: Control

@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var sprite: Sprite2D = $Sprite2D

func collect_key() -> void:
	keys_collected += 1

	# Trigger the UI notification
	if key_popup and key_popup.has_method("show_popup"):
		key_popup.show_popup("Key Collected! (" + str(keys_collected) + "/" + str(keys_required) + ")")

	if keys_collected >= keys_required:
		unlock_door()

func unlock_door() -> void:
	is_unlocked = true
	if key_popup and key_popup.has_method("show_popup"):
		key_popup.show_popup("All keys collected! Press Space to escape.", 3.5)

func _process(_delta: float) -> void:
	if is_player_near and Input.is_action_just_pressed("ui_accept"):
		if is_unlocked:
			escape()
		else:
			if key_popup and key_popup.has_method("show_popup"):
				key_popup.show_popup("Locked! Need " + str(keys_required - keys_collected) + " more key(s).")

func escape() -> void:
# Load the victory screen immediately
	get_tree().change_scene_to_file("res://escape_screen.tscn")

func _on_interact_area_body_entered(body: Node2D) -> void:
# Check for the player group so ghosts don't trigger the door
	if body.is_in_group("player"):
		is_player_near = true

func _on_interact_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		is_player_near = false
