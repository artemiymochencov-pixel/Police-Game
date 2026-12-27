extends StaticBody2D

var principe := 'platforming'

func platforming_action(player: Player):
	player.grab_ring(global_position + Vector2(0, 30))
