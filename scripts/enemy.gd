class_name Enemy
extends Entity

@onready var player = get_tree().get_first_node_in_group("player")
var level: int = 1

func _init() -> void:
	base_speed = 40.0
	base_knockback_res = 1.0
	base_knockback_power = 100.0
	base_friction = 600.0
	base_hp = 10

func _ready() -> void:
	add_to_group("enemy")
	
	var level_multiplier: float = (level - 1) * 0.1 # multiplier is 0 on lvl 1
	
	speed = base_speed + (base_speed * level_multiplier)
	knockback_res = base_knockback_res + (base_knockback_res * level_multiplier)
	knockback_power = base_knockback_power + (base_knockback_power * level_multiplier)
	friction = base_friction + (base_friction * level_multiplier)
	hp = base_hp + int(base_hp * level_multiplier)

func _physics_process(_delta: float) -> void:
	if player:
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * speed
		move_and_slide()
