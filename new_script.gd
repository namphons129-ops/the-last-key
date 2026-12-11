extends CharacterBody2D

@export var speed := 150.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(_delta):
	var dir := Vector2.ZERO
	if Input.is_physical_key_pressed(KEY_D): dir.x += 1
	if Input.is_physical_key_pressed(KEY_A): dir.x -= 1
	if Input.is_physical_key_pressed(KEY_S): dir.y += 1
	if Input.is_physical_key_pressed(KEY_W): dir.y -= 1

	velocity = dir.normalized() * speed
	move_and_slide()

	if dir == Vector2.ZERO:
		sprite.play("idle")
	else:
		sprite.play("walk")
		if dir.x != 0:
			sprite.flip_h = dir.x < 0
