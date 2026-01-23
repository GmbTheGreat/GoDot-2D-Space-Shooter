extends Node

var load = [preload("res://scenes/Enemy.tscn"),preload("res://scenes/Enemy2.tscn")]
var new_speed := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var timer = Timer.new()
	timer.wait_time = 1.5
	timer.autostart = true
	timer.one_shot = false
	add_child(timer)
	timer.connect("timeout",Callable(self,"_spawn"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _spawn():
	var random = load.pick_random()
	var enemy = random.instantiate()
	enemy.SPEED += new_speed
	new_speed += 5
	print("speed increased by 5")
	enemy.position = Vector2(randf_range(16,400 - 16),0)
	get_parent().add_child(enemy)
