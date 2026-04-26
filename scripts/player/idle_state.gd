extends MovementState

func enter() -> void:
	entity.animation_sprite.play("idle")
	entity.velocity = Vector2.ZERO 

func update(_delta: float) -> void:
	var direction = Input.get_vector("left", "right", "top", "bottom") 
	if direction != Vector2.ZERO:
		state_transition.emit("walk")
