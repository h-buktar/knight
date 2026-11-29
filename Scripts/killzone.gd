extends Area2D
@onready var timer: Timer = $Timer
@onready var death_sound: AudioStreamPlayer2D = $DeathSound


func _on_body_entered(body: Node2D) -> void:
	print("killzone triggered:", body.name)
	body.get_node("CollisionShape2D").queue_free()
	timer.start()

func _on_timer_timeout() -> void:
	
	death_sound.play()
	await death_sound.finished
	get_tree().reload_current_scene()
