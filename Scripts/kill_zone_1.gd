extends Area2D
@onready var timer: Timer = $Timer
@onready var death_sound: AudioStreamPlayer2D = $DeathSound


func _on_body_entered(body: Node2D) -> void:
	
	if not body.is_in_group("Player_1"):
		return
	print("You died!")
	Engine.time_scale = 0.5
	
	body.get_node("CollisionShape2D").set_deferred("disabled", true)
	
	timer.start()


func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	
	get_tree().reload_current_scene()
