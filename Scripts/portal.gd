extends Area2D




func _on_body_entered(body: Node2D) -> void:
	print("PLAYER ENTERED PORTAL")
	if body.name in["player", "player_1", "player_2"]:
		get_tree().change_scene_to_file("res://Scenes/level_2.tscn")
