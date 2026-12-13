extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -400.0

var Target = null
var can_attack = true


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Target:
		if $AnimatedSprite2D.animation != "attack":
			$AnimatedSprite2D.play("attack")
		var direction = (Target.global_position - global_position).normalized()
		$AnimatedSprite2D.flip_h = direction.x < 0
		velocity.x = direction.x * SPEED
	else:
		if $AnimatedSprite2D.animation != "idle":
			$AnimatedSprite2D.play("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var body = collision.get_collider()
	
		if body.name == "player_2" and can_attack:
			can_attack = false
			print("ZOMBIE HIT PLAYER")
			body.take_damage()
			await get_tree().create_timer(1.5).timeout
			can_attack = true
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	print("Enter")
	if body.name == "player_2":
		Target = body
		print("Target")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "player_2":
		Target = null


func die():
	$HurtSound.play()
	await $HurtSound.finished
	queue_free()
