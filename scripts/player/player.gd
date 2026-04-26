class_name Player
extends Entity

@export var speed_multiplier: float = 1.0
@export var friction_multiplier: float = 1.0
@export var extra_hp: int = 0

@onready var player_hitbox = $PlayerHitbox
@onready var movement_state_machine: MovementStateMachine = $MovementStateMachine

func _init() -> void:
	base_speed = 100.0
	base_knockback_power = 500.0
	base_friction = 1200.0
	base_hp = 20
	
func _ready() -> void:
	add_to_group("player")
	
	animation_sprite = $PlayerSprite
	
	speed = base_speed * speed_multiplier
	knockback_power = base_knockback_power # how strong player knocks back with attacks
	friction = base_friction * friction_multiplier
	hp = base_hp + extra_hp
	
	movement_state_machine.init(self)
	player_hitbox.body_entered.connect(_on_hitbox_body_entered)

func _physics_process(delta: float) -> void:
	movement_state_machine.update(delta)
	move_and_slide()

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body is Enemy:
		if movement_state_machine.current_state is KnockBackState:
			return
		var push_direction: Vector2 = (global_position - body.global_position).normalized()
		apply_knockback(push_direction, knockback_power)

func apply_knockback(direction: Vector2, power: float):
	print("Direction", direction, "| power: ", power)
	velocity = (direction * power) / 1
	movement_state_machine.transition_to("knockback")

func flip_player_direction(direction: Vector2):
	#flip sprite based on the direction of the player
	if direction.x != 0:
		animation_sprite.flip_h = direction.x > 0
	
	# flip hitbox and collision when sprite flipped
	if animation_sprite.flip_h:
		player_hitbox.position.x = 1
	else:
		player_hitbox.position.x = -1
