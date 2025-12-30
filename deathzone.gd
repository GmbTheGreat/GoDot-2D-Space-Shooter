extends Area2D

func _ready():
	connect("area_entered", Callable(self, "_on_area_entered"))

func _on_area_entered(area: Area2D):
	if area is Enemy:
		var label = get_tree().get_root().get_node("Main/CanvasLayer/GameOverLabel")
		label.visible = true
		label.modulate.a = 0  # Ensure it's transparent before animation starts

		var anim = get_tree().get_root().get_node("Main/CanvasLayer/AnimationPlayer")
		anim.play("fade_in_game_over")

		var restart_btn = get_tree().get_root().get_node("Main/CanvasLayer/RestartButton")
		restart_btn.visible = true

		get_tree().paused = true


func _on_restart_button_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()
