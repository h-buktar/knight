extends Area2D




func _on_body_entered(body: Node2D) -> void:

	match body.name:
		"Player":
			get_tree().change_scene_to_file("res://Scenes/victory.tscn")
			
		"Player_1":
			print("PLAYER 1 MATCHED!")
			get_tree().change_scene_to_file("res://Scenes/victory_1.tscn")
				
		"player_2":
			get_tree().change_scene_to_file("res://Scenes/victory_2.tscn")
	
