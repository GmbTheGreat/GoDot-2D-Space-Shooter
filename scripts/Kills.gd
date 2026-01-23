extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = "Kills: 0"
	GameManager.kill_update.connect(update_text)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func update_text(kills):
	$Label.text = "Kills: %d" % kills
	$AnimationPlayer.play("blink")
