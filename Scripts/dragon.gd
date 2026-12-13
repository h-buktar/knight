extends CharacterBody2D


const SPEED = 400.0
const JUMP_VELOCITY = -400.0

var Target = null

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Target:
		if $AnimatedSprite2D.animation != "attack":
			$AnimatedSprite2D.play("attack")
		var direction = (Target.global_position - global_position).normalized()
		$AnimatedSprite2D.flip_h = direction.x > 0
		velocity.x = direction.x * SPEED
	else:
		if $AnimatedSprite2D.animation != "idle":
			$AnimatedSprite2D.play("idle")
		velocity.x = move_toward(velocity.x,0, SPEED)
	
	move_and_slide()





func _on_area_2d_body_entered(body: Node2D) -> void:
	print("Enter")
	if body.name == "Player_1":
		print("PLAYER FOUND")
		Target = body
		print("Target")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player_1":
		Target = null
