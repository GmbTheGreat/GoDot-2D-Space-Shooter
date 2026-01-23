extends Node

signal lives_changed(lives: int)
signal kill_update(kills: int)
const PATH := "user://save.json"

var player: player = null
var lives: int = 3
var kills: int = 0
var game_over := false

func submit_kills(kills: int) -> void:
	var saved := 0

	if FileAccess.file_exists(PATH):
		var r = FileAccess.open(PATH, FileAccess.READ)
		var text = r.get_as_text()
		r.close()

		var parsed = JSON.parse_string(text)

		# ✅ If file is corrupted/empty, DO NOT overwrite high score
		if parsed == null:
			return

		saved = int(parsed.get("kills", 0))

	if kills <= saved:
		return

	var w = FileAccess.open(PATH, FileAccess.WRITE)
	w.store_string(JSON.stringify({"kills": kills}))
	w.close()

	print("SUBMIT KILLS:", kills)
	print("NEW HIGH KILLS SAVED:", kills)


func lose_life() -> void:
	# If game already ended, ignore all further damage.
	if game_over:
		return

	# Reduce lives and clamp
	lives -= 1
	lives = max(lives, 0)
	lives_changed.emit(lives)

	# If player node doesn't exist anymore, stop safely
	if not is_instance_valid(player):
		return

	# Decide what happens based on remaining lives
	if lives == 0:
		game_over = true
		await game_over_sequence()
	else:
		player.hit()

func game_over_sequence() -> void:
	print("Game Over")

	# player death VFX/animation
	if is_instance_valid(player):
		player.destroy()
		# optional: if destroy() already handles explosion, fine.
		# optional: delay queue_free if you need the player to stay visible
		player.queue_free()
		player = null

	submit_kills(kills)
	# wait before pausing / game over screen
	await get_tree().create_timer(2.0).timeout
	
	get_tree().paused = true
	get_tree().current_scene.get_node("GameOver/AudioStreamPlayer2D").play()
	get_tree().current_scene.get_node("GameOver").visible = true
	# Example: switch to a game over UI instead of pause
	# get_tree().change_scene_to_file("res://game_over.tscn")

func reset():
	lives = 3
	kills = 0
	game_over = false

func update_kill():
	kills += 1
	kill_update.emit(kills)
