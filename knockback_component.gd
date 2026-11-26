extends Node2D
class_name KnockbackComponent

@export var knockback_mult : float = 200.0
@export var knockback_dampening : float = 0
@export var is_knockbackable : bool = true
var knockback_velocity: Vector2 = Vector2.ZERO
var entity: Node2D


func setup(entity_: Node2D) -> void:
	entity = entity_

func handle_knockback(delta: float) -> void: 
	if not is_knockbackable:
		return
	if abs(knockback_velocity.x) > 5.0:
		knockback_velocity.x *= exp(-knockback_dampening * delta)
		knockback_velocity.y = min(knockback_velocity.y + entity.gravity * delta, entity.max_fall_speed)
		# entity.position += knockback_velocity
	else:
		knockback_velocity = Vector2.ZERO

func set_knockbackable(value: bool) -> void:
	is_knockbackable = value

func receive_knockback(direction: Vector2, force: float) -> void:
	var vertical_component = -1
	direction.y += vertical_component
	knockback_velocity = direction.normalized() * force * knockback_mult