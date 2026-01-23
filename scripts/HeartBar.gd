extends CanvasLayer

@onready var hearts := []

func _ready() -> void:
	
	# Collect hearts from HBox
	for node in $Control/HBoxContainer.get_children():
		if node is TextureRect:
			hearts.append(node)

	# Connect signal
	GameManager.lives_changed.connect(update_hearts)

	# Update at start
	update_hearts(GameManager.lives)

func update_hearts(current_lives: int) -> void:
	for i in range(hearts.size()):
		hearts[i].visible = i < current_lives
