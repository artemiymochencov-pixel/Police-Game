extends Node2D

@onready var body: CharacterBody2D = $BaseCharacterBody

var current_position: Vector2:
	get:
		return body.global_position
