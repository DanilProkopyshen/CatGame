## ABSTRACT CLASS
class_name Entity
extends CharacterBody2D

var base_speed: float
var base_knockback_res: float
var base_knockback_power: float
var base_friction: float
var base_hp: int

var speed: float
var knockback_res: float
var knockback_power: float
var friction: float
var hp: int

var animation_sprite: AnimatedSprite2D

func take_damage():
	pass

func die():
	pass

func attack():
	pass

func flip_direction(_direction: Vector2) -> void:
	pass
