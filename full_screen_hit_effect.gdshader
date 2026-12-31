shader_type canvas_item;

// Apply to a full-screen ColorRect (anchors = Full Rect, mouse_filter = Ignore).
// Draws a horizontal line across the whole screen as a hit / damage flash.

// Line colour (alpha scales overall opacity).
uniform vec4 line_color : source_color = vec4(1.0, 0.1, 0.1, 1.0);
// Vertical centre of the line, 0.0 = top of screen, 1.0 = bottom.
uniform float line_y : hint_range(0.0, 1.0) = 0.5;
// Line thickness as a fraction of screen height.
uniform float thickness : hint_range(0.0, 1.0) = 0.02;
// Edge softness as a fraction of screen height (0 = hard edge).
uniform float softness : hint_range(0.0, 0.2) = 0.005;
// Animate this 1 -> 0 from code to fade the flash out.
uniform float intensity : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	// UV spans the ColorRect, so with a full-screen rect this is screen-space.
	float dist = abs(UV.y - line_y);
	float half_t = thickness * 0.5;
	float mask = 1.0 - smoothstep(half_t - softness, half_t + softness, dist);

	COLOR = vec4(line_color.rgb, line_color.a * mask * intensity);
}
