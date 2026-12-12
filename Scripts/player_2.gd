extends CharacterBody2D


const SPEED = 300.0
var facing_direction = 1
var is_attacking = false
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	
	
	var direction := Input.get_axis("move left", "move right")
	if direction != 0 and not is_attacking:
		animated_sprite.play("run")
		
	# FLIP THE SPRITE
	if direction > 0:
		animated_sprite.flip_h = false
		facing_direction = 1
	elif direction < 0:
			animated_sprite.flip_h = true
			facing_direction = -1
			
			# play animations
	if not is_attacking:
		if is_on_floor():
			if direction == 0:
				animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func _input(event):
	if event.is_action_pressed("attack"):
		print("ATTACK KEY DETECTED!")
		if not is_attacking:
			is_attacking = true
			animated_sprite.play("attack")
		

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation == "attack":
		is_attacking = false
		
