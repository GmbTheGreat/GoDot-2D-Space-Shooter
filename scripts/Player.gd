extends Area2D
class_name player

@onready var SCREEN_SIZE = get_viewport_rect().size

var SPEED := 200
var DIRECTION := 0
var SIZE := 32
var SCREEN_WIDTH := 400

var bullet = preload("res://scenes/Bullet.tscn")

var shoot_time := 1
var shoot := 0.0

@onready var ANIMATION = $AnimationPlayer

var EXPLOSION = preload("res://scenes/Explosion.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.player = self
	position = SCREEN_SIZE / 2
	position.y = SCREEN_SIZE.y - 60

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	shoot += delta
	DIRECTION = 0
	if Input.is_action_pressed("shoot") and shoot > shoot_time:
		shoot = 0
		$AudioStreamPlayer2D.play()
		var bullet_instance = bullet.instantiate()
		bullet_instance.position = position + Vector2(0,-20)
		get_parent().add_child(bullet_instance)
	
	if Input.is_action_pressed("left"):
		DIRECTION -= 1
	elif Input.is_action_pressed("right"):
		DIRECTION += 1

	position.x = clamp(position.x + DIRECTION * SPEED * delta,SIZE / 2,SCREEN_WIDTH - SIZE / 2)

func hit():
	ANIMATION.play("blink")
	$AudioStreamPlayer.play()

func destroy():
	var explosion_instance = EXPLOSION.instantiate()
	explosion_instance.position = position
	get_parent().add_child(explosion_instance)
