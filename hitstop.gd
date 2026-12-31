extends Node
## Autoload "Hitstop". Usage: Hitstop.stop(0.08)

var _stopping := false


## Freezes the game for `duration` real seconds.
func stop(duration: float = 0.08, time_scale: float = 0.0) -> void:
	if _stopping:
		return
	_stopping = true
	Engine.time_scale = time_scale
	# args: time, process_always, process_in_physics, ignore_time_scale
	await get_tree().create_timer(duration, true, false, true).timeout
	Engine.time_scale = 1.0
	_stopping = false
