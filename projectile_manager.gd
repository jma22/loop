extends Node2D



var projectiles : Array[Node2D]= []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.projectile_manager = self


func register_projectile(projectile : Node2D) -> void:
	projectiles.append(projectile)
	add_child(projectile)

func unregister_projectile(projectile : Node2D) -> void:
	projectiles.erase(projectile)
	if is_instance_valid(projectile):
		projectile.queue_free()
