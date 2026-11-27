extends State
class_name CircleSwipeState

@export var texture : Texture2D
@export var frame_numbers : Array[int]

#var pursue_duration : float = 1.0
#var pursue_speed : float = 20.0
var old_texture : Texture2D
var old_hframes : int
var num_frames : int = 16

func enter() -> void:
	old_texture = entity.sprite_manager.texture
	old_hframes = entity.sprite_manager.hframes
	entity.sprite_manager.texture = texture
	entity.sprite_manager.hframes = num_frames
	frame_numbers.clear()
	for i in range(num_frames):
		frame_numbers.append(i)
	entity.velocity = Vector2.ZERO
	entity.sprite_manager.play_frames(frame_numbers, false)

func exit() -> void:
	entity.sprite_manager.texture = old_texture
	entity.sprite_manager.hframes = old_hframes

func fixed_run(_delta: float) -> void:
	pass
	#var direction : Vector2 = (Globals.player.global_position - entity.global_position).normalized()
	#direction = Vector2(-1,0) if direction.x < 0 else Vector2(1,0)
	# entity.global_position += direction * 1.0 * _delta
	#entity.velocity = direction * pursue_speed


func run(_delta: float) -> void:
	if not entity.sprite_manager.check_is_playing():
		is_complete = true
	
	
