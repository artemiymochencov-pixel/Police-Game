extends Camera2D

@export var margin := Vector2(100, 70)  
@export var min_zoom := 0.4        
@export var max_zoom := 1.0             
@export var move_speed := 8.0
@export var zoom_speed := 5.0

func _ready() -> void:
	follow.call_deferred(1000.0)

func _physics_process(delta: float) -> void:
	follow(delta)

func follow(delta: float) -> void:
	var players := get_tree().get_nodes_in_group("players")
	if players.is_empty():
		return

	var box := Rect2(players[0].global_position, Vector2.ZERO)
	for player: Node2D in players:
		box = box.expand(player.global_position)

	var usable := get_viewport_rect().size - margin * 2.0
	var spread := box.size.max(Vector2.ONE)  
	var fit := minf(usable.x / spread.x, usable.y / spread.y)
	var target_zoom := clampf(fit, min_zoom, max_zoom)

	global_position = global_position.lerp(box.get_center(), 1.0 - exp(-move_speed * delta))
	zoom = zoom.lerp(Vector2.ONE * target_zoom, 1.0 - exp(-zoom_speed * delta))
