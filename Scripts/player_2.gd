extends CharacterBody2D

const JUMP_VELOCITY = -650.0
const SPEED = 800.0
var facing_direction = 1
var is_attacking = false
var is_dead = false
var health = 3
var damage_cooldown = false
var coins = 0

@onready var heart_1 = $"../Heart/Heart_1"
@onready var heart_2 = $"../Heart/Heart_2"
@onready var heart_3 = $"../Heart/Heart_3"


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hit_box: Area2D = $HitBox
var hit_box_offset_x: float

func _ready():
	hit_box.monitoring = false
	hit_box_offset_x = abs(hit_box.position.x)
	hit_box.body_entered.connect(_on_hit_box_body_entered)




func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	var direction := Input.get_axis("move left", "move right")
	if not is_on_floor():
		velocity += get_gravity() * delta
	if direction > 0:
		animated_sprite.flip_h = false
		facing_direction = 1
	elif direction < 0:
		animated_sprite.flip_h = true
		facing_direction  = -1
	if animated_sprite.flip_h:
		hit_box.position.x = -hit_box_offset_x
	else:
		hit_box.position.x = hit_box_offset_x
	
	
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
	else:
		animated_sprite.play("jump")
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
			hit_box.monitoring = true
			animated_sprite.play("attack")
		

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation == "attack":
		is_attacking = false
		hit_box.monitoring = false
		




func die():
	if is_dead:
		return
	is_dead = true
		
	set_physics_process(false)
	set_process_input(false)
		
	$AnimatedSprite2D.play("die")
	$DeathSound.play()
		
	await $AnimatedSprite2D.animation_finished
	var video_scene = preload("res://Scenes/death_video.tscn").instantiate()
	get_tree().root.add_child(video_scene)
	
	var video = video_scene.get_node("VideoStreamPlayer")
	video.play()
	await video.finished
	video_scene.queue_free()
	get_tree().reload_current_scene()
	
	
func take_damage():
	print("TAKE DAMAGE CALLED")
	
	if is_dead or damage_cooldown:
		print("DAMAGE BLOCKED")
		return
		
	health -= 1
	if health == 2:
		heart_3.hide()
	elif health == 1:
			heart_2.hide()
	elif health == 0:
				heart_1.hide()
	print("CURRENT Health:", health)
		
	damage_cooldown = true
		
	if health <= 0:
			die()
			return
			
	await get_tree().create_timer(1.0).timeout
	damage_cooldown = false
	
	
	
func _on_hit_box_body_entered(body:Node2D) -> void:
		if body.has_method("die"):
			body.die()

func collect_coin():
	coins += 1
	get_tree().current_scene.get_node("CanvasLayer/Label").text = "Coins: " + str(coins)
