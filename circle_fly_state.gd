extends State
class_name CircleFlyState

@export var texture : Texture2D
@export var frame_numbers : Array[int]

#var pursue_duration : float = 1.0
#var pursue_speed : float = 20.0
var old_texture : Texture2D
var old_hframes : int
var num_frames : int = 12
var spawn_frame : int = 8
var spawned : bool = false
var spawn_array : Array[int] = []
@export var lazer_scene : PackedScene

var destination : Vector2

func enter() -> void:
	# old_texture = entity.sprite_manager.texture
	# old_hframes = entity.sprite_manager.hframes
	# entity.sprite_manager.texture = texture
	# entity.sprite_manager.hframes = num_frames
	# frame_numbers.clear()
	# for i in range(num_frames):
	# 	frame_numbers.append(i)
	entity.velocity = Vector2.ZERO
	# entity.sprite_manager.play_frames(frame_numbers, false)
	var direction = (Globals.player.global_position - entity.global_position).normalized()
	var delta = Vector2.LEFT if direction.x < 0 else Vector2.RIGHT
	destination = Globals.player.global_position + delta * 150
	
	var distance_to_travel = abs(destination.x - entity.global_position.x)
	var spacing = 50
	for i in range(distance_to_travel / spacing):
		## point directly under the floor
		if randf() < 0.5:
			spawn_array.append(entity.global_position.x + spacing * (i + 1) * (1 if destination.x > entity.global_position.x else -1))

func exit() -> void:
	# entity.sprite_manager.texture = old_texture
	# entity.sprite_manager.hframes = old_hframes
	pass
func fixed_run(_delta: float) -> void:
	
	#var direction : Vector2 = (Globals.player.global_position - entity.global_position).normalized()
	#direction = Vector2(-1,0) if direction.x < 0 else Vector2(1,0)
	# entity.global_position += delta * 1.0 * _delta
	var pursue_speed : float = 200.0
	entity.velocity = (destination - entity.global_position).normalized() * pursue_speed

	## spawning but only spawn when own x crosses x in spawn array
	for x in spawn_array:
		if (entity.global_position.x - x) * (entity.global_position.x - destination.x) <= 0:
			var lazer = lazer_scene.instantiate()
			Globals.projectile_manager.register_projectile(lazer)
			lazer.global_position = Vector2(x, 150)
			lazer.rotation = deg_to_rad(90)
			spawn_array.erase(x)
			lazer.start()

	if (entity.global_position - destination).length() < pursue_speed * _delta:
		entity.velocity = Vector2.ZERO
		is_complete = true
	



func run(_delta: float) -> void:
	if entity.sprite_manager.frame == spawn_frame and not spawned:
		# var spike = floor_spike_scene.instantiate()
		# get_parent().add_child(spike)
		# spike.global_position = entity.global_position
		# spike.start(Vector2.LEFT)

		# var spike2 = floor_spike_scene.instantiate()
		# get_parent().add_child(spike2)
		# spike2.global_position = entity.global_position
		# spike2.start(Vector2.RIGHT)

		spawned = true

	# if not entity.sprite_manager.check_is_playing():
	# 	is_complete = true
	
	
