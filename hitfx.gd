class_name HitFX extends Node2D

@onready var sprite: SpriteManager = $SpriteManager


## Places the effect at `pos` (global), optionally flipped, and plays it once.
## Despawns itself when the animation finishes.
func play(pos: Vector2, flip: bool = false) -> void:
	global_position = pos
	scale.x = -1 if flip else 1
	var frames: Array[int] = []
	for i in sprite.hframes * sprite.vframes:
		frames.append(i)
	sprite.play_frames(frames, false)


func _process(_delta: float) -> void:
	if sprite.is_done:
		queue_free()
