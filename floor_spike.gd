extends Node2D

@onready var mover = $Mover
@export var sprite_manager : SpriteManager
# Called when the node enters the scene tree for the first time.
# func _ready() -> void:
# 	pass # Replace with function body.


# # Called every frame. 'delta' is the elapsed time since the previous frame.
# func _process(delta: float) -> void:
# 	pass


func start(move_direction : Vector2) -> void:
	mover.direction = move_direction
	if move_direction == Vector2.RIGHT:
		sprite_manager.flip_h = true
