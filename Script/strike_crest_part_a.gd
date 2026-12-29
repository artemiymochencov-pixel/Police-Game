extends Node2D
@onready var player_searcher := $PlayerSearch
@onready var p_self := ($".")
var self_body
enum State {IDLE, SEARCHING, THROWING}
var state:State

func _physics_process(_delta: float) -> void:
	match state:
		State.IDLE: idle()
		State.SEARCHING: searching()
		State.THROWING: throwing()
func idle():
	if Input.is_action_just_pressed("p1_first_secondary"):
		state = State.SEARCHING
	
func searching():
	pass
	
func throwing():
	pass
	
	
	
