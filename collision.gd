class_name Collision extends RefCounted

var hitbox: HitBox
var hurtbox: HurtBox
var particle_scene: PackedScene = preload("res://particle.tscn")


static func create_collision(hitbox_: HitBox, hurtbox_: HurtBox) -> Collision:
	var collision := Collision.new()
	collision.hitbox = hitbox_
	collision.hurtbox = hurtbox_
	return collision


func resolve() -> void:
	print("resolving collision")
	if hurtbox.get_owner_entity().invulnerable_component.is_currently_invulnerable():
		return
	print("hitbox:", hitbox.get_owner_entity(), "hurtbox:", hurtbox.get_owner_entity())
	# hitbox.get_owner_entity().on_hitbox_hit()
	var damage : int = hitbox.get_damage()
	var knockback_right : bool = hitbox.knockback_right
	var knockback_direction : Vector2 = Vector2.RIGHT if knockback_right else Vector2.LEFT
	
	var midpoint : Vector2 = (hitbox.get_owner_entity().global_position + hurtbox.get_owner_entity().global_position) / 2
	var particle_instance : Node2D = particle_scene.instantiate() as Node2D
	particle_instance.global_position = midpoint
	hitbox.get_tree().current_scene.add_child(particle_instance)
	if knockback_right:
		particle_instance.scale.x = -1
	particle_instance.get_child(0).restart()

	## screen flash when player hits enemy
	if hitbox.get_owner_entity().is_in_group("player"):
		_hit_flash(midpoint)
	
	## check if has knockback component
	if hitbox.get_owner_entity().has_node("knockback_component"):
		hitbox.get_owner_entity().knockback_component.receive_knockback(knockback_direction , 1.0)
	
	## if player gets hit
	var hit_direction : Vector2 = (hurtbox.get_owner_entity().global_position - hitbox.get_owner_entity().global_position).normalized()
	hit_direction = Vector2.RIGHT if hit_direction.x > 0 else Vector2.LEFT
	print(hit_direction)
	hurtbox.get_owner_entity().receive_knockback(hit_direction, 1.0)
	hurtbox.get_owner_entity().take_damage(damage)
	hurtbox.get_owner_entity().enter_hurt_state()

	await particle_instance.get_child(0).finished
	particle_instance.queue_free()


## Flashes the horizontal line at the screen height of world_pos.
func _hit_flash(world_pos: Vector2) -> void:
	var viewport := hitbox.get_viewport()
	var screen_pos : Vector2 = viewport.get_canvas_transform() * world_pos
	Globals.hit_flash(screen_pos.y / viewport.get_visible_rect().size.y)
	

	
