extends CharacterBody2D

const SPEED = 500
const JUMP_VELOCITY = -600.0

var health = 3
var damage_cooldown = false
var is_dead = false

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
	
func take_damage():
	if is_dead or damage_cooldown:
		return
			
	health -= 1
	print("Health:", health)
	if health <= 0:
		die()
		return
		
	damage_cooldown = true
	await get_tree().create_timer(1.0).timeout
	damage_cooldown = false
	
func die():
	is_dead = true
	print("PLAYER DIED")
	get_tree().reload_current_scene()
