extends StaticBody2D

@export var boost: Vector2 = Vector2(500, -500)
var principe := 'platforming'

func platforming_action(player: Player):
	boost *= Vector2(player.axis, 1)
	player.velocity += boost
