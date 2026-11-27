extends Node2D

@export var gate : SpriteManager
@export var lazer : SpriteManager
@export var hitbox: HitBox
@export var frame_numbers : Array[int] = []

## Debug (game only): press this key to re-fire the laser on demand.
@export var debug_fire_key: Key = KEY_L

var hitbox_frame : int = 6
# var hitbox_time : float = 0.3


func _ready() -> void:
	for frame_number in range(lazer.hframes):
		frame_numbers.append(frame_number)

func _process(_delta: float) -> void:
	# _debug_fire_check()
	if hitbox_frame == lazer.frame:
		hitbox.set_active(true)
	else:
		hitbox.set_active(false)
	if lazer.check_is_playing() == false:
		stop()

var _debug_key_was_down := false

func _debug_fire_check() -> void:
	var down := Input.is_key_pressed(debug_fire_key) or Input.is_key_pressed(KEY_L)
	if down and not _debug_key_was_down:
		print("[lazer] debug fire")
		start()
	_debug_key_was_down = down

func start() -> void:
	lazer.show()
	lazer.play_frames(frame_numbers, false)
	gate.show()
	gate.play_frames(frame_numbers,false)

func stop() -> void:
	lazer.hide()
	gate.hide()
	hitbox.set_active(false)

func swing_is_active() -> bool:
	return lazer.check_is_playing()
