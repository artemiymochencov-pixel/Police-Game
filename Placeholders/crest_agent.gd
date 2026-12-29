extends Node2D

var striker_a = preload("res://Scenes/strike_crest_part_a.tscn")
@onready var player1: = %Player1
@onready var player2: = %Player2


func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("debug_opt1"):
		var instance = striker_a.instantiate()
		player1.get_node("%CrestPartDock").add_child(instance)
