extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	sprite.animation_finished.connect(_on_animated_sprite_2d_animation_finished)	
	sprite.play()
	$AudioStreamPlayer2D.play()

func _on_animated_sprite_2d_animation_finished() -> void:
	queue_free()
