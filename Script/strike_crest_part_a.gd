extends Node2D
@onready var player_searcher := $PlayerSearch
@onready var p_self := ($".")
var self_body
enum States {SEARCHING, THROWING}


func _physics_process(_delta: float) -> void:
	pass
	
	
