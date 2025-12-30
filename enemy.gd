extends Area2D
class_name Enemy

var direc = 1
var speed = 100

func _process(delta):
	position.y += direc * speed * delta

func _on_area_entered(area : Area2D):
	if area is Bullet:
		area.queue_free()
		queue_free()
		Global.kill_count += 1
		Global.update_kill_label()
