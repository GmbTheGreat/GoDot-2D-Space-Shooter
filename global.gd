extends Node

var kill_count = 0

func update_kill_label():
	var label = get_tree().get_root().get_node("Main/CanvasLayer/KillCountLabel")
	label.text = "Kills: %d" % kill_count
	
	var animator = get_tree().get_root().get_node("Main/CanvasLayer/KillLabelAnimator")
	animator.play("PopEffect")