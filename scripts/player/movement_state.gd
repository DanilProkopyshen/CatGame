class_name MovementState
extends Node

var entity: Entity

signal state_transition(new_state_name: String)

func enter() -> void:
	pass

func exit() -> void:
	pass

func update(_delta: float) -> void:
	pass
