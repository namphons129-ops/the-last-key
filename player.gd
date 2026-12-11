extends CharacterBody2D

const SPEED = 300.0

@export var max_health: int = 3
var current_health: int = 3

# Assign Heart1, Heart2, Heart3 in the Inspector
@export var hearts: Array[TextureRect]

var is_invulnerable: bool = false

@onready var sprite: Sprite2D = $Sprite2D # Adjust node name to match your Sprite2D or AnimatedSprite2D

func _ready() -> void:
	current_health = max_health
	_update_hearts_display()
	reset_keys_display()

func flash_damage() -> void:
	if sprite:
		# Turn sprite red/bright
		sprite.modulate = Color(10.0, 10.0, 10.0, 1.0) # Pure white highlight
		await get_tree().create_timer(0.15).timeout
		sprite.modulate = Color.WHITE # Reset to normal

func _physics_process(_delta: float) -> void:
	# Stop movement if player is dead
	if current_health <= 0:
		return

	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction:
		velocity = direction * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
	move_and_slide()

func take_damage(amount: int = 1) -> void:
	if is_invulnerable or current_health <= 0:
		return

	current_health -= amount
	flash_damage()
	_update_hearts_display()

	if current_health <= 0:
		die()
	else:
		_start_invulnerability()

func _update_hearts_display() -> void:
	for i in range(hearts.size()):
		if hearts[i]:
			# Keep heart visible if its index is less than current health
			hearts[i].visible = i < current_health

func _start_invulnerability() -> void:
	is_invulnerable = true
	# 1 second invincibility window so monsters don't drain all hearts instantly
	await get_tree().create_timer(1.0).timeout
	is_invulnerable = false

func die() -> void:
	print("Game Over!")
	# Switches to your new Game Over scene when health hits 0
	get_tree().change_scene_to_file("res://gameover_screen.tscn")

# Replace: @export var key_label: Label
# WITH this: (Make sure you save and drag Key1, Key2, and Key3 from KeyUI into this in the Inspector!)
@export var key_icons: Array[TextureRect]

var keys_collected: int = 0

func add_key() -> void:
	if keys_collected < key_icons.size():
		# Set the collected key to visible (like index starts at 0)
		key_icons[keys_collected].visible = true
	keys_collected += 1
	
	print("Keys found: ", keys_collected)

# Call this from die() or take_damage() when restarting, or keep inside func _ready():
func reset_keys_display() -> void:
	keys_collected = 0
	for i in range(key_icons.size()):
		if key_icons[i]:
			key_icons[i].visible = false
