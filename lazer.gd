@tool
extends Node2D

@export var particle: GPUParticles2D
@export var hitbox: HitBox
# @export var frame_numbers : Array[int] = []

## Debug (game only): press this key to re-fire the laser on demand.
@export var debug_fire_key: Key = KEY_L

# var hitbox_frame : int = 2
var hitbox_time : float = 0.3


# func _ready() -> void:
	# for frame_number in range(len(sprite_manager.frames)):
	# 	frame_numbers.append(frame_number)

func _process(_delta: float) -> void:
	if Engine.is_editor_hint():
		return
	_debug_fire_check()
	if hitbox_time > 0:
		hitbox_time -= _delta
		hitbox.set_active(true)
	else:
		hitbox.set_active(false)

var _debug_key_was_down := false

func _debug_fire_check() -> void:
	var down := Input.is_key_pressed(debug_fire_key) or Input.is_key_pressed(KEY_L)
	if down and not _debug_key_was_down:
		print("[lazer] debug fire")
		hitbox_time = 0.3
		particle.restart()
		stop()
		start()
	_debug_key_was_down = down

func start() -> void:
	particle.emitting = true

func stop() -> void:
	particle.emitting = false
	hitbox.set_active(false)

func swing_is_active() -> bool:
	return particle.emitting
