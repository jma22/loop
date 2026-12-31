extends Node
## Autoload "ScreenShake". Usage: ScreenShake.shake(3.0, 0.2, Vector2.RIGHT)

var _camera: Camera2D
var _strength := 0.0
var _duration := 0.0
var _axis := Vector2.ONE
var _time_left := 0.0


## `strength` is the max offset in pixels, decaying to 0 over `duration` seconds.
## `axis` scales each direction: Vector2.RIGHT = horizontal only, Vector2.DOWN = vertical only.
func shake(strength: float = 2.0, duration: float = 0.15, axis: Vector2 = Vector2.ONE) -> void:
	if strength < _strength * (_time_left / maxf(_duration, 0.001)):
		return # don't override a stronger shake in progress
	_strength = strength
	_duration = duration
	_axis = axis
	_time_left = duration


func _process(delta: float) -> void:
	if not is_instance_valid(_camera):
		var cams := get_tree().root.find_children("*", "Camera2D", true, false)
		if cams.is_empty():
			return
		_camera = cams[0]
	if _time_left <= 0.0:
		return
	_time_left -= delta
	if _time_left <= 0.0:
		_camera.offset = Vector2.ZERO
		return
	var amount := _strength * (_time_left / _duration)
	# whole pixels so it stays crisp with snap_2d_transforms_to_pixel
	_camera.offset = (Vector2(randf_range(-amount, amount), randf_range(-amount, amount)) * _axis).round()
