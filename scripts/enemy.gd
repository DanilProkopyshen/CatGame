class_name Enemy
extends Entity

@export var enemy_speed: float = 40.0
@onready var player = get_tree().get_first_node_in_group("player")

func _ready() -> void:
	add_to_group("enemy")

func _physics_process(delta: float) -> void:
	if player:
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * enemy_speed
		move_and_collide(velocity * delta)

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") && body.has_method("apply_knockback"):
		var push_direction = (body.global_position - global_position).normalized()
		body.apply_knockback(push_direction)
