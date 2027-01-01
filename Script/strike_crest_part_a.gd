extends Node2D
@onready var player_searcher := $PlayerSearch
@onready var p_self := ($".")
var self_body
enum State {IDLE, SEARCHING, THROWING}
var state:State
var player:Player
var target:Player
var throwing_duration:float = 0.0
var searching_duration:float = 0.0
var hooking_speed:float = 4.0
var hook_power:int = 800
var input_dir:Vector2

func _ready() -> void:
	player = get_parent().get_parent()
	
func _physics_process(delta: float) -> void:
	input_dir = Input.get_vector("p1_left", "p1_right", "p1_up","p1_down")
	match state:
		State.IDLE: idle()
		State.SEARCHING: searching(delta)
		State.THROWING: throwing(delta)
func idle():
	if Input.is_action_just_pressed("p1_first_secondary"):
		state = State.SEARCHING
		searching_duration = 0.0
	
func searching(delta:float):
	searching_duration += delta
	if searching_duration >= 6.0:
		state = State.IDLE
	if len(player_searcher.get_overlapping_bodies()) != 1:
		for c in player_searcher.get_overlapping_bodies():
			if c.player_prefix == "p2_":
				target = c
				state = State.THROWING
				throwing_duration = 0.0
func throwing(delta:float):
	throwing_duration += delta
	if throwing_duration < 5.0:
		target.position = target.position.lerp(player.position, delta * hooking_speed)
	if player.global_position.distance_squared_to(target.global_position) < 900 and Input.is_action_just_pressed("p1_first_secondary"):
		target.velocity += input_dir * hook_power
		state = State.IDLE
	if throwing_duration >= 5.0:
		state = State.IDLE
		
