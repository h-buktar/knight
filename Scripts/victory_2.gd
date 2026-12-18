extends Control



func _ready() -> void:
	$NextButton.presses.connect(_on_next_button_pressed)
	
	
	
	

	


func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/level_3.tscn")
