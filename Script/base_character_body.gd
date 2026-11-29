extends CharacterBody2D

var last_axis:int = 1
var dash_duration = 0.0
#Jump 
var jump_impulse: float = 500.0
var jump_release_multiplier: float = 0.4
var gravity: float = 1400.0
#Walk 
var axis:float
var start_speed:float = 100
var max_speed:float = 300
var target_speed:float
var friction:float = 300
#Dash
var is_dashing:bool = false
@onready var boost_window = $BoostWindow
#Slide/crouch
@onready var platformer_hitbox = $CollisionShape2D
var slide_duration:float = 0
var is_sliding:bool = false

func _physics_process(delta: float) -> void:
	$Label.text = str(velocity.x) + '--' + str(boost_window.time_left)

	if dash_duration > 0:
		dash_duration -= delta
		if is_on_floor() and Input.is_action_just_pressed("p1_jump"):
			velocity = Vector2(last_axis * 1000, -jump_impulse)
			dash_duration = 0
			boost_window.stop()
		else:
			velocity.x = 650 * last_axis
			velocity.y = 0
		move_and_slide()
		return
	axis = Input.get_axis("p1_left", "p1_right")
	if axis != 0:
		last_axis = signi(axis)
	if is_on_floor() and abs(velocity.x) > max_speed and axis == 0:
		friction = 800
	elif is_on_floor() and abs(velocity.x) > max_speed:
		friction = 500
	else:
		friction = 50
	if sign(velocity.x) != sign(axis):
		if is_on_floor():
			velocity.x = 0
		else:
			friction = 600

	if axis != 0:
		velocity.x = move_toward(velocity.x, axis * max_speed, 600 * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, friction * delta)
	
	if not is_on_floor():
		velocity.y += gravity * delta
	if is_on_floor() and Input.is_action_just_pressed("p1_jump"):
		velocity.y -= jump_impulse
	if Input.is_action_just_released("p1_jump") and velocity.y < 0.0:
		velocity.y *= jump_release_multiplier
	if Input.is_action_just_pressed("p1_dash"):
		is_dashing = true
		dash_duration = 0.15
		boost_window.start()
	if Input.is_action_pressed("p1_down") and is_on_floor():
		is_sliding = true
		slide_duration += delta
		platformer_hitbox.shape.size.y = 12.5
		if abs(velocity.x) < 15:
			velocity.x = 0
		if abs(velocity.x) >= 15:
			if slide_duration < 1:
				velocity.x += 15 * axis
			if slide_duration >= 1:
				velocity.x -= 15 * axis
	if Input.is_action_just_released("p1_down"):
		platformer_hitbox.shape.size.y = 25
		slide_duration = 0
		is_sliding = false
	move_and_slide()
	
