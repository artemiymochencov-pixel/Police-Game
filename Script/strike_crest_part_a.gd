extends Node2D
@onready var player_searcher := $PlayerSearch
@onready var p_self := ($".")
var self_body
enum State {IDLE, SEARCHING, THROWING}
var state:State
var player:Player
var target:Player

func _ready() -> void:
	player = get_parent().get_parent()
	
func _physics_process(_delta: float) -> void:
	match state:
		State.IDLE: idle()
		State.SEARCHING: searching()
		State.THROWING: throwing()
func idle():
	if Input.is_action_just_pressed("p1_first_secondary"):
		state = State.SEARCHING
	
func searching():
	if len(player_searcher.get_overlapping_bodies()) != 1:
		for c in player_searcher.get_overlapping_bodies():
			if c.player.prefix == "p2_":
				target = c
				state = State.THROWING
func throwing():
	print(target)
	
	
	
