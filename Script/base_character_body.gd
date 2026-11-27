extends CharacterBody2D

var last_axis:int
var dash_duration = 0.15
#Jump ....This is a vrs test11111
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



func _physics_process(delta: float) -> void:
	$Label.text = str(velocity.x)

	if is_dashing and dash_duration>0:
		velocity.x = 650 * last_axis
		velocity.y = 0
		dash_duration -= delta
		move_and_slide()
		return
	axis = Input.get_axis("p1_left", "p1_right")
	if axis != 0:
		@warning_ignore("narrowing_conversion")
		last_axis = axis
	if is_on_floor() and abs(velocity.x) > max_speed and axis == 0:
		friction = 800
	elif is_on_floor() and abs(velocity.x) > max_speed:
		friction = 500
	else:
		friction = 300
	if sign(velocity.x) != sign(axis):
		friction = 2000

	if axis != 0:
		velocity.x = move_toward(velocity.x, axis * max_speed, 600 * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, friction * delta)
	# Прыжок
	if not is_on_floor():
		velocity.y += gravity * delta
	if is_on_floor() and Input.is_action_just_pressed("p1_jump"):
		velocity.y -= jump_impulse
	if Input.is_action_just_released("p1_jump") and velocity.y < 0.0:
		velocity.y *= jump_release_multiplier
	if Input.is_action_just_pressed("p1_dash"):
		is_dashing = true
		dash_duration = 0.15
		
	
		
	move_and_slide()
	
