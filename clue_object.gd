extends Area2D

@export_multiline var clue_text: String = "Write your clue here"

@onready var clue_button: Button = $ClueButton
@onready var message_panel: PanelContainer = $CanvasLayer/MessagePanel
@onready var message_label: Label = $CanvasLayer/MessagePanel/MessageLabel

var player_inside := false

func _ready():
 clue_button.text = "clue"
 clue_button.focus_mode = Control.FOCUS_NONE
 clue_button.hide()
 message_panel.hide()
 body_entered.connect(_on_body_entered)
 body_exited.connect(_on_body_exited)
 clue_button.pressed.connect(_toggle_clue)

func _on_body_entered(body):
 if body is CharacterBody2D:
  player_inside = true
  clue_button.show()

func _on_body_exited(body):
 if body is CharacterBody2D:
  player_inside = false
  clue_button.hide()
  message_panel.hide()

func _unhandled_input(event):
 if player_inside and event is InputEventKey and event.pressed and not event.echo:
  if event.keycode == KEY_Q:
   _toggle_clue()

func _toggle_clue():
 message_label.text = clue_text
 message_panel.visible = not message_panel.visible
