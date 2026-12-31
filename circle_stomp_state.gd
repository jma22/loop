extends State
class_name CircleStompState

@export var texture : Texture2D
@export var frame_numbers : Array[int]

#var pursue_duration : float = 1.0
#var pursue_speed : float = 20.0
var old_texture : Texture2D
var old_hframes : int
var num_frames : int = 12
var spawn_frame : int = 8
var spawned : bool = false
@export var floor_spike_scene : PackedScene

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
	spawned = false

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
	if entity.sprite_manager.frame == spawn_frame and not spawned:
		ScreenShake.shake(4.0, 0.15, Vector2.DOWN)
		var spike = floor_spike_scene.instantiate()
		Globals.projectile_manager.register_projectile(spike)
		spike.global_position = entity.global_position
		spike.start(Vector2.LEFT)

		var spike2 = floor_spike_scene.instantiate()
		Globals.projectile_manager.register_projectile(spike2)
		spike2.global_position = entity.global_position
		spike2.start(Vector2.RIGHT)

		spawned = true

	if not entity.sprite_manager.check_is_playing():
		is_complete = true
	
	
