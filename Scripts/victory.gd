extends Control


# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	$NextButton.pressed.connect(_on_next_button_pressed)








func _on_next_button_pressed() -> void:
	print("NEXT BUTTON CLICKED!")
	get_tree().change_scene_to_file("res://Scenes/level_2.tscn")
