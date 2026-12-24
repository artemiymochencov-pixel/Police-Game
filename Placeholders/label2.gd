extends Label


func _physics_process(_delta: float) -> void:
	text = str($"../EnemyHealthComponent".health) + "__" + str($"../EnemyHealthComponent".bleed_stacks)
