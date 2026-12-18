extends Area2D




func _on_body_entered(body: Node2D) -> void:
	
	match body.name:
		"Player":
			get_tree().change_scene_to_file("res://Scenes/level_2.tscn")
			
		"player_1":
			get_tree().change_scene_to_file("res://Scenes/level_3.tscn")
				
		"player_2":
			get_tree().change_scene_to_file("res://Scenes/victory.tscn")
	
