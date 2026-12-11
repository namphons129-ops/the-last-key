extends PanelContainer

@onready var label: Label = $PopupLabel
var popup_tween: Tween

func _ready() -> void:
 hide()
 modulate.a = 0.0

func show_popup(text: String, display_time: float = 2.5) -> void:
 label.text = text
 show()

 # Kill any existing animation if another key is picked up rapidly
 if popup_tween:
  popup_tween.kill()

 popup_tween = create_tween()
 # Fade in
 popup_tween.tween_property(self, "modulate:a", 1.0, 0.2)
 # Wait for display_time
 popup_tween.tween_interval(display_time)
 # Fade out
 popup_tween.tween_property(self, "modulate:a", 0.0, 0.5)
 # Hide when done
 popup_tween.tween_callback(hide)
