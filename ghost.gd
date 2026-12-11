extends CharacterBody2D

@export var speed: float = 75.0
@export var damage: int = 1
@export var attack_cooldown: float = 1.5 # NEW: How many seconds between attacks

var move_direction: Vector2 = Vector2.LEFT
var player: CharacterBody2D = null
var can_attack: bool = true # NEW: Tracks if the ghost is ready to strike

@onready var timer: Timer = $Timer
@onready var hit_box: Area2D = $Hitbox

func _ready() -> void:
	if timer:
		timer.timeout.connect(_on_timer_timeout)
	_pick_random_direction()

func _physics_process(_delta: float) -> void:
	if player:
		# Chase mode
		move_direction = (player.global_position - global_position).normalized()
	else:
		# Turn around if hitting outer boundary wall
		if is_on_wall():
			_pick_random_direction()

	velocity = move_direction * speed
	move_and_slide()
	
	# UPDATED: Now requires can_attack to be true before checking for the player
	if hit_box and can_attack:
		for body in hit_box.get_overlapping_bodies():
			if body.is_in_group("player") and body.has_method("take_damage"):
				body.take_damage(damage)
				start_cooldown() # NEW: Trigger the cooldown after a successful hit

func _pick_random_direction() -> void:
	var random_angle = randf_range(0, TAU)
	move_direction = Vector2.RIGHT.rotated(random_angle)
	if timer:
		timer.start(randf_range(1.5, 3.5))

func _on_timer_timeout() -> void:
	if player == null:
		_pick_random_direction()

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body

func _on_detection_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = null

func start_cooldown() -> void:
	can_attack = false
	
	# NEW: Stop the function immediately if the scene is changing and the tree is gone
	if get_tree() == null:
		return
		
	await get_tree().create_timer(attack_cooldown).timeout
	can_attack = true
