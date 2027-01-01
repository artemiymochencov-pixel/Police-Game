extends Area2D
@export var type:String = "regular"
@export var power:int = 1
var attack_duration: float = 0.1
var attack_timer: float = 0.0
var player: Player

func _ready() -> void:
	player = get_parent().get_parent()

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed(player.player_prefix+ "melee") and attack_timer <= 0.0:
		attack_timer = attack_duration
		monitoring = true
		visible = true

	if attack_timer > 0.0:
		attack_timer -= delta
		if attack_timer <= 0.0:
			monitoring = false
			visible = false


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("platforming_action"):
		body.platforming_action(player)
	elif body.has_method("take_damage"):
		body.take_damage(15, type, power)
