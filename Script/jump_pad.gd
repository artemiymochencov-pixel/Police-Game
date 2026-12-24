extends StaticBody2D

@export var boost: Vector2 = Vector2(500, -500)
var principe := 'platforming'

func platforming_action(player: Player):
	@warning_ignore("incompatible_ternary")
	var dir = player.axis if player.axis != 0 else player.last_axis
	var final_boost = Vector2(boost.x * dir, boost.y)
	player.velocity += final_boost
