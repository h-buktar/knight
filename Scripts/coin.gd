extends Area2D





func _on_body_entered(body: Node2D) -> void:
	print("coin")
	$CollisionShape2D.set_deferred("disables" , true)
	
	$PickupSound.play()
	await $PickupSound.finished
	queue_free()
