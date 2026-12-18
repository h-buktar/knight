extends Area2D
@onready var timer: Timer = $Timer
@onready var death_sound: AudioStreamPlayer2D = $DeathSound



func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
		
	print("killzone triggered:", body.name)
	var collision_shape = body.get_node_or_null("CollisionShape2D")
	
	if collision_shape != null:
		collision_shape.queue_free()
	
	timer.start()


func _on_timer_timeout() -> void:
		
	death_sound.play()
	await death_sound.finished
	get_tree().reload_current_scene()
