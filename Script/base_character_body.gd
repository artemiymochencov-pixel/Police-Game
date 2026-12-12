extends CharacterBody2D
#region
#states
enum State{NORMAL, SLIDE, DASH}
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
var friction:float = 300
#Dash
var is_dashing:bool = false
@onready var boost_window = $BoostWindow
#Slide/crouch
@onready var platformer_hitbox = $CollisionShape2D
var slide_duration:float = 0
var is_sliding:bool = false
#endregion
func _physics_process(delta: float) -> void:
	axis = Input.get_axis("p1_left", "p1_left")
	if axis != 0:
		last_axis = sign(axis)
	match state:
		State.NORMAL: normal(delta)
		State.SLIDE: slide(delta)
		State.DASH: dash(delta)
	move_and_slide()

func normal(delta:float):
	handle_jump()
	apply_gravity(delta)
func slide(delta:float):
	pass
func dash(delta:float):
	pass
func handle_jump() -> void:
	if is_on_floor() and Input.is_action_just_pressed("p1_jump"):
		velocity.y = -jump_impulse
	if Input.is_action_just_released("p1_jump") and velocity.y < 0.0:
		velocity.y *= jump_release_multiplier
func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
func apply_horizontal(delta:float):
