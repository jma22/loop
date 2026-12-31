# globals.gd
extends Node

var player : Node
var camera : Camera2D
var projectile_manager : Node

var _hit_fx_material : ShaderMaterial


func _ready() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 100
	add_child(layer)

	var rect := ColorRect.new()
	rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_hit_fx_material = ShaderMaterial.new()
	_hit_fx_material.shader = preload("res://full_screen_hit_effect.gdshader")
	rect.material = _hit_fx_material
	layer.add_child(rect)


## Flashes a horizontal line across the screen. line_y: 0 = top, 1 = bottom.
func hit_flash(line_y: float = 0.5, duration: float = 0.2) -> void:
	_hit_fx_material.set_shader_parameter("line_y", line_y)
	_hit_fx_material.set_shader_parameter("intensity", 1.0)
	create_tween().tween_property(_hit_fx_material, "shader_parameter/intensity", 0.0, duration)
