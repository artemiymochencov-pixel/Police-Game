extends StaticBody2D
@onready var myheath = $EnemyHealthComponent
var principe = 'enemy'
func take_damage(amount, type:String, power:int):
	myheath.take_damage(amount, type, power)
func die():
	myheath.health = 100
