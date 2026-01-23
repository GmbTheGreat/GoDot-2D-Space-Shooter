extends Control

@onready var sfx_slider : HSlider = $Control/HSlider

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var bus_index := AudioServer.get_bus_index("SFX")
	var db = AudioServer.get_bus_volume_db(bus_index)
	sfx_slider.value = db_to_linear(db) * 100
	
	sfx_slider.value_changed.connect(_on_h_slider_value_changed)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://scenes/Main.tscn")
	
func _on_score_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Score.tscn")

func _on_options_pressed() -> void:
	$Control/VBoxContainer.visible = false
	$Control/HSlider.visible = true
	$Control/Back.visible = true
	$Control/Sound.visible = true

func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_start_mouse_entered() -> void:
	$AudioStreamPlayer2.play()

func _on_options_mouse_entered() -> void:
	$AudioStreamPlayer2.play()

func _on_quit_mouse_entered() -> void:
	$AudioStreamPlayer2.play()
	
func _on_score_mouse_entered() -> void:
	$AudioStreamPlayer2.play()

func _on_h_slider_value_changed(value: float) -> void:
	var bus_index := AudioServer.get_bus_index("SFX")
	var linear = value / 100.0
	
	var db := linear_to_db(linear)
	AudioServer.set_bus_volume_db(bus_index,db)
	AudioServer.set_bus_mute(bus_index,value <= 0.0)


func _on_back_pressed() -> void:
	$Control/VBoxContainer.visible = true
	$Control/HSlider.visible = false
	$Control/Back.visible = false
	$Control/Sound.visible = false
