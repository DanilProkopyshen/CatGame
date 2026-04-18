class_name Player
extends Entity

enum MoveState { NORMAL, KNOCKED_BACK } # stunned and so on in the future
enum ActionState { NONE } # FOR NOW EMPTY || ACTIONS LIKE ATTACK OR USE POTION OR WHATEVER
enum VulnerabilityState { NORMAL, TEMPORARILY_INVULNERABLE } # used for invulnerability for a short time after dmg

var current_move_state: MoveState = MoveState.NORMAL
var current_action_state: ActionState = ActionState.NONE
var current_vulnerability_state: VulnerabilityState = VulnerabilityState.NORMAL

func _init() -> void:
	base_speed = 100.0
	base_knockback_res = 1.0
	base_knockback_power = 300.0
	base_friction = 600.0
	base_hp = 20

@export var speed_multiplier: float = 1.0
@export var knockback_res_multiplier: float = 1.0
@export var knockback_multiplier: float = 1.0
@export var extra_hp: int = 0

@onready var animation_sprite = $PlayerSprite

func _ready() -> void:
	add_to_group("player")
	
	speed = base_speed * speed_multiplier
	knockback_res = base_knockback_res * knockback_res_multiplier # resistance to knockback
	knockback_power = base_knockback_power * knockback_multiplier # how strong player knocks back with attacks
	friction = base_friction
	hp = base_hp + extra_hp

func _physics_process(delta: float) -> void:
	match current_move_state:
		MoveState.NORMAL:
			move_state_logic()
		MoveState.KNOCKED_BACK:
			knockback_state_logic(delta)

	move_and_slide()

func move_state_logic():
	var direction: Vector2 = Input.get_vector("go_left", "go_right", "go_top", "go_bottom")
	flip_player_direction(direction)
	
	if direction:
		animation_sprite.play("walking")
	else:
		animation_sprite.play("standing")
	velocity = direction * speed

func apply_knockback(knockback_direction: Vector2):
	current_move_state = MoveState.KNOCKED_BACK
	current_action_state = ActionState.NONE 

	animation_sprite.stop() # stop walk animation

	velocity = (knockback_direction * knockback_power) / knockback_res

func knockback_state_logic(delta: float):
	velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
	
	# Once slow enough, return control
	if velocity.length() < 10.0:
		velocity = Vector2.ZERO
		current_move_state = MoveState.NORMAL

func flip_player_direction(direction: Vector2):
	#flip sprite based on the direction of the player
	if direction.x != 0:
		animation_sprite.flip_h = direction.x > 0
	
	# flip hitbox and collision when sprite flipped
	if animation_sprite.flip_h:
		$PlayerCollision.position.x = 1
		$PlayerHitbox.position.x = 1
	else:
		$PlayerCollision.position.x = -1
		$PlayerHitbox.position.x = -1
