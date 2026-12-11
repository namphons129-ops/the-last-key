extends Area2D

@export_multiline var clue_message: String = "You found a clue!"

# NEW: We are exposing these to the Inspector so you can link them manually
@export var clue_button: Button
@export var message_label: Label

func _ready() -> void:
	clue_button.hide()
	message_label.hide()
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	clue_button.pressed.connect(_on_clue_button_pressed)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		clue_button.show()

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		clue_button.hide()
		message_label.hide()

func _on_clue_button_pressed() -> void:
	message_label.text = clue_message
	message_label.show()
