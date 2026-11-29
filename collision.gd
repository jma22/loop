class_name Collision extends RefCounted

var hitbox: HitBox
var hurtbox: HurtBox
var particle_scene: PackedScene = preload("res://hitfx.tscn")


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
	
	# var midpoint : Vector2 = (hitbox.global_position + hurtbox.global_position) / 2
	var midpoint : Vector2 = hurtbox.global_position
	var particle_instance : HitFX = particle_scene.instantiate() as HitFX
	## game lives inside a SubViewport (root.tscn), so current_scene is the wrong space;
	## add to the same world as the entities instead
	hurtbox.get_owner_entity().get_parent().add_child(particle_instance)
	particle_instance.play(midpoint, knockback_right)
	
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

	if hurtbox.get_owner_entity() == Globals.player:

		Hitstop.stop(0.2)
		ScreenShake.shake(2.0, 0.15)
	else:
		Hitstop.stop(0.1)
		# ScreenShake.shake(1.0, 0.1)

	

	
