extends Area2D
@export var type:String = "regular"
@export var power:int = 1
var attack_duration: float = 0.1
var attack_timer: float = 0.0

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed(get_parent().get_parent().player_prefix+ "melee") and attack_timer <= 0.0:
		attack_timer = attack_duration
		monitoring = true
		visible = true

	if attack_timer > 0.0:
		attack_timer -= delta
		if attack_timer <= 0.0:
			monitoring = false
			visible = false


func _on_body_entered(body: Node2D) -> void:
	if body.principe == 'platforming':
		body.platforming_action(get_parent().get_parent())
	elif body.principe == 'enemy':
		body.take_damage(15, type, power)
