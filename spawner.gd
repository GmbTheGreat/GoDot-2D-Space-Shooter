extends Node

var load = preload("res://Scenes/enemy.tscn")

func _ready():
	randomize()
	var timer = Timer.new()
	timer.wait_time = 1.5
	timer.autostart = true
	timer.one_shot = false
	add_child(timer)
	timer.connect("timeout", Callable(self, "_spawn_enemy"))

func _spawn_enemy():
	var enemy = load.instantiate()
	enemy.position = Vector2(16 + randi() % (400 - 32), 0)
	get_parent().get_node("Enemy").add_child(enemy)
