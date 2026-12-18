extends CharacterBody2D

const SPEED = 500
const JUMP_VELOCITY = -600.0

var is_dead = false
var coins = 0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	
	var direction := Input.get_axis("move left", "move right")
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
		
		# PLAY ANIMATIONS
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	

	move_and_slide()

	
	if global_position.y > 1200:
		die()


func die():
	if is_dead:
		return
	is_dead = true
	print("PLAYER DIED")
	$DeathSound.play()
	await get_tree().create_timer(2).timeout
	
	var video_scene = preload("res://Scenes/death_video.tscn").instantiate()
	get_tree().root.add_child(video_scene)
	
	var video = video_scene.get_node("VideoStreamPlayer")
	video.play()
	await video.finished
	video_scene.queue_free()
	get_tree().reload_current_scene()

func collect_coin():
	coins += 1
	get_tree().current_scene.get_node("CanvasLayer/Label").text = "Coins: " + str(coins)
