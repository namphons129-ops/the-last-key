extends Area2D

@export var jumpscare_ui: TextureRect
@export var jumpscare_audio: AudioStreamPlayer
@export var display_time: float = 1.5
@export var trigger_once: bool = true

var _triggered: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if _triggered and trigger_once:
		return

	if body.is_in_group("player"):
		_triggered = true
		_play_jumpscare()

func _play_jumpscare() -> void:
	if jumpscare_audio:
		jumpscare_audio.play(1)
		
	if jumpscare_ui:
		jumpscare_ui.visible = true
		await get_tree().create_timer(display_time).timeout
		jumpscare_ui.visible = false
