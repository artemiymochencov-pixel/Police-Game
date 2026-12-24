extends Node2D
@export var max_health = 1000
var health:float = 1000
#bleed
@export var required_bleed_stack := 10
var bleed_stacks = 0
@onready var bleed_ticks = $BleedTicks
@onready var bleed_duration = $BleedDuration

func _ready() -> void:
	health = max_health
	
func minus_health(amount):
	health -= amount
	if health <= 0:
		get_parent().die()
		
func take_damage(amount:float, type:String, power:int):
	minus_health(amount)
	if type == 'bleed':
		if bleed_ticks.is_stopped():
			bleed_ticks.start()
		bleed_duration.start()
		bleed_stacks += power
		
	if bleed_stacks >= required_bleed_stack:
		minus_health(0.15 * max_health)
		bleed_stacks = 0
	
func _on_bleed_ticks_timeout() -> void:
	minus_health(0.5)


func _on_bleed_duration_timeout() -> void:
	bleed_ticks.stop()
	bleed_stacks = 0
