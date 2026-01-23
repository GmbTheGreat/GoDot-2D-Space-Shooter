extends Area2D
class_name bullet

var SPEED := 300
var DIRECTION := 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y -= DIRECTION * SPEED * delta
	
	if position.y <= 0:
		queue_free()
