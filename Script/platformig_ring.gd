extends StaticBody2D

var principe := 'platforming'

func platforming_action(player: Player):
	player.state = player.State.LOCKED
	player.position = global_position - Vector2(0, -30)
