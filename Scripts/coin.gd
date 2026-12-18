extends Area2D

signal coin_collected



func _on_body_entered(body: Node2D) -> void:
	if body.name in ["Player", "Player_1", "player_2"]:
		body.collect_coin()
		
	$CollisionShape2D.set_deferred("disables" , true)
	
	$PickupSound.play()
	await $PickupSound.finished
	queue_free()
