extends Node2D


var parent : Node2D
var direction : Vector2 = Vector2.LEFT

func _ready() -> void:
	parent = get_parent() as Node2D

func _physics_process(delta: float) -> void:
	# if parent:
	parent.position += direction * 100 * delta
	# parent.velocity = Vector2.LEFT * 100 * delta
	
