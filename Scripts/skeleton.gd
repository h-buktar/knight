extends Node2D
var direction = 1
const SPEED = 60
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if ray_cast_right.is_colliding():
		direction = -1
		if ray_cast_left.is_colliding():
			direction = 1
			
		animated_sprite_2d.flip_h = direction < 0
	
	
	position.x += direction * SPEED * delta
