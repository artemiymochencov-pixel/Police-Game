class_name Player
extends CharacterBody2D
#region
@export var player_prefix:String
#states
enum State{NORMAL, SLIDE, DASH, LOCKED}
var state:State = State.NORMAL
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
var deccel:float = 100
var accel:float = 600
#Dash
var is_dashing:bool = false
var boost_window:float
var dash_direction:int
var stamina:float = 3
var max_stamina:int = 3
#Slide/crouch
@onready var platformer_hitbox = $CollisionShape2D
var slide_duration:float = 0
var is_sliding:bool = false
#Attack
@onready var Melee = $MeleeContainer
#endregion

func _ready() -> void:
	add_to_group("players")
	
func _physics_process(delta: float) -> void:
	axis = Input.get_axis( player_prefix + "left", player_prefix + "right")
	if axis != 0:
		last_axis = sign(axis)
		Melee.scale = Vector2(last_axis*-1, 1.0)
	match state:
		State.NORMAL: normal(delta)
		State.SLIDE: slide(delta)
		State.DASH: dash(delta)
		State.LOCKED: locked(delta)
	move_and_slide()

func normal(delta:float):
	regenerate_stamina(delta)
	handle_jump()
	apply_gravity(delta)
	apply_horizontal(delta)
	
	if Input.is_action_just_pressed(player_prefix + "dash") and stamina >= 1:
		dash_direction = last_axis
		dash_duration = 0.3
		boost_window = 0.2
		velocity.y = 0
		stamina -= 1.0
		state = State.DASH
	if Input.is_action_pressed(player_prefix + "down") and is_on_floor():
		set_height(12.5)
		slide_duration = 0
		state = State.SLIDE
func slide(delta: float) -> void:
	apply_gravity(delta)
	
	if is_on_floor() and Input.is_action_just_pressed(player_prefix + "jump"):
		velocity.y = -jump_impulse
		set_height(25)
		velocity += Vector2(15 * axis, -20)
		state = State.NORMAL
		return
	if Input.is_action_just_released(player_prefix + "down"):
		set_height(25)
		state = State.NORMAL
		return
	slide_duration += delta
	if abs(velocity.x) < 15:
		velocity.x = 0
		return
	if slide_duration < 0.75:
		if sign(axis) == sign(velocity.x):
			velocity.x += 300.0 * axis * delta
	else:
		velocity.x = move_toward(velocity.x, 0.0, 300.0 * delta)

func dash(delta:float):
	velocity.x = 560 * dash_direction
	dash_duration -= delta
	boost_window -= delta
	if is_on_floor() and boost_window >= 0 and Input.is_action_just_pressed(player_prefix + "jump") and stamina >= 1:
		velocity += Vector2(300*axis, -450)
		stamina -= 1.0
		state = State.NORMAL
	if dash_duration <= 0:
		state = State.NORMAL

func locked(delta:float):
	regenerate_stamina(delta)
	velocity = Vector2.ZERO
	if Input.is_action_just_pressed(player_prefix + "dash"):
		state = State.DASH
		dash_direction = last_axis
		dash_duration = 0.3
		boost_window = 0.2
		velocity.y = 0
		return
	if Input.is_action_just_pressed(player_prefix + "jump"):
		velocity.y -= jump_impulse
		state = State.NORMAL
	
func handle_jump() -> void:
	if is_on_floor() and Input.is_action_just_pressed(player_prefix + "jump"):
		velocity.y = -jump_impulse
	if Input.is_action_just_released(player_prefix + "jump") and velocity.y < 0.0:
		velocity.y *= jump_release_multiplier
func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
func apply_horizontal(delta:float):
	if sign(velocity.x) != sign(axis) and axis != 0:
		velocity.x = 0
	if not is_on_floor():
		deccel = 100
	else:
		deccel = 400
	if abs(velocity.x) <= max_speed:
		velocity.x = move_toward(velocity.x, max_speed*axis, accel*delta)
	elif abs(velocity.x) > max_speed:
		velocity.x = move_toward(velocity.x, max_speed*axis, deccel*delta)

func grab_ring(point: Vector2) -> void:
	set_height(25)  
	velocity = Vector2.ZERO
	global_position = point
	state = State.LOCKED
func regenerate_stamina(delta:float):
	if stamina < max_stamina:
		stamina += delta * 1.25
func set_height(h: float):
	platformer_hitbox.shape.size.y = h
	platformer_hitbox.position.y = - h / 2.0
