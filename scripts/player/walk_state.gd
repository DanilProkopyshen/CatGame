extends MovementState

func update(_delta: float) -> void:
	var direction = Input.get_vector("left", "right", "top", "bottom") 
	
	if direction == Vector2.ZERO:
		state_transition.emit("idle")
		return

	entity.animation_sprite.play("walk") 
	entity.flip_player_direction(direction) 
	entity.velocity = direction * entity.speed
