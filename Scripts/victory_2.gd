extends Control



func _ready() -> void:
	$NextButton.pressed.connect(_on_next_button_pressed)
	
	
	
	

	


func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
