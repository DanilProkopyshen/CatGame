class_name KnockBackState
extends MovementState

func enter() -> void:
	entity.animation_sprite.stop()

func update(delta: float) -> void:
	entity.velocity = entity.velocity.move_toward(Vector2.ZERO, entity.friction * delta)

	if entity.velocity.length() < 5.0:
		entity.velocity = Vector2.ZERO
		state_transition.emit("idle")
