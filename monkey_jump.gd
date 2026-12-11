extends CanvasLayer

@export var normal_img: Texture2D
@export var glitch_img: Texture2D

@onready var picture: TextureRect = $Picture
@onready var sound: AudioStreamPlayer = $Sound

var playing := false

func _ready():
	visible = false
	add_to_group("jumpscare")

func play():
	if playing:
		return
	playing = true
	visible = true
	sound.play()

	# flicker between the normal and glitch picture
	for i in 10:
		picture.texture = glitch_img if i % 2 == 1 else normal_img
		await get_tree().create_timer(0.1).timeout

	picture.texture = normal_img
	await get_tree().create_timer(1.0).timeout

	visible = false
	playing = false
