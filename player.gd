extends Node2D

# player
var width = 400
var shipw = 32
var speed = 200
var direc = 0

# bullet
var load = preload("res://Scenes/bullet.tscn")
var stime = 0.5
var shoot = 0

func _process(delta):
	shoot += delta
	if Input.is_action_pressed("shoot") and shoot > stime:
		shoot = 0
		var bullet = load.instantiate()
		bullet.position = position + Vector2(0,-20)
		get_parent().get_node("Bullet").add_child(bullet)
	
	if Input.is_action_pressed("right"):
		direc = 1
	elif Input.is_action_pressed("left"):
		direc = -1
	
	position.x = clamp(position.x + direc * speed * delta, shipw / 2, width - (shipw / 2))
