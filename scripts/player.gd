class_name Player

extends CharacterBody2D

@export var is_dead : bool

const SPEED = 10.0
const TOP_SPEED = 130.0
const JUMP_VELOCITY = -300.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var cyote_time: Timer = $cyoteTime

var jump_available = true

func _ready():
	Global.player = self

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	elif is_on_floor():
		cyote_time.start()
		jump_available = true
	if cyote_time.time_left <= 0:
		jump_available = false
	
	# Handle jump.
	if Input.is_action_just_pressed("jump") and jump_available == true:
		velocity.y = JUMP_VELOCITY
		jump_available = false

	# get the input direction:
	var direction := Input.get_axis("move_left", "move_right")
	#flip the sprite
	if direction == 1:
		animated_sprite.flip_h = false
	if direction == -1:
		animated_sprite.flip_h = true
		
	#animation
	if is_dead == false:
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
		if velocity.y < 0:
			animated_sprite.play("jump")
		elif velocity.y > 0:
			animated_sprite.play("fall")
	elif is_dead == true:
		animated_sprite.play("dead")
	#apply movement
	if direction:
		velocity.x += direction * SPEED
		velocity.x = clamp(velocity.x, -TOP_SPEED, TOP_SPEED)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	move_and_slide()
	
func dead():
	is_dead = true
	

	


func _on_animated_sprite_2d_animation_finished() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
