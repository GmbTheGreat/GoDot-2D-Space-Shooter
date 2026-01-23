extends Control

const PATH := "user://save.json"
var check: int = 0

func _ready() -> void:
	load_high_kills()
	update_text()

func load_high_kills() -> void:
	if not FileAccess.file_exists(PATH):
		check = 0
		return

	var r = FileAccess.open(PATH, FileAccess.READ)
	var text = r.get_as_text()
	r.close()

	var parsed = JSON.parse_string(text)
	check = 0 if parsed == null else int(parsed.get("kills", 0))

func update_text() -> void:
	$CanvasLayer/Label.text = "Highest Kills:\n %d" % check

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
