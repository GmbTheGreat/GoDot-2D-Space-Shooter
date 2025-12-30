extends Area2D
class_name Bullet

var speed = 80
var dire = 1

func _process(delta):
	position.y -= dire * speed * delta
	
	if position.y < 0:
		queue_free()
