extends Area2D

var SPEED := 200
var DIRECTION := 1
var SCREEN_SIZE = get_viewport_rect().size

@onready var Anim = $AnimationPlayer

var EXPLOSION = preload("res://scenes/Explosion.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += DIRECTION * SPEED * delta
	
	if position.y >= get_viewport_rect().size.y + 50:
		GameManager.lose_life()
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area is bullet: # bullet
		destroy() # enemy delete
		GameManager.update_kill()
		area.queue_free() # bullet delete
		
	if area is player: # player
		destroy() # enemy delete
		GameManager.lose_life() # 1 heart minusd

func destroy():
	var explosion_instance = EXPLOSION.instantiate()
	explosion_instance.position = position
	get_parent().add_child(explosion_instance)
	queue_free()
